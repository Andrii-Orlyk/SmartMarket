#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "${ROOT}"

mkdir -p docs/assets/demo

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

rm -rf test-results/playwright-output
mkdir -p test-results/playwright-output

echo "Recording functional demo video..."
CAPTURE_DEMO_VIDEO=1 PLAYWRIGHT_BASE_URL=http://127.0.0.1:5173 \
  npx playwright test tests/e2e/demo-video.spec.ts --project=chromium --workers=1 \
  --output=test-results/playwright-output

SOURCE_VIDEO=$(find test-results/playwright-output -name '*.webm' | head -1)
if [[ -z "${SOURCE_VIDEO}" ]]; then
  echo "No Playwright video was produced."
  exit 1
fi

TARGET_MP4="../docs/assets/demo/smartmarket-fullstack-demo.mp4"

if command -v ffmpeg >/dev/null 2>&1; then
  ffmpeg -y -i "${SOURCE_VIDEO}" -an -movflags +faststart "${TARGET_MP4}"
elif command -v brew >/dev/null 2>&1 && ! command -v ffmpeg >/dev/null 2>&1; then
  echo "ffmpeg not found. Attempting install via Homebrew..."
  brew install ffmpeg
  ffmpeg -y -i "${SOURCE_VIDEO}" -an -movflags +faststart "${TARGET_MP4}"
else
  echo "ffmpeg is required to produce docs/assets/demo/smartmarket-fullstack-demo.mp4"
  exit 1
fi

rm -rf test-results/playwright-output

echo "Demo video saved:"
ls -lh "${TARGET_MP4}"
