#!/usr/bin/env bash
# Start the virtual desktop (if needed) and run a GUI program on it.
# View it at port 6080 in VS Code's Ports tab ("noVNC GUI Desktop").
#
#   bash start.sh                       # the Demo Program Browser
#   bash start.sh main.py               # any Python file in the repo
#   bash start.sh DemoPrograms/Demo_Pong.py
set -euo pipefail

cd "$(dirname "$0")"
bash .devcontainer/desktop.sh
export DISPLAY=:99
export PYTHONPATH="$PWD/lib${PYTHONPATH:+:$PYTHONPATH}"

target="${1:-DemoPrograms/Browser_START_HERE_Demo_Programs_Browser.py}"
[[ -f "$target" ]] || { echo "File not found: $target"; exit 1; }

# Run from the program's own folder: the Demo Programs find PySimpleGUI via "../lib".
cd "$(dirname "$target")"
echo "Running $target on the desktop (port 6080). Press Ctrl+C here to stop it."
exec python "$(basename "$target")"
