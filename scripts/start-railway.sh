#!/usr/bin/env bash
set -euo pipefail

export HERMES_HOME="${HERMES_HOME:-/data/hermes}"
mkdir -p "${HERMES_HOME}"

export API_SERVER_ENABLED="${API_SERVER_ENABLED:-true}"
export API_SERVER_HOST="${API_SERVER_HOST:-0.0.0.0}"
export API_SERVER_PORT="${API_SERVER_PORT:-${PORT:-8642}}"

if [[ "${HERMES_RAILWAY_ENABLE_PUBLIC_CALLBACK:-true}" != "false" && -z "${HERMES_MCP_OAUTH_PUBLIC_BASE_URL:-}" && -n "${RAILWAY_PUBLIC_DOMAIN:-}" ]]; then
  export HERMES_MCP_OAUTH_PUBLIC_BASE_URL="https://${RAILWAY_PUBLIC_DOMAIN}"
fi

if [[ -z "${API_SERVER_KEY:-}" ]]; then
  echo "API_SERVER_KEY must be set for Railway deployments." >&2
  exit 1
fi

echo "Starting Hermes gateway with API server on ${API_SERVER_HOST}:${API_SERVER_PORT}"
exec hermes gateway run --replace
