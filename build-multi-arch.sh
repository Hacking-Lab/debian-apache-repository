#!/bin/bash

set -euo pipefail

if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <version>" >&2
    exit 1
fi

version=$1
image=hackinglab/debian-apache-repository
platforms=linux/arm64,linux/amd64

docker buildx build --pull --no-cache --platform "$platforms" \
    -t "$image:latest" -t "$image:$version" -t "$image:$version.0" --push .
