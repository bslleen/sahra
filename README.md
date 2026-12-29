# Sahra

Sahra is a calm, native macOS study app for late nights before exams, written in [Blood](https://github.com/anomalyco/blood). You add your own modules (gear icon), study with a 25 or 50 minute timer, and see the last 7 days.

Modules and progress are saved in `~/Library/Application Support/Sahra/sessions.json`, so it survives quitting, restarting and reinstalling. A damaged save file is kept as `sessions.damaged-N.json`, never overwritten.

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

This builds `build/Sahra.app`, signs it ad hoc and copies it to `/Applications`. Without `--install` it only builds. To update an installed copy, quit Sahra and run `./scripts/build-app.sh --replace`. The icon sources are in `assets/`.

Blood version: **0.0.26**, pinned in `package.blood`.

Built with Claude Code.
