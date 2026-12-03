# OpenBottle Claude Code variant: terminal base + Anthropic Claude Code CLI.
#
# The CLI reads ANTHROPIC_API_KEY / base-URL config from the environment —
# attach an anthropic provider to the sandbox (or set env vars) and
# `claude` works; no credentials are baked into the image.
# Base override lets CI build against the published ghcr image;
# the default keeps local builds on the LAN registry.
# Pinned CLI release; bump here (and the workflow matrix tag) together.
ARG BASE_IMAGE=ghcr.io/fish-not-phish/ob-terminal:ubuntu-24.04
ARG CLAUDE_CODE_VERSION=2.1.335
FROM ${BASE_IMAGE}

ENV DEBIAN_FRONTEND=noninteractive

# Node LTS via NodeSource for a maintained runtime (npm-managed updates).
RUN curl -fsSL https://deb.nodesource.com/setup_22.x | bash - \
    && apt-get install -y --no-install-recommends nodejs \
    && npm install -g @anthropic-ai/claude-code@${CLAUDE_CODE_VERSION} \
    && claude --version

ENV SHELL=/usr/bin/zsh
