# Run every test of tigr-updater from a clone, with the dependencies cloned next to it.
#
#   powershell -NoProfile -ExecutionPolicy Bypass -File tests/run_local_tests.ps1 [-Daomai PATH] [-Deps DIR]
#
# Interpreter and native Windows runs of tests/test_update.tg and tests/test_download.tg. The download
# test talks to a small HTTP server that this script starts on 127.0.0.1.
param(
    [string]$Daomai = "daomai",
    [string]$Deps = ""
)

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
if ($Deps -eq "") { $Deps = Split-Path -Parent $root }
$paths = @("--path", $root)
foreach ($m in "tigr-http", "tigr-net", "tigr-fs", "tigr-win32", "tigr-compression", "tigr-cookie", "tigr-json", "tigr-sha256") {
    $dir = Join-Path $Deps $m
    if (-not (Test-Path $dir)) { throw "$m checkout not found at $dir : pass -Deps DIR" }
    $paths += "--path", $dir
}
$work = Join-Path ([IO.Path]::GetTempPath()) ("tigr-updater-tests-" + [guid]::NewGuid().ToString("N"))
New-Item -ItemType Directory -Force $work | Out-Null

$listener = New-Object System.Net.Sockets.TcpListener([System.Net.IPAddress]::Loopback, 0)
$listener.Start()
$port = $listener.LocalEndpoint.Port
$server = [PowerShell]::Create().AddScript({
    param($listener)
    $reply = [Text.Encoding]::ASCII.GetBytes("HTTP/1.1 200 OK`r`nContent-Length: 11`r`nConnection: close`r`n`r`nnew version")
    while ($true) {
        $client = $listener.AcceptTcpClient()
        $stream = $client.GetStream()
        $buffer = New-Object byte[] 4096
        $head = ""
        while (-not $head.Contains("`r`n`r`n")) {
            $n = $stream.Read($buffer, 0, $buffer.Length)
            if ($n -le 0) { break }
            $head += [Text.Encoding]::ASCII.GetString($buffer, 0, $n)
        }
        $stream.Write($reply, 0, $reply.Length)
        $client.Close()
    }
}).AddArgument($listener)
$null = $server.BeginInvoke()

$failed = 0
function Run-Step([string]$name, [scriptblock]$body) {
    $global:LASTEXITCODE = 0
    & $body | Out-Host
    if ($LASTEXITCODE -ne 0) { Write-Host "FAIL  $name (exit $LASTEXITCODE)"; $script:failed++ }
    else { Write-Host "ok    $name" }
}

try {
    foreach ($t in "test_update", "test_download") {
        $src = Join-Path $root "tests\$t.tg"
        $exe = Join-Path $work "$t.exe"
        $arg = @(); if ($t -eq "test_download") { $arg = @("$port") }
        Run-Step "$t (run)" { & $Daomai run @paths $src -- @arg }
        Run-Step "$t (native)" {
            & $Daomai build $src -o $exe @paths
            if ($LASTEXITCODE -eq 0) { & $exe @arg }
        }
    }
} finally {
    $listener.Stop()
    Remove-Item -Recurse -Force $work
}
if ($failed -ne 0) { Write-Host "$failed step(s) failed"; exit 1 }
Write-Host "all tests passed"