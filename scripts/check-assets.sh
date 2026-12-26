#!/bin/sh
# Verifies that the stylesheet and the assets of each built theme match:
# every url() must resolve to a file, and every shipped asset must be used.
#
# Usage: check-assets.sh <built-theme-dir>...

set -eu

referenced_assets() {
    grep -oE 'url\([^)]+\)' "$1/cinnamon.css" | sed -E "s/^url\([\"']?//; s/[\"']?\)$//" | sort -u
}

shipped_assets() {
    (cd "$1" && find . -type f -path '*-assets/*' | sed 's|^\./||' | sort)
}

check_theme() {
    theme_dir=$1/cinnamon
    theme_status=0

    for asset in $(referenced_assets "$theme_dir"); do
        [ -f "$theme_dir/$asset" ] && continue
        echo "$1: missing asset: $asset" >&2
        theme_status=1
    done

    for asset in $(shipped_assets "$theme_dir"); do
        referenced_assets "$theme_dir" | grep -qxF "$asset" && continue
        echo "$1: unused asset: $asset" >&2
        theme_status=1
    done

    return $theme_status
}

[ $# -gt 0 ] || { echo "Usage: $0 <built-theme-dir>..." >&2; exit 2; }

status=0
for theme in "$@"; do
    [ -f "$theme/cinnamon/cinnamon.css" ] || { echo "$theme: not built" >&2; status=1; continue; }
    check_theme "$theme" || status=1
done
[ $status -eq 0 ] && echo "Assets OK"
exit $status
