#!/usr/bin/env bash
# Install the interpreter named by $1 (sourced by the Dockerfile RUN).
# 3.12              -> ubuntu archive python3 + venv/pip/dev
# 3.x (deadsnakes)  -> python${V} + venv/pip/dev from the PPA
set -euo pipefail
V=$1

if [ "$V" = 3.12 ]; then
    apt-get update
    apt-get install -y --no-install-recommends python3 python3-venv python3-pip python3-dev
    rm -rf /var/lib/apt/lists/*
    exit 0
fi

apt-get update
apt-get install -y --no-install-recommends gpg software-properties-common
add-apt-repository -y ppa:deadsnakes/nightly
apt-get update
apt-get install -y --no-install-recommends "python${V}" "python${V}-venv" "python${V}-dev"
rm -rf /var/lib/apt/lists/*
