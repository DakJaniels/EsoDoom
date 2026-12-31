# Clones the upstream WoW Doom and RISC-V emulator repos used only as rebuild inputs.
# EsoDoom does not own these repositories. Doom port overlays are applied in build\doom-src.
$ErrorActionPreference = "Stop"

$repositoryRoot = Split-Path -Parent $PSScriptRoot
$buildRoot = Join-Path $repositoryRoot "build"
$doomVendorRoot = Join-Path $buildRoot "wow-doom-within"
$emulatorVendorRoot = Join-Path $buildRoot "risc-v-wow-emu"
$doomSourceRoot = Join-Path $buildRoot "doom-src"
$nativeDoomRoot = Join-Path (Join-Path $repositoryRoot "native") "doomgeneric"

function Get-VendorClone {
    param(
        [string] $VendorRoot,
        [string] $CloneUrl
    )

    $gitDirectory = Join-Path $VendorRoot ".git"
    if (Test-Path $gitDirectory) {
        return
    }

    if (Test-Path $VendorRoot) {
        Remove-Item -Path $VendorRoot -Recurse -Force
    }

    git clone --depth 1 $CloneUrl $VendorRoot
}

New-Item -ItemType Directory -Path $buildRoot -Force | Out-Null
Get-VendorClone -VendorRoot $doomVendorRoot -CloneUrl "https://github.com/tna0y/wow-doom-within.git"
Get-VendorClone -VendorRoot $emulatorVendorRoot -CloneUrl "https://github.com/vladvis/risc-v-wow-emu.git"

if (Test-Path $doomSourceRoot) {
    Remove-Item -Path $doomSourceRoot -Recurse -Force
}
Copy-Item -Path (Join-Path $doomVendorRoot "doomgeneric") -Destination $doomSourceRoot -Recurse -Force

foreach ($nativeFile in Get-ChildItem -Path $nativeDoomRoot -File) {
    Copy-Item -Path $nativeFile.FullName -Destination (Join-Path $doomSourceRoot $nativeFile.Name) -Force
}

Write-Output "Vendor clones are ready."
