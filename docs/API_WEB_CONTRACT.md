# API/Web Contract

The frontend HTTP client in `frontend/src/api/smartMarketApi.ts` must match the backend controllers under `backend/src/SmartMarket.Api/Controllers/`.

The frontend must not fake unsupported backend actions.

## Base URL

| Context | Base URL |
|---|---|
| Frontend dev live mode | empty string (same-origin) with Vite proxy to `http://localhost:5000` |
| Frontend production build | `VITE_SMARTMARKET_API_BASE_URL` or `VITE_API_BASE_URL` |
| Backend local run | `http://localhost:5000` |
| Docker Compose API service | host `http://localhost:5000` mapped to container port `8080` |

## Authentication

| Endpoint | Method | Auth | Frontend usage |
|---|---|---|---|
| `/api/auth/register` | POST | anonymous | registration form |
| `/api/auth/login` | POST | anonymous | login form |
| `/api/auth/me` | GET | Bearer JWT | session bootstrap |

JWT is sent as `Authorization: Bearer <token>`.

Backend JWT settings:

- issuer: `SmartMarket.Api`
- audience: `SmartMarket.Client`
- signing key: `Jwt:Key`

## Products

| Endpoint | Method | Auth | Frontend usage |
|---|---|---|---|
| `/api/products` | GET | anonymous | catalog list with paging/filter query params |
| `/api/products/{id}` | GET | anonymous | product details |

Query params supported by backend: `search`, `minPrice`, `maxPrice`, `page`, `pageSize`.

## Admin products

Admin product **listing** uses the public catalog endpoint `GET /api/products`. The admin UI loads products from that endpoint and applies admin mutations through protected routes below.

There is no `GET /api/admin/products` listing contract. A GET request to `/api/admin/products` may return **405 Method Not Allowed** by design.

| Endpoint | Method | Auth | Frontend usage |
|---|---|---|---|
| `/api/products` | GET | anonymous | admin product listing (same as catalog) |
| `/api/admin/products` | POST | admin | create product |
| `/api/admin/products/{id}` | PUT | admin | update product |
| `/api/admin/products/{id}` | DELETE | admin | deactivate/remove product |

## Cart

| Endpoint | Method | Auth | Frontend usage |
|---|---|---|---|
| `/api/cart` | GET | user | cart page |
| `/api/cart/items` | POST | user | add to cart |
| `/api/cart/items/{id}` | PUT | user | update quantity |
| `/api/cart/items/{id}` | DELETE | user | remove line item |
| `/api/cart` | DELETE | user | clear cart |

## Checkout

| Endpoint | Method | Auth | Frontend usage |
|---|---|---|---|
| `/api/checkout` | POST | user | checkout page |

Checkout creates an order from the current cart. There is no real payment provider.

## Orders

| Endpoint | Method | Auth | Frontend usage |
|---|---|---|---|
| `/api/orders` | GET | user | order history |
| `/api/orders/{id}` | GET | user | order details |

## Admin orders

| Endpoint | Method | Auth | Frontend usage |
|---|---|---|---|
| `/api/admin/orders` | GET | admin | available in API client |
| `/api/admin/orders/{id}/status` | PATCH | admin | available in API client |

Admin order endpoints exist in the backend and API client. The current frontend UI focuses on admin product management.

## DTO alignment

Backend responses serialize to camelCase JSON. Frontend types in `frontend/src/types/api.ts` match the main DTO fields:

- auth: `token`
- user: `id`, `email`, `firstName`, `lastName`, `role`
- product: `id`, `name`, `description`, `sku`, `price`, `stockQuantity`, `isActive`, `createdAt`, `updatedAt`
- cart: `id`, `userId`, `items[]`, `totalAmount`
- order: `id`, `orderNumber`, `status`, `paymentStatus`, `totalAmount`, `createdAt`, `items[]`

## Error mapping

Backend returns structured errors:

```json
{
  "statusCode": 400,
  "code": "validation.failed",
  "message": "...",
  "errors": ["..."]
}
```

| HTTP status | Meaning | Example backend codes |
|---|---|---|
| 400 | validation error | `validation.failed`, `product.invalid_price` |
| 401 | sign in required | `auth.unauthorized`, `auth.invalid_credentials` |
| 403 | permission denied | `auth.forbidden` |
| 404 | resource not found | `product.not_found`, `order.not_found` |
| 409 | business conflict | `checkout.insufficient_stock`, `product.sku_exists` |
| 500 | server error | `server.error` |
| network unavailable | frontend cannot reach API | handled as client network error |

## Known contract notes

- Backend does not configure CORS. Local full-stack dev relies on the Vite `/api` proxy.
- `npm run preview` against a live backend may require additional CORS configuration that is not part of this portfolio scope.
- Demo mode uses MSW handlers and demo credentials that differ from backend seed credentials.
