# SmartMarket FullStack

## Summary

SmartMarket FullStack is a single-repository .NET + React full-stack portfolio project that combines an ASP.NET Core Web API backend and a React + TypeScript frontend into one integrated local system.

See [docs/FULLSTACK_SYSTEM.md](docs/FULLSTACK_SYSTEM.md) for how backend, frontend, Docker runtime, seeded data, and verification fit together.

It demonstrates an e-commerce flow:

```text
catalog → product details → cart → checkout → order → order history → admin product management
```

## Project boundary

This repository contains:

- ASP.NET Core Web API backend
- React + TypeScript frontend
- PostgreSQL local runtime configuration
- Docker Compose local runtime
- API/Web integration documentation
- local verification scripts
- automated tests
- CI workflow configuration
- public documentation and demo evidence

This repository does not include:

- real payment provider
- production deployment
- enterprise inventory system
- production security hardening
- full SaaS platform

## Architecture

```text
React frontend
  ↓ HTTP (/api/*)
ASP.NET Core Web API
  ↓ EF Core
PostgreSQL
```

## Main flow

| Step | Area | Notes |
|---|---|---|
| Catalog | `/products` | Public product listing from `GET /api/products` |
| Product details | `/products/:id` | Product detail from `GET /api/products/{id}` |
| Cart | `/cart` | Authenticated cart operations |
| Checkout | `/checkout` | Creates an order from the current cart |
| Order history | `/orders` | Customer order list and details |
| Admin products | `/admin/products` | Admin create/update/deactivate/remove via protected endpoints |

## Demo evidence

This repository includes local full-stack evidence captured from live API mode with Playwright stabilization delay before each screenshot.

| Evidence | File |
|---|---|
| Catalog | [docs/assets/screenshots/01-catalog-live.png](docs/assets/screenshots/01-catalog-live.png) |
| Product details | [docs/assets/screenshots/02-product-details-live.png](docs/assets/screenshots/02-product-details-live.png) |
| Cart | [docs/assets/screenshots/03-cart-live.png](docs/assets/screenshots/03-cart-live.png) |
| Checkout | [docs/assets/screenshots/04-checkout-live.png](docs/assets/screenshots/04-checkout-live.png) |
| Orders | [docs/assets/screenshots/05-orders-live.png](docs/assets/screenshots/05-orders-live.png) |
| Admin products | [docs/assets/screenshots/06-admin-products-live.png](docs/assets/screenshots/06-admin-products-live.png) |
| API | [docs/assets/screenshots/07-swagger-api.png](docs/assets/screenshots/07-swagger-api.png) |

Capture or refresh evidence:

```bash
bash scripts/capture-demo-screenshots.sh
bash scripts/capture-demo-video.sh
```

[SmartMarket FullStack demo video](docs/assets/demo/smartmarket-fullstack-demo.mp4)

See [docs/FULLSTACK_PROOF.md](docs/FULLSTACK_PROOF.md) for verification details.

## Demo and live modes

| Mode | Command | Backend required |
|---|---|---|
| Demo (MSW) | `cd frontend && npm run dev:mock` | No |
| Live API | `cd frontend && npm run dev:live` | Yes |
| Backend only | `docker compose up -d postgres api` | Yes |
| Full-stack local | backend + `npm run dev:live` | Yes |

In live mode, the Vite dev server proxies `/api` to `http://localhost:5000`.

## Demo and live credentials

### Live API mode (backend Development seed)

| Role | Email | Password | Review focus |
|---|---|---|---|
| Customer | `customer@smartmarket.dev` | `Password123!` | Catalog, cart, checkout, orders |
| Admin | `admin@smartmarket.dev` | `Password123!` | Admin product management |

Seeded data includes active products, out-of-stock examples, a customer cart, and customer order history.

### Demo mode (MSW)

Same email/password pair is used in MSW handlers for UI review without the backend.

## Run locally

### 1. Start backend

```bash
docker compose up -d postgres api
```

Or run the API locally after starting PostgreSQL:

```bash
cd backend/src/SmartMarket.Api
dotnet run
```

### 2. Frontend demo mode

```bash
cd frontend
npm ci
npm run dev:mock
```

### 3. Frontend live mode

With the API on port 5000:

```bash
cd frontend
npm ci
npm run dev:live
```

Open `http://localhost:5173`.

### 4. Verification

```bash
bash scripts/doctor.sh
bash scripts/check-backend.sh
bash scripts/check-frontend.sh
bash scripts/check-fullstack.sh
docker compose config
```

## Docker backup and restore

Local PostgreSQL backup and restore for Docker runtime data:

```bash
bash scripts/backup-docker-db.sh
bash scripts/restore-docker-db.sh docker/database-backups/<backup-file>.dump
```

Backup files are local runtime artifacts and are not intended for GitHub. See [docs/DOCKER_DATA_BACKUP.md](docs/DOCKER_DATA_BACKUP.md).

## Verification

| Check | Command |
|---|---|
| Tooling | `bash scripts/doctor.sh` |
| Backend | `bash scripts/check-backend.sh` |
| Frontend | `bash scripts/check-frontend.sh` |
| Full-stack smoke | `bash scripts/check-fullstack.sh` |
| Compose config | `docker compose config` |

CI workflow is configured in `.github/workflows/ci.yml`. Remote GitHub Actions status is verified only after push.

## Documentation

| Document | Purpose |
|---|---|
| [docs/FULLSTACK_SYSTEM.md](docs/FULLSTACK_SYSTEM.md) | Integrated full-stack system overview |
| [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) | Full-stack architecture |
| [docs/API_WEB_CONTRACT.md](docs/API_WEB_CONTRACT.md) | API/frontend contract |
| [docs/BACKEND.md](docs/BACKEND.md) | Backend overview |
| [docs/FRONTEND.md](docs/FRONTEND.md) | Frontend overview |
| [docs/FULLSTACK_RUNBOOK.md](docs/FULLSTACK_RUNBOOK.md) | End-to-end local runbook |
| [docs/ENVIRONMENT.md](docs/ENVIRONMENT.md) | Environment variables |
| [docs/DEMO_MODE.md](docs/DEMO_MODE.md) | Frontend demo mode |
| [docs/LIVE_API_MODE.md](docs/LIVE_API_MODE.md) | Live API integration |
| [docs/DOCKER_DATA_BACKUP.md](docs/DOCKER_DATA_BACKUP.md) | Docker PostgreSQL backup/restore |
| [docs/FULLSTACK_PROOF.md](docs/FULLSTACK_PROOF.md) | Local verification evidence |
| [docs/TESTING.md](docs/TESTING.md) | Test strategy |
| [docs/CI.md](docs/CI.md) | CI workflow |
| [docs/MANUAL_TEST_SCENARIOS.md](docs/MANUAL_TEST_SCENARIOS.md) | Manual review scenarios |
| [docs/REGRESSION_CHECKLIST.md](docs/REGRESSION_CHECKLIST.md) | Regression checklist |
| [docs/KNOWN_LIMITATIONS.md](docs/KNOWN_LIMITATIONS.md) | Project limitations |
| [docs/PR_RELEASE_LOG.md](docs/PR_RELEASE_LOG.md) | Release history |

## Standalone origins

- Backend: https://github.com/Andrii-Orlyk/SmartMarket_Lite_API
- Frontend: https://github.com/Andrii-Orlyk/SmartMarket_Lite_Web_Client

## Known limitations

- local portfolio runtime only
- no real payments
- no production deployment
- simplified inventory and checkout model
- CI validates backend and frontend separately, not live browser integration
- admin product listing uses public `GET /api/products`; protected admin endpoints handle mutations
- product details and checkout in live mode should be verified manually or via `bash scripts/capture-demo-screenshots.sh`

See [docs/KNOWN_LIMITATIONS.md](docs/KNOWN_LIMITATIONS.md) for the full list.
