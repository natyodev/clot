#!/bin/sh
# Builds build/Clot.app and build/Clot.dmg. Run it from anywhere, on a Mac with Blood installed.
# The app is signed for this Mac only. Other Macs warn about it until it is signed with a paid
# Apple Developer account and checked by Apple.
set -eu
cd "$(dirname "$0")/../.."
here=packaging/mac
app=build/Clot.app
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

nice -n 10 blood build clot.main --opt z --lto full -o "$work/clot"

mkdir "$work/Clot.iconset"
for size in 16 32 128 256 512; do
    for scale in 1 2; do
        name=icon_${size}x${size}
        [ $scale = 2 ] && name=$name@2x
        sips -s format png -z $((size * scale)) $((size * scale)) $here/Clot.svg --out "$work/Clot.iconset/$name.png" > /dev/null
    done
done

rm -rf "$app"
mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources"
cp "$work/clot" "$app/Contents/MacOS/clot"
cp $here/Info.plist "$app/Contents/Info.plist"
iconutil -c icns "$work/Clot.iconset" -o "$app/Contents/Resources/Clot.icns"
codesign --force --sign - "$app"
codesign --verify --strict "$app"

mkdir "$work/disk"
cp -R "$app" "$work/disk/"
ln -s /Applications "$work/disk/Applications"
rm -f build/Clot.dmg
hdiutil create -quiet -volname Clot -srcfolder "$work/disk" -fs APFS -format ULFO build/Clot.dmg
ls -l build/Clot.dmg
