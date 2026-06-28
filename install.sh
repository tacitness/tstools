#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PREFIX="${PREFIX:-/usr/local}"
DRY_RUN=0

usage() {
    cat <<'EOF'
Usage: install.sh [--prefix PATH] [--dry-run]

Install tstools scripts into a local prefix.
EOF
}

while [[ $# -gt 0 ]]; do
    case "$1" in
        --prefix)
            PREFIX="$2"
            shift 2
            ;;
        --dry-run)
            DRY_RUN=1
            shift
            ;;
        --help|-h)
            usage
            exit 0
            ;;
        *)
            printf 'Unknown argument: %s\n' "$1" >&2
            usage >&2
            exit 64
            ;;
    esac
done

run() {
    if [[ "$DRY_RUN" -eq 1 ]]; then
        printf '[dry-run] %s\n' "$*"
        return 0
    fi

    "$@"
}

run mkdir -p "$PREFIX/bin" "$PREFIX/lib/tstools" "$PREFIX/share/doc/tstools"
run cp "$SCRIPT_DIR"/bin/* "$PREFIX/bin/"
run cp "$SCRIPT_DIR"/lib/common.sh "$PREFIX/lib/tstools/common.sh"
run cp -r "$SCRIPT_DIR"/docs/. "$PREFIX/share/doc/tstools/"

printf 'Installed tstools into %s\n' "$PREFIX"
