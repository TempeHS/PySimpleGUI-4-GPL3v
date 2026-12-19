#!/usr/bin/env bash
# Runs every time the Codespace starts: brings up the virtual desktop in the background.
set -euo pipefail

cd "$(dirname "$0")/.."

nohup bash .devcontainer/desktop.sh > /tmp/novnc-desktop.log 2>&1 &

echo "Desktop starting in the background. Log file: /tmp/novnc-desktop.log"
