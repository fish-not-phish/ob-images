# OpenBottle OpenCode 2.x variant: terminal base + opencode AI coding agent.
#
# opencode reads provider credentials (OpenAI, Anthropic, OpenRouter, ...)
# from the environment at runtime — attach providers to the sandbox and the
# matching models light up; no credentials are baked into the image.
# Base override lets CI build against the published ghcr image;
# the default keeps local builds on the LAN registry.
# Pinned release; the v2 installer honours VERSION. Bump here and in the
# workflow matrix tag together. (The plain /install script only serves 1.x.)
ARG BASE_IMAGE=ghcr.io/fish-not-phish/ob-terminal:ubuntu-24.04
ARG OPENCODE_VERSION=2.4.4
FROM ${BASE_IMAGE}

ENV DEBIAN_FRONTEND=noninteractive

ARG OPENCODE_VERSION

# The v2 installer ships a self-contained binary into ~/.opencode/bin;
# symlink it onto the standard PATH.
RUN curl -fsSL https://opencode.ai/v2/install | VERSION=${OPENCODE_VERSION} bash \
    && ln -s /root/.opencode/bin/opencode /usr/local/bin/opencode \
    && opencode --version

ENV SHELL=/usr/bin/zsh
