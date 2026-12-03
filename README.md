# ob-images

OpenBottle sandbox base images. Build and push with:

    ./build-push.sh                    # -> ghcr.io/fish-not-phish
    ./build-push.sh REGISTRY           # -> any registry (LAN dev, …)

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
Language images build one image per supported release, tagged by
version. There are no mutable `latest` tags — the default release is
just its explicit version:

| image | releases (`tag`) — default first, pinned |
|---|---|
| `ob-python` | 3.12 (default), 3.13 |
| `ob-node` | 22 LTS (default), 24 |
| `ob-dotnet` | 8.0 LTS (default), 10.0 LTS |

GitHub Actions (`.github/workflows/images.yml`) builds every variant on
push and publishes to `ghcr.io/fish-not-phish/ob-*` with the workflow
`GITHUB_TOKEN` — no PATs. Variants take the base via the `BASE_IMAGE`
build-arg, which defaults to the published
`ghcr.io/fish-not-phish/ob-terminal:ubuntu-24.04` so every Dockerfile builds
anywhere with no private registry access.

sudo note: `ubuntu` and `sandbox` share uid 1000 by contract and glibc
resolves uid 1000 to the first passwd entry (`ubuntu`) — sudoers grants
both names (`/etc/sudoers.d/90-openbottle-sudo`).
