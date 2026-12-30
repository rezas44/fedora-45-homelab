#!/usr/bin/env bash
# The weekly routine, from the laptop, in one command:
#   1. copies the newest backups to this laptop
#   2. stores the laptop folders you listed on fedorabms (chapter 14, step 3)
#   3. checks both servers
#   4. says which apps have a new version
# Apart from ~/laptop-backups it changes nothing on the servers.
# Usage: bash tools/weekly.sh
set -uo pipefail
cd "$(dirname "$0")/.." || exit 2
umask 077

echo "── Backups ─────────────────────────────"
mkdir -p "$HOME/Backups/fedorabms"
if rsync -a --ignore-existing --exclude 'partial-*' --exclude 'before-*' fedorabms:backups/ "$HOME/Backups/fedorabms/"; then
    newest=$(find "$HOME/Backups/fedorabms" -mindepth 1 -maxdepth 1 -type d -name '20*' | sort | tail -n 1)
    if [ -n "$newest" ] && (cd "$newest" && sha256sum --quiet -c SHA256SUMS); then
        echo "Newest copy: $(basename "$newest"), complete"
    else
        echo "PROBLEM: the newest copy is missing or damaged"
    fi
    # Two months of copies are enough here.
    find "$HOME/Backups/fedorabms" -mindepth 2 -type f -mtime +60 -delete
    find "$HOME/Backups/fedorabms" -mindepth 1 -type d -empty -delete
else
    echo "PROBLEM: could not copy the backups"
fi

echo
echo "── Laptop folders ──────────────────────"
list="$HOME/.config/homelab/laptop-folders"
folders=()
missing=0
if [ -f "$list" ]; then
    while IFS= read -r folder || [ -n "$folder" ]; do
        folder="${folder%/}"
        case "$folder" in ''|'#'*) continue ;; esac
        if [ -e "$HOME/$folder" ]; then
            folders+=("./$folder")
        else
            echo "PROBLEM: ~/$folder does not exist"
            missing=1
        fi
    done < "$list"
fi
if [ "${#folders[@]}" -eq 0 ]; then
    echo "note: no folders listed, see chapter 14, step 3"
else
    name="laptop-$(date +%F_%H%M%S).tar.gz"
    # Stored under a temporary name first, so an interrupted copy never looks finished.
    tar -C "$HOME" --exclude=node_modules --exclude=.venv --exclude=.cache -czf - "${folders[@]}" |
        ssh -o ConnectTimeout=5 fedorabms 'umask 077; mkdir -p laptop-backups && cat > laptop-backups/partial'
    state=("${PIPESTATUS[@]}")
    # tar's code 1 only means that a file changed while it was read.
    if [ "${state[0]}" -le 1 ] && [ "${state[1]}" -eq 0 ] &&
        ssh -o ConnectTimeout=5 fedorabms "cd laptop-backups && gzip -t partial && mv partial $name"; then
        echo "Stored: $name"
        if [ "$missing" -eq 0 ]; then
            ssh -o ConnectTimeout=5 fedorabms 'cd laptop-backups && ls -1r laptop-*.tar.gz | tail -n +5 | while IFS= read -r old; do rm -- "$old"; done'
        fi
    else
        echo "PROBLEM: the laptop folders were not stored"
    fi
fi

for server in fedorabms homeserver; do
    echo
    echo "── $server ─────────────────────────────"
    # shellcheck disable=SC2016
    ssh -o ConnectTimeout=5 "$server" '"$HOME/.local/bin/homelab" check' || [ $? -ne 255 ] || echo "not reachable (switched off?)"
done

echo
echo "── New versions ────────────────────────"
bash tools/check-updates.sh
