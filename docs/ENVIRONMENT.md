# Environment

Environment variables for local full-stack runtime.

## Root `.env.example`

Copy to `.env` at the repository root for Docker Compose and shared reference.

| Variable | Purpose | Default |
|---|---|---|
| `POSTGRES_DB` | database name | `smartmarket` |
| `POSTGRES_USER` | database user | `postgres` |
| `POSTGRES_PASSWORD` | database password placeholder | `postgres` |
| `POSTGRES_PORT` | host port mapping | `5432` |
| `ASPNETCORE_ENVIRONMENT` | backend environment | `Development` |
| `ASPNETCORE_URLS` | backend bind URL inside container | `http://+:8080` |
| `SMARTMARKET_API_URL` | used by `scripts/check-fullstack.sh` | `http://localhost:5000` |
| `JWT_KEY` | JWT signing key | local placeholder |
| `JWT_ISSUER` | JWT issuer | `SmartMarket.Api` |
| `JWT_AUDIENCE` | JWT audience | `SmartMarket.Client` |
| `JWT_EXPIRATION_MINUTES` | token lifetime | `60` |
| `VITE_USE_MOCK_API` | frontend demo/live switch | `false` in root template |
| `VITE_SMARTMARKET_API_BASE_URL` | frontend API URL | `http://localhost:5000` |
| `VITE_API_BASE_URL` | fallback frontend API URL | `http://localhost:5000` |
| `VITE_APP_ENV` | frontend environment label | `development` |

## Docker Compose mapping

Root Compose maps environment variables to ASP.NET Core configuration keys:

| Root env | Backend config key |
|---|---|
| `JWT_KEY` | `Jwt__Key` |
| `JWT_ISSUER` | `Jwt__Issuer` |
| `JWT_AUDIENCE` | `Jwt__Audience` |
| `JWT_EXPIRATION_MINUTES` | `Jwt__ExpirationMinutes` |
| `POSTGRES_*` | `ConnectionStrings__DefaultConnection` |

## Backend local config

Primary files:

- `backend/src/SmartMarket.Api/appsettings.json`
- `backend/src/SmartMarket.Api/appsettings.Development.json`

Backend JWT section uses `Jwt:Key`, not `Jwt:Secret`.

## Frontend local config

Copy frontend template when working only in the frontend folder:

```bash
cp frontend/.env.example frontend/.env
```

Important frontend variables:

- `VITE_USE_MOCK_API=true` for demo mode
- `VITE_USE_MOCK_API=false` for live API mode
- `VITE_SMARTMARKET_API_BASE_URL=http://localhost:5000`

## Safety rules

- no real secrets in committed files
- no personal credentials
- no production URLs
- no fake deployment URLs

## Development seed data

The API seeds local review data when it runs with `ASPNETCORE_ENVIRONMENT=Development`.

| Variable | Default | Purpose |
|---|---|---|
| `SEED_ADMIN_EMAIL` | `admin@smartmarket.dev` | Admin login for live-mode review |
| `SEED_ADMIN_PASSWORD` | `Password123!` | Admin password for local review |
| `SEED_ADMIN_FIRST_NAME` | `Admin` | Admin first name |
| `SEED_ADMIN_LAST_NAME` | `User` | Admin last name |
| `DEMO_CUSTOMER_EMAIL` | `customer@smartmarket.dev` | Customer login documented for live-mode smoke checks |
| `DEMO_CUSTOMER_PASSWORD` | `Password123!` | Customer password documented for live-mode smoke checks |

The customer account and catalog/order data are seeded by the development database seeder. These values are local review credentials only.
