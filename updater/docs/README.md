# tigr-updater documentation

- [Comparing versions](versions.md): works.
- [Checking and downloading a release](releases.md): the API, the checksum rule and the current limits.
- [Replacing the executable on Windows](windows.md): works.
- [Troubleshooting](troubleshooting.md): the errors you can expect.

## Platforms

The tests cover version comparison, the version and checksum parsers, asset name matching, the `UpdateInfo` defaults, `download_update` against a local HTTP server and `apply_update_windows` on ordinary files. They pass on Windows x64 and Linux x64. `check_update` is not tested against a server.

## Where the code is

The [module map](../MODULE_MAP.md) lists each file and its public names.
