# Backend

SmartMarket FullStack backend is an ASP.NET Core Web API under `backend/`.

## Stack

| Component | Technology |
|---|---|
| API | ASP.NET Core Web API (.NET 8) |
| Persistence | EF Core + PostgreSQL |
| Auth | JWT + role-based authorization |
| Tests | xUnit unit and integration tests |
| API docs | Swagger/OpenAPI in Development |
| Container | Dockerfile at `backend/src/SmartMarket.Api/Dockerfile` |

## Features

- user registration and login
- product catalog with paging and filters
- cart add/update/remove/clear
- checkout that creates orders from cart snapshots
- order history and order details
- admin product create/update/deactivate/remove

## Admin product endpoints

- **Listing:** public `GET /api/products` (used by admin UI)
- **Mutations:** `POST`, `PUT`, `DELETE` on `/api/admin/products`
- `GET /api/admin/products` is not a listing endpoint and may return 405 by design

## Development seed

When `ASPNETCORE_ENVIRONMENT=Development`, the API applies migrations and seeds:

- customer: `customer@smartmarket.dev` / `Password123!`
- admin: `admin@smartmarket.dev` / `Password123!`
- products, cart items, and order history for review

## Verify

```bash
bash scripts/check-backend.sh
```

## Related docs

- [API_WEB_CONTRACT.md](API_WEB_CONTRACT.md)
- [ENVIRONMENT.md](ENVIRONMENT.md)
- [DOCKER_DATA_BACKUP.md](DOCKER_DATA_BACKUP.md)

Standalone backend reference docs remain under `backend/docs/` for imported-project history. Root `docs/` is the full-stack source of truth.
