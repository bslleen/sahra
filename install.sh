#!/bin/sh
# Checks this Mac, builds Sahra.app, copies it to Applications and opens it.
# Uses no sudo, changes no settings and never touches your saved progress.
set -eu
cd "$(dirname "$0")"

BLOOD_VERSION=$(sed -n 's/^ *toolchain: "\(.*\)"/\1/p' package.blood)

stop() {
    echo
    echo "Sahra was not installed."
    printf '%s\n' "$@"
    exit 1
}

echo "Checking your Mac..."

[ "$(uname -s)" = Darwin ] || stop "Sahra only runs on macOS."

[ "$(sysctl -n hw.optional.arm64 2>/dev/null)" = 1 ] ||
    stop "Sahra needs a Mac with Apple silicon (M1 or newer). This Mac has an Intel chip."
[ "$(uname -m)" = arm64 ] ||
    stop "Your Terminal is running in Rosetta. Turn off 'Open using Rosetta' (Terminal > Get Info), then run ./install.sh again."

macos=$(sw_vers -productVersion)
major=$(echo "$macos" | cut -d. -f1)
minor=$(echo "$macos" | cut -s -d. -f2)
if [ "$major" -lt 15 ] || { [ "$major" -eq 15 ] && [ "${minor:-0}" -lt 2 ]; }; then
    stop "Sahra needs macOS 15.2 or newer. You have $macos." \
         "Update here: System Settings > General > Software Update"
fi

# Command Line Tools 16.3 is the first with Apple clang 17.
clang_major() {
    xcrun clang --version 2>/dev/null | sed -n 's/^Apple clang version \([0-9]*\).*/\1/p'
}
xcode-select -p >/dev/null 2>&1 ||
    stop "The Xcode Command Line Tools are missing. Install them with:" \
         "  xcode-select --install" \
         "Then run ./install.sh again."
found=$(clang_major)
if [ "${found:-0}" -lt 17 ] && [ -d /Library/Developer/CommandLineTools ]; then
    # An older Xcode is selected: try the Command Line Tools, for this script only.
    export DEVELOPER_DIR=/Library/Developer/CommandLineTools
    found=$(clang_major)
fi
[ "${found:-0}" -ge 17 ] ||
    stop "Your Xcode Command Line Tools are too old (16.3 or newer is needed)." \
         "Update them in System Settings > General > Software Update, or download them from:" \
         "  https://developer.apple.com/download/all/" \
         "Then run ./install.sh again."

blood="$HOME/.blood/bin/blood"
if [ ! -x "$blood" ]; then
    stop "Blood, the language Sahra is written in, is missing. Install it with:" \
         "  curl -fsSL https://blood-lang.org/install.sh | sh -s -- --version $BLOOD_VERSION" \
         "Then run ./install.sh again."
fi
if [ ! -x "$HOME/.blood/toolchains/v$BLOOD_VERSION/blood" ]; then
    stop "Sahra needs Blood $BLOOD_VERSION, which you don't have yet. Add it with:" \
         "  $blood toolchain install $BLOOD_VERSION" \
         "Then run ./install.sh again."
fi

echo "All good. Building Sahra (the first time downloads a few packages)..."
export BLOOD_CC=/usr/bin/clang
SKIP_CHECKS=1 ./scripts/build-app.sh ||
    stop "The build failed. Check your internet connection and run ./install.sh again." \
         "If it still fails, open an issue with the messages above: https://github.com/bslleen/sahra/issues"

folder=/Applications
if [ ! -w "$folder" ]; then
    folder="$HOME/Applications"
    mkdir -p "$folder"
    echo "You can't write to /Applications, so Sahra goes in $folder."
fi
target="$folder/Sahra.app"

if [ -e "$target" ]; then
    printf '%s already exists. Replace it? Your progress is kept. [y/N] ' "$target"
    answer=
    read -r answer || true
    case "$answer" in
        y | Y | yes) ;;
        *) stop "Nothing was changed." ;;
    esac
    if pgrep -f "$target/Contents/MacOS/Sahra" >/dev/null; then
        stop "Sahra is open. Quit it (Cmd-Q), then run ./install.sh again."
    fi
    rm -rf "$target"
fi

ditto build/Sahra.app "$target"
echo "Installed $target"
open "$target"
