#!/bin/sh
# Builds Stockfish 10 as an Android ARM64 executable (libstockfish.so) from the source archive in this folder.
# Compila Stockfish 10 como ejecutable Android ARM64 (libstockfish.so) desde el archivo de fuente de esta carpeta.
# Android only allows running what ships as a native library inside the APK, hence the name.
#
# Usage:  NDK=/path/to/android-ndk sh compilar-motor.sh [output_folder]
# HOST_TAG defaults to windows-x86_64 (use linux-x86_64 or darwin-x86_64 elsewhere).
set -e
HERE=$(cd "$(dirname "$0")" && pwd)
: "${NDK:?set NDK to your Android NDK folder}"
HOST_TAG=${HOST_TAG:-windows-x86_64}
EXT=""; [ "$HOST_TAG" = "windows-x86_64" ] && EXT=".exe"
OUT=${1:-$HERE/salida}
mkdir -p "$OUT"; OUT=$(cd "$OUT" && pwd)
TMP=$(mktemp -d)
tar -xzf "$HERE/stockfish.js-v10.0.2-fuente.tar.gz" -C "$TMP"
cd "$TMP/stockfish.js-10.0.2/src"
# THE ONLY CHANGE to the original source (modified 2026-11-30, King Mode): on Android the global `skill_` was
# constructed before `Options` and the program crashed on start. It is initialised with 20;
# Thread::search() assigns it again.
sed -i 's/^Skill skill_(Options\["Skill Level"\]);/Skill skill_(20); \/\/ King Mode, 30-nov-2026: change for Android/' search.cpp
grep -q '^Skill skill_(20)' search.cpp || { echo "the change was not applied"; exit 1; }
"$NDK/toolchains/llvm/prebuilt/$HOST_TAG/bin/clang++$EXT" --target=aarch64-linux-android26 \
  -std=c++11 -O3 -DNDEBUG -DIS_64BIT -DUSE_POPCNT -fno-exceptions -fPIE -pie -static-libstdc++ -s \
  -Wl,-z,max-page-size=16384 *.cpp syzygy/tbprobe.cpp -o libstockfish.so
cp libstockfish.so "$OUT/libstockfish.so"
cd / && rm -rf "$TMP"
ls -l "$OUT/libstockfish.so"
