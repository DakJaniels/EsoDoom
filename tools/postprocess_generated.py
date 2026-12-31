#!/usr/bin/env python3
"""Patch AOT bit helpers for ESO and split the Doom memory image into chunk files."""

from __future__ import annotations

import pathlib
import re
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))

ROOT = pathlib.Path(__file__).resolve().parents[1]
PROGRAMS = ROOT / "Programs"
CHUNKS = PROGRAMS / "Chunks"


def patch_aot() -> None:
    aot_path = PROGRAMS / "DoomAot.lua"
    source_text = aot_path.read_text(encoding="utf-8")
    source_text = source_text.replace("bit.band(", "EsoDoom.BitAnd(")
    source_text = source_text.replace("bit.bor(", "EsoDoom.BitOr(")
    source_text = source_text.replace("bit.bxor(", "EsoDoom.BitXor(")
    source_text = source_text.replace("bit.bnot(", "EsoDoom.BitNot32(")
    source_text = source_text.replace("bit.lshift(", "EsoDoom.BitLShift(")
    source_text = source_text.replace("bit.rshift(", "EsoDoom.BitRShift(")
    source_text = source_text.replace("bit.arshift(", "EsoDoom.BitArithmeticRightShift(")
    aot_path.write_text(source_text, encoding="utf-8")
    leftover = len(re.findall(r"bit\.", source_text))
    unknown = source_text.count("UNSUPPORTED op=UNKNOWN")
    print(f"patched AOT leftover_bit={leftover} unknown_ops={unknown}")


def split_doom_image() -> None:
    doom_path = PROGRAMS / "Doom.lua"
    source_text = doom_path.read_text(encoding="utf-8")
    CHUNKS.mkdir(parents=True, exist_ok=True)

    chunk_pattern = re.compile(
        r"function EsoDoom\.LoadDoomChunk(\d+)\(cpu\).*?\nend\n",
        re.DOTALL,
    )
    chunk_files = []
    for match in chunk_pattern.finditer(source_text):
        chunk_index = match.group(1)
        chunk_path = CHUNKS / f"DoomChunk{chunk_index}.lua"
        chunk_path.write_text(match.group(0) + "\n", encoding="utf-8")
        chunk_files.append(chunk_path.name)

    init_match = re.search(
        r"function EsoDoom\.InitDoom\(cpu\).*?EsoDoom\.DoomLoadFuncs = \{.*?\n\}\n?",
        source_text,
        re.DOTALL,
    )
    if init_match is None:
        raise SystemExit("could not find EsoDoom.InitDoom block")
    doom_path.write_text(init_match.group(0), encoding="utf-8")
    print(f"split {len(chunk_files)} doom chunks")

    addon_path = ROOT / "EsoDoom.addon"
    addon_text = addon_path.read_text(encoding="utf-8")
    chunk_lines = "\n".join(f"Programs/Chunks/DoomChunk{index}.lua" for index in range(len(chunk_files)))
    if "Programs/Chunks/DoomChunk0.lua" not in addon_text:
        addon_text = addon_text.replace(
            "Programs/Doom.lua",
            chunk_lines + "\nPrograms/Doom.lua",
        )
        addon_path.write_text(addon_text, encoding="utf-8")
        print("updated EsoDoom.addon chunk list")


def main() -> None:
    patch_aot()
    split_doom_image()
    from split_aot import main as split_aot_main
    split_aot_main()


if __name__ == "__main__":
    main()
