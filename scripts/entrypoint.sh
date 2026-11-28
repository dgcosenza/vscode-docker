#!/usr/bin/env bash
set -euo pipefail

mkdir -p /home/coder/.config/code-server /home/coder/.local/share/code-server /home/coder/project

# Support Docker secret files for PASSWORD
if [ -n "${PASSWORD_FILE:-}" ] && [ -r "${PASSWORD_FILE}" ]; then
  PASSWORD="$(tr -d '\r\n' < "${PASSWORD_FILE}")"
  export PASSWORD
elif [ -z "${PASSWORD:-}" ] && [ -z "${HASHED_PASSWORD:-}" ] && [ -r /run/secrets/vscode_password ]; then
  PASSWORD="$(tr -d '\r\n' < /run/secrets/vscode_password)"
  export PASSWORD
fi

PORT="${PORT:-8080}"
AUTH="${AUTH:-password}"

ARGS=(
  --bind-addr "0.0.0.0:${PORT}"
  --auth "${AUTH}"
  --disable-telemetry
  --disable-update-check
)

if [ -n "${PROXY_DOMAIN:-}" ]; then
  ARGS+=(--proxy-domain "${PROXY_DOMAIN}")
fi

if [ "$#" -gt 0 ]; then
  exec /usr/local/bin/code-server "${ARGS[@]}" "$@"
else
  exec /usr/local/bin/code-server "${ARGS[@]}" /home/coder/project
fi
