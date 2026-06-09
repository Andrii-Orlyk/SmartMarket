# Architecture

SmartMarket is one integrated full-stack repository. The backend API and React frontend are designed to run together in local live mode, with an optional MSW demo mode for UI-only review.

See [FULLSTACK_SYSTEM.md](FULLSTACK_SYSTEM.md) for the integrated system overview.

## Repository structure

```text
SmartMarket_FullStack/
  backend/          ASP.NET Core Web API, EF Core, PostgreSQL
  frontend/         React + TypeScript client
  docs/             full-stack documentation
  scripts/          verification and hygiene helpers
  .github/workflows CI
  docker-compose.yml local PostgreSQL + API runtime
```

## Responsibilities

### Backend (`backend/`)

- HTTP API for auth, products, cart, checkout, orders, admin products
- JWT authentication and admin authorization policy
- EF Core persistence against PostgreSQL
- validation, structured errors, Swagger in Development
- unit and integration tests

### Frontend (`frontend/`)

- React UI for the e-commerce flow
- TanStack Query for server state
- MSW demo mode for frontend-only review
- live API mode through Vite proxy to the local backend

### PostgreSQL

- local database for backend persistence
- started through Docker Compose or a local PostgreSQL install

## Runtime model

```text
React frontend
  ↓ HTTP (/api/*)
ASP.NET Core Web API
  ↓ EF Core
PostgreSQL
```

In Development, the frontend dev server proxies `/api` to `http://localhost:5000`, which avoids browser CORS issues during local full-stack work.

## Integration modes

| Mode | Backend | Frontend | Purpose |
|---|---|---|---|
| Demo | not required | MSW handlers | frontend UX and client logic review |
| Live API | required | real HTTP via proxy | full-stack integration review |
| Backend only | required | not required | API/Swagger/testing review |

## CI boundaries

GitHub Actions validates:

- backend restore/build/test
- frontend install/typecheck/lint/unit tests/build
- shell script syntax
- Docker Compose configuration

CI does not start a live full-stack runtime. Manual smoke checks are documented in `docs/FULLSTACK_RUNBOOK.md`.
