#!/bin/bash
# Publishes a version: ./scripts/release.sh NOTES.md
# First set the version with version.sh, commit it, and push a tag like v0.2.0. Then run this on a
# Mac once the Release workflow has finished. Needs gh, Xcode and dmgbuild.
set -e
cd "$(dirname "$0")/.."
tag=v$(./scripts/version.sh)
[ -f "$1" ] || { echo "Which file has the notes?"; exit 1; }
[ -z "$(git status --porcelain)" ] || { echo "Commit your changes first."; exit 1; }
[ "$(git rev-parse HEAD)" = "$(git rev-parse "$tag^{commit}")" ] || { echo "This isn't $tag."; exit 1; }
./scripts/mac-dmg.sh > /dev/null
gh release upload "$tag" dist/Perigee-"${tag#v}"-mac.{dmg,zip} --clobber
# Windows setup and zip, Linux AppImage and .deb, Mac .dmg and .zip.
[ "$(gh release view "$tag" --json assets --jq '.assets|length')" = 6 ] || { echo "Some downloads are missing."; exit 1; }
gh release edit "$tag" --notes-file "$1" --draft=false --latest
