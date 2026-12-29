#!/bin/bash
# Builds the Linux AppImage and .deb into dist. Needs Blood, Clang 19, patchelf, and wgpu-native v29
# with its headers in /usr/local; see .github/workflows/release.yml.
set -e
cd "$(dirname "$0")/.."
version=$(./scripts/version.sh)
printf '#!/bin/sh\nexec clang-19 -DUI_LINUX_HAS_WGPU=1 "$@"\n' > /tmp/perigee-cc && chmod +x /tmp/perigee-cc
root=dist/linux/perigee
rm -rf dist/linux && mkdir -p $root/bin $root/lib
BLOOD_CC=/tmp/perigee-cc BLOOD_CPU=generic blood build perigee.app.main -o $root/bin/perigee
BLOOD_CPU=generic blood build perigee.cli.main -o $root/bin/perigee-cli
patchelf --set-rpath '$ORIGIN/../lib' $root/bin/perigee
cp /usr/local/lib/libwgpu_native.so $root/lib/
cp -r app/assets $root/bin/assets
cp LICENSE THIRD-PARTY-NOTICES.md $root/

desktop() { cat <<X
[Desktop Entry]
Type=Application
Name=Perigee
Comment=Every agent skill you have, in one place
Exec=${1:-perigee}
Icon=perigee
Terminal=false
Categories=Development;
StartupWMClass=Perigee
X
}

# AppImage: one file that runs anywhere.
dir=dist/linux/Perigee.AppDir
mkdir -p $dir/usr && cp -r $root/* $dir/usr/
desktop > $dir/perigee.desktop && cp app/icon/dark.png $dir/perigee.png && ln -s perigee.png $dir/.DirIcon
# `Perigee.AppImage cli ...` is the command line tool. The command in ~/.local/bin runs that.
cat > $dir/AppRun <<'X'
#!/bin/sh
bin="$(dirname "$(readlink -f "$0")")/usr/bin"
if [ "$1" = cli ]; then shift; exec "$bin/perigee-cli" "$@"; fi
exec "$bin/perigee" "$@"
X
chmod +x $dir/AppRun
arch=$(uname -m)
tool=/tmp/appimagetool-$arch
[ -x $tool ] || { curl -fsSL -o $tool https://github.com/AppImage/appimagetool/releases/download/continuous/appimagetool-$arch.AppImage && chmod +x $tool; }
ARCH=$arch $tool --appimage-extract-and-run --no-appstream $dir dist/Perigee-$version-linux-$arch.AppImage > /dev/null

# .deb: for Ubuntu and Debian.
deb=dist/linux/deb
mkdir -p $deb/DEBIAN $deb/opt $deb/usr/bin $deb/usr/share/applications $deb/usr/share/icons/hicolor/512x512/apps
cp -r $root $deb/opt/perigee && ln -s /opt/perigee/bin/perigee-cli $deb/usr/bin/perigee
desktop /opt/perigee/bin/perigee > $deb/usr/share/applications/perigee.desktop && cp app/icon/dark.png $deb/usr/share/icons/hicolor/512x512/apps/perigee.png
cat > $deb/DEBIAN/control <<X
Package: perigee
Version: $version
Section: devel
Priority: optional
Architecture: $(dpkg --print-architecture)
Depends: libc6 (>= 2.34), libwayland-client0, libxkbcommon0, libxcb1, libxcb-randr0, libharfbuzz0b, libfontconfig1, libfreetype6, libvulkan1, git, curl
Recommends: mesa-vulkan-drivers, zenity | kdialog
Maintainer: rkeshs <rkeshs@users.noreply.github.com>
Homepage: https://github.com/rkeshs/perigee
Description: Every agent skill you have, in one place
 A desktop app to find, install, update and remove skills for coding agents
 such as Claude Code, Codex and Cursor.
X
dpkg-deb --root-owner-group --build $deb dist/Perigee-$version-linux-$(dpkg --print-architecture).deb > /dev/null
ls -la dist/Perigee-*
