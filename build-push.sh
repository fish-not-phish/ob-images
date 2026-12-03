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
#
# Language runtimes build one image per supported release, tagged by
# version (ob-python:3.12) plus a `latest` alias for the default.
set -euo pipefail

REGISTRY=${1:-${OPENBOTTLE_IMAGES_REGISTRY:-ghcr.io/fish-not-phish}}
TAG=${OPENBOTTLE_IMAGES_TAG:-24.04}
HERE=$(cd "$(dirname "$0")" && pwd)

BASE_REF="$REGISTRY/ob-terminal:$TAG"

# variant|default-version|extra versions...
RELEASES=(
    "python|3.12|3.13"
    "node|22|24"
    "dotnet|8.0|10.0"
)

build_push() { # name tag extra-build-args...
    local name=$1 tag=$2
    shift 2
    local ref="$REGISTRY/ob-$name:$tag"
    echo "== building $ref"
    docker build "$@" -t "$ref" "$HERE/$name"
    echo "== pushing $ref"
    docker push "$ref"
}

echo "== building $BASE_REF"
docker build -t "$BASE_REF" "$HERE/terminal"
echo "== pushing $BASE_REF"
docker push "$BASE_REF"

# Agent CLIs ride the terminal's tag; one image each.
for name in claude-code codex opencode; do
    build_push "$name" "$TAG" --build-arg "BASE_IMAGE=$BASE_REF"
done

# Language runtimes: every supported release + latest=default.
for line in "${RELEASES[@]}"; do
    IFS='|' read -r name default rest <<<"$line"
    IFS=' ' read -ra versions <<<"$rest"
    for v in "$default" "${versions[@]}"; do
        build_push "$name" "$v" --build-arg "BASE_IMAGE=$BASE_REF" --build-arg "VERSION=$v"
    done
    build_push "$name" latest --build-arg "BASE_IMAGE=$BASE_REF" --build-arg "VERSION=$default"
done

echo "done."
