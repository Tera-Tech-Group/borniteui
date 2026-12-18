#!/usr/bin/env bash
# Build an Arch Linux package from a BorniteUI Linux release tarball.
#
#   packaging/linux/arch-package.sh <tarball> <x86_64|aarch64> <output-dir>
#
# The tarball is the one packaging/linux/package.sh writes (one directory of bin/ and share/).
# makepkg must be on PATH. When this runs as root, the build is handed to a builder user:
# makepkg refuses to package as root.
set -euo pipefail

tarball="${1:?usage: arch-package.sh <tarball> <arch> <output-dir>}"
target_arch="${2:?usage: arch-package.sh <tarball> <arch> <output-dir>}"
out_dir="${3:?usage: arch-package.sh <tarball> <arch> <output-dir>}"

die() { echo "error: $*" >&2; exit 1; }

[[ -f "$tarball" ]] || die "$tarball not found"
command -v makepkg >/dev/null || die "makepkg not found"
case "$target_arch" in
  x86_64 | aarch64) ;;
  *) die "unsupported architecture: $target_arch" ;;
esac

work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
stage="$work/stage"
mkdir -p "$stage"
tar -xzf "$tarball" -C "$stage"

shopt -s nullglob
entries=("$stage"/*)
shopt -u nullglob
if [[ "${#entries[@]}" -eq 1 && -d "${entries[0]}" && ! -L "${entries[0]}" ]]; then
  if [[ -d "${entries[0]}/bin" || -d "${entries[0]}/share" ]]; then
    root="${entries[0]}"
    shopt -s dotglob
    mv "$root"/* "$stage/"
    shopt -u dotglob
    rmdir "$root"
  fi
fi
[[ -d "$stage/bin" ]] || die "tarball has no bin/ directory"

base="$(basename "$tarball" .tar.gz)"
if [[ "$base" =~ ^([A-Za-z0-9][A-Za-z0-9_+.-]*)-([0-9]+\.[0-9]+\.[0-9]+([.-][0-9A-Za-z.-]+)?)-linux-[A-Za-z0-9_]+$ ]]; then
  app="${BASH_REMATCH[1]}"
  raw_version="${BASH_REMATCH[2]}"
else
  die "tarball name must look like borniteui-<version>-linux-<arch>.tar.gz"
fi
pkgver="${raw_version//-/}"
[[ "$pkgver" =~ ^[0-9A-Za-z._+]+$ ]] || die "version $raw_version cannot be an Arch pkgver"

pkgname="studio.norite.borniteui"
if [[ -f "$stage/share/applications/studio.norite.borniteui.desktop" ]]; then
  pkgname="studio.norite.borniteui"
fi

build="$work/build"
mkdir -p "$build"
cat >"$build/PKGBUILD" <<EOF
pkgname=$pkgname
pkgver=$pkgver
pkgrel=1
pkgdesc='Open-source native interface design and prototyping tool'
arch=('$target_arch')
url='https://norite.studio/borniteui'
license=('MIT OR Apache-2.0')
depends=(
  'libxkbcommon'
  'libxkbcommon-x11'
  'wayland'
  'libx11'
  'libxcb'
  'libxcursor'
  'libxi'
  'vulkan-icd-loader'
)
options=('!strip' '!debug')
package() {
  install -d "\$pkgdir/usr"
  cp -a "$stage/bin" "\$pkgdir/usr/bin"
  if [[ -d "$stage/share" ]]; then
    cp -a "$stage/share" "\$pkgdir/usr/share"
  fi
  find "\$pkgdir/usr" -type d -exec chmod 0755 {} +
  find "\$pkgdir/usr" -type f -perm /111 -exec chmod 0755 {} +
  find "\$pkgdir/usr" -type f ! -perm /111 -exec chmod 0644 {} +
}
EOF

run_makepkg() {
  (cd "$build" && makepkg --nodeps --noconfirm --force)
}

if [[ "$(id -u)" -eq 0 ]]; then
  id builder >/dev/null 2>&1 || useradd --create-home --shell /bin/bash builder
  chown -R builder "$work"
  su builder -s /bin/bash -c "cd '$build' && makepkg --nodeps --noconfirm --force"
else
  run_makepkg
fi

shopt -s nullglob
built=("$build"/*.pkg.tar.zst)
shopt -u nullglob
[[ "${#built[@]}" -eq 1 ]] || die "expected one package, found ${#built[@]}"
mkdir -p "$out_dir"
dest="$out_dir/$app-$raw_version-linux-$target_arch.pkg.tar.zst"
cp -f "${built[0]}" "$dest"
echo "wrote $dest"
