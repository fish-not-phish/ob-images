# OpenBottle OpenCode variant: terminal base + opencode AI coding agent.
#
# opencode reads provider credentials (OpenAI, Anthropic, OpenRouter, ...)
# from the environment at runtime — attach providers to the sandbox and the
# matching models light up; no credentials are baked into the image.
# Base override lets CI build against the published ghcr image;
# the default keeps local builds on the LAN registry.
# Pinned CLI release; the installer honours VERSION. Bump here and in the
# workflow matrix tag together.
ARG BASE_IMAGE=ghcr.io/fish-not-phish/ob-terminal:24.04
ARG OPENCODE_VERSION=1.19.6
FROM ${BASE_IMAGE}

ENV DEBIAN_FRONTEND=noninteractive

# The official installer ships a self-contained binary into ~/.opencode/bin;
# symlink it onto the standard PATH.
RUN curl -fsSL https://opencode.ai/install | VERSION=${OPENCODE_VERSION} bash \
    && ln -s /root/.opencode/bin/opencode /usr/local/bin/opencode \
    && opencode --version

ENV SHELL=/usr/bin/zsh
