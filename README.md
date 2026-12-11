# tigr-updater

Check and apply application updates from GitHub Releases for Tigr programs.

## Install

```sh
daomai install tigr-updater
```

## Import

```python
from tigr_updater import check_update, download_update, apply_update_windows, UpdateInfo
```

## Usage

```python
from tigr_updater import check_update, download_update, apply_update_windows

# Check for a newer release on GitHub
info = check_update("conkiubebong", "myapp", "v1.0.0", "-windows-x64.exe")
if info.error != "":
    print("check failed: " + info.error)
elif info.has_update:
    print("update available: " + info.latest)
    ok = download_update(info.download_url, "myapp-new.exe", info.sha256)
    if ok:
        apply_update_windows("myapp-new.exe", "myapp.exe")
        print("updated — relaunch to run the new version")
else:
    print("already up to date (" + info.current + ")")
```

## API

### `UpdateInfo`

| Field | Type | Description |
|---|---|---|
| `current` | `str` | The version string passed to `check_update` |
| `latest` | `str` | The `tag_name` from the latest GitHub Release |
| `has_update` | `bool` | True when `latest` is a newer semver than `current` |
| `download_url` | `str` | `browser_download_url` of the first matching asset |
| `sha256` | `str` | Reserved for a digest value (populated by the caller from a SUMS file) |
| `size_bytes` | `int` | Size of the matched asset in bytes |
| `error` | `str` | Non-empty when the check itself failed |

### `check_update(owner, repo, current_version, asset_pattern) -> UpdateInfo`

Fetches `https://api.github.com/repos/{owner}/{repo}/releases/latest`, parses
the JSON, and returns an `UpdateInfo`.  `asset_pattern` is a case-insensitive
suffix matched against each asset name (for example `"-windows-x64.exe"`).

**Note:** the GitHub API endpoint is HTTPS. Until `tigr-tls` is released, network
calls succeed only when routed through an HTTP mirror or proxy.

### `download_update(url, dest_path, sha256="") -> bool`

Downloads the asset at `url` and writes it to `dest_path`.  When `sha256` is a
64-character hex string the digest is verified before writing; a mismatch returns
`False`.

### `apply_update_windows(new_exe, current_exe) -> bool`

Renames `current_exe` to `current_exe + ".old"` and copies `new_exe` to
`current_exe`.  Returns `True` when both steps succeed.  The `.old` file is kept
as a recoverable backup.  Call this only inside a Windows build.

### `compare_versions(a, b) -> int`

Compares two version strings (`v1.2.3` style).  Returns `-1`, `0` or `1`.

## Dependencies

- `tigr-http` — HTTP client
- `tigr-json` — JSON parsing
- `tigr-sha256` — digest verification

## Origin

https://github.com/jaemk/self_update

Port of the `self_update` Rust crate (MIT).  The core logic (GitHub Releases API
query, asset selection, binary replacement) is re-implemented in Tigr.
