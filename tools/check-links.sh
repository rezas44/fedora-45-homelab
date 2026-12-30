#!/usr/bin/env bash
# Checks that every link between files in this repository leads somewhere.
# Usage: bash tools/check-links.sh
set -uo pipefail
cd "$(dirname "$0")/.." || exit 2

fail=0 count=0
while IFS= read -r file; do
    while IFS= read -r target; do
        case $target in http://*|https://*|mailto:*|'#'*|'') continue ;; esac
        count=$((count + 1))
        path=${target%%#*}
        [ -e "$(dirname "$file")/$path" ] || { echo "$file: broken link to $target"; fail=1; }
    done < <(grep -oE '\]\([^) ]+\)|(src|href)="[^"]+"' "$file" | sed -E 's/^\]\(//; s/\)$//; s/^(src|href)="//; s/"$//')
done < <(find . -name '*.md' -not -path './.git/*')

[ $fail -eq 0 ] && echo "OK: $count links work"
exit $fail
