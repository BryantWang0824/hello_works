"""Job Service — 求人情報の検索・詳細・応募。

架構図対応: 「ハローワークインターネットサービス」+「職業紹介」業務。

Two of the three seeded observability scenarios live here:
  * DB-access error: GET /api/jobs/42  (row 42 has NULL salary_min column
    that normal code never checks for; detail() dereferences it ->
    TypeError -> 500).
  * N+1-shaped slow request: GET /api/jobs/search  (per-row companies
    lookup instead of a join).
"""

import json
import logging
import os
import sys
import time

import psycopg
from fastapi import FastAPI, HTTPException, Query

DATABASE_URL = os.environ.get("DATABASE_URL", "postgresql://demo:demo@db:5432/demo")

app = FastAPI(title="Shigoto-Link Job Service")


def get_connection():
    return psycopg.connect(DATABASE_URL)


def _trace_ids():
    try:
        from ddtrace import tracer
        ctx = tracer.current_trace_context()
        if ctx:
            return str(ctx.trace_id), str(ctx.span_id)
    except Exception:
        pass
    return "0", "0"


class JSONFormatter(logging.Formatter):
    def format(self, record):
        tid, sid = _trace_ids()
        payload = {
            "timestamp": self.formatTime(record, "%Y-%m-%dT%H:%M:%S%z"),
            "level": record.levelname,
            "logger": record.name,
            "message": record.getMessage(),
            "dd.service": os.environ.get("DD_SERVICE", "job-service"),
            "dd.env": os.environ.get("DD_ENV", "demo"),
            "dd.version": os.environ.get("DD_VERSION", "0.1.0"),
            "dd.trace_id": tid,
            "dd.span_id": sid,
        }
        payload.update(getattr(record, "extra_fields", {}))
        return json.dumps(payload, ensure_ascii=False)


_h = logging.StreamHandler(sys.stdout)
_h.setFormatter(JSONFormatter())
logger = logging.getLogger("job-service")
logger.setLevel(logging.INFO)
logger.addHandler(_h)
logger.propagate = False


@app.get("/api/health")
def health():
    return {"status": "ok", "service": "job-service"}


@app.get("/api/jobs/recent")
def recent():
    with get_connection() as conn, conn.cursor() as cur:
        cur.execute(
            """
            SELECT j.id, j.title, j.location, j.employment_type, j.salary_min,
                   j.is_new, c.name
              FROM jobs j JOIN companies c ON c.id = j.company_id
             ORDER BY j.posted_at DESC
             LIMIT 8
            """
        )
        rows = cur.fetchall()
    return {
        "jobs": [
            {
                "id": r[0], "title": r[1], "location": r[2],
                "employment_type": r[3], "salary_min": r[4],
                "is_new": r[5], "company_name": r[6],
            }
            for r in rows
        ]
    }


# --- [SEEDED SCENARIO: N+1 slow request] --------------------------------
# Deliberate inefficiency on the main list endpoint. For every job row we
# do a separate SELECT on companies (plus a per-row sleep that stands in
# for slightly slower real-world queries) instead of a single JOIN. With
# ~120 seeded rows this takes ~2.5-3s and will light up APM with 100+ DB
# spans once ddtrace is attached. A real production copy of this endpoint
# would of course just JOIN.
N1_TARGET_SECONDS = 2.5
N1_SLEEP_PER_ROW = 0.020  # tune with seed count


@app.get("/api/jobs/search")
def search(
    q: str = "",
    location: str = "",
    employment_type: str = "",
    limit: int = Query(120, ge=1, le=200),
):
    started = time.monotonic()
    with get_connection() as conn:
        with conn.cursor() as cur:
            sql = "SELECT id, title, company_id, location, employment_type, salary_min, salary_max, is_new FROM jobs WHERE 1=1"
            params: list = []
            if q:
                sql += " AND (title ILIKE %s OR description ILIKE %s)"
                params += [f"%{q}%", f"%{q}%"]
            if location:
                sql += " AND location = %s"
                params.append(location)
            if employment_type:
                sql += " AND employment_type = %s"
                params.append(employment_type)
            sql += " ORDER BY posted_at DESC LIMIT %s"
            params.append(limit)
            cur.execute(sql, params)
            rows = cur.fetchall()

        # N+1: one lookup per job for company info (should be a JOIN).
        jobs = []
        for r in rows:
            jid, title, cid, loc, emp, smin, smax, is_new = r
            with conn.cursor() as cur:
                cur.execute("SELECT name FROM companies WHERE id = %s", (cid,))
                company_row = cur.fetchone()
            time.sleep(N1_SLEEP_PER_ROW)
            jobs.append({
                "id": jid, "title": title,
                "company_name": company_row[0] if company_row else "—",
                "location": loc, "employment_type": emp,
                "salary_min": smin, "salary_max": smax, "is_new": is_new,
            })

    duration_ms = round((time.monotonic() - started) * 1000, 1)
    logger.info(
        "search completed",
        extra={"extra_fields": {
            "q": q, "location": location, "employment_type": employment_type,
            "result_count": len(jobs), "duration_ms": duration_ms,
        }},
    )
    return {"total": len(jobs), "jobs": jobs}


# --- [SEEDED SCENARIO: DB-driven error] ---------------------------------
# Job id = 42 is seeded with salary_min = NULL. The query succeeds but
# the Python code below computes an annual projection from salary_min
# without checking for None, causing a TypeError that bubbles up as 500.
@app.get("/api/jobs/{job_id}")
def job_detail(job_id: int):
    with get_connection() as conn, conn.cursor() as cur:
        cur.execute(
            """
            SELECT j.id, j.title, j.location, j.employment_type, j.salary_min,
                   j.salary_max, j.description, j.requirements, j.work_hours,
                   j.holidays, j.benefits, j.is_new,
                   c.name, c.address, c.employee_count
              FROM jobs j JOIN companies c ON c.id = j.company_id
             WHERE j.id = %s
            """,
            (job_id,),
        )
        row = cur.fetchone()

    if row is None:
        raise HTTPException(status_code=404, detail="job not found")

    (jid, title, loc, emp, smin, smax, desc, reqs, hours, holidays,
     benefits, is_new, cname, caddr, csize) = row

    # BUG (deliberate): assumes salary_min is always populated. One seeded
    # row (id=42) has salary_min = NULL => TypeError here => 500.
    annual_projection = smin * 12 if smin < 100_000 else smin
    logger.info(
        "job detail",
        extra={"extra_fields": {"job_id": jid, "annual_projection": annual_projection}},
    )

    return {
        "id": jid, "title": title, "location": loc, "employment_type": emp,
        "salary_min": smin, "salary_max": smax,
        "description": desc, "requirements": reqs,
        "work_hours": hours, "holidays": holidays, "benefits": benefits,
        "is_new": is_new,
        "company_name": cname, "company_address": caddr, "company_size": csize,
    }


@app.post("/api/jobs/{job_id}/apply")
def apply(job_id: int):
    logger.info("application submitted", extra={"extra_fields": {"job_id": job_id}})
    return {"status": "received", "message": f"求人 #{job_id} へのご応募を受け付けました。担当者より3営業日以内にご連絡いたします。"}
