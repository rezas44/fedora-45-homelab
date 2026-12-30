#!/usr/bin/env bash
# Looks for things that must never be published: API keys, tokens, private
# keys, password hashes and e-mail addresses. Reads every file git would
# publish. Prints file and line, never the secret itself.
# Usage: bash tools/check-secrets.sh
set -uo pipefail
cd "$(dirname "$0")/.." || exit 2

if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    mapfile -t files < <(git ls-files --cached --others --exclude-standard)
else
    mapfile -t files < <(find . -type f -not -path './.git/*')
fi

fail=0
look() {   # description, pattern, [lines to ignore]
    local hits
    hits=$(grep -nIE -e "$2" -- "${files[@]}" /dev/null 2>/dev/null | grep -v 'tools/check-secrets.sh:' || true)
    [ -n "${3:-}" ] && hits=$(grep -viE -e "$3" <<<"$hits" || true)
    [ -z "$hits" ] && return
    fail=1
    while IFS=: read -r file line _; do echo "$file:$line: $1"; done <<<"$hits"
}

look "private key"            '-----BEGIN [A-Z ]*PRIVATE KEY-----'
look "API key or token"       '(sk-[A-Za-z0-9_-]{20,}|gh[pousr]_[A-Za-z0-9]{30,}|github_pat_[A-Za-z0-9_]{30,}|hf_[A-Za-z0-9]{30,}|AKIA[0-9A-Z]{16}|AIza[0-9A-Za-z_-]{35}|csk-[A-Za-z0-9]{20,}|xox[baprs]-[A-Za-z0-9-]{10,}|tk_[a-z0-9]{29}|tskey-[A-Za-z0-9-]{10,})'
look "password hash"          '(\$(argon2(id|i|d)|2[aby]|6|y)\$[A-Za-z0-9=,+/.$]{20,}|argon2id:[A-Za-z0-9=,+/.:$-]{16,})'
look "login token (JWT)"      'eyJ[A-Za-z0-9_-]{15,}\.[A-Za-z0-9_-]{15,}\.'
look "long random hex string" '(^|[^A-Za-z0-9])[0-9a-f]{64}([^A-Za-z0-9]|$)' 'sha256'
look "e-mail address"         '[A-Za-z0-9._%+-]+@[A-Za-z0-9-]+\.[A-Za-z]{2,}' 'noreply|git@github\.com|@example\.|ugent\.be'

[ $fail -eq 0 ] && echo "OK: no secrets found in ${#files[@]} files"
exit $fail
