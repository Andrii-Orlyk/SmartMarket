#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

echo "SmartMarket FullStack doctor"
echo "Root: $ROOT"
echo

echo "Repository structure:"
for path in backend frontend docs scripts .github/workflows docker-compose.yml .env.example README.md; do
  if [ -e "$path" ]; then
    echo "  [ok] $path"
  else
    echo "  [missing] $path"
  fi
done
echo

echo "Tooling:"
if command -v dotnet >/dev/null 2>&1; then
  echo "  dotnet: $(dotnet --version)"
else
  echo "  dotnet: not found"
fi

if command -v node >/dev/null 2>&1; then
  echo "  node: $(node --version)"
else
  echo "  node: not found"
fi

if command -v npm >/dev/null 2>&1; then
  echo "  npm: $(npm --version)"
else
  echo "  npm: not found"
fi

if command -v docker >/dev/null 2>&1; then
  echo "  docker: $(docker --version)"
else
  echo "  docker: not found (optional for postgres/api compose)"
fi
echo

SLN=$(find backend -maxdepth 2 -name "*.sln" | head -n 1 || true)
if [ -n "$SLN" ]; then
  echo "Backend solution: $SLN"
else
  echo "Backend solution: missing"
fi

if [ -f frontend/package.json ]; then
  echo "Frontend package: frontend/package.json"
else
  echo "Frontend package: missing"
fi
