#!/usr/bin/env bash
# Aurora Panel setup. Keep aurora-panel.zip in the same folder. Run: sudo bash aurora-install.sh
set -euo pipefail
[ "$(id -u)" = 0 ] || { echo "Run with: sudo bash aurora-install.sh"; exit 1; }
HERE="$(cd "$(dirname "$0")" && pwd)"
printf '\n\033[38;5;220m  ♛  A U R O R A   P A N E L  ♛\n  Your World. Our Power.\033[0m\n\n'
if command -v apt-get >/dev/null; then apt-get update -qq; apt-get install -y -qq unzip python3 python3-pip
elif command -v dnf >/dev/null; then dnf install -y -q unzip python3 python3-pip
else echo "Use Ubuntu, Debian or a dnf based system"; exit 1; fi
if [ ! -d /opt/aurora-panel ]; then
  unzip -q "$HERE/aurora-panel.zip" -d /opt
else
  echo "/opt/aurora-panel already exists, opening its menu (files are not replaced)"
fi
cd /opt/aurora-panel
# Node.js, Java and PM2 are installed automatically by menu option 1
APP_DIR=/opt/aurora-panel exec bash install.sh
