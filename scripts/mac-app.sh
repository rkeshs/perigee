#!/bin/sh
# Builds Perigee.app for this Mac, for trying the app with its icon. It isn't signed for sharing.
set -e
cd "$(dirname "$0")/.."
"${BLOOD:-$HOME/.blood/bin/blood}" build perigee.app.main -o dist/perigee
"${BLOOD:-$HOME/.blood/bin/blood}" build perigee.cli.main -o dist/perigee-cli
app=dist/Perigee.app/Contents
version=$(sed -n 's/^ *version: "\(.*\)"/\1/p' app/package.blood)
rm -rf dist/Perigee.app
mkdir -p "$app/MacOS" "$app/Resources"
cp dist/perigee dist/perigee-cli "$app/MacOS/"
cp -R app/assets "$app/Resources/assets"
# Light and dark icons for newer systems, and a plain one for older ones. Needs Xcode.
xcrun actool "$PWD/app/icon/perigee.icon" --compile "$PWD/$app/Resources" --platform macosx \
  --minimum-deployment-target 13.0 --app-icon perigee --output-partial-info-plist "$PWD/dist/icon.plist" > /dev/null
rm -f dist/icon.plist
cat > "$app/Info.plist" <<P
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
<key>CFBundleName</key><string>Perigee</string>
<key>CFBundleDisplayName</key><string>Perigee</string>
<key>CFBundleIdentifier</key><string>top.yeetfactory.perigee</string>
<key>CFBundleExecutable</key><string>perigee</string>
<key>CFBundleIconFile</key><string>perigee</string>
<key>CFBundleIconName</key><string>perigee</string>
<key>CFBundlePackageType</key><string>APPL</string>
<key>CFBundleShortVersionString</key><string>$version</string>
<key>CFBundleVersion</key><string>$version</string>
<key>LSMinimumSystemVersion</key><string>15.0</string>
<key>NSHighResolutionCapable</key><true/>
</dict></plist>
P
# The command inside is signed first, since the app's own signature covers it.
codesign --force --sign - "$app/MacOS/perigee-cli" 2>/dev/null
codesign --force --sign - dist/Perigee.app 2>/dev/null
echo "dist/Perigee.app"
