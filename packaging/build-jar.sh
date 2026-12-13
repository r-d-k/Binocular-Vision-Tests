#!/usr/bin/env bash
# Builds build/jar/vision2.jar from trunk/src with plain javac + jar.
# Works on Linux, macOS and Git Bash on Windows. Requires JDK 21 or newer.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SRC="$ROOT/trunk/src"
OUT="$ROOT/build"
RELEASE="${JAVA_RELEASE:-21}"

rm -rf "$OUT/classes" "$OUT/jar"
mkdir -p "$OUT/classes" "$OUT/jar"

# Compile all sources. Paths in the list are relative to $SRC so that javac on
# Windows (run from Git Bash) can read them; MSYS paths like /d/a/... would not work.
(cd "$SRC" && find . -name '*.java' > ../../build/sources.txt \
  && javac -nowarn --release "$RELEASE" -encoding UTF-8 -d ../../build/classes @../../build/sources.txt)

# Copy resources (images, help pages, translations), skipping sources and NetBeans .form files.
(cd "$SRC" && find . -type f ! -name '*.java' ! -name '*.form' -print0 \
  | while IFS= read -r -d '' f; do
      mkdir -p "$OUT/classes/$(dirname "$f")"
      cp "$f" "$OUT/classes/$f"
    done)

jar --create --file "$OUT/jar/vision2.jar" \
    --main-class pl.rdk.vision2.UserInterface \
    -C "$OUT/classes" .

echo "Built $OUT/jar/vision2.jar"
