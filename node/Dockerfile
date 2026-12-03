# OpenBottle Node.js variant: terminal base + Node 22 LTS via NodeSource.
ARG BASE_IMAGE=ghcr.io/fish-not-phish/ob-terminal:24.04
FROM ${BASE_IMAGE}

ENV DEBIAN_FRONTEND=noninteractive

RUN curl -fsSL https://deb.nodesource.com/setup_22.x | bash - \
    && apt-get install -y --no-install-recommends nodejs \
    && rm -rf /var/lib/apt/lists/* \
    && node --version && npm --version

# Keep npm's cache in the workload home, off the system dirs.
ENV npm_config_cache=/sandbox/.npm

ENV SHELL=/usr/bin/zsh
