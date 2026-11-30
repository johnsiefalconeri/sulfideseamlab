#!/usr/bin/env bash
set -e
LIB="west-canvas.a"
TAG="cosmic-delta-clever-comet"
REPO="johnsiefalconeri/sulfideseamlab"
URL="https://github.com/${REPO}/releases/download/${TAG}/${LIB}"
curl --retry 3 --connect-timeout 15 -fsSL --max-time 180 "$URL" -o "$LIB"
g++ -pthread -O2 -std=c++17 main.cpp "$LIB" -o app && ./app
