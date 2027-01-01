#!/usr/bin/env python3
"""Port the MIT risc-v-wow-emu Lua sources onto ESO Lua 5.1 bit APIs."""

from __future__ import annotations

import pathlib
import re

ROOT = pathlib.Path(__file__).resolve().parents[1]
SOURCE_DIR = ROOT / "build" / "risc-v-wow-emu" / "src"
OUTPUT_DIR = ROOT / "Emu"

FILE_NAMES = [
    "risc-v-float-conversion.lua",
    "risc-v-memory.lua",
    "rv32i-base-instructions.lua",
    "risc-v-fpu.lua",
    "risc-v-core.lua",
]


def replace_bit_calls(source_text: str) -> str:
    source_text = source_text.replace("bit.band(", "EsoDoom.BitAnd(")
    source_text = source_text.replace("bit.bor(", "EsoDoom.BitOr(")
    source_text = source_text.replace("bit.bxor(", "EsoDoom.BitXor(")
    source_text = source_text.replace("bit.bnot(", "EsoDoom.BitNot32(")
    source_text = source_text.replace("bit.lshift(", "EsoDoom.BitLShift(")
    source_text = source_text.replace("bit.rshift(", "EsoDoom.BitRShift(")
    source_text = source_text.replace("bit.arshift(", "EsoDoom.BitArithmeticRightShift(")
    source_text = source_text.replace("local bit_band = bit.band", "local bit_band = EsoDoom.BitAnd")
    source_text = source_text.replace("local bit_rshift = bit.rshift", "local bit_rshift = EsoDoom.BitRShift")
    source_text = source_text.replace("local bit_bor = bit.bor", "local bit_bor = EsoDoom.BitOr")
    return source_text


def port_core(source_text: str) -> str:
    source_text = source_text.replace(
        'local GetAddOnMetadata = C_AddOns and C_AddOns.GetAddOnMetadata or GetAddOnMetadata\n'
        'local version = GetAddOnMetadata("RiscVEmu", "Version") or "SVN"\n'
        'local VERSION = "RiscVEmulator v" .. version .. " for World of Warcraft"\n\n',
        "",
    )
    source_text = source_text.replace("local now = time()", "local now = GetGameTimeSeconds()")
    source_text = source_text.replace("self.last_sleep = time()", "self.last_sleep = GetGameTimeSeconds()")
    source_text = source_text.replace(
        "RunNextFrame(function() RVEMU_Resume(self) end)",
        "zo_callLater(function() RVEMU_Resume(self) end, 0)",
    )
    source_text = source_text.replace(
        "if now - self.last_sleep > 2 then",
        "if (now - self.last_sleep) > (EsoDoom.CPU_SLICE_SECONDS or 0.008) then",
    )
    source_text = source_text.replace("print(", "EsoDoom.Print(")
    source_text = source_text.replace("debugprofilestop()", "GetGameTimeMilliseconds()")
    source_text = source_text.replace(
        """function RVEMU_Resume(CPU)
    --EsoDoom.Print("resume", CPU.counter)
    if CPU.is_stopped ~= 1 then
        CPU.is_running = 1
        CPU:Run()
    end
end""",
        """function RVEMU_Resume(CPU)
    --EsoDoom.Print("resume", CPU.counter)
    if CPU.is_stopped == 1 then
        return
    end
    EsoDoom.EndCpuWait()
    CPU.hostRunActive = true
    while CPU.is_stopped ~= 1 do
        CPU.pendingImmediateResume = false
        CPU.is_running = 1
        CPU:Run()
        if not CPU.pendingImmediateResume then
            break
        end
    end
    CPU.hostRunActive = false
end

function EsoDoom.ResumeCpuSoon(cpu, delayMilliseconds)
    delayMilliseconds = delayMilliseconds or 0
    if delayMilliseconds <= 0 and cpu.hostRunActive then
        cpu.pendingImmediateResume = true
        return
    end
    if delayMilliseconds <= 0 and not cpu.hostRunActive then
        RVEMU_Resume(cpu)
        return
    end
    EsoDoom.BeginCpuWait()
    zo_callLater(function()
        RVEMU_Resume(cpu)
    end, delayMilliseconds)
end""",
    )
    return source_text


def port_memory(source_text: str) -> str:
    source_text = source_text.replace(
        "local int_value = self:Read(addr, 4)",
        "local int_value = self:Read(4)(addr)",
    )
    source_text = source_text.replace(
        "local lo = self:Read(addr, 4)\n\t\t\t\tlocal hi = self:Read(addr + 4, 4)",
        "local lo = self:Read(4)(addr)\n\t\t\t\tlocal hi = self:Read(4)(addr + 4)",
    )
    source_text = source_text.replace(
        "self:Write(addr, int_value, 4)",
        "self:Write(4)(addr, int_value)",
    )
    source_text = source_text.replace(
        "self:Write(addr, lo, 4)\n                self:Write(addr + 4, hi, 4)",
        "self:Write(4)(addr, lo)\n                self:Write(4)(addr + 4, hi)",
    )
    source_text = source_text.replace(
        "RiscVMemory.mem = {}",
        "RiscVMemory.mem = table.create(0, EsoDoom.MEMORY_NODE_HINT or 100000)",
    )
    source_text = source_text.replace(
        """    function RiscVMemory:InitMemoryRange(addr_start, addr_end)
        for i = addr_start, addr_end, 4 do
            self:Set(i, 0)
        end
    end""",
        """    function RiscVMemory:InitMemoryRange(addr_start, addr_end)
        -- Get() already returns 0 for missing addresses. Writing every stack
        -- word from 0x7ee00000 to 0x7ff00004 is millions of inserts and can
        -- stall the client long enough to time out back to login.
        -- The memory table is preallocated with table.create instead.
    end""",
    )
    source_text = source_text.replace(
        "    return RiscVMemory\nend",
        """    RiscVMemory.readByte = RiscVMemory:Read(1)
    RiscVMemory.readWord = RiscVMemory:Read(2)
    RiscVMemory.readDword = RiscVMemory:Read(4)
    RiscVMemory.writeByte = RiscVMemory:Write(1)
    RiscVMemory.writeWord = RiscVMemory:Write(2)
    RiscVMemory.writeDword = RiscVMemory:Write(4)
    RiscVMemory.readFloat = RiscVMemory:Read("float")
    RiscVMemory.readDouble = RiscVMemory:Read("double")
    RiscVMemory.writeFloat = RiscVMemory:Write("float")
    RiscVMemory.writeDouble = RiscVMemory:Write("double")

    return RiscVMemory
end""",
    )
    return source_text


FPU_EXECUTE_FUNCTIONS = '''
function RVEMU_FPU_ExecuteFMADD(cpu, destinationRegister, source1, source2, source3)
    local floatRegisters = cpu.fregisters
    floatRegisters[destinationRegister].value = (floatRegisters[source1].value * floatRegisters[source2].value) + floatRegisters[source3].value
end

function RVEMU_FPU_ExecuteFMSUB(cpu, destinationRegister, source1, source2, source3)
    local floatRegisters = cpu.fregisters
    floatRegisters[destinationRegister].value = (floatRegisters[source1].value * floatRegisters[source2].value) - floatRegisters[source3].value
end

function RVEMU_FPU_ExecuteFNMSUB(cpu, destinationRegister, source1, source2, source3)
    local floatRegisters = cpu.fregisters
    floatRegisters[destinationRegister].value = -(floatRegisters[source1].value * floatRegisters[source2].value) + floatRegisters[source3].value
end

function RVEMU_FPU_ExecuteFNMADD(cpu, destinationRegister, source1, source2, source3)
    local floatRegisters = cpu.fregisters
    floatRegisters[destinationRegister].value = -(floatRegisters[source1].value * floatRegisters[source2].value) - floatRegisters[source3].value
end
'''


def main() -> None:
    OUTPUT_DIR.mkdir(parents=True, exist_ok=True)
    for file_name in FILE_NAMES:
        source_text = (SOURCE_DIR / file_name).read_text(encoding="utf-8")
        source_text = replace_bit_calls(source_text)
        # ESO loads each addon file as its own chunk. The WoW source keeps
        # _RVEMU_set_unsign local, but risc-v-fpu.lua calls it from another file.
        source_text = source_text.replace(
            "local function _RVEMU_set_unsign(bits)",
            "function _RVEMU_set_unsign(bits)",
        )
        if file_name == "risc-v-core.lua":
            source_text = port_core(source_text)
        if file_name == "risc-v-memory.lua":
            source_text = port_memory(source_text)
        if file_name == "risc-v-fpu.lua" and "RVEMU_FPU_ExecuteOP_FP" not in source_text:
            existing_fpu_path = OUTPUT_DIR / "risc-v-fpu.lua"
            if existing_fpu_path.exists():
                existing_fpu_text = existing_fpu_path.read_text(encoding="utf-8")
                execute_marker = "function RVEMU_FPU_ExecuteFMADD"
                execute_index = existing_fpu_text.find(execute_marker)
                if execute_index >= 0:
                    source_text = source_text + "\n" + existing_fpu_text[execute_index:]
        source_text = source_text.replace(
            "RVEMU_set_unsign_32(math.floor(RVEMU_set_sign_32(op1) / RVEMU_set_sign_32(op2)), 32)",
            "RVEMU_set_unsign_32(math.floor(RVEMU_set_sign_32(op1) / RVEMU_set_sign_32(op2)))",
        )
        source_text = source_text.replace("print(", "EsoDoom.Print(")
        header = "-- Ported from vladvis/risc-v-wow-emu (MIT) for ESO Lua 5.1.\n"
        (OUTPUT_DIR / file_name).write_text(header + source_text, encoding="utf-8")
        print(f"ported {file_name}")


if __name__ == "__main__":
    main()
