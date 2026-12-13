#!/usr/bin/env bash
set -euo pipefail
PORT="${PORT:-8080}"
curl -fsS --max-time 4 "http://127.0.0.1:${PORT}/healthz" | grep '"lastHeartbeat"' >/dev/null
