# Docker Data Backup

SmartMarket FullStack uses a named PostgreSQL Docker volume for local data:

```text
smartmarket-postgres-data
```

The backend runs database migrations and seeds development data on startup when `ASPNETCORE_ENVIRONMENT=Development`.

Seeded live-mode credentials:

| Role | Email | Password | Purpose |
|---|---|---|---|
| Customer | `customer@smartmarket.dev` | `Password123!` | Customer catalog, cart, checkout, and order history review |
| Admin | `admin@smartmarket.dev` | `Password123!` | Admin product management review |

Seeded data includes:

- demo customer user;
- demo admin user;
- active products;
- unavailable/out-of-stock examples;
- customer cart items;
- customer order history with item snapshots.

## Create a Docker database backup

Start PostgreSQL first:

```bash
docker compose up -d postgres
```

Then create a local dump:

```bash
bash scripts/backup-docker-db.sh
```

The dump is written to:

```text
docker/database-backups/
```

Backup files are local runtime artifacts and are ignored by Git.

## Restore a Docker database backup

Start PostgreSQL first:

```bash
docker compose up -d postgres
```

Restore a dump:

```bash
bash scripts/restore-docker-db.sh docker/database-backups/<backup-file>.dump
```

Restart the API after restore if it was already running.

## Reset local data

To reset the local Docker database volume:

```bash
docker compose down -v
docker compose up -d postgres
```

Then start the API again. The Development seeder will recreate the demo data.

## Scope

This backup workflow is for local portfolio review and repeatable demo data. It is not a managed production backup system.
