#!/usr/bin/env python3
"""Compile doomgeneric for RV32 and emit ESO Lua memory/AOT chunks."""

from __future__ import annotations

import os
import pathlib
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parents[1]
DOOM_DIR = ROOT / "build" / "doom-src"
TOOLCHAIN_BIN = ROOT / "build" / "toolchain" / "xpack-riscv-none-elf-gcc-15.2.0-1" / "bin"
GCC_NAME = "riscv-none-elf-gcc.exe" if os.name == "nt" else "riscv-none-elf-gcc"
GCC = TOOLCHAIN_BIN / GCC_NAME
OBJDIR = ROOT / "build" / "obj"
OUTPUT = ROOT / "build" / "doomgeneric.elf"
EMU_TOOLS = ROOT / "build" / "risc-v-wow-emu" / "tools"

SOURCE_FILES = [
    "dummy.c", "am_map.c", "doomdef.c", "doomstat.c", "dstrings.c", "d_event.c", "d_items.c",
    "d_iwad.c", "d_loop.c", "d_main.c", "d_mode.c", "d_net.c", "f_finale.c", "f_wipe.c",
    "g_game.c", "hu_lib.c", "hu_stuff.c", "info.c", "i_cdmus.c", "i_endoom.c", "i_joystick.c",
    "i_scale.c", "i_system.c", "i_timer.c", "memio.c", "m_argv.c", "m_bbox.c", "m_cheat.c",
    "m_config.c", "m_controls.c", "m_fixed.c", "m_menu.c", "m_misc.c", "m_random.c",
    "p_ceilng.c", "p_doors.c", "p_enemy.c", "p_floor.c", "p_inter.c", "p_lights.c", "p_map.c",
    "p_maputl.c", "p_mobj.c", "p_plats.c", "p_pspr.c", "p_saveg.c", "p_setup.c", "p_sight.c",
    "p_spec.c", "p_switch.c", "p_telept.c", "p_tick.c", "p_user.c", "r_bsp.c", "r_data.c",
    "r_draw.c", "r_main.c", "r_plane.c", "r_segs.c", "r_sky.c", "r_things.c", "sha1.c",
    "sounds.c", "statdump.c", "st_lib.c", "st_stuff.c", "tables.c", "v_video.c", "wi_stuff.c",
    "w_checksum.c", "w_file.c", "w_wad.c", "z_zone.c", "w_file_stdc.c", "i_input.c",
    "i_video.c", "doomgeneric.c", "doomgeneric_riscv32.c", "wad_const.c",
]

CFLAGS = [
    "-O3",
    "-std=gnu11",
    "-march=rv32imafd_zicsr_zifencei",
    "-mabi=ilp32d",
    "-mbranch-cost=1",
    "-Wall",
    "-DNORMALUNIX",
    "-DLINUX",
    "-DSNDSERV",
    "-D_DEFAULT_SOURCE",
    "-DCMAP256",
    "-ffunction-sections",
    "-fdata-sections",
    "-include",
    "doomgeneric.h",
    "-Wno-unused-function",
    "-Wno-incompatible-pointer-types",
    "-Wno-int-conversion",
    "-Wno-implicit-function-declaration",
]


def run(command: list[str], cwd: pathlib.Path | None = None) -> None:
    print(" ".join(command))
    subprocess.check_call(command, cwd=str(cwd) if cwd else None)


def compile_doom() -> None:
    OBJDIR.mkdir(parents=True, exist_ok=True)
    object_files = []
    for source_name in SOURCE_FILES:
        object_path = OBJDIR / (pathlib.Path(source_name).stem + ".o")
        object_files.append(object_path)
        if object_path.exists() and object_path.stat().st_mtime >= (DOOM_DIR / source_name).stat().st_mtime:
            continue
        run(
            [str(GCC), *CFLAGS, "-c", str(DOOM_DIR / source_name), "-o", str(object_path)],
            cwd=DOOM_DIR,
        )
    run([
        str(GCC),
        *CFLAGS,
        "-Wl,--gc-sections",
        "-static",
        *[str(path) for path in object_files],
        "-o",
        str(OUTPUT),
        "-lm",
        "-lc",
    ])


def emit_lua() -> None:
    env = os.environ.copy()
    python = sys.executable
    doom_lua = ROOT / "Programs" / "Doom.lua"
    doom_aot = ROOT / "Programs" / "DoomAot.lua"
    with OUTPUT.open("rb") as elf_file:
        elf_bytes = elf_file.read()

    load_template = ROOT / "tools" / "doom_load.lua.j2"
    subprocess.check_call(
        [python, str(EMU_TOOLS / "elf2lua.py"), "doom", str(load_template)],
        input=elf_bytes,
        stdout=doom_lua.open("wb"),
        cwd=str(ROOT / "tools"),
    )
    # elf2lua FileSystemLoader('.') needs the template directory as cwd; pass basename.
    # Re-run correctly below if the first call used a full path.


def emit_lua_fixed() -> None:
    python = sys.executable
    doom_lua = ROOT / "Programs" / "Doom.lua"
    doom_aot = ROOT / "Programs" / "DoomAot.lua"
    elf_bytes = OUTPUT.read_bytes()

    with doom_lua.open("wb") as doom_lua_file:
        subprocess.run(
            [python, str(EMU_TOOLS / "elf2lua.py"), "doom", "doom_load.lua.j2"],
            input=elf_bytes,
            stdout=doom_lua_file,
            cwd=str(ROOT / "tools"),
            check=True,
        )
    with doom_aot.open("wb") as doom_aot_file:
        subprocess.run(
            [python, str(EMU_TOOLS / "aot_compile.py"), "doom", "doom_aot.lua.j2"],
            input=elf_bytes,
            stdout=doom_aot_file,
            cwd=str(ROOT / "tools"),
            check=True,
        )
    print(f"wrote {doom_lua} ({doom_lua.stat().st_size} bytes)")
    print(f"wrote {doom_aot} ({doom_aot.stat().st_size} bytes)")


def main() -> None:
    if not GCC.exists():
        raise SystemExit(f"missing compiler: {GCC}")
    compile_doom()
    emit_lua_fixed()


if __name__ == "__main__":
    main()
