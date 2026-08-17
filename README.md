# Letter Spammer for Windows

Small Windows utility for very fast typing of English letters with hotkeys:

- `F6` starts typing `abcdefghijklmnopqrstuvwxyz` in a loop
- `F7` stops typing

Put the text cursor into the target input field, then press `F6`.

## Fast start

If you downloaded the source code from GitHub:

1. Run `setup.bat`
2. Wait until Python and dependencies are ready
3. The app will start automatically
4. Next time, use `run.bat`

## Build a standalone EXE

If you want to publish a ready-to-run exe for other users:

1. Run `setup.bat`
2. Run `build_exe.bat`
3. Take the file from `dist\letter-spammer.exe`

That exe does not require users to install Python manually.

## Files

- `letter_spammer.py` - main fast typing script
- `setup.bat` - creates `.venv`, installs dependencies, starts the app
- `run.bat` - starts the app after setup
- `build_exe.bat` - builds a standalone exe with PyInstaller

## Notes

- `setup.bat` tries to use `winget` if Python is missing.
- If `winget` is unavailable, install Python from `https://www.python.org/downloads/`.
- Hotkeys are global, so they work even if the terminal is not focused.
