# Replacing the executable on Windows

`apply_update_windows(new_exe: str, current_exe: str) -> bool`, imported from `tigr_updater`.

It does not verify `new_exe`. Pass only a file you have verified, such as one that [`download_update`](releases.md) wrote.

It does this:

1. rename `current_exe` to `current_exe` + `.old`, replacing an earlier `.old` file;
2. copy `new_exe` to `current_exe`;
3. return `True`. If the copy fails, try to rename the old file back and return `False`.

It does not start the new program, does not delete the `.old` file and does not check which platform it is on. Relaunching is up to the caller. The tests replace ordinary files; replacing a running executable is not tested.
