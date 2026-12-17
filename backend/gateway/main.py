"""API Gateway — routes /api/* to the correct microservice.

Routing (mirrors the architecture diagram's "共通業務プラットフォーム"):
  /api/jobs/*       -> job-service      (ハローワークインターネットサービス)
  /api/insurance/*  -> insurance-service (雇用保険)
Everything else returns 404 from the gateway itself.
"""

import json
import logging
import os
import sys
import time
import uuid

import httpx
from fastapi import FastAPI, Request, Response

JOB_SERVICE_URL = os.environ.get("JOB_SERVICE_URL", "http://job-service:8001")
INSURANCE_SERVICE_URL = os.environ.get("INSURANCE_SERVICE_URL", "http://insurance-service:8002")
USER_SERVICE_URL = os.environ.get("USER_SERVICE_URL", "http://user-service:8003")

app = FastAPI(title="Shigoto-Link Gateway")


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
            "dd.service": os.environ.get("DD_SERVICE", "gateway"),
            "dd.env": os.environ.get("DD_ENV", "demo"),
            "dd.version": os.environ.get("DD_VERSION", "0.1.0"),
            "dd.trace_id": tid,
            "dd.span_id": sid,
        }
        payload.update(getattr(record, "extra_fields", {}))
        return json.dumps(payload, ensure_ascii=False)


_h = logging.StreamHandler(sys.stdout)
_h.setFormatter(JSONFormatter())
logger = logging.getLogger("gateway")
logger.setLevel(logging.INFO)
logger.addHandler(_h)
logger.propagate = False


def _route(path: str) -> str | None:
    if path.startswith("jobs") or path == "jobs":
        return JOB_SERVICE_URL
    if path.startswith("applications") or path == "applications":
        return JOB_SERVICE_URL
    if path.startswith("companies") or path == "companies":
        return JOB_SERVICE_URL
    if path.startswith("posted-jobs") or path == "posted-jobs":
        return JOB_SERVICE_URL
    if path.startswith("insurance") or path == "insurance":
        return INSURANCE_SERVICE_URL
    if path.startswith("users") or path == "users":
        return USER_SERVICE_URL
    return None


@app.get("/health")
def health():
    return {"status": "ok"}


@app.api_route("/api/{path:path}", methods=["GET", "POST", "PUT", "PATCH", "DELETE"])
async def proxy(path: str, request: Request):
    request_id = request.headers.get("x-request-id", str(uuid.uuid4()))
    started = time.monotonic()
    upstream = _route(path)
    if upstream is None:
        logger.warning(
            "unknown route",
            extra={"extra_fields": {"http.path": f"/api/{path}", "request_id": request_id}},
        )
        return Response(
            content=json.dumps({"error": "not_found", "path": path}),
            status_code=404,
            headers={"content-type": "application/json"},
        )

    logger.info(
        "routing request",
        extra={"extra_fields": {
            "http.method": request.method, "http.path": f"/api/{path}",
            "upstream": upstream, "request_id": request_id,
        }},
    )
    body = await request.body()
    fwd_headers = {
        k: v for k, v in request.headers.items() if k.lower() not in ("host", "content-length")
    }
    fwd_headers["x-request-id"] = request_id

    status = 500
    try:
        async with httpx.AsyncClient() as client:
            resp = await client.request(
                request.method,
                f"{upstream}/api/{path}",
                params=request.query_params,
                content=body,
                headers=fwd_headers,
                timeout=30.0,
            )
        status = resp.status_code
        logger.info(
            "proxied request",
            extra={
                "extra_fields": {
                    "http.method": request.method,
                    "http.path": f"/api/{path}",
                    "http.status_code": resp.status_code,
                    "upstream": upstream,
                    "duration_ms": round((time.monotonic() - started) * 1000, 1),
                    "request_id": request_id,
                }
            },
        )
        return Response(
            content=resp.content,
            status_code=resp.status_code,
            headers={"content-type": resp.headers.get("content-type", "application/json")},
        )
    except Exception as e:
        logger.error(
            "upstream error",
            extra={
                "extra_fields": {
                    "http.path": f"/api/{path}",
                    "upstream": upstream,
                    "error": str(e),
                    "request_id": request_id,
                }
            },
        )
        return Response(
            content=json.dumps({"error": "upstream_unavailable"}),
            status_code=502,
            headers={"content-type": "application/json"},
        )
