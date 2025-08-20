#!/usr/bin/env bash
set -euo pipefail

PORT="${PORT:-8080}"
HOST="${HOST:-0.0.0.0}"

export DOCKER_CONTAINER
export PUPPETEER_LAUNCH_OPTIONS

exec mcp-proxy npx -y @modelcontextprotocol/server-puppeteer --host "$HOST" --port "$PORT"

