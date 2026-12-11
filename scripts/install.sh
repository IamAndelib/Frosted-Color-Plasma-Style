#!/usr/bin/env bash
# Install the style for the current user, replacing any older copy.
set -euo pipefail
repo=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
dest="${XDG_DATA_HOME:-$HOME/.local/share}/plasma/desktoptheme/Frosted-Breeze"

rm -rf "$dest"
mkdir -p "$(dirname "$dest")"
cp -R "$repo/Frosted-Breeze" "$dest"
cp "$repo/LICENSE" "$repo/NOTICE" "$dest/"
echo "Installed to $dest"
echo "Pick Frosted Color Plasma in System Settings under Plasma Style."
echo "Already using it? Reload with: systemctl --user restart plasma-plasmashell"
