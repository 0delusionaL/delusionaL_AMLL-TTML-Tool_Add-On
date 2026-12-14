#!/usr/bin/env bash
# Removes the multiplayer add-on from the editor and leaves the editor as its developers publish it.
cd -- "$(dirname -- "${BASH_SOURCE[0]}")" || exit 1

if ! command -v node >/dev/null 2>&1; then
  echo "Node.js is not installed. Install the LTS version from https://nodejs.org and run this script again."
  read -rp "Press Enter to continue..."
  exit 1
fi

node multiplayer/addon.mjs uninstall "$@"
status=$?
read -rp "Press Enter to continue..."
exit "$status"
