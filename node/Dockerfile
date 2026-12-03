# OpenBottle Node.js variant: terminal base + Node via NodeSource.
#
# VERSION is a major release line (20 LTS, 22 LTS, current). The
# NodeSource setup script pins the archive to that line.
ARG BASE_IMAGE=ghcr.io/fish-not-phish/ob-terminal:ubuntu-24.04
ARG VERSION=22
FROM ${BASE_IMAGE}

ENV DEBIAN_FRONTEND=noninteractive

ARG VERSION

RUN curl -fsSL https://deb.nodesource.com/setup_${VERSION}.x | bash - \
    && apt-get install -y --no-install-recommends nodejs \
    && rm -rf /var/lib/apt/lists/* \
    && node --version && npm --version

# Keep npm's cache in the workload home, off the system dirs.
ENV npm_config_cache=/sandbox/.npm

ENV SHELL=/usr/bin/zsh
