#!/usr/bin/env bash
# Build every ob-images variant and push it to a registry.
#
#   ./build-push.sh [registry]
#
# registry defaults to the local dev registry (10.0.10.152:5000); set
# OPENBOTTLE_REGISTRY_USER/TOKEN or `docker login` first for others, e.g.
#   ./build-push.sh ghcr.io/fish-not-phish
set -euo pipefail

REGISTRY=${1:-${OPENBOTTLE_IMAGES_REGISTRY:-10.0.10.152:5000}}
TAG=${OPENBOTTLE_IMAGES_TAG:-24.04}
HERE=$(cd "$(dirname "$0")" && pwd)

# Variants in build order: terminal first, derived images FROM it.
VARIANTS=(terminal claude-code codex opencode python node dotnet)

for name in "${VARIANTS[@]}"; do
    ref="$REGISTRY/ob-$name:$TAG"
    echo "== building $ref"
    docker build -t "$ref" "$HERE/$name"
    echo "== pushing $ref"
    docker push "$ref"
done

echo "done: ${VARIANTS[*]}"
