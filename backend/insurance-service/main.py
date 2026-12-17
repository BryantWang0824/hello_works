"""Insurance Service — 雇用保険 受給状況照会.

架構図対応: 業務システム「雇用保険」.
Kept intentionally small so the architecture shows a second backend
microservice behind the gateway on APM's service map.
"""

import json
import logging
import os
import sys

import psycopg
from fastapi import FastAPI, HTTPException

DATABASE_URL = os.environ.get("DATABASE_URL", "postgresql://demo:demo@db:5432/demo")

app = FastAPI(title="Shigoto-Link Insurance Service")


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
        payload = {
            "timestamp": self.formatTime(record, "%Y-%m-%dT%H:%M:%S%z"),
            "level": record.levelname,
            "logger": record.name,
            "message": record.getMessage(),
            "dd.service": os.environ.get("DD_SERVICE", "insurance-service"),
            "dd.env": os.environ.get("DD_ENV", "demo"),
            "dd.version": os.environ.get("DD_VERSION", "0.1.0"),
            "dd.trace_id": _trace_ids()[0],
            "dd.span_id": _trace_ids()[1],
        }
        payload.update(getattr(record, "extra_fields", {}))
        return json.dumps(payload, ensure_ascii=False)


_h = logging.StreamHandler(sys.stdout)
_h.setFormatter(JSONFormatter())
logger = logging.getLogger("insurance-service")
logger.setLevel(logging.INFO)
logger.addHandler(_h)
logger.propagate = False


@app.get("/api/health")
def health():
    return {"status": "ok", "service": "insurance-service"}


@app.get("/api/insurance/status")
def status(employee_id: str):
    logger.info(
        "insurance status requested",
        extra={"extra_fields": {"employee_id": employee_id}},
    )
    with get_connection() as conn, conn.cursor() as cur:
        cur.execute(
            """
            SELECT employee_id, full_name, status, daily_benefit,
                   remaining_days, next_review_date
              FROM insurance_records
             WHERE employee_id = %s
            """,
            (employee_id,),
        )
        row = cur.fetchone()
    if row is None:
        raise HTTPException(status_code=404, detail="not found")
    logger.info("insurance lookup", extra={"extra_fields": {"employee_id": employee_id}})
    return {
        "employee_id": row[0], "full_name": row[1], "status": row[2],
        "daily_benefit": row[3], "remaining_days": row[4],
        "next_review_date": str(row[5]),
    }
