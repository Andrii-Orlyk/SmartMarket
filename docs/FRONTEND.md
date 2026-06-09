# Frontend

SmartMarket FullStack frontend is a React + TypeScript client under `frontend/`.

## Stack

| Component | Technology |
|---|---|
| UI | React 19 + TypeScript |
| Build | Vite |
| Routing | React Router |
| Server state | TanStack Query |
| Forms | React Hook Form + Zod |
| Styling | Tailwind CSS |
| Demo API | MSW (Mock Service Worker) |
| Tests | Vitest, React Testing Library, Playwright |

## Features

- catalog and product details
- authentication (login/register)
- cart management
- checkout and order history
- admin product management UI

## Integration modes

| Mode | Command | Backend |
|---|---|---|
| Demo | `npm run dev:mock` | Not required (MSW) |
| Live API | `npm run dev:live` | Required on port 5000 |

Live mode calls `/api/*` on the dev server origin. Vite proxies those requests to `http://localhost:5000`.

## Admin product UI

The admin page at `/admin/products`:

- loads products from public `GET /api/products`
- creates/updates/deactivates/removes through protected admin endpoints

## Verify

```bash
bash scripts/check-frontend.sh
cd frontend && npm run test:e2e
```

## Related docs

- [DEMO_MODE.md](DEMO_MODE.md)
- [LIVE_API_MODE.md](LIVE_API_MODE.md)
- [API_WEB_CONTRACT.md](API_WEB_CONTRACT.md)

Standalone frontend reference docs remain under `frontend/docs/` for imported-project history. Root `docs/` is the full-stack source of truth.
