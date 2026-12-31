# EsoDoom

PC addon that runs real Doom inside Elder Scrolls Online, using the same approach as the WoW Doom projects: doomgeneric compiled to RISC-V, executed by a Lua emulator, drawn into an ESO window.

## Install

Package the addon, then copy `dist\EsoDoom` to `Documents\Elder Scrolls Online\live\AddOns\EsoDoom`. Enable **EsoDoom** in the AddOns list, then reload the UI.

```
.\tools\package_addon.ps1
```

The package contains only the files listed in `EsoDoom.addon`, the language files, and the Doom / emulator licenses.

The first load can take a while because the Doom image and AOT chunk are large.

## Commands

- `/esodoom bench` — canvas renderer timing
- `/esodoom bench texture` — 320x200 texture-grid timing
- `/esodoom bench composite` — texture-composite timing
- `/esodoom cpu` — Lua work budget probe
- `/esodoom keys` — keyboard capture probe
- `/esodoom test` — RV32 test pattern
- `/esodoom start` — boot Doom with AOT
- `/esodoom start interpreter` — boot Doom with the interpreter
- `/esodoom stop` — stop and hide the window

Click the Doom window so it can receive keys. Starting Doom opens the window in ESO UI mode, which shows the cursor.

## Controls

| Action | Keys |
| --- | --- |
| Move forward | `W` or Up arrow |
| Move backward | `S` or Down arrow |
| Turn left | `A` or Left arrow |
| Turn right | `D` or Right arrow |
| Run | Hold `Shift` |
| Fire | `Ctrl` or left mouse button |
| Use / open | `Space` |
| Strafe | Hold right mouse button, then move the mouse or use `A` / `D` |
| Move forward with mouse | Middle mouse button |
| Look / turn with mouse | Move the cursor over the Doom screen |
| Weapons | `1` through `8` |
| Menu | `Esc` |
| Menu select | `Enter` |
| Confirm / cancel prompts | `Y` / `N` |

This build embeds the Doom shareware IWAD. Sound is disabled, matching the WoW port.

## Rebuild

EsoDoom does not own [tna0y/wow-doom-within](https://github.com/tna0y/wow-doom-within) or [vladvis/risc-v-wow-emu](https://github.com/vladvis/risc-v-wow-emu). `.\tools\fetch_vendor.ps1` clones those upstream repositories into `build\` and copies the Doom sources plus the EsoDoom port files from `native\doomgeneric\` into `build\doom-src\`.

The RISC-V toolchain is not stored in the repository. `.\tools\install_toolchain.ps1` downloads `xpack-riscv-none-elf-gcc-15.2.0-1` into `build\toolchain\`. Then from PowerShell:

```
.\tools\build_doom.ps1
.\tools\package_addon.ps1
```

GitHub Actions runs the same rebuild when a `v*` tag is pushed. The tag must match `## Version` in `EsoDoom.addon`. The workflow writes `dist\EsoDoom-<version>.zip` as an artifact and attaches that zip to the GitHub release.
