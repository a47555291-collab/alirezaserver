#!/usr/bin/env bash
set -euo pipefail
umask 077
base=https://raw.githubusercontent.com/a47555291-collab/alirezaserver/main
sha=50bd80bbc7fd533d008c6b263a02e281fca12395145d0b0222f053a2bb2589d9
tmp=$(mktemp ./install.sh.XXXXXXXX)
trap 'rm -f -- "$tmp"' EXIT
curl -fSL --proto '=https' --retry 3 --connect-timeout 20 --max-time 600 "$base/install.sh?sha=$sha" -o "$tmp"
echo "$sha  $tmp" | sha256sum --check -
bash -n "$tmp"
mv -fT -- "$tmp" ./install.sh
trap - EXIT
exec bash ./install.sh "$@"
