# Replacing the executable on Windows

`apply_update_windows(new_exe: str, current_exe: str) -> bool`, imported from `tigr_updater`.

**A program that calls it does not compile with DaoMai 0.2.7**: the source uses `open` and `os.rename`. No test runs it. See [troubleshooting](troubleshooting.md).

What the source is written to do:

1. rename `current_exe` to `current_exe` + `.old`;
2. copy the bytes of `new_exe` to `current_exe`;
3. return `True`. If the copy fails, try to rename the old file back and return `False`.

It does not start the new program, does not delete the `.old` file and does not check which platform it is on. Relaunching is up to the caller.
