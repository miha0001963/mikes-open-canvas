#!/usr/bin/env bash
set -e

REPO="miha0001963/mikes-open-canvas"
DMG_NAME="Mikes-Open-Canvas-mac-arm64.dmg"

echo "Downloading Mike's Open Canvas..."
DOWNLOAD_URL=$(curl -fsSL "https://api.github.com/repos/$REPO/releases/latest" | grep "browser_download_url.*$DMG_NAME" | cut -d '"' -f 4)
curl -L -o "/tmp/$DMG_NAME" "$DOWNLOAD_URL"

echo "Mounting disk image..."
MOUNT=$(hdiutil attach "/tmp/$DMG_NAME" -nobrowse | grep Volumes | awk '{print $3}')

echo "Installing to /Applications..."
cp -R "$MOUNT/Mike's Open Canvas.app" /Applications/
xattr -cr "/Applications/Mike's Open Canvas.app"
hdiutil detach "$MOUNT" -quiet

rm "/tmp/$DMG_NAME"
echo "Installed! Open Mike's Open Canvas from Applications or Spotlight."
