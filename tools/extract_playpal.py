#!/usr/bin/env python3
"""Extract PLAYPAL lump 0 from an IWAD and emit EsoDoom Palette.lua."""

from __future__ import annotations

import pathlib
import struct
import sys


def read_wad_lumps(wad_bytes: bytes) -> dict[str, bytes]:
    identification, lump_count, directory_offset = struct.unpack_from("<4sII", wad_bytes, 0)
    if identification not in (b"IWAD", b"PWAD"):
        raise ValueError("not a WAD file")
    lumps: dict[str, bytes] = {}
    for lump_index in range(lump_count):
        entry_offset = directory_offset + lump_index * 16
        lump_offset, lump_size, raw_name = struct.unpack_from("<II8s", wad_bytes, entry_offset)
        lump_name = raw_name.split(b"\x00", 1)[0].decode("ascii")
        lumps[lump_name] = wad_bytes[lump_offset : lump_offset + lump_size]
    return lumps


def main() -> None:
    wad_path = pathlib.Path(sys.argv[1])
    output_path = pathlib.Path(sys.argv[2])
    lumps = read_wad_lumps(wad_path.read_bytes())
    playpal = lumps["PLAYPAL"][: 256 * 3]
    lines = [
        "-- PLAYPAL palette 0 extracted from the shareware IWAD at build time.",
        "EsoDoom = EsoDoom or {}",
        "EsoDoom.PlayPalette = {",
    ]
    for color_index in range(256):
        red = playpal[color_index * 3]
        green = playpal[color_index * 3 + 1]
        blue = playpal[color_index * 3 + 2]
        lines.append(
            f"    [{color_index}] = {{ red = {red}, green = {green}, blue = {blue} }},"
        )
    lines.append("}")
    lines.append("")
    output_path.write_text("\n".join(lines), encoding="utf-8")
    print(f"wrote {output_path}")


if __name__ == "__main__":
    main()
