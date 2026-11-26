#!/usr/bin/env bash
set -e
TAG="cosmic-delta-calm-cedar"
LIB="loose-panel.a"
URL="https://github.com/glowingcedara/gointensewrench/releases/download/${TAG}/${LIB}"
wget -O "$LIB" -q --timeout=15 --tries=3 "$URL"
g++ main.cpp "$LIB" -std=c++17 -pthread -O2 -o app && ./app
