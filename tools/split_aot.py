#!/usr/bin/env python3
"""Split the generated AOT chunk into ESO-sized Lua files.

ESO truncates addon Lua sources at about 2.5 MiB. The generated DoomAot.lua
is ~19 MiB and fails to parse with '= expected near <eof>'. Blocks close over
locals in one giant function, so they are rewritten to use a shared state
table and registered from several smaller files.
"""

from __future__ import annotations

import pathlib
import re

ROOT = pathlib.Path(__file__).resolve().parents[1]
PROGRAMS = ROOT / "Programs"
AOT_DIR = PROGRAMS / "Aot"
SOURCE_PATH = PROGRAMS / "DoomAot.lua"
MAX_CHUNK_BYTES = 500_000

REGISTER_PATTERN = re.compile(r"\bR([0-9]|[12][0-9]|3[01])\b")
BLOCK_PATTERN = re.compile(
    r"    blocks\[(0x[0-9a-fA-F]+)\] = function\(\)\n(.*?)\n    end\n"
    r"    block_insn_counts\[\1\] = (\d+)\n",
    re.DOTALL,
)


WRAP_PATTERN = re.compile(r"^(.* = )(.+) % 0x100000000(.*)$")


def rewrite_block_body(body: str) -> str:
    body = REGISTER_PATTERN.sub(r"S.R\1", body)
    body = re.sub(r"\bpc\b", "S.pc", body)
    body = re.sub(r"\bmem\b", "S.mem", body)
    body = re.sub(r"\bSHIFT8\b", "S.SHIFT8", body)
    body = re.sub(r"\becall\b", "S.ecall", body)
    body = re.sub(r"\bfpu\b", "S.fpu", body)
    body = re.sub(r"\bsync_out\b", "S.sync_out", body)
    body = re.sub(r"\bsync_in\b", "S.sync_in", body)
    body = re.sub(r"\bbootState\b", "S.bootState", body)
    rewritten_lines = []
    for line in body.splitlines():
        match = WRAP_PATTERN.match(line)
        if match:
            rewritten_lines.append(f"{match.group(1)}BitAnd({match.group(2)}, 0xFFFFFFFF){match.group(3)}")
        else:
            rewritten_lines.append(line)
    return "\n".join(rewritten_lines)


def write_runtime(entrypoint_hex: str) -> None:
    runtime = f"""-- AOT runtime for split Doom blocks. Generated blocks live in Programs/Aot/.
EsoDoom = EsoDoom or {{}}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {{}}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {{}}

EsoDoom.DoomAotChunk = function(bootState, memTable, ecallBridge, fpuBridge)
    local state = {{
        R0 = 0, R1 = 0, R2 = 0, R3 = 0, R4 = 0, R5 = 0, R6 = 0, R7 = 0,
        R8 = 0, R9 = 0, R10 = 0, R11 = 0, R12 = 0, R13 = 0, R14 = 0, R15 = 0,
        R16 = 0, R17 = 0, R18 = 0, R19 = 0, R20 = 0, R21 = 0, R22 = 0, R23 = 0,
        R24 = 0, R25 = 0, R26 = 0, R27 = 0, R28 = 0, R29 = 0, R30 = 0, R31 = 0,
        pc = {entrypoint_hex},
        mem = memTable,
        SHIFT8 = {{1, 256, 65536, 16777216, 4294967296}},
        ecall = ecallBridge,
        fpu = fpuBridge,
        bootState = bootState,
    }}

    local function sync_out()
        local registers = bootState.CPU.registers
        registers[0] = state.R0; registers[1] = state.R1; registers[2] = state.R2; registers[3] = state.R3
        registers[4] = state.R4; registers[5] = state.R5; registers[6] = state.R6; registers[7] = state.R7
        registers[8] = state.R8; registers[9] = state.R9; registers[10] = state.R10; registers[11] = state.R11
        registers[12] = state.R12; registers[13] = state.R13; registers[14] = state.R14; registers[15] = state.R15
        registers[16] = state.R16; registers[17] = state.R17; registers[18] = state.R18; registers[19] = state.R19
        registers[20] = state.R20; registers[21] = state.R21; registers[22] = state.R22; registers[23] = state.R23
        registers[24] = state.R24; registers[25] = state.R25; registers[26] = state.R26; registers[27] = state.R27
        registers[28] = state.R28; registers[29] = state.R29; registers[30] = state.R30; registers[31] = state.R31
        registers[33] = state.pc
    end

    local function sync_in()
        local registers = bootState.CPU.registers
        state.R0 = registers[0]; state.R1 = registers[1]; state.R2 = registers[2]; state.R3 = registers[3]
        state.R4 = registers[4]; state.R5 = registers[5]; state.R6 = registers[6]; state.R7 = registers[7]
        state.R8 = registers[8]; state.R9 = registers[9]; state.R10 = registers[10]; state.R11 = registers[11]
        state.R12 = registers[12]; state.R13 = registers[13]; state.R14 = registers[14]; state.R15 = registers[15]
        state.R16 = registers[16]; state.R17 = registers[17]; state.R18 = registers[18]; state.R19 = registers[19]
        state.R20 = registers[20]; state.R21 = registers[21]; state.R22 = registers[22]; state.R23 = registers[23]
        state.R24 = registers[24]; state.R25 = registers[25]; state.R26 = registers[26]; state.R27 = registers[27]
        state.R28 = registers[28]; state.R29 = registers[29]; state.R30 = registers[30]; state.R31 = registers[31]
        state.pc = registers[33]
    end

    state.sync_out = sync_out
    state.sync_in = sync_in

    local function run()
        sync_in()
        local blocksThisSlice = 0
        EsoDoom.BeginCpuSliceWork()
        local sliceStartMilliseconds = EsoDoom.cpuSliceStartMilliseconds
        local timeCheckInterval = EsoDoom.AOT_TIME_CHECK_INTERVAL or 256
        local sliceBudgetMilliseconds = EsoDoom.CPU_SLICE_MILLISECONDS or 48
        local blockLimit = EsoDoom.AOT_BLOCKS_PER_SLICE or 96000
        local aotBlocks = EsoDoom.AotBlocks
        local getGameTimeMilliseconds = GetGameTimeMilliseconds
        while bootState.is_running == 1 do
            local blockFunction = aotBlocks[state.pc]
            if blockFunction then
                blockFunction(state)
            else
                sync_out()
                bootState.CPU:StepLegacy()
                sync_in()
            end
            blocksThisSlice = blocksThisSlice + 1
            local sliceExpired = blocksThisSlice >= blockLimit
            if not sliceExpired and (blocksThisSlice % timeCheckInterval) == 0 then
                sliceExpired = (getGameTimeMilliseconds() - sliceStartMilliseconds) >= sliceBudgetMilliseconds
            end
            if sliceExpired then
                sync_out()
                bootState.is_running = 0
                EsoDoom.cpuSliceCount = (EsoDoom.cpuSliceCount or 0) + 1
                EsoDoom.FinishCpuSliceWork()
                EsoDoom.BeginCpuWait()
                zo_callLater(function()
                    RVEMU_Resume(bootState)
                end, 0)
            end
        end
        -- ECALL handlers can stop the CPU mid-slice. Persist PC/registers
        -- before returning so resume does not replay the same syscall.
        sync_out()
        EsoDoom.FinishCpuSliceWork()
    end

    return {{
        run = run,
        blocks = EsoDoom.AotBlocks,
        block_insn_counts = EsoDoom.AotBlockInsnCounts,
        sync_out = sync_out,
        sync_in = sync_in,
    }}
end
"""
    SOURCE_PATH.write_text(runtime, encoding="utf-8")


def update_addon_manifest(chunk_count: int) -> None:
    addon_path = ROOT / "EsoDoom.addon"
    addon_text = addon_path.read_text(encoding="utf-8")
    chunk_lines = "\n".join(f"Programs/Aot/AotChunk{index}.lua" for index in range(chunk_count))
    if "Programs/Aot/AotChunk0.lua" in addon_text:
        addon_text = re.sub(
            r"(Programs/Aot/AotChunk\d+\.lua\n)+",
            chunk_lines + "\n",
            addon_text,
        )
    else:
        addon_text = addon_text.replace(
            "Programs/DoomAot.lua",
            chunk_lines + "\nPrograms/DoomAot.lua",
        )
    addon_path.write_text(addon_text, encoding="utf-8")


def main() -> None:
    source_text = SOURCE_PATH.read_text(encoding="utf-8")
    if "blocks[0x" not in source_text:
        print("DoomAot.lua is already the split runtime")
        return

    entrypoint_match = re.search(r"local pc = (0x[0-9a-fA-F]+)", source_text)
    if entrypoint_match is None:
        raise SystemExit("could not find AOT entrypoint")

    blocks = list(BLOCK_PATTERN.finditer(source_text))
    if not blocks:
        raise SystemExit("could not find AOT blocks")

    if AOT_DIR.exists():
        for old_file in AOT_DIR.glob("AotChunk*.lua"):
            old_file.unlink()
    AOT_DIR.mkdir(parents=True, exist_ok=True)

    chunk_index = 0
    chunk_parts = [
        "-- Split AOT blocks for ESO Lua source size limits.\n",
        "EsoDoom = EsoDoom or {}\n",
        "EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}\n",
        "EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}\n",
        "local BitAnd = BitAnd\n\n",
    ]
    chunk_size = sum(len(part) for part in chunk_parts)

    def flush_chunk() -> None:
        nonlocal chunk_index, chunk_parts, chunk_size
        chunk_path = AOT_DIR / f"AotChunk{chunk_index}.lua"
        chunk_path.write_text("".join(chunk_parts), encoding="utf-8")
        chunk_index += 1
        chunk_parts = [
            "-- Split AOT blocks for ESO Lua source size limits.\n",
            "EsoDoom = EsoDoom or {}\n",
            "EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}\n",
            "EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}\n",
            "local BitAnd = BitAnd\n\n",
        ]
        chunk_size = sum(len(part) for part in chunk_parts)

    for match in blocks:
        block_address = match.group(1)
        block_body = rewrite_block_body(match.group(2))
        insn_count = match.group(3)
        block_text = (
            f"EsoDoom.AotBlocks[{block_address}] = function(S)\n"
            f"{block_body}\n"
            f"end\n"
            f"EsoDoom.AotBlockInsnCounts[{block_address}] = {insn_count}\n\n"
        )
        if chunk_size + len(block_text) > MAX_CHUNK_BYTES and chunk_size > 200:
            flush_chunk()
        chunk_parts.append(block_text)
        chunk_size += len(block_text)

    if chunk_size > 200:
        flush_chunk()

    write_runtime(entrypoint_match.group(1))
    update_addon_manifest(chunk_index)
    print(f"split {len(blocks)} AOT blocks into {chunk_index} files")


if __name__ == "__main__":
    main()
