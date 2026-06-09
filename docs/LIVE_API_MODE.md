# Live API Mode

Live API mode connects the frontend to the real ASP.NET Core backend.

## Requirements

- PostgreSQL running
- backend API running on `http://localhost:5000`
- frontend env configured for live mode

## Start live mode

```bash
cd frontend
npm ci
npm run dev:live
```

Environment:

```text
VITE_USE_MOCK_API=false
VITE_SMARTMARKET_API_BASE_URL=http://localhost:5000
```

## How requests reach the backend

During Vite development:

1. frontend calls `/api/...` on the dev server origin
2. Vite proxies `/api` to `http://localhost:5000`
3. backend handles the request and returns JSON

This avoids browser CORS issues in local development.

## Backend credentials for manual review

Development seed admin from backend config:

- email: `admin@smartmarket.dev`
- password: `Password123!`

You can also register a new customer account through the frontend registration page.

## Manual verification scenarios

See `docs/MANUAL_TEST_SCENARIOS.md` for the full list.

Minimum smoke:

```bash
bash scripts/check-fullstack.sh
```

Then in the browser:

1. login or register
2. browse products from the real database seed
3. add to cart and checkout
4. verify order history
5. login as admin and open `/admin/products`
6. confirm admin listing loads from `GET /api/products` and mutations use protected admin endpoints

Admin listing note: the admin UI does not call `GET /api/admin/products`. That route supports mutations only; GET may return 405 by design.

## CI note

GitHub Actions does not run live full-stack integration. CI validates backend and frontend separately.

The Playwright live-auth smoke test is skipped unless a backend is available and explicitly enabled for manual runs.

## Seeded live-mode credentials

When the API runs in Development mode, the database seeder creates review-ready users and data:

| Role | Email | Password |
|---|---|---|
| Customer | `customer@smartmarket.dev` | `Password123!` |
| Admin | `admin@smartmarket.dev` | `Password123!` |

The customer account can review catalog, cart, checkout, and order history. The admin account can review product management.

If Docker volume data is removed, start the API again after migrations; the Development seeder recreates the demo data.
