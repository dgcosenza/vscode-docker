#!/usr/bin/env bash
set -euo pipefail

WORKSPACE_DIR="/home/coder/project"
EXTRA_DIRS=()
if [ -w /home/coder/.config ] && [ -w /home/coder/.local/share/code-server ]; then
  mkdir -p /home/coder/.config/code-server /home/coder/.local/share/code-server
else
  echo "WARN: /home/coder/.config or /home/coder/.local/share/code-server is not writable by uid $(id -u):$(id -g) (host bind-mount likely owned by root; run 'chown -R 1000:1000 ./config ./data ./project' on host). Falling back to /tmp/code-server." >&2
  mkdir -p /tmp/code-server/config /tmp/code-server/data
  EXTRA_DIRS+=(--config /tmp/code-server/config/config.yaml --user-data-dir /tmp/code-server/data)
fi
if [ -w "${WORKSPACE_DIR}" ]; then
  mkdir -p "${WORKSPACE_DIR}"
else
  WORKSPACE_DIR="/tmp/code-server/project"
  mkdir -p "${WORKSPACE_DIR}"
fi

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
  "${EXTRA_DIRS[@]}"
)

if [ -n "${PROXY_DOMAIN:-}" ]; then
  ARGS+=(--proxy-domain "${PROXY_DOMAIN}")
fi

if [ "$#" -gt 0 ]; then
  exec /usr/local/bin/code-server "${ARGS[@]}" "$@"
else
  exec /usr/local/bin/code-server "${ARGS[@]}" "${WORKSPACE_DIR}"
fi
