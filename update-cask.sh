#!/usr/bin/env bash
# Usage: ./update-cask.sh 0.1.0  — sets the version and SHA-256 from the GitHub release.
set -euo pipefail
v="${1:?version, e.g. 0.1.0}"
sha=$(curl -fsSL "https://github.com/ayushbhargava220/letitcook/releases/download/v$v/LetItCook.zip.sha256" | awk '{print $1}')
[[ "$sha" =~ ^[0-9a-f]{64}$ ]] || { echo "Could not read checksum for v$v" >&2; exit 1; }
sed -i '' -e "s/^  version \".*\"/  version \"$v\"/" -e "s/^  sha256 \".*\"/  sha256 \"$sha\"/" Casks/letitcook.rb
echo "Cask updated to $v ($sha)"
