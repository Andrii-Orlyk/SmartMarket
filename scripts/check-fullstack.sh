#!/usr/bin/env bash
set -euo pipefail

API_URL=${SMARTMARKET_API_URL:-http://localhost:5000}
CUSTOMER_EMAIL=${DEMO_CUSTOMER_EMAIL:-customer@smartmarket.dev}
CUSTOMER_PASSWORD=${DEMO_CUSTOMER_PASSWORD:-Password123!}
ADMIN_EMAIL=${SEED_ADMIN_EMAIL:-admin@smartmarket.dev}
ADMIN_PASSWORD=${SEED_ADMIN_PASSWORD:-Password123!}

echo "Checking SmartMarket API at ${API_URL}"

if ! command -v curl >/dev/null 2>&1; then
  echo "curl not found; cannot run HTTP smoke check."
  exit 1
fi

if curl -fsS "${API_URL}/health" >/dev/null; then
  echo "Health endpoint reachable."
elif curl -fsS "${API_URL}/swagger/index.html" >/dev/null; then
  echo "Swagger reachable (health endpoint unavailable)."
else
  echo "API is not reachable at ${API_URL}."
  echo "Start PostgreSQL and the backend first. See docs/FULLSTACK_RUNBOOK.md."
  exit 1
fi

if curl -fsS "${API_URL}/api/products?page=1&pageSize=1" >/dev/null; then
  echo "Public products endpoint reachable."
else
  echo "Public products endpoint did not return success."
  exit 1
fi

login() {
  local email=$1
  local password=$2
  local label=$3
  local status

  status=$(curl -sS -o /tmp/smartmarket-login-response.json -w "%{http_code}" \
    -H "Content-Type: application/json" \
    -d "{\"email\":\"${email}\",\"password\":\"${password}\"}" \
    "${API_URL}/api/auth/login")

  if [ "${status}" != "200" ]; then
    echo "${label} login failed with HTTP ${status}."
    echo "Response:"
    cat /tmp/smartmarket-login-response.json || true
    exit 1
  fi

  echo "${label} login succeeded (${email})."
}

login "${CUSTOMER_EMAIL}" "${CUSTOMER_PASSWORD}" "Customer"
login "${ADMIN_EMAIL}" "${ADMIN_PASSWORD}" "Admin"

echo "Full-stack smoke precondition passed: API, products, customer login, and admin login are reachable."
