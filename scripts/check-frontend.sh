#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/../frontend"

if [ ! -f package.json ]; then
  echo "frontend/package.json not found."
  exit 1
fi

npm ci
npm run typecheck
npm run lint
npm run test
npm run build

echo
echo "Frontend verification passed."
echo "Optional E2E (MSW demo smoke): cd frontend && npm run test:e2e"
echo "Live full-stack E2E is manual; see docs/TESTING.md."
