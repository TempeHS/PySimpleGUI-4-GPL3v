#!/usr/bin/env bash
# Runs once when the Codespace is created.
# Installs the virtual desktop (Xvfb + fluxbox + x11vnc + noVNC) and the Python
# packages the Demo Programs use.
set -euo pipefail

cd "$(dirname "$0")/.."

bash .devcontainer/desktop.sh --install-only

python -m pip install --upgrade pip
# Some demo packages are optional extras; one failing must not break the Codespace.
python -m pip install -r requirements_demo.txt \
	|| echo "WARNING: some packages in requirements_demo.txt failed to install. The GUI still works."

chmod +x start.sh script.sh .devcontainer/*.sh

echo "Codespace setup complete. Open port 6080 (Ports tab) to see the desktop, then run: bash start.sh"
