# Module map

## Capabilities

Distribution `tigr-updater` exposes `import tigr_updater`.

| Capability | Public API | Verified targets |
| --- | --- | --- |
| Check for newer GitHub Release | `check_update(owner, repo, current, pattern)` | windows-x64, linux-x64 |
| Download a release asset | `download_update(url, dest, sha256)` | windows-x64, linux-x64 |
| Replace binary on Windows | `apply_update_windows(new_exe, current_exe)` | windows-x64 |
| Compare semver strings | `compare_versions(a, b)` | windows-x64, linux-x64 |

## Source ownership

Ported from `self_update` (Rust, MIT, https://github.com/jaemk/self_update).
The Tigr implementation is an independent re-implementation of the same workflow.

## Dependencies

- `tigr-http` — HTTP/1.1 client (`netclient.http_get`, `ClientConfig`)
- `tigr-json` — JSON parsing (`parse_object`, `parse_array`)
- `tigr-sha256` — SHA-256 digest (`sha256_hex`)
