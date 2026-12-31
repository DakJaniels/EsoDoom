#!/usr/bin/env python3
"""Emit a tiny RV32 program that draws a color pattern through ESO syscalls."""

from __future__ import annotations

import pathlib


def encode_r_type(opcode: int, rd: int, funct3: int, rs1: int, rs2: int, funct7: int) -> int:
    return (
        ((funct7 & 0x7F) << 25)
        | ((rs2 & 0x1F) << 20)
        | ((rs1 & 0x1F) << 15)
        | ((funct3 & 0x7) << 12)
        | ((rd & 0x1F) << 7)
        | (opcode & 0x7F)
    ) & 0xFFFFFFFF


def encode_i_type(opcode: int, rd: int, funct3: int, rs1: int, immediate: int) -> int:
    return (
        ((immediate & 0xFFF) << 20)
        | ((rs1 & 0x1F) << 15)
        | ((funct3 & 0x7) << 12)
        | ((rd & 0x1F) << 7)
        | (opcode & 0x7F)
    ) & 0xFFFFFFFF


def encode_s_type(opcode: int, funct3: int, rs1: int, rs2: int, immediate: int) -> int:
    immediate &= 0xFFF
    return (
        ((immediate >> 5) << 25)
        | ((rs2 & 0x1F) << 20)
        | ((rs1 & 0x1F) << 15)
        | ((funct3 & 0x7) << 12)
        | ((immediate & 0x1F) << 7)
        | (opcode & 0x7F)
    ) & 0xFFFFFFFF


def encode_b_type(opcode: int, funct3: int, rs1: int, rs2: int, immediate: int) -> int:
    immediate &= 0x1FFF
    bit12 = (immediate >> 12) & 0x1
    bit11 = (immediate >> 11) & 0x1
    bits10_5 = (immediate >> 5) & 0x3F
    bits4_1 = (immediate >> 1) & 0xF
    return (
        (bit12 << 31)
        | (bits10_5 << 25)
        | ((rs2 & 0x1F) << 20)
        | ((rs1 & 0x1F) << 15)
        | ((funct3 & 0x7) << 12)
        | (bits4_1 << 8)
        | (bit11 << 7)
        | (opcode & 0x7F)
    ) & 0xFFFFFFFF


def encode_u_type(opcode: int, rd: int, immediate: int) -> int:
    return ((immediate & 0xFFFFF000) | ((rd & 0x1F) << 7) | (opcode & 0x7F)) & 0xFFFFFFFF


def encode_j_type(opcode: int, rd: int, immediate: int) -> int:
    immediate &= 0x1FFFFF
    bit20 = (immediate >> 20) & 0x1
    bits10_1 = (immediate >> 1) & 0x3FF
    bit11 = (immediate >> 11) & 0x1
    bits19_12 = (immediate >> 12) & 0xFF
    return (
        (bit20 << 31)
        | (bits10_1 << 21)
        | (bit11 << 20)
        | (bits19_12 << 12)
        | ((rd & 0x1F) << 7)
        | (opcode & 0x7F)
    ) & 0xFFFFFFFF


def addi(rd: int, rs1: int, immediate: int) -> int:
    return encode_i_type(0x13, rd, 0x0, rs1, immediate)


def andi(rd: int, rs1: int, immediate: int) -> int:
    return encode_i_type(0x13, rd, 0x7, rs1, immediate)


def slli(rd: int, rs1: int, shift_amount: int) -> int:
    return encode_i_type(0x13, rd, 0x1, rs1, shift_amount)


def add(rd: int, rs1: int, rs2: int) -> int:
    return encode_r_type(0x33, rd, 0x0, rs1, rs2, 0x00)


def lui(rd: int, immediate: int) -> int:
    return encode_u_type(0x37, rd, immediate)


def sb(rs2: int, rs1: int, immediate: int) -> int:
    return encode_s_type(0x23, 0x0, rs1, rs2, immediate)


def bne(rs1: int, rs2: int, immediate: int) -> int:
    return encode_b_type(0x63, 0x1, rs1, rs2, immediate)


def jal(rd: int, immediate: int) -> int:
    return encode_j_type(0x6F, rd, immediate)


def ecall() -> int:
    return 0x00000073


def main() -> None:
    instructions: list[int] = []

    def emit(word: int) -> None:
        instructions.append(word)

    def current_pc_index() -> int:
        return len(instructions)

    emit(lui(8, 0x00020000))
    loop_frame = current_pc_index()
    emit(addi(9, 0, 0))
    loop_y = current_pc_index()
    emit(addi(18, 0, 0))
    loop_x = current_pc_index()
    emit(slli(19, 9, 8))
    emit(slli(5, 9, 6))
    emit(add(19, 19, 5))
    emit(add(19, 19, 18))
    emit(add(19, 19, 8))
    emit(add(20, 18, 9))
    emit(andi(20, 20, 0xFF))
    emit(sb(20, 19, 0))
    emit(addi(18, 18, 1))
    emit(addi(5, 0, 320))
    emit(bne(18, 5, (loop_x - current_pc_index()) * 4))
    emit(addi(9, 9, 1))
    emit(addi(5, 0, 200))
    emit(bne(9, 5, (loop_y - current_pc_index()) * 4))
    emit(addi(10, 8, 0))
    emit(addi(17, 0, 102))
    emit(ecall())
    emit(addi(10, 0, 16))
    emit(addi(17, 0, 104))
    emit(ecall())
    emit(jal(0, (loop_frame - current_pc_index()) * 4))

    memory_words = {}
    address = 0x00010000
    for word in instructions:
        memory_words[address] = word
        address += 4

    output_path = pathlib.Path(__file__).resolve().parents[1] / "Programs" / "TestPattern.lua"
    lines = [
        "-- Hand-assembled RV32 test program: color pattern via syscalls 102 and 104.",
        "EsoDoom = EsoDoom or {}",
        "function EsoDoom.InitTestPattern(cpu)",
        "    cpu.entrypoint = 0x00010000",
        "    cpu.stack_pointer = 0x7FF00000",
        "    cpu.heap_start = 0x00030000",
        "    cpu:StoreRegister(2, 0x7FF00000)",
        "    local memoryWords = {",
    ]
    for memory_address, memory_word in memory_words.items():
        lines.append(f"        [{memory_address}] = {memory_word},")
    lines.append("    }")
    lines.append("    cpu:SetMemory(cpu, memoryWords)")
    lines.append("    cpu.memory:InitMemoryRange(0x7EE00000, 0x7FF00004)")
    lines.append("end")
    lines.append("")
    output_path.write_text("\n".join(lines), encoding="utf-8")
    print(f"wrote {output_path} ({len(instructions)} instructions)")


if __name__ == "__main__":
    main()
