#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

if ! find backend -maxdepth 2 -name "*.sln" | grep -q .; then
  echo "Backend solution not found. Import SmartMarket_Lite_API into backend/ first."
  exit 1
fi

SLN=$(find backend -maxdepth 2 -name "*.sln" | head -n 1)
dotnet restore "$SLN"
dotnet build "$SLN" --no-restore
dotnet test "$SLN" --no-build
