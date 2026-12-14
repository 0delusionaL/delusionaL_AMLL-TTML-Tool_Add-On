#!/usr/bin/env bash
# Installs the multiplayer add-on onto the Spicy Lyrics TTML Tool.
# Without arguments it downloads the editor into the "editor" folder here.
# Pass an existing editor folder path to attach to that one instead.
cd -- "$(dirname -- "${BASH_SOURCE[0]}")" || exit 1

if ! command -v node >/dev/null 2>&1; then
  echo "Node.js is not installed. Install the LTS version from https://nodejs.org and run this script again."
  xdg-open "https://nodejs.org/" >/dev/null 2>&1 || true
  read -rp "Press Enter to continue..."
  exit 1
fi

node multiplayer/addon.mjs install "$@"
status=$?
read -rp "Press Enter to continue..."
exit "$status"
