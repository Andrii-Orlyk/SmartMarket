#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

find backend -type d \( -name bin -o -name obj -o -name TestResults \) -prune -exec rm -rf {} + 2>/dev/null || true
rm -rf frontend/dist frontend/coverage frontend/coverage-report frontend/playwright-report frontend/test-results frontend/reports
find . -name ".DS_Store" -delete
rm -rf __MACOSX
find . -name "*.tsbuildinfo" -delete
rm -rf reports coverage coverage-report test-results playwright-report

if [ "${1:-}" = "--with-node-modules" ]; then
  rm -rf frontend/node_modules
fi

echo "Generated artifacts removed."
