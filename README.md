# しごとリンク (Shigoto-Link) — Datadog Demo Application

Japanese public-employment-portal-style demo application built to showcase
Datadog monitoring, operations, and AIOps. Inspired by the architecture of
the national job-matching system (right-side "cloud application" layer only
for this phase).

## Architecture

```
            ┌─────────────┐
            │  frontend   │  nginx + static HTML/JS (port 8080)
            └──────┬──────┘
                   │  /api/*
            ┌──────▼──────┐
            │   gateway   │  FastAPI thin router
            └──┬───────┬──┘
     /api/jobs │       │ /api/insurance
          ┌────▼───┐ ┌─▼──────────────┐
          │  job   │ │   insurance    │
          │service │ │    service     │
          └────┬───┘ └───────┬────────┘
               │             │
            ┌──▼─────────────▼──┐
            │     postgres      │  seeded: 30 companies, 120 jobs, 20 insurance
            └───────────────────┘
```

## Quick start

```bash
docker compose up --build -d
open http://localhost:8080/
```

## Three seeded observability scenarios (for the Datadog story)

| # | Scenario | Trigger |
|---|----------|---------|
| 1 | **Frontend TypeError** (RUM / Error Tracking) | Open any 求人詳細 → click 「☆ お気に入りに追加」 → go to `/favorites.html` → click 「まとめて応募する」 |
| 2 | **Backend 500 caused by DB NULL** (APM / Error Tracking) | Visit `/job.html?id=42` (or `curl /api/jobs/42`) |
| 3 | **Slow N+1-shaped request** (APM) | Visit `/search.html` (empty search returns 120 rows, ~2.5s, 120 extra DB round-trips) |

## Services

- `frontend/` — nginx serving static site, proxies `/api/` to gateway
- `backend/gateway/` — FastAPI router (`/api/jobs/*` → job-service, `/api/insurance/*` → insurance-service)
- `backend/job-service/` — 求人検索・詳細・応募 + seeded scenarios #2 & #3
- `backend/insurance-service/` — 雇用保険 受給状況照会
- `db/` — Postgres 16 + `init.sql` seed

## Next step (out of scope here)

Wire Datadog Agent + APM (`ddtrace`) + RUM into this stack.
