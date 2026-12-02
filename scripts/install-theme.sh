#!/usr/bin/env bash
# Copy the decode-arcade theme to a Recalbox over SSH/SFTP.
# Usage: scripts/install-theme.sh [host]   (default: recalbox.local)
# You will be prompted for the root password (never stored here).
set -euo pipefail
HOST="${1:-recalbox.local}"
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
scp -r "$ROOT/themes/decode-arcade" "root@$HOST:/recalbox/share/themes/"
echo "Installed. On the Recalbox: START > USER INTERFACE SETTINGS > THEME > THEME SET > decode-arcade"
