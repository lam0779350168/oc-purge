#!/usr/bin/env bash
# Cài plugin vào OpenCode local (tự động nạp từ ~/.config/opencode/plugins/)
set -euo pipefail
SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DST="${XDG_CONFIG_HOME:-$HOME/.config}/opencode/plugins/oc-purge"
mkdir -p "$(dirname "$DST")"
rm -rf "$DST"
cp -a "$SRC" "$DST"
rm -rf "$DST/.git" "$DST/install.sh"
echo "installed: $DST"
echo "restart opencode; check: opencode plugin list (or run purge_doctor in a session)"
