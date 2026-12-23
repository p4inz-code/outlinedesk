#!/bin/sh
# Puts an Outlinedesk licence key into the app's settings file on macOS or Linux.
# Run it while Outlinedesk is closed, as the person who will use the app.
#   sh seed-licence.sh /path/to/licence.deskkey [data-folder]
# Default data folder: ~/Library/Application Support/Outlinedesk (macOS), ~/.config/Outlinedesk (Linux).
# Other settings in settings.json are kept. Needs only sh, sed, tr, grep and printf.
set -e
KEYFILE="$1"
[ -n "$KEYFILE" ] || { echo "usage: sh seed-licence.sh licence.deskkey [data-folder]" >&2; exit 2; }
if [ -n "$2" ]; then DIR="$2"
elif [ "$(uname)" = "Darwin" ]; then DIR="$HOME/Library/Application Support/Outlinedesk"
else DIR="${XDG_CONFIG_HOME:-$HOME/.config}/Outlinedesk"; fi
RAW=$(tr -d ' \r\n\t' < "$KEYFILE")
case "$RAW" in
  '{'*) RAW=$(printf '%s' "$RAW" | sed -E 's/.*"key":"([^"]*)".*/\1/') ;;
esac
printf '%s' "$RAW" | grep -Eq '^DESK-[A-Za-z0-9_-]+\.[A-Za-z0-9_-]+$' || { echo "That does not look like an Outlinedesk key file." >&2; exit 1; }
mkdir -p "$DIR"
FILE="$DIR/settings.json"
if [ -s "$FILE" ]; then
  # settings.json is one line of compact JSON written by the app: drop an old key, then put the new one first
  BODY=$(tr -d '\r\n' < "$FILE" | sed -E 's/"licenseKey":"[^"]*",?//' | sed -E 's/,\}$/}/')
  case "$BODY" in
    '{}') OUT="{\"licenseKey\":\"$RAW\"}" ;;
    '{'*) OUT=$(printf '%s' "$BODY" | sed -E "s/^\{/{\"licenseKey\":\"$RAW\",/") ;;
    *) echo "settings.json is not what the app writes; not changed." >&2; exit 1 ;;
  esac
else
  OUT="{\"licenseKey\":\"$RAW\"}"
fi
printf '%s\n' "$OUT" > "$FILE.tmp"
mv "$FILE.tmp" "$FILE"
echo "Licence key written to $FILE"
