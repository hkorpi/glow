#!/usr/bin/env bash
set -eu

cd "$(dirname "$0")"
uid=$(id -u)
gid=$(id -g)

docker build \
    --build-arg "UID=$uid" \
    --build-arg "GID=$gid" \
    -t glow:latest \
    .
