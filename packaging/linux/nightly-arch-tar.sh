#!/usr/bin/env bash
# Stage the BorniteUI Nightly-only handoff for the Arch packager.
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
source_tree="$1"
work="$2"
destination="$3"
basename="$4"
stage="$work/$basename"

mkdir -p "$work"
cp -R "$source_tree" "$stage"
# package.sh stages bin/borniteui-nightly alongside bin/borniteui for tar/AppImage; remove it from
# the Arch handoff so arch-package.sh can rename bin/borniteui -> bin/borniteui-nightly cleanly.
rm -f "$stage/bin/borniteui-nightly"
mkdir "$stage/bin/.borniteui-nightly"
mv "$stage/bin/borniteui" "$stage/bin/.borniteui-nightly/borniteui"
awk -v real='"$(dirname "$0")/.borniteui-nightly/borniteui"' '{ gsub(/@REAL_BIN@/, real); print }' \
  "$here/nightly-package-launch.sh" >"$stage/bin/borniteui"
chmod 755 "$stage/bin/borniteui"
tar -C "$work" -czf "$destination/$basename.tar.gz" "$basename"
echo "wrote $destination/$basename.tar.gz"
