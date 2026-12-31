$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot

function Invoke-PythonScript {
    param(
        [Parameter(Mandatory = $true)]
        [string[]] $ArgumentList
    )

    & python @ArgumentList
    if ($LASTEXITCODE -ne 0) {
        throw ("python failed: " + ($ArgumentList -join " "))
    }
}

& (Join-Path (Join-Path $root "tools") "install_toolchain.ps1")
& (Join-Path (Join-Path $root "tools") "fetch_vendor.ps1")
Invoke-PythonScript -ArgumentList @((Join-Path (Join-Path $root "tools") "port_emulator.py"))
Invoke-PythonScript -ArgumentList @(
    (Join-Path (Join-Path $root "tools") "extract_playpal.py"),
    (Join-Path (Join-Path (Join-Path $root "build") "doom-src") "doom1.wad"),
    (Join-Path (Join-Path $root "Host") "PlayPalette.lua")
)
Invoke-PythonScript -ArgumentList @((Join-Path (Join-Path $root "tools") "make_test_pattern.py"))
Invoke-PythonScript -ArgumentList @((Join-Path (Join-Path $root "tools") "build_doom.py"))
Invoke-PythonScript -ArgumentList @((Join-Path (Join-Path $root "tools") "postprocess_generated.py"))
