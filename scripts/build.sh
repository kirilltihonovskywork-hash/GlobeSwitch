#!/bin/sh
# Builds build/GlobeSwitch.app (universal) and build/GlobeSwitch.zip.
# SIGN_ID="Developer ID Application: …" signs with your certificate; default is ad-hoc.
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
codesign --force --options runtime --sign "${SIGN_ID:--}" "$APP"
ditto -c -k --keepParent "$APP" build/GlobeSwitch.zip
echo "Built $APP"
