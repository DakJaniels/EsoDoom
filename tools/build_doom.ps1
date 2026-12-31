$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
& "$root\tools\fetch_vendor.ps1"
python "$root\tools\port_emulator.py"
python "$root\tools\extract_playpal.py" "$root\build\wow-doom-within\doomgeneric\doom1.wad" "$root\Host\PlayPalette.lua"
python "$root\tools\make_test_pattern.py"
python "$root\tools\build_doom.py"
python "$root\tools\postprocess_generated.py"
