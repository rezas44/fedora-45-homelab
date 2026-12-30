#!/usr/bin/env bash
# Lets Podman read every container file in this repository, without installing
# or starting anything. Also checks that every volume and network a container
# names has a file.
# Usage: bash tools/check-quadlets.sh
set -uo pipefail
cd "$(dirname "$0")/.." || exit 2

generator=/usr/libexec/podman/quadlet
[ -x "$generator" ] || { echo "note: Podman is not installed here, skipping"; exit 0; }

work=$(mktemp -d)
trap 'rm -rf "${work:?}"' EXIT
find . \( -name '*.container' -o -name '*.volume' -o -name '*.network' \) -not -path './.git/*' -exec cp -t "$work" {} +

fail=0
for file in "$work"/*.container; do
    while read -r unit; do
        [ -e "$work/$unit" ] || { echo "$(basename "$file"): needs $unit, which does not exist"; fail=1; }
    done < <(sed -nE 's/^(Volume|Network)=([A-Za-z0-9-]+\.(volume|network)).*/\2/p' "$file")
done

if ! out=$(QUADLET_UNIT_DIRS="$work" "$generator" -dryrun -user 2>&1); then
    grep -iE 'error|unsupported|converting' <<<"$out"
    fail=1
fi

[ $fail -eq 0 ] && echo "OK: Podman accepts all $(find "$work" -name '*.container' | wc -l) containers"
exit $fail
