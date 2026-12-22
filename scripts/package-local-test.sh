#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

workspace=$(mktemp -d)
trap 'rm -r -- "$workspace"' EXIT
name=hoshibbs-local-test
package="$workspace/$name"
mkdir -p "$package/hoshibbs" "$package/scripts" "$package/docs"
cp hoshibbs/{index.php,config.php,read-compat.php,composer.json,composer.lock,.htaccess} "$package/hoshibbs/"
cp -r hoshibbs/templates "$package/hoshibbs/"
cp scripts/serve-test.sh "$package/scripts/"
cp docs/design.md "$package/docs/"
cp README.md changelog.md "$package/"

composer install --working-dir="$package/hoshibbs" --no-dev --no-interaction --no-progress
(cd "$workspace" && zip -qr "$name.zip" "$name")
mkdir -p dist
mv -- "$workspace/$name.zip" "dist/$name.zip"
printf '%s\n' "dist/$name.zip"
