# Regression Checklist

Use before tagging a release or publishing to GitHub.

## Repository hygiene

- [ ] No `.env`, `.DS_Store`, `__MACOSX`, `node_modules`, `dist`, `bin/`, `obj/`
- [ ] No `docker/database-backups/*.dump` staged or tracked
- [ ] No local IDE or tool folders tracked
- [ ] `.gitignore` covers backups, artifacts, and raw demo recordings

## Documentation

- [ ] README matches run commands and credentials
- [ ] Admin listing documented as `GET /api/products`
- [ ] No overclaim wording (production-grade, enterprise, real payments)
- [ ] No self-rating wording in public docs
- [ ] CI described as configured, not green until remote Actions pass
- [ ] Demo evidence screenshots present under `docs/assets/screenshots/`
- [ ] Optional demo video present under `docs/assets/demo/` if included in release
- [ ] Refresh visual evidence before major public release:

```bash
bash scripts/capture-demo-screenshots.sh
bash scripts/capture-demo-video.sh
```

## Automated checks

```bash
bash scripts/doctor.sh
bash scripts/check-backend.sh
bash scripts/check-frontend.sh
docker compose config
docker compose up -d postgres api
bash scripts/check-fullstack.sh
```

- [ ] Backend tests pass
- [ ] Frontend typecheck/lint/test/build pass
- [ ] Full-stack smoke passes with API running

## Manual live flow (recommended)

With `npm run dev:live` and Docker API:

- [ ] Catalog loads backend products
- [ ] Product details opens from catalog
- [ ] Customer login works
- [ ] Cart shows seeded or updated items
- [ ] Checkout page loads with cart items
- [ ] Orders show history
- [ ] Admin login and `/admin/products` work

Or run:

```bash
bash scripts/capture-demo-screenshots.sh
bash scripts/capture-demo-video.sh
```

## Backup workflow

- [ ] `bash scripts/backup-docker-db.sh` creates local `.dump`
- [ ] Restore script works and smoke passes afterward
- [ ] Backup files removed before Git staging

## Git release

- [ ] Selective staging only (no `git add .`)
- [ ] Staged risk scan clean
- [ ] Ten tags present: `v0.1.0` … `v1.0.0`
- [ ] No Co-authored-by or tool trailers in commit messages
