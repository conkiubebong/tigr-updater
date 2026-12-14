# Troubleshooting

## fetch-failed: unsupported url

`check_update` builds an `https://` address and the HTTP client accepts only `http://`. There is no setting that avoids this.

## unknown function `open`, or module os has no method `rename`

The compile errors point into `tigr_updater/updater.tg` or `tigr_updater/updater_win.tg`. They appear when your program calls `download_update` or `apply_update_windows`. DaoMai 0.2.7 does not provide these calls. Programs that use only `compare_versions` and `check_update` compile.

## module not found

The module needs other modules on the search path: `tigr-http`, `tigr-json` and `tigr-sha256`, plus what `tigr-http` itself imports (`tigr-net`, `tigr-fs`, `tigr-compression`, `tigr-cookie`). See the command in the [repository README](../../README.md#install).

## daomai install: update.json has no valid latest release asset

There is no release to install yet. Use a clone and `--path`.
