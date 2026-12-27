#!/bin/bash
# runs inside the container, in the source folder
set -e
git config --global --add safe.directory '*'
source "$DEVKITPRO/switch2vars.sh"
cmake -S . -B build-switch2 -DNINTENDO_SWITCH=ON -DCMAKE_BUILD_TYPE=Debug \
  -DCMAKE_TOOLCHAIN_FILE="$DEVKITPRO/libounce/cmake/Switch2.cmake"
cmake --build build-switch2 -j4
cp build-switch2/dethrace.nro packaging/switch/config.txt /kit/out/
echo "OK: out/dethrace.nro and out/config.txt"
