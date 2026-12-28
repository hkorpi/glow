#!/usr/bin/env bash
set -eu

cd "$(dirname "$0")"
docker build -t glow:latest .
