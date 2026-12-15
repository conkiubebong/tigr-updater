# Module map

## Capabilities

Distribution `tigr_updater` exposes `import updater` (portable names) and `import tigr_updater` (all names). State with DaoMai 0.2.7:

| Capability | Public API | State | Tested targets |
| --- | --- | --- | --- |
| Compare version strings | `compare_versions(a, b)` | works | windows-x64, linux-x64 |
| Release check result | `UpdateInfo` | works | windows-x64, linux-x64 |
| Check for a newer GitHub Release | `check_update(owner, repo, current_version, asset_pattern)` | compiles; returns `fetch-failed: unsupported url` | none |
| Download a release asset | `download_update(url, dest_path, sha256)` | works over `http://`; refuses data without a matching SHA-256 | windows-x64, linux-x64 |
| Replace the executable on Windows | `apply_update_windows(new_exe, current_exe)` | works; does not verify `new_exe` | windows-x64, linux-x64 (ordinary files) |

## Files

| File | Holds |
| --- | --- |
| `updater/__init__.tg` | re-exports the portable names |
| `tigr_updater/__init__.tg` | re-exports all public names |
| `tigr_updater/updater.tg` | `UpdateInfo`, `check_update`, `download_update`, `compare_versions` |
| `tigr_updater/updater_win.tg` | `apply_update_windows` |
| `tigr_updater_sys.tg` | the file calls; Windows by default, a program overrides it for Linux |

## Source ownership

Ported from `self_update` (Rust, MIT, https://github.com/jaemk/self_update).
The Tigr implementation is an independent re-implementation of the same workflow.

## Dependencies

- `tigr_http`: HTTP/1.1 client (`netclient.http_get`, `ClientConfig`)
- `tigr_json`: JSON parsing (`parse_object`, `parse_array`)
- `tigr_sha256`: SHA-256 digest (`sha256_hex`)
- `tigr_fs`: atomic write, rename and copy; needs `tigr_win32` on Windows
