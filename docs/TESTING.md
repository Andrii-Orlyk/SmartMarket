# Testing

## Backend tests

Location: `backend/tests/`

```bash
bash scripts/check-backend.sh
```

Includes:

- unit tests for application/domain behavior
- integration tests for HTTP endpoints and persistence flows

## Frontend unit/integration tests

Location: `frontend/tests/`

```bash
bash scripts/check-frontend.sh
```

Includes:

- Vitest
- React Testing Library
- typecheck
- lint
- production build

## Playwright E2E smoke

Location: `frontend/tests/e2e/`

```bash
cd frontend
npm run test:e2e
```

Current E2E scope:

- app shell smoke
- route rendering
- login/register/not-found pages
- one live-auth test skipped by default

E2E runs against the frontend dev server. It does not require a live backend for the default smoke suite.

## Manual full-stack smoke

Requires backend + PostgreSQL running:

```bash
bash scripts/check-fullstack.sh
```

Then follow `docs/MANUAL_TEST_SCENARIOS.md`.

## CI coverage

GitHub Actions runs:

- backend restore/build/test
- frontend npm ci/typecheck/lint/test/build
- shell script syntax validation
- `docker compose config`

CI does not:

- start PostgreSQL and backend together with frontend for live E2E
- publish a hosted demo
- verify production deployment

## Optional commands

```bash
cd frontend && npm run test:watch
cd frontend && npm run test:e2e
bash scripts/clean-artifacts.sh
```

## Live seeded-data smoke

With Docker PostgreSQL and the API running, `scripts/check-fullstack.sh` verifies:

- `/health` or Swagger is reachable;
- public products endpoint returns success;
- seeded customer login works;
- seeded admin login works.

This validates that the seeded demo data is available for full-stack review.

## Live demo evidence capture

Capture real live-mode screenshots for GitHub evidence:

```bash
bash scripts/capture-demo-screenshots.sh
```

Requires Docker API runtime and writes PNG files to `docs/assets/screenshots/`.

Optional functional demo video:

```bash
bash scripts/capture-demo-video.sh
```

## Admin endpoint smoke note

`GET /api/admin/products` is not part of the admin listing contract. Admin listing uses `GET /api/products`. Protected admin routes handle mutations.
