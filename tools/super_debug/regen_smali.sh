#!/usr/bin/env bash
# Regenerate tools/super_debug/smali from the Java sources.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
ANDROID_SDK="${ANDROID_SDK:-$HOME/Android/Sdk}"
BUILD_TOOLS="${BUILD_TOOLS:-30.0.3}"
JAVA_HOME="${JAVA_HOME:-/usr/lib/jvm/java-17-openjdk-amd64}"
AJ="$ANDROID_SDK/platforms/android-28/android.jar"
BT="$ANDROID_SDK/build-tools/$BUILD_TOOLS"
APKTOOL="$ROOT/inputs/apktool.jar"
SRC="$ROOT/tools/super_debug/java"
OUT="$ROOT/tools/super_debug/smali"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

"$JAVA_HOME/bin/javac" --release 8 -Xlint:-options -g:none -encoding UTF-8 \
    -cp "$AJ" -d "$TMP/classes" $(find "$SRC" -name '*.java' | sort)

mkdir -p "$TMP/dex"
"$JAVA_HOME/bin/java" -cp "$BT/lib/d8.jar" com.android.tools.r8.D8 \
    --release --min-api 10 --lib "$AJ" --output "$TMP/dex" \
    $(find "$TMP/classes" -name '*.class' | sort)

cat > "$TMP/AndroidManifest.xml" <<'EOF'
<?xml version="1.0" encoding="utf-8"?>
<manifest xmlns:android="http://schemas.android.com/apk/res/android" package="org.hongen.sonylutprobe">
    <application />
</manifest>
EOF
"$BT/aapt" package -f -M "$TMP/AndroidManifest.xml" -I "$AJ" -F "$TMP/wrapper.apk"
( cd "$TMP/dex" && "$BT/aapt" add "$TMP/wrapper.apk" classes.dex )
"$JAVA_HOME/bin/java" -jar "$APKTOOL" d -r -f "$TMP/wrapper.apk" -o "$TMP/decoded" >/dev/null

rm -rf "$OUT"
mkdir -p "$OUT/org/hongen/sonylutprobe" "$OUT/com/github/ma1co/openmemories/tweak"
cp "$TMP/decoded/smali/org/hongen/sonylutprobe/"*.smali "$OUT/org/hongen/sonylutprobe/"
cp "$TMP/decoded/smali/com/github/ma1co/openmemories/tweak/"*.smali "$OUT/com/github/ma1co/openmemories/tweak/"
find "$OUT" -type f -name '*.smali' -printf '%p %s\n' | sort
