# CI

GitHub Actions workflow: `.github/workflows/ci.yml`

Triggers:

- push to `main`
- pull requests to `main`

## Jobs

### backend

- checkout
- setup .NET 8
- run `bash scripts/check-backend.sh`
  - `dotnet restore`
  - `dotnet build`
  - `dotnet test`

### frontend

- checkout
- setup Node.js 22 with npm cache
- run `bash scripts/check-frontend.sh`
  - `npm ci`
  - `npm run typecheck`
  - `npm run lint`
  - `npm run test`
  - `npm run build`

### scripts-and-compose

- checkout
- validate shell scripts with `bash -n scripts/*.sh`
- validate Docker Compose with `docker compose config`

## What CI proves

- backend compiles and tests pass on Linux
- frontend compiles, lints, tests, and builds on Linux
- root scripts are syntactically valid
- root Docker Compose file is valid

## What CI does not prove

- live frontend-to-backend integration
- manual browser review of the full e-commerce flow
- hosted deployment availability

Do not claim CI is passing until GitHub Actions has run successfully on the remote repository.

## Docker backup scripts

The backup and restore scripts are checked for Bash syntax in CI through `bash -n scripts/*.sh`. They are not executed in CI because they require a running local Docker database and are intended for local review/runtime data preservation.
