"""Smoke tests driven against the running compose stack.

Expects the stack to be up on http://localhost:8080 (default) or whatever
BASE_URL env var points to. Used by CI Visibility to show green test runs.
"""
import os
import time

import httpx

BASE = os.environ.get("BASE_URL", "http://localhost:8080").rstrip("/")


def test_frontend_homepage_loads():
    r = httpx.get(f"{BASE}/", timeout=10)
    assert r.status_code == 200
    assert "しごとリンク" in r.text


def test_api_recent_returns_jobs():
    r = httpx.get(f"{BASE}/api/jobs/recent", timeout=10)
    assert r.status_code == 200
    data = r.json()
    assert len(data["jobs"]) >= 1
    assert "title" in data["jobs"][0]


def test_api_job_detail_ok():
    r = httpx.get(f"{BASE}/api/jobs/1", timeout=10)
    assert r.status_code == 200
    data = r.json()
    assert data["id"] == 1
    assert data["company_name"]


def test_api_insurance_ok():
    r = httpx.get(f"{BASE}/api/insurance/status?employee_id=EI-0005", timeout=10)
    assert r.status_code == 200
    assert r.json()["employee_id"] == "EI-0005"


def test_api_search_is_slow_and_returns_120():
    # N+1 shaped endpoint: 120 rows, deliberately slow.
    started = time.monotonic()
    r = httpx.get(f"{BASE}/api/jobs/search", timeout=30)
    duration = time.monotonic() - started
    assert r.status_code == 200
    data = r.json()
    assert data["total"] >= 100
    assert duration >= 1.0  # expected to be ~2.5s


def test_api_job_detail_null_salary_min_ok():
    # Regression for IR-63: job 42 is seeded with salary_min = NULL, which
    # used to raise TypeError in job_detail and return 500.
    r = httpx.get(f"{BASE}/api/jobs/42", timeout=10)
    assert r.status_code == 200
    data = r.json()
    assert data["id"] == 42
    assert data["salary_min"] is None
    assert data["company_name"]
