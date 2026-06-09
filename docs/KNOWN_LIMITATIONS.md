# Known Limitations

Honest scope boundaries for SmartMarket FullStack.

## Runtime

- local portfolio runtime only
- no hosted production deployment in this repository
- no public demo URL unless you run it locally

## Payments and checkout

- no real payment provider
- checkout creates an order record without payment processing
- payment status fields are simplified portfolio modeling

## Inventory and commerce scope

- simplified inventory handling
- not a complete inventory management system
- no enterprise order fulfillment workflow

## Security

- local development credentials and JWT placeholders
- not production security hardening
- no complete production security review claim

## Integration

- frontend demo mode does not verify backend behavior
- live full-stack smoke may require manual steps
- CI validates backend and frontend separately
- backend has no CORS policy; local dev relies on Vite proxy
- direct browser calls from a production frontend build to the API may fail without additional CORS work

## Admin scope

- frontend UI focuses on admin product management
- admin product listing uses public `GET /api/products`; protected admin endpoints handle create, update, deactivate, and remove
- `GET /api/admin/products` is not part of the listing contract and may return 405 by design
- admin order endpoints exist in the API client but are not the primary UI focus

## Testing

- Playwright live-auth test is skipped by default
- full-stack E2E against live backend is manual, not CI-gated

## Documentation

- standalone backend and frontend docs remain inside imported folders for reference
- root `docs/` is the full-stack source of truth
