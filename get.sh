#!/usr/bin/env bash
set -euo pipefail
umask 077
base=https://raw.githubusercontent.com/a47555291-collab/alirezaserver/7fdb7d242a60705a578d887e4ded07f18dcab1f6
sha=a78c3619711105c10e637a88989d1638f4fb4b3026e52edb5f77b13055240c20
tmp=$(mktemp ./install.sh.XXXXXXXX)
trap 'rm -f -- "$tmp"' EXIT
curl -fSL --proto '=https' --retry 3 --connect-timeout 20 --max-time 600 "$base/install.sh" -o "$tmp"
echo "$sha  $tmp" | sha256sum --check -
bash -n "$tmp"
mv -fT -- "$tmp" ./install.sh
trap - EXIT
exec bash ./install.sh "$@"
