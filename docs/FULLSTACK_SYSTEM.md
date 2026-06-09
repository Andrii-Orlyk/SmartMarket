# Full-Stack System

SmartMarket is one integrated full-stack portfolio repository. It is not two separate projects copied into one folder without integration.

## What this repository is

| Layer | Location | Role |
|---|---|---|
| Backend API | `backend/` | ASP.NET Core Web API, JWT auth, EF Core, PostgreSQL |
| Frontend client | `frontend/` | React + TypeScript UI for the e-commerce flow |
| Local runtime | `docker-compose.yml` | PostgreSQL + API containers for local review |
| Integration docs | `docs/` | API/Web contract, runbook, proof, testing |
| Verification | `scripts/` | Backend, frontend, and full-stack smoke checks |

## Integrated flow

```text
catalog → product details → cart → checkout → order → order history → admin product management
```

The frontend consumes the backend in **live API mode** through the Vite `/api` proxy. In **demo mode**, MSW handlers simulate API responses for UI-only review.

## Backend responsibilities

- user registration and login
- public product catalog and product details
- authenticated cart operations
- checkout that creates orders from cart snapshots
- customer order history
- admin product create, update, deactivate, and remove

Admin product **listing** uses public `GET /api/products`. Protected admin routes handle mutations. `GET /api/admin/products` is not a listing endpoint and may return 405 by design.

## Frontend responsibilities

- catalog, product details, cart, checkout, orders UI
- authentication and protected routes
- admin product management UI
- MSW demo mode and live API mode

## Local runtime

Docker Compose starts PostgreSQL and the API. Development seed data provides:

| Role | Email | Password |
|---|---|---|
| Customer | `customer@smartmarket.dev` | `Password123!` |
| Admin | `admin@smartmarket.dev` | `Password123!` |

Seeded data includes products, out-of-stock examples, a customer cart, and order history.

## Verification and demo evidence

| Check | Command |
|---|---|
| Backend | `bash scripts/check-backend.sh` |
| Frontend | `bash scripts/check-frontend.sh` |
| Full-stack smoke | `bash scripts/check-fullstack.sh` |
| Screenshots | `bash scripts/capture-demo-screenshots.sh` |
| Demo video | `bash scripts/capture-demo-video.sh` |

Screenshots and optional demo video are captured from **live API mode** using Playwright with page stabilization delay before each capture.

## What this repository does not claim

- production deployment
- real payment processing
- enterprise inventory
- production security hardening
- remote CI green status before GitHub Actions runs after push

See [KNOWN_LIMITATIONS.md](KNOWN_LIMITATIONS.md) and [FULLSTACK_PROOF.md](FULLSTACK_PROOF.md).

## Related docs

- [ARCHITECTURE.md](ARCHITECTURE.md)
- [API_WEB_CONTRACT.md](API_WEB_CONTRACT.md)
- [FULLSTACK_RUNBOOK.md](FULLSTACK_RUNBOOK.md)
- [DEMO_MODE.md](DEMO_MODE.md)
- [LIVE_API_MODE.md](LIVE_API_MODE.md)
