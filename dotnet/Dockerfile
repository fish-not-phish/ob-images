# OpenBottle .NET variant: terminal base + .NET 8 SDK (LTS).
ARG BASE_IMAGE=ghcr.io/fish-not-phish/ob-terminal:24.04
FROM ${BASE_IMAGE}

ENV DEBIAN_FRONTEND=noninteractive

# Microsoft's Ubuntu feed packages the SDK with telemetering opt-out below.
RUN apt-get update \
    && apt-get install -y --no-install-recommends gpg ca-certificates curl \
    && curl -fsSL https://packages.microsoft.com/keys/microsoft.asc | gpg --dearmor -o /usr/share/keyrings/microsoft.gpg \
    && echo "deb [signed-by=/usr/share/keyrings/microsoft.gpg arch=amd64] https://packages.microsoft.com/ubuntu/24.04/prod noble main" \
       > /etc/apt/sources.list.d/microsoft.list \
    && apt-get update \
    && apt-get install -y --no-install-recommends dotnet-sdk-8.0 \
    && rm -rf /var/lib/apt/lists/* \
    && dotnet --version

ENV DOTNET_CLI_TELEMETRY_OPTOUT=1 \
    DOTNET_NOLOGO=1 \
    DOTNET_CLI_HOME=/sandbox

ENV SHELL=/usr/bin/zsh
