# The toolchain of the changed-files check and the reminder hook test, at the versions of .github/workflows/checks.yml.
# Each image is a multi-platform index pinned by digest, so the container runs natively on arm64 and amd64 hosts.
FROM docker.io/rhysd/actionlint:1.7.12@sha256:b1934ee5f1c509618f2508e6eb47ee0d3520686341fec936f3b79331f9315667 AS actionlint
FROM ghcr.io/zizmorcore/zizmor:1.31.1@sha256:42d409dbb851d4c5d35a058cf042b828bea1e3f2884378c526eb0974780e18d9 AS zizmor

FROM docker.io/library/debian:trixie-20261123-slim@sha256:8aa5a7bf5a1955bddbe7d74fcdd0b91ab30e74362a8b73af672b0481b35b44a0
# actionlint and shellcheck are static binaries; zizmor needs glibc 2.28 or later and libgcc_s.
COPY --from=actionlint /usr/local/bin/actionlint /usr/local/bin/shellcheck /usr/local/bin/
COPY --from=zizmor /usr/bin/zizmor /usr/local/bin/zizmor
# uid 1000: devcontainer.json maps the host user to it, so the project mount stays writable.
RUN useradd --create-home --uid 1000 --user-group dev
USER dev
