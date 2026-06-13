#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

mkdir -p "$HOME/gamepad-tester"
mkdir -p "$HOME/bin"
mkdir -p "$HOME/Desktop"

cp "$REPO_DIR/web/index.html" "$HOME/gamepad-tester/index.html"
cp "$REPO_DIR/bin/start-gamepad-tester" "$HOME/bin/start-gamepad-tester"
chmod +x "$HOME/bin/start-gamepad-tester"

cat > "$HOME/Desktop/Gamepad-Tester.desktop" <<DESKTOP
[Desktop Entry]
Type=Application
Name=Gamepad Tester
Comment=Start local gamepad tester server and open browser
Exec=$HOME/bin/start-gamepad-tester
Terminal=true
Icon=input-gaming
Categories=Utility;
StartupNotify=false
DESKTOP

chmod +x "$HOME/Desktop/Gamepad-Tester.desktop"
gio set "$HOME/Desktop/Gamepad-Tester.desktop" metadata::trusted true 2>/dev/null || true

echo "Installed local gamepad tester."
echo "Desktop launcher: $HOME/Desktop/Gamepad-Tester.desktop"
echo "Tester files:      $HOME/gamepad-tester"
echo "Launcher script:   $HOME/bin/start-gamepad-tester"
