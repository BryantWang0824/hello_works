# しごとリンク (Shigoto-Link) — Datadog Demo Application

Japanese public-employment-portal-style demo application built to showcase
Datadog monitoring, operations, security, and AIOps. Inspired by the
architecture of the national job-matching system (right-side "cloud
application" layer only for this phase).

## Architecture

```
                  ┌─────────────┐
                  │  frontend   │  nginx + static HTML/JS + Datadog RUM (port 8080)
                  └──────┬──────┘
                         │  /api/*
                  ┌──────▼──────┐
                  │   gateway   │  FastAPI thin router (ddtrace-run)
                  └──┬────┬────┬┘
         /api/jobs   │    │    │   /api/users
     /api/insurance ─┘    │    └─────────────────┐
                    ┌─────▼───┐  ┌───────────┐  ┌▼─────────┐
                    │   job   │  │ insurance │  │   user   │
                    │ service │  │  service  │  │ service  │
                    └────┬────┘  └─────┬─────┘  └────┬─────┘
                         │             │             │
                      ┌──▼─────────────▼─────────────▼──┐
                      │          postgres 16            │  pg_stat_statements
                      │  seeded: 30 companies,          │  volume: pgdata
                      │  120 jobs, 20 insurance records │
                      └──────────────┬──────────────────┘
                                     │  DBM
                             ┌───────▼────────┐
                             │  datadog-agent │  Infra / Process / Logs /
                             │   (sidecar)    │  NPM / Cloud Security / APM /
                             └────────────────┘  DBM, mounted conf.d
```

7 containers in total (`frontend`, `gateway`, `job-service`, `insurance-service`,
`user-service`, `db`, `datadog-agent`). Only `frontend:8080` is published to the
host; everything else talks over the compose network.

## Quick start (local)

```bash
echo 'DD_API_KEY=xxxxxxxxxxxx' > .env
echo "DD_GIT_COMMIT_SHA=$(git rev-parse HEAD)" >> .env
echo 'DD_GIT_REPOSITORY_URL=github.com/BryantWang0824/hello_works' >> .env

docker compose up --build -d
open http://localhost:8080/
```

Postgres data is persisted in a named volume `pgdata`, so code updates
(`docker compose up --build -d`, `restart`, or `down` without `-v`)
**keep the DB state**. Use `down -v` only when you intentionally want to
wipe the database.

> New tables added to `db/init.sql` after first boot only apply to a
> fresh volume. For an existing volume, run the DDL manually via
> `docker exec shigoto-db psql -U demo -d demo -f ...`.

## EC2 deployment

Production demo host runs on an EC2 instance (`hello-works-ec2`,
`env:hellowork`).

```bash
# one-time, on the EC2 host
git clone https://github.com/BryantWang0824/hello_works.git
cd hello_works
cat > .env <<EOF
DD_API_KEY=xxxxxxxxxxxx
DD_GIT_COMMIT_SHA=$(git rev-parse HEAD)
DD_GIT_REPOSITORY_URL=github.com/BryantWang0824/hello_works
EOF
chmod 600 .env

sudo docker compose up --build -d
```

Subsequent code updates: `git pull && sudo docker compose up --build -d`
— application images are rebuilt, DB state is preserved.

## Four seeded observability scenarios (the Datadog story)

| # | Scenario | Trigger | Datadog product |
|---|----------|---------|------------------|
| 1 | **Frontend TypeError** | Open any 求人詳細 → 「☆ お気に入りに追加」 → `/favorites.html` → 「まとめて応募する」 | RUM / Error Tracking + Session Replay |
| 2 | **Backend 500 caused by DB NULL** | Visit `/job.html?id=42` (or `curl /api/jobs/42`) | APM / Error Tracking + Source Code |
| 3 | **Slow N+1-shaped request** | Visit `/search.html` (empty search → 120 rows, ~2.5s, 120 extra DB round-trips) | APM flame graph + DBM |
| 4 | **ASM attack probes** | `curl -A "Arachni/v1.5.1" .../api/jobs/search`, `?q=' OR 1=1--`, `?q=<script>...`, path-traversal in `/api/users/register` body | App & API Protection (traces + signals) |

## Services

- `frontend/` — nginx serving the static site, proxies `/api/` to the
  gateway. Pages: `/index.html`, `/search.html`, `/job.html`,
  `/favorites.html`, `/insurance.html`, `/register.html`, `/login.html`.
  RUM SDK (Session Replay 100%) initialized on every page; `DD_RUM.setUser`
  is called on successful login.
- `backend/gateway/` — FastAPI router (`/api/jobs/*` → job-service,
  `/api/insurance/*` → insurance-service, `/api/users/*` → user-service).
- `backend/job-service/` — 求人検索・詳細・応募. Hosts the DB NULL bug
  and the N+1-shaped `/api/jobs/search`.
- `backend/insurance-service/` — 雇用保険 受給状況照会 (`EI-0001` … `EI-0020`).
- `backend/user-service/` — 会員登録 / ログイン / プロフィール
  (`/api/users/register`, `/api/users/login`, `/api/users`, `/api/users/{id}`).
  Password stored as SHA-256; demo-grade, no complexity rules.
- `db/` — Postgres 16 + `init.sql` seed. `pg_stat_statements` preloaded,
  dedicated `datadog` user + `datadog.explain_statement()` function for DBM.
  Persisted via named volume `pgdata`.

## Datadog integration (live)

| Capability | How it's wired |
|------------|----------------|
| Infra / Process / Logs / NPM / Cloud Security Enterprise (CSPM + CWS + SBOM) | `datadog-agent` container in compose, `privileged: true`, `pid: host`, system-probe + runtime security enabled |
| APM | 4 Python services run via `ddtrace-run uvicorn ...`, `DD_AGENT_HOST=datadog-agent` |
| ASM (App & API Protection) + RASP | `DD_APPSEC_ENABLED=true`, `DD_APPSEC_RASP_ENABLED=true` on all 4 Python services |
| Code Security (IAST) | `DD_IAST_ENABLED=true` on all 4 Python services |
| DBM | postgres with `pg_stat_statements` preload; `datadog` user in `init.sql`; `datadog/conf.d/postgres.d/conf.yaml` mounted into agent; `DD_DBM_PROPAGATION_MODE=full` on services |
| RUM + Session Replay | `frontend/site/js/rum.js` injected into every page, `sessionSampleRate: 100`, `sessionReplaySampleRate: 100`, `DD_RUM.setUser` on login, distributed tracing to backend |
| Source Code Integration | `DD_GIT_COMMIT_SHA` + `DD_GIT_REPOSITORY_URL` build args → container env → tagged on every span; stack traces link to GitHub |
| CI Visibility (Test Visibility) | `.github/workflows/ci.yml` runs `pytest tests/` → `datadog-ci junit upload --service shigoto-link` |
| CI Visibility (Pipeline Visibility) | Datadog GitHub App installed on the repo; every workflow run auto-ingested as pipeline/job/step spans |

All runtime containers carry `env:hellowork`.

## Environment variables

Written to `.env` (gitignored):

| Variable | Purpose |
|----------|---------|
| `DD_API_KEY` | Datadog Sandbox org API key — required |
| `DD_GIT_COMMIT_SHA` | Current commit SHA, baked into app images for Source Code links |
| `DD_GIT_REPOSITORY_URL` | `github.com/BryantWang0824/hello_works` |
| `FRONTEND_PORT` (optional) | Host port for the frontend (default `8080`) |

GitHub Actions uses the repo secret `DD_API_KEY` for the same purpose.

## Tests

```bash
pip install -r tests/requirements.txt
# Stack must be running (locally or via SSH tunnel to EC2)
BASE_URL=http://localhost:8080 pytest tests/ -v
```

6 smoke tests, including a regression test that job/42 (NULL `salary_min`) returns 200.
JUnit output is uploaded to Datadog Test Visibility in CI.
