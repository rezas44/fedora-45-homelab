#!/usr/bin/env bash
# Compares the version of every app in this repository with the newest release
# on GitHub. Only reads. Pre-releases are ignored.
# Usage: bash tools/check-updates.sh
set -uo pipefail
cd "$(dirname "$0")/.." || exit 2

# image (without version) | GitHub project | how a release tag looks
list='
ghcr.io/aientech/dossier|AienTech/dossier|^v[0-9]+\.[0-9]+\.[0-9]+$
ghcr.io/open-webui/open-webui|open-webui/open-webui|^v[0-9]+\.[0-9]+\.[0-9]+$
docker.io/library/caddy|caddyserver/caddy|^v[0-9]+\.[0-9]+\.[0-9]+$
ghcr.io/dgtlmoon/changedetection.io|dgtlmoon/changedetection.io|^[0-9]+\.[0-9]+\.[0-9]+$
docker.io/freshrss/freshrss|FreshRSS/FreshRSS|^[0-9]+\.[0-9]+\.[0-9]+$
docker.io/binwiederhier/ntfy|binwiederhier/ntfy|^v[0-9]+\.[0-9]+\.[0-9]+$
ghcr.io/karakeep-app/karakeep|karakeep-app/karakeep|^v[0-9]+\.[0-9]+\.[0-9]+$
ghcr.io/paperless-ngx/paperless-ngx|paperless-ngx/paperless-ngx|^v[0-9]+\.[0-9]+\.[0-9]+$
docker.io/vaultwarden/server|dani-garcia/vaultwarden|^[0-9]+\.[0-9]+\.[0-9]+$
docker.io/louislam/uptime-kuma|louislam/uptime-kuma|^[0-9]+\.[0-9]+\.[0-9]+$
ghcr.io/immich-app/immich-server|immich-app/immich|^v[0-9]+\.[0-9]+\.[0-9]+$
docker.io/jellyfin/jellyfin|jellyfin/jellyfin|^v[0-9]+(\.[0-9]+)+$
localhost/anki-sync|ankitects/anki|^[0-9]{2}\.[0-9]{2}(\.[0-9]+)?$
'
news=0 unknown=0
while IFS='|' read -r image project pattern; do
    [ -n "$image" ] || continue
    here=$(grep -rhoE "^Image=$image:[^ ]+" apps machines simulation | head -n 1 | sed "s#^Image=$image:##; s/-alpine\$//")
    [ -n "$here" ] || continue
    newest=$(git ls-remote --tags --refs "https://github.com/$project" 2>/dev/null </dev/null | sed 's#.*refs/tags/##' | grep -E "$pattern" | sort -V | tail -n 1)
    if [ -z "$newest" ]; then
        echo "?   ${image##*/}: could not ask GitHub"
        unknown=1
    elif [ "${newest#v}" != "${here#v}" ]; then
        printf 'NEW %-20s %s -> %s   https://github.com/%s/releases\n' "${image##*/}" "$here" "$newest" "$project"
        news=$((news + 1))
    fi
done <<< "$list"

if [ $unknown = 0 ]; then echo "$news with a newer version."; fi
echo "Not checked here: SearXNG, llama.cpp and PostgreSQL (see docs, chapter 16)."
