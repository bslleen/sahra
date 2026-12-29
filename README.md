<img src="assets/icon.png" width="96" alt="Sahra icon">

# Sahra

A calm study timer for late nights before exams, made for the Mac.

![Sahra with four example modules](assets/screenshot.png)

## You need

- A Mac with Apple silicon (M1 or newer). Intel Macs can't run it.
- macOS 15.2 or newer (Apple menu > About This Mac).
- Xcode Command Line Tools 16.3 or newer. If you don't have them, run `xcode-select --install`.
- Blood 0.0.26, the programming language Sahra is written in. Install it with:

  ```sh
  curl -fsSL https://blood-lang.org/install.sh | sh -s -- --version 0.0.26
  ```

  You don't need to change your PATH, even if the installer suggests it.

- An internet connection for the first build.

## Install

Open the **Terminal** app (press Cmd-Space, type `Terminal`, press Return).

1. Copy and paste this, then press Return:

   ```sh
   git clone https://github.com/bslleen/sahra.git && cd sahra
   ```

2. Then this:

   ```sh
   ./install.sh
   ```

3. Sahra opens by itself. Next time, open it from your Applications folder.

If something is missing, the script tells you what to do and stops. It never asks for your password.

## How to use it

1. Add your modules (courses) on the first screen. Use the gear icon later to rename, reorder, delete, or pick exam dates from a calendar.
2. Click a module, choose 25 or 50 minutes, and press **Start**. **Stop** saves the time you studied.
3. The bars show your last 7 days, and everything saves automatically. When exams are over, keep the semester as a souvenir and see your graduation wrap (✨ button).

## Update

Quit Sahra, then in Terminal:

```sh
cd sahra
git pull
./install.sh
```

Answer `y` when it asks to replace the app. Your progress stays.

## Uninstall

Drag **Sahra** from Applications to the Trash.

Your modules and progress stay in `~/Library/Application Support/Sahra`. To erase them too: in Finder, choose Go > Go to Folder, paste that path, and move the `Sahra` folder to the Trash.

## Common problems

| What you see | What to do |
|---|---|
| `git: command not found`, or a window asks to install developer tools | Run `xcode-select --install`, wait for it to finish, and try again. |
| "Command Line Tools are too old" | Open System Settings > General > Software Update. If nothing is offered, download them from [developer.apple.com/download/all](https://developer.apple.com/download/all/). |
| "Blood ... is missing" or "which you don't have yet" | Run the command the script shows, then `./install.sh` again. |
| "destination path 'sahra' already exists" | You already downloaded it: run `cd sahra && git pull`. |
| The build fails | Check your internet connection and run `./install.sh` again. |
| "Damaged save file kept as ..." | Your old file was set aside, not deleted. It is in the folder above. |

---

Started on December 28, 2026, 6 days after Blood's first public release.

Built with Claude Code.

## For developers

- Written in [Blood](https://github.com/anomalyco/blood) **0.0.26**, pinned in `package.blood`. Blood is pre-alpha.
- Run without installing: `blood run`. Before a commit: `blood check && blood test && blood build`.
- `./scripts/build-app.sh` builds and ad-hoc signs `build/Sahra.app` (`--install` or `--replace` copies it to `/Applications`).
- Date and timer logic (`exams.blood`, `timer.blood`, `study.blood`) is separate from the UI and tested with a fake clock.
- Saved data is `sessions.json` in the folder above. It is replaced atomically; a damaged file is renamed to `sessions.damaged-N.json`.
- Icon sources are in `assets/`.
