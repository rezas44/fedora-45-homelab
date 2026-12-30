#!/usr/bin/env bash
# Runs every check. Do this before each push.
# Usage: bash tools/check-all.sh
cd "$(dirname "$0")" || exit 2
fail=0
for check in secrets commands links quadlets; do
    printf '%-9s ' "$check"
    bash "./check-$check.sh" || fail=1
done
exit $fail
