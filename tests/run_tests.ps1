# Runs every test of tigr_updater from a clean checkout: see run_local_tests.ps1.
#
#   powershell -NoProfile -ExecutionPolicy Bypass -File tests/run_tests.ps1 [-Daomai PATH] [-Deps DIR]
param([string]$Daomai = "daomai", [string]$Deps = "")
& (Join-Path $PSScriptRoot "run_local_tests.ps1") -Daomai $Daomai -Deps $Deps
exit $LASTEXITCODE
