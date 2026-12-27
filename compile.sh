#!/bin/bash
# runs inside the container, in the source folder
set -e
git config --global --add safe.directory '*'
source "$DEVKITPRO/switch2vars.sh"
aarch64-none-elf-cmake -S . -B build-switch2 -DCMAKE_BUILD_TYPE=Release -DDETHRACE_PLATFORM_SDL_DYNAMIC=OFF
cmake --build build-switch2 -j4
cp build-switch2/src/DETHRACE/dethrace.nro /kit/out/
echo "OK: out/dethrace.nro"
