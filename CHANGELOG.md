# Changelog

All notable changes to this image are documented in this file.
Maintainer: **Daniel G. Cosenza from FNX Labs**.

<!-- changelog:auto -->

## [4.146.0] — 2026-11-28

### Automated Daily Build
- Verified components: code-server `4.146.0`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: no new upstream release since previous build; refreshed base OS and dependencies.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (28 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR): `dgcosenza/vscode@sha256:08c204db749a3825fb0c720d32113ba40a0f7808f9cbcc3c36170f029f7fbe65` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

---

## [4.146.0] — 2026-11-27

### Added
- Initial hardened multi-arch (`linux/amd64`, `linux/arm64`) Debian 13 (`trixie-slim`) VS Code Server (`code-server` `4.146.0`) image with SHA-256 tarball verification, patched bundled JS dependencies, rootless execution without `fixuid`, `/healthz` CI healthcheck, Cosign OIDC signing, SPDX/CycloneDX SBOMs, and SLSA Build L3 provenance.
