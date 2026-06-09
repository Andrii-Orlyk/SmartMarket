# Demo Mode

Frontend demo mode runs the React app with MSW (Mock Service Worker) and does not require the backend.

## Enable demo mode

```bash
cd frontend
npm ci
npm run dev:mock
```

Equivalent environment:

```text
VITE_USE_MOCK_API=true
```

## Demo users

| Role | Email | Password |
|---|---|---|
| Customer | `customer@smartmarket.dev` | `Password123!` |
| Admin | `admin@smartmarket.dev` | `Password123!` |

## Demo data

MSW handlers provide:

- seeded products
- cart behavior
- checkout and order creation
- admin product create/update/deactivate flows

Implementation lives under `frontend/src/mocks/`.

## What demo mode proves

- frontend routing and page flow
- form validation and UI states
- client-side auth/session handling against mocked API responses
- e-commerce UX from catalog through admin product management

## What demo mode does not prove

- backend validation rules
- EF Core persistence
- JWT issuance from the real API
- PostgreSQL behavior
- live API/Web contract compatibility

Use live API mode for backend integration review.

## Relationship to live seed data

Frontend demo mode uses MSW and does not require the backend. Live API mode uses the backend Development seeder, which creates equivalent review credentials:

| Role | Email | Password |
|---|---|---|
| Customer | `customer@smartmarket.dev` | `Password123!` |
| Admin | `admin@smartmarket.dev` | `Password123!` |

This keeps demo-mode and live-mode review flows aligned while keeping the two modes technically separate.
