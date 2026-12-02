#!/usr/bin/env bash
# Generate build/recalbox.conf from config/recalbox.conf.template using values
# from a gitignored .env (or secrets.env). The output contains real secrets:
# it is gitignored. Never commit it.
#
# Usage: scripts/apply-secrets.sh [env-file] [output-file]
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ENV_FILE="${1:-}"
OUT="${2:-$ROOT/build/recalbox.conf}"
TEMPLATE="$ROOT/config/recalbox.conf.template"

if [[ -z "$ENV_FILE" ]]; then
  for f in "$ROOT/.env" "$ROOT/secrets.env"; do
    [[ -f "$f" ]] && ENV_FILE="$f" && break
  done
fi
[[ -n "$ENV_FILE" && -f "$ENV_FILE" ]] || { echo "No .env / secrets.env found. Copy .env.example to .env and fill it." >&2; exit 1; }

# Parse KEY=VALUE literally (no shell evaluation, so &, *, $, | in values are safe).
while IFS= read -r line || [[ -n "$line" ]]; do
  [[ "$line" =~ ^[[:space:]]*(#|$) ]] && continue
  key="${line%%=*}"
  val="${line#*=}"
  key="${key//[[:space:]]/}"
  case "$key" in
    WIFI_SSID|WIFI_KEY|WIFI2_SSID|WIFI2_KEY|ROOT_PASSWORD) printf -v "$key" '%s' "$val" ;;
  esac
done < "$ENV_FILE"

missing=()
for v in WIFI_SSID WIFI_KEY WIFI2_SSID WIFI2_KEY ROOT_PASSWORD; do
  [[ -n "${!v:-}" ]] || missing+=("$v")
done
if ((${#missing[@]})); then
  echo "Missing values in $ENV_FILE: ${missing[*]}" >&2
  exit 1
fi

# Escape for the sed replacement part: backslash, ampersand, delimiter.
esc() { printf '%s' "$1" | sed -e 's/[\\&|]/\\&/g'; }

mkdir -p "$(dirname "$OUT")"
sed \
  -e "s|__WIFI_SSID__|$(esc "$WIFI_SSID")|g" \
  -e "s|__WIFI_KEY__|$(esc "$WIFI_KEY")|g" \
  -e "s|__WIFI2_SSID__|$(esc "$WIFI2_SSID")|g" \
  -e "s|__WIFI2_KEY__|$(esc "$WIFI2_KEY")|g" \
  -e "s|__ROOT_PASSWORD__|$(esc "$ROOT_PASSWORD")|g" \
  "$TEMPLATE" > "$OUT"
chmod 600 "$OUT"

if grep -q '__[A-Z0-9_]*__' "$OUT"; then
  echo "Warning: unreplaced placeholders remain in $OUT" >&2
fi
echo "Wrote $OUT (contains secrets, gitignored). Copy it to /recalbox/share/system/recalbox.conf"
