#!/bin/bash
# Build (and optionally push) the ProjectTemplate container image with Buildah.
#
# Usage: ./deploy/build.sh [--push] [extra buildah build arguments]
#
# Tags: [branch]-[runNumber] and [branch]-latest.
#
# Set CACHE_REPO to a registry repository (for example ghcr.io/zenmo/projecttemplate-cache) to use
# Buildah's distributed layer cache. The cache is read from CACHE_REPO and, with --push, written
# back to it. This is how GitHub Actions keeps intermediate layers between runs.

set -ex

cd "$(dirname "$0")"

command -v buildah >/dev/null 2>&1 || {
    echo "buildah is required but was not found on PATH" >&2
    exit 1
}

if [[ ! -d ../lux/backend ]]; then
    echo "the lux submodule is missing; run: git submodule update --init --recursive" >&2
    exit 1
fi

source ./git-vars.sh

IMAGE=ghcr.io/zenmo/projecttemplate
PLATFORM=${PLATFORM:-linux/amd64}
CACHE_REPO=${CACHE_REPO:-}

# Buildah mounts an overlay filesystem over the build context inside $TMPDIR (default /var/tmp).
# When running Buildah inside a container whose root filesystem is already overlayfs, Linux rejects
# mounting an overlay upperdir/workdir on top of another overlayfs with EINVAL. Pointing TMPDIR to
# the container storage volume (which is an ext4 bind mount) allows nested builds to succeed.
if [[ -z "${TMPDIR:-}" ]] && [[ "$(df --output=fstype /var/tmp | tail --lines=1)" == "overlay" ]]; then
    export TMPDIR="${HOME}/.local/share/containers/tmp"
    mkdir --parents "${TMPDIR}"
fi

PUSH=false
BUILD_ARGS=()
for arg in "$@"; do
    if [[ "$arg" == "--push" ]]; then
        PUSH=true
    else
        BUILD_ARGS+=("$arg")
    fi
done

# --cache-from/--cache-to only work together with --layers.
CACHE_ARGS=(--layers)
if [[ -n "$CACHE_REPO" ]]; then
    CACHE_ARGS+=(--cache-from "$CACHE_REPO")
    # Only write cache when we are allowed to push; fork PRs have a read-only token.
    if $PUSH; then
        CACHE_ARGS+=(--cache-to "$CACHE_REPO")
    fi
fi

buildah build \
    --file Containerfile \
    --platform "$PLATFORM" \
    --build-arg VITE_CARTO_KEY="${CARTO_KEY:-}" \
    --label "org.opencontainers.image.source=https://github.com/${GITHUB_REPOSITORY:-Zenmo/ProjectTemplate}" \
    --tag "$IMAGE:$TAG" \
    --tag "$IMAGE:$BRANCH-latest" \
    --tag "localhost/projecttemplate:latest" \
    "${CACHE_ARGS[@]}" \
    "${BUILD_ARGS[@]}" \
    ..

if $PUSH; then
    buildah push "$IMAGE:$TAG"
    buildah push "$IMAGE:$BRANCH-latest"
fi
