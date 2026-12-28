#!/bin/sh
# Builds dist/Perigee-VERSION-mac.dmg and .zip. Needs dmgbuild: pip install dmgbuild
set -e
cd "$(dirname "$0")/.."
[ -n "$SKIP_APP" ] || ./scripts/mac-app.sh
version=$(./scripts/version.sh)
# One picture for ordinary screens and one for sharp ones, in the same file.
sips -s format tiff -z 420 660 -s dpiWidth 72 -s dpiHeight 72 scripts/art/dmg.png --out dist/dmg-1.tiff > /dev/null
sips -s format tiff -s dpiWidth 144 -s dpiHeight 144 scripts/art/dmg.png --out dist/dmg-2.tiff > /dev/null
tiffutil -cathidpicheck dist/dmg-1.tiff dist/dmg-2.tiff -out scripts/art/dmg.tiff 2> /dev/null
rm -f dist/dmg-1.tiff dist/dmg-2.tiff "dist/Perigee-$version-mac.dmg"
"${DMGBUILD:-dmgbuild}" -s scripts/dmg.py Perigee "dist/Perigee-$version-mac.dmg" > /dev/null
rm -f scripts/art/dmg.tiff
# What the app downloads to update itself.
rm -f "dist/Perigee-$version-mac.zip"
ditto -c -k --keepParent dist/Perigee.app "dist/Perigee-$version-mac.zip"
# The app inside has to pass the check macOS makes, once it's been copied out.
at=$(mktemp -d)
hdiutil attach -nobrowse -readonly -mountpoint "$at/disk" "dist/Perigee-$version-mac.dmg" > /dev/null 2>&1
cp -R "$at/disk/Perigee.app" "$at/"
hdiutil detach "$at/disk" > /dev/null 2>&1
codesign --verify --deep --strict "$at/Perigee.app"
rm -r "$at"
ls -la dist/Perigee-"$version"-mac.*
