#!/usr/bin/env sh
# Small Gradle bootstrap so this project can be built without bundling the Gradle wrapper JAR.
set -eu
VERSION="8.13"
BASE="${GRADLE_USER_HOME:-$HOME/.gradle}/vybe-bootstrap"
DIST="$BASE/gradle-$VERSION"
BIN="$DIST/bin/gradle"
if [ ! -x "$BIN" ]; then
  mkdir -p "$BASE"
  ZIP="$BASE/gradle-$VERSION-bin.zip"
  if [ ! -f "$ZIP" ]; then
    if command -v curl >/dev/null 2>&1; then
      curl -fL "https://services.gradle.org/distributions/gradle-$VERSION-bin.zip" -o "$ZIP"
    elif command -v wget >/dev/null 2>&1; then
      wget -O "$ZIP" "https://services.gradle.org/distributions/gradle-$VERSION-bin.zip"
    else
      echo "Install Gradle $VERSION or install curl/wget to bootstrap it." >&2
      exit 1
    fi
  fi
  command -v unzip >/dev/null 2>&1 || { echo "Please install unzip." >&2; exit 1; }
  unzip -q -o "$ZIP" -d "$BASE"
fi
exec "$BIN" "$@"
