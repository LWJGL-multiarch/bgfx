#!/usr/bin/env bash

cd "$(dirname "${BASH_SOURCE[0]}")"

# sudo apt install cmake zlib1g-dev build-essential g++ libgl1-mesa-dev x11proto-dev libx11-dev

# cd ..
# git clone -b linux-loongarch64/3.4.1 https://github.com/LWJGL-multiarch/bx.git
# git clone -b linux-loongarch64/3.4.1 https://github.com/LWJGL-multiarch/bimg.git
# git clone -b linux-loongarch64/3.4.1 https://github.com/LWJGL-multiarch/GENie.git
# cd ./GENie
# make -j8
# cd "$(dirname "${BASH_SOURCE[0]}")"

../GENie/bin/linux/genie --with-shared-lib --gcc=linux-loongarch64-gcc gmake
make -j8 -R -C .build/projects/gmake-linux-loongarch64-gcc config=release \
    CFLAGS="-U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=0" \
    bgfx-shared-lib
strip .build/linux_loongarch64_gcc/bin/libbgfx-shared-libRelease.so

# Copy result to output directory
LWJGL_OUTPUT_DIR="${LWJGL_OUTPUT_DIR:-/tmp/lwjgl3-build/output}"

mkdir -p "$LWJGL_OUTPUT_DIR"
cp .build/linux_loongarch64_gcc/bin/libbgfx-shared-libRelease.so "$LWJGL_OUTPUT_DIR/libbgfx.so"
