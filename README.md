# tigr-updater

Check and apply application updates from GitHub Releases in Tigr programs. Downloads the latest release asset, verifies its SHA-256 digest, and replaces the running executable on Windows.

## Install

```
daomai install tigr-updater
```

## Quick start

```tigr
from tigr_updater import check_update, download_update, apply_update_windows, UpdateInfo

info = check_update("owner", "repo", "v1.0.0", ".exe")
if info.has_update:
    ok = download_update(info.download_url, "new.exe", info.sha256)
    if ok:
        apply_update_windows("new.exe", "current.exe")
```

## API

### `check_update(owner: str, repo: str, current: str, asset_suffix: str) -> UpdateInfo`
Query the GitHub Releases API for the latest release of `owner/repo`. Compares the latest tag against `current` and finds the asset whose name ends with `asset_suffix`. Returns an `UpdateInfo` struct.

### `download_update(url: str, dest: str, expected_sha256: str) -> bool`
Download the file at `url` to `dest` and verify its SHA-256 digest against `expected_sha256`. Returns `True` on success.

### `apply_update_windows(new_exe: str, current_exe: str) -> None`
Replace `current_exe` with `new_exe` and restart the process (Windows x64 only).

### `compare_versions(a: str, b: str) -> int`
Compare two version strings. Returns `-1` when `a < b`, `0` when equal, `1` when `a > b`. Pre-release versions (`v1.0.0-beta`) sort lower than their release (`v1.0.0`).

### `UpdateInfo`
Result of `check_update`.
- `has_update: bool` — True when `latest` is newer than `current`
- `current: str` — the version passed in
- `latest: str` — the latest published version tag
- `download_url: str` — download URL for the matching asset
- `sha256: str` — expected SHA-256 hex digest of the asset
- `size_bytes: int` — file size in bytes
- `error: str` — non-empty when the check failed

## Platform support

| Platform | Status |
|----------|--------|
| Windows x64 | ✅ |
| Linux x64 | ❌ |
| Android ARM64 | ❌ |

## License
MIT or Apache-2.0 — see LICENSE files.
