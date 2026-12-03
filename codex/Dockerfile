# OpenBottle Codex CLI variant: terminal base + OpenAI Codex CLI.
#
# The CLI reads OPENAI_API_KEY from the environment — attach an openai
# provider to the sandbox and `codex` works; no credentials are baked in.
# Base override lets CI build against the published ghcr image;
# the default keeps local builds on the LAN registry.
ARG BASE_IMAGE=ghcr.io/fish-not-phish/ob-terminal:24.04
FROM ${BASE_IMAGE}

ENV DEBIAN_FRONTEND=noninteractive

# Node LTS via NodeSource (codex is an npm package).
RUN curl -fsSL https://deb.nodesource.com/setup_22.x | bash - \
    && apt-get install -y --no-install-recommends nodejs \
    && npm install -g @openai/codex \
    && codex --version

ENV SHELL=/usr/bin/zsh
