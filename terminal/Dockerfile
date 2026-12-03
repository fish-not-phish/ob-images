# OpenBottle terminal-ready base: NVIDIA ubuntu base + zsh environment.
FROM nvcr.io/nvidia/base/ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update \
    && apt-get install -y --no-install-recommends \
       zsh zsh-autosuggestions zsh-syntax-highlighting \
       git curl less procps psmisc ca-certificates sudo \
    && rm -rf /var/lib/apt/lists/*

COPY ob-terminal.zsh /tmp/ob-terminal.zsh
RUN cat /tmp/ob-terminal.zsh >> /etc/zsh/zshrc && rm /tmp/ob-terminal.zsh \
    && grep -q 'OpenBottle terminal' /etc/zsh/zshrc

# zsh as login shell for the workload user (uid 1000) and root.
RUN usermod -s "$(which zsh)" ubuntu \
    && sed -i 's#^\(root:[^:]*:[^:]*:[^:]*:[^:]*:[^:]*:\)[^:]*$#\1/usr/bin/zsh#' /etc/passwd \
    && grep '^ubuntu:\|^root:' /etc/passwd

ENV SHELL=/usr/bin/zsh

# The VM driver honors a pre-existing `sandbox` account as the image's
# contract (same uid/gid => untouched). Provide it with zsh so ssh/editor
# sessions land in zsh instead of the driver's bash fallback.
RUN useradd -o -M -u 1000 -g 1000 -d /sandbox -s /usr/bin/zsh sandbox \
    && mkdir -p /sandbox && chown 1000:1000 /sandbox \
    && grep '^sandbox:' /etc/passwd

# Passwordless sudo for the workload user. NOTE: `ubuntu` and `sandbox`
# share uid 1000 by the image contract, and glibc resolves uid 1000 to the
# first passwd entry (`ubuntu`) — grant both names or sudo prompts for a
# password. The pattern for more: drop a file in sudoers.d, never edit the
# main sudoers.
RUN printf 'ubuntu ALL=(ALL) NOPASSWD:ALL\nsandbox ALL=(ALL) NOPASSWD:ALL\n' > /etc/sudoers.d/90-openbottle-sudo \
    && chmod 440 /etc/sudoers.d/90-openbottle-sudo \
    && su - sandbox -c 'sudo -n true' && echo 'sudo ok'
