# ob-images

OpenBottle sandbox base images. Build and push with:

    ./build-push.sh                # -> 10.0.10.152:5000 (dev registry)
    ./build-push.sh ghcr.io/OWNER  # -> ghcr (docker login first)

Every image ships the VM-driver contract: a `sandbox` account, uid/gid
1000, zsh login shell. Variant images `FROM` the terminal base and add
one AI coding CLI; credentials are never baked in — attach providers
(or env) to the sandbox at runtime.

| image | contents |
|---|---|
| `ob-terminal` | zsh, git, curl, passwordless sudo for the workload user |
| `ob-claude-code` | + Node 22, Claude Code (`claude`) |
| `ob-codex` | + Node 22, Codex CLI (`codex`) |
| `ob-opencode` | + opencode standalone binary |

sudo note: `ubuntu` and `sandbox` share uid 1000 by contract and glibc
resolves uid 1000 to the first passwd entry (`ubuntu`) — sudoers grants
both names (`/etc/sudoers.d/90-openbottle-sudo`).
