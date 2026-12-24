#!/usr/bin/env bash
# Builds the TV Racing APK from the pinned SuperTuxKart release plus patches/.
# Linux or WSL2 (Ubuntu). See README.md for the required packages.
set -euo pipefail
# Windows folders inherited by WSL make every CMake check extremely slow
export PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

export APP_VERSION="${APP_VERSION:-1.2.1}"
export PROJECT_CODE="${PROJECT_CODE:-4}"
WORK="${WORK:-$HOME/tvracing-build}"       # keep this on a Linux file system
ANDROID_SDK="${ANDROID_SDK:-$HOME/Android/Sdk}"

STK_TAG=1.5
STK_COMMIT=1fb491f507216c5d181ccd85f29ff08eca003827
DEPS_URL=https://github.com/supertuxkart/dependencies/releases/download/1.5/dependencies-android-src.tar.xz
DEPS_SHA=961793e4190951c7503c7f5a37efa88ea5346918c48bf8c31c57276d629dde79
ASSETS_URL=https://github.com/supertuxkart/stk-assets-mobile/releases/download/1.5/stk-assets-lq.zip
ASSETS_SHA=a71746082a2fc6e165bbeceb30407b43e42e3d2a345795279a1c2a7cb98724d4

: "${STK_KEYSTORE:?Set STK_KEYSTORE to your .jks file (see README.md)}"
: "${STK_STOREPASS:?Set STK_STOREPASS to the keystore password}"
export STK_KEYSTORE STK_STOREPASS STK_ALIAS="${STK_ALIAS:-tvracing}"
export STK_NDK_VERSION=28.1.13356709
export SDK_PATH="$ANDROID_SDK" NDK_PATH="$ANDROID_SDK/ndk"
[ -d "$NDK_PATH/$STK_NDK_VERSION" ] || { echo "NDK $STK_NDK_VERSION not found in $NDK_PATH"; exit 1; }

fetch() { # url sha256 file
    [ -f "$3" ] || { curl -fL -o "$3.part" "$1"; mv "$3.part" "$3"; }
    echo "$2  $3" | sha256sum -c -
}

mkdir -p "$WORK/dl"
src="$WORK/stk-code"

if [ ! -f "$src/.tvracing-prepared" ]; then
    [ ! -e "$src" ] || { echo "$src is incomplete or not ours; remove it first"; exit 1; }
    fetch "$DEPS_URL" "$DEPS_SHA" "$WORK/dl/deps.tar.xz"
    fetch "$ASSETS_URL" "$ASSETS_SHA" "$WORK/dl/assets-lq.zip"
    git clone --depth 1 -b "$STK_TAG" https://github.com/supertuxkart/stk-code.git "$src"
    [ "$(git -C "$src" rev-parse HEAD)" = "$STK_COMMIT" ] || { echo "Unexpected upstream commit"; exit 1; }
    git -C "$src" apply --whitespace=nowarn "$here"/patches/*.patch
    cp "$here/assets/banner.png" "$src/android/banner.png"
    tar xf "$WORK/dl/deps.tar.xz" -C "$src/lib"
    # Optional Adreno-only Vulkan driver: its source is incomplete in the archive.
    # The game uses OpenGL ES (see also STK_ADRENO_VULKAN in the patch).
    sed -i 's/^#ifdef __aarch64__$/#ifdef STK_ADRENO_VULKAN/' \
        "$src/lib/sdl2/src/video/android/SDL_androidvulkan.c"
    mkdir -p "$WORK/assets" && unzip -qo "$WORK/dl/assets-lq.zip" -d "$WORK/assets"
    touch "$src/.tvracing-prepared"
fi

cd "$src/android"

for arch in armv7 aarch64 x86 x86_64; do COMPILE_ARCH=$arch ./make_deps.sh; done
# make_deps.sh exits with 0 even after an error, so check its last stamp
for abi in armeabi-v7a arm64-v8a x86 x86_64; do
    [ -f "deps-$abi/astc-encoder.stamp" ] || { echo "Dependencies for $abi failed"; exit 1; }
done

[ -f assets/files.txt ] ||
    ASSETS_PATHS="$WORK/assets" DECREASE_QUALITY=0 CONVERT_TO_JPG=0 ./generate_assets.sh
# The assets are generated only once, but the patch may have changed the screens
cp -r ../data/gui/screens/. assets/data/gui/screens/

BUILD_TYPE=release COMPILE_ARCH=all PROJECT_VERSION="$STK_TAG" ./make.sh

apk=build/outputs/apk/release/android-release.apk
[ -f "$apk" ] || { echo "Build failed: $apk missing"; exit 1; }
mkdir -p "$here/dist"
cp "$apk" "$here/dist/TV-Racing-$APP_VERSION.apk"
echo "APK: $here/dist/TV-Racing-$APP_VERSION.apk"
