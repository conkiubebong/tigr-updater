# tigr-updater documentation

- [Comparing versions](versions.md): works.
- [Checking and downloading a release](releases.md): the API and its current limits.
- [Replacing the executable on Windows](windows.md): does not compile yet.
- [Troubleshooting](troubleshooting.md): the errors you can expect.

## Platforms

The tests cover version comparison, the version and checksum parsers, asset name matching and the `UpdateInfo` defaults. They pass on Windows x64 and Linux x64. No test touches the network or the file system.

## Where the code is

The [module map](../MODULE_MAP.md) lists each file and its public names.
