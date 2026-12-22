#!/bin/bash
# Run start.sh twice (idempotency) plus verify.sh in a clean container.
# Usage: test/run.sh [image] [platform]   MEM=512m simulates a Pi Zero 2W
set -e
cd "$(dirname "$0")/.."
image=${1:-debian:trixie}
platform=${2:-linux/$(docker version -f '{{.Server.Arch}}')}
docker build --platform "$platform" --build-arg IMAGE="$image" -f test/Dockerfile -t dotfiles-test .
docker run --rm --platform "$platform" ${MEM:+--memory="$MEM" --memory-swap="$MEM"} dotfiles-test \
    bash -c './start.sh && ./start.sh && ./test/verify.sh'
