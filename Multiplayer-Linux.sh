#!/usr/bin/env bash
# Starts the TTML Tool with multiplayer. Keep this window open while you play.
cd -- "$(dirname -- "${BASH_SOURCE[0]}")" || exit 1

if ! command -v node >/dev/null 2>&1; then
  echo "Node.js is not installed. Install the LTS version from https://nodejs.org and run this script again."
  xdg-open "https://nodejs.org/" >/dev/null 2>&1 || true
  read -rp "Press Enter to continue..."
  exit 1
fi

node multiplayer/launcher.mjs "$@"
status=$?
if [ "$status" -ne 0 ]; then
  read -rp "Press Enter to continue..."
fi
exit "$status"
