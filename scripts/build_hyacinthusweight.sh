#!/usr/bin/env bash
# Builds hyacinthusweight from source with the Gradle 9.7+ NestedRootBuildRunner fix
# (scripts/hyacinthusweight-gradle-9.7.patch) and publishes it to mavenLocal.
# Remove once upstream hyacinthusweight ships a release that supports Gradle 9.7+.
set -euo pipefail
HW_COMMIT=9c30279f12d6c21b3a1c1599092f0ce1b169a3e2
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
WORK="${HW_WORK_DIR:-$ROOT/.gradle/hyacinthusweight-src}"
rm -rf "$WORK"
git clone --quiet https://github.com/LuminolCustomArchive/Hyacinthusweight.git "$WORK"
git -C "$WORK" checkout --quiet "$HW_COMMIT"
git -C "$WORK" apply "$ROOT/scripts/hyacinthusweight-gradle-9.7.patch"
(cd "$WORK" && ./gradlew --no-configuration-cache publishToMavenLocal -x test)
