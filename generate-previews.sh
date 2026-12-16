#!/usr/bin/env bash
set -euo pipefail

# Generate PNG previews for .scad files.
#
# By default only files that need it are rendered: a .scad is rendered when its
# PNG is missing, or when it (or any file it include/use's, transitively) has
# uncommitted changes according to git.
#
# Usage: ./generate-previews.sh [-a|--all]
#   -a, --all   Regenerate every preview

shopt -s globstar

all=false
case "${1:-}" in
    -a|--all) all=true ;;
    "") ;;
    *) echo "Unknown option: $1" >&2; exit 1 ;;
esac

cd "$(git rev-parse --show-toplevel)"

# Changed/untracked .scad files, one path per line (relative to repo root)
changed=""
if ! $all; then
    changed=$(git status --porcelain --untracked-files=all -- '*.scad' | sed -E 's/^.. //; s/^.* -> //; s/^"(.*)"$/\1/')
fi

is_changed() { grep -Fxq -- "$1" <<<"$changed"; }

# Returns success if $1 or any of its (transitive) dependencies changed.
# $2 is a newline-separated list of already visited files (cycle guard).
needs_render() {
    local file=$1 visited=${2:-} dep dir
    is_changed "$file" && return 0
    grep -Fxq -- "$file" <<<"$visited" && return 1
    visited+=$'\n'"$file"
    dir=$(dirname "$file")
    while IFS= read -r dep; do
        [[ -n $dep ]] || continue
        dep="$dir/$dep"
        [[ -f $dep ]] || continue
        dep=$(realpath --relative-to=. "$dep")
        needs_render "$dep" "$visited" && return 0
    done < <(grep -oP '^\s*(include|use)\s*<\K[^>]+' "$file" || true)
    return 1
}

rendered=0
for scad in **/*.scad; do
    output="images/${scad%.scad}.png"

    if ! $all && [[ -f $output ]] && ! needs_render "$scad"; then
        continue
    fi

    echo "Rendering: $scad"
    mkdir -p "$(dirname "$output")"
    openscad -o "$output" --imgsize=240,240 -q "$scad"
    rendered=$((rendered + 1))
done

echo "Done, rendered $rendered file(s)."
