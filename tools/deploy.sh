#!/usr/bin/env bash
# From the laptop: checks this repository, then copies it to both servers and
# puts the homelab command in place. It changes no app: for that, run
# `homelab update <app>` on the server.
# Usage: bash tools/deploy.sh [server...]
set -uo pipefail
cd "$(dirname "$0")/.." || exit 2

bash tools/check-all.sh || { echo "Not copied. Fix the lines above first."; exit 1; }

servers=("$@")
[ $# -gt 0 ] || servers=(fedorabms homeserver)
failed=0
for server in "${servers[@]}"; do
    if ! ssh -o ConnectTimeout=5 "$server" true 2>/dev/null; then
        echo "$server: not reachable, skipped"
        failed=1
        continue
    fi
    # shellcheck disable=SC2016  # $HOME must be the server's
    if rsync -a --delete --exclude .git ./ "$server:fedora-45-homelab/" \
        && ssh "$server" 'mkdir -p "$HOME/.local/bin" && install -m 755 "$HOME/fedora-45-homelab/ops/homelab" "$HOME/.local/bin/homelab"'; then
        echo "$server: up to date"
    else
        echo "$server: FAILED"
        failed=1
    fi
done
exit $failed
