# Checking and downloading a release

## check_update

`check_update(owner: str, repo: str, current_version: str, asset_pattern: str) -> UpdateInfo`

It asks `https://api.github.com/repos/{owner}/{repo}/releases/latest` for the latest release. The HTTP client it uses (`tigr-http`) accepts only `http://` URLs, and the address cannot be changed by the caller. **So every call currently returns an error:**

```tigr
from updater import check_update

def main() -> None:
    info = check_update("owner", "repo", "v1.0.0", ".exe")
    if info.error != "":
        print("update check failed: " + info.error)    # fetch-failed: unsupported url
    elif info.has_update:
        print("new version " + info.latest)

main()
```

Always read `error` first: `has_update` is `False` when the check fails.

Once the request can succeed, the code is written to do this:

- set `latest` from the release `tag_name`, and `has_update` when it is newer than `current_version` by the [comparison rules](versions.md);
- take the first asset whose name ends with `asset_pattern`, ignoring case, and set `download_url` and `size_bytes`;
- set `sha256` from the asset's `digest` field when it reads `sha256:<64 hex characters>`;
- leave `download_url` empty when no asset matches, even if `has_update` is `True`.

`sha256` stays empty when the release data has no such digest. No checksum file is looked up or fetched. The digest comes from the same server as the file, so it detects a damaged or replaced download, not a tampered release.

## UpdateInfo

| Field | Type | Meaning |
|---|---|---|
| `current` | `str` | the version you passed in |
| `latest` | `str` | tag of the latest release |
| `has_update` | `bool` | `latest` is newer than `current` |
| `download_url` | `str` | URL of the matching asset, or empty |
| `sha256` | `str` | SHA-256 of the matching asset, or empty |
| `size_bytes` | `int` | size of the matching asset |
| `error` | `str` | empty when the check succeeded |

Possible `error` values: `fetch-failed: <reason>`, `http-<status>`, `json-parse-error`, `no-tag_name`.

## download_update

`download_update(url: str, dest_path: str, sha256: str = "") -> bool`

It installs only verified data:

- `sha256` must be exactly 64 hex characters, in either case. **An empty or malformed value returns `False` and nothing is fetched.** The default is empty, so the argument is required in practice. A value such as `sha256:<hex>` is malformed;
- `url` is fetched (`http://` only) with a 256 MiB body limit;
- if the SHA-256 digest of the data differs, the result is `False` and `dest_path` is not touched;
- otherwise `dest_path` is replaced in one step and the result is `True`. Network, status and write failures return `False`.

```tigr
from updater import download_update

def main() -> None:
    expected: str = "30e4af48343ed4e5b11ac1d072de79d7b02107894975ceda841cce472a63ab33"
    if not download_update("http://127.0.0.1:8000/app.exe", "new.exe", expected):
        print("not installed")

main()
```
