#!/usr/bin/env bash
set -euo pipefail
umask 077
base=https://raw.githubusercontent.com/a47555291-collab/alirezaserver/main
sha=f6ef6549a256d090e4940644c8ceba7179d82e96f40acbc57b880e23d6b212f2
tmp=$(mktemp ./install.sh.XXXXXXXX)
trap 'rm -f -- "$tmp"' EXIT
fetch(){
 curl -fSL --proto '=https' --proto-redir '=https' --retry 3 --connect-timeout 15 --speed-time 45 --speed-limit 512 --max-time 600 "$@" -o "$tmp" &&
 echo "$sha  $tmp" | sha256sum --check --status
}
if ! fetch "$base/install.sh?sha=$sha"; then
 echo 'Raw download failed verification or timed out. Trying GitHub API...' >&2
 fetch -H 'Accept: application/vnd.github.raw+json' 'https://api.github.com/repos/a47555291-collab/alirezaserver/contents/install.sh?ref=main' || { echo 'No verified download. Retry later or use the repository ZIP.' >&2; exit 1; }
fi
echo "$sha  $tmp" | sha256sum --check -
bash -n "$tmp"
mv -fT -- "$tmp" ./install.sh
trap - EXIT
exec bash ./install.sh "$@"
