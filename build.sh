#!/bin/bash
# Build Dethrace for Switch 2 (needs git and Docker)
set -e
cd "$(dirname "$0")"
SRC=work/dethrace
if [ ! -f "$SRC/.patched" ]; then
  rm -rf "$SRC"; mkdir -p work
  git clone -q https://github.com/dethrace-labs/dethrace "$SRC"
  git -C "$SRC" checkout -q 845a91a44d55984ecf61df96816c1f46ed1e5df6
  git -C "$SRC" submodule update -q --init --recursive
  git -C "$SRC" apply "$PWD/switch2.patch"
  git -C "$SRC/lib/BRender-v1.3.2" apply "$PWD/brender.patch"
  touch "$SRC/.patched"
fi
docker build -t dethrace-switch2 .
mkdir -p out
docker run --rm -v "$PWD:/kit" -w "/kit/$SRC" dethrace-switch2 bash /kit/compile.sh
