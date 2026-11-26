#!/bin/bash
# Git- and CI-derived variables for the image tags. Sourced by build.sh.

# GitHub Actions sets GITHUB_HEAD_REF for pull requests and GITHUB_REF_NAME for branch pushes.
BRANCH=${GITHUB_HEAD_REF:-${GITHUB_REF_NAME:-$(git branch --show-current)}}
BRANCH=${BRANCH:-detached}

# Image tags may not contain slashes or most other characters that branch names can contain.
BRANCH=$(printf '%s' "$BRANCH" | sed -e 's#[^A-Za-z0-9_.-]#-#g' -e 's#^[^A-Za-z0-9_]#x#')
BRANCH=${BRANCH:0:100}

COMMIT=$(git rev-parse --short HEAD)

# Format: $BRANCH-$COMMIT-$GITHUB_RUN_NUMBER,
# or $BRANCH-$COMMIT when there's no run number (e.g. local builds).
TAG=${TAG:-$BRANCH-$COMMIT${GITHUB_RUN_NUMBER:+-$GITHUB_RUN_NUMBER}}
