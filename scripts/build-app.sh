#!/bin/sh
# Builds build/Sahra.app, ad-hoc signed. With --install, also copies it to /Applications;
# with --replace, updates the copy already there. Saved progress is not inside the app.
set -eu
cd "$(dirname "$0")/.."
export PATH="$HOME/.blood/bin:$PATH"

app=build/Sahra.app
version=$(sed -n 's/^ *version: "\(.*\)"/\1/p' package.blood)

if [ -z "${SKIP_CHECKS:-}" ]; then
    blood check
    blood test
fi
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

target=/Applications/Sahra.app
case "${1:-}" in
    --install)
        if [ -e "$target" ]; then
            echo "$target already exists: run with --replace to update it." >&2
            exit 1
        fi
        ;;
    --replace)
        if pgrep -f "$target/Contents/MacOS/Sahra" >/dev/null; then
            echo "Quit Sahra first." >&2
            exit 1
        fi
        rm -rf "$target"
        ;;
    *) exit 0 ;;
esac
ditto "$app" "$target"
echo "installed $target"
