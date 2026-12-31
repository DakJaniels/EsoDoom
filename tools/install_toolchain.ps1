# Downloads the xPack RISC-V GCC used to rebuild Doom.
$ErrorActionPreference = "Stop"

$repositoryRoot = Split-Path -Parent $PSScriptRoot
$toolchainRoot = Join-Path (Join-Path $repositoryRoot "build") "toolchain"
$toolchainVersion = "15.2.0-1"
$toolchainDirectory = Join-Path $toolchainRoot "xpack-riscv-none-elf-gcc-$toolchainVersion"
$compilerName = if ($IsWindows -or $env:OS -eq "Windows_NT") { "riscv-none-elf-gcc.exe" } else { "riscv-none-elf-gcc" }
$compilerPath = Join-Path (Join-Path $toolchainDirectory "bin") $compilerName

if (Test-Path $compilerPath) {
    Write-Output "Toolchain already installed: $compilerPath"
    return
}

New-Item -ItemType Directory -Path $toolchainRoot -Force | Out-Null

if ($IsWindows -or $env:OS -eq "Windows_NT") {
    $archiveName = "xpack-riscv-none-elf-gcc-$toolchainVersion-win32-x64.zip"
} else {
    $archiveName = "xpack-riscv-none-elf-gcc-$toolchainVersion-linux-x64.tar.gz"
}

$archiveUrl = "https://github.com/xpack-dev-tools/riscv-none-elf-gcc-xpack/releases/download/v$toolchainVersion/$archiveName"
$archivePath = Join-Path $toolchainRoot $archiveName

Write-Output "Downloading $archiveUrl"
Invoke-WebRequest -Uri $archiveUrl -OutFile $archivePath

if ($archiveName.EndsWith(".zip")) {
    Expand-Archive -Path $archivePath -DestinationPath $toolchainRoot -Force
} else {
    tar -xzf $archivePath -C $toolchainRoot
}

Remove-Item -Path $archivePath -Force

if (-not (Test-Path $compilerPath)) {
    throw "Toolchain install failed: missing $compilerPath"
}

Write-Output "Installed toolchain: $compilerPath"
