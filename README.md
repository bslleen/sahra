# Sahra

Sahra is a calm, native macOS study app for late nights before exams, written in [Blood](https://github.com/anomalyco/blood). For now it opens a dark window with today's date.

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

Blood version: **0.0.26**, pinned in `package.blood`.

Built with Claude Code.
