#!/usr/bin/env bash
# Updates the editor and this add-on, and attaches multiplayer to the new version.
cd -- "$(dirname -- "${BASH_SOURCE[0]}")" || exit 1

if ! command -v node >/dev/null 2>&1; then
  echo "Node.js is not installed. Install the LTS version from https://nodejs.org and run this script again."
  read -rp "Press Enter to continue..."
  exit 1
fi

node multiplayer/addon.mjs update "$@"
status=$?
read -rp "Press Enter to continue..."
exit "$status"
