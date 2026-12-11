#!/usr/bin/env bash
# Build the release zip. The version comes from metadata.json.
set -euo pipefail
repo=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
version=$(sed -n 's/.*"Version": "\(.*\)".*/\1/p' "$repo/Frosted-Breeze/metadata.json")
zip="$repo/Frosted-Color-Plasma.$version.zip"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

cp -R "$repo/Frosted-Breeze" "$tmp/"
cp "$repo/LICENSE" "$repo/NOTICE" "$tmp/Frosted-Breeze/"
rm -f "$zip"
(cd "$tmp" && zip -qrX "$zip" Frosted-Breeze)
echo "Built $zip"
