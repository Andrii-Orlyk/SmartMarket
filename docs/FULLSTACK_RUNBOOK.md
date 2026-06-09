# Full-Stack Runbook

Step-by-step guide for running SmartMarket FullStack locally.

## Prerequisites

- .NET 8 SDK
- Node.js 22+
- npm
- Docker (recommended for PostgreSQL)
- curl (for smoke script)

## 1. Copy environment template

```bash
cp .env.example .env
```

Adjust only if your local PostgreSQL credentials differ.

## 2. Start PostgreSQL

```bash
docker compose up -d postgres
```

Verify:

```bash
docker compose ps
```

## 3. Start backend API

Option A — local `dotnet run`:

```bash
cd backend/src/SmartMarket.Api
dotnet run
```

Option B — Docker Compose API service:

```bash
docker compose up -d api
```

Verify:

```bash
curl http://localhost:5000/health
curl "http://localhost:5000/api/products?page=1&pageSize=1"
```

Swagger: `http://localhost:5000/swagger`

## 4. Start frontend in live mode

```bash
cd frontend
npm ci
npm run dev:live
```

Open: `http://localhost:5173`

## 5. Smoke the integration

```bash
bash scripts/check-fullstack.sh
```

## 6. Manual flow review

Use the scenarios in `docs/MANUAL_TEST_SCENARIOS.md`:

1. register or login
2. browse catalog
3. open product details
4. add to cart
5. update quantity
6. checkout
7. view order history and order details
8. login as admin and manage products on `/admin/products`

Admin listing uses public `GET /api/products`. Protected admin endpoints handle mutations. `GET /api/admin/products` may return 405 by design.

## Demo-only path

If you only need frontend review:

```bash
cd frontend
npm ci
npm run dev:mock
```

No backend required.

## Troubleshooting

| Issue | Check |
|---|---|
| API connection refused | PostgreSQL running, backend started, port 5000 free |
| Frontend 401 on cart/checkout | user logged in |
| Admin routes blocked | admin account required |
| Proxy errors in dev console | backend not running while using `dev:live` |

## Demo data and Docker backup

The Development backend seeds review-ready data during startup:

| Role | Email | Password |
|---|---|---|
| Customer | `customer@smartmarket.dev` | `Password123!` |
| Admin | `admin@smartmarket.dev` | `Password123!` |

Use the customer account to review catalog, cart, checkout, and order history. Use the admin account to review product management.

Create a local PostgreSQL backup after the API has seeded data:

```bash
bash scripts/backup-docker-db.sh
```

Restore a backup:

```bash
bash scripts/restore-docker-db.sh docker/database-backups/<backup-file>.dump
```

See `docs/DOCKER_DATA_BACKUP.md` for details.

## Refresh demo evidence

```bash
bash scripts/capture-demo-screenshots.sh
bash scripts/capture-demo-video.sh
```
