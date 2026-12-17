"""User Service — 会員登録・ログイン・プロフィール照会.

架構図対応: 業務システム「共通業務プラットフォーム / 会員管理」.
Minimal validation (demo-only). Passwords stored as SHA-256 hashes.
"""

import hashlib
import json
import logging
import os
import sys

import psycopg
from fastapi import FastAPI, HTTPException
from pydantic import BaseModel

DATABASE_URL = os.environ.get("DATABASE_URL", "postgresql://demo:demo@db:5432/demo")

app = FastAPI(title="Shigoto-Link User Service")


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
            "dd.service": os.environ.get("DD_SERVICE", "user-service"),
            "dd.env": os.environ.get("DD_ENV", "hellowork"),
            "dd.version": os.environ.get("DD_VERSION", "0.1.0"),
            "dd.trace_id": tid,
            "dd.span_id": sid,
        }
        payload.update(getattr(record, "extra_fields", {}))
        return json.dumps(payload, ensure_ascii=False)


_h = logging.StreamHandler(sys.stdout)
_h.setFormatter(JSONFormatter())
logger = logging.getLogger("user-service")
logger.setLevel(logging.INFO)
logger.addHandler(_h)
logger.propagate = False


def _hash(pw: str) -> str:
    return hashlib.sha256(pw.encode("utf-8")).hexdigest()


class RegisterRequest(BaseModel):
    username: str
    email: str | None = None
    password: str
    full_name: str | None = None


class LoginRequest(BaseModel):
    username: str
    password: str


@app.get("/api/health")
def health():
    return {"status": "ok", "service": "user-service"}


@app.post("/api/users/register")
def register(req: RegisterRequest):
    logger.info(
        "registration attempt",
        extra={"extra_fields": {"username": req.username, "has_email": bool(req.email)}},
    )
    # Loose validation only (demo).
    if not req.username or not req.password:
        raise HTTPException(status_code=400, detail="ユーザー名とパスワードは必須です。")

    pw_hash = _hash(req.password)
    try:
        with get_connection() as conn, conn.cursor() as cur:
            cur.execute(
                """
                INSERT INTO users (username, email, password_hash, full_name)
                     VALUES (%s, %s, %s, %s)
                  RETURNING id, username, email, full_name, created_at
                """,
                (req.username, req.email, pw_hash, req.full_name),
            )
            row = cur.fetchone()
            conn.commit()
    except psycopg.errors.UniqueViolation:
        raise HTTPException(status_code=409, detail="このユーザー名は既に登録されています。")

    logger.info(
        "user registered",
        extra={"extra_fields": {"user_id": row[0], "username": row[1]}},
    )
    return {
        "user_id": row[0],
        "username": row[1],
        "email": row[2],
        "full_name": row[3],
        "created_at": str(row[4]),
        "message": f"ご登録ありがとうございます、{row[3] or row[1]} 様。",
    }


@app.post("/api/users/login")
def login(req: LoginRequest):
    logger.info(
        "login attempt",
        extra={"extra_fields": {"username": req.username}},
    )
    pw_hash = _hash(req.password)
    with get_connection() as conn, conn.cursor() as cur:
        cur.execute(
            "SELECT id, username, email, full_name FROM users WHERE username = %s AND password_hash = %s",
            (req.username, pw_hash),
        )
        row = cur.fetchone()
    if row is None:
        raise HTTPException(status_code=401, detail="ユーザー名またはパスワードが正しくありません。")
    logger.info("user login", extra={"extra_fields": {"user_id": row[0]}})
    return {"user_id": row[0], "username": row[1], "email": row[2], "full_name": row[3]}


@app.get("/api/users/{user_id}")
def profile(user_id: int):
    with get_connection() as conn, conn.cursor() as cur:
        cur.execute(
            "SELECT id, username, email, full_name, created_at FROM users WHERE id = %s",
            (user_id,),
        )
        row = cur.fetchone()
    if row is None:
        raise HTTPException(status_code=404, detail="not found")
    return {
        "user_id": row[0], "username": row[1], "email": row[2],
        "full_name": row[3], "created_at": str(row[4]),
    }


@app.get("/api/users")
def list_users(limit: int = 20):
    with get_connection() as conn, conn.cursor() as cur:
        cur.execute(
            "SELECT id, username, full_name, created_at FROM users ORDER BY id DESC LIMIT %s",
            (limit,),
        )
        rows = cur.fetchall()
    return {
        "users": [
            {"user_id": r[0], "username": r[1], "full_name": r[2], "created_at": str(r[3])}
            for r in rows
        ]
    }
