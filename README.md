# SmartMarket FullStack

SmartMarket FullStack is a .NET + React full-stack portfolio project that combines an ASP.NET Core Web API backend and a React + TypeScript frontend into one local integration repository.

## Structure

```text
backend/     ASP.NET Core Web API
frontend/    React + TypeScript client
docs/        full-stack documentation
scripts/     verification helpers
```

## Quick start

```bash
cp .env.example .env
docker compose up -d postgres api
cd frontend && npm ci && npm run dev:live
```

See `docs/FULLSTACK_RUNBOOK.md` for the full local workflow.
