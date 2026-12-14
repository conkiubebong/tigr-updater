# tigr-updater

Version comparison and GitHub Releases update helpers for Tigr programs.

**Status with DaoMai 0.2.7:** only version comparison is usable. `check_update` returns an error because it needs HTTPS, and programs that call `download_update` or `apply_update_windows` do not compile. See [troubleshooting](updater/docs/troubleshooting.md).

## Install

`daomai install tigr-updater` does not work yet: `update.json` lists no release. Clone this repository and its dependencies side by side and pass each one with `--path`:

```
daomai run --path tigr-updater --path tigr-http --path tigr-net --path tigr-fs --path tigr-compression --path tigr-cookie --path tigr-json --path tigr-sha256 app.tg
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

Full index: [updater/docs/README.md](updater/docs/README.md). Licence: MIT or Apache-2.0.
