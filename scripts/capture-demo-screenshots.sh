#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "${ROOT}"

mkdir -p docs/assets/screenshots docs/assets/demo

echo "Starting PostgreSQL and API..."
docker compose up -d postgres api

echo "Waiting for API health..."
for _ in $(seq 1 30); do
  if curl -fsS http://localhost:5000/health >/dev/null 2>&1; then
    break
  fi
  sleep 2
done

if ! curl -fsS http://localhost:5000/health >/dev/null 2>&1; then
  echo "API did not become healthy at http://localhost:5000"
  exit 1
fi

echo "Installing frontend dependencies..."
cd frontend
npm ci

echo "Starting frontend live mode..."
npm run dev:live -- --host 127.0.0.1 --port 5173 &
FRONTEND_PID=$!

cleanup() {
  kill "${FRONTEND_PID}" 2>/dev/null || true
}
trap cleanup EXIT

for _ in $(seq 1 30); do
  if curl -fsS http://127.0.0.1:5173 >/dev/null 2>&1; then
    break
  fi
  sleep 2
done

echo "Capturing live demo screenshots with stabilization delay..."
CAPTURE_DEMO_EVIDENCE=1 PLAYWRIGHT_BASE_URL=http://127.0.0.1:5173 \
  npx playwright test tests/e2e/demo-evidence.spec.ts --project=chromium --workers=1

echo "Screenshots saved under docs/assets/screenshots/"
find ../docs/assets/screenshots -type f -exec ls -lh {} \;
