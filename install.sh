#!/bin/bash
# Playtomic -> Xero one-line macOS installer.
#
#   curl -fsSL https://raw.githubusercontent.com/daniyalKhaibullin/playtomic-xero-app/main/install.sh | bash
#
# Downloads the latest release into /Applications and opens it. Files fetched
# with curl carry no quarantine flag, so Gatekeeper shows no warnings - and we
# clear the attribute explicitly anyway (the unzip inherits nothing, but be
# safe). Safe to re-run: it just replaces the app with the newest version.
set -euo pipefail

REPO="daniyalKhaibullin/playtomic-xero-app"
ZIP_URL="https://github.com/${REPO}/releases/latest/download/Playtomic.Xero.macOS.zip"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

echo "Downloading the latest Playtomic Xero..."
curl -fSL --progress-bar "$ZIP_URL" -o "$TMP/app.zip"

echo "Installing into /Applications..."
ditto -xk "$TMP/app.zip" "$TMP/unzipped"
APP_SRC="$(/usr/bin/find "$TMP/unzipped" -maxdepth 2 -name "*.app" -print -quit)"
[ -n "$APP_SRC" ] || { echo "ERROR: no .app found in the download."; exit 1; }
rm -rf "/Applications/Playtomic Xero.app"
ditto "$APP_SRC" "/Applications/Playtomic Xero.app"
xattr -cr "/Applications/Playtomic Xero.app" 2>/dev/null || true

echo "Done - opening it now. Your browser will show the control panel."
open "/Applications/Playtomic Xero.app"
