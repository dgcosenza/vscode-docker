#!/usr/bin/env bash
set -euo pipefail
IMAGE="${1:?Usage: $0 <image-ref>}"
CTR="vscode-smoke-$$"
TMPDIR="$(mktemp -d)"

cleanup() {
  docker rm -f "$CTR" >/dev/null 2>&1 || true
  rm -rf "$TMPDIR"
}
trap cleanup EXIT

printf 'smoke-test-password-123\n' > "${TMPDIR}/pw"
chmod 644 "${TMPDIR}/pw"

echo "==> Starting VS Code (code-server) container (non-root UID 1000, PASSWORD_FILE)"
docker run -d --name "$CTR" \
  --cap-drop ALL --security-opt no-new-privileges:true \
  -v "${TMPDIR}/pw:/run/secrets/vscode_password:ro" \
  -e AUTH="password" \
  -e PORT="8080" \
  "$IMAGE" >/dev/null

echo "==> Waiting for Docker HEALTHCHECK status=healthy"
for _ in $(seq 1 40); do
  st="$(docker inspect -f '{{.State.Health.Status}}' "$CTR")"
  [ "$st" = "healthy" ] && break
  sleep 1
done
if [ "$(docker inspect -f '{{.State.Health.Status}}' "$CTR")" != "healthy" ]; then
  docker logs "$CTR" || true
  exit 1
fi

echo "==> Verifying non-root execution, /healthz JSON, auth login gate, and version"
[ "$(docker exec "$CTR" id -u)" = "1000" ]
docker exec "$CTR" curl -fsS http://127.0.0.1:8080/healthz | grep '"lastHeartbeat"' >/dev/null
HTTP_CODE="$(docker exec "$CTR" curl -s -o /dev/null -w '%{http_code}' http://127.0.0.1:8080/)"
# Unauthenticated root redirects (302) to /login
[ "$HTTP_CODE" = "302" ]
docker exec "$CTR" code-server --version
if docker logs "$CTR" 2>&1 | grep "smoke-test-password-123" >/dev/null; then
  echo "ERROR: password leaked in container logs!" >&2
  exit 1
fi

echo "==> Negative healthcheck test (stopped code-server)"
if docker run --rm --entrypoint /usr/local/bin/vscode-healthcheck "$IMAGE"; then
  echo "ERROR: healthcheck passed with code-server stopped!" >&2
  exit 1
fi
echo "==> VS Code (code-server) smoke test PASSED."
