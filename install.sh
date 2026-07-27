#!/bin/bash
# Playtomic -> Xero one-line macOS installer.
#
#   curl -fsSL https://raw.githubusercontent.com/daniyalKhaibullin/playtomic-xero-app/main/install.sh | bash
#
# Downloads the latest release into /Applications and opens it. Files fetched
# with curl carry no quarantine flag, so Gatekeeper shows no warnings - and we
# clear the attribute explicitly anyway (the unzip inherits nothing, but be
# safe). Safe to re-run: it quits the app if it is running, removes EVERY old
# copy it can find (including hand-downloaded ones in Downloads/Desktop, which
# ARE quarantined and fail with Launch Services error -600), then installs the
# newest version fresh.
set -euo pipefail

REPO="daniyalKhaibullin/playtomic-xero-app"
ZIP_URL="https://github.com/${REPO}/releases/latest/download/Playtomic.Xero.macOS.zip"
APP_NAME="Playtomic Xero.app"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

# Quit the app if it is currently running - replacing a running app is how you
# end up with a half-dead copy that Launch Services refuses to open (-600).
osascript -e 'tell application "Playtomic Xero" to quit' >/dev/null 2>&1 || true
pkill -f "Playtomic Xero.app/Contents/MacOS" 2>/dev/null || true
sleep 1

# Remove every previous copy, wherever it was put. A zip downloaded through
# the browser is quarantined; the app inside it opens once via right-click at
# best and often just fails with error -600. Leaving those copies around means
# people keep launching the broken one, so sweep the usual spots.
echo "Removing previous copies..."
for dir in "/Applications" "$HOME/Applications" "$HOME/Downloads" "$HOME/Desktop"; do
  [ -d "$dir" ] || continue
  /usr/bin/find "$dir" -maxdepth 2 -name "$APP_NAME" -prune -exec rm -rf {} + 2>/dev/null || true
done
# ...and the leftover release zips in Downloads that Finder re-expands.
rm -f "$HOME/Downloads/Playtomic.Xero.macOS"*.zip 2>/dev/null || true

echo "Downloading the latest Playtomic Xero..."
curl -fSL --progress-bar "$ZIP_URL" -o "$TMP/app.zip"

echo "Installing into /Applications..."
ditto -xk "$TMP/app.zip" "$TMP/unzipped"
APP_SRC="$(/usr/bin/find "$TMP/unzipped" -maxdepth 2 -name "*.app" -print -quit)"
[ -n "$APP_SRC" ] || { echo "ERROR: no .app found in the download."; exit 1; }
ditto "$APP_SRC" "/Applications/$APP_NAME"
xattr -cr "/Applications/$APP_NAME" 2>/dev/null || true

echo "Done - opening it now. Your browser will show the control panel."
open "/Applications/$APP_NAME"
