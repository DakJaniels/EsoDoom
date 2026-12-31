# Packages only the files EsoDoom needs to run in ESO.
# Local:  .\tools\package_addon.ps1
$ErrorActionPreference = "Stop"

$repositoryRoot = Split-Path -Parent $PSScriptRoot
$manifestPath = Join-Path $repositoryRoot "EsoDoom.addon"
$distributionRoot = Join-Path $repositoryRoot "dist"
$packageRoot = Join-Path $distributionRoot "EsoDoom"

function Get-AddonVersion {
    $manifestText = Get-Content -Path $manifestPath -Raw
    $versionMatch = [regex]::Match($manifestText, "(?m)^## Version:\s*(\S+)\s*$")
    if (-not $versionMatch.Success) {
        throw "EsoDoom.addon is missing ## Version."
    }
    return $versionMatch.Groups[1].Value
}

function Join-RelativePath {
    param(
        [string] $RootPath,
        [string] $RelativePath
    )

    $joinedPath = $RootPath
    foreach ($pathPart in ($RelativePath -split "[\\/]")) {
        if ($pathPart -ne "") {
            $joinedPath = Join-Path $joinedPath $pathPart
        }
    }
    return $joinedPath
}

function Get-AddonRuntimeFiles {
    $runtimeFiles = New-Object System.Collections.Generic.List[string]
    $runtimeFiles.Add("EsoDoom.addon")

    foreach ($manifestLine in Get-Content -Path $manifestPath) {
        $trimmedLine = $manifestLine.Trim()
        if ($trimmedLine -eq "" -or $trimmedLine.StartsWith("##") -or $trimmedLine.StartsWith(";")) {
            continue
        }

        if ($trimmedLine -eq "lang/`$(language).lua") {
            $languageFiles = Get-ChildItem -Path (Join-Path $repositoryRoot "lang") -Filter "*.lua" -File
            foreach ($languageFile in $languageFiles) {
                $runtimeFiles.Add(("lang/" + $languageFile.Name))
            }
            continue
        }

        $runtimeFiles.Add(($trimmedLine -replace "\\", "/"))
    }

    return $runtimeFiles
}

if (-not (Test-Path $manifestPath)) {
    throw "Missing EsoDoom.addon"
}

$addonVersion = Get-AddonVersion
$runtimeFiles = Get-AddonRuntimeFiles
$missingFiles = @()

foreach ($relativePath in $runtimeFiles) {
    $sourcePath = Join-RelativePath -RootPath $repositoryRoot -RelativePath $relativePath
    if (-not (Test-Path $sourcePath)) {
        $missingFiles += $relativePath
    }
}

if ($missingFiles.Count -gt 0) {
    throw ("Package is missing required files:`n" + ($missingFiles -join "`n"))
}

if (Test-Path $distributionRoot) {
    Remove-Item -Path $distributionRoot -Recurse -Force
}

New-Item -Path $packageRoot -ItemType Directory | Out-Null

foreach ($relativePath in $runtimeFiles) {
    $sourcePath = Join-RelativePath -RootPath $repositoryRoot -RelativePath $relativePath
    $destinationPath = Join-RelativePath -RootPath $packageRoot -RelativePath $relativePath
    $destinationDirectory = Split-Path -Parent $destinationPath
    if (-not (Test-Path $destinationDirectory)) {
        New-Item -Path $destinationDirectory -ItemType Directory | Out-Null
    }
    Copy-Item -Path $sourcePath -Destination $destinationPath -Force
}

$licenseFiles = @(
    @{ Source = "LICENSE"; Destination = "LICENSE" },
    @{ Source = "licenses/LICENCE.risc-v-wow-emu"; Destination = "LICENCE.risc-v-wow-emu" }
)

foreach ($licenseFile in $licenseFiles) {
    $sourcePath = Join-RelativePath -RootPath $repositoryRoot -RelativePath $licenseFile.Source
    if (Test-Path $sourcePath) {
        Copy-Item -Path $sourcePath -Destination (Join-Path $packageRoot $licenseFile.Destination) -Force
    }
}

$zipPath = Join-Path $distributionRoot ("EsoDoom-" + $addonVersion + ".zip")
Compress-Archive -Path $packageRoot -DestinationPath $zipPath -Force

$packagedFileCount = (Get-ChildItem -Path $packageRoot -Recurse -File).Count
Write-Output ("Packaged " + $packagedFileCount + " files to " + $packageRoot)
Write-Output ("Wrote " + $zipPath)
