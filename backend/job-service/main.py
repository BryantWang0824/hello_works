"""Job Service — 求人情報の検索・詳細・応募。

架構図対応: 「ハローワークインターネットサービス」+「職業紹介」業務。

Two of the three seeded observability scenarios live here:
  * DB-access error: GET /api/jobs/42  (row 42 has NULL salary_min column;
    detail() used to dereference it -> TypeError -> 500. Fixed for IR-63:
    a NULL salary_min is now handled and the endpoint returns 200).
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
from pydantic import BaseModel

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
    logger.info(
        "job search started",
        extra={"extra_fields": {
            "q": q, "location": location, "employment_type": employment_type, "limit": limit,
        }},
    )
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
        logger.info(
            "job search fetched base rows",
            extra={"extra_fields": {"row_count": len(rows)}},
        )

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
# Job id = 42 is seeded with salary_min = NULL. The annual projection
# below used to be computed without a None check, raising TypeError and
# returning 500 (incident IR-63). salary_min is now treated as optional.
def _annual_projection(salary_min: int | None) -> int | None:
    """Project an annual salary; monthly figures (< 100,000) are x12.

    Returns None when salary_min is not set (the column is nullable).
    """
    if salary_min is None:
        return None
    return salary_min * 12 if salary_min < 100_000 else salary_min


@app.get("/api/jobs/{job_id}")
def job_detail(job_id: int):
    # Business-flow logs (NO error logging below — the stack ends up in
    # APM only, so logs alone can't explain the 500; APM must fill the gap).
    logger.info(
        "job detail requested",
        extra={"extra_fields": {"job_id": job_id}},
    )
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
        logger.info("job detail not found", extra={"extra_fields": {"job_id": job_id}})
        raise HTTPException(status_code=404, detail="job not found")

    (jid, title, loc, emp, smin, smax, desc, reqs, hours, holidays,
     benefits, is_new, cname, caddr, csize) = row

    logger.info(
        "job detail row fetched, computing salary projection",
        extra={"extra_fields": {
            "job_id": jid, "title": title, "company": cname,
            # Intentionally NOT logging smin raw value — it's the hidden cause.
        }},
    )

    # salary_min is nullable (e.g. seeded job id=42, or jobs posted without a
    # salary). Comparing None with an int raises TypeError and used to turn
    # the whole detail request into a 500, so skip the projection instead.
    annual_projection = _annual_projection(smin)
    logger.info(
        "job detail projection computed",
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


class ApplyRequest(BaseModel):
    user_id: int


@app.post("/api/jobs/{job_id}/apply")
def apply(job_id: int, req: ApplyRequest):
    logger.info(
        "application received",
        extra={"extra_fields": {"job_id": job_id, "user_id": req.user_id}},
    )
    # Persist the application so the user can review it later.
    try:
        with get_connection() as conn, conn.cursor() as cur:
            cur.execute(
                """
                INSERT INTO applications (user_id, job_id)
                     VALUES (%s, %s)
                  RETURNING id, applied_at
                """,
                (req.user_id, job_id),
            )
            row = cur.fetchone()
            conn.commit()
    except psycopg.errors.UniqueViolation:
        raise HTTPException(status_code=409, detail="この求人には既に応募済みです。")
    except psycopg.errors.ForeignKeyViolation as e:
        raise HTTPException(status_code=400, detail=f"user_id または job_id が存在しません: {e}")

    logger.info(
        "application submitted",
        extra={"extra_fields": {"job_id": job_id, "user_id": req.user_id, "application_id": row[0]}},
    )
    return {
        "application_id": row[0],
        "applied_at": str(row[1]),
        "message": f"求人 #{job_id} へのご応募を受け付けました。担当者より3営業日以内にご連絡いたします。",
    }


@app.get("/api/applications")
def my_applications(user_id: int):
    """Return the given user's application history, newest first."""
    with get_connection() as conn, conn.cursor() as cur:
        cur.execute(
            """
            SELECT a.id, a.applied_at,
                   j.id, j.title, j.location, j.employment_type,
                   j.salary_min, j.salary_max,
                   c.name
              FROM applications a
              JOIN jobs j      ON j.id = a.job_id
              JOIN companies c ON c.id = j.company_id
             WHERE a.user_id = %s
             ORDER BY a.applied_at DESC
            """,
            (user_id,),
        )
        rows = cur.fetchall()
    return {
        "applications": [
            {
                "application_id": r[0], "applied_at": str(r[1]),
                "job_id": r[2], "title": r[3], "location": r[4],
                "employment_type": r[5],
                "salary_min": r[6], "salary_max": r[7],
                "company_name": r[8],
            }
            for r in rows
        ]
    }


# ===========================================================
# Employer flow: list companies + post a new job
# ===========================================================


class PostJobRequest(BaseModel):
    user_id: int
    title: str
    company_id: int | None = None
    new_company_name: str | None = None  # if provided, create the company
    new_company_address: str | None = None
    location: str
    employment_type: str = "正社員"
    salary_min: int | None = None
    salary_max: int | None = None
    description: str | None = None
    requirements: str | None = None


@app.get("/api/companies")
def list_companies():
    with get_connection() as conn, conn.cursor() as cur:
        cur.execute("SELECT id, name, address FROM companies ORDER BY name")
        rows = cur.fetchall()
    return {"companies": [{"id": r[0], "name": r[1], "address": r[2]} for r in rows]}


@app.post("/api/jobs")
def post_job(req: PostJobRequest):
    logger.info(
        "job posting attempt",
        extra={"extra_fields": {
            "user_id": req.user_id, "title": req.title,
            "company_id": req.company_id, "new_company": req.new_company_name,
            "location": req.location, "employment_type": req.employment_type,
        }},
    )
    if not req.title:
        raise HTTPException(status_code=400, detail="タイトルは必須です。")
    if not req.company_id and not req.new_company_name:
        raise HTTPException(status_code=400, detail="会社を選択するか、新しい会社名を入力してください。")

    with get_connection() as conn:
        with conn.cursor() as cur:
            # Resolve company: create one on the fly if the user typed a new name
            company_id = req.company_id
            if not company_id:
                cur.execute(
                    "SELECT COALESCE(MAX(id), 0) + 1 FROM companies"
                )
                next_cid = cur.fetchone()[0]
                cur.execute(
                    "INSERT INTO companies (id, name, address, employee_count) "
                    "VALUES (%s, %s, %s, %s) RETURNING id",
                    (next_cid, req.new_company_name, req.new_company_address or "—", 1),
                )
                company_id = cur.fetchone()[0]

            # jobs.id is not a SERIAL in this seed; pick next
            cur.execute("SELECT COALESCE(MAX(id), 0) + 1 FROM jobs")
            new_job_id = cur.fetchone()[0]

            cur.execute(
                """
                INSERT INTO jobs
                    (id, company_id, title, location, employment_type,
                     salary_min, salary_max, description, requirements,
                     work_hours, holidays, benefits, is_new, posted_by_user_id)
                VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s,
                        %s, %s, %s, TRUE, %s)
                RETURNING id
                """,
                (
                    new_job_id, company_id, req.title, req.location, req.employment_type,
                    req.salary_min, req.salary_max,
                    req.description or "採用担当までお問い合わせください。",
                    req.requirements or "経験不問。",
                    "09:00〜18:00", "土日祝、年末年始", "雇用・労災・健康・厚生年金",
                    req.user_id,
                ),
            )
            jid = cur.fetchone()[0]
        conn.commit()

    logger.info(
        "job posted",
        extra={"extra_fields": {"job_id": jid, "company_id": company_id, "posted_by": req.user_id}},
    )
    return {"job_id": jid, "company_id": company_id, "message": "求人の掲載が完了しました。"}


@app.get("/api/posted-jobs")
def my_posted_jobs(user_id: int):
    with get_connection() as conn, conn.cursor() as cur:
        cur.execute(
            """
            SELECT j.id, j.title, j.location, j.employment_type,
                   j.salary_min, j.salary_max, j.posted_at, c.name,
                   COALESCE(app_counts.cnt, 0) AS application_count
              FROM jobs j
              JOIN companies c ON c.id = j.company_id
              LEFT JOIN (
                  SELECT job_id, COUNT(*) AS cnt
                    FROM applications
                   GROUP BY job_id
              ) app_counts ON app_counts.job_id = j.id
             WHERE j.posted_by_user_id = %s
             ORDER BY j.posted_at DESC
            """,
            (user_id,),
        )
        rows = cur.fetchall()
    return {
        "jobs": [
            {
                "id": r[0], "title": r[1], "location": r[2],
                "employment_type": r[3],
                "salary_min": r[4], "salary_max": r[5],
                "posted_at": str(r[6]), "company_name": r[7],
                "application_count": r[8],
            }
            for r in rows
        ]
    }
