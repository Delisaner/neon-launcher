#!/bin/bash
# Local Apple Silicon build of NeonLauncher (run by double-click in Finder)
set -e
cd "$(dirname "$0")"
PY="$PWD/mclauncher/bin/python"
PIP="$PWD/mclauncher/bin/pip"

"$PIP" install -q pyinstaller minecraft-launcher-lib requests customtkinter tkinterdnd2 pillow
rm -rf build dist
"$PWD/mclauncher/bin/pyinstaller" --onedir --windowed --name NeonLauncher --icon icon.icns \
  --collect-all customtkinter --collect-all tkinterdnd2 \
  --collect-all minecraft_launcher_lib \
  --hidden-import PIL._tkinter_finder launcher.py
rm -f NeonLauncher-mac-apple-silicon.dmg
rm -rf dmg-stage
mkdir dmg-stage
cp -R dist/NeonLauncher.app dmg-stage/
ln -s /Applications dmg-stage/Applications
hdiutil create -volname NeonLauncher -srcfolder dmg-stage \
  -ov -format UDZO NeonLauncher-mac-apple-silicon.dmg
rm -rf dmg-stage
echo "Готово: $PWD/NeonLauncher-mac-apple-silicon.dmg"
