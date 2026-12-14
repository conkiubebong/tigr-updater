# Troubleshooting

## fetch-failed: unsupported url

`check_update` builds an `https://` address and the HTTP client accepts only `http://`. There is no setting that avoids this.

## download_update returns False

Check `sha256` first: it must be the 64-character hex digest of the file, without a `sha256:` prefix. An empty or malformed value is refused before anything is fetched. Other causes: the URL is not `http://`, the status is not 200, the data does not match the digest, or `dest_path` cannot be written.

## unknown function `open`, or module os has no method `rename`

You are using the tag `v0.1.0`, which does not compile with DaoMai 0.2.7 and installs unverified downloads. Use the `main` branch.

## trap: native DLL calls (@extern) are not supported on Linux

A Linux build is using the Windows file calls. Add the `tigr_updater_sys.tg` file shown in the [repository README](../../README.md#install).

## module not found

The module needs other modules on the search path: `tigr-http`, `tigr-json`, `tigr-sha256`, `tigr-fs` and `tigr-win32` (also for Linux builds), plus what `tigr-http` itself imports (`tigr-net`, `tigr-compression`, `tigr-cookie`). See the command in the [repository README](../../README.md#install).

## daomai install: update.json has no valid latest release asset

There is no release to install yet. Use a clone and `--path`.
