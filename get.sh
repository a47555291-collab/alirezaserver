#!/usr/bin/env bash
set -euo pipefail
umask 077
base=https://raw.githubusercontent.com/a47555291-collab/alirezaserver/main
sha=6dd2e08a216d93bd1b2dc4a953b4d14c12255dd182dcff52d27300ad477d9959
tmp=$(mktemp ./install.sh.XXXXXXXX)
trap 'rm -f -- "$tmp"' EXIT
curl -fSL --proto '=https' --retry 3 --connect-timeout 20 --max-time 600 "$base/install.sh?sha=$sha" -o "$tmp"
echo "$sha  $tmp" | sha256sum --check -
bash -n "$tmp"
mv -fT -- "$tmp" ./install.sh
trap - EXIT
exec bash ./install.sh "$@"
