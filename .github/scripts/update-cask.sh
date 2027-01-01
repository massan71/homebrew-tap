#!/bin/bash
# Porta un cask all'ultima release GitHub: update-cask.sh <cask> <owner/repo> <nome zip senza versione>
set -euo pipefail
cask="Casks/$1.rb" repo="$2" name="$3"
tag="$(gh release view --repo "$repo" --json tagName --jq .tagName)"
[[ "$tag" =~ ^v[0-9]+(\.[0-9]+)*$ ]] || { echo "Tag inatteso: $tag"; exit 1; }
new="${tag#v}"
old="$(sed -n 's/^  version "\(.*\)"$/\1/p' "$cask")"
if [[ "$(printf '%s\n' "$old" "$new" | sort -V | tail -1)" == "$old" ]]; then echo "$1 è già alla $old"; exit 0; fi
dir="$(mktemp -d)"
gh release download "$tag" --repo "$repo" --pattern "$name-$new.zip" --dir "$dir"
unzip -tq "$dir/$name-$new.zip"
sha="$(shasum -a 256 "$dir/$name-$new.zip" | cut -d' ' -f1)"
sed -i.bak -e "s/^  version \".*\"$/  version \"$new\"/" -e "s/^  sha256 \".*\"$/  sha256 \"$sha\"/" "$cask"
rm "$cask.bak"
grep -qx "  version \"$new\"" "$cask"
grep -qx "  sha256 \"$sha\"" "$cask"
echo "$1: $old → $new"
