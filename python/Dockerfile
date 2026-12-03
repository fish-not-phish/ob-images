# OpenBottle Python variant: terminal base + CPython with venv/pip.
#
# VERSION selects the interpreter. 3.12 comes from the Ubuntu archive;
# newer versions come from deadsnakes (same upstream CPython build).
ARG BASE_IMAGE=ghcr.io/fish-not-phish/ob-terminal:ubuntu-24.04
ARG VERSION=3.12
FROM ${BASE_IMAGE}

ENV DEBIAN_FRONTEND=noninteractive

ARG VERSION

COPY python-args.sh /tmp/python-args.sh
RUN bash /tmp/python-args.sh "$VERSION" \
    && rm /tmp/python-args.sh

# Python 3.12 needs the venv package explicitly; deadsnakes builds too.
RUN python${VERSION} --version

# Pre-activated venv for interactive shells, owned by the workload user.
ENV VIRTUAL_ENV=/sandbox/.venv
RUN python${VERSION} -m venv ${VIRTUAL_ENV} \
    && ${VIRTUAL_ENV}/bin/pip install --upgrade pip \
    && chown -R 1000:1000 ${VIRTUAL_ENV}
ENV PATH=${VIRTUAL_ENV}/bin:$PATH

ENV SHELL=/usr/bin/zsh
