# Sahra

Sahra is a calm, native macOS study app for late nights before exams, written in [Blood](https://github.com/anomalyco/blood). It shows your exams, closest first, and a 25 or 50 minute study timer that credits the selected exam. Progress is not saved yet.

Started on December 28, 2026, 6 days after Blood's first public release.

## Run it

You need an Apple Silicon Mac, macOS 15 or newer, and Xcode Command Line Tools 16.3 or newer.

```sh
curl -fsSL https://blood-lang.org/install.sh | sh -s -- --version 0.0.26
export PATH="$HOME/.blood/bin:$PATH"
git clone https://github.com/bslleen/sahra.git
cd sahra
blood run
```

## Build the Mac app

```sh
./scripts/build-app.sh --install
```

This builds `build/Sahra.app`, signs it ad hoc and copies it to `/Applications`. Without `--install` it only builds. To rebuild over an installed copy, move the old one to the Trash first. The icon sources are in `assets/`.

Blood version: **0.0.26**, pinned in `package.blood`.

Built with Claude Code.
