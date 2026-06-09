# Full-Stack Proof

Evidence summary for local SmartMarket FullStack verification.

## Purpose

This document records what was verified locally for the full-stack portfolio project. It supports README demo evidence and release review. It does not claim remote CI success or hosted deployment.

## Verified local runtime

| Area | Result |
|---|---|
| Docker Compose config | Valid |
| PostgreSQL container | Healthy |
| API container | Running on `http://localhost:5000` |
| Health endpoint | `GET /health` returns 200 |
| Products endpoint | `GET /api/products` returns seeded products |

## Backend verification

Command: `bash scripts/check-backend.sh`

| Metric | Result |
|---|---|
| Restore/build | Passed |
| Unit tests | 11 passed |
| Integration tests | 33 passed |
| Total backend tests | 44 passed |

## Frontend verification

Command: `bash scripts/check-frontend.sh`

| Metric | Result |
|---|---|
| npm ci | Passed |
| typecheck | Passed |
| lint | Passed |
| Vitest | 155 passed |
| build | Passed |
| Playwright E2E | 9 passed, 1 live-only skipped |

## Docker runtime

Commands:

```bash
docker compose up -d postgres api
bash scripts/check-fullstack.sh
```

Verified:

- migrations and Development seed on startup
- customer and admin login via API
- seeded products, cart, and order history available

## Customer flow

Verified via API smoke and live browser review:

| Step | Evidence |
|---|---|
| Login | `customer@smartmarket.dev` / `Password123!` |
| `/api/auth/me` | 200, role `User` |
| `/api/cart` | 200, seeded cart items |
| `/api/orders` | 200, order `SM-DEMO-1001` |
| Live UI | catalog, cart, checkout page, orders pages |

Product details and checkout UI were verified during local demo evidence capture (see Visual evidence).

## Admin flow

Verified via API smoke and live browser review:

| Step | Evidence |
|---|---|
| Login | `admin@smartmarket.dev` / `Password123!` |
| `/api/auth/me` | 200, role `Admin` |
| Admin mutations | `POST /api/admin/products` succeeds for admin; customer receives 403 |
| Admin listing | Uses public `GET /api/products` (not `GET /api/admin/products`) |
| Live UI | `/admin/products` management page |

`GET /api/admin/products` returns 405 by design. Admin listing is not a separate endpoint.

## Visual evidence

Screenshots under `docs/assets/screenshots/` and optional demo video under `docs/assets/demo/` were captured from local live API mode using:

```bash
bash scripts/capture-demo-screenshots.sh
bash scripts/capture-demo-video.sh
```

Capture uses Playwright with:

- deterministic viewport (`1440x1000`)
- expected heading/text wait
- `networkidle` where appropriate
- additional **1500 ms stabilization delay** before each screenshot

| File | Content |
|---|---|
| `01-catalog-live.png` | Live catalog with seeded backend products |
| `02-product-details-live.png` | Product details from backend |
| `03-cart-live.png` | Customer cart with seeded items |
| `04-checkout-live.png` | Checkout confirmation page |
| `05-orders-live.png` | Customer order history |
| `06-admin-products-live.png` | Admin product management |
| `07-swagger-api.png` | Swagger UI (no tokens shown) |
| `smartmarket-fullstack-demo.mp4` | Functional live-mode flow (optional) |

Screenshots and video contain no JWTs, secrets, or `.env` values.

## Backup and restore

Commands:

```bash
bash scripts/backup-docker-db.sh
bash scripts/restore-docker-db.sh docker/database-backups/<backup-file>.dump
bash scripts/check-fullstack.sh
```

Verified locally:

- backup `.dump` file created under `docker/database-backups/`
- restore completed successfully
- customer/admin login and products remained available after restore

Backup files are gitignored and are not published to GitHub.

## What this proves

- backend and frontend build and test locally
- Docker PostgreSQL + API runtime works
- seeded customer and admin data works in live mode
- full-stack smoke script passes against running API
- local backup/restore workflow works for Docker database data
- live UI evidence exists for catalog through admin product management

## What this does not claim

- remote GitHub Actions is green (verify after push)
- production deployment or hosted demo URL
- real payment processing
- enterprise inventory or production security
- automated live full-stack E2E in CI
- complete manual browser regression on every release without re-running checks
