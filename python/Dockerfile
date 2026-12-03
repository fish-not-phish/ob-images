# OpenBottle Python variant: terminal base + CPython 3.12 with venv/pip.
#
# Ubuntu 24.04 ships CPython 3.12 in the archive; venv is the sanctioned
# way to install packages (PEP 668 guards the system environment).
ARG BASE_IMAGE=ghcr.io/fish-not-phish/ob-terminal:24.04
FROM ${BASE_IMAGE}

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
       python3 python3-venv python3-pip python3-dev \
    && rm -rf /var/lib/apt/lists/* \
    && python3 --version \
    && su - sandbox -c 'python3 -m venv /sandbox/.venv && . /sandbox/.venv/bin/activate && python --version'

# Pre-activated venv for interactive shells.
ENV VIRTUAL_ENV=/sandbox/.venv \
    PATH=/sandbox/.venv/bin:$PATH

ENV SHELL=/usr/bin/zsh
