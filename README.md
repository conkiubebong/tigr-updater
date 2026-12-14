# tigr-updater

Version comparison and GitHub Releases update helpers for Tigr programs.

**Status with DaoMai 0.2.7:** version comparison, `download_update` (`http://` only) and `apply_update_windows` work on the `main` branch. `check_update` returns an error because it needs HTTPS. See [troubleshooting](updater/docs/troubleshooting.md).

`download_update` installs only data that matches the SHA-256 you pass. Without a 64-character hex digest it returns `False`. The tag `v0.1.0` does not have this rule: do not use its `download_update`.

## Install

`daomai install tigr-updater` does not work yet: `update.json` lists no release. Clone this repository and its dependencies side by side and pass each one with `--path`:

```
daomai run --path tigr-updater --path tigr-http --path tigr-net --path tigr-fs --path tigr-win32 --path tigr-compression --path tigr-cookie --path tigr-json --path tigr-sha256 app.tg
```

For a Linux build, put these two files next to your program:

```tigr
# tigr_net_sys.tg
from tigr_net.linux.sys import *
```

```tigr
# tigr_updater_sys.tg
from tigrfs_linux import write_atomic, rename_path, copy_file
```

## Quick start

```tigr
from updater import compare_versions

def main() -> None:
    print(compare_versions("v1.0.0", "v1.2.0"))    # -1: an update is newer

main()
```

## Imports

| Import | Gives | Page |
|---|---|---|
| `updater` | `compare_versions`, `check_update`, `download_update`, `UpdateInfo` | [Versions](updater/docs/versions.md), [Releases](updater/docs/releases.md) |
| `tigr_updater` | the same names and `apply_update_windows` | [Replacing the executable](updater/docs/windows.md) |

The tag `v0.1.0` has only `tigr_updater`; `updater` is new after it.

Tests: `tests/run_local_tests.ps1`, with the dependencies cloned next to this repository.

Full index: [updater/docs/README.md](updater/docs/README.md). Licence: MIT or Apache-2.0.
