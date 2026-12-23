#!/bin/sh
# Builds build/GlobeSwitch.app (universal) and build/GlobeSwitch.zip.
# SIGN_ID="Developer ID Application: …" signs with your certificate; default is ad-hoc.
# Release builds use the maintainer's self-signed certificate, so the Input Monitoring permission survives updates.
set -e
cd "$(dirname "$0")/.."
ARCHS="--arch arm64 --arch x86_64"
swift build -c release $ARCHS
BIN="$(swift build -c release $ARCHS --show-bin-path)/GlobeSwitch"
"$BIN" --selftest

APP=build/GlobeSwitch.app
rm -rf build
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
cp "$BIN" "$APP/Contents/MacOS/"
cp Resources/Info.plist "$APP/Contents/"
cp -R Resources/AppIcon.icns Resources/*.lproj "$APP/Contents/Resources/"
KEYCHAIN="$HOME/Library/Keychains/globeswitch-signing.keychain-db"
if [ -z "$SIGN_ID" ] && [ -f "$KEYCHAIN" ]; then
    security unlock-keychain -p "$(security find-generic-password -s globeswitch-signing -w)" "$KEYCHAIN"
    codesign --force --options runtime --keychain "$KEYCHAIN" --sign "GlobeSwitch Signing" "$APP"
else
    codesign --force --options runtime --sign "${SIGN_ID:--}" "$APP"
fi
# iCloud-synced folders add Finder attributes that break strict verification: leave them out and check the zip itself.
ditto -c -k --norsrc --noextattr --keepParent "$APP" build/GlobeSwitch.zip
CHECK=$(mktemp -d)
ditto -x -k build/GlobeSwitch.zip "$CHECK"
codesign --verify --strict "$CHECK/GlobeSwitch.app"
rm -rf "$CHECK"
echo "Built $APP"
