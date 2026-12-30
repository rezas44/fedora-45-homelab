#!/usr/bin/env bash
# Checks that every command block in the guide is valid shell. Nothing is run:
# `bash -n` and `fish -n` only read the code.
#   ```bash  -> checked with bash (homeserver and fedorabms)
#   ```fish  -> checked with fish (the laptop)
# Usage: bash tools/check-commands.sh [files...]
set -uo pipefail
cd "$(dirname "$0")/.." || exit 2

have_fish=1
command -v fish >/dev/null || { have_fish=0; echo "note: fish is not installed, fish blocks are skipped"; }

if [ $# -gt 0 ]; then files=("$@"); else mapfile -t files < <(find . -name '*.md' -not -path './.git/*' | sort); fi

fail=0 blocks=0
for f in "${files[@]}"; do
    lang="" code="" start=0 n=0
    while IFS= read -r raw || [ -n "$raw" ]; do
        n=$((n + 1))
        line=${raw#"${raw%%[![:space:]]*}"}      # without indentation
        if [[ $line =~ ^\`\`\`([a-z]*)$ ]]; then
            if [ -z "$lang" ]; then
                lang=${BASH_REMATCH[1]:-none} code="" start=$n
                continue
            fi
            case $lang in
                bash) blocks=$((blocks + 1))
                      bash -n <<<"$code" 2>/dev/null || { echo "$f:$start: bash cannot read this block"; fail=1; } ;;
                fish) blocks=$((blocks + 1))
                      if [ $have_fish = 1 ] && ! fish -n -c "$code" 2>/dev/null; then
                          echo "$f:$start: fish cannot read this block"; fail=1
                      fi ;;
            esac
            lang=""
            continue
        fi
        [ -n "$lang" ] && code+=$raw$'\n'
    done < "$f"
    [ -z "$lang" ] || { echo "$f:$start: code block is never closed"; fail=1; }
done

[ $fail -eq 0 ] && echo "OK: $blocks command blocks are valid"
exit $fail
