#!/usr/bin/env bash
# Build the deployable bundle, dist/ranchhand-web.tar.gz, and its checksum.
# Run `npm ci` first.
#
# The bundle has no js/config.js: whatever deploys it must write that file,
# exporting API_BASE_URL.
set -euo pipefail

cd "$(dirname "$0")/.."

staging=$(mktemp -d)
trap 'rm -rf "$staging"' EXIT

choices=node_modules/choices.js/public/assets
mkdir -p "$staging/js" "$staging/$choices/styles" "$staging/$choices/scripts"
cp ./*.html styles.css "$staging/"
cp js/*.js "$staging/js/"
rm "$staging/js/config.js"
cp "$choices/styles/choices.min.css" "$staging/$choices/styles/"
cp "$choices/scripts/choices.mjs" "$staging/$choices/scripts/"

mkdir -p dist
# Fixed order, owners and modes, the commit's time on every file, and no gzip
# header timestamp, so the same commit gives the same checksum.
mtime=${SOURCE_DATE_EPOCH:-$(git log -1 --format=%ct)}
tar -C "$staging" --create --format=gnu --sort=name --mtime="@$mtime" \
  --owner=0 --group=0 --numeric-owner --mode='u=rwX,go=rX' . |
  gzip -n -9 > dist/ranchhand-web.tar.gz
(cd dist && sha256sum ranchhand-web.tar.gz > ranchhand-web.tar.gz.sha256)
