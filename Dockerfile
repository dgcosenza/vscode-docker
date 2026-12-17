# syntax=docker/dockerfile:1.7

ARG NODE_BASE=node:24-trixie-slim@sha256:83079001d4ca6bf276035aa1c7b819b9542fc87a858a4fdc52ccc014bbf92143
ARG DEBIAN_BASE=debian:13.8-slim@sha256:8aa5a7bf5a1955bddbe7d74fcdd0b91ab30e74362a8b73af672b0481b35b44a0
ARG CODE_SERVER_VERSION=4.146.0
ARG CODE_SERVER_SHA256_AMD64=cf7e82ca5fe1df664d43a43d900c3c9710f8f3403a5e8d0e18f6a12d10d7401b
ARG CODE_SERVER_SHA256_ARM64=3df88f7f1feecce3583ab0109c5f6bf14f90ae3a44939b4257ccd9850ef37a6e

# ---- Stage 1: fetch SHA-256-verified coder/code-server release & remediate vulnerable bundled JS deps ----
FROM ${NODE_BASE} AS builder

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG TARGETARCH
ARG CODE_SERVER_VERSION
ARG CODE_SERVER_SHA256_AMD64
ARG CODE_SERVER_SHA256_ARM64
ARG DEBIAN_FRONTEND=noninteractive

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates curl \
    && rm -rf /var/lib/apt/lists/* \
    && case "${TARGETARCH}" in \
         amd64) EXPECTED_SHA="${CODE_SERVER_SHA256_AMD64}" ;; \
         arm64) EXPECTED_SHA="${CODE_SERVER_SHA256_ARM64}" ;; \
         *) echo "Unsupported TARGETARCH: ${TARGETARCH}" >&2; exit 1 ;; \
       esac \
    && TARBALL="/tmp/code-server.tar.gz" \
    && curl -fsSLo "${TARBALL}" "https://github.com/coder/code-server/releases/download/v${CODE_SERVER_VERSION}/code-server-${CODE_SERVER_VERSION}-linux-${TARGETARCH}.tar.gz" \
    && echo "${EXPECTED_SHA}  ${TARBALL}" | sha256sum -c - \
    && mkdir -p /opt/code-server /tmp/patch-deps \
    && tar -xzf "${TARBALL}" --strip-components=1 -C /opt/code-server \
    && rm -f "${TARBALL}" \
    && cp -f /usr/local/bin/node /opt/code-server/lib/node \
    && chmod 0755 /opt/code-server/lib/node \
    && npm --prefix /tmp/patch-deps install --omit=dev --no-audit --no-fund "cross-spawn@^7.1.0" "katex@^0.18.2" "semver@^7.8.6" "tar@^8.1.0" "undici@^7.30.1" "ws@^8.23.1" "zod@^4.6.7" \
    && for pkg in cross-spawn katex semver tar undici ws zod; do \
         find /opt/code-server -type d -path "*/node_modules/${pkg}" -exec sh -c 'rm -rf "$1" && cp -a "$2" "$1"' _ {} "/tmp/patch-deps/node_modules/${pkg}" \; ; \
       done \
    && rm -rf /tmp/patch-deps /root/.npm

# ---- Stage 2: hardened, rootless Debian 13 runtime (no fixuid, no root) ----
FROM ${DEBIAN_BASE} AS runtime

ARG CODE_SERVER_VERSION
ARG BUILD_DATE=unknown
ARG IMAGE_REVISION=""
ARG IMAGE_SOURCE="https://github.com/dgcosenza/vscode-docker"
ARG DEBIAN_FRONTEND=noninteractive

LABEL org.opencontainers.image.title="VS Code Server (code-server, Debian 13)" \
      org.opencontainers.image.description="Hardened, rootless multi-arch VS Code in the browser (coder/code-server) on Debian 13 (trixie-slim) with 0 fixable CVEs, maintained by Daniel G. Cosenza from FNX Labs." \
      org.opencontainers.image.url="https://hub.docker.com/r/dgcosenza/vscode" \
      org.opencontainers.image.source="${IMAGE_SOURCE}" \
      org.opencontainers.image.documentation="${IMAGE_SOURCE}#readme" \
      org.opencontainers.image.version="${CODE_SERVER_VERSION}" \
      org.opencontainers.image.revision="${IMAGE_REVISION}" \
      org.opencontainers.image.created="${BUILD_DATE}" \
      org.opencontainers.image.licenses="MIT" \
      org.opencontainers.image.vendor="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.authors="Daniel G. Cosenza from FNX Labs" \
      io.github.dgcosenza.vscode.upstream_version="${CODE_SERVER_VERSION}"

RUN apt-get update \
    && apt-get -y upgrade \
    && apt-get install -y --no-install-recommends \
        ca-certificates \
        curl \
        git \
        less \
        libatomic1 \
        locales \
        nano \
        openssh-client \
        procps \
        tini \
        tzdata \
    && sed -i 's/^# *en_US.UTF-8/en_US.UTF-8/' /etc/locale.gen \
    && locale-gen \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/* \
    && groupadd --gid 1000 coder \
    && useradd --uid 1000 --gid 1000 --home-dir /home/coder --shell /bin/bash --create-home coder \
    && mkdir -p /home/coder/.config/code-server /home/coder/.local/share/code-server /home/coder/project \
    && chown -R 1000:1000 /home/coder

COPY --from=builder /opt/code-server /usr/lib/code-server
COPY --chmod=0755 scripts/entrypoint.sh /usr/local/bin/vscode-entrypoint
COPY --chmod=0755 scripts/healthcheck.sh /usr/local/bin/vscode-healthcheck

RUN ln -sf /usr/lib/code-server/bin/code-server /usr/local/bin/code-server

ENV LANG=en_US.UTF-8 \
    LC_ALL=en_US.UTF-8 \
    TZ=Etc/UTC \
    HOME=/home/coder \
    PORT=8080 \
    AUTH=password \
    PROXY_DOMAIN=""

WORKDIR /home/coder/project
VOLUME ["/home/coder/.config", "/home/coder/.local/share/code-server", "/home/coder/project"]
EXPOSE 8080/tcp

USER 1000:1000

HEALTHCHECK --interval=15s --timeout=5s --start-period=15s --retries=3 \
    CMD ["/usr/local/bin/vscode-healthcheck"]

ENTRYPOINT ["/usr/bin/tini", "--", "/usr/local/bin/vscode-entrypoint"]
