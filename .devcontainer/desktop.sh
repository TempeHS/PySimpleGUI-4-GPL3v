#!/usr/bin/env bash
# Virtual desktop for GUI apps in a Codespace.
#
#   Xvfb (display :99)  ->  fluxbox (window manager)  ->  x11vnc (port 5900)  ->  noVNC (port 6080)
#
# Usage:
#   bash .devcontainer/desktop.sh                 # install anything missing, then start the desktop
#   bash .devcontainer/desktop.sh --install-only  # only install the system packages
#
# Safe to run any number of times: parts that are already running are left alone,
# so an open browser tab is not disconnected.
set -euo pipefail

DISPLAY_NUM=99
SCREEN_SIZE="${SCREEN_SIZE:-1600x900x24}"
VNC_PORT=5900
WEB_PORT=6080
WEB_DIR=/tmp/novnc-web

install_packages_if_missing() {
	local missing=0
	command -v Xvfb >/dev/null 2>&1 || missing=1
	command -v fluxbox >/dev/null 2>&1 || missing=1
	command -v hsetroot >/dev/null 2>&1 || missing=1
	command -v x11vnc >/dev/null 2>&1 || missing=1
	command -v websockify >/dev/null 2>&1 || missing=1
	[[ -f /usr/share/novnc/vnc.html ]] || missing=1
	[[ "$missing" -eq 0 ]] && return 0

	echo "Installing virtual desktop packages..."
	export DEBIAN_FRONTEND=noninteractive
	# hsetroot: fluxbox needs a wallpaper tool, otherwise it pops up an "fbsetbg" warning.
	local pkgs=(xvfb fluxbox hsetroot x11vnc novnc websockify x11-utils fonts-dejavu-core)

	# shellcheck disable=SC1091
	. /etc/os-release
	if [[ "${ID:-}" == "debian" ]]; then
		# Use only the official Debian sources, so a broken third-party apt source
		# in the base image (e.g. an expired Yarn key) cannot stop the install.
		local sources
		sources="$(mktemp)"
		cat > "$sources" <<EOF
deb http://deb.debian.org/debian ${VERSION_CODENAME} main
deb http://deb.debian.org/debian ${VERSION_CODENAME}-updates main
deb http://deb.debian.org/debian-security ${VERSION_CODENAME}-security main
EOF
		local opts=(-o "Dir::Etc::sourcelist=$sources" -o "Dir::Etc::sourceparts=/dev/null")
		sudo apt-get update "${opts[@]}"
		sudo apt-get install -y --no-install-recommends "${opts[@]}" "${pkgs[@]}"
		rm -f "$sources"
	else
		sudo apt-get update || echo "WARNING: apt-get update reported errors; trying the install anyway."
		sudo apt-get install -y --no-install-recommends "${pkgs[@]}"
	fi
}

make_web_dir() {
	# noVNC's files plus an index.html that opens the viewer and connects automatically.
	mkdir -p "$WEB_DIR"
	for f in /usr/share/novnc/*; do
		ln -sfn "$f" "$WEB_DIR/$(basename "$f")"
	done
	rm -f "$WEB_DIR/index.html"
	cat > "$WEB_DIR/index.html" <<'EOF'
<!DOCTYPE html>
<html><head><meta charset="utf-8"><title>GUI Desktop</title>
<meta http-equiv="refresh" content="0; url=vnc.html?autoconnect=true&resize=scale&reconnect=true">
</head><body><a href="vnc.html?autoconnect=true&resize=scale&reconnect=true">Open the GUI desktop</a></body></html>
EOF
}

start_desktop() {
	export DISPLAY=":${DISPLAY_NUM}"
	mkdir -p "/tmp/runtime-$USER" && chmod 700 "/tmp/runtime-$USER"
	export XDG_RUNTIME_DIR="/tmp/runtime-$USER"

	if ! pgrep -f "Xvfb :${DISPLAY_NUM}" >/dev/null; then
		echo "Starting Xvfb on :${DISPLAY_NUM} (${SCREEN_SIZE})..."
		rm -f "/tmp/.X${DISPLAY_NUM}-lock" "/tmp/.X11-unix/X${DISPLAY_NUM}"
		setsid -f Xvfb ":${DISPLAY_NUM}" -screen 0 "$SCREEN_SIZE" -nolisten tcp >/tmp/xvfb.log 2>&1
	fi
	for _ in $(seq 1 50); do
		[[ -S "/tmp/.X11-unix/X${DISPLAY_NUM}" ]] && break
		sleep 0.1
	done

	if ! pgrep -x fluxbox >/dev/null; then
		echo "Starting fluxbox window manager..."
		setsid -f fluxbox >/tmp/fluxbox.log 2>&1
	fi

	if ! pgrep -f "x11vnc.*-rfbport ${VNC_PORT}" >/dev/null; then
		echo "Starting x11vnc on port ${VNC_PORT}..."
		setsid -f x11vnc -display ":${DISPLAY_NUM}" -rfbport "$VNC_PORT" -localhost -nopw \
			-forever -shared -xkb -quiet >/tmp/x11vnc.log 2>&1
	fi

	if ! pgrep -f "websockify.*${WEB_PORT}" >/dev/null; then
		echo "Starting noVNC on port ${WEB_PORT}..."
		make_web_dir
		setsid -f websockify --web "$WEB_DIR" "$WEB_PORT" "localhost:${VNC_PORT}" >/tmp/novnc.log 2>&1
	fi

	echo "Desktop ready: open port ${WEB_PORT} (Ports tab -> 'noVNC GUI Desktop')."
}

install_packages_if_missing
[[ "${1:-}" == "--install-only" ]] && exit 0
start_desktop
