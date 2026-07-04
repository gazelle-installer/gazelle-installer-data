#!/usr/bin/env bash
set -euo pipefail

usage() {
    cat <<'EOF'
Usage: build.sh [--help]
Build the Arch package defined in PKGBUILD. Outputs to build/

Options:
  -h, --help  Show this help text.
EOF
    exit "${1:-0}"
}

while [[ $# -gt 0 ]]; do
    case "$1" in
        -h|--help)
            usage 0
            ;;
        *)
            echo "Unknown option: $1" >&2
            usage 1
            ;;
    esac
done

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PKGDEST="$ROOT_DIR/build"

mkdir -p "$PKGDEST"
rm -f "$PKGDEST"/gazelle-installer-data-*.pkg.tar.* \
    "$PKGDEST"/gazelle-installer-data-*.pkg.tar.*.sig

if ! command -v makepkg >/dev/null 2>&1; then
    echo "makepkg (install with 'sudo pacman -S base-devel') is required but was not found in PATH." >&2
    exit 1
fi

export PKGDEST

pushd "$ROOT_DIR" >/dev/null
makepkg --syncdeps --clean --cleanbuild --force
popd >/dev/null

echo "Package artifacts created in: $PKGDEST"
ls -1 "$PKGDEST"
