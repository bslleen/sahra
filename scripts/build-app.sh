#!/bin/sh
# Builds build/Sahra.app, ad-hoc signed. With --install, also copies it to /Applications.
set -eu
cd "$(dirname "$0")/.."
export PATH="$HOME/.blood/bin:$PATH"

app=build/Sahra.app
version=$(sed -n 's/^ *version: "\(.*\)"/\1/p' package.blood)

blood check
blood test
rm -rf "$app"
mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources"
blood build sahra.main -o "$app/Contents/MacOS/Sahra"
cp assets/Sahra.icns "$app/Contents/Resources/Sahra.icns"

cat > "$app/Contents/Info.plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>CFBundleName</key><string>Sahra</string>
  <key>CFBundleDisplayName</key><string>Sahra</string>
  <key>CFBundleIdentifier</key><string>io.github.bslleen.sahra</string>
  <key>CFBundleExecutable</key><string>Sahra</string>
  <key>CFBundleIconFile</key><string>Sahra</string>
  <key>CFBundlePackageType</key><string>APPL</string>
  <key>CFBundleShortVersionString</key><string>$version</string>
  <key>CFBundleVersion</key><string>$version</string>
  <key>LSMinimumSystemVersion</key><string>15.0</string>
  <key>LSApplicationCategoryType</key><string>public.app-category.education</string>
  <key>NSHighResolutionCapable</key><true/>
</dict>
</plist>
PLIST

codesign --force --sign - "$app"
codesign --verify --strict "$app"
echo "built $app $version"

if [ "${1:-}" = "--install" ]; then
    if [ -e /Applications/Sahra.app ]; then
        echo "/Applications/Sahra.app already exists: move it to the Trash, then run this again." >&2
        exit 1
    fi
    ditto "$app" /Applications/Sahra.app
    echo "installed /Applications/Sahra.app"
fi
