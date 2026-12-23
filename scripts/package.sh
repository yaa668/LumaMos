#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
DD="$1"
out="$PWD/dist"
mkdir -p "$out"
src="$DD/Build/Products/Release/LumaMos.app"
bin="$src/Contents/MacOS/LumaMos"
version=$(/usr/libexec/PlistBuddy -c 'Print CFBundleShortVersionString' "$src/Contents/Info.plist")
test "$version" = 1.0.0
test "$(/usr/libexec/PlistBuddy -c 'Print CFBundleIdentifier' "$src/Contents/Info.plist")" = com.yaa668.lumamos
lipo -verify_arch x86_64 arm64 "$bin"
lipo -archs "$bin"
codesign --verify --strict --deep --verbose=2 "$src"
test -f "$src/Contents/Resources/Notices.txt"
test -z "$(find "$src" -iname 'Sparkle.framework' -o -iname 'Updater.app' -o -name 'Autoupdate')"
if otool -L "$bin" | grep -qi Sparkle; then exit 1; fi
if strings "$bin" | grep -Ei 'appcast\.xml|mos\.caldis\.me|SPUStandardUpdaterController'; then exit 1; fi
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
mkdir -p "$work/root"
ditto "$src" "$work/root/LumaMos.app"
ln -s /Applications "$work/root/Applications"
cp INSTALL.md "$work/root/安装说明.txt"
cp Mos/Notices.txt "$work/root/Notices.txt"
icons="$work/LumaMos.iconset"
mkdir "$icons"
for size in 16 32 128 256 512; do
  for scale in 1 2; do
    suffix=''
    if [[ "$scale" == 2 ]]; then suffix='@2x'; fi
    cp "Mos/Assets.xcassets/AppIcon.appiconset/Base-$((size*scale)).png" "$icons/icon_$size""x$size$suffix.png"
  done
done
iconutil -c icns "$icons" -o "$out/LumaMos.icns"
cp "$out/LumaMos.icns" "$work/root/.VolumeIcon.icns"
SetFile -a C "$work/root"
image="$out/LumaMos-$version.dmg"
hdiutil create -ov -volname LumaMos -fs HFS+ -srcfolder "$work/root" -format UDZO "$image"
hdiutil verify "$image"
mkdir "$work/mount"
hdiutil attach -readonly -nobrowse -mountpoint "$work/mount" "$image"
codesign --verify --strict --deep "$work/mount/LumaMos.app"
cmp "$bin" "$work/mount/LumaMos.app/Contents/MacOS/LumaMos"
hdiutil detach "$work/mount"
cp Mos/Assets.xcassets/AppIcon.appiconset/Base-1024.png "$out/LumaMos-1024.png"
(cd "$out" && shasum -a 256 *.dmg *.icns *.png | tee SHA256SUMS.txt)
