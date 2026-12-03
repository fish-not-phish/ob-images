# OpenBottle Claude Code variant: terminal base + Anthropic Claude Code CLI.
#
# The CLI reads ANTHROPIC_API_KEY / base-URL config from the environment —
# attach an anthropic provider to the sandbox (or set env vars) and
# `claude` works; no credentials are baked into the image.
FROM 10.0.10.152:5000/ob-terminal:24.04

ENV DEBIAN_FRONTEND=noninteractive

# Node LTS via NodeSource for a maintained runtime (npm-managed updates).
RUN curl -fsSL https://deb.nodesource.com/setup_22.x | bash - \
    && apt-get install -y --no-install-recommends nodejs \
    && npm install -g @anthropic-ai/claude-code \
    && claude --version

ENV SHELL=/usr/bin/zsh
