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
- leave `download_url` empty when no asset matches, even if `has_update` is `True`.

It never fills `sha256`: no checksum file is looked up or fetched.

## UpdateInfo

| Field | Type | Meaning |
|---|---|---|
| `current` | `str` | the version you passed in |
| `latest` | `str` | tag of the latest release |
| `has_update` | `bool` | `latest` is newer than `current` |
| `download_url` | `str` | URL of the matching asset, or empty |
| `sha256` | `str` | always empty after `check_update` |
| `size_bytes` | `int` | size of the matching asset |
| `error` | `str` | empty when the check succeeded |

Possible `error` values: `fetch-failed: <reason>`, `http-<status>`, `json-parse-error`, `no-tag_name`.

## download_update

`download_update(url: str, dest_path: str, sha256: str = "") -> bool`

**A program that calls it does not compile with DaoMai 0.2.7**, because it writes the file with `open`. See [troubleshooting](troubleshooting.md).

What the source is written to do:

- fetch `url` (`http://` only) with a 256 MiB body limit;
- compare the SHA-256 digest only when `sha256` is exactly 64 hex characters. **An empty or malformed value skips verification**, so check the value yourself and get it from a source you trust;
- write `dest_path` and return `True`, or return `False` on a network, status, digest or write failure.
