# VS Code Server (`code-server`) - Hardened Debian 13 (trixie-slim) Browser IDE

[![Daily CI](https://github.com/dgcosenza/vscode-docker/actions/workflows/daily.yml/badge.svg)](https://github.com/dgcosenza/vscode-docker/actions/workflows/daily.yml)
[![OpenSSF Scorecard Workflow](https://github.com/dgcosenza/vscode-docker/actions/workflows/scorecard.yml/badge.svg)](https://github.com/dgcosenza/vscode-docker/actions/workflows/scorecard.yml)
[![Gitleaks Secret Scan](https://github.com/dgcosenza/vscode-docker/actions/workflows/gitleaks.yml/badge.svg)](https://github.com/dgcosenza/vscode-docker/actions/workflows/gitleaks.yml)
[![Public Content Check](https://github.com/dgcosenza/vscode-docker/actions/workflows/public-check.yml/badge.svg)](https://github.com/dgcosenza/vscode-docker/actions/workflows/public-check.yml)
[![Static Security](https://github.com/dgcosenza/vscode-docker/actions/workflows/static-security.yml/badge.svg)](https://github.com/dgcosenza/vscode-docker/actions/workflows/static-security.yml)
[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/dgcosenza/vscode-docker/badge)](https://scorecard.dev/viewer/?uri=github.com/dgcosenza/vscode-docker)
[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/17214/badge)](https://www.bestpractices.dev/projects/17214)

[![Trivy + Grype CVEs](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fvscode%2Fcves.json&logo=trivy&logoColor=white)](https://github.com/dgcosenza/vscode-docker/security/code-scanning)
[![Supply Chain: Cosign + SLSA L3 + SBOM](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fvscode%2Fsupply-chain.json)](https://github.com/dgcosenza/vscode-docker/attestations)
[![Rootless Runtime](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fvscode%2Frootless.json&logo=linux&logoColor=white)](https://github.com/dgcosenza/vscode-docker/blob/main/Dockerfile)
[![SBOM: SPDX + CycloneDX](https://img.shields.io/badge/SBOM-SPDX%20%2B%20CycloneDX-0A7BBB?logo=spdx&logoColor=white)](https://github.com/dgcosenza/vscode-docker/releases/latest)
[![Base OS](https://img.shields.io/badge/base-Debian%2013%20(trixie--slim)-A81D33?logo=debian&logoColor=white)](https://github.com/dgcosenza/vscode-docker/blob/main/Dockerfile)
[![Architectures](https://img.shields.io/badge/arch-amd64%20%7C%20arm64-007ec6?logo=linux&logoColor=white)](https://github.com/dgcosenza/vscode-docker#supported-architectures)
[![Healthcheck: CI Verified](https://img.shields.io/badge/healthcheck-CI%20verified-brightgreen?logo=docker&logoColor=white)](https://github.com/dgcosenza/vscode-docker#healthcheck)
[![Renovate Enabled](https://img.shields.io/badge/renovate-enabled-1A1F6C?logo=renovate&logoColor=white)](https://github.com/dgcosenza/vscode-docker/blob/main/renovate.json)
[![Dependabot Enabled](https://img.shields.io/badge/dependabot-enabled-025E8C?logo=dependabot&logoColor=white)](https://github.com/dgcosenza/vscode-docker/blob/main/.github/dependabot.yml)
[![Daily Rebuilds](https://img.shields.io/badge/rebuilds-daily-2088FF?logo=githubactions&logoColor=white)](https://github.com/dgcosenza/vscode-docker/actions/workflows/daily.yml)

[![Latest Release](https://img.shields.io/github/v/release/dgcosenza/vscode-docker?label=version&logo=github)](https://github.com/dgcosenza/vscode-docker/releases/latest)
[![Release Date](https://img.shields.io/github/release-date/dgcosenza/vscode-docker?label=released&logo=github)](https://github.com/dgcosenza/vscode-docker/releases/latest)
[![Last Commit](https://img.shields.io/github/last-commit/dgcosenza/vscode-docker?logo=github)](https://github.com/dgcosenza/vscode-docker/commits/main)
[![Docker Pulls](https://img.shields.io/docker/pulls/dgcosenza/vscode?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/vscode)
[![Docker Image Size](https://img.shields.io/docker/image-size/dgcosenza/vscode/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/vscode)
[![Registries: Docker Hub + GHCR + GitLab](https://img.shields.io/badge/registries-Docker%20Hub%20%2B%20GHCR%20%2B%20GitLab-2496ED?logo=docker&logoColor=white)](https://github.com/dgcosenza/vscode-docker/pkgs/container/vscode)
[![Packaging License: MIT](https://img.shields.io/badge/packaging-MIT-blue?logo=opensourceinitiative&logoColor=white)](https://github.com/dgcosenza/vscode-docker/blob/main/LICENSE)
[![Upstream License](https://img.shields.io/badge/upstream-MIT-green?logo=opensourceinitiative&logoColor=white)](https://github.com/coder/code-server/blob/main/LICENSE)
[![GitHub Issues](https://img.shields.io/github/issues/dgcosenza/vscode-docker?logo=github)](https://github.com/dgcosenza/vscode-docker/issues)
[![FNX Labs Catalog](https://img.shields.io/badge/catalog-FNX%20Labs-0b1020?logo=githubpages&logoColor=white)](https://dgcosenza.github.io/)
[![Retention Policy](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcatalog%2Fretention.json)](https://dgcosenza.github.io/#retention-policy)

> **What it is for (DevOps, Git & Tooling):** Browser-accessible Visual Studio Code IDE (code-server) so you can develop, debug, and run remote terminal workspaces on any server from a tablet or browser.

A hardened, rootless multi-arch **Visual Studio Code in the browser** image powered by SHA-256-verified official [`coder/code-server`](https://github.com/coder/code-server) releases on **Debian 13 (`trixie-slim`)** - maintained by **Daniel G. Cosenza from FNX Labs**.

- **Docker Hub:** [`dgcosenza/vscode`](https://hub.docker.com/r/dgcosenza/vscode)
- **GitHub Container Registry (GHCR):** [`ghcr.io/dgcosenza/vscode`](https://github.com/dgcosenza/vscode-docker/pkgs/container/vscode) (identical signed multi-arch digest)
- **GitLab Container Registry:** [`registry.gitlab.com/dgcosenza/containers/vscode`](https://gitlab.com/dgcosenza/containers/container_registry/13089877) (identical signed digest)
- **Source Repository:** [`dgcosenza/vscode-docker`](https://github.com/dgcosenza/vscode-docker)

## Overview

`dgcosenza/vscode` is a drop-in, zero-fixable-CVE replacement for `codercom/code-server`. It verifies official `coder/code-server` release tarballs by exact SHA-256 digest, replaces the bundled Node.js runtime with the latest patched Node 24 LTS binary (matching ABI), remediates vulnerable bundled JavaScript dependencies (`katex`, `undici`, `zod`), removes legacy Go 1.20 `fixuid`, runs strictly as non-root `coder` (`UID/GID 1000:1000`) under `tini` PID 1 with telemetry and upstream update pings disabled, supports Docker secret files (`PASSWORD_FILE` / `/run/secrets/vscode_password`), and probes `/healthz` (`lastHeartbeat` JSON).

## Current Versions

<!-- versions:start -->
| Component | Resolved Version |
| --- | --- |
| code-server | `4.151.0` |
| Base OS | `Debian 13.8 (trixie-slim)` |
| Architectures | `linux/amd64, linux/arm64` |
| Uncompressed size (per arch) | `amd64: 306.3 MB, arm64: 854.1 MB` |
| Last verified build (UTC) | `2027-01-01` |
| Published multi-arch digest | `dgcosenza/vscode@sha256:4b3a8e3c2c48f820438ad50db87ae66dbf59704d885e74842c7a1a48e3f66b31` |
| GHCR mirror | `ghcr.io/dgcosenza/vscode@sha256:4b3a8e3c2c48f820438ad50db87ae66dbf59704d885e74842c7a1a48e3f66b31` |
| GitLab mirror | `registry.gitlab.com/dgcosenza/containers/vscode@sha256:4b3a8e3c2c48f820438ad50db87ae66dbf59704d885e74842c7a1a48e3f66b31` |
| Supply chain | Cosign OIDC signed + SPDX & CycloneDX SBOM attestations + SLSA Build L3 provenance |
| Security gate (Trivy + Grype on SBOM) | **0 fixable findings of any severity** (36 upstream-unfixed) |
<!-- versions:end -->

## Supported Tags

Identical signed multi-arch digests are published to **Docker Hub** (`dgcosenza/vscode`), **GHCR** (`ghcr.io/dgcosenza/vscode`), and **GitLab Container Registry** (`registry.gitlab.com/dgcosenza/containers/vscode`).

| Tag | Policy | Description |
| --- | --- | --- |
| `latest` | Moving | Latest verified multi-arch build passing all CVE, Dive, and smoke gates. |
| `<version>` (e.g. `4.146.0`) | Moving | Latest verified build for that `code-server` release. |
| `<version>-<YYYYMMDD>` | **Immutable** | Date-stamped daily security rebuild. |
| `sha-<short>` | **Immutable** | Git commit tag from this repository. |

**Retention policy:** Floating/series tags (`latest`, version series) and GitHub Releases are kept indefinitely; current + 2 prior upstream versions are protected; daily `*-YYYYMMDD` snapshots are retained for **30 days** (min 14) and `sha-*` tags for **14 days** (min 7), pruned weekly on Sundays - see the [FNX Labs Retention & Cleanup Policy](https://dgcosenza.github.io/#retention-policy).
## Supported Architectures

| Architecture | Status | Verification |
| --- | --- | --- |
| `linux/amd64` | **Published & natively tested** | Live `/healthz` + auth redirect smoke test, Dive >= 95%, Trivy + Grype 0 fixable CVEs, Cosign OIDC, SLSA L3. |
| `linux/arm64` | **Published & natively tested** | Live `/healthz` + auth redirect smoke test, Dive >= 95%, Trivy + Grype 0 fixable CVEs, Cosign OIDC, SLSA L3. |

## Quick Start

> **Volume ownership note:** `docker-compose.example.yml` defaults to a named Docker volume so non-root runtime permissions (`1000:1000`) are initialized automatically; if switching to a host bind mount, pre-create the directory owned by `1000:1000` (`mkdir -p ./data && chown 1000:1000 ./data`) before `docker compose up -d`.

```bash
mkdir -p ./config ./data ./project ./secrets && chown 1000:1000 ./config ./data ./project
openssl rand -base64 24 > ./secrets/vscode_password.txt
chmod 600 ./secrets/vscode_password.txt

docker run -d --name vscode --restart unless-stopped \
  --cap-drop ALL --security-opt no-new-privileges:true \
  -p 127.0.0.1:8080:8080 \
  -v "$(pwd)/secrets/vscode_password.txt:/run/secrets/vscode_password:ro" \
  -v "$(pwd)/config:/home/coder/.config" \
  -v "$(pwd)/data:/home/coder/.local/share/code-server" \
  -v "$(pwd)/project:/home/coder/project" \
  dgcosenza/vscode:latest
```

Open `http://127.0.0.1:8080/`.

## Compose Example

See [`docker-compose.example.yml`](https://github.com/dgcosenza/vscode-docker/blob/main/docker-compose.example.yml).

## Configuration

| Variable | Default | Description |
| --- | --- | --- |
| `PORT` | `8080` | Internal HTTP listening port. |
| `AUTH` | `password` | Authentication mode (`password` or `none` when behind an authenticating proxy). |
| `PASSWORD_FILE` | *(empty)* | Path to secret file containing the login password (also auto-reads `/run/secrets/vscode_password`). |
| `PASSWORD` | *(empty)* | Plaintext login password (prefer `PASSWORD_FILE` or `HASHED_PASSWORD`). |
| `HASHED_PASSWORD` | *(empty)* | Argon2/SHA-256 password hash accepted natively by `code-server`. |
| `PROXY_DOMAIN` | *(empty)* | Optional proxy domain passed to `--proxy-domain` for port-forwarding subdomains. |
| `TZ` | `Etc/UTC` | Container timezone. |

**Ports:** `8080/tcp`. **Volumes:** `/home/coder/.config`, `/home/coder/.local/share/code-server`, `/home/coder/project` (owned by `1000:1000`). **User:** `coder` (`UID/GID 1000:1000`). **PID 1:** `tini`.

## Healthcheck

```dockerfile
HEALTHCHECK --interval=15s --timeout=5s --start-period=15s --retries=3 \
  CMD ["/usr/local/bin/vscode-healthcheck"]
```

Probes `http://127.0.0.1:${PORT}/healthz` and verifies HTTP `200` with code-server's JSON heartbeat payload (`"lastHeartbeat"`). Tested on `amd64` and `arm64`; do not disable in Compose.

## Upgrade / Migration from `codercom/code-server`

1. Ensure mounted `/home/coder/.config`, `/home/coder/.local/share/code-server`, and `/home/coder/project` are owned by `1000:1000`.
2. Switch the image to `dgcosenza/vscode@sha256:<digest>` and pass `PASSWORD_FILE=/run/secrets/vscode_password` (or existing `PASSWORD`/`HASHED_PASSWORD`).

## Supply-Chain Verification

```bash
cosign verify \
  --certificate-identity-regexp="^https://github\.com/dgcosenza/vscode-docker/\.github/workflows/daily\.yml@refs/heads/main$" \
  --certificate-oidc-issuer="https://token.actions.githubusercontent.com" \
  ghcr.io/dgcosenza/vscode:latest

# Identical signed digests are also verifiable on Docker Hub (dgcosenza/vscode:latest) and GitLab (registry.gitlab.com/dgcosenza/containers/vscode:latest)

gh attestation verify oci://ghcr.io/dgcosenza/vscode:latest --owner dgcosenza
```

## Security

- **0 fixable vulnerabilities of any severity:** Hard-gated by **Trivy** (`UNKNOWN`–`CRITICAL`, `--ignore-unfixed`, exit 1) and **Grype** on Syft SPDX SBOM (`--only-fixed --fail-on negligible`) across OS packages and bundled Node libraries on both `amd64` and `arm64`.
- **No legacy `fixuid` SUID binary:** Eliminates dozens of historical Go stdlib CVEs and privilege-escalation surface by running natively as UID/GID `1000:1000` with `cap_drop: [ALL]` and `no-new-privileges:true`.
- **SHA-256 verified upstream tarballs:** Every build validates exact per-architecture GitHub release digests before extraction.
- Report issues via [`SECURITY.md`](https://github.com/dgcosenza/vscode-docker/blob/main/SECURITY.md).

## Build Locally

```bash
docker buildx build --platform linux/amd64 --load -t dgcosenza/vscode:local .
./tests/smoke.sh dgcosenza/vscode:local
```

## Update Policy

[`.github/workflows/daily.yml`](https://github.com/dgcosenza/vscode-docker/blob/main/.github/workflows/daily.yml) runs daily at **05:51 UTC** with `--no-cache`: resolves latest `coder/code-server` release + per-arch SHA-256 checksums and `debian:13.8-slim` digest; patches bundled npm dependencies; runs live `/healthz` + auth smoke + Dive + Trivy + Grype gates on `amd64` and `arm64`; publishes identical Cosign-signed SLSA L3 digests to Docker Hub, GHCR, and GitLab Container Registry; syncs docs & Hub overview; and manages a single `ci-failure` issue.

## Design Decisions

- **Targeted dependency remediation on official `code-server` releases:** Keeps full upstream VS Code Web compatibility while enforcing 0 fixable CVEs across all bundled libraries.
- **Telemetry and update checks disabled by default:** Minimizes unsolicited outbound network requests in private environments.

## License

- **Packaging, scripts, workflows, and documentation (`packaging: MIT`):** [MIT License](https://github.com/dgcosenza/vscode-docker/blob/main/LICENSE) - copyright **Daniel G. Cosenza from FNX Labs**.
- **Upstream `coder/code-server` (`upstream: MIT`):** [MIT License](https://github.com/coder/code-server/blob/main/LICENSE). See [`THIRD-PARTY-NOTICES.md`](https://github.com/dgcosenza/vscode-docker/blob/main/THIRD-PARTY-NOTICES.md).

## Credits

Maintained by **Daniel G. Cosenza from FNX Labs**. Upstream: [coder/code-server](https://github.com/coder/code-server).
