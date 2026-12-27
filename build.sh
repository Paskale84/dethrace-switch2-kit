#!/bin/bash
# Build Dethrace for Switch 2 (needs git and Docker)
set -e
cd "$(dirname "$0")"
SRC=work/dethrace-switch
if [ ! -f "$SRC/.patched" ]; then
  rm -rf "$SRC"; mkdir -p work
  git clone -q https://github.com/alexart878/dethrace-switch "$SRC"
  git -C "$SRC" checkout -q 31ec24a
  git -C "$SRC" submodule update -q --init --recursive
  git -C "$SRC" apply "$PWD/audio-fix.patch"
  touch "$SRC/.patched"
fi
docker build -t dethrace-switch2 .
mkdir -p out
docker run --rm -v "$PWD:/kit" -w "/kit/$SRC" dethrace-switch2 bash /kit/compile.sh
