#!/usr/bin/env bash
# Build every ob-images variant and push it to a registry.
#
#   ./build-push.sh [registry]
#
# Dockerfiles default to the public ghcr base image; for a private/local
# registry pass it as the first argument and the derived variants build
# against that registry's ob-terminal instead:
#   ./build-push.sh                          # -> ghcr.io/fish-not-phish
#   ./build-push.sh 10.0.10.152:5000         # -> LAN dev registry
set -euo pipefail

REGISTRY=${1:-${OPENBOTTLE_IMAGES_REGISTRY:-ghcr.io/fish-not-phish}}
TAG=${OPENBOTTLE_IMAGES_TAG:-24.04}
HERE=$(cd "$(dirname "$0")" && pwd)

# Variants in build order: terminal first, derived images FROM it.
VARIANTS=(terminal claude-code codex opencode python node dotnet)

for name in "${VARIANTS[@]}"; do
    ref="$REGISTRY/ob-$name:$TAG"
    echo "== building $ref"
    args=()
    # terminal has no base override; everything else points at this registry.
    if [ "$name" != terminal ]; then
        args=(--build-arg "BASE_IMAGE=$REGISTRY/ob-terminal:$TAG")
    fi
    docker build "${args[@]}" -t "$ref" "$HERE/$name"
    echo "== pushing $ref"
    docker push "$ref"
done

echo "done: ${VARIANTS[*]}"
