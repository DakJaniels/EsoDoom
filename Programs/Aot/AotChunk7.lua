-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x299bc] = function(S)
        -- 0x000299bc LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x000299c0 SLLI
        S.R25 = BitAnd((S.R25 * 65536), 0xFFFFFFFF)
        -- 0x000299c4 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R25, 16), 0xFFFFFFFF)
        -- 0x000299c8 BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x29a30 else S.pc = 0x299cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x299bc] = 4

EsoDoom.AotBlocks[0x299cc] = function(S)
        -- 0x000299cc ADDI
        S.R10 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x000299d0 JAL
        S.R1 = 0x299d4
        S.pc = 0x1cbf4
        return
end
EsoDoom.AotBlockInsnCounts[0x299cc] = 2

EsoDoom.AotBlocks[0x299d4] = function(S)
        -- 0x000299d4 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000299d8 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x000299dc SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x000299e0 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000299e4 JAL
        S.pc = 0x29688
        return
end
EsoDoom.AotBlockInsnCounts[0x299d4] = 5

EsoDoom.AotBlocks[0x299e8] = function(S)
        -- 0x000299e8 SUB
        S.R11 = BitAnd((S.R0 - S.R11), 0xFFFFFFFF)
        -- 0x000299ec ADDI
        S.R10 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x000299f0 JAL
        S.R1 = 0x299f4
        S.pc = 0x1cbf4
        return
end
EsoDoom.AotBlockInsnCounts[0x299e8] = 3

EsoDoom.AotBlocks[0x299f4] = function(S)
        -- 0x000299f4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000299f8 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x000299fc SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x00029a00 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00029a04 JAL
        S.pc = 0x29688
        return
end
EsoDoom.AotBlockInsnCounts[0x299f4] = 5

EsoDoom.AotBlocks[0x29a08] = function(S)
        -- 0x00029a08 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00029a0c SUB
        S.R11 = BitAnd((S.R0 - S.R27), 0xFFFFFFFF)
        -- 0x00029a10 JAL
        S.R1 = 0x29a14
        S.pc = 0x1cbf4
        return
end
EsoDoom.AotBlockInsnCounts[0x29a08] = 3

EsoDoom.AotBlocks[0x29a14] = function(S)
        -- 0x00029a14 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00029a18 SW
        S.mem[(S.R2 + (20))] = S.R10
        -- 0x00029a1c SW
        S.mem[(S.R2 + (24))] = S.R15
        -- 0x00029a20 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00029a24 JAL
        S.pc = 0x2965c
        return
end
EsoDoom.AotBlockInsnCounts[0x29a14] = 5

EsoDoom.AotBlocks[0x29a28] = function(S)
        -- 0x00029a28 SUB
        S.R11 = BitAnd((S.R0 - S.R27), 0xFFFFFFFF)
        -- 0x00029a2c JAL
        S.pc = 0x29864
        return
end
EsoDoom.AotBlockInsnCounts[0x29a28] = 2

EsoDoom.AotBlocks[0x29a30] = function(S)
        -- 0x00029a30 SUB
        S.R11 = BitAnd((S.R0 - S.R11), 0xFFFFFFFF)
        -- 0x00029a34 JAL
        S.pc = 0x299cc
        return
end
EsoDoom.AotBlockInsnCounts[0x29a30] = 2

EsoDoom.AotBlocks[0x29a38] = function(S)
        -- 0x00029a38 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00029a3c SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00029a40 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00029a44 ADDI
        S.R9 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00029a48 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x00029a4c ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00029a50 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00029a54 ADDI
        S.R18 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00029a58 ADDI
        S.R10 = BitAnd((S.R0 + (156)), 0xFFFFFFFF)
        -- 0x00029a5c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00029a60 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00029a64 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00029a68 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00029a6c ADDI
        S.R19 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00029a70 JAL
        S.R1 = 0x29a74
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x29a38] = 15

EsoDoom.AotBlocks[0x29a74] = function(S)
        -- 0x00029a74 ADDI
        S.R12 = BitAnd((S.R0 + (156)), 0xFFFFFFFF)
        -- 0x00029a78 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00029a7c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00029a80 JAL
        S.R1 = 0x29a84
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x29a74] = 4

EsoDoom.AotBlocks[0x29a84] = function(S)
        -- 0x00029a84 ADDI
        S.R15 = BitAnd((S.R0 + (92)), 0xFFFFFFFF)
        -- 0x00029a88 MUL
        do local a = S.R19; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00029a8c SW
        S.mem[(S.R8 + (16))] = S.R9
        -- 0x00029a90 LUI
        S.R9 = 0x485000
        -- 0x00029a94 ADDI
        S.R9 = BitAnd((S.R9 + (-1772)), 0xFFFFFFFF)
        -- 0x00029a98 SW
        S.mem[(S.R8 + (12))] = S.R20
        -- 0x00029a9c SW
        S.mem[(S.R8 + (88))] = S.R19
        -- 0x00029aa0 LW
        S.R12 = S.mem[(S.R3 + (-716))] or 0
        -- 0x00029aa4 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00029aa8 ADD
        S.R14 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00029aac LW
        S.R11 = S.mem[(S.R14 + (64))] or 0
        -- 0x00029ab0 LW
        S.R14 = S.mem[(S.R14 + (68))] or 0
        -- 0x00029ab4 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00029ab8 SW
        S.mem[(S.R8 + (64))] = S.R11
        -- 0x00029abc SW
        S.mem[(S.R8 + (68))] = S.R14
        -- 0x00029ac0 LW
        S.R11 = S.mem[(S.R15 + (84))] or 0
        -- 0x00029ac4 LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x00029ac8 SW
        S.mem[(S.R8 + (92))] = S.R15
        -- 0x00029acc SW
        S.mem[(S.R8 + (104))] = S.R11
        -- 0x00029ad0 SW
        S.mem[(S.R8 + (108))] = S.R14
        -- 0x00029ad4 BEQ
        if S.R12 == S.R13 then S.pc = 0x29ae0 else S.pc = 0x29ad8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29a84] = 21

EsoDoom.AotBlocks[0x29ad8] = function(S)
        -- 0x00029ad8 LW
        S.R15 = S.mem[(S.R15 + (20))] or 0
        -- 0x00029adc SW
        S.mem[(S.R8 + (124))] = S.R15
        -- 0x00029ae0 JAL
        S.R1 = 0x29ae4
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x29ad8] = 3

EsoDoom.AotBlocks[0x29ae0] = function(S)
        -- 0x00029ae0 JAL
        S.R1 = 0x29ae4
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x29ae0] = 1

EsoDoom.AotBlocks[0x29ae4] = function(S)
        -- 0x00029ae4 LUI
        S.R15 = 0x80000000
        -- 0x00029ae8 ADDI
        S.R15 = BitAnd((S.R15 + (3)), 0xFFFFFFFF)
        -- 0x00029aec AND
        S.R10 = EsoDoom.BitAnd(S.R10, S.R15)
        -- 0x00029af0 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x29b00 else S.pc = 0x29af4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29ae4] = 4

EsoDoom.AotBlocks[0x29af4] = function(S)
        -- 0x00029af4 ADDI
        S.R10 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x00029af8 ORI
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, 0xfffffffc), 0xFFFFFFFF)
        -- 0x00029afc ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00029b00 ADDI
        S.R15 = BitAnd((S.R0 + (92)), 0xFFFFFFFF)
        -- 0x00029b04 MUL
        do local a = S.R19; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R19 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00029b08 LUI
        S.R14 = 0x488000
        -- 0x00029b0c ADDI
        S.R14 = BitAnd((S.R14 + (-1456)), 0xFFFFFFFF)
        -- 0x00029b10 SW
        S.mem[(S.R8 + (136))] = S.R10
        -- 0x00029b14 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00029b18 ADD
        S.R9 = BitAnd((S.R9 + S.R19), 0xFFFFFFFF)
        -- 0x00029b1c LW
        S.R13 = S.mem[(S.R9 + (4))] or 0
        -- 0x00029b20 SLLI
        S.R15 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x00029b24 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00029b28 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00029b2c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00029b30 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00029b34 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x00029b38 LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x00029b3c SW
        S.mem[(S.R8 + (100))] = S.R15
        -- 0x00029b40 SW
        S.mem[(S.R8 + (36))] = S.R13
        -- 0x00029b44 SW
        S.mem[(S.R8 + (40))] = S.R14
        -- 0x00029b48 SW
        S.mem[(S.R8 + (96))] = S.R12
        -- 0x00029b4c JAL
        S.R1 = 0x29b50
        S.pc = 0x28b60
        return
end
EsoDoom.AotBlockInsnCounts[0x29af4] = 23

EsoDoom.AotBlocks[0x29b00] = function(S)
        -- 0x00029b00 ADDI
        S.R15 = BitAnd((S.R0 + (92)), 0xFFFFFFFF)
        -- 0x00029b04 MUL
        do local a = S.R19; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R19 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00029b08 LUI
        S.R14 = 0x488000
        -- 0x00029b0c ADDI
        S.R14 = BitAnd((S.R14 + (-1456)), 0xFFFFFFFF)
        -- 0x00029b10 SW
        S.mem[(S.R8 + (136))] = S.R10
        -- 0x00029b14 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00029b18 ADD
        S.R9 = BitAnd((S.R9 + S.R19), 0xFFFFFFFF)
        -- 0x00029b1c LW
        S.R13 = S.mem[(S.R9 + (4))] or 0
        -- 0x00029b20 SLLI
        S.R15 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x00029b24 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00029b28 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00029b2c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00029b30 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00029b34 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x00029b38 LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x00029b3c SW
        S.mem[(S.R8 + (100))] = S.R15
        -- 0x00029b40 SW
        S.mem[(S.R8 + (36))] = S.R13
        -- 0x00029b44 SW
        S.mem[(S.R8 + (40))] = S.R14
        -- 0x00029b48 SW
        S.mem[(S.R8 + (96))] = S.R12
        -- 0x00029b4c JAL
        S.R1 = 0x29b50
        S.pc = 0x28b60
        return
end
EsoDoom.AotBlockInsnCounts[0x29b00] = 20

EsoDoom.AotBlocks[0x29b50] = function(S)
        -- 0x00029b50 LW
        S.R14 = S.mem[(S.R8 + (52))] or 0
        -- 0x00029b54 LUI
        S.R15 = 0x80000000
        -- 0x00029b58 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x00029b5c LW
        S.R13 = S.mem[(S.R14 + (0))] or 0
        -- 0x00029b60 LW
        S.R14 = S.mem[(S.R14 + (4))] or 0
        -- 0x00029b64 SW
        S.mem[(S.R8 + (56))] = S.R13
        -- 0x00029b68 SW
        S.mem[(S.R8 + (60))] = S.R14
        -- 0x00029b6c BEQ
        if S.R18 == S.R15 then S.pc = 0x29bc4 else S.pc = 0x29b70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29b50] = 8

EsoDoom.AotBlocks[0x29b54] = function(S)
        -- 0x00029b54 LUI
        S.R15 = 0x80000000
        -- 0x00029b58 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x00029b5c LW
        S.R13 = S.mem[(S.R14 + (0))] or 0
        -- 0x00029b60 LW
        S.R14 = S.mem[(S.R14 + (4))] or 0
        -- 0x00029b64 SW
        S.mem[(S.R8 + (56))] = S.R13
        -- 0x00029b68 SW
        S.mem[(S.R8 + (60))] = S.R14
        -- 0x00029b6c BEQ
        if S.R18 == S.R15 then S.pc = 0x29bc4 else S.pc = 0x29b70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29b54] = 7

EsoDoom.AotBlocks[0x29b70] = function(S)
        -- 0x00029b70 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00029b74 BEQ
        if S.R18 == S.R15 then S.pc = 0x29bb4 else S.pc = 0x29b78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29b70] = 2

EsoDoom.AotBlocks[0x29b78] = function(S)
        -- 0x00029b78 LUI
        S.R15 = 0x2b000
        -- 0x00029b7c ADDI
        S.R15 = BitAnd((S.R15 + (-1920)), 0xFFFFFFFF)
        -- 0x00029b80 SW
        S.mem[(S.R8 + (20))] = S.R18
        -- 0x00029b84 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00029b88 SW
        S.mem[(S.R8 + (8))] = S.R15
        -- 0x00029b8c JAL
        S.R1 = 0x29b90
        S.pc = 0x39014
        return
end
EsoDoom.AotBlockInsnCounts[0x29b78] = 6

EsoDoom.AotBlocks[0x29b90] = function(S)
        -- 0x00029b90 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00029b94 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00029b98 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00029b9c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00029ba0 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00029ba4 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00029ba8 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00029bac ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00029bb0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29b90] = 9

EsoDoom.AotBlocks[0x29b98] = function(S)
        -- 0x00029b98 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00029b9c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00029ba0 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00029ba4 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00029ba8 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00029bac ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00029bb0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29b98] = 7

EsoDoom.AotBlocks[0x29bb4] = function(S)
        -- 0x00029bb4 LW
        S.R15 = S.mem[(S.R8 + (92))] or 0
        -- 0x00029bb8 LW
        S.R18 = S.mem[(S.R15 + (68))] or 0
        -- 0x00029bbc SUB
        S.R18 = BitAnd((S.R14 - S.R18), 0xFFFFFFFF)
        -- 0x00029bc0 JAL
        S.pc = 0x29b78
        return
end
EsoDoom.AotBlockInsnCounts[0x29bb4] = 4

EsoDoom.AotBlocks[0x29bc4] = function(S)
        -- 0x00029bc4 ADDI
        S.R18 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00029bc8 JAL
        S.pc = 0x29b78
        return
end
EsoDoom.AotBlockInsnCounts[0x29bc4] = 2

EsoDoom.AotBlocks[0x29bcc] = function(S)
        -- 0x00029bcc LW
        S.R15 = S.mem[(S.R10 + (104))] or 0
        -- 0x00029bd0 LUI
        S.R14 = 0x20000
        -- 0x00029bd4 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00029bd8 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00029bdc AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x00029be0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00029be4 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00029be8 BEQ
        if S.R15 == S.R14 then S.pc = 0x29c04 else S.pc = 0x29bec end
        return
end
EsoDoom.AotBlockInsnCounts[0x29bcc] = 8

EsoDoom.AotBlocks[0x29bec] = function(S)
        -- 0x00029bec SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00029bf0 JAL
        S.R1 = 0x29bf4
        S.pc = 0x28aa8
        return
end
EsoDoom.AotBlockInsnCounts[0x29bec] = 2

EsoDoom.AotBlocks[0x29bf4] = function(S)
        -- 0x00029bf4 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00029bf8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00029bfc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00029c00 JAL
        S.pc = 0x39034
        return
end
EsoDoom.AotBlockInsnCounts[0x29bf4] = 4

EsoDoom.AotBlocks[0x29c00] = function(S)
        -- 0x00029c00 JAL
        S.pc = 0x39034
        return
end
EsoDoom.AotBlockInsnCounts[0x29c00] = 1

EsoDoom.AotBlocks[0x29c04] = function(S)
        -- 0x00029c04 LW
        S.R15 = S.mem[(S.R10 + (88))] or 0
        -- 0x00029c08 ADDI
        S.R14 = BitAnd((S.R0 + (56)), 0xFFFFFFFF)
        -- 0x00029c0c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffd)
        -- 0x00029c10 BEQ
        if S.R15 == S.R14 then S.pc = 0x29bec else S.pc = 0x29c14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29c04] = 4

EsoDoom.AotBlocks[0x29c14] = function(S)
        -- 0x00029c14 LW
        S.R15 = S.mem[(S.R3 + (-296))] or 0
        -- 0x00029c18 LHU
        do local a = S.R10 + (140); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R28 = h end
        -- 0x00029c1c LHU
        do local a = S.R10 + (142); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R6 = h end
        -- 0x00029c20 SLLI
        S.R11 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00029c24 LHU
        do local a = S.R10 + (144); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R17 = h end
        -- 0x00029c28 LHU
        do local a = S.R10 + (146); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R16 = h end
        -- 0x00029c2c ADD
        S.R13 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x00029c30 LUI
        S.R14 = 0x49a000
        -- 0x00029c34 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00029c38 ADDI
        S.R14 = BitAnd((S.R14 + (-1732)), 0xFFFFFFFF)
        -- 0x00029c3c ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00029c40 SH
        do local a = S.R14 + (2)
          local v = S.R6; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            local newv = (math.floor(old / 0x10000) * 0x10000) + (v % 0x10000)
            S.mem[a] = newv
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low8 = old % 0x100
            local high8 = math.floor(old / 0x1000000)
            local mid = v % 0x10000
            S.mem[base] = low8 + ((mid % 0x100) * 0x100)
                       + (math.floor(mid / 0x100) * 0x10000)
                       + (high8 * 0x1000000)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x10000) + ((v % 0x10000) * 0x10000)
          else
            local base1 = a - 3; local old1 = S.mem[base1] or 0
            S.mem[base1] = (old1 % 0x1000000) + ((v % 0x100) * 0x1000000)
            local base2 = a + 1; local old2 = S.mem[base2] or 0
            S.mem[base2] = (old2 - (old2 % 0x100)) + (math.floor(v / 0x100) % 0x100)
          end end
        -- 0x00029c44 SH
        do local a = S.R14 + (4)
          local v = S.R17; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            local newv = (math.floor(old / 0x10000) * 0x10000) + (v % 0x10000)
            S.mem[a] = newv
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low8 = old % 0x100
            local high8 = math.floor(old / 0x1000000)
            local mid = v % 0x10000
            S.mem[base] = low8 + ((mid % 0x100) * 0x100)
                       + (math.floor(mid / 0x100) * 0x10000)
                       + (high8 * 0x1000000)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x10000) + ((v % 0x10000) * 0x10000)
          else
            local base1 = a - 3; local old1 = S.mem[base1] or 0
            S.mem[base1] = (old1 % 0x1000000) + ((v % 0x100) * 0x1000000)
            local base2 = a + 1; local old2 = S.mem[base2] or 0
            S.mem[base2] = (old2 - (old2 % 0x100)) + (math.floor(v / 0x100) % 0x100)
          end end
        -- 0x00029c48 SH
        do local a = S.R14 + (6)
          local v = S.R16; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            local newv = (math.floor(old / 0x10000) * 0x10000) + (v % 0x10000)
            S.mem[a] = newv
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low8 = old % 0x100
            local high8 = math.floor(old / 0x1000000)
            local mid = v % 0x10000
            S.mem[base] = low8 + ((mid % 0x100) * 0x100)
                       + (math.floor(mid / 0x100) * 0x10000)
                       + (high8 * 0x1000000)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x10000) + ((v % 0x10000) * 0x10000)
          else
            local base1 = a - 3; local old1 = S.mem[base1] or 0
            S.mem[base1] = (old1 % 0x1000000) + ((v % 0x100) * 0x1000000)
            local base2 = a + 1; local old2 = S.mem[base2] or 0
            S.mem[base2] = (old2 - (old2 % 0x100)) + (math.floor(v / 0x100) % 0x100)
          end end
        -- 0x00029c4c SH
        do local a = S.R14 + (0)
          local v = S.R28; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            local newv = (math.floor(old / 0x10000) * 0x10000) + (v % 0x10000)
            S.mem[a] = newv
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low8 = old % 0x100
            local high8 = math.floor(old / 0x1000000)
            local mid = v % 0x10000
            S.mem[base] = low8 + ((mid % 0x100) * 0x100)
                       + (math.floor(mid / 0x100) * 0x10000)
                       + (high8 * 0x1000000)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x10000) + ((v % 0x10000) * 0x10000)
          else
            local base1 = a - 3; local old1 = S.mem[base1] or 0
            S.mem[base1] = (old1 % 0x1000000) + ((v % 0x100) * 0x1000000)
            local base2 = a + 1; local old2 = S.mem[base2] or 0
            S.mem[base2] = (old2 - (old2 % 0x100)) + (math.floor(v / 0x100) % 0x100)
          end end
        -- 0x00029c50 LHU
        do local a = S.R10 + (148); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R28 = h end
        -- 0x00029c54 LW
        S.R6 = S.mem[(S.R3 + (-112))] or 0
        -- 0x00029c58 LUI
        S.R13 = 0x499000
        -- 0x00029c5c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00029c60 ADDI
        S.R13 = BitAnd((S.R13 + (1852)), 0xFFFFFFFF)
        -- 0x00029c64 LW
        S.R17 = S.mem[(S.R3 + (-300))] or 0
        -- 0x00029c68 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x7f)
        -- 0x00029c6c ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00029c70 SW
        S.mem[(S.R3 + (-296))] = S.R15
        -- 0x00029c74 SH
        do local a = S.R14 + (8)
          local v = S.R28; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            local newv = (math.floor(old / 0x10000) * 0x10000) + (v % 0x10000)
            S.mem[a] = newv
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low8 = old % 0x100
            local high8 = math.floor(old / 0x1000000)
            local mid = v % 0x10000
            S.mem[base] = low8 + ((mid % 0x100) * 0x100)
                       + (math.floor(mid / 0x100) * 0x10000)
                       + (high8 * 0x1000000)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x10000) + ((v % 0x10000) * 0x10000)
          else
            local base1 = a - 3; local old1 = S.mem[base1] or 0
            S.mem[base1] = (old1 % 0x1000000) + ((v % 0x100) * 0x1000000)
            local base2 = a + 1; local old2 = S.mem[base2] or 0
            S.mem[base2] = (old2 - (old2 % 0x100)) + (math.floor(v / 0x100) % 0x100)
          end end
        -- 0x00029c78 SW
        S.mem[(S.R13 + (0))] = S.R6
        -- 0x00029c7c BNE
        if S.R15 ~= S.R17 then S.pc = 0x29bec else S.pc = 0x29c80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29c14] = 27

EsoDoom.AotBlocks[0x29c80] = function(S)
        -- 0x00029c80 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00029c84 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x7f)
        -- 0x00029c88 SW
        S.mem[(S.R3 + (-300))] = S.R15
        -- 0x00029c8c JAL
        S.pc = 0x29bec
        return
end
EsoDoom.AotBlockInsnCounts[0x29c80] = 4

EsoDoom.AotBlocks[0x29c90] = function(S)
        -- 0x00029c90 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00029c94 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00029c98 SLLI
        S.R8 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x00029c9c SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x00029ca0 SUB
        S.R8 = BitAnd((S.R8 - S.R11), 0xFFFFFFFF)
        -- 0x00029ca4 LUI
        S.R18 = 0x488000
        -- 0x00029ca8 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x00029cac ADDI
        S.R18 = BitAnd((S.R18 + (-1456)), 0xFFFFFFFF)
        -- 0x00029cb0 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00029cb4 SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x00029cb8 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00029cbc ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x00029cc0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00029cc4 BEQ
        if S.R11 == S.R0 then S.pc = 0x29d14 else S.pc = 0x29cc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29c90] = 14

EsoDoom.AotBlocks[0x29c9c] = function(S)
        -- 0x00029c9c SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x00029ca0 SUB
        S.R8 = BitAnd((S.R8 - S.R11), 0xFFFFFFFF)
        -- 0x00029ca4 LUI
        S.R18 = 0x488000
        -- 0x00029ca8 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x00029cac ADDI
        S.R18 = BitAnd((S.R18 + (-1456)), 0xFFFFFFFF)
        -- 0x00029cb0 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00029cb4 SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x00029cb8 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00029cbc ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x00029cc0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00029cc4 BEQ
        if S.R11 == S.R0 then S.pc = 0x29d14 else S.pc = 0x29cc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29c9c] = 11

EsoDoom.AotBlocks[0x29cc8] = function(S)
        -- 0x00029cc8 LW
        S.R14 = S.mem[(S.R8 + (8))] or 0
        -- 0x00029ccc LW
        S.R12 = S.mem[(S.R8 + (0))] or 0
        -- 0x00029cd0 LW
        S.R13 = S.mem[(S.R8 + (4))] or 0
        -- 0x00029cd4 LW
        S.R15 = S.mem[(S.R8 + (12))] or 0
        -- 0x00029cd8 SW
        S.mem[(S.R9 + (100))] = S.R8
        -- 0x00029cdc SW
        S.mem[(S.R9 + (96))] = S.R14
        -- 0x00029ce0 SW
        S.mem[(S.R9 + (36))] = S.R12
        -- 0x00029ce4 SW
        S.mem[(S.R9 + (40))] = S.R13
        -- 0x00029ce8 BEQ
        if S.R15 == S.R0 then S.pc = 0x29d38 else S.pc = 0x29cec end
        return
end
EsoDoom.AotBlockInsnCounts[0x29cc8] = 9

EsoDoom.AotBlocks[0x29cec] = function(S)
        -- 0x00029cec JALR
        do local t = S.R15 + (0); S.R1 = 0x29cf0; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29cec] = 1

EsoDoom.AotBlocks[0x29cf8] = function(S)
        -- 0x00029cf8 LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x00029cfc ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00029d00 SLLI
        S.R8 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x00029d04 SUB
        S.R8 = BitAnd((S.R8 - S.R11), 0xFFFFFFFF)
        -- 0x00029d08 SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x00029d0c ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x00029d10 BNE
        if S.R11 ~= S.R0 then S.pc = 0x29cc8 else S.pc = 0x29d14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29cf8] = 7

EsoDoom.AotBlocks[0x29d14] = function(S)
        -- 0x00029d14 SW
        S.mem[(S.R9 + (100))] = S.R0
        -- 0x00029d18 JAL
        S.R1 = 0x29d1c
        S.pc = 0x29bcc
        return
end
EsoDoom.AotBlockInsnCounts[0x29d14] = 2

EsoDoom.AotBlocks[0x29d1c] = function(S)
        -- 0x00029d1c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00029d20 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00029d24 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00029d28 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x00029d2c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00029d30 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00029d34 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29d1c] = 7

EsoDoom.AotBlocks[0x29d38] = function(S)
        -- 0x00029d38 BEQ
        if S.R14 == S.R0 then S.pc = 0x29cf8 else S.pc = 0x29d3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x29d38] = 1

EsoDoom.AotBlocks[0x29d3c] = function(S)
        -- 0x00029d3c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00029d40 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00029d44 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00029d48 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x00029d4c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00029d50 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00029d54 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29d3c] = 7

EsoDoom.AotBlocks[0x29d58] = function(S)
        -- 0x00029d58 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00029d5c SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x00029d60 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x00029d64 LH
        do local a = S.R10 + (140); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R9 = h end
        -- 0x00029d68 LH
        do local a = S.R10 + (142); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R18 = h end
        -- 0x00029d6c SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00029d70 SLLI
        S.R9 = BitAnd((S.R9 * 65536), 0xFFFFFFFF)
        -- 0x00029d74 SLLI
        S.R18 = BitAnd((S.R18 * 65536), 0xFFFFFFFF)
        -- 0x00029d78 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00029d7c ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00029d80 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00029d84 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00029d88 JAL
        S.R1 = 0x29d8c
        S.pc = 0x27ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x29d58] = 13

EsoDoom.AotBlocks[0x29d8c] = function(S)
        -- 0x00029d8c BNE
        if S.R10 ~= S.R0 then S.pc = 0x29da8 else S.pc = 0x29d90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29d8c] = 1

EsoDoom.AotBlocks[0x29d90] = function(S)
        -- 0x00029d90 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00029d94 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00029d98 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00029d9c LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x00029da0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00029da4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29d90] = 6

EsoDoom.AotBlocks[0x29da8] = function(S)
        -- 0x00029da8 LW
        S.R15 = S.mem[(S.R8 + (52))] or 0
        -- 0x00029dac LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x00029db0 LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x00029db4 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00029db8 ADDI
        S.R13 = BitAnd((S.R0 + (39)), 0xFFFFFFFF)
        -- 0x00029dbc LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00029dc0 JAL
        S.R1 = 0x29dc4
        S.pc = 0x29a38
        return
end
EsoDoom.AotBlockInsnCounts[0x29da8] = 7

EsoDoom.AotBlocks[0x29dc4] = function(S)
        -- 0x00029dc4 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00029dc8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00029dcc JAL
        S.R1 = 0x29dd0
        S.pc = 0x3cc60
        return
end
EsoDoom.AotBlockInsnCounts[0x29dc4] = 3

EsoDoom.AotBlocks[0x29dd0] = function(S)
        -- 0x00029dd0 LW
        S.R15 = S.mem[(S.R10 + (0))] or 0
        -- 0x00029dd4 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00029dd8 ADDI
        S.R13 = BitAnd((S.R0 + (39)), 0xFFFFFFFF)
        -- 0x00029ddc LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00029de0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00029de4 JAL
        S.R1 = 0x29de8
        S.pc = 0x29a38
        return
end
EsoDoom.AotBlockInsnCounts[0x29dd0] = 6

EsoDoom.AotBlocks[0x29de8] = function(S)
        -- 0x00029de8 LW
        S.R15 = S.mem[(S.R8 + (92))] or 0
        -- 0x00029dec LW
        S.R13 = S.mem[(S.R8 + (88))] or 0
        -- 0x00029df0 LUI
        S.R12 = 0x80000000
        -- 0x00029df4 LW
        S.R15 = S.mem[(S.R15 + (84))] or 0
        -- 0x00029df8 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00029dfc ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00029e00 SLLI
        S.R14 = BitAnd((S.R15 * 8388608), 0xFFFFFFFF)
        -- 0x00029e04 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00029e08 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00029e0c JAL
        S.R1 = 0x29e10
        S.pc = 0x29a38
        return
end
EsoDoom.AotBlockInsnCounts[0x29de8] = 10

EsoDoom.AotBlocks[0x29e00] = function(S)
        -- 0x00029e00 SLLI
        S.R14 = BitAnd((S.R15 * 8388608), 0xFFFFFFFF)
        -- 0x00029e04 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00029e08 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00029e0c JAL
        S.R1 = 0x29e10
        S.pc = 0x29a38
        return
end
EsoDoom.AotBlockInsnCounts[0x29e00] = 4

EsoDoom.AotBlocks[0x29e10] = function(S)
        -- 0x00029e10 LW
        S.R14 = S.mem[(S.R8 + (140))] or 0
        -- 0x00029e14 LUI
        S.R15 = 0xb60b6000
        -- 0x00029e18 ADDI
        S.R15 = BitAnd((S.R15 + (183)), 0xFFFFFFFF)
        -- 0x00029e1c SW
        S.mem[(S.R10 + (140))] = S.R14
        -- 0x00029e20 LW
        S.R14 = S.mem[(S.R8 + (144))] or 0
        -- 0x00029e24 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00029e28 SW
        S.mem[(S.R10 + (144))] = S.R14
        -- 0x00029e2c LHU
        do local a = S.R8 + (148); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R14 = h end
        -- 0x00029e30 SH
        do local a = S.R10 + (148)
          local v = S.R14; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            local newv = (math.floor(old / 0x10000) * 0x10000) + (v % 0x10000)
            S.mem[a] = newv
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low8 = old % 0x100
            local high8 = math.floor(old / 0x1000000)
            local mid = v % 0x10000
            S.mem[base] = low8 + ((mid % 0x100) * 0x100)
                       + (math.floor(mid / 0x100) * 0x10000)
                       + (high8 * 0x1000000)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x10000) + ((v % 0x10000) * 0x10000)
          else
            local base1 = a - 3; local old1 = S.mem[base1] or 0
            S.mem[base1] = (old1 % 0x1000000) + ((v % 0x100) * 0x1000000)
            local base2 = a + 1; local old2 = S.mem[base2] or 0
            S.mem[base2] = (old2 - (old2 % 0x100)) + (math.floor(v / 0x100) % 0x100)
          end end
        -- 0x00029e34 LBU
        do local a = S.R8 + (145); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00029e38 LBU
        do local a = S.R8 + (144); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00029e3c SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00029e40 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00029e44 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00029e48 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00029e4c MULH
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00029e50 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00029e54 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00029e58 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 5), 0xFFFFFFFF)
        -- 0x00029e5c SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00029e60 SLLI
        S.R15 = BitAnd((S.R15 * 536870912), 0xFFFFFFFF)
        -- 0x00029e64 SW
        S.mem[(S.R10 + (32))] = S.R15
        -- 0x00029e68 LBU
        do local a = S.R8 + (148); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00029e6c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x8)
        -- 0x00029e70 BEQ
        if S.R15 == S.R0 then S.pc = 0x29e80 else S.pc = 0x29e74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29e10] = 25

EsoDoom.AotBlocks[0x29e68] = function(S)
        -- 0x00029e68 LBU
        do local a = S.R8 + (148); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00029e6c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x8)
        -- 0x00029e70 BEQ
        if S.R15 == S.R0 then S.pc = 0x29e80 else S.pc = 0x29e74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29e68] = 3

EsoDoom.AotBlocks[0x29e74] = function(S)
        -- 0x00029e74 LW
        S.R15 = S.mem[(S.R10 + (104))] or 0
        -- 0x00029e78 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x20), 0xFFFFFFFF)
        -- 0x00029e7c SW
        S.mem[(S.R10 + (104))] = S.R15
        -- 0x00029e80 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00029e84 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00029e88 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00029e8c LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00029e90 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x00029e94 ADDI
        S.R15 = BitAnd((S.R0 + (18)), 0xFFFFFFFF)
        -- 0x00029e98 SW
        S.mem[(S.R13 + (124))] = S.R15
        -- 0x00029e9c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00029ea0 JAL
        S.pc = 0x29bcc
        return
end
EsoDoom.AotBlockInsnCounts[0x29e74] = 12

EsoDoom.AotBlocks[0x29e80] = function(S)
        -- 0x00029e80 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00029e84 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00029e88 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00029e8c LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00029e90 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x00029e94 ADDI
        S.R15 = BitAnd((S.R0 + (18)), 0xFFFFFFFF)
        -- 0x00029e98 SW
        S.mem[(S.R13 + (124))] = S.R15
        -- 0x00029e9c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00029ea0 JAL
        S.pc = 0x29bcc
        return
end
EsoDoom.AotBlockInsnCounts[0x29e80] = 9

EsoDoom.AotBlocks[0x29e9c] = function(S)
        -- 0x00029e9c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00029ea0 JAL
        S.pc = 0x29bcc
        return
end
EsoDoom.AotBlockInsnCounts[0x29e9c] = 2

EsoDoom.AotBlocks[0x29ea4] = function(S)
        -- 0x00029ea4 LW
        S.R14 = S.mem[(S.R10 + (88))] or 0
        -- 0x00029ea8 ADDI
        S.R13 = BitAnd((S.R0 + (92)), 0xFFFFFFFF)
        -- 0x00029eac LUI
        S.R15 = 0x485000
        -- 0x00029eb0 MUL
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00029eb4 ADDI
        S.R15 = BitAnd((S.R15 + (-1772)), 0xFFFFFFFF)
        -- 0x00029eb8 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00029ebc SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00029ec0 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x00029ec4 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x00029ec8 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00029ecc LUI
        S.R18 = 0x488000
        -- 0x00029ed0 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00029ed4 SW
        S.mem[(S.R10 + (80))] = S.R0
        -- 0x00029ed8 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00029edc LW
        S.R15 = S.mem[(S.R15 + (48))] or 0
        -- 0x00029ee0 SW
        S.mem[(S.R10 + (76))] = S.R0
        -- 0x00029ee4 SW
        S.mem[(S.R10 + (72))] = S.R0
        -- 0x00029ee8 SLLI
        S.R8 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00029eec SUB
        S.R8 = BitAnd((S.R8 - S.R15), 0xFFFFFFFF)
        -- 0x00029ef0 ADDI
        S.R18 = BitAnd((S.R18 + (-1456)), 0xFFFFFFFF)
        -- 0x00029ef4 SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x00029ef8 ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x00029efc ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00029f00 BEQ
        if S.R15 == S.R0 then S.pc = 0x29f50 else S.pc = 0x29f04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29ea4] = 24

EsoDoom.AotBlocks[0x29f00] = function(S)
        -- 0x00029f00 BEQ
        if S.R15 == S.R0 then S.pc = 0x29f50 else S.pc = 0x29f04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29f00] = 1

EsoDoom.AotBlocks[0x29f04] = function(S)
        -- 0x00029f04 LW
        S.R14 = S.mem[(S.R8 + (8))] or 0
        -- 0x00029f08 LW
        S.R12 = S.mem[(S.R8 + (0))] or 0
        -- 0x00029f0c LW
        S.R13 = S.mem[(S.R8 + (4))] or 0
        -- 0x00029f10 LW
        S.R15 = S.mem[(S.R8 + (12))] or 0
        -- 0x00029f14 SW
        S.mem[(S.R9 + (100))] = S.R8
        -- 0x00029f18 SW
        S.mem[(S.R9 + (96))] = S.R14
        -- 0x00029f1c SW
        S.mem[(S.R9 + (36))] = S.R12
        -- 0x00029f20 SW
        S.mem[(S.R9 + (40))] = S.R13
        -- 0x00029f24 BEQ
        if S.R15 == S.R0 then S.pc = 0x29fa0 else S.pc = 0x29f28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29f04] = 9

EsoDoom.AotBlocks[0x29f28] = function(S)
        -- 0x00029f28 JALR
        do local t = S.R15 + (0); S.R1 = 0x29f2c; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29f28] = 1

EsoDoom.AotBlocks[0x29f38] = function(S)
        -- 0x00029f38 SLLI
        S.R8 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00029f3c SUB
        S.R8 = BitAnd((S.R8 - S.R15), 0xFFFFFFFF)
        -- 0x00029f40 SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x00029f44 ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x00029f48 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00029f4c BNE
        if S.R15 ~= S.R0 then S.pc = 0x29f04 else S.pc = 0x29f50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29f38] = 6

EsoDoom.AotBlocks[0x29f50] = function(S)
        -- 0x00029f50 SW
        S.mem[(S.R9 + (100))] = S.R0
        -- 0x00029f54 JAL
        S.R1 = 0x29f58
        S.pc = 0x29bcc
        return
end
EsoDoom.AotBlockInsnCounts[0x29f50] = 2

EsoDoom.AotBlocks[0x29f58] = function(S)
        -- 0x00029f58 JAL
        S.R1 = 0x29f5c
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x29f58] = 1

EsoDoom.AotBlocks[0x29f5c] = function(S)
        -- 0x00029f5c LW
        S.R15 = S.mem[(S.R9 + (96))] or 0
        -- 0x00029f60 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0x3)
        -- 0x00029f64 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00029f68 BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x29f70 else S.pc = 0x29f6c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29f5c] = 4

EsoDoom.AotBlocks[0x29f6c] = function(S)
        -- 0x00029f6c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00029f70 SW
        S.mem[(S.R9 + (96))] = S.R15
        -- 0x00029f74 LW
        S.R15 = S.mem[(S.R9 + (104))] or 0
        -- 0x00029f78 LUI
        S.R14 = 0xffff0000
        -- 0x00029f7c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00029f80 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00029f84 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00029f88 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x00029f8c SW
        S.mem[(S.R9 + (104))] = S.R15
        -- 0x00029f90 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x00029f94 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00029f98 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00029f9c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29f6c] = 13

EsoDoom.AotBlocks[0x29f70] = function(S)
        -- 0x00029f70 SW
        S.mem[(S.R9 + (96))] = S.R15
        -- 0x00029f74 LW
        S.R15 = S.mem[(S.R9 + (104))] or 0
        -- 0x00029f78 LUI
        S.R14 = 0xffff0000
        -- 0x00029f7c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00029f80 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00029f84 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00029f88 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x00029f8c SW
        S.mem[(S.R9 + (104))] = S.R15
        -- 0x00029f90 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x00029f94 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00029f98 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00029f9c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29f70] = 12

EsoDoom.AotBlocks[0x29fa0] = function(S)
        -- 0x00029fa0 BNE
        if S.R14 ~= S.R0 then S.pc = 0x29f58 else S.pc = 0x29fa4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29fa0] = 1

EsoDoom.AotBlocks[0x29fa4] = function(S)
        -- 0x00029fa4 LW
        S.R15 = S.mem[(S.R8 + (16))] or 0
        -- 0x00029fa8 JAL
        S.pc = 0x29f38
        return
end
EsoDoom.AotBlockInsnCounts[0x29fa4] = 2

EsoDoom.AotBlocks[0x29fac] = function(S)
        -- 0x00029fac LW
        S.R13 = S.mem[(S.R10 + (132))] or 0
        -- 0x00029fb0 LW
        S.R14 = S.mem[(S.R10 + (20))] or 0
        -- 0x00029fb4 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00029fb8 BEQ
        if S.R13 == S.R0 then S.pc = 0x29fc4 else S.pc = 0x29fbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x29fac] = 4

EsoDoom.AotBlocks[0x29fbc] = function(S)
        -- 0x00029fbc LW
        S.R12 = S.mem[(S.R10 + (56))] or 0
        -- 0x00029fc0 BLT
        do local a = S.R14; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2a0b0 else S.pc = 0x29fc4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29fbc] = 2

EsoDoom.AotBlocks[0x29fc4] = function(S)
        -- 0x00029fc4 LW
        S.R12 = S.mem[(S.R15 + (80))] or 0
        -- 0x00029fc8 LW
        S.R13 = S.mem[(S.R15 + (104))] or 0
        -- 0x00029fcc ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00029fd0 SW
        S.mem[(S.R15 + (20))] = S.R14
        -- 0x00029fd4 SLLI
        S.R12 = BitAnd((S.R13 * 131072), 0xFFFFFFFF)
        -- 0x00029fd8 BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x29ff0 else S.pc = 0x29fdc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29fc4] = 6

EsoDoom.AotBlocks[0x29fdc] = function(S)
        -- 0x00029fdc LW
        S.R12 = S.mem[(S.R15 + (120))] or 0
        -- 0x00029fe0 BEQ
        if S.R12 == S.R0 then S.pc = 0x29ff0 else S.pc = 0x29fe4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29fdc] = 2

EsoDoom.AotBlocks[0x29fe4] = function(S)
        -- 0x00029fe4 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R13, 21), 0xFFFFFFFF)
        -- 0x00029fe8 ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0x9)
        -- 0x00029fec BEQ
        if S.R11 == S.R0 then S.pc = 0x2a144 else S.pc = 0x29ff0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29fe4] = 3

EsoDoom.AotBlocks[0x29ff0] = function(S)
        -- 0x00029ff0 LW
        S.R12 = S.mem[(S.R15 + (56))] or 0
        -- 0x00029ff4 BLT
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2a080 else S.pc = 0x29ff8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29ff0] = 2

EsoDoom.AotBlocks[0x29ff8] = function(S)
        -- 0x00029ff8 LW
        S.R10 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x00029ffc ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0002a000 LW
        S.R14 = S.mem[(S.R15 + (80))] or 0
        -- 0x0002a004 BGEU
        if S.R11 >= S.R10 then S.pc = 0x2a0d4 else S.pc = 0x2a008 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29ff8] = 4

EsoDoom.AotBlocks[0x2a000] = function(S)
        -- 0x0002a000 LW
        S.R14 = S.mem[(S.R15 + (80))] or 0
        -- 0x0002a004 BGEU
        if S.R11 >= S.R10 then S.pc = 0x2a0d4 else S.pc = 0x2a008 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a000] = 2

EsoDoom.AotBlocks[0x2a008] = function(S)
        -- 0x0002a008 SLLI
        S.R11 = BitAnd((S.R13 * 128), 0xFFFFFFFF)
        -- 0x0002a00c BGE
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a0f0 else S.pc = 0x2a010 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a008] = 2

EsoDoom.AotBlocks[0x2a010] = function(S)
        -- 0x0002a010 SUB
        S.R11 = BitAnd((S.R0 - S.R14), 0xFFFFFFFF)
        -- 0x0002a014 SW
        S.mem[(S.R15 + (80))] = S.R11
        -- 0x0002a018 BLT
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2a25c else S.pc = 0x2a01c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a010] = 3

EsoDoom.AotBlocks[0x2a01c] = function(S)
        -- 0x0002a01c SW
        S.mem[(S.R15 + (20))] = S.R12
        -- 0x0002a020 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 12), 0xFFFFFFFF)
        -- 0x0002a024 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x11)
        -- 0x0002a028 ADDI
        S.R12 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0002a02c BEQ
        if S.R14 == S.R12 then S.pc = 0x2a248 else S.pc = 0x2a030 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a01c] = 5

EsoDoom.AotBlocks[0x2a020] = function(S)
        -- 0x0002a020 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 12), 0xFFFFFFFF)
        -- 0x0002a024 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x11)
        -- 0x0002a028 ADDI
        S.R12 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0002a02c BEQ
        if S.R14 == S.R12 then S.pc = 0x2a248 else S.pc = 0x2a030 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a020] = 4

EsoDoom.AotBlocks[0x2a030] = function(S)
        -- 0x0002a030 LW
        S.R14 = S.mem[(S.R15 + (20))] or 0
        -- 0x0002a034 LW
        S.R11 = S.mem[(S.R15 + (68))] or 0
        -- 0x0002a038 LW
        S.R12 = S.mem[(S.R15 + (60))] or 0
        -- 0x0002a03c ADD
        S.R14 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x0002a040 BGE
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a07c else S.pc = 0x2a044 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a030] = 5

EsoDoom.AotBlocks[0x2a034] = function(S)
        -- 0x0002a034 LW
        S.R11 = S.mem[(S.R15 + (68))] or 0
        -- 0x0002a038 LW
        S.R12 = S.mem[(S.R15 + (60))] or 0
        -- 0x0002a03c ADD
        S.R14 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x0002a040 BGE
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a07c else S.pc = 0x2a044 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a034] = 4

EsoDoom.AotBlocks[0x2a044] = function(S)
        -- 0x0002a044 LW
        S.R14 = S.mem[(S.R15 + (80))] or 0
        -- 0x0002a048 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a054 else S.pc = 0x2a04c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a044] = 2

EsoDoom.AotBlocks[0x2a04c] = function(S)
        -- 0x0002a04c SW
        S.mem[(S.R15 + (80))] = S.R0
        -- 0x0002a050 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002a054 SUB
        S.R12 = BitAnd((S.R12 - S.R11), 0xFFFFFFFF)
        -- 0x0002a058 SW
        S.mem[(S.R15 + (20))] = S.R12
        -- 0x0002a05c SLLI
        S.R12 = BitAnd((S.R13 * 128), 0xFFFFFFFF)
        -- 0x0002a060 BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a06c else S.pc = 0x2a064 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a04c] = 6

EsoDoom.AotBlocks[0x2a054] = function(S)
        -- 0x0002a054 SUB
        S.R12 = BitAnd((S.R12 - S.R11), 0xFFFFFFFF)
        -- 0x0002a058 SW
        S.mem[(S.R15 + (20))] = S.R12
        -- 0x0002a05c SLLI
        S.R12 = BitAnd((S.R13 * 128), 0xFFFFFFFF)
        -- 0x0002a060 BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a06c else S.pc = 0x2a064 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a054] = 4

EsoDoom.AotBlocks[0x2a064] = function(S)
        -- 0x0002a064 SUB
        S.R14 = BitAnd((S.R0 - S.R14), 0xFFFFFFFF)
        -- 0x0002a068 SW
        S.mem[(S.R15 + (80))] = S.R14
        -- 0x0002a06c SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 12), 0xFFFFFFFF)
        -- 0x0002a070 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x11)
        -- 0x0002a074 ADDI
        S.R12 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0002a078 BEQ
        if S.R14 == S.R12 then S.pc = 0x2a248 else S.pc = 0x2a07c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a064] = 6

EsoDoom.AotBlocks[0x2a06c] = function(S)
        -- 0x0002a06c SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 12), 0xFFFFFFFF)
        -- 0x0002a070 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x11)
        -- 0x0002a074 ADDI
        S.R12 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0002a078 BEQ
        if S.R14 == S.R12 then S.pc = 0x2a248 else S.pc = 0x2a07c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a06c] = 4

EsoDoom.AotBlocks[0x2a07c] = function(S)
        -- 0x0002a07c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a07c] = 1

EsoDoom.AotBlocks[0x2a080] = function(S)
        -- 0x0002a080 ANDI
        S.R12 = EsoDoom.BitAnd(S.R13, 0x200)
        -- 0x0002a084 BNE
        if S.R12 ~= S.R0 then S.pc = 0x2a034 else S.pc = 0x2a088 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a080] = 2

EsoDoom.AotBlocks[0x2a088] = function(S)
        -- 0x0002a088 LW
        S.R12 = S.mem[(S.R15 + (80))] or 0
        -- 0x0002a08c BNE
        if S.R12 ~= S.R0 then S.pc = 0x2a118 else S.pc = 0x2a090 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a088] = 2

EsoDoom.AotBlocks[0x2a090] = function(S)
        -- 0x0002a090 LW
        S.R11 = S.mem[(S.R15 + (68))] or 0
        -- 0x0002a094 LW
        S.R12 = S.mem[(S.R15 + (60))] or 0
        -- 0x0002a098 LUI
        S.R10 = 0xfffe0000
        -- 0x0002a09c ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x0002a0a0 SW
        S.mem[(S.R15 + (80))] = S.R10
        -- 0x0002a0a4 BGE
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a07c else S.pc = 0x2a0a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a090] = 6

EsoDoom.AotBlocks[0x2a0a8] = function(S)
        -- 0x0002a0a8 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002a0ac JAL
        S.pc = 0x2a054
        return
end
EsoDoom.AotBlockInsnCounts[0x2a0a8] = 2

EsoDoom.AotBlocks[0x2a0b0] = function(S)
        -- 0x0002a0b0 LW
        S.R10 = S.mem[(S.R13 + (28))] or 0
        -- 0x0002a0b4 SUB
        S.R12 = BitAnd((S.R12 - S.R14), 0xFFFFFFFF)
        -- 0x0002a0b8 LUI
        S.R11 = 0x290000
        -- 0x0002a0bc SUB
        S.R10 = BitAnd((S.R10 - S.R12), 0xFFFFFFFF)
        -- 0x0002a0c0 SUB
        S.R12 = BitAnd((S.R11 - S.R10), 0xFFFFFFFF)
        -- 0x0002a0c4 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 3), 0xFFFFFFFF)
        -- 0x0002a0c8 SW
        S.mem[(S.R13 + (28))] = S.R10
        -- 0x0002a0cc SW
        S.mem[(S.R13 + (32))] = S.R12
        -- 0x0002a0d0 JAL
        S.pc = 0x29fc4
        return
end
EsoDoom.AotBlockInsnCounts[0x2a0b0] = 9

EsoDoom.AotBlocks[0x2a0d4] = function(S)
        -- 0x0002a0d4 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2a128 else S.pc = 0x2a0d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a0d4] = 1

EsoDoom.AotBlocks[0x2a0d8] = function(S)
        -- 0x0002a0d8 SW
        S.mem[(S.R15 + (20))] = S.R12
        -- 0x0002a0dc SLLI
        S.R12 = BitAnd((S.R13 * 128), 0xFFFFFFFF)
        -- 0x0002a0e0 BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a020 else S.pc = 0x2a0e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a0d8] = 3

EsoDoom.AotBlocks[0x2a0e4] = function(S)
        -- 0x0002a0e4 SUB
        S.R14 = BitAnd((S.R0 - S.R14), 0xFFFFFFFF)
        -- 0x0002a0e8 SW
        S.mem[(S.R15 + (80))] = S.R14
        -- 0x0002a0ec JAL
        S.pc = 0x2a020
        return
end
EsoDoom.AotBlockInsnCounts[0x2a0e4] = 3

EsoDoom.AotBlocks[0x2a0f0] = function(S)
        -- 0x0002a0f0 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a01c else S.pc = 0x2a0f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a0f0] = 1

EsoDoom.AotBlocks[0x2a0f4] = function(S)
        -- 0x0002a0f4 LW
        S.R11 = S.mem[(S.R15 + (132))] or 0
        -- 0x0002a0f8 BEQ
        if S.R11 == S.R0 then S.pc = 0x2a250 else S.pc = 0x2a0fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a0f4] = 2

EsoDoom.AotBlocks[0x2a0fc] = function(S)
        -- 0x0002a0fc LUI
        S.R10 = 0xfff80000
        -- 0x0002a100 BGE
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a250 else S.pc = 0x2a104 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a0fc] = 2

EsoDoom.AotBlocks[0x2a104] = function(S)
        -- 0x0002a104 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 3), 0xFFFFFFFF)
        -- 0x0002a108 SW
        S.mem[(S.R11 + (32))] = S.R14
        -- 0x0002a10c SW
        S.mem[(S.R15 + (80))] = S.R0
        -- 0x0002a110 SW
        S.mem[(S.R15 + (20))] = S.R12
        -- 0x0002a114 JAL
        S.pc = 0x2a020
        return
end
EsoDoom.AotBlockInsnCounts[0x2a104] = 5

EsoDoom.AotBlocks[0x2a118] = function(S)
        -- 0x0002a118 LUI
        S.R11 = 0xffff0000
        -- 0x0002a11c ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x0002a120 SW
        S.mem[(S.R15 + (80))] = S.R12
        -- 0x0002a124 JAL
        S.pc = 0x2a034
        return
end
EsoDoom.AotBlockInsnCounts[0x2a118] = 4

EsoDoom.AotBlocks[0x2a128] = function(S)
        -- 0x0002a128 LW
        S.R11 = S.mem[(S.R15 + (132))] or 0
        -- 0x0002a12c BEQ
        if S.R11 == S.R0 then S.pc = 0x2a138 else S.pc = 0x2a130 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a128] = 2

EsoDoom.AotBlocks[0x2a130] = function(S)
        -- 0x0002a130 LUI
        S.R10 = 0xfff80000
        -- 0x0002a134 BLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2a264 else S.pc = 0x2a138 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a130] = 2

EsoDoom.AotBlocks[0x2a138] = function(S)
        -- 0x0002a138 SW
        S.mem[(S.R15 + (80))] = S.R0
        -- 0x0002a13c ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002a140 JAL
        S.pc = 0x2a0d8
        return
end
EsoDoom.AotBlockInsnCounts[0x2a138] = 3

EsoDoom.AotBlocks[0x2a144] = function(S)
        -- 0x0002a144 LW
        S.R13 = S.mem[(S.R12 + (16))] or 0
        -- 0x0002a148 LW
        S.R14 = S.mem[(S.R12 + (12))] or 0
        -- 0x0002a14c LW
        S.R11 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002a150 LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002a154 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0002a158 SUB
        S.R11 = BitAnd((S.R11 - S.R13), 0xFFFFFFFF)
        -- 0x0002a15c SUB
        S.R10 = BitAnd((S.R10 - S.R14), 0xFFFFFFFF)
        -- 0x0002a160 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0002a164 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0002a168 JAL
        S.R1 = 0x2a16c
        S.pc = 0x28624
        return
end
EsoDoom.AotBlockInsnCounts[0x2a144] = 10

EsoDoom.AotBlocks[0x2a16c] = function(S)
        -- 0x0002a16c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002a170 LW
        S.R12 = S.mem[(S.R15 + (120))] or 0
        -- 0x0002a174 LW
        S.R13 = S.mem[(S.R15 + (68))] or 0
        -- 0x0002a178 LW
        S.R14 = S.mem[(S.R15 + (20))] or 0
        -- 0x0002a17c LW
        S.R12 = S.mem[(S.R12 + (20))] or 0
        -- 0x0002a180 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 1), 0xFFFFFFFF)
        -- 0x0002a184 ADD
        S.R13 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x0002a188 SUB
        S.R13 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x0002a18c BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2a278 else S.pc = 0x2a190 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a16c] = 9

EsoDoom.AotBlocks[0x2a190] = function(S)
        -- 0x0002a190 BEQ
        if S.R13 == S.R0 then S.pc = 0x2a320 else S.pc = 0x2a194 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a190] = 1

EsoDoom.AotBlocks[0x2a194] = function(S)
        -- 0x0002a194 SLLI
        S.R12 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0002a198 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x0002a19c BGE
        do local a = S.R10; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a320 else S.pc = 0x2a1a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a194] = 3

EsoDoom.AotBlocks[0x2a1a0] = function(S)
        -- 0x0002a1a0 LUI
        S.R12 = 0x40000
        -- 0x0002a1a4 LW
        S.R13 = S.mem[(S.R15 + (104))] or 0
        -- 0x0002a1a8 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0002a1ac SW
        S.mem[(S.R15 + (20))] = S.R14
        -- 0x0002a1b0 LW
        S.R12 = S.mem[(S.R15 + (56))] or 0
        -- 0x0002a1b4 BLT
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2a2bc else S.pc = 0x2a1b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a1a0] = 6

EsoDoom.AotBlocks[0x2a1b0] = function(S)
        -- 0x0002a1b0 LW
        S.R12 = S.mem[(S.R15 + (56))] or 0
        -- 0x0002a1b4 BLT
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2a2bc else S.pc = 0x2a1b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a1b0] = 2

EsoDoom.AotBlocks[0x2a1b8] = function(S)
        -- 0x0002a1b8 LW
        S.R10 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x0002a1bc ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0002a1c0 LW
        S.R14 = S.mem[(S.R15 + (80))] or 0
        -- 0x0002a1c4 BGEU
        if S.R11 >= S.R10 then S.pc = 0x2a2ec else S.pc = 0x2a1c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a1b8] = 4

EsoDoom.AotBlocks[0x2a1c8] = function(S)
        -- 0x0002a1c8 SLLI
        S.R11 = BitAnd((S.R13 * 128), 0xFFFFFFFF)
        -- 0x0002a1cc BGE
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a308 else S.pc = 0x2a1d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a1c8] = 2

EsoDoom.AotBlocks[0x2a1d0] = function(S)
        -- 0x0002a1d0 SUB
        S.R11 = BitAnd((S.R0 - S.R14), 0xFFFFFFFF)
        -- 0x0002a1d4 SW
        S.mem[(S.R15 + (80))] = S.R11
        -- 0x0002a1d8 BLT
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2a298 else S.pc = 0x2a1dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a1d0] = 3

EsoDoom.AotBlocks[0x2a1dc] = function(S)
        -- 0x0002a1dc SW
        S.mem[(S.R15 + (20))] = S.R12
        -- 0x0002a1e0 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 12), 0xFFFFFFFF)
        -- 0x0002a1e4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x11)
        -- 0x0002a1e8 ADDI
        S.R12 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0002a1ec BEQ
        if S.R14 == S.R12 then S.pc = 0x2a34c else S.pc = 0x2a1f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a1dc] = 5

EsoDoom.AotBlocks[0x2a1e0] = function(S)
        -- 0x0002a1e0 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 12), 0xFFFFFFFF)
        -- 0x0002a1e4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x11)
        -- 0x0002a1e8 ADDI
        S.R12 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0002a1ec BEQ
        if S.R14 == S.R12 then S.pc = 0x2a34c else S.pc = 0x2a1f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a1e0] = 4

EsoDoom.AotBlocks[0x2a1f0] = function(S)
        -- 0x0002a1f0 LW
        S.R14 = S.mem[(S.R15 + (20))] or 0
        -- 0x0002a1f4 LW
        S.R11 = S.mem[(S.R15 + (68))] or 0
        -- 0x0002a1f8 LW
        S.R12 = S.mem[(S.R15 + (60))] or 0
        -- 0x0002a1fc ADD
        S.R14 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x0002a200 BGE
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a23c else S.pc = 0x2a204 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a1f0] = 5

EsoDoom.AotBlocks[0x2a1f4] = function(S)
        -- 0x0002a1f4 LW
        S.R11 = S.mem[(S.R15 + (68))] or 0
        -- 0x0002a1f8 LW
        S.R12 = S.mem[(S.R15 + (60))] or 0
        -- 0x0002a1fc ADD
        S.R14 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x0002a200 BGE
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a23c else S.pc = 0x2a204 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a1f4] = 4

EsoDoom.AotBlocks[0x2a204] = function(S)
        -- 0x0002a204 LW
        S.R14 = S.mem[(S.R15 + (80))] or 0
        -- 0x0002a208 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a214 else S.pc = 0x2a20c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a204] = 2

EsoDoom.AotBlocks[0x2a20c] = function(S)
        -- 0x0002a20c SW
        S.mem[(S.R15 + (80))] = S.R0
        -- 0x0002a210 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002a214 SUB
        S.R12 = BitAnd((S.R12 - S.R11), 0xFFFFFFFF)
        -- 0x0002a218 SW
        S.mem[(S.R15 + (20))] = S.R12
        -- 0x0002a21c SLLI
        S.R12 = BitAnd((S.R13 * 128), 0xFFFFFFFF)
        -- 0x0002a220 BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a22c else S.pc = 0x2a224 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a20c] = 6

EsoDoom.AotBlocks[0x2a214] = function(S)
        -- 0x0002a214 SUB
        S.R12 = BitAnd((S.R12 - S.R11), 0xFFFFFFFF)
        -- 0x0002a218 SW
        S.mem[(S.R15 + (20))] = S.R12
        -- 0x0002a21c SLLI
        S.R12 = BitAnd((S.R13 * 128), 0xFFFFFFFF)
        -- 0x0002a220 BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a22c else S.pc = 0x2a224 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a214] = 4

EsoDoom.AotBlocks[0x2a224] = function(S)
        -- 0x0002a224 SUB
        S.R14 = BitAnd((S.R0 - S.R14), 0xFFFFFFFF)
        -- 0x0002a228 SW
        S.mem[(S.R15 + (80))] = S.R14
        -- 0x0002a22c SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 12), 0xFFFFFFFF)
        -- 0x0002a230 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x11)
        -- 0x0002a234 ADDI
        S.R12 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0002a238 BEQ
        if S.R14 == S.R12 then S.pc = 0x2a34c else S.pc = 0x2a23c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a224] = 6

EsoDoom.AotBlocks[0x2a22c] = function(S)
        -- 0x0002a22c SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 12), 0xFFFFFFFF)
        -- 0x0002a230 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x11)
        -- 0x0002a234 ADDI
        S.R12 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0002a238 BEQ
        if S.R14 == S.R12 then S.pc = 0x2a34c else S.pc = 0x2a23c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a22c] = 4

EsoDoom.AotBlocks[0x2a23c] = function(S)
        -- 0x0002a23c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002a240 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002a244 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a23c] = 3

EsoDoom.AotBlocks[0x2a248] = function(S)
        -- 0x0002a248 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002a24c JAL
        S.pc = 0x29ea4
        return
end
EsoDoom.AotBlockInsnCounts[0x2a248] = 2

EsoDoom.AotBlocks[0x2a250] = function(S)
        -- 0x0002a250 SW
        S.mem[(S.R15 + (80))] = S.R0
        -- 0x0002a254 SW
        S.mem[(S.R15 + (20))] = S.R12
        -- 0x0002a258 JAL
        S.pc = 0x2a020
        return
end
EsoDoom.AotBlockInsnCounts[0x2a250] = 3

EsoDoom.AotBlocks[0x2a25c] = function(S)
        -- 0x0002a25c ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002a260 JAL
        S.pc = 0x2a0f4
        return
end
EsoDoom.AotBlockInsnCounts[0x2a25c] = 2

EsoDoom.AotBlocks[0x2a264] = function(S)
        -- 0x0002a264 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 3), 0xFFFFFFFF)
        -- 0x0002a268 SW
        S.mem[(S.R11 + (32))] = S.R14
        -- 0x0002a26c SW
        S.mem[(S.R15 + (80))] = S.R0
        -- 0x0002a270 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002a274 JAL
        S.pc = 0x2a0d8
        return
end
EsoDoom.AotBlockInsnCounts[0x2a264] = 5

EsoDoom.AotBlocks[0x2a278] = function(S)
        -- 0x0002a278 SLLI
        S.R12 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0002a27c SUB
        S.R12 = BitAnd((S.R13 - S.R12), 0xFFFFFFFF)
        -- 0x0002a280 LW
        S.R13 = S.mem[(S.R15 + (104))] or 0
        -- 0x0002a284 BGE
        do local a = S.R10; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a1b0 else S.pc = 0x2a288 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a278] = 4

EsoDoom.AotBlocks[0x2a288] = function(S)
        -- 0x0002a288 LUI
        S.R12 = 0xfffc0000
        -- 0x0002a28c ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0002a290 SW
        S.mem[(S.R15 + (20))] = S.R14
        -- 0x0002a294 JAL
        S.pc = 0x2a1b0
        return
end
EsoDoom.AotBlockInsnCounts[0x2a288] = 4

EsoDoom.AotBlocks[0x2a298] = function(S)
        -- 0x0002a298 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002a29c LW
        S.R11 = S.mem[(S.R15 + (132))] or 0
        -- 0x0002a2a0 BEQ
        if S.R11 == S.R0 then S.pc = 0x2a2b4 else S.pc = 0x2a2a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a298] = 3

EsoDoom.AotBlocks[0x2a29c] = function(S)
        -- 0x0002a29c LW
        S.R11 = S.mem[(S.R15 + (132))] or 0
        -- 0x0002a2a0 BEQ
        if S.R11 == S.R0 then S.pc = 0x2a2b4 else S.pc = 0x2a2a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a29c] = 2

EsoDoom.AotBlocks[0x2a2a4] = function(S)
        -- 0x0002a2a4 LUI
        S.R10 = 0xfff80000
        -- 0x0002a2a8 BGE
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a2b4 else S.pc = 0x2a2ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a2a4] = 2

EsoDoom.AotBlocks[0x2a2ac] = function(S)
        -- 0x0002a2ac SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 3), 0xFFFFFFFF)
        -- 0x0002a2b0 SW
        S.mem[(S.R11 + (32))] = S.R14
        -- 0x0002a2b4 SW
        S.mem[(S.R15 + (80))] = S.R0
        -- 0x0002a2b8 JAL
        S.pc = 0x2a1dc
        return
end
EsoDoom.AotBlockInsnCounts[0x2a2ac] = 4

EsoDoom.AotBlocks[0x2a2b4] = function(S)
        -- 0x0002a2b4 SW
        S.mem[(S.R15 + (80))] = S.R0
        -- 0x0002a2b8 JAL
        S.pc = 0x2a1dc
        return
end
EsoDoom.AotBlockInsnCounts[0x2a2b4] = 2

EsoDoom.AotBlocks[0x2a2bc] = function(S)
        -- 0x0002a2bc ANDI
        S.R12 = EsoDoom.BitAnd(S.R13, 0x200)
        -- 0x0002a2c0 BNE
        if S.R12 ~= S.R0 then S.pc = 0x2a1f4 else S.pc = 0x2a2c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a2bc] = 2

EsoDoom.AotBlocks[0x2a2c4] = function(S)
        -- 0x0002a2c4 LW
        S.R12 = S.mem[(S.R15 + (80))] or 0
        -- 0x0002a2c8 BNE
        if S.R12 ~= S.R0 then S.pc = 0x2a310 else S.pc = 0x2a2cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a2c4] = 2

EsoDoom.AotBlocks[0x2a2cc] = function(S)
        -- 0x0002a2cc LW
        S.R11 = S.mem[(S.R15 + (68))] or 0
        -- 0x0002a2d0 LW
        S.R12 = S.mem[(S.R15 + (60))] or 0
        -- 0x0002a2d4 LUI
        S.R10 = 0xfffe0000
        -- 0x0002a2d8 ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x0002a2dc SW
        S.mem[(S.R15 + (80))] = S.R10
        -- 0x0002a2e0 BGE
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a23c else S.pc = 0x2a2e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a2cc] = 6

EsoDoom.AotBlocks[0x2a2e4] = function(S)
        -- 0x0002a2e4 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002a2e8 JAL
        S.pc = 0x2a214
        return
end
EsoDoom.AotBlockInsnCounts[0x2a2e4] = 2

EsoDoom.AotBlocks[0x2a2ec] = function(S)
        -- 0x0002a2ec BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2a328 else S.pc = 0x2a2f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a2ec] = 1

EsoDoom.AotBlocks[0x2a2f0] = function(S)
        -- 0x0002a2f0 SW
        S.mem[(S.R15 + (20))] = S.R12
        -- 0x0002a2f4 SLLI
        S.R12 = BitAnd((S.R13 * 128), 0xFFFFFFFF)
        -- 0x0002a2f8 BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a1e0 else S.pc = 0x2a2fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a2f0] = 3

EsoDoom.AotBlocks[0x2a2fc] = function(S)
        -- 0x0002a2fc SUB
        S.R14 = BitAnd((S.R0 - S.R14), 0xFFFFFFFF)
        -- 0x0002a300 SW
        S.mem[(S.R15 + (80))] = S.R14
        -- 0x0002a304 JAL
        S.pc = 0x2a1e0
        return
end
EsoDoom.AotBlockInsnCounts[0x2a2fc] = 3

EsoDoom.AotBlocks[0x2a308] = function(S)
        -- 0x0002a308 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a1dc else S.pc = 0x2a30c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a308] = 1

EsoDoom.AotBlocks[0x2a30c] = function(S)
        -- 0x0002a30c JAL
        S.pc = 0x2a29c
        return
end
EsoDoom.AotBlockInsnCounts[0x2a30c] = 1

EsoDoom.AotBlocks[0x2a310] = function(S)
        -- 0x0002a310 LUI
        S.R11 = 0xffff0000
        -- 0x0002a314 ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x0002a318 SW
        S.mem[(S.R15 + (80))] = S.R12
        -- 0x0002a31c JAL
        S.pc = 0x2a1f4
        return
end
EsoDoom.AotBlockInsnCounts[0x2a310] = 4

EsoDoom.AotBlocks[0x2a320] = function(S)
        -- 0x0002a320 LW
        S.R13 = S.mem[(S.R15 + (104))] or 0
        -- 0x0002a324 JAL
        S.pc = 0x2a1b0
        return
end
EsoDoom.AotBlockInsnCounts[0x2a320] = 2

EsoDoom.AotBlocks[0x2a328] = function(S)
        -- 0x0002a328 LW
        S.R11 = S.mem[(S.R15 + (132))] or 0
        -- 0x0002a32c BEQ
        if S.R11 == S.R0 then S.pc = 0x2a35c else S.pc = 0x2a330 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a328] = 2

EsoDoom.AotBlocks[0x2a330] = function(S)
        -- 0x0002a330 LUI
        S.R10 = 0xfff80000
        -- 0x0002a334 BGE
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a35c else S.pc = 0x2a338 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a330] = 2

EsoDoom.AotBlocks[0x2a338] = function(S)
        -- 0x0002a338 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 3), 0xFFFFFFFF)
        -- 0x0002a33c SW
        S.mem[(S.R11 + (32))] = S.R14
        -- 0x0002a340 SW
        S.mem[(S.R15 + (80))] = S.R0
        -- 0x0002a344 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002a348 JAL
        S.pc = 0x2a2f0
        return
end
EsoDoom.AotBlockInsnCounts[0x2a338] = 5

EsoDoom.AotBlocks[0x2a34c] = function(S)
        -- 0x0002a34c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002a350 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002a354 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002a358 JAL
        S.pc = 0x29ea4
        return
end
EsoDoom.AotBlockInsnCounts[0x2a34c] = 4

EsoDoom.AotBlocks[0x2a35c] = function(S)
        -- 0x0002a35c SW
        S.mem[(S.R15 + (80))] = S.R0
        -- 0x0002a360 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002a364 JAL
        S.pc = 0x2a2f0
        return
end
EsoDoom.AotBlockInsnCounts[0x2a35c] = 3

EsoDoom.AotBlocks[0x2a368] = function(S)
        -- 0x0002a368 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0002a36c SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0002a370 LW
        S.R18 = S.mem[(S.R10 + (72))] or 0
        -- 0x0002a374 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0002a378 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0002a37c SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0002a380 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x0002a384 LW
        S.R19 = S.mem[(S.R10 + (76))] or 0
        -- 0x0002a388 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002a38c BNE
        if S.R18 ~= S.R0 then S.pc = 0x2a4e4 else S.pc = 0x2a390 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a368] = 10

EsoDoom.AotBlocks[0x2a390] = function(S)
        -- 0x0002a390 BEQ
        if S.R19 == S.R0 then S.pc = 0x2a6cc else S.pc = 0x2a394 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a390] = 1

EsoDoom.AotBlocks[0x2a394] = function(S)
        -- 0x0002a394 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0002a398 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0002a39c SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x0002a3a0 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x0002a3a4 LUI
        S.R15 = 0x1e0000
        -- 0x0002a3a8 LW
        S.R23 = S.mem[(S.R10 + (132))] or 0
        -- 0x0002a3ac BGE
        do local a = S.R15; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a510 else S.pc = 0x2a3b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a394] = 7

EsoDoom.AotBlocks[0x2a3b0] = function(S)
        -- 0x0002a3b0 SW
        S.mem[(S.R9 + (76))] = S.R15
        -- 0x0002a3b4 ADDI
        S.R19 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002a3b8 LUI
        S.R22 = 0x485000
        -- 0x0002a3bc LUI
        S.R21 = 0x488000
        -- 0x0002a3c0 ADDI
        S.R22 = BitAnd((S.R22 + (-1772)), 0xFFFFFFFF)
        -- 0x0002a3c4 ADDI
        S.R21 = BitAnd((S.R21 + (-1456)), 0xFFFFFFFF)
        -- 0x0002a3c8 LUI
        S.R20 = 0xf0000
        -- 0x0002a3cc LW
        S.R11 = S.mem[(S.R9 + (12))] or 0
        -- 0x0002a3d0 LW
        S.R12 = S.mem[(S.R9 + (16))] or 0
        -- 0x0002a3d4 BLT
        do local a = S.R20; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2a3dc else S.pc = 0x2a3d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a3b0] = 10

EsoDoom.AotBlocks[0x2a3b8] = function(S)
        -- 0x0002a3b8 LUI
        S.R22 = 0x485000
        -- 0x0002a3bc LUI
        S.R21 = 0x488000
        -- 0x0002a3c0 ADDI
        S.R22 = BitAnd((S.R22 + (-1772)), 0xFFFFFFFF)
        -- 0x0002a3c4 ADDI
        S.R21 = BitAnd((S.R21 + (-1456)), 0xFFFFFFFF)
        -- 0x0002a3c8 LUI
        S.R20 = 0xf0000
        -- 0x0002a3cc LW
        S.R11 = S.mem[(S.R9 + (12))] or 0
        -- 0x0002a3d0 LW
        S.R12 = S.mem[(S.R9 + (16))] or 0
        -- 0x0002a3d4 BLT
        do local a = S.R20; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2a3dc else S.pc = 0x2a3d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a3b8] = 8

EsoDoom.AotBlocks[0x2a3cc] = function(S)
        -- 0x0002a3cc LW
        S.R11 = S.mem[(S.R9 + (12))] or 0
        -- 0x0002a3d0 LW
        S.R12 = S.mem[(S.R9 + (16))] or 0
        -- 0x0002a3d4 BLT
        do local a = S.R20; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2a3dc else S.pc = 0x2a3d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a3cc] = 3

EsoDoom.AotBlocks[0x2a3d8] = function(S)
        -- 0x0002a3d8 BGE
        do local a = S.R20; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a618 else S.pc = 0x2a3dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a3d8] = 1

EsoDoom.AotBlocks[0x2a3dc] = function(S)
        -- 0x0002a3dc SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R18, 31), 0xFFFFFFFF)
        -- 0x0002a3e0 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R19, 31), 0xFFFFFFFF)
        -- 0x0002a3e4 ADD
        S.R14 = BitAnd((S.R14 + S.R18), 0xFFFFFFFF)
        -- 0x0002a3e8 ADD
        S.R15 = BitAnd((S.R15 + S.R19), 0xFFFFFFFF)
        -- 0x0002a3ec SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 1), 0xFFFFFFFF)
        -- 0x0002a3f0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x0002a3f4 ADD
        S.R11 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x0002a3f8 ADD
        S.R12 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0002a3fc ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002a400 SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 1), 0xFFFFFFFF)
        -- 0x0002a404 SRAI
        S.R19 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 1), 0xFFFFFFFF)
        -- 0x0002a408 JAL
        S.R1 = 0x2a40c
        S.pc = 0x27e4c
        return
end
EsoDoom.AotBlockInsnCounts[0x2a3dc] = 12

EsoDoom.AotBlocks[0x2a40c] = function(S)
        -- 0x0002a40c BNE
        if S.R10 ~= S.R0 then S.pc = 0x2a420 else S.pc = 0x2a410 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a40c] = 1

EsoDoom.AotBlocks[0x2a410] = function(S)
        -- 0x0002a410 LW
        S.R15 = S.mem[(S.R9 + (132))] or 0
        -- 0x0002a414 BEQ
        if S.R15 == S.R0 then S.pc = 0x2a524 else S.pc = 0x2a418 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a410] = 2

EsoDoom.AotBlocks[0x2a418] = function(S)
        -- 0x0002a418 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002a41c JAL
        S.R1 = 0x2a420
        S.pc = 0x28014
        return
end
EsoDoom.AotBlockInsnCounts[0x2a418] = 2

EsoDoom.AotBlocks[0x2a420] = function(S)
        -- 0x0002a420 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R18, S.R19), 0xFFFFFFFF)
        -- 0x0002a424 BNE
        if S.R15 ~= S.R0 then S.pc = 0x2a3cc else S.pc = 0x2a428 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a420] = 2

EsoDoom.AotBlocks[0x2a428] = function(S)
        -- 0x0002a428 BEQ
        if S.R23 == S.R0 then S.pc = 0x2a438 else S.pc = 0x2a42c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a428] = 1

EsoDoom.AotBlocks[0x2a42c] = function(S)
        -- 0x0002a42c LW
        S.R15 = S.mem[(S.R23 + (204))] or 0
        -- 0x0002a430 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x0002a434 BNE
        if S.R15 ~= S.R0 then S.pc = 0x2a698 else S.pc = 0x2a438 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a42c] = 3

EsoDoom.AotBlocks[0x2a438] = function(S)
        -- 0x0002a438 LW
        S.R15 = S.mem[(S.R9 + (104))] or 0
        -- 0x0002a43c SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0002a440 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x101)
        -- 0x0002a444 BNE
        if S.R14 ~= S.R0 then S.pc = 0x2a66c else S.pc = 0x2a448 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a438] = 4

EsoDoom.AotBlocks[0x2a448] = function(S)
        -- 0x0002a448 LW
        S.R14 = S.mem[(S.R9 + (56))] or 0
        -- 0x0002a44c LW
        S.R13 = S.mem[(S.R9 + (20))] or 0
        -- 0x0002a450 BLT
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2a66c else S.pc = 0x2a454 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a448] = 3

EsoDoom.AotBlocks[0x2a454] = function(S)
        -- 0x0002a454 SLLI
        S.R13 = BitAnd((S.R15 * 2048), 0xFFFFFFFF)
        -- 0x0002a458 LW
        S.R10 = S.mem[(S.R9 + (72))] or 0
        -- 0x0002a45c BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2a64c else S.pc = 0x2a460 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a454] = 3

EsoDoom.AotBlocks[0x2a460] = function(S)
        -- 0x0002a460 LUI
        S.R14 = 0x1000
        -- 0x0002a464 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0002a468 LUI
        S.R15 = 0x2000
        -- 0x0002a46c ADD
        S.R13 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0002a470 ADDI
        S.R15 = BitAnd((S.R15 + (-2)), 0xFFFFFFFF)
        -- 0x0002a474 BLTU
        if S.R15 < S.R13 then S.pc = 0x2a75c else S.pc = 0x2a478 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a460] = 6

EsoDoom.AotBlocks[0x2a478] = function(S)
        -- 0x0002a478 LW
        S.R13 = S.mem[(S.R9 + (76))] or 0
        -- 0x0002a47c ADD
        S.R14 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0002a480 BLTU
        if S.R15 < S.R14 then S.pc = 0x2a75c else S.pc = 0x2a484 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a478] = 3

EsoDoom.AotBlocks[0x2a484] = function(S)
        -- 0x0002a484 BEQ
        if S.R23 == S.R0 then S.pc = 0x2a4c8 else S.pc = 0x2a488 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a484] = 1

EsoDoom.AotBlocks[0x2a488] = function(S)
        -- 0x0002a488 LB
        do local a = S.R23 + (8); local m = a % 4
          local v = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256
          if v >= 0x80 then v = v + 0xFFFFFF00 end
          S.R15 = v end
        -- 0x0002a48c BNE
        if S.R15 ~= S.R0 then S.pc = 0x2a75c else S.pc = 0x2a490 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a488] = 2

EsoDoom.AotBlocks[0x2a490] = function(S)
        -- 0x0002a490 LB
        do local a = S.R23 + (9); local m = a % 4
          local v = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256
          if v >= 0x80 then v = v + 0xFFFFFF00 end
          S.R15 = v end
        -- 0x0002a494 BNE
        if S.R15 ~= S.R0 then S.pc = 0x2a75c else S.pc = 0x2a498 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a490] = 2

EsoDoom.AotBlocks[0x2a498] = function(S)
        -- 0x0002a498 LW
        S.R8 = S.mem[(S.R23 + (0))] or 0
        -- 0x0002a49c LUI
        S.R20 = 0x488000
        -- 0x0002a4a0 ADDI
        S.R20 = BitAnd((S.R20 + (-1456)), 0xFFFFFFFF)
        -- 0x0002a4a4 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x0002a4a8 LUI
        S.R14 = 0xb6db7000
        -- 0x0002a4ac ADDI
        S.R14 = BitAnd((S.R14 + (-585)), 0xFFFFFFFF)
        -- 0x0002a4b0 SUB
        S.R15 = BitAnd((S.R15 - S.R20), 0xFFFFFFFF)
        -- 0x0002a4b4 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x0002a4b8 MUL
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0002a4bc ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0002a4c0 ADDI
        S.R15 = BitAnd((S.R15 + (-150)), 0xFFFFFFFF)
        -- 0x0002a4c4 BGEU
        if S.R14 >= S.R15 then S.pc = 0x2a814 else S.pc = 0x2a4c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a498] = 12

EsoDoom.AotBlocks[0x2a4c8] = function(S)
        -- 0x0002a4c8 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002a4cc LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002a4d0 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002a4d4 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002a4d8 SW
        S.mem[(S.R9 + (72))] = S.R0
        -- 0x0002a4dc SW
        S.mem[(S.R9 + (76))] = S.R0
        -- 0x0002a4e0 JAL
        S.pc = 0x2a67c
        return
end
EsoDoom.AotBlockInsnCounts[0x2a4c8] = 7

EsoDoom.AotBlocks[0x2a4e4] = function(S)
        -- 0x0002a4e4 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0002a4e8 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0002a4ec SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x0002a4f0 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x0002a4f4 LUI
        S.R15 = 0x1e0000
        -- 0x0002a4f8 LW
        S.R23 = S.mem[(S.R10 + (132))] or 0
        -- 0x0002a4fc BGE
        do local a = S.R15; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a750 else S.pc = 0x2a500 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a4e4] = 7

EsoDoom.AotBlocks[0x2a500] = function(S)
        -- 0x0002a500 SW
        S.mem[(S.R9 + (72))] = S.R15
        -- 0x0002a504 ADDI
        S.R18 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002a508 LUI
        S.R15 = 0x1e0000
        -- 0x0002a50c BLT
        do local a = S.R15; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2a3b0 else S.pc = 0x2a510 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a500] = 4

EsoDoom.AotBlocks[0x2a508] = function(S)
        -- 0x0002a508 LUI
        S.R15 = 0x1e0000
        -- 0x0002a50c BLT
        do local a = S.R15; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2a3b0 else S.pc = 0x2a510 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a508] = 2

EsoDoom.AotBlocks[0x2a510] = function(S)
        -- 0x0002a510 LUI
        S.R15 = 0xffe20000
        -- 0x0002a514 BGE
        do local a = S.R19; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a3b8 else S.pc = 0x2a518 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a510] = 2

EsoDoom.AotBlocks[0x2a518] = function(S)
        -- 0x0002a518 JAL
        S.pc = 0x2a3b0
        return
end
EsoDoom.AotBlockInsnCounts[0x2a518] = 1

EsoDoom.AotBlocks[0x2a51c] = function(S)
        -- 0x0002a51c ADDI
        S.R19 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002a520 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002a524 LW
        S.R15 = S.mem[(S.R9 + (104))] or 0
        -- 0x0002a528 SLLI
        S.R14 = BitAnd((S.R15 * 32768), 0xFFFFFFFF)
        -- 0x0002a52c BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a640 else S.pc = 0x2a530 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a51c] = 5

EsoDoom.AotBlocks[0x2a524] = function(S)
        -- 0x0002a524 LW
        S.R15 = S.mem[(S.R9 + (104))] or 0
        -- 0x0002a528 SLLI
        S.R14 = BitAnd((S.R15 * 32768), 0xFFFFFFFF)
        -- 0x0002a52c BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a640 else S.pc = 0x2a530 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a524] = 3

EsoDoom.AotBlocks[0x2a530] = function(S)
        -- 0x0002a530 LW
        S.R15 = S.mem[(S.R3 + (-360))] or 0
        -- 0x0002a534 BEQ
        if S.R15 == S.R0 then S.pc = 0x2a54c else S.pc = 0x2a538 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a530] = 2

EsoDoom.AotBlocks[0x2a538] = function(S)
        -- 0x0002a538 LW
        S.R15 = S.mem[(S.R15 + (52))] or 0
        -- 0x0002a53c BEQ
        if S.R15 == S.R0 then S.pc = 0x2a54c else S.pc = 0x2a540 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a538] = 2

EsoDoom.AotBlocks[0x2a540] = function(S)
        -- 0x0002a540 LH
        do local a = S.R15 + (10); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R14 = h end
        -- 0x0002a544 LW
        S.R15 = S.mem[(S.R3 + (400))] or 0
        -- 0x0002a548 BEQ
        if S.R14 == S.R15 then S.pc = 0x2a7b8 else S.pc = 0x2a54c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a540] = 3

EsoDoom.AotBlocks[0x2a54c] = function(S)
        -- 0x0002a54c LW
        S.R15 = S.mem[(S.R9 + (88))] or 0
        -- 0x0002a550 ADDI
        S.R14 = BitAnd((S.R0 + (92)), 0xFFFFFFFF)
        -- 0x0002a554 SW
        S.mem[(S.R9 + (80))] = S.R0
        -- 0x0002a558 MUL
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0002a55c SW
        S.mem[(S.R9 + (76))] = S.R0
        -- 0x0002a560 SW
        S.mem[(S.R9 + (72))] = S.R0
        -- 0x0002a564 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002a568 ADD
        S.R15 = BitAnd((S.R22 + S.R15), 0xFFFFFFFF)
        -- 0x0002a56c LW
        S.R15 = S.mem[(S.R15 + (48))] or 0
        -- 0x0002a570 SLLI
        S.R8 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0002a574 SUB
        S.R8 = BitAnd((S.R8 - S.R15), 0xFFFFFFFF)
        -- 0x0002a578 SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x0002a57c ADD
        S.R8 = BitAnd((S.R8 + S.R21), 0xFFFFFFFF)
        -- 0x0002a580 BEQ
        if S.R15 == S.R0 then S.pc = 0x2a5d0 else S.pc = 0x2a584 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a54c] = 14

EsoDoom.AotBlocks[0x2a584] = function(S)
        -- 0x0002a584 LW
        S.R14 = S.mem[(S.R8 + (8))] or 0
        -- 0x0002a588 LW
        S.R12 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002a58c LW
        S.R13 = S.mem[(S.R8 + (4))] or 0
        -- 0x0002a590 LW
        S.R15 = S.mem[(S.R8 + (12))] or 0
        -- 0x0002a594 SW
        S.mem[(S.R9 + (100))] = S.R8
        -- 0x0002a598 SW
        S.mem[(S.R9 + (96))] = S.R14
        -- 0x0002a59c SW
        S.mem[(S.R9 + (36))] = S.R12
        -- 0x0002a5a0 SW
        S.mem[(S.R9 + (40))] = S.R13
        -- 0x0002a5a4 BEQ
        if S.R15 == S.R0 then S.pc = 0x2a60c else S.pc = 0x2a5a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a584] = 9

EsoDoom.AotBlocks[0x2a5a8] = function(S)
        -- 0x0002a5a8 JALR
        do local t = S.R15 + (0); S.R1 = 0x2a5ac; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a5a8] = 1

EsoDoom.AotBlocks[0x2a5b8] = function(S)
        -- 0x0002a5b8 SLLI
        S.R8 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0002a5bc SUB
        S.R8 = BitAnd((S.R8 - S.R15), 0xFFFFFFFF)
        -- 0x0002a5c0 SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x0002a5c4 ADD
        S.R8 = BitAnd((S.R8 + S.R21), 0xFFFFFFFF)
        -- 0x0002a5c8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002a5cc BNE
        if S.R15 ~= S.R0 then S.pc = 0x2a584 else S.pc = 0x2a5d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a5b8] = 6

EsoDoom.AotBlocks[0x2a5d0] = function(S)
        -- 0x0002a5d0 SW
        S.mem[(S.R9 + (100))] = S.R0
        -- 0x0002a5d4 JAL
        S.R1 = 0x2a5d8
        S.pc = 0x29bcc
        return
end
EsoDoom.AotBlockInsnCounts[0x2a5d0] = 2

EsoDoom.AotBlocks[0x2a5d8] = function(S)
        -- 0x0002a5d8 JAL
        S.R1 = 0x2a5dc
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2a5d8] = 1

EsoDoom.AotBlocks[0x2a5dc] = function(S)
        -- 0x0002a5dc LW
        S.R15 = S.mem[(S.R9 + (96))] or 0
        -- 0x0002a5e0 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0x3)
        -- 0x0002a5e4 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0002a5e8 BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2a5f0 else S.pc = 0x2a5ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a5dc] = 4

EsoDoom.AotBlocks[0x2a5ec] = function(S)
        -- 0x0002a5ec ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002a5f0 SW
        S.mem[(S.R9 + (96))] = S.R15
        -- 0x0002a5f4 LW
        S.R15 = S.mem[(S.R9 + (104))] or 0
        -- 0x0002a5f8 LUI
        S.R14 = 0xffff0000
        -- 0x0002a5fc ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0002a600 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x0002a604 SW
        S.mem[(S.R9 + (104))] = S.R15
        -- 0x0002a608 JAL
        S.pc = 0x2a420
        return
end
EsoDoom.AotBlockInsnCounts[0x2a5ec] = 8

EsoDoom.AotBlocks[0x2a5f0] = function(S)
        -- 0x0002a5f0 SW
        S.mem[(S.R9 + (96))] = S.R15
        -- 0x0002a5f4 LW
        S.R15 = S.mem[(S.R9 + (104))] or 0
        -- 0x0002a5f8 LUI
        S.R14 = 0xffff0000
        -- 0x0002a5fc ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0002a600 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x0002a604 SW
        S.mem[(S.R9 + (104))] = S.R15
        -- 0x0002a608 JAL
        S.pc = 0x2a420
        return
end
EsoDoom.AotBlockInsnCounts[0x2a5f0] = 7

EsoDoom.AotBlocks[0x2a60c] = function(S)
        -- 0x0002a60c BNE
        if S.R14 ~= S.R0 then S.pc = 0x2a5d8 else S.pc = 0x2a610 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a60c] = 1

EsoDoom.AotBlocks[0x2a610] = function(S)
        -- 0x0002a610 LW
        S.R15 = S.mem[(S.R8 + (16))] or 0
        -- 0x0002a614 JAL
        S.pc = 0x2a5b8
        return
end
EsoDoom.AotBlockInsnCounts[0x2a610] = 2

EsoDoom.AotBlocks[0x2a618] = function(S)
        -- 0x0002a618 ADD
        S.R12 = BitAnd((S.R19 + S.R12), 0xFFFFFFFF)
        -- 0x0002a61c ADD
        S.R11 = BitAnd((S.R18 + S.R11), 0xFFFFFFFF)
        -- 0x0002a620 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002a624 JAL
        S.R1 = 0x2a628
        S.pc = 0x27e4c
        return
end
EsoDoom.AotBlockInsnCounts[0x2a618] = 4

EsoDoom.AotBlocks[0x2a628] = function(S)
        -- 0x0002a628 BNE
        if S.R10 ~= S.R0 then S.pc = 0x2a428 else S.pc = 0x2a62c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a628] = 1

EsoDoom.AotBlocks[0x2a62c] = function(S)
        -- 0x0002a62c LW
        S.R15 = S.mem[(S.R9 + (132))] or 0
        -- 0x0002a630 BEQ
        if S.R15 == S.R0 then S.pc = 0x2a51c else S.pc = 0x2a634 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a62c] = 2

EsoDoom.AotBlocks[0x2a634] = function(S)
        -- 0x0002a634 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002a638 JAL
        S.R1 = 0x2a63c
        S.pc = 0x28014
        return
end
EsoDoom.AotBlockInsnCounts[0x2a634] = 2

EsoDoom.AotBlocks[0x2a63c] = function(S)
        -- 0x0002a63c JAL
        S.pc = 0x2a428
        return
end
EsoDoom.AotBlockInsnCounts[0x2a63c] = 1

EsoDoom.AotBlocks[0x2a640] = function(S)
        -- 0x0002a640 SW
        S.mem[(S.R9 + (76))] = S.R0
        -- 0x0002a644 SW
        S.mem[(S.R9 + (72))] = S.R0
        -- 0x0002a648 JAL
        S.pc = 0x2a420
        return
end
EsoDoom.AotBlockInsnCounts[0x2a640] = 3

EsoDoom.AotBlocks[0x2a64c] = function(S)
        -- 0x0002a64c LUI
        S.R13 = 0x4000
        -- 0x0002a650 ADD
        S.R12 = BitAnd((S.R10 + S.R13), 0xFFFFFFFF)
        -- 0x0002a654 LUI
        S.R15 = 0x8000
        -- 0x0002a658 BGEU
        if S.R15 >= S.R12 then S.pc = 0x2a7e8 else S.pc = 0x2a65c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a64c] = 4

EsoDoom.AotBlocks[0x2a65c] = function(S)
        -- 0x0002a65c LW
        S.R15 = S.mem[(S.R9 + (52))] or 0
        -- 0x0002a660 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002a664 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002a668 BEQ
        if S.R14 == S.R15 then S.pc = 0x2a75c else S.pc = 0x2a66c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a65c] = 4

EsoDoom.AotBlocks[0x2a66c] = function(S)
        -- 0x0002a66c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002a670 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002a674 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002a678 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002a67c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002a680 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002a684 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002a688 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002a68c LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002a690 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002a694 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a66c] = 11

EsoDoom.AotBlocks[0x2a67c] = function(S)
        -- 0x0002a67c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002a680 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002a684 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002a688 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002a68c LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002a690 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002a694 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a67c] = 7

EsoDoom.AotBlocks[0x2a698] = function(S)
        -- 0x0002a698 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002a69c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002a6a0 SW
        S.mem[(S.R9 + (76))] = S.R0
        -- 0x0002a6a4 SW
        S.mem[(S.R9 + (72))] = S.R0
        -- 0x0002a6a8 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002a6ac LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002a6b0 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002a6b4 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002a6b8 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002a6bc LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002a6c0 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002a6c4 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002a6c8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a698] = 13

EsoDoom.AotBlocks[0x2a6cc] = function(S)
        -- 0x0002a6cc LW
        S.R14 = S.mem[(S.R10 + (104))] or 0
        -- 0x0002a6d0 SLLI
        S.R15 = BitAnd((S.R14 * 128), 0xFFFFFFFF)
        -- 0x0002a6d4 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a67c else S.pc = 0x2a6d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a6cc] = 3

EsoDoom.AotBlocks[0x2a6d8] = function(S)
        -- 0x0002a6d8 LW
        S.R15 = S.mem[(S.R10 + (92))] or 0
        -- 0x0002a6dc LUI
        S.R13 = 0xff000000
        -- 0x0002a6e0 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0002a6e4 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0002a6e8 AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R13)
        -- 0x0002a6ec LUI
        S.R18 = 0x488000
        -- 0x0002a6f0 LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x0002a6f4 ADDI
        S.R18 = BitAnd((S.R18 + (-1456)), 0xFFFFFFFF)
        -- 0x0002a6f8 SW
        S.mem[(S.R10 + (80))] = S.R0
        -- 0x0002a6fc SW
        S.mem[(S.R10 + (104))] = S.R14
        -- 0x0002a700 SLLI
        S.R8 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0002a704 SUB
        S.R8 = BitAnd((S.R8 - S.R15), 0xFFFFFFFF)
        -- 0x0002a708 SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x0002a70c ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x0002a710 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002a714 BEQ
        if S.R15 == S.R0 then S.pc = 0x2a808 else S.pc = 0x2a718 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a6d8] = 16

EsoDoom.AotBlocks[0x2a700] = function(S)
        -- 0x0002a700 SLLI
        S.R8 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0002a704 SUB
        S.R8 = BitAnd((S.R8 - S.R15), 0xFFFFFFFF)
        -- 0x0002a708 SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x0002a70c ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x0002a710 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002a714 BEQ
        if S.R15 == S.R0 then S.pc = 0x2a808 else S.pc = 0x2a718 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a700] = 6

EsoDoom.AotBlocks[0x2a718] = function(S)
        -- 0x0002a718 LW
        S.R14 = S.mem[(S.R8 + (8))] or 0
        -- 0x0002a71c LW
        S.R12 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002a720 LW
        S.R13 = S.mem[(S.R8 + (4))] or 0
        -- 0x0002a724 LW
        S.R15 = S.mem[(S.R8 + (12))] or 0
        -- 0x0002a728 SW
        S.mem[(S.R9 + (100))] = S.R8
        -- 0x0002a72c SW
        S.mem[(S.R9 + (96))] = S.R14
        -- 0x0002a730 SW
        S.mem[(S.R9 + (36))] = S.R12
        -- 0x0002a734 SW
        S.mem[(S.R9 + (40))] = S.R13
        -- 0x0002a738 BEQ
        if S.R15 == S.R0 then S.pc = 0x2a7ac else S.pc = 0x2a73c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a718] = 9

EsoDoom.AotBlocks[0x2a73c] = function(S)
        -- 0x0002a73c JALR
        do local t = S.R15 + (0); S.R1 = 0x2a740; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a73c] = 1

EsoDoom.AotBlocks[0x2a748] = function(S)
        -- 0x0002a748 LW
        S.R15 = S.mem[(S.R8 + (16))] or 0
        -- 0x0002a74c JAL
        S.pc = 0x2a700
        return
end
EsoDoom.AotBlockInsnCounts[0x2a748] = 2

EsoDoom.AotBlocks[0x2a750] = function(S)
        -- 0x0002a750 LUI
        S.R15 = 0xffe20000
        -- 0x0002a754 BLT
        do local a = S.R18; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2a500 else S.pc = 0x2a758 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a750] = 2

EsoDoom.AotBlocks[0x2a758] = function(S)
        -- 0x0002a758 JAL
        S.pc = 0x2a508
        return
end
EsoDoom.AotBlockInsnCounts[0x2a758] = 1

EsoDoom.AotBlocks[0x2a75c] = function(S)
        -- 0x0002a75c LUI
        S.R11 = 0xf000
        -- 0x0002a760 ADDI
        S.R11 = BitAnd((S.R11 + (-2048)), 0xFFFFFFFF)
        -- 0x0002a764 JAL
        S.R1 = 0x2a768
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x2a75c] = 3

EsoDoom.AotBlocks[0x2a768] = function(S)
        -- 0x0002a768 SW
        S.mem[(S.R9 + (72))] = S.R10
        -- 0x0002a76c LW
        S.R10 = S.mem[(S.R9 + (76))] or 0
        -- 0x0002a770 LUI
        S.R11 = 0xf000
        -- 0x0002a774 ADDI
        S.R11 = BitAnd((S.R11 + (-2048)), 0xFFFFFFFF)
        -- 0x0002a778 JAL
        S.R1 = 0x2a77c
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x2a768] = 5

EsoDoom.AotBlocks[0x2a77c] = function(S)
        -- 0x0002a77c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002a780 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002a784 SW
        S.mem[(S.R9 + (76))] = S.R10
        -- 0x0002a788 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002a78c LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002a790 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002a794 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002a798 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002a79c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002a7a0 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002a7a4 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002a7a8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a77c] = 12

EsoDoom.AotBlocks[0x2a7ac] = function(S)
        -- 0x0002a7ac BEQ
        if S.R14 == S.R0 then S.pc = 0x2a748 else S.pc = 0x2a7b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a7ac] = 1

EsoDoom.AotBlocks[0x2a7b0] = function(S)
        -- 0x0002a7b0 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002a7b4 JAL
        S.pc = 0x2a67c
        return
end
EsoDoom.AotBlockInsnCounts[0x2a7b0] = 2

EsoDoom.AotBlocks[0x2a7b8] = function(S)
        -- 0x0002a7b8 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002a7bc LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002a7c0 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002a7c4 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002a7c8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002a7cc LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002a7d0 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002a7d4 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002a7d8 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002a7dc LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002a7e0 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002a7e4 JAL
        S.pc = 0x29bcc
        return
end
EsoDoom.AotBlockInsnCounts[0x2a7b8] = 12

EsoDoom.AotBlocks[0x2a7cc] = function(S)
        -- 0x0002a7cc LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002a7d0 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002a7d4 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002a7d8 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002a7dc LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002a7e0 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002a7e4 JAL
        S.pc = 0x29bcc
        return
end
EsoDoom.AotBlockInsnCounts[0x2a7cc] = 7

EsoDoom.AotBlocks[0x2a7e8] = function(S)
        -- 0x0002a7e8 LW
        S.R12 = S.mem[(S.R9 + (76))] or 0
        -- 0x0002a7ec ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x0002a7f0 BGEU
        if S.R15 >= S.R13 then S.pc = 0x2a460 else S.pc = 0x2a7f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a7e8] = 3

EsoDoom.AotBlocks[0x2a7f4] = function(S)
        -- 0x0002a7f4 LW
        S.R15 = S.mem[(S.R9 + (52))] or 0
        -- 0x0002a7f8 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002a7fc LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002a800 BNE
        if S.R14 ~= S.R15 then S.pc = 0x2a66c else S.pc = 0x2a804 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a7f4] = 4

EsoDoom.AotBlocks[0x2a804] = function(S)
        -- 0x0002a804 JAL
        S.pc = 0x2a460
        return
end
EsoDoom.AotBlockInsnCounts[0x2a804] = 1

EsoDoom.AotBlocks[0x2a808] = function(S)
        -- 0x0002a808 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002a80c SW
        S.mem[(S.R9 + (100))] = S.R0
        -- 0x0002a810 JAL
        S.pc = 0x2a7cc
        return
end
EsoDoom.AotBlockInsnCounts[0x2a808] = 3

EsoDoom.AotBlocks[0x2a814] = function(S)
        -- 0x0002a814 ADDI
        S.R19 = BitAnd((S.R0 + (149)), 0xFFFFFFFF)
        -- 0x0002a818 SLLI
        S.R18 = BitAnd((S.R19 * 8), 0xFFFFFFFF)
        -- 0x0002a81c SUB
        S.R15 = BitAnd((S.R18 - S.R19), 0xFFFFFFFF)
        -- 0x0002a820 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002a824 ADD
        S.R15 = BitAnd((S.R20 + S.R15), 0xFFFFFFFF)
        -- 0x0002a828 LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002a82c LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002a830 LW
        S.R12 = S.mem[(S.R15 + (4))] or 0
        -- 0x0002a834 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002a838 SW
        S.mem[(S.R8 + (100))] = S.R15
        -- 0x0002a83c SW
        S.mem[(S.R8 + (96))] = S.R14
        -- 0x0002a840 SW
        S.mem[(S.R8 + (36))] = S.R11
        -- 0x0002a844 SW
        S.mem[(S.R8 + (40))] = S.R12
        -- 0x0002a848 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002a84c BEQ
        if S.R13 == S.R0 then S.pc = 0x2a858 else S.pc = 0x2a850 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a814] = 15

EsoDoom.AotBlocks[0x2a818] = function(S)
        -- 0x0002a818 SLLI
        S.R18 = BitAnd((S.R19 * 8), 0xFFFFFFFF)
        -- 0x0002a81c SUB
        S.R15 = BitAnd((S.R18 - S.R19), 0xFFFFFFFF)
        -- 0x0002a820 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002a824 ADD
        S.R15 = BitAnd((S.R20 + S.R15), 0xFFFFFFFF)
        -- 0x0002a828 LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002a82c LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002a830 LW
        S.R12 = S.mem[(S.R15 + (4))] or 0
        -- 0x0002a834 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002a838 SW
        S.mem[(S.R8 + (100))] = S.R15
        -- 0x0002a83c SW
        S.mem[(S.R8 + (96))] = S.R14
        -- 0x0002a840 SW
        S.mem[(S.R8 + (36))] = S.R11
        -- 0x0002a844 SW
        S.mem[(S.R8 + (40))] = S.R12
        -- 0x0002a848 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002a84c BEQ
        if S.R13 == S.R0 then S.pc = 0x2a858 else S.pc = 0x2a850 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a818] = 14

EsoDoom.AotBlocks[0x2a850] = function(S)
        -- 0x0002a850 JALR
        do local t = S.R13 + (0); S.R1 = 0x2a854; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a850] = 1

EsoDoom.AotBlocks[0x2a858] = function(S)
        -- 0x0002a858 SUB
        S.R15 = BitAnd((S.R18 - S.R19), 0xFFFFFFFF)
        -- 0x0002a85c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002a860 ADD
        S.R15 = BitAnd((S.R20 + S.R15), 0xFFFFFFFF)
        -- 0x0002a864 BNE
        if S.R14 ~= S.R0 then S.pc = 0x2a4c8 else S.pc = 0x2a868 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a858] = 4

EsoDoom.AotBlocks[0x2a868] = function(S)
        -- 0x0002a868 LW
        S.R19 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002a86c BNE
        if S.R19 ~= S.R0 then S.pc = 0x2a818 else S.pc = 0x2a870 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a868] = 2

EsoDoom.AotBlocks[0x2a870] = function(S)
        -- 0x0002a870 SW
        S.mem[(S.R8 + (100))] = S.R0
        -- 0x0002a874 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002a878 JAL
        S.R1 = 0x2a87c
        S.pc = 0x29bcc
        return
end
EsoDoom.AotBlockInsnCounts[0x2a870] = 3

EsoDoom.AotBlocks[0x2a87c] = function(S)
        -- 0x0002a87c JAL
        S.pc = 0x2a4c8
        return
end
EsoDoom.AotBlockInsnCounts[0x2a87c] = 1

EsoDoom.AotBlocks[0x2a880] = function(S)
        -- 0x0002a880 LW
        S.R15 = S.mem[(S.R10 + (72))] or 0
        -- 0x0002a884 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0002a888 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x0002a88c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0002a890 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002a894 BNE
        if S.R15 ~= S.R0 then S.pc = 0x2a8a0 else S.pc = 0x2a898 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a880] = 6

EsoDoom.AotBlocks[0x2a898] = function(S)
        -- 0x0002a898 LW
        S.R15 = S.mem[(S.R10 + (76))] or 0
        -- 0x0002a89c BEQ
        if S.R15 == S.R0 then S.pc = 0x2a904 else S.pc = 0x2a8a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a898] = 2

EsoDoom.AotBlocks[0x2a8a0] = function(S)
        -- 0x0002a8a0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002a8a4 JAL
        S.R1 = 0x2a8a8
        S.pc = 0x2a368
        return
end
EsoDoom.AotBlockInsnCounts[0x2a8a0] = 2

EsoDoom.AotBlocks[0x2a8a8] = function(S)
        -- 0x0002a8a8 LW
        S.R14 = S.mem[(S.R9 + (8))] or 0
        -- 0x0002a8ac ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0002a8b0 BEQ
        if S.R14 == S.R15 then S.pc = 0x2a8f4 else S.pc = 0x2a8b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a8a8] = 3

EsoDoom.AotBlocks[0x2a8b4] = function(S)
        -- 0x0002a8b4 LW
        S.R14 = S.mem[(S.R9 + (20))] or 0
        -- 0x0002a8b8 LW
        S.R15 = S.mem[(S.R9 + (56))] or 0
        -- 0x0002a8bc BNE
        if S.R14 ~= S.R15 then S.pc = 0x2a8c8 else S.pc = 0x2a8c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a8b4] = 3

EsoDoom.AotBlocks[0x2a8c0] = function(S)
        -- 0x0002a8c0 LW
        S.R15 = S.mem[(S.R9 + (80))] or 0
        -- 0x0002a8c4 BEQ
        if S.R15 == S.R0 then S.pc = 0x2a8dc else S.pc = 0x2a8c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a8c0] = 2

EsoDoom.AotBlocks[0x2a8c8] = function(S)
        -- 0x0002a8c8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002a8cc JAL
        S.R1 = 0x2a8d0
        S.pc = 0x29fac
        return
end
EsoDoom.AotBlockInsnCounts[0x2a8c8] = 2

EsoDoom.AotBlocks[0x2a8d0] = function(S)
        -- 0x0002a8d0 LW
        S.R14 = S.mem[(S.R9 + (8))] or 0
        -- 0x0002a8d4 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0002a8d8 BEQ
        if S.R14 == S.R15 then S.pc = 0x2a8f4 else S.pc = 0x2a8dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a8d0] = 3

EsoDoom.AotBlocks[0x2a8dc] = function(S)
        -- 0x0002a8dc LW
        S.R15 = S.mem[(S.R9 + (96))] or 0
        -- 0x0002a8e0 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0002a8e4 BEQ
        if S.R15 == S.R14 then S.pc = 0x2a914 else S.pc = 0x2a8e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a8dc] = 3

EsoDoom.AotBlocks[0x2a8e8] = function(S)
        -- 0x0002a8e8 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0002a8ec SW
        S.mem[(S.R9 + (96))] = S.R15
        -- 0x0002a8f0 BEQ
        if S.R15 == S.R0 then S.pc = 0x2a968 else S.pc = 0x2a8f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a8e8] = 3

EsoDoom.AotBlocks[0x2a8f4] = function(S)
        -- 0x0002a8f4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002a8f8 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0002a8fc ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002a900 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a8f4] = 4

EsoDoom.AotBlocks[0x2a904] = function(S)
        -- 0x0002a904 LW
        S.R15 = S.mem[(S.R10 + (104))] or 0
        -- 0x0002a908 SLLI
        S.R14 = BitAnd((S.R15 * 128), 0xFFFFFFFF)
        -- 0x0002a90c BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2a8a0 else S.pc = 0x2a910 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a904] = 3

EsoDoom.AotBlocks[0x2a910] = function(S)
        -- 0x0002a910 JAL
        S.pc = 0x2a8b4
        return
end
EsoDoom.AotBlockInsnCounts[0x2a910] = 1

EsoDoom.AotBlocks[0x2a914] = function(S)
        -- 0x0002a914 LW
        S.R15 = S.mem[(S.R9 + (104))] or 0
        -- 0x0002a918 SLLI
        S.R14 = BitAnd((S.R15 * 512), 0xFFFFFFFF)
        -- 0x0002a91c BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a8f4 else S.pc = 0x2a920 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a914] = 3

EsoDoom.AotBlocks[0x2a920] = function(S)
        -- 0x0002a920 LW
        S.R15 = S.mem[(S.R3 + (-720))] or 0
        -- 0x0002a924 BEQ
        if S.R15 == S.R0 then S.pc = 0x2a8f4 else S.pc = 0x2a928 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a920] = 2

EsoDoom.AotBlocks[0x2a928] = function(S)
        -- 0x0002a928 LW
        S.R15 = S.mem[(S.R9 + (116))] or 0
        -- 0x0002a92c ADDI
        S.R14 = BitAnd((S.R0 + (419)), 0xFFFFFFFF)
        -- 0x0002a930 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0002a934 SW
        S.mem[(S.R9 + (116))] = S.R15
        -- 0x0002a938 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a8f4 else S.pc = 0x2a93c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a928] = 5

EsoDoom.AotBlocks[0x2a93c] = function(S)
        -- 0x0002a93c LW
        S.R15 = S.mem[(S.R3 + (-112))] or 0
        -- 0x0002a940 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1f)
        -- 0x0002a944 BNE
        if S.R15 ~= S.R0 then S.pc = 0x2a8f4 else S.pc = 0x2a948 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a93c] = 3

EsoDoom.AotBlocks[0x2a948] = function(S)
        -- 0x0002a948 JAL
        S.R1 = 0x2a94c
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2a948] = 1

EsoDoom.AotBlocks[0x2a94c] = function(S)
        -- 0x0002a94c ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0002a950 BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2a8f4 else S.pc = 0x2a954 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a94c] = 2

EsoDoom.AotBlocks[0x2a954] = function(S)
        -- 0x0002a954 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002a958 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002a95c LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0002a960 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002a964 JAL
        S.pc = 0x29d58
        return
end
EsoDoom.AotBlockInsnCounts[0x2a954] = 5

EsoDoom.AotBlocks[0x2a968] = function(S)
        -- 0x0002a968 LW
        S.R15 = S.mem[(S.R9 + (100))] or 0
        -- 0x0002a96c LUI
        S.R14 = 0x488000
        -- 0x0002a970 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0002a974 LW
        S.R15 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002a978 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0002a97c ADDI
        S.R18 = BitAnd((S.R14 + (-1456)), 0xFFFFFFFF)
        -- 0x0002a980 SLLI
        S.R8 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0002a984 SUB
        S.R8 = BitAnd((S.R8 - S.R15), 0xFFFFFFFF)
        -- 0x0002a988 SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x0002a98c ADD
        S.R8 = BitAnd((S.R18 + S.R8), 0xFFFFFFFF)
        -- 0x0002a990 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002a994 BEQ
        if S.R15 == S.R0 then S.pc = 0x2a9e0 else S.pc = 0x2a998 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a968] = 12

EsoDoom.AotBlocks[0x2a980] = function(S)
        -- 0x0002a980 SLLI
        S.R8 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0002a984 SUB
        S.R8 = BitAnd((S.R8 - S.R15), 0xFFFFFFFF)
        -- 0x0002a988 SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x0002a98c ADD
        S.R8 = BitAnd((S.R18 + S.R8), 0xFFFFFFFF)
        -- 0x0002a990 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002a994 BEQ
        if S.R15 == S.R0 then S.pc = 0x2a9e0 else S.pc = 0x2a998 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a980] = 6

EsoDoom.AotBlocks[0x2a998] = function(S)
        -- 0x0002a998 LW
        S.R14 = S.mem[(S.R8 + (8))] or 0
        -- 0x0002a99c LW
        S.R12 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002a9a0 LW
        S.R13 = S.mem[(S.R8 + (4))] or 0
        -- 0x0002a9a4 LW
        S.R15 = S.mem[(S.R8 + (12))] or 0
        -- 0x0002a9a8 SW
        S.mem[(S.R9 + (100))] = S.R8
        -- 0x0002a9ac SW
        S.mem[(S.R9 + (96))] = S.R14
        -- 0x0002a9b0 SW
        S.mem[(S.R9 + (36))] = S.R12
        -- 0x0002a9b4 SW
        S.mem[(S.R9 + (40))] = S.R13
        -- 0x0002a9b8 BEQ
        if S.R15 == S.R0 then S.pc = 0x2a9d0 else S.pc = 0x2a9bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a998] = 9

EsoDoom.AotBlocks[0x2a9bc] = function(S)
        -- 0x0002a9bc JALR
        do local t = S.R15 + (0); S.R1 = 0x2a9c0; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a9bc] = 1

EsoDoom.AotBlocks[0x2a9c8] = function(S)
        -- 0x0002a9c8 LW
        S.R15 = S.mem[(S.R8 + (16))] or 0
        -- 0x0002a9cc JAL
        S.pc = 0x2a980
        return
end
EsoDoom.AotBlockInsnCounts[0x2a9c8] = 2

EsoDoom.AotBlocks[0x2a9d0] = function(S)
        -- 0x0002a9d0 BEQ
        if S.R14 == S.R0 then S.pc = 0x2a9c8 else S.pc = 0x2a9d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a9d0] = 1

EsoDoom.AotBlocks[0x2a9d4] = function(S)
        -- 0x0002a9d4 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002a9d8 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002a9dc JAL
        S.pc = 0x2a8f4
        return
end
EsoDoom.AotBlockInsnCounts[0x2a9d4] = 3

EsoDoom.AotBlocks[0x2a9e0] = function(S)
        -- 0x0002a9e0 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002a9e4 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002a9e8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002a9ec SW
        S.mem[(S.R9 + (100))] = S.R0
        -- 0x0002a9f0 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0002a9f4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002a9f8 JAL
        S.pc = 0x29bcc
        return
end
EsoDoom.AotBlockInsnCounts[0x2a9e0] = 7

EsoDoom.AotBlocks[0x2a9fc] = function(S)
        -- 0x0002a9fc LW
        S.R14 = S.mem[(S.R3 + (-768))] or 0
        -- 0x0002aa00 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0002aa04 BNE
        if S.R14 ~= S.R15 then S.pc = 0x2aa38 else S.pc = 0x2aa08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a9fc] = 3

EsoDoom.AotBlocks[0x2aa08] = function(S)
        -- 0x0002aa08 LW
        S.R6 = S.mem[(S.R3 + (-300))] or 0
        -- 0x0002aa0c LW
        S.R15 = S.mem[(S.R3 + (-296))] or 0
        -- 0x0002aa10 BEQ
        if S.R15 == S.R6 then S.pc = 0x2aa38 else S.pc = 0x2aa14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2aa08] = 3

EsoDoom.AotBlocks[0x2aa14] = function(S)
        -- 0x0002aa14 LUI
        S.R15 = 0x499000
        -- 0x0002aa18 ADDI
        S.R15 = BitAnd((S.R15 + (1852)), 0xFFFFFFFF)
        -- 0x0002aa1c SLLI
        S.R17 = BitAnd((S.R6 * 4), 0xFFFFFFFF)
        -- 0x0002aa20 ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x0002aa24 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002aa28 LW
        S.R15 = S.mem[(S.R3 + (-112))] or 0
        -- 0x0002aa2c ADDI
        S.R14 = BitAnd((S.R0 + (1049)), 0xFFFFFFFF)
        -- 0x0002aa30 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x0002aa34 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2aa3c else S.pc = 0x2aa38 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2aa14] = 9

EsoDoom.AotBlocks[0x2aa38] = function(S)
        -- 0x0002aa38 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2aa38] = 1

EsoDoom.AotBlocks[0x2aa3c] = function(S)
        -- 0x0002aa3c ADD
        S.R15 = BitAnd((S.R17 + S.R6), 0xFFFFFFFF)
        -- 0x0002aa40 LUI
        S.R14 = 0x49a000
        -- 0x0002aa44 ADDI
        S.R14 = BitAnd((S.R14 + (-1732)), 0xFFFFFFFF)
        -- 0x0002aa48 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0002aa4c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0002aa50 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0002aa54 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0002aa58 ADDI
        S.R9 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0002aa5c LH
        do local a = S.R15 + (0); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R14 = h end
        -- 0x0002aa60 LH
        do local a = S.R15 + (2); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R11 = h end
        -- 0x0002aa64 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0002aa68 SLLI
        S.R8 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x0002aa6c SLLI
        S.R11 = BitAnd((S.R11 * 65536), 0xFFFFFFFF)
        -- 0x0002aa70 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002aa74 SW
        S.mem[(S.R2 + (12))] = S.R6
        -- 0x0002aa78 SW
        S.mem[(S.R2 + (8))] = S.R17
        -- 0x0002aa7c SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x0002aa80 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0002aa84 SW
        S.mem[(S.R2 + (0))] = S.R11
        -- 0x0002aa88 JAL
        S.R1 = 0x2aa8c
        S.pc = 0x3cc60
        return
end
EsoDoom.AotBlockInsnCounts[0x2aa3c] = 20

EsoDoom.AotBlocks[0x2aa8c] = function(S)
        -- 0x0002aa8c LW
        S.R14 = S.mem[(S.R10 + (0))] or 0
        -- 0x0002aa90 LW
        S.R11 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002aa94 ADDI
        S.R13 = BitAnd((S.R0 + (40)), 0xFFFFFFFF)
        -- 0x0002aa98 LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x0002aa9c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002aaa0 JAL
        S.R1 = 0x2aaa4
        S.pc = 0x29a38
        return
end
EsoDoom.AotBlockInsnCounts[0x2aa8c] = 6

EsoDoom.AotBlocks[0x2aaa4] = function(S)
        -- 0x0002aaa4 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x0002aaa8 LUI
        S.R29 = 0x485000
        -- 0x0002aaac ADDI
        S.R29 = BitAnd((S.R29 + (-1772)), 0xFFFFFFFF)
        -- 0x0002aab0 LH
        do local a = S.R15 + (6); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R12 = h end
        -- 0x0002aab4 LW
        S.R6 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002aab8 LW
        S.R17 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002aabc LW
        S.R11 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002aac0 ADDI
        S.R15 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x0002aac4 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002aac8 ADDI
        S.R16 = BitAnd((S.R0 + (137)), 0xFFFFFFFF)
        -- 0x0002aacc JAL
        S.pc = 0x2aad8
        return
end
EsoDoom.AotBlockInsnCounts[0x2aaa4] = 11

EsoDoom.AotBlocks[0x2aad0] = function(S)
        -- 0x0002aad0 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0002aad4 BEQ
        if S.R13 == S.R16 then S.pc = 0x2aae4 else S.pc = 0x2aad8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2aad0] = 2

EsoDoom.AotBlocks[0x2aad8] = function(S)
        -- 0x0002aad8 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002aadc ADDI
        S.R15 = BitAnd((S.R15 + (92)), 0xFFFFFFFF)
        -- 0x0002aae0 BNE
        if S.R12 ~= S.R14 then S.pc = 0x2aad0 else S.pc = 0x2aae4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2aad8] = 3

EsoDoom.AotBlocks[0x2aae4] = function(S)
        -- 0x0002aae4 ADDI
        S.R15 = BitAnd((S.R0 + (92)), 0xFFFFFFFF)
        -- 0x0002aae8 MUL
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0002aaec LUI
        S.R12 = 0x80000000
        -- 0x0002aaf0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002aaf4 SW
        S.mem[(S.R2 + (4))] = S.R17
        -- 0x0002aaf8 SW
        S.mem[(S.R2 + (0))] = S.R6
        -- 0x0002aafc ADD
        S.R29 = BitAnd((S.R29 + S.R15), 0xFFFFFFFF)
        -- 0x0002ab00 LW
        S.R15 = S.mem[(S.R29 + (84))] or 0
        -- 0x0002ab04 SLLI
        S.R14 = BitAnd((S.R15 * 8388608), 0xFFFFFFFF)
        -- 0x0002ab08 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x0002ab0c XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x0002ab10 JAL
        S.R1 = 0x2ab14
        S.pc = 0x29a38
        return
end
EsoDoom.AotBlockInsnCounts[0x2aae4] = 12

EsoDoom.AotBlocks[0x2ab14] = function(S)
        -- 0x0002ab14 LW
        S.R6 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002ab18 LW
        S.R17 = S.mem[(S.R2 + (4))] or 0
        -- 0x0002ab1c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002ab20 ADD
        S.R17 = BitAnd((S.R17 + S.R6), 0xFFFFFFFF)
        -- 0x0002ab24 SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x0002ab28 ADD
        S.R14 = BitAnd((S.R9 + S.R17), 0xFFFFFFFF)
        -- 0x0002ab2c LHU
        do local a = S.R14 + (2); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R12 = h end
        -- 0x0002ab30 LHU
        do local a = S.R14 + (4); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R13 = h end
        -- 0x0002ab34 LHU
        do local a = S.R14 + (6); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x0002ab38 LHU
        do local a = S.R14 + (0); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R11 = h end
        -- 0x0002ab3c SH
        do local a = S.R10 + (142)
          local v = S.R12; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            local newv = (math.floor(old / 0x10000) * 0x10000) + (v % 0x10000)
            S.mem[a] = newv
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low8 = old % 0x100
            local high8 = math.floor(old / 0x1000000)
            local mid = v % 0x10000
            S.mem[base] = low8 + ((mid % 0x100) * 0x100)
                       + (math.floor(mid / 0x100) * 0x10000)
                       + (high8 * 0x1000000)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x10000) + ((v % 0x10000) * 0x10000)
          else
            local base1 = a - 3; local old1 = S.mem[base1] or 0
            S.mem[base1] = (old1 % 0x1000000) + ((v % 0x100) * 0x1000000)
            local base2 = a + 1; local old2 = S.mem[base2] or 0
            S.mem[base2] = (old2 - (old2 % 0x100)) + (math.floor(v / 0x100) % 0x100)
          end end
        -- 0x0002ab40 SH
        do local a = S.R10 + (146)
          local v = S.R15; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            local newv = (math.floor(old / 0x10000) * 0x10000) + (v % 0x10000)
            S.mem[a] = newv
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low8 = old % 0x100
            local high8 = math.floor(old / 0x1000000)
            local mid = v % 0x10000
            S.mem[base] = low8 + ((mid % 0x100) * 0x100)
                       + (math.floor(mid / 0x100) * 0x10000)
                       + (high8 * 0x1000000)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x10000) + ((v % 0x10000) * 0x10000)
          else
            local base1 = a - 3; local old1 = S.mem[base1] or 0
            S.mem[base1] = (old1 % 0x1000000) + ((v % 0x100) * 0x1000000)
            local base2 = a + 1; local old2 = S.mem[base2] or 0
            S.mem[base2] = (old2 - (old2 % 0x100)) + (math.floor(v / 0x100) % 0x100)
          end end
        -- 0x0002ab44 SH
        do local a = S.R10 + (140)
          local v = S.R11; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            local newv = (math.floor(old / 0x10000) * 0x10000) + (v % 0x10000)
            S.mem[a] = newv
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low8 = old % 0x100
            local high8 = math.floor(old / 0x1000000)
            local mid = v % 0x10000
            S.mem[base] = low8 + ((mid % 0x100) * 0x100)
                       + (math.floor(mid / 0x100) * 0x10000)
                       + (high8 * 0x1000000)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x10000) + ((v % 0x10000) * 0x10000)
          else
            local base1 = a - 3; local old1 = S.mem[base1] or 0
            S.mem[base1] = (old1 % 0x1000000) + ((v % 0x100) * 0x1000000)
            local base2 = a + 1; local old2 = S.mem[base2] or 0
            S.mem[base2] = (old2 - (old2 % 0x100)) + (math.floor(v / 0x100) % 0x100)
          end end
        -- 0x0002ab48 SH
        do local a = S.R10 + (144)
          local v = S.R13; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            local newv = (math.floor(old / 0x10000) * 0x10000) + (v % 0x10000)
            S.mem[a] = newv
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low8 = old % 0x100
            local high8 = math.floor(old / 0x1000000)
            local mid = v % 0x10000
            S.mem[base] = low8 + ((mid % 0x100) * 0x100)
                       + (math.floor(mid / 0x100) * 0x10000)
                       + (high8 * 0x1000000)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x10000) + ((v % 0x10000) * 0x10000)
          else
            local base1 = a - 3; local old1 = S.mem[base1] or 0
            S.mem[base1] = (old1 % 0x1000000) + ((v % 0x100) * 0x1000000)
            local base2 = a + 1; local old2 = S.mem[base2] or 0
            S.mem[base2] = (old2 - (old2 % 0x100)) + (math.floor(v / 0x100) % 0x100)
          end end
        -- 0x0002ab4c LHU
        do local a = S.R14 + (8); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R13 = h end
        -- 0x0002ab50 LUI
        S.R15 = 0xb60b6000
        -- 0x0002ab54 ADDI
        S.R15 = BitAnd((S.R15 + (183)), 0xFFFFFFFF)
        -- 0x0002ab58 SH
        do local a = S.R10 + (148)
          local v = S.R13; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            local newv = (math.floor(old / 0x10000) * 0x10000) + (v % 0x10000)
            S.mem[a] = newv
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low8 = old % 0x100
            local high8 = math.floor(old / 0x1000000)
            local mid = v % 0x10000
            S.mem[base] = low8 + ((mid % 0x100) * 0x100)
                       + (math.floor(mid / 0x100) * 0x10000)
                       + (high8 * 0x1000000)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x10000) + ((v % 0x10000) * 0x10000)
          else
            local base1 = a - 3; local old1 = S.mem[base1] or 0
            S.mem[base1] = (old1 % 0x1000000) + ((v % 0x100) * 0x1000000)
            local base2 = a + 1; local old2 = S.mem[base2] or 0
            S.mem[base2] = (old2 - (old2 % 0x100)) + (math.floor(v / 0x100) % 0x100)
          end end
        -- 0x0002ab5c LH
        do local a = S.R14 + (4); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R13 = h end
        -- 0x0002ab60 LW
        S.R14 = S.mem[(S.R3 + (-300))] or 0
        -- 0x0002ab64 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002ab68 MULH
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x0002ab6c SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x0002ab70 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0002ab74 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x7f)
        -- 0x0002ab78 SW
        S.mem[(S.R3 + (-300))] = S.R14
        -- 0x0002ab7c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002ab80 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0002ab84 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 5), 0xFFFFFFFF)
        -- 0x0002ab88 SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x0002ab8c SLLI
        S.R15 = BitAnd((S.R15 * 536870912), 0xFFFFFFFF)
        -- 0x0002ab90 SW
        S.mem[(S.R10 + (32))] = S.R15
        -- 0x0002ab94 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002ab98 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ab14] = 34

EsoDoom.AotBlocks[0x2ab9c] = function(S)
        -- 0x0002ab9c LBU
        do local a = S.R10 + (7); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002aba0 LBU
        do local a = S.R10 + (6); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002aba4 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0002aba8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x0002abac BEQ
        if S.R15 == S.R0 then S.pc = 0x2ad78 else S.pc = 0x2abb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ab9c] = 5

EsoDoom.AotBlocks[0x2abb0] = function(S)
        -- 0x0002abb0 SLLI
        S.R16 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0002abb4 SRAI
        S.R16 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R16, 16), 0xFFFFFFFF)
        -- 0x0002abb8 ADDI
        S.R16 = BitAnd((S.R16 + (-1)), 0xFFFFFFFF)
        -- 0x0002abbc LUI
        S.R15 = 0x498000
        -- 0x0002abc0 SLLI
        S.R14 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x0002abc4 ADDI
        S.R15 = BitAnd((S.R15 + (980)), 0xFFFFFFFF)
        -- 0x0002abc8 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002abcc LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002abd0 BEQ
        if S.R15 == S.R0 then S.pc = 0x2ad78 else S.pc = 0x2abd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2abb0] = 9

EsoDoom.AotBlocks[0x2abd4] = function(S)
        -- 0x0002abd4 SLLI
        S.R6 = BitAnd((S.R16 * 8), 0xFFFFFFFF)
        -- 0x0002abd8 ADD
        S.R17 = BitAnd((S.R6 + S.R16), 0xFFFFFFFF)
        -- 0x0002abdc LUI
        S.R15 = 0x498000
        -- 0x0002abe0 SLLI
        S.R17 = BitAnd((S.R17 * 32), 0xFFFFFFFF)
        -- 0x0002abe4 ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x0002abe8 ADD
        S.R17 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x0002abec LW
        S.R13 = S.mem[(S.R17 + (4))] or 0
        -- 0x0002abf0 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0002abf4 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0002abf8 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0002abfc ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0002ac00 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002ac04 BEQ
        if S.R13 == S.R14 then S.pc = 0x2ad7c else S.pc = 0x2ac08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2abd4] = 13

EsoDoom.AotBlocks[0x2ac08] = function(S)
        -- 0x0002ac08 SW
        S.mem[(S.R2 + (12))] = S.R6
        -- 0x0002ac0c SW
        S.mem[(S.R2 + (8))] = S.R17
        -- 0x0002ac10 SW
        S.mem[(S.R2 + (4))] = S.R16
        -- 0x0002ac14 LBU
        do local a = S.R8 + (3); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002ac18 LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002ac1c LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002ac20 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002ac24 SLLI
        S.R11 = BitAnd((S.R11 * 256), 0xFFFFFFFF)
        -- 0x0002ac28 SLLI
        S.R10 = BitAnd((S.R10 * 256), 0xFFFFFFFF)
        -- 0x0002ac2c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R14), 0xFFFFFFFF)
        -- 0x0002ac30 OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R11, S.R13), 0xFFFFFFFF)
        -- 0x0002ac34 SLLI
        S.R11 = BitAnd((S.R11 * 65536), 0xFFFFFFFF)
        -- 0x0002ac38 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002ac3c LUI
        S.R12 = 0x80000000
        -- 0x0002ac40 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x0002ac44 JAL
        S.R1 = 0x2ac48
        S.pc = 0x29a38
        return
end
EsoDoom.AotBlockInsnCounts[0x2ac08] = 16

EsoDoom.AotBlocks[0x2ac48] = function(S)
        -- 0x0002ac48 LBU
        do local a = S.R8 + (7); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002ac4c LBU
        do local a = S.R8 + (6); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002ac50 LUI
        S.R15 = 0x498000
        -- 0x0002ac54 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x0002ac58 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R11), 0xFFFFFFFF)
        -- 0x0002ac5c SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x0002ac60 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ac64 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x0002ac68 LW
        S.R16 = S.mem[(S.R2 + (4))] or 0
        -- 0x0002ac6c LW
        S.R17 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002ac70 LW
        S.R6 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002ac74 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002ac78 ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x0002ac7c BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2ac94 else S.pc = 0x2ac80 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ac48] = 14

EsoDoom.AotBlocks[0x2ac80] = function(S)
        -- 0x0002ac80 LW
        S.R13 = S.mem[(S.R10 + (104))] or 0
        -- 0x0002ac84 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0002ac88 SLLI
        S.R14 = BitAnd((S.R14 * 67108864), 0xFFFFFFFF)
        -- 0x0002ac8c OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R13, S.R14), 0xFFFFFFFF)
        -- 0x0002ac90 SW
        S.mem[(S.R10 + (104))] = S.R14
        -- 0x0002ac94 LBU
        do local a = S.R8 + (5); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002ac98 LBU
        do local a = S.R8 + (4); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002ac9c LUI
        S.R14 = 0xb60b6000
        -- 0x0002aca0 SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x0002aca4 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R11), 0xFFFFFFFF)
        -- 0x0002aca8 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002acac SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x0002acb0 ADDI
        S.R14 = BitAnd((S.R14 + (183)), 0xFFFFFFFF)
        -- 0x0002acb4 MULH
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R14 = math.floor(p / 0x100000000) end
        -- 0x0002acb8 ADD
        S.R6 = BitAnd((S.R6 + S.R16), 0xFFFFFFFF)
        -- 0x0002acbc SLLI
        S.R6 = BitAnd((S.R6 * 32), 0xFFFFFFFF)
        -- 0x0002acc0 ADD
        S.R15 = BitAnd((S.R15 + S.R6), 0xFFFFFFFF)
        -- 0x0002acc4 LW
        S.R11 = S.mem[(S.R15 + (40))] or 0
        -- 0x0002acc8 SRAI
        S.R16 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x0002accc SW
        S.mem[(S.R12 + (132))] = S.R17
        -- 0x0002acd0 SW
        S.mem[(S.R12 + (108))] = S.R11
        -- 0x0002acd4 ADDI
        S.R10 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0002acd8 LUI
        S.R11 = 0x290000
        -- 0x0002acdc ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0002ace0 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 5), 0xFFFFFFFF)
        -- 0x0002ace4 SUB
        S.R14 = BitAnd((S.R14 - S.R16), 0xFFFFFFFF)
        -- 0x0002ace8 SLLI
        S.R14 = BitAnd((S.R14 * 536870912), 0xFFFFFFFF)
        -- 0x0002acec SW
        S.mem[(S.R12 + (32))] = S.R14
        -- 0x0002acf0 SW
        S.mem[(S.R15 + (0))] = S.R12
        -- 0x0002acf4 SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x0002acf8 SW
        S.mem[(S.R15 + (208))] = S.R0
        -- 0x0002acfc SW
        S.mem[(S.R15 + (224))] = S.R0
        -- 0x0002ad00 SW
        S.mem[(S.R15 + (228))] = S.R0
        -- 0x0002ad04 SW
        S.mem[(S.R15 + (232))] = S.R0
        -- 0x0002ad08 SW
        S.mem[(S.R15 + (240))] = S.R0
        -- 0x0002ad0c SW
        S.mem[(S.R15 + (244))] = S.R0
        -- 0x0002ad10 SW
        S.mem[(S.R15 + (28))] = S.R11
        -- 0x0002ad14 SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x0002ad18 JAL
        S.R1 = 0x2ad1c
        S.pc = 0x2d3ac
        return
end
EsoDoom.AotBlockInsnCounts[0x2ac80] = 39

EsoDoom.AotBlocks[0x2ac94] = function(S)
        -- 0x0002ac94 LBU
        do local a = S.R8 + (5); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002ac98 LBU
        do local a = S.R8 + (4); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002ac9c LUI
        S.R14 = 0xb60b6000
        -- 0x0002aca0 SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x0002aca4 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R11), 0xFFFFFFFF)
        -- 0x0002aca8 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002acac SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x0002acb0 ADDI
        S.R14 = BitAnd((S.R14 + (183)), 0xFFFFFFFF)
        -- 0x0002acb4 MULH
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R14 = math.floor(p / 0x100000000) end
        -- 0x0002acb8 ADD
        S.R6 = BitAnd((S.R6 + S.R16), 0xFFFFFFFF)
        -- 0x0002acbc SLLI
        S.R6 = BitAnd((S.R6 * 32), 0xFFFFFFFF)
        -- 0x0002acc0 ADD
        S.R15 = BitAnd((S.R15 + S.R6), 0xFFFFFFFF)
        -- 0x0002acc4 LW
        S.R11 = S.mem[(S.R15 + (40))] or 0
        -- 0x0002acc8 SRAI
        S.R16 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x0002accc SW
        S.mem[(S.R12 + (132))] = S.R17
        -- 0x0002acd0 SW
        S.mem[(S.R12 + (108))] = S.R11
        -- 0x0002acd4 ADDI
        S.R10 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0002acd8 LUI
        S.R11 = 0x290000
        -- 0x0002acdc ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0002ace0 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 5), 0xFFFFFFFF)
        -- 0x0002ace4 SUB
        S.R14 = BitAnd((S.R14 - S.R16), 0xFFFFFFFF)
        -- 0x0002ace8 SLLI
        S.R14 = BitAnd((S.R14 * 536870912), 0xFFFFFFFF)
        -- 0x0002acec SW
        S.mem[(S.R12 + (32))] = S.R14
        -- 0x0002acf0 SW
        S.mem[(S.R15 + (0))] = S.R12
        -- 0x0002acf4 SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x0002acf8 SW
        S.mem[(S.R15 + (208))] = S.R0
        -- 0x0002acfc SW
        S.mem[(S.R15 + (224))] = S.R0
        -- 0x0002ad00 SW
        S.mem[(S.R15 + (228))] = S.R0
        -- 0x0002ad04 SW
        S.mem[(S.R15 + (232))] = S.R0
        -- 0x0002ad08 SW
        S.mem[(S.R15 + (240))] = S.R0
        -- 0x0002ad0c SW
        S.mem[(S.R15 + (244))] = S.R0
        -- 0x0002ad10 SW
        S.mem[(S.R15 + (28))] = S.R11
        -- 0x0002ad14 SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x0002ad18 JAL
        S.R1 = 0x2ad1c
        S.pc = 0x2d3ac
        return
end
EsoDoom.AotBlockInsnCounts[0x2ac94] = 34

EsoDoom.AotBlocks[0x2ad1c] = function(S)
        -- 0x0002ad1c LW
        S.R14 = S.mem[(S.R3 + (-768))] or 0
        -- 0x0002ad20 BEQ
        if S.R14 == S.R0 then S.pc = 0x2ad44 else S.pc = 0x2ad24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ad1c] = 2

EsoDoom.AotBlocks[0x2ad24] = function(S)
        -- 0x0002ad24 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x0002ad28 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ad2c SW
        S.mem[(S.R15 + (76))] = S.R14
        -- 0x0002ad30 SW
        S.mem[(S.R15 + (80))] = S.R14
        -- 0x0002ad34 SW
        S.mem[(S.R15 + (84))] = S.R14
        -- 0x0002ad38 SW
        S.mem[(S.R15 + (88))] = S.R14
        -- 0x0002ad3c SW
        S.mem[(S.R15 + (92))] = S.R14
        -- 0x0002ad40 SW
        S.mem[(S.R15 + (96))] = S.R14
        -- 0x0002ad44 LBU
        do local a = S.R8 + (7); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002ad48 LBU
        do local a = S.R8 + (6); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002ad4c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0002ad50 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0002ad54 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0002ad58 LW
        S.R14 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0002ad5c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0002ad60 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0002ad64 BEQ
        if S.R15 == S.R14 then S.pc = 0x2ada0 else S.pc = 0x2ad68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ad24] = 17

EsoDoom.AotBlocks[0x2ad44] = function(S)
        -- 0x0002ad44 LBU
        do local a = S.R8 + (7); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002ad48 LBU
        do local a = S.R8 + (6); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002ad4c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0002ad50 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0002ad54 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0002ad58 LW
        S.R14 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0002ad5c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0002ad60 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0002ad64 BEQ
        if S.R15 == S.R14 then S.pc = 0x2ada0 else S.pc = 0x2ad68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ad44] = 9

EsoDoom.AotBlocks[0x2ad68] = function(S)
        -- 0x0002ad68 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002ad6c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002ad70 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002ad74 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ad68] = 4

EsoDoom.AotBlocks[0x2ad78] = function(S)
        -- 0x0002ad78 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ad78] = 1

EsoDoom.AotBlocks[0x2ad7c] = function(S)
        -- 0x0002ad7c ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0002ad80 SW
        S.mem[(S.R2 + (12))] = S.R6
        -- 0x0002ad84 SW
        S.mem[(S.R2 + (8))] = S.R17
        -- 0x0002ad88 SW
        S.mem[(S.R2 + (4))] = S.R16
        -- 0x0002ad8c JAL
        S.R1 = 0x2ad90
        S.pc = 0x178c4
        return
end
EsoDoom.AotBlockInsnCounts[0x2ad7c] = 5

EsoDoom.AotBlocks[0x2ad90] = function(S)
        -- 0x0002ad90 LW
        S.R6 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002ad94 LW
        S.R17 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002ad98 LW
        S.R16 = S.mem[(S.R2 + (4))] or 0
        -- 0x0002ad9c JAL
        S.pc = 0x2ac08
        return
end
EsoDoom.AotBlockInsnCounts[0x2ad90] = 4

EsoDoom.AotBlocks[0x2ada0] = function(S)
        -- 0x0002ada0 JAL
        S.R1 = 0x2ada4
        S.pc = 0x43820
        return
end
EsoDoom.AotBlockInsnCounts[0x2ada0] = 1

EsoDoom.AotBlocks[0x2ada4] = function(S)
        -- 0x0002ada4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002ada8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002adac ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002adb0 JAL
        S.pc = 0x1aab0
        return
end
EsoDoom.AotBlockInsnCounts[0x2ada4] = 4

EsoDoom.AotBlocks[0x2adb4] = function(S)
        -- 0x0002adb4 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0002adb8 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0002adbc LBU
        do local a = S.R10 + (7); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002adc0 LBU
        do local a = S.R10 + (6); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002adc4 ADDI
        S.R15 = BitAnd((S.R0 + (11)), 0xFFFFFFFF)
        -- 0x0002adc8 SLLI
        S.R11 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x0002adcc OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R11, S.R13), 0xFFFFFFFF)
        -- 0x0002add0 SLLI
        S.R11 = BitAnd((S.R11 * 65536), 0xFFFFFFFF)
        -- 0x0002add4 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x0002add8 ADDI
        S.R16 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002addc BEQ
        if S.R11 == S.R15 then S.pc = 0x2aff8 else S.pc = 0x2ade0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2adb4] = 11

EsoDoom.AotBlocks[0x2ade0] = function(S)
        -- 0x0002ade0 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2afec else S.pc = 0x2ade4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ade0] = 1

EsoDoom.AotBlocks[0x2ade4] = function(S)
        -- 0x0002ade4 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0002ade8 BGE
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2b024 else S.pc = 0x2adec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ade4] = 2

EsoDoom.AotBlocks[0x2adec] = function(S)
        -- 0x0002adec LBU
        do local a = S.R10 + (9); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002adf0 LBU
        do local a = S.R10 + (8); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002adf4 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0002adf8 LW
        S.R14 = S.mem[(S.R3 + (-772))] or 0
        -- 0x0002adfc OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0002ae00 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0002ae04 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0002ae08 BNE
        if S.R14 ~= S.R0 then S.pc = 0x2ae14 else S.pc = 0x2ae0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2adec] = 8

EsoDoom.AotBlocks[0x2ae0c] = function(S)
        -- 0x0002ae0c ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x10)
        -- 0x0002ae10 BNE
        if S.R14 ~= S.R0 then S.pc = 0x2afec else S.pc = 0x2ae14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ae0c] = 2

EsoDoom.AotBlocks[0x2ae14] = function(S)
        -- 0x0002ae14 LW
        S.R14 = S.mem[(S.R3 + (-716))] or 0
        -- 0x0002ae18 BEQ
        if S.R14 == S.R0 then S.pc = 0x2b09c else S.pc = 0x2ae1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ae14] = 2

EsoDoom.AotBlocks[0x2ae1c] = function(S)
        -- 0x0002ae1c ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0002ae20 BEQ
        if S.R14 == S.R13 then S.pc = 0x2ae30 else S.pc = 0x2ae24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ae1c] = 2

EsoDoom.AotBlocks[0x2ae24] = function(S)
        -- 0x0002ae24 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0002ae28 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ae2c SLL
        S.R14 = BitAnd((S.R13 * 2^(S.R14 % 0x20)), 0xFFFFFFFF)
        -- 0x0002ae30 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x0002ae34 BEQ
        if S.R15 == S.R0 then S.pc = 0x2afec else S.pc = 0x2ae38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ae24] = 5

EsoDoom.AotBlocks[0x2ae30] = function(S)
        -- 0x0002ae30 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x0002ae34 BEQ
        if S.R15 == S.R0 then S.pc = 0x2afec else S.pc = 0x2ae38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ae30] = 2

EsoDoom.AotBlocks[0x2ae38] = function(S)
        -- 0x0002ae38 LUI
        S.R17 = 0x485000
        -- 0x0002ae3c ADDI
        S.R17 = BitAnd((S.R17 + (-1772)), 0xFFFFFFFF)
        -- 0x0002ae40 ADDI
        S.R15 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0002ae44 ADDI
        S.R6 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002ae48 ADDI
        S.R13 = BitAnd((S.R0 + (137)), 0xFFFFFFFF)
        -- 0x0002ae4c JAL
        S.pc = 0x2ae58
        return
end
EsoDoom.AotBlockInsnCounts[0x2ae38] = 6

EsoDoom.AotBlocks[0x2ae50] = function(S)
        -- 0x0002ae50 ADDI
        S.R6 = BitAnd((S.R6 + (1)), 0xFFFFFFFF)
        -- 0x0002ae54 BEQ
        if S.R6 == S.R13 then S.pc = 0x2b0a4 else S.pc = 0x2ae58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ae50] = 2

EsoDoom.AotBlocks[0x2ae58] = function(S)
        -- 0x0002ae58 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002ae5c ADDI
        S.R15 = BitAnd((S.R15 + (92)), 0xFFFFFFFF)
        -- 0x0002ae60 BNE
        if S.R14 ~= S.R11 then S.pc = 0x2ae50 else S.pc = 0x2ae64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ae58] = 3

EsoDoom.AotBlocks[0x2ae64] = function(S)
        -- 0x0002ae64 LW
        S.R15 = S.mem[(S.R3 + (-768))] or 0
        -- 0x0002ae68 BEQ
        if S.R15 == S.R0 then S.pc = 0x2ae84 else S.pc = 0x2ae6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ae64] = 2

EsoDoom.AotBlocks[0x2ae6c] = function(S)
        -- 0x0002ae6c ADDI
        S.R15 = BitAnd((S.R0 + (92)), 0xFFFFFFFF)
        -- 0x0002ae70 MUL
        do local a = S.R6; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0002ae74 ADD
        S.R15 = BitAnd((S.R17 + S.R15), 0xFFFFFFFF)
        -- 0x0002ae78 LW
        S.R15 = S.mem[(S.R15 + (84))] or 0
        -- 0x0002ae7c SLLI
        S.R14 = BitAnd((S.R15 * 64), 0xFFFFFFFF)
        -- 0x0002ae80 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2afec else S.pc = 0x2ae84 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ae6c] = 6

EsoDoom.AotBlocks[0x2ae84] = function(S)
        -- 0x0002ae84 LW
        S.R15 = S.mem[(S.R3 + (-1016))] or 0
        -- 0x0002ae88 BEQ
        if S.R15 == S.R0 then S.pc = 0x2b11c else S.pc = 0x2ae8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ae84] = 2

EsoDoom.AotBlocks[0x2ae8c] = function(S)
        -- 0x0002ae8c ADDI
        S.R15 = BitAnd((S.R0 + (18)), 0xFFFFFFFF)
        -- 0x0002ae90 BEQ
        if S.R6 == S.R15 then S.pc = 0x2afec else S.pc = 0x2ae94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ae8c] = 2

EsoDoom.AotBlocks[0x2ae94] = function(S)
        -- 0x0002ae94 ADDI
        S.R15 = BitAnd((S.R0 + (92)), 0xFFFFFFFF)
        -- 0x0002ae98 MUL
        do local a = S.R6; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0002ae9c ADD
        S.R15 = BitAnd((S.R17 + S.R15), 0xFFFFFFFF)
        -- 0x0002aea0 LW
        S.R12 = S.mem[(S.R15 + (84))] or 0
        -- 0x0002aea4 SLLI
        S.R15 = BitAnd((S.R12 * 512), 0xFFFFFFFF)
        -- 0x0002aea8 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2afec else S.pc = 0x2aeac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ae94] = 6

EsoDoom.AotBlocks[0x2aeac] = function(S)
        -- 0x0002aeac LBU
        do local a = S.R16 + (1); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002aeb0 LBU
        do local a = S.R16 + (3); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002aeb4 LBU
        do local a = S.R16 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002aeb8 LBU
        do local a = S.R16 + (2); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002aebc SLLI
        S.R10 = BitAnd((S.R10 * 256), 0xFFFFFFFF)
        -- 0x0002aec0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002aec4 SLLI
        S.R11 = BitAnd((S.R11 * 256), 0xFFFFFFFF)
        -- 0x0002aec8 SLLI
        S.R15 = BitAnd((S.R12 * 8388608), 0xFFFFFFFF)
        -- 0x0002aecc OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R11, S.R14), 0xFFFFFFFF)
        -- 0x0002aed0 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x0002aed4 LUI
        S.R15 = 0x80000000
        -- 0x0002aed8 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R15), 0xFFFFFFFF)
        -- 0x0002aedc ADDI
        S.R13 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x0002aee0 SLLI
        S.R11 = BitAnd((S.R11 * 65536), 0xFFFFFFFF)
        -- 0x0002aee4 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x0002aee8 SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x0002aeec JAL
        S.R1 = 0x2aef0
        S.pc = 0x29a38
        return
end
EsoDoom.AotBlockInsnCounts[0x2aeac] = 17

EsoDoom.AotBlocks[0x2aef0] = function(S)
        -- 0x0002aef0 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002aef4 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002aef8 LBU
        do local a = S.R16 + (7); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002aefc LBU
        do local a = S.R16 + (8); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002af00 LBU
        do local a = S.R16 + (0); local m = a % 4
          S.R29 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002af04 LBU
        do local a = S.R16 + (1); local m = a % 4
          S.R28 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002af08 LBU
        do local a = S.R16 + (2); local m = a % 4
          S.R6 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002af0c LBU
        do local a = S.R16 + (3); local m = a % 4
          S.R17 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002af10 LBU
        do local a = S.R16 + (4); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002af14 LBU
        do local a = S.R16 + (5); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002af18 LBU
        do local a = S.R16 + (6); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002af1c SB
        do local a = S.R15 + (148)
          local v = S.R14; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x0002af20 SB
        do local a = S.R15 + (140)
          local v = S.R29; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x0002af24 SB
        do local a = S.R15 + (141)
          local v = S.R28; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x0002af28 SB
        do local a = S.R15 + (142)
          local v = S.R6; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x0002af2c SB
        do local a = S.R15 + (143)
          local v = S.R17; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x0002af30 SB
        do local a = S.R15 + (144)
          local v = S.R10; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x0002af34 SB
        do local a = S.R15 + (145)
          local v = S.R11; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x0002af38 SB
        do local a = S.R15 + (146)
          local v = S.R12; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x0002af3c SB
        do local a = S.R15 + (147)
          local v = S.R13; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x0002af40 LBU
        do local a = S.R16 + (9); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002af44 LW
        S.R14 = S.mem[(S.R15 + (96))] or 0
        -- 0x0002af48 SB
        do local a = S.R15 + (149)
          local v = S.R13; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x0002af4c BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2af70 else S.pc = 0x2af50 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2aef0] = 24

EsoDoom.AotBlocks[0x2af50] = function(S)
        -- 0x0002af50 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0002af54 JAL
        S.R1 = 0x2af58
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2af50] = 2

EsoDoom.AotBlocks[0x2af58] = function(S)
        -- 0x0002af58 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002af5c LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002af60 LW
        S.R14 = S.mem[(S.R15 + (96))] or 0
        -- 0x0002af64 REM
        do local a = S.R10; local b = S.R14; local r
          if b == 0 then r = a
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local rem = a % b
            if rem < 0 then rem = rem + 0x100000000 end
            r = rem
          end
          S.R14 = r end
        -- 0x0002af68 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0002af6c SW
        S.mem[(S.R15 + (96))] = S.R14
        -- 0x0002af70 LW
        S.R12 = S.mem[(S.R15 + (104))] or 0
        -- 0x0002af74 SLLI
        S.R14 = BitAnd((S.R12 * 512), 0xFFFFFFFF)
        -- 0x0002af78 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2af88 else S.pc = 0x2af7c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2af58] = 9

EsoDoom.AotBlocks[0x2af70] = function(S)
        -- 0x0002af70 LW
        S.R12 = S.mem[(S.R15 + (104))] or 0
        -- 0x0002af74 SLLI
        S.R14 = BitAnd((S.R12 * 512), 0xFFFFFFFF)
        -- 0x0002af78 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2af88 else S.pc = 0x2af7c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2af70] = 3

EsoDoom.AotBlocks[0x2af7c] = function(S)
        -- 0x0002af7c LW
        S.R14 = S.mem[(S.R3 + (-788))] or 0
        -- 0x0002af80 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0002af84 SW
        S.mem[(S.R3 + (-788))] = S.R14
        -- 0x0002af88 SLLI
        S.R14 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x0002af8c BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2af9c else S.pc = 0x2af90 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2af7c] = 5

EsoDoom.AotBlocks[0x2af88] = function(S)
        -- 0x0002af88 SLLI
        S.R14 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x0002af8c BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2af9c else S.pc = 0x2af90 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2af88] = 2

EsoDoom.AotBlocks[0x2af90] = function(S)
        -- 0x0002af90 LW
        S.R14 = S.mem[(S.R3 + (-792))] or 0
        -- 0x0002af94 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0002af98 SW
        S.mem[(S.R3 + (-792))] = S.R14
        -- 0x0002af9c LBU
        do local a = S.R16 + (5); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002afa0 LBU
        do local a = S.R16 + (4); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002afa4 LUI
        S.R14 = 0xb60b6000
        -- 0x0002afa8 SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x0002afac OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R11), 0xFFFFFFFF)
        -- 0x0002afb0 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002afb4 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x0002afb8 ADDI
        S.R14 = BitAnd((S.R14 + (183)), 0xFFFFFFFF)
        -- 0x0002afbc MULH
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R14 = math.floor(p / 0x100000000) end
        -- 0x0002afc0 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x0002afc4 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0002afc8 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 5), 0xFFFFFFFF)
        -- 0x0002afcc SUB
        S.R14 = BitAnd((S.R14 - S.R11), 0xFFFFFFFF)
        -- 0x0002afd0 SLLI
        S.R14 = BitAnd((S.R14 * 536870912), 0xFFFFFFFF)
        -- 0x0002afd4 SW
        S.mem[(S.R15 + (32))] = S.R14
        -- 0x0002afd8 LBU
        do local a = S.R16 + (8); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002afdc ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x8)
        -- 0x0002afe0 BEQ
        if S.R14 == S.R0 then S.pc = 0x2afec else S.pc = 0x2afe4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2af90] = 21

EsoDoom.AotBlocks[0x2af9c] = function(S)
        -- 0x0002af9c LBU
        do local a = S.R16 + (5); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002afa0 LBU
        do local a = S.R16 + (4); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002afa4 LUI
        S.R14 = 0xb60b6000
        -- 0x0002afa8 SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x0002afac OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R11), 0xFFFFFFFF)
        -- 0x0002afb0 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002afb4 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x0002afb8 ADDI
        S.R14 = BitAnd((S.R14 + (183)), 0xFFFFFFFF)
        -- 0x0002afbc MULH
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R14 = math.floor(p / 0x100000000) end
        -- 0x0002afc0 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x0002afc4 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0002afc8 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 5), 0xFFFFFFFF)
        -- 0x0002afcc SUB
        S.R14 = BitAnd((S.R14 - S.R11), 0xFFFFFFFF)
        -- 0x0002afd0 SLLI
        S.R14 = BitAnd((S.R14 * 536870912), 0xFFFFFFFF)
        -- 0x0002afd4 SW
        S.mem[(S.R15 + (32))] = S.R14
        -- 0x0002afd8 LBU
        do local a = S.R16 + (8); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002afdc ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x8)
        -- 0x0002afe0 BEQ
        if S.R14 == S.R0 then S.pc = 0x2afec else S.pc = 0x2afe4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2af9c] = 18

EsoDoom.AotBlocks[0x2afe4] = function(S)
        -- 0x0002afe4 ORI
        S.R12 = BitAnd(EsoDoom.BitOr(S.R12, 0x20), 0xFFFFFFFF)
        -- 0x0002afe8 SW
        S.mem[(S.R15 + (104))] = S.R12
        -- 0x0002afec LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002aff0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002aff4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2afe4] = 5

EsoDoom.AotBlocks[0x2afec] = function(S)
        -- 0x0002afec LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002aff0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002aff4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2afec] = 3

EsoDoom.AotBlocks[0x2aff8] = function(S)
        -- 0x0002aff8 LW
        S.R10 = S.mem[(S.R3 + (-264))] or 0
        -- 0x0002affc LUI
        S.R15 = 0x49a000
        -- 0x0002b000 ADDI
        S.R15 = BitAnd((S.R15 + (-104)), 0xFFFFFFFF)
        -- 0x0002b004 BGEU
        if S.R10 >= S.R15 then S.pc = 0x2afec else S.pc = 0x2b008 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2aff8] = 4

EsoDoom.AotBlocks[0x2b008] = function(S)
        -- 0x0002b008 ADDI
        S.R11 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0002b00c ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0002b010 JAL
        S.R1 = 0x2b014
        S.pc = 0x4baf8
        return
end
EsoDoom.AotBlockInsnCounts[0x2b008] = 3

EsoDoom.AotBlocks[0x2b014] = function(S)
        -- 0x0002b014 LW
        S.R15 = S.mem[(S.R3 + (-264))] or 0
        -- 0x0002b018 ADDI
        S.R15 = BitAnd((S.R15 + (10)), 0xFFFFFFFF)
        -- 0x0002b01c SW
        S.mem[(S.R3 + (-264))] = S.R15
        -- 0x0002b020 JAL
        S.pc = 0x2afec
        return
end
EsoDoom.AotBlockInsnCounts[0x2b014] = 4

EsoDoom.AotBlocks[0x2b024] = function(S)
        -- 0x0002b024 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x0002b028 SLLI
        S.R12 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x0002b02c LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R31 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002b030 LBU
        do local a = S.R10 + (1); local m = a % 4
          S.R30 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002b034 LBU
        do local a = S.R10 + (2); local m = a % 4
          S.R29 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002b038 LBU
        do local a = S.R10 + (3); local m = a % 4
          S.R28 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002b03c LBU
        do local a = S.R10 + (4); local m = a % 4
          S.R6 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002b040 LBU
        do local a = S.R10 + (5); local m = a % 4
          S.R17 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002b044 ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x0002b048 LUI
        S.R15 = 0x49a000
        -- 0x0002b04c LBU
        do local a = S.R10 + (8); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002b050 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x0002b054 ADDI
        S.R15 = BitAnd((S.R15 + (-244)), 0xFFFFFFFF)
        -- 0x0002b058 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0002b05c SB
        do local a = S.R15 + (7)
          local v = S.R14; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x0002b060 SB
        do local a = S.R15 + (0)
          local v = S.R31; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x0002b064 SB
        do local a = S.R15 + (1)
          local v = S.R30; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x0002b068 SB
        do local a = S.R15 + (2)
          local v = S.R29; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x0002b06c SB
        do local a = S.R15 + (3)
          local v = S.R28; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x0002b070 SB
        do local a = S.R15 + (4)
          local v = S.R6; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x0002b074 SB
        do local a = S.R15 + (5)
          local v = S.R17; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x0002b078 SB
        do local a = S.R15 + (6)
          local v = S.R13; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x0002b07c SB
        do local a = S.R15 + (8)
          local v = S.R11; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x0002b080 LBU
        do local a = S.R10 + (9); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002b084 LW
        S.R14 = S.mem[(S.R3 + (-768))] or 0
        -- 0x0002b088 SB
        do local a = S.R15 + (9)
          local v = S.R13; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x0002b08c BNE
        if S.R14 ~= S.R0 then S.pc = 0x2afec else S.pc = 0x2b090 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b024] = 27

EsoDoom.AotBlocks[0x2b090] = function(S)
        -- 0x0002b090 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002b094 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002b098 JAL
        S.pc = 0x2ab9c
        return
end
EsoDoom.AotBlockInsnCounts[0x2b090] = 3

EsoDoom.AotBlocks[0x2b09c] = function(S)
        -- 0x0002b09c ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002b0a0 JAL
        S.pc = 0x2ae30
        return
end
EsoDoom.AotBlockInsnCounts[0x2b09c] = 2

EsoDoom.AotBlocks[0x2b0a4] = function(S)
        -- 0x0002b0a4 SW
        S.mem[(S.R2 + (12))] = S.R6
        -- 0x0002b0a8 LBU
        do local a = S.R16 + (3); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002b0ac LBU
        do local a = S.R16 + (1); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002b0b0 LBU
        do local a = S.R16 + (2); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002b0b4 LBU
        do local a = S.R16 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002b0b8 SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x0002b0bc SLLI
        S.R12 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x0002b0c0 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R14), 0xFFFFFFFF)
        -- 0x0002b0c4 OR
        S.R12 = BitAnd(EsoDoom.BitOr(S.R12, S.R15), 0xFFFFFFFF)
        -- 0x0002b0c8 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002b0cc SLLI
        S.R12 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x0002b0d0 LUI
        S.R10 = 0x69000
        -- 0x0002b0d4 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x0002b0d8 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x0002b0dc ADDI
        S.R10 = BitAnd((S.R10 + (1924)), 0xFFFFFFFF)
        -- 0x0002b0e0 SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x0002b0e4 JAL
        S.R1 = 0x2b0e8
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x2b0a4] = 17

EsoDoom.AotBlocks[0x2b0e8] = function(S)
        -- 0x0002b0e8 LW
        S.R15 = S.mem[(S.R3 + (-768))] or 0
        -- 0x0002b0ec LUI
        S.R14 = 0x485000
        -- 0x0002b0f0 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002b0f4 LW
        S.R6 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002b0f8 ADDI
        S.R17 = BitAnd((S.R14 + (-1772)), 0xFFFFFFFF)
        -- 0x0002b0fc BEQ
        if S.R15 == S.R0 then S.pc = 0x2b130 else S.pc = 0x2b100 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b0e8] = 6

EsoDoom.AotBlocks[0x2b100] = function(S)
        -- 0x0002b100 LUI
        S.R15 = 0x3000
        -- 0x0002b104 ADD
        S.R15 = BitAnd((S.R17 + S.R15), 0xFFFFFFFF)
        -- 0x0002b108 LW
        S.R15 = S.mem[(S.R15 + (400))] or 0
        -- 0x0002b10c SLLI
        S.R14 = BitAnd((S.R15 * 64), 0xFFFFFFFF)
        -- 0x0002b110 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2afec else S.pc = 0x2b114 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b100] = 5

EsoDoom.AotBlocks[0x2b114] = function(S)
        -- 0x0002b114 LW
        S.R15 = S.mem[(S.R3 + (-1016))] or 0
        -- 0x0002b118 BNE
        if S.R15 ~= S.R0 then S.pc = 0x2ae94 else S.pc = 0x2b11c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b114] = 2

EsoDoom.AotBlocks[0x2b11c] = function(S)
        -- 0x0002b11c ADDI
        S.R15 = BitAnd((S.R0 + (92)), 0xFFFFFFFF)
        -- 0x0002b120 MUL
        do local a = S.R6; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0002b124 ADD
        S.R15 = BitAnd((S.R17 + S.R15), 0xFFFFFFFF)
        -- 0x0002b128 LW
        S.R12 = S.mem[(S.R15 + (84))] or 0
        -- 0x0002b12c JAL
        S.pc = 0x2aeac
        return
end
EsoDoom.AotBlockInsnCounts[0x2b11c] = 5

EsoDoom.AotBlocks[0x2b130] = function(S)
        -- 0x0002b130 LW
        S.R15 = S.mem[(S.R3 + (-1016))] or 0
        -- 0x0002b134 BNE
        if S.R15 ~= S.R0 then S.pc = 0x2ae94 else S.pc = 0x2b138 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b130] = 2

EsoDoom.AotBlocks[0x2b138] = function(S)
        -- 0x0002b138 LUI
        S.R15 = 0x3000
        -- 0x0002b13c ADD
        S.R15 = BitAnd((S.R17 + S.R15), 0xFFFFFFFF)
        -- 0x0002b140 LW
        S.R12 = S.mem[(S.R15 + (400))] or 0
        -- 0x0002b144 JAL
        S.pc = 0x2aeac
        return
end
EsoDoom.AotBlockInsnCounts[0x2b138] = 4

EsoDoom.AotBlocks[0x2b148] = function(S)
        -- 0x0002b148 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0002b14c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0002b150 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0002b154 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0002b158 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0002b15c ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002b160 ADDI
        S.R18 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002b164 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0002b168 ADDI
        S.R19 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002b16c JAL
        S.R1 = 0x2b170
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2b148] = 10

EsoDoom.AotBlocks[0x2b170] = function(S)
        -- 0x0002b170 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002b174 JAL
        S.R1 = 0x2b178
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2b170] = 2

EsoDoom.AotBlocks[0x2b178] = function(S)
        -- 0x0002b178 SUB
        S.R8 = BitAnd((S.R8 - S.R10), 0xFFFFFFFF)
        -- 0x0002b17c SLLI
        S.R8 = BitAnd((S.R8 * 1024), 0xFFFFFFFF)
        -- 0x0002b180 ADD
        S.R12 = BitAnd((S.R8 + S.R19), 0xFFFFFFFF)
        -- 0x0002b184 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002b188 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002b18c ADDI
        S.R13 = BitAnd((S.R0 + (37)), 0xFFFFFFFF)
        -- 0x0002b190 JAL
        S.R1 = 0x2b194
        S.pc = 0x29a38
        return
end
EsoDoom.AotBlockInsnCounts[0x2b178] = 7

EsoDoom.AotBlocks[0x2b184] = function(S)
        -- 0x0002b184 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002b188 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002b18c ADDI
        S.R13 = BitAnd((S.R0 + (37)), 0xFFFFFFFF)
        -- 0x0002b190 JAL
        S.R1 = 0x2b194
        S.pc = 0x29a38
        return
end
EsoDoom.AotBlockInsnCounts[0x2b184] = 4

EsoDoom.AotBlocks[0x2b194] = function(S)
        -- 0x0002b194 LUI
        S.R15 = 0x10000
        -- 0x0002b198 SW
        S.mem[(S.R10 + (80))] = S.R15
        -- 0x0002b19c ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002b1a0 JAL
        S.R1 = 0x2b1a4
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2b194] = 4

EsoDoom.AotBlocks[0x2b1a4] = function(S)
        -- 0x0002b1a4 LW
        S.R15 = S.mem[(S.R9 + (96))] or 0
        -- 0x0002b1a8 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0x3)
        -- 0x0002b1ac SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0002b1b0 BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2b1b8 else S.pc = 0x2b1b4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b1a4] = 4

EsoDoom.AotBlocks[0x2b1b4] = function(S)
        -- 0x0002b1b4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002b1b8 SW
        S.mem[(S.R9 + (96))] = S.R15
        -- 0x0002b1bc LW
        S.R14 = S.mem[(S.R3 + (-412))] or 0
        -- 0x0002b1c0 LUI
        S.R15 = 0x400000
        -- 0x0002b1c4 BEQ
        if S.R14 == S.R15 then S.pc = 0x2b1e4 else S.pc = 0x2b1c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b1b4] = 5

EsoDoom.AotBlocks[0x2b1b8] = function(S)
        -- 0x0002b1b8 SW
        S.mem[(S.R9 + (96))] = S.R15
        -- 0x0002b1bc LW
        S.R14 = S.mem[(S.R3 + (-412))] or 0
        -- 0x0002b1c0 LUI
        S.R15 = 0x400000
        -- 0x0002b1c4 BEQ
        if S.R14 == S.R15 then S.pc = 0x2b1e4 else S.pc = 0x2b1c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b1b8] = 4

EsoDoom.AotBlocks[0x2b1c8] = function(S)
        -- 0x0002b1c8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002b1cc LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002b1d0 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002b1d4 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002b1d8 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002b1dc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002b1e0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b1c8] = 7

EsoDoom.AotBlocks[0x2b1e4] = function(S)
        -- 0x0002b1e4 LUI
        S.R19 = 0x488000
        -- 0x0002b1e8 ADDI
        S.R19 = BitAnd((S.R19 + (-1456)), 0xFFFFFFFF)
        -- 0x0002b1ec ADDI
        S.R18 = BitAnd((S.R0 + (95)), 0xFFFFFFFF)
        -- 0x0002b1f0 SLLI
        S.R8 = BitAnd((S.R18 * 8), 0xFFFFFFFF)
        -- 0x0002b1f4 SUB
        S.R15 = BitAnd((S.R8 - S.R18), 0xFFFFFFFF)
        -- 0x0002b1f8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002b1fc ADD
        S.R15 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x0002b200 LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002b204 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002b208 LW
        S.R12 = S.mem[(S.R15 + (4))] or 0
        -- 0x0002b20c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002b210 SW
        S.mem[(S.R9 + (100))] = S.R15
        -- 0x0002b214 SW
        S.mem[(S.R9 + (96))] = S.R14
        -- 0x0002b218 SW
        S.mem[(S.R9 + (36))] = S.R11
        -- 0x0002b21c SW
        S.mem[(S.R9 + (40))] = S.R12
        -- 0x0002b220 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002b224 BEQ
        if S.R13 == S.R0 then S.pc = 0x2b230 else S.pc = 0x2b228 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b1e4] = 17

EsoDoom.AotBlocks[0x2b1f0] = function(S)
        -- 0x0002b1f0 SLLI
        S.R8 = BitAnd((S.R18 * 8), 0xFFFFFFFF)
        -- 0x0002b1f4 SUB
        S.R15 = BitAnd((S.R8 - S.R18), 0xFFFFFFFF)
        -- 0x0002b1f8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002b1fc ADD
        S.R15 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x0002b200 LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002b204 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002b208 LW
        S.R12 = S.mem[(S.R15 + (4))] or 0
        -- 0x0002b20c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002b210 SW
        S.mem[(S.R9 + (100))] = S.R15
        -- 0x0002b214 SW
        S.mem[(S.R9 + (96))] = S.R14
        -- 0x0002b218 SW
        S.mem[(S.R9 + (36))] = S.R11
        -- 0x0002b21c SW
        S.mem[(S.R9 + (40))] = S.R12
        -- 0x0002b220 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002b224 BEQ
        if S.R13 == S.R0 then S.pc = 0x2b230 else S.pc = 0x2b228 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b1f0] = 14

EsoDoom.AotBlocks[0x2b228] = function(S)
        -- 0x0002b228 JALR
        do local t = S.R13 + (0); S.R1 = 0x2b22c; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b228] = 1

EsoDoom.AotBlocks[0x2b230] = function(S)
        -- 0x0002b230 SUB
        S.R8 = BitAnd((S.R8 - S.R18), 0xFFFFFFFF)
        -- 0x0002b234 SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x0002b238 ADD
        S.R8 = BitAnd((S.R19 + S.R8), 0xFFFFFFFF)
        -- 0x0002b23c BNE
        if S.R14 ~= S.R0 then S.pc = 0x2b1c8 else S.pc = 0x2b240 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b230] = 4

EsoDoom.AotBlocks[0x2b240] = function(S)
        -- 0x0002b240 LW
        S.R18 = S.mem[(S.R8 + (16))] or 0
        -- 0x0002b244 BNE
        if S.R18 ~= S.R0 then S.pc = 0x2b1f0 else S.pc = 0x2b248 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b240] = 2

EsoDoom.AotBlocks[0x2b248] = function(S)
        -- 0x0002b248 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002b24c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002b250 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002b254 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002b258 SW
        S.mem[(S.R9 + (100))] = S.R0
        -- 0x0002b25c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002b260 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002b264 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002b268 JAL
        S.pc = 0x29bcc
        return
end
EsoDoom.AotBlockInsnCounts[0x2b248] = 9

EsoDoom.AotBlocks[0x2b26c] = function(S)
        -- 0x0002b26c ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0002b270 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0002b274 SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x0002b278 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0002b27c SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0002b280 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0002b284 ADDI
        S.R9 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0002b288 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0002b28c ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002b290 ADDI
        S.R19 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002b294 JAL
        S.R1 = 0x2b298
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2b26c] = 11

EsoDoom.AotBlocks[0x2b298] = function(S)
        -- 0x0002b298 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002b29c JAL
        S.R1 = 0x2b2a0
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2b298] = 2

EsoDoom.AotBlocks[0x2b2a0] = function(S)
        -- 0x0002b2a0 LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002b2a4 SUB
        S.R8 = BitAnd((S.R8 - S.R10), 0xFFFFFFFF)
        -- 0x0002b2a8 SLLI
        S.R8 = BitAnd((S.R8 * 1024), 0xFFFFFFFF)
        -- 0x0002b2ac ADD
        S.R12 = BitAnd((S.R8 + S.R12), 0xFFFFFFFF)
        -- 0x0002b2b0 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0002b2b4 ADDI
        S.R13 = BitAnd((S.R0 + (38)), 0xFFFFFFFF)
        -- 0x0002b2b8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002b2bc JAL
        S.R1 = 0x2b2c0
        S.pc = 0x29a38
        return
end
EsoDoom.AotBlockInsnCounts[0x2b2a0] = 8

EsoDoom.AotBlocks[0x2b2c0] = function(S)
        -- 0x0002b2c0 LUI
        S.R15 = 0x20000
        -- 0x0002b2c4 SW
        S.mem[(S.R10 + (80))] = S.R15
        -- 0x0002b2c8 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002b2cc JAL
        S.R1 = 0x2b2d0
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2b2c0] = 4

EsoDoom.AotBlocks[0x2b2d0] = function(S)
        -- 0x0002b2d0 LW
        S.R15 = S.mem[(S.R8 + (96))] or 0
        -- 0x0002b2d4 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0x3)
        -- 0x0002b2d8 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0002b2dc BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2b2e4 else S.pc = 0x2b2e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b2d0] = 4

EsoDoom.AotBlocks[0x2b2e0] = function(S)
        -- 0x0002b2e0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002b2e4 SW
        S.mem[(S.R8 + (96))] = S.R15
        -- 0x0002b2e8 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0002b2ec ADDI
        S.R15 = BitAnd((S.R9 + (-9)), 0xFFFFFFFF)
        -- 0x0002b2f0 BGEU
        if S.R14 >= S.R15 then S.pc = 0x2b3a0 else S.pc = 0x2b2f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b2e0] = 5

EsoDoom.AotBlocks[0x2b2e4] = function(S)
        -- 0x0002b2e4 SW
        S.mem[(S.R8 + (96))] = S.R15
        -- 0x0002b2e8 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0002b2ec ADDI
        S.R15 = BitAnd((S.R9 + (-9)), 0xFFFFFFFF)
        -- 0x0002b2f0 BGEU
        if S.R14 >= S.R15 then S.pc = 0x2b3a0 else S.pc = 0x2b2f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b2e4] = 4

EsoDoom.AotBlocks[0x2b2f4] = function(S)
        -- 0x0002b2f4 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0002b2f8 BGE
        do local a = S.R15; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2b318 else S.pc = 0x2b2fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b2f4] = 2

EsoDoom.AotBlocks[0x2b2fc] = function(S)
        -- 0x0002b2fc LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002b300 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002b304 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002b308 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002b30c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002b310 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002b314 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b2fc] = 7

EsoDoom.AotBlocks[0x2b318] = function(S)
        -- 0x0002b318 LUI
        S.R19 = 0x488000
        -- 0x0002b31c ADDI
        S.R19 = BitAnd((S.R19 + (-1456)), 0xFFFFFFFF)
        -- 0x0002b320 ADDI
        S.R18 = BitAnd((S.R0 + (92)), 0xFFFFFFFF)
        -- 0x0002b324 SLLI
        S.R9 = BitAnd((S.R18 * 8), 0xFFFFFFFF)
        -- 0x0002b328 SUB
        S.R15 = BitAnd((S.R9 - S.R18), 0xFFFFFFFF)
        -- 0x0002b32c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002b330 ADD
        S.R15 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x0002b334 LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002b338 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002b33c LW
        S.R12 = S.mem[(S.R15 + (4))] or 0
        -- 0x0002b340 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002b344 SW
        S.mem[(S.R8 + (100))] = S.R15
        -- 0x0002b348 SW
        S.mem[(S.R8 + (96))] = S.R14
        -- 0x0002b34c SW
        S.mem[(S.R8 + (36))] = S.R11
        -- 0x0002b350 SW
        S.mem[(S.R8 + (40))] = S.R12
        -- 0x0002b354 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002b358 BEQ
        if S.R13 == S.R0 then S.pc = 0x2b364 else S.pc = 0x2b35c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b318] = 17

EsoDoom.AotBlocks[0x2b324] = function(S)
        -- 0x0002b324 SLLI
        S.R9 = BitAnd((S.R18 * 8), 0xFFFFFFFF)
        -- 0x0002b328 SUB
        S.R15 = BitAnd((S.R9 - S.R18), 0xFFFFFFFF)
        -- 0x0002b32c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002b330 ADD
        S.R15 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x0002b334 LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002b338 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002b33c LW
        S.R12 = S.mem[(S.R15 + (4))] or 0
        -- 0x0002b340 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002b344 SW
        S.mem[(S.R8 + (100))] = S.R15
        -- 0x0002b348 SW
        S.mem[(S.R8 + (96))] = S.R14
        -- 0x0002b34c SW
        S.mem[(S.R8 + (36))] = S.R11
        -- 0x0002b350 SW
        S.mem[(S.R8 + (40))] = S.R12
        -- 0x0002b354 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002b358 BEQ
        if S.R13 == S.R0 then S.pc = 0x2b364 else S.pc = 0x2b35c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b324] = 14

EsoDoom.AotBlocks[0x2b35c] = function(S)
        -- 0x0002b35c JALR
        do local t = S.R13 + (0); S.R1 = 0x2b360; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b35c] = 1

EsoDoom.AotBlocks[0x2b364] = function(S)
        -- 0x0002b364 SUB
        S.R9 = BitAnd((S.R9 - S.R18), 0xFFFFFFFF)
        -- 0x0002b368 SLLI
        S.R9 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x0002b36c ADD
        S.R9 = BitAnd((S.R19 + S.R9), 0xFFFFFFFF)
        -- 0x0002b370 BNE
        if S.R14 ~= S.R0 then S.pc = 0x2b2fc else S.pc = 0x2b374 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b364] = 4

EsoDoom.AotBlocks[0x2b374] = function(S)
        -- 0x0002b374 LW
        S.R18 = S.mem[(S.R9 + (16))] or 0
        -- 0x0002b378 BNE
        if S.R18 ~= S.R0 then S.pc = 0x2b324 else S.pc = 0x2b37c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b374] = 2

EsoDoom.AotBlocks[0x2b37c] = function(S)
        -- 0x0002b37c SW
        S.mem[(S.R8 + (100))] = S.R0
        -- 0x0002b380 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002b384 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002b388 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002b38c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002b390 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002b394 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002b398 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002b39c JAL
        S.pc = 0x29bcc
        return
end
EsoDoom.AotBlockInsnCounts[0x2b37c] = 9

EsoDoom.AotBlocks[0x2b3a0] = function(S)
        -- 0x0002b3a0 LUI
        S.R19 = 0x488000
        -- 0x0002b3a4 ADDI
        S.R19 = BitAnd((S.R19 + (-1456)), 0xFFFFFFFF)
        -- 0x0002b3a8 ADDI
        S.R18 = BitAnd((S.R0 + (91)), 0xFFFFFFFF)
        -- 0x0002b3ac SLLI
        S.R9 = BitAnd((S.R18 * 8), 0xFFFFFFFF)
        -- 0x0002b3b0 SUB
        S.R15 = BitAnd((S.R9 - S.R18), 0xFFFFFFFF)
        -- 0x0002b3b4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002b3b8 ADD
        S.R15 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x0002b3bc LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002b3c0 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002b3c4 LW
        S.R12 = S.mem[(S.R15 + (4))] or 0
        -- 0x0002b3c8 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002b3cc SW
        S.mem[(S.R8 + (100))] = S.R15
        -- 0x0002b3d0 SW
        S.mem[(S.R8 + (96))] = S.R14
        -- 0x0002b3d4 SW
        S.mem[(S.R8 + (36))] = S.R11
        -- 0x0002b3d8 SW
        S.mem[(S.R8 + (40))] = S.R12
        -- 0x0002b3dc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002b3e0 BEQ
        if S.R13 == S.R0 then S.pc = 0x2b3ec else S.pc = 0x2b3e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b3a0] = 17

EsoDoom.AotBlocks[0x2b3ac] = function(S)
        -- 0x0002b3ac SLLI
        S.R9 = BitAnd((S.R18 * 8), 0xFFFFFFFF)
        -- 0x0002b3b0 SUB
        S.R15 = BitAnd((S.R9 - S.R18), 0xFFFFFFFF)
        -- 0x0002b3b4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002b3b8 ADD
        S.R15 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x0002b3bc LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002b3c0 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002b3c4 LW
        S.R12 = S.mem[(S.R15 + (4))] or 0
        -- 0x0002b3c8 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002b3cc SW
        S.mem[(S.R8 + (100))] = S.R15
        -- 0x0002b3d0 SW
        S.mem[(S.R8 + (96))] = S.R14
        -- 0x0002b3d4 SW
        S.mem[(S.R8 + (36))] = S.R11
        -- 0x0002b3d8 SW
        S.mem[(S.R8 + (40))] = S.R12
        -- 0x0002b3dc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002b3e0 BEQ
        if S.R13 == S.R0 then S.pc = 0x2b3ec else S.pc = 0x2b3e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b3ac] = 14

EsoDoom.AotBlocks[0x2b3e4] = function(S)
        -- 0x0002b3e4 JALR
        do local t = S.R13 + (0); S.R1 = 0x2b3e8; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b3e4] = 1

EsoDoom.AotBlocks[0x2b3ec] = function(S)
        -- 0x0002b3ec SUB
        S.R9 = BitAnd((S.R9 - S.R18), 0xFFFFFFFF)
        -- 0x0002b3f0 SLLI
        S.R9 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x0002b3f4 ADD
        S.R9 = BitAnd((S.R19 + S.R9), 0xFFFFFFFF)
        -- 0x0002b3f8 BNE
        if S.R14 ~= S.R0 then S.pc = 0x2b2fc else S.pc = 0x2b3fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b3ec] = 4

EsoDoom.AotBlocks[0x2b3fc] = function(S)
        -- 0x0002b3fc LW
        S.R18 = S.mem[(S.R9 + (16))] or 0
        -- 0x0002b400 BNE
        if S.R18 ~= S.R0 then S.pc = 0x2b3ac else S.pc = 0x2b404 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b3fc] = 2

EsoDoom.AotBlocks[0x2b404] = function(S)
        -- 0x0002b404 JAL
        S.pc = 0x2b37c
        return
end
EsoDoom.AotBlockInsnCounts[0x2b404] = 1

EsoDoom.AotBlocks[0x2b408] = function(S)
        -- 0x0002b408 BEQ
        if S.R10 == S.R0 then S.pc = 0x2b410 else S.pc = 0x2b40c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b408] = 1

EsoDoom.AotBlocks[0x2b40c] = function(S)
        -- 0x0002b40c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b40c] = 1

EsoDoom.AotBlocks[0x2b410] = function(S)
        -- 0x0002b410 LUI
        S.R10 = 0x499000
        -- 0x0002b414 ADDI
        S.R10 = BitAnd((S.R10 + (1696)), 0xFFFFFFFF)
        -- 0x0002b418 SW
        S.mem[(S.R10 + (12))] = S.R0
        -- 0x0002b41c SW
        S.mem[(S.R10 + (16))] = S.R0
        -- 0x0002b420 SW
        S.mem[(S.R10 + (20))] = S.R0
        -- 0x0002b424 SW
        S.mem[(S.R10 + (104))] = S.R0
        -- 0x0002b428 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b410] = 7

EsoDoom.AotBlocks[0x2b42c] = function(S)
        -- 0x0002b42c ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0002b430 LW
        S.R14 = S.mem[(S.R10 + (20))] or 0
        -- 0x0002b434 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0002b438 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002b43c SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0002b440 LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x0002b444 ADDI
        S.R18 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002b448 LW
        S.R11 = S.mem[(S.R9 + (16))] or 0
        -- 0x0002b44c ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002b450 LUI
        S.R12 = 0x200000
        -- 0x0002b454 ADD
        S.R12 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0002b458 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0002b45c SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0002b460 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0002b464 JAL
        S.R1 = 0x2b468
        S.pc = 0x29a38
        return
end
EsoDoom.AotBlockInsnCounts[0x2b42c] = 15

EsoDoom.AotBlocks[0x2b468] = function(S)
        -- 0x0002b468 LW
        S.R13 = S.mem[(S.R18 + (16))] or 0
        -- 0x0002b46c LW
        S.R12 = S.mem[(S.R18 + (12))] or 0
        -- 0x0002b470 LW
        S.R11 = S.mem[(S.R9 + (16))] or 0
        -- 0x0002b474 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002b478 LW
        S.R10 = S.mem[(S.R9 + (12))] or 0
        -- 0x0002b47c SW
        S.mem[(S.R8 + (120))] = S.R9
        -- 0x0002b480 JAL
        S.R1 = 0x2b484
        S.pc = 0x3c1a4
        return
end
EsoDoom.AotBlockInsnCounts[0x2b468] = 7

EsoDoom.AotBlocks[0x2b484] = function(S)
        -- 0x0002b484 LW
        S.R14 = S.mem[(S.R18 + (104))] or 0
        -- 0x0002b488 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002b48c SLLI
        S.R13 = BitAnd((S.R14 * 8192), 0xFFFFFFFF)
        -- 0x0002b490 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2b5a4 else S.pc = 0x2b494 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b484] = 4

EsoDoom.AotBlocks[0x2b494] = function(S)
        -- 0x0002b494 LW
        S.R14 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x0002b498 LW
        S.R13 = S.mem[(S.R8 + (92))] or 0
        -- 0x0002b49c SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R15, 19), 0xFFFFFFFF)
        -- 0x0002b4a0 SLLI
        S.R19 = BitAnd((S.R19 * 4), 0xFFFFFFFF)
        -- 0x0002b4a4 SW
        S.mem[(S.R8 + (32))] = S.R15
        -- 0x0002b4a8 ADD
        S.R15 = BitAnd((S.R14 + S.R19), 0xFFFFFFFF)
        -- 0x0002b4ac LW
        S.R10 = S.mem[(S.R13 + (60))] or 0
        -- 0x0002b4b0 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002b4b4 JAL
        S.R1 = 0x2b4b8
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x2b494] = 9

EsoDoom.AotBlocks[0x2b4b8] = function(S)
        -- 0x0002b4b8 LW
        S.R14 = S.mem[(S.R8 + (92))] or 0
        -- 0x0002b4bc LUI
        S.R15 = 0x6e000
        -- 0x0002b4c0 ADDI
        S.R15 = BitAnd((S.R15 + (-1044)), 0xFFFFFFFF)
        -- 0x0002b4c4 ADD
        S.R15 = BitAnd((S.R15 + S.R19), 0xFFFFFFFF)
        -- 0x0002b4c8 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002b4cc SW
        S.mem[(S.R8 + (72))] = S.R10
        -- 0x0002b4d0 LW
        S.R10 = S.mem[(S.R14 + (60))] or 0
        -- 0x0002b4d4 JAL
        S.R1 = 0x2b4d8
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x2b4b8] = 8

EsoDoom.AotBlocks[0x2b4d8] = function(S)
        -- 0x0002b4d8 LW
        S.R14 = S.mem[(S.R9 + (16))] or 0
        -- 0x0002b4dc LW
        S.R15 = S.mem[(S.R9 + (12))] or 0
        -- 0x0002b4e0 LW
        S.R11 = S.mem[(S.R18 + (16))] or 0
        -- 0x0002b4e4 SW
        S.mem[(S.R8 + (76))] = S.R10
        -- 0x0002b4e8 LW
        S.R10 = S.mem[(S.R18 + (12))] or 0
        -- 0x0002b4ec SUB
        S.R11 = BitAnd((S.R11 - S.R14), 0xFFFFFFFF)
        -- 0x0002b4f0 SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x0002b4f4 JAL
        S.R1 = 0x2b4f8
        S.pc = 0x28624
        return
end
EsoDoom.AotBlockInsnCounts[0x2b4d8] = 8

EsoDoom.AotBlocks[0x2b4f8] = function(S)
        -- 0x0002b4f8 LW
        S.R14 = S.mem[(S.R8 + (92))] or 0
        -- 0x0002b4fc LW
        S.R15 = S.mem[(S.R18 + (20))] or 0
        -- 0x0002b500 LW
        S.R13 = S.mem[(S.R9 + (20))] or 0
        -- 0x0002b504 LW
        S.R14 = S.mem[(S.R14 + (60))] or 0
        -- 0x0002b508 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x0002b50c DIV
        do local a = S.R10; local b = S.R14; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R10 = r end
        -- 0x0002b510 BLT
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2b518 else S.pc = 0x2b514 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b4f8] = 7

EsoDoom.AotBlocks[0x2b514] = function(S)
        -- 0x0002b514 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002b518 DIV
        do local a = S.R15; local b = S.R10; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R15 = r end
        -- 0x0002b51c SW
        S.mem[(S.R8 + (80))] = S.R15
        -- 0x0002b520 JAL
        S.R1 = 0x2b524
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2b514] = 4

EsoDoom.AotBlocks[0x2b518] = function(S)
        -- 0x0002b518 DIV
        do local a = S.R15; local b = S.R10; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R15 = r end
        -- 0x0002b51c SW
        S.mem[(S.R8 + (80))] = S.R15
        -- 0x0002b520 JAL
        S.R1 = 0x2b524
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2b518] = 3

EsoDoom.AotBlocks[0x2b524] = function(S)
        -- 0x0002b524 LW
        S.R15 = S.mem[(S.R8 + (96))] or 0
        -- 0x0002b528 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0x3)
        -- 0x0002b52c SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0002b530 BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2b538 else S.pc = 0x2b534 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b524] = 4

EsoDoom.AotBlocks[0x2b534] = function(S)
        -- 0x0002b534 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002b538 LW
        S.R11 = S.mem[(S.R8 + (72))] or 0
        -- 0x0002b53c LW
        S.R12 = S.mem[(S.R8 + (76))] or 0
        -- 0x0002b540 LW
        S.R14 = S.mem[(S.R8 + (80))] or 0
        -- 0x0002b544 LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x0002b548 LW
        S.R13 = S.mem[(S.R8 + (16))] or 0
        -- 0x0002b54c SW
        S.mem[(S.R8 + (96))] = S.R15
        -- 0x0002b550 LW
        S.R15 = S.mem[(S.R8 + (20))] or 0
        -- 0x0002b554 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 1), 0xFFFFFFFF)
        -- 0x0002b558 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 1), 0xFFFFFFFF)
        -- 0x0002b55c SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 1), 0xFFFFFFFF)
        -- 0x0002b560 ADD
        S.R11 = BitAnd((S.R11 + S.R10), 0xFFFFFFFF)
        -- 0x0002b564 ADD
        S.R12 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x0002b568 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002b56c SW
        S.mem[(S.R8 + (12))] = S.R11
        -- 0x0002b570 SW
        S.mem[(S.R8 + (16))] = S.R12
        -- 0x0002b574 SW
        S.mem[(S.R8 + (20))] = S.R15
        -- 0x0002b578 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002b57c JAL
        S.R1 = 0x2b580
        S.pc = 0x27e4c
        return
end
EsoDoom.AotBlockInsnCounts[0x2b534] = 19

EsoDoom.AotBlocks[0x2b538] = function(S)
        -- 0x0002b538 LW
        S.R11 = S.mem[(S.R8 + (72))] or 0
        -- 0x0002b53c LW
        S.R12 = S.mem[(S.R8 + (76))] or 0
        -- 0x0002b540 LW
        S.R14 = S.mem[(S.R8 + (80))] or 0
        -- 0x0002b544 LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x0002b548 LW
        S.R13 = S.mem[(S.R8 + (16))] or 0
        -- 0x0002b54c SW
        S.mem[(S.R8 + (96))] = S.R15
        -- 0x0002b550 LW
        S.R15 = S.mem[(S.R8 + (20))] or 0
        -- 0x0002b554 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 1), 0xFFFFFFFF)
        -- 0x0002b558 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 1), 0xFFFFFFFF)
        -- 0x0002b55c SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 1), 0xFFFFFFFF)
        -- 0x0002b560 ADD
        S.R11 = BitAnd((S.R11 + S.R10), 0xFFFFFFFF)
        -- 0x0002b564 ADD
        S.R12 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x0002b568 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002b56c SW
        S.mem[(S.R8 + (12))] = S.R11
        -- 0x0002b570 SW
        S.mem[(S.R8 + (16))] = S.R12
        -- 0x0002b574 SW
        S.mem[(S.R8 + (20))] = S.R15
        -- 0x0002b578 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002b57c JAL
        S.R1 = 0x2b580
        S.pc = 0x27e4c
        return
end
EsoDoom.AotBlockInsnCounts[0x2b538] = 18

EsoDoom.AotBlocks[0x2b580] = function(S)
        -- 0x0002b580 BEQ
        if S.R10 == S.R0 then S.pc = 0x2b5c8 else S.pc = 0x2b584 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b580] = 1

EsoDoom.AotBlocks[0x2b584] = function(S)
        -- 0x0002b584 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002b588 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002b58c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002b590 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002b594 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002b598 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002b59c ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002b5a0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b584] = 8

EsoDoom.AotBlocks[0x2b5a4] = function(S)
        -- 0x0002b5a4 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0002b5a8 JAL
        S.R1 = 0x2b5ac
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2b5a4] = 2

EsoDoom.AotBlocks[0x2b5ac] = function(S)
        -- 0x0002b5ac ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002b5b0 JAL
        S.R1 = 0x2b5b4
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2b5ac] = 2

EsoDoom.AotBlocks[0x2b5b4] = function(S)
        -- 0x0002b5b4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002b5b8 SUB
        S.R19 = BitAnd((S.R19 - S.R10), 0xFFFFFFFF)
        -- 0x0002b5bc SLLI
        S.R19 = BitAnd((S.R19 * 1048576), 0xFFFFFFFF)
        -- 0x0002b5c0 ADD
        S.R15 = BitAnd((S.R15 + S.R19), 0xFFFFFFFF)
        -- 0x0002b5c4 JAL
        S.pc = 0x2b494
        return
end
EsoDoom.AotBlockInsnCounts[0x2b5b4] = 5

EsoDoom.AotBlocks[0x2b5c8] = function(S)
        -- 0x0002b5c8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002b5cc JAL
        S.R1 = 0x2b5d0
        S.pc = 0x29ea4
        return
end
EsoDoom.AotBlockInsnCounts[0x2b5c8] = 2

EsoDoom.AotBlocks[0x2b5d0] = function(S)
        -- 0x0002b5d0 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002b5d4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002b5d8 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002b5dc LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002b5e0 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002b5e4 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002b5e8 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002b5ec JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b5d0] = 8

EsoDoom.AotBlocks[0x2b5f0] = function(S)
        -- 0x0002b5f0 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0002b5f4 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0002b5f8 LW
        S.R19 = S.mem[(S.R10 + (32))] or 0
        -- 0x0002b5fc SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0002b600 LUI
        S.R12 = 0x4000000
        -- 0x0002b604 ADDI
        S.R20 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002b608 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0002b60c SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0002b610 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0002b614 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0002b618 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0002b61c ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002b620 JAL
        S.R1 = 0x2b624
        S.pc = 0x282e4
        return
end
EsoDoom.AotBlockInsnCounts[0x2b5f0] = 13

EsoDoom.AotBlocks[0x2b624] = function(S)
        -- 0x0002b624 LW
        S.R15 = S.mem[(S.R3 + (-396))] or 0
        -- 0x0002b628 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002b62c BEQ
        if S.R15 == S.R0 then S.pc = 0x2b75c else S.pc = 0x2b630 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b624] = 3

EsoDoom.AotBlocks[0x2b630] = function(S)
        -- 0x0002b630 LW
        S.R12 = S.mem[(S.R9 + (20))] or 0
        -- 0x0002b634 LW
        S.R11 = S.mem[(S.R9 + (16))] or 0
        -- 0x0002b638 LW
        S.R10 = S.mem[(S.R9 + (12))] or 0
        -- 0x0002b63c LUI
        S.R15 = 0x200000
        -- 0x0002b640 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0002b644 ADDI
        S.R13 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0002b648 JAL
        S.R1 = 0x2b64c
        S.pc = 0x29a38
        return
end
EsoDoom.AotBlockInsnCounts[0x2b630] = 7

EsoDoom.AotBlocks[0x2b64c] = function(S)
        -- 0x0002b64c LW
        S.R15 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x0002b650 LW
        S.R14 = S.mem[(S.R10 + (92))] or 0
        -- 0x0002b654 SW
        S.mem[(S.R10 + (120))] = S.R9
        -- 0x0002b658 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R19, 19), 0xFFFFFFFF)
        -- 0x0002b65c SLLI
        S.R9 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x0002b660 SW
        S.mem[(S.R10 + (32))] = S.R19
        -- 0x0002b664 ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x0002b668 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002b66c LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002b670 LW
        S.R10 = S.mem[(S.R14 + (60))] or 0
        -- 0x0002b674 JAL
        S.R1 = 0x2b678
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x2b64c] = 11

EsoDoom.AotBlocks[0x2b678] = function(S)
        -- 0x0002b678 LW
        S.R13 = S.mem[(S.R8 + (92))] or 0
        -- 0x0002b67c LUI
        S.R15 = 0x6e000
        -- 0x0002b680 ADDI
        S.R15 = BitAnd((S.R15 + (-1044)), 0xFFFFFFFF)
        -- 0x0002b684 ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x0002b688 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002b68c LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002b690 LW
        S.R10 = S.mem[(S.R13 + (60))] or 0
        -- 0x0002b694 SW
        S.mem[(S.R8 + (72))] = S.R14
        -- 0x0002b698 JAL
        S.R1 = 0x2b69c
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x2b678] = 9

EsoDoom.AotBlocks[0x2b69c] = function(S)
        -- 0x0002b69c LW
        S.R15 = S.mem[(S.R8 + (92))] or 0
        -- 0x0002b6a0 SW
        S.mem[(S.R8 + (76))] = S.R10
        -- 0x0002b6a4 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002b6a8 LW
        S.R10 = S.mem[(S.R15 + (60))] or 0
        -- 0x0002b6ac JAL
        S.R1 = 0x2b6b0
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x2b69c] = 5

EsoDoom.AotBlocks[0x2b6b0] = function(S)
        -- 0x0002b6b0 SW
        S.mem[(S.R8 + (80))] = S.R10
        -- 0x0002b6b4 JAL
        S.R1 = 0x2b6b8
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2b6b0] = 2

EsoDoom.AotBlocks[0x2b6b8] = function(S)
        -- 0x0002b6b8 LW
        S.R15 = S.mem[(S.R8 + (96))] or 0
        -- 0x0002b6bc ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0x3)
        -- 0x0002b6c0 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0002b6c4 BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2b6cc else S.pc = 0x2b6c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b6b8] = 4

EsoDoom.AotBlocks[0x2b6c8] = function(S)
        -- 0x0002b6c8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002b6cc LW
        S.R11 = S.mem[(S.R8 + (72))] or 0
        -- 0x0002b6d0 LW
        S.R12 = S.mem[(S.R8 + (76))] or 0
        -- 0x0002b6d4 LW
        S.R14 = S.mem[(S.R8 + (80))] or 0
        -- 0x0002b6d8 LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x0002b6dc LW
        S.R13 = S.mem[(S.R8 + (16))] or 0
        -- 0x0002b6e0 SW
        S.mem[(S.R8 + (96))] = S.R15
        -- 0x0002b6e4 LW
        S.R15 = S.mem[(S.R8 + (20))] or 0
        -- 0x0002b6e8 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 1), 0xFFFFFFFF)
        -- 0x0002b6ec SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 1), 0xFFFFFFFF)
        -- 0x0002b6f0 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 1), 0xFFFFFFFF)
        -- 0x0002b6f4 ADD
        S.R11 = BitAnd((S.R11 + S.R10), 0xFFFFFFFF)
        -- 0x0002b6f8 ADD
        S.R12 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x0002b6fc ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002b700 SW
        S.mem[(S.R8 + (12))] = S.R11
        -- 0x0002b704 SW
        S.mem[(S.R8 + (16))] = S.R12
        -- 0x0002b708 SW
        S.mem[(S.R8 + (20))] = S.R15
        -- 0x0002b70c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002b710 JAL
        S.R1 = 0x2b714
        S.pc = 0x27e4c
        return
end
EsoDoom.AotBlockInsnCounts[0x2b6c8] = 19

EsoDoom.AotBlocks[0x2b6cc] = function(S)
        -- 0x0002b6cc LW
        S.R11 = S.mem[(S.R8 + (72))] or 0
        -- 0x0002b6d0 LW
        S.R12 = S.mem[(S.R8 + (76))] or 0
        -- 0x0002b6d4 LW
        S.R14 = S.mem[(S.R8 + (80))] or 0
        -- 0x0002b6d8 LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x0002b6dc LW
        S.R13 = S.mem[(S.R8 + (16))] or 0
        -- 0x0002b6e0 SW
        S.mem[(S.R8 + (96))] = S.R15
        -- 0x0002b6e4 LW
        S.R15 = S.mem[(S.R8 + (20))] or 0
        -- 0x0002b6e8 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 1), 0xFFFFFFFF)
        -- 0x0002b6ec SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 1), 0xFFFFFFFF)
        -- 0x0002b6f0 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 1), 0xFFFFFFFF)
        -- 0x0002b6f4 ADD
        S.R11 = BitAnd((S.R11 + S.R10), 0xFFFFFFFF)
        -- 0x0002b6f8 ADD
        S.R12 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x0002b6fc ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002b700 SW
        S.mem[(S.R8 + (12))] = S.R11
        -- 0x0002b704 SW
        S.mem[(S.R8 + (16))] = S.R12
        -- 0x0002b708 SW
        S.mem[(S.R8 + (20))] = S.R15
        -- 0x0002b70c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002b710 JAL
        S.R1 = 0x2b714
        S.pc = 0x27e4c
        return
end
EsoDoom.AotBlockInsnCounts[0x2b6cc] = 18

EsoDoom.AotBlocks[0x2b714] = function(S)
        -- 0x0002b714 BEQ
        if S.R10 == S.R0 then S.pc = 0x2b738 else S.pc = 0x2b718 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b714] = 1

EsoDoom.AotBlocks[0x2b718] = function(S)
        -- 0x0002b718 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002b71c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002b720 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002b724 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002b728 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002b72c LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002b730 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002b734 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b718] = 8

EsoDoom.AotBlocks[0x2b738] = function(S)
        -- 0x0002b738 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002b73c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002b740 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002b744 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002b748 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002b74c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002b750 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002b754 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002b758 JAL
        S.pc = 0x29ea4
        return
end
EsoDoom.AotBlockInsnCounts[0x2b738] = 9

EsoDoom.AotBlocks[0x2b75c] = function(S)
        -- 0x0002b75c LUI
        S.R12 = 0x4000000
        -- 0x0002b760 ADD
        S.R11 = BitAnd((S.R19 + S.R12), 0xFFFFFFFF)
        -- 0x0002b764 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002b768 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0002b76c JAL
        S.R1 = 0x2b770
        S.pc = 0x282e4
        return
end
EsoDoom.AotBlockInsnCounts[0x2b75c] = 5

EsoDoom.AotBlocks[0x2b770] = function(S)
        -- 0x0002b770 LW
        S.R15 = S.mem[(S.R3 + (-396))] or 0
        -- 0x0002b774 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002b778 LUI
        S.R12 = 0x4000000
        -- 0x0002b77c BEQ
        if S.R15 == S.R0 then S.pc = 0x2b788 else S.pc = 0x2b780 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b770] = 4

EsoDoom.AotBlocks[0x2b780] = function(S)
        -- 0x0002b780 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002b784 JAL
        S.pc = 0x2b630
        return
end
EsoDoom.AotBlockInsnCounts[0x2b780] = 2

EsoDoom.AotBlocks[0x2b788] = function(S)
        -- 0x0002b788 SUB
        S.R19 = BitAnd((S.R19 - S.R12), 0xFFFFFFFF)
        -- 0x0002b78c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0002b790 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002b794 JAL
        S.R1 = 0x2b798
        S.pc = 0x282e4
        return
end
EsoDoom.AotBlockInsnCounts[0x2b788] = 4

EsoDoom.AotBlocks[0x2b798] = function(S)
        -- 0x0002b798 LW
        S.R15 = S.mem[(S.R3 + (-396))] or 0
        -- 0x0002b79c ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002b7a0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x2b630 else S.pc = 0x2b7a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b798] = 3

EsoDoom.AotBlocks[0x2b7a4] = function(S)
        -- 0x0002b7a4 LW
        S.R19 = S.mem[(S.R9 + (32))] or 0
        -- 0x0002b7a8 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002b7ac JAL
        S.pc = 0x2b630
        return
end
EsoDoom.AotBlockInsnCounts[0x2b7a4] = 3

EsoDoom.AotBlocks[0x2b7b0] = function(S)
        -- 0x0002b7b0 LW
        S.R14 = S.mem[(S.R10 + (36))] or 0
        -- 0x0002b7b4 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0002b7b8 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0002b7bc ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002b7c0 ADDI
        S.R16 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002b7c4 BEQ
        if S.R14 == S.R15 then S.pc = 0x2b8a8 else S.pc = 0x2b7c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b7b0] = 6

EsoDoom.AotBlocks[0x2b7c8] = function(S)
        -- 0x0002b7c8 ADDI
        S.R17 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0002b7cc BEQ
        if S.R14 == S.R17 then S.pc = 0x2b880 else S.pc = 0x2b7d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b7c8] = 2

EsoDoom.AotBlocks[0x2b7d0] = function(S)
        -- 0x0002b7d0 BNE
        if S.R14 ~= S.R0 then S.pc = 0x2b874 else S.pc = 0x2b7d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b7d0] = 1

EsoDoom.AotBlocks[0x2b7d4] = function(S)
        -- 0x0002b7d4 LW
        S.R13 = S.mem[(S.R10 + (44))] or 0
        -- 0x0002b7d8 LW
        S.R12 = S.mem[(S.R10 + (24))] or 0
        -- 0x0002b7dc LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x0002b7e0 LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x0002b7e4 SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x0002b7e8 JAL
        S.R1 = 0x2b7ec
        S.pc = 0x2409c
        return
end
EsoDoom.AotBlockInsnCounts[0x2b7d4] = 6

EsoDoom.AotBlocks[0x2b7ec] = function(S)
        -- 0x0002b7ec ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002b7f0 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002b7f4 ADDI
        S.R17 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0002b7f8 BEQ
        if S.R10 == S.R15 then S.pc = 0x2b8ec else S.pc = 0x2b7fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b7ec] = 4

EsoDoom.AotBlocks[0x2b7fc] = function(S)
        -- 0x0002b7fc BNE
        if S.R10 ~= S.R17 then S.pc = 0x2b874 else S.pc = 0x2b800 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b7fc] = 1

EsoDoom.AotBlocks[0x2b800] = function(S)
        -- 0x0002b800 LW
        S.R12 = S.mem[(S.R16 + (28))] or 0
        -- 0x0002b804 LW
        S.R14 = S.mem[(S.R16 + (52))] or 0
        -- 0x0002b808 SW
        S.mem[(S.R16 + (36))] = S.R10
        -- 0x0002b80c ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0002b810 SW
        S.mem[(S.R16 + (32))] = S.R12
        -- 0x0002b814 BLTU
        if S.R13 < S.R14 then S.pc = 0x2b8f8 else S.pc = 0x2b818 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b800] = 6

EsoDoom.AotBlocks[0x2b818] = function(S)
        -- 0x0002b818 BGEU
        if S.R15 >= S.R14 then S.pc = 0x2b8fc else S.pc = 0x2b81c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b818] = 1

EsoDoom.AotBlocks[0x2b81c] = function(S)
        -- 0x0002b81c LUI
        S.R11 = 0x49a000
        -- 0x0002b820 ADDI
        S.R11 = BitAnd((S.R11 + (-452)), 0xFFFFFFFF)
        -- 0x0002b824 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002b828 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002b82c ADDI
        S.R12 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x0002b830 JAL
        S.pc = 0x2b83c
        return
end
EsoDoom.AotBlockInsnCounts[0x2b81c] = 6

EsoDoom.AotBlocks[0x2b834] = function(S)
        -- 0x0002b834 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0002b838 BEQ
        if S.R14 == S.R12 then S.pc = 0x2b938 else S.pc = 0x2b83c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b834] = 2

EsoDoom.AotBlocks[0x2b83c] = function(S)
        -- 0x0002b83c LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002b840 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0002b844 BNE
        if S.R16 ~= S.R13 then S.pc = 0x2b834 else S.pc = 0x2b848 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b83c] = 3

EsoDoom.AotBlocks[0x2b848] = function(S)
        -- 0x0002b848 LW
        S.R15 = S.mem[(S.R16 + (12))] or 0
        -- 0x0002b84c SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0002b850 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0002b854 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0002b858 SW
        S.mem[(S.R15 + (76))] = S.R0
        -- 0x0002b85c JAL
        S.R1 = 0x2b860
        S.pc = 0x39034
        return
end
EsoDoom.AotBlockInsnCounts[0x2b848] = 6

EsoDoom.AotBlocks[0x2b860] = function(S)
        -- 0x0002b860 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002b864 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002b868 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0002b86c ADD
        S.R11 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x0002b870 SW
        S.mem[(S.R11 + (0))] = S.R0
        -- 0x0002b874 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002b878 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002b87c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b860] = 8

EsoDoom.AotBlocks[0x2b874] = function(S)
        -- 0x0002b874 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002b878 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002b87c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b874] = 3

EsoDoom.AotBlocks[0x2b880] = function(S)
        -- 0x0002b880 LW
        S.R14 = S.mem[(S.R10 + (32))] or 0
        -- 0x0002b884 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0002b888 SW
        S.mem[(S.R10 + (32))] = S.R14
        -- 0x0002b88c BNE
        if S.R14 ~= S.R0 then S.pc = 0x2b874 else S.pc = 0x2b890 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b880] = 4

EsoDoom.AotBlocks[0x2b890] = function(S)
        -- 0x0002b890 LW
        S.R13 = S.mem[(S.R10 + (12))] or 0
        -- 0x0002b894 LW
        S.R14 = S.mem[(S.R10 + (20))] or 0
        -- 0x0002b898 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x0002b89c BEQ
        if S.R13 == S.R14 then S.pc = 0x2b930 else S.pc = 0x2b8a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b890] = 4

EsoDoom.AotBlocks[0x2b8a0] = function(S)
        -- 0x0002b8a0 SW
        S.mem[(S.R10 + (36))] = S.R15
        -- 0x0002b8a4 JAL
        S.pc = 0x2b874
        return
end
EsoDoom.AotBlockInsnCounts[0x2b8a0] = 2

EsoDoom.AotBlocks[0x2b8a8] = function(S)
        -- 0x0002b8a8 LW
        S.R12 = S.mem[(S.R10 + (20))] or 0
        -- 0x0002b8ac LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x0002b8b0 LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x0002b8b4 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0002b8b8 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002b8bc ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002b8c0 SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x0002b8c4 JAL
        S.R1 = 0x2b8c8
        S.pc = 0x2409c
        return
end
EsoDoom.AotBlockInsnCounts[0x2b8a8] = 8

EsoDoom.AotBlocks[0x2b8c8] = function(S)
        -- 0x0002b8c8 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0002b8cc LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002b8d0 BNE
        if S.R10 ~= S.R15 then S.pc = 0x2b874 else S.pc = 0x2b8d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b8c8] = 3

EsoDoom.AotBlocks[0x2b8d4] = function(S)
        -- 0x0002b8d4 LW
        S.R15 = S.mem[(S.R16 + (28))] or 0
        -- 0x0002b8d8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002b8dc SW
        S.mem[(S.R16 + (36))] = S.R10
        -- 0x0002b8e0 SW
        S.mem[(S.R16 + (32))] = S.R15
        -- 0x0002b8e4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002b8e8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b8d4] = 6

EsoDoom.AotBlocks[0x2b8ec] = function(S)
        -- 0x0002b8ec LW
        S.R15 = S.mem[(S.R16 + (44))] or 0
        -- 0x0002b8f0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x2b874 else S.pc = 0x2b8f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b8ec] = 2

EsoDoom.AotBlocks[0x2b8f4] = function(S)
        -- 0x0002b8f4 JAL
        S.pc = 0x2b8d4
        return
end
EsoDoom.AotBlockInsnCounts[0x2b8f4] = 1

EsoDoom.AotBlocks[0x2b8f8] = function(S)
        -- 0x0002b8f8 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0002b8fc BNE
        if S.R14 ~= S.R15 then S.pc = 0x2b874 else S.pc = 0x2b900 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b8f8] = 2

EsoDoom.AotBlocks[0x2b8fc] = function(S)
        -- 0x0002b8fc BNE
        if S.R14 ~= S.R15 then S.pc = 0x2b874 else S.pc = 0x2b900 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b8fc] = 1

EsoDoom.AotBlocks[0x2b900] = function(S)
        -- 0x0002b900 LUI
        S.R11 = 0x49a000
        -- 0x0002b904 ADDI
        S.R11 = BitAnd((S.R11 + (-452)), 0xFFFFFFFF)
        -- 0x0002b908 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002b90c ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002b910 ADDI
        S.R12 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x0002b914 JAL
        S.pc = 0x2b920
        return
end
EsoDoom.AotBlockInsnCounts[0x2b900] = 6

EsoDoom.AotBlocks[0x2b918] = function(S)
        -- 0x0002b918 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0002b91c BEQ
        if S.R14 == S.R12 then S.pc = 0x2b938 else S.pc = 0x2b920 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b918] = 2

EsoDoom.AotBlocks[0x2b920] = function(S)
        -- 0x0002b920 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002b924 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0002b928 BNE
        if S.R16 ~= S.R13 then S.pc = 0x2b918 else S.pc = 0x2b92c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b920] = 3

EsoDoom.AotBlocks[0x2b92c] = function(S)
        -- 0x0002b92c JAL
        S.pc = 0x2b848
        return
end
EsoDoom.AotBlockInsnCounts[0x2b92c] = 1

EsoDoom.AotBlocks[0x2b930] = function(S)
        -- 0x0002b930 SW
        S.mem[(S.R10 + (36))] = S.R0
        -- 0x0002b934 JAL
        S.pc = 0x2b874
        return
end
EsoDoom.AotBlockInsnCounts[0x2b930] = 2

EsoDoom.AotBlocks[0x2b938] = function(S)
        -- 0x0002b938 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002b93c LUI
        S.R10 = 0x69000
        -- 0x0002b940 ADDI
        S.R10 = BitAnd((S.R10 + (1972)), 0xFFFFFFFF)
        -- 0x0002b944 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002b948 JAL
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x2b938] = 5

EsoDoom.AotBlocks[0x2b94c] = function(S)
        -- 0x0002b94c ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0002b950 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0002b954 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0002b958 SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x0002b95c SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0002b960 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0002b964 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0002b968 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0002b96c SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x0002b970 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x0002b974 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x0002b978 ADDI
        S.R19 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002b97c ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002b980 ADDI
        S.R24 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002b984 BNE
        if S.R11 ~= S.R0 then S.pc = 0x2b9dc else S.pc = 0x2b988 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b94c] = 15

EsoDoom.AotBlocks[0x2b988] = function(S)
        -- 0x0002b988 LUI
        S.R15 = 0x49a000
        -- 0x0002b98c ADDI
        S.R15 = BitAnd((S.R15 + (-452)), 0xFFFFFFFF)
        -- 0x0002b990 LUI
        S.R16 = 0x2b000
        -- 0x0002b994 LH
        do local a = S.R10 + (20); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R11 = h end
        -- 0x0002b998 ADDI
        S.R12 = BitAnd((S.R15 + (120)), 0xFFFFFFFF)
        -- 0x0002b99c ADDI
        S.R16 = BitAnd((S.R16 + (1968)), 0xFFFFFFFF)
        -- 0x0002b9a0 ADDI
        S.R10 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0002b9a4 JAL
        S.pc = 0x2b9b0
        return
end
EsoDoom.AotBlockInsnCounts[0x2b988] = 8

EsoDoom.AotBlocks[0x2b9a8] = function(S)
        -- 0x0002b9a8 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0002b9ac BEQ
        if S.R12 == S.R15 then S.pc = 0x2b9dc else S.pc = 0x2b9b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b9a8] = 2

EsoDoom.AotBlocks[0x2b9b0] = function(S)
        -- 0x0002b9b0 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002b9b4 BEQ
        if S.R14 == S.R0 then S.pc = 0x2b9a8 else S.pc = 0x2b9b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b9b0] = 2

EsoDoom.AotBlocks[0x2b9b4] = function(S)
        -- 0x0002b9b4 BEQ
        if S.R14 == S.R0 then S.pc = 0x2b9a8 else S.pc = 0x2b9b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b9b4] = 1

EsoDoom.AotBlocks[0x2b9b8] = function(S)
        -- 0x0002b9b8 LW
        S.R13 = S.mem[(S.R14 + (48))] or 0
        -- 0x0002b9bc BNE
        if S.R11 ~= S.R13 then S.pc = 0x2b9a8 else S.pc = 0x2b9c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b9b8] = 2

EsoDoom.AotBlocks[0x2b9c0] = function(S)
        -- 0x0002b9c0 LW
        S.R13 = S.mem[(S.R14 + (36))] or 0
        -- 0x0002b9c4 BNE
        if S.R13 ~= S.R10 then S.pc = 0x2b9a8 else S.pc = 0x2b9c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b9c0] = 2

EsoDoom.AotBlocks[0x2b9c8] = function(S)
        -- 0x0002b9c8 LW
        S.R13 = S.mem[(S.R14 + (40))] or 0
        -- 0x0002b9cc SW
        S.mem[(S.R14 + (8))] = S.R16
        -- 0x0002b9d0 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0002b9d4 SW
        S.mem[(S.R14 + (36))] = S.R13
        -- 0x0002b9d8 BNE
        if S.R12 ~= S.R15 then S.pc = 0x2b9b0 else S.pc = 0x2b9dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b9c8] = 5

EsoDoom.AotBlocks[0x2b9dc] = function(S)
        -- 0x0002b9dc LUI
        S.R15 = 0x6b000
        -- 0x0002b9e0 ADDI
        S.R15 = BitAnd((S.R15 + (496)), 0xFFFFFFFF)
        -- 0x0002b9e4 SLLI
        S.R22 = BitAnd((S.R19 * 4), 0xFFFFFFFF)
        -- 0x0002b9e8 LUI
        S.R21 = 0x2b000
        -- 0x0002b9ec ADD
        S.R22 = BitAnd((S.R22 + S.R15), 0xFFFFFFFF)
        -- 0x0002b9f0 ADDI
        S.R21 = BitAnd((S.R21 + (1968)), 0xFFFFFFFF)
        -- 0x0002b9f4 ADDI
        S.R23 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002b9f8 ADDI
        S.R8 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0002b9fc ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002ba00 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002ba04 JAL
        S.R1 = 0x2ba08
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x2b9dc] = 11

EsoDoom.AotBlocks[0x2b9fc] = function(S)
        -- 0x0002b9fc ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002ba00 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002ba04 JAL
        S.R1 = 0x2ba08
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x2b9fc] = 3

EsoDoom.AotBlocks[0x2ba08] = function(S)
        -- 0x0002ba08 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002ba0c BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2baf0 else S.pc = 0x2ba10 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ba08] = 2

EsoDoom.AotBlocks[0x2ba10] = function(S)
        -- 0x0002ba10 ADDI
        S.R15 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x0002ba14 MUL
        do local a = S.R8; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0002ba18 LW
        S.R9 = S.mem[(S.R3 + (-192))] or 0
        -- 0x0002ba1c ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x0002ba20 LW
        S.R15 = S.mem[(S.R9 + (76))] or 0
        -- 0x0002ba24 BNE
        if S.R15 ~= S.R0 then S.pc = 0x2b9fc else S.pc = 0x2ba28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ba10] = 6

EsoDoom.AotBlocks[0x2ba28] = function(S)
        -- 0x0002ba28 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002ba2c ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0002ba30 ADDI
        S.R10 = BitAnd((S.R0 + (56)), 0xFFFFFFFF)
        -- 0x0002ba34 JAL
        S.R1 = 0x2ba38
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x2ba28] = 4

EsoDoom.AotBlocks[0x2ba38] = function(S)
        -- 0x0002ba38 ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002ba3c JAL
        S.R1 = 0x2ba40
        S.pc = 0x39014
        return
end
EsoDoom.AotBlockInsnCounts[0x2ba38] = 2

EsoDoom.AotBlocks[0x2ba40] = function(S)
        -- 0x0002ba40 LH
        do local a = S.R18 + (20); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R15 = h end
        -- 0x0002ba44 SW
        S.mem[(S.R23 + (52))] = S.R19
        -- 0x0002ba48 SW
        S.mem[(S.R23 + (12))] = S.R9
        -- 0x0002ba4c SW
        S.mem[(S.R9 + (76))] = S.R23
        -- 0x0002ba50 SW
        S.mem[(S.R23 + (48))] = S.R15
        -- 0x0002ba54 SW
        S.mem[(S.R23 + (8))] = S.R21
        -- 0x0002ba58 SW
        S.mem[(S.R23 + (44))] = S.R0
        -- 0x0002ba5c ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0002ba60 BLTU
        if S.R15 < S.R19 then S.pc = 0x2baa0 else S.pc = 0x2ba64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ba40] = 9

EsoDoom.AotBlocks[0x2ba64] = function(S)
        -- 0x0002ba64 LW
        S.R15 = S.mem[(S.R22 + (0))] or 0
        -- 0x0002ba68 JALR
        do local t = S.R15 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ba64] = 2

EsoDoom.AotBlocks[0x2ba6c] = function(S)
        -- 0x0002ba6c LUI
        S.R15 = 0x40000
        -- 0x0002ba70 SW
        S.mem[(S.R23 + (16))] = S.R15
        -- 0x0002ba74 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002ba78 JAL
        S.R1 = 0x2ba7c
        S.pc = 0x3593c
        return
end
EsoDoom.AotBlockInsnCounts[0x2ba6c] = 4

EsoDoom.AotBlocks[0x2ba70] = function(S)
        -- 0x0002ba70 SW
        S.mem[(S.R23 + (16))] = S.R15
        -- 0x0002ba74 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002ba78 JAL
        S.R1 = 0x2ba7c
        S.pc = 0x3593c
        return
end
EsoDoom.AotBlockInsnCounts[0x2ba70] = 3

EsoDoom.AotBlocks[0x2ba7c] = function(S)
        -- 0x0002ba7c LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x0002ba80 BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2ba88 else S.pc = 0x2ba84 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ba7c] = 2

EsoDoom.AotBlocks[0x2ba84] = function(S)
        -- 0x0002ba84 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002ba88 ADDI
        S.R13 = BitAnd((S.R0 + (105)), 0xFFFFFFFF)
        -- 0x0002ba8c ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ba90 SW
        S.mem[(S.R23 + (20))] = S.R10
        -- 0x0002ba94 SW
        S.mem[(S.R23 + (24))] = S.R15
        -- 0x0002ba98 SW
        S.mem[(S.R23 + (28))] = S.R13
        -- 0x0002ba9c SW
        S.mem[(S.R23 + (36))] = S.R14
        -- 0x0002baa0 LUI
        S.R11 = 0x49a000
        -- 0x0002baa4 ADDI
        S.R11 = BitAnd((S.R11 + (-452)), 0xFFFFFFFF)
        -- 0x0002baa8 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002baac ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002bab0 ADDI
        S.R12 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x0002bab4 JAL
        S.pc = 0x2bac4
        return
end
EsoDoom.AotBlockInsnCounts[0x2ba84] = 13

EsoDoom.AotBlocks[0x2ba88] = function(S)
        -- 0x0002ba88 ADDI
        S.R13 = BitAnd((S.R0 + (105)), 0xFFFFFFFF)
        -- 0x0002ba8c ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ba90 SW
        S.mem[(S.R23 + (20))] = S.R10
        -- 0x0002ba94 SW
        S.mem[(S.R23 + (24))] = S.R15
        -- 0x0002ba98 SW
        S.mem[(S.R23 + (28))] = S.R13
        -- 0x0002ba9c SW
        S.mem[(S.R23 + (36))] = S.R14
        -- 0x0002baa0 LUI
        S.R11 = 0x49a000
        -- 0x0002baa4 ADDI
        S.R11 = BitAnd((S.R11 + (-452)), 0xFFFFFFFF)
        -- 0x0002baa8 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002baac ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002bab0 ADDI
        S.R12 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x0002bab4 JAL
        S.pc = 0x2bac4
        return
end
EsoDoom.AotBlockInsnCounts[0x2ba88] = 12

EsoDoom.AotBlocks[0x2baa0] = function(S)
        -- 0x0002baa0 LUI
        S.R11 = 0x49a000
        -- 0x0002baa4 ADDI
        S.R11 = BitAnd((S.R11 + (-452)), 0xFFFFFFFF)
        -- 0x0002baa8 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002baac ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002bab0 ADDI
        S.R12 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x0002bab4 JAL
        S.pc = 0x2bac4
        return
end
EsoDoom.AotBlockInsnCounts[0x2baa0] = 6

EsoDoom.AotBlocks[0x2bab8] = function(S)
        -- 0x0002bab8 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0002babc ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x0002bac0 BEQ
        if S.R15 == S.R12 then S.pc = 0x2bb24 else S.pc = 0x2bac4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bab8] = 3

EsoDoom.AotBlocks[0x2bac4] = function(S)
        -- 0x0002bac4 LW
        S.R13 = S.mem[(S.R14 + (0))] or 0
        -- 0x0002bac8 BNE
        if S.R13 ~= S.R0 then S.pc = 0x2bab8 else S.pc = 0x2bacc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bac4] = 2

EsoDoom.AotBlocks[0x2bacc] = function(S)
        -- 0x0002bacc SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002bad0 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0002bad4 SW
        S.mem[(S.R11 + (0))] = S.R23
        -- 0x0002bad8 ADDI
        S.R23 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002badc ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002bae0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002bae4 JAL
        S.R1 = 0x2bae8
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x2bacc] = 7

EsoDoom.AotBlocks[0x2badc] = function(S)
        -- 0x0002badc ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002bae0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002bae4 JAL
        S.R1 = 0x2bae8
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x2badc] = 3

EsoDoom.AotBlocks[0x2bae8] = function(S)
        -- 0x0002bae8 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002baec BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2ba10 else S.pc = 0x2baf0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bae8] = 2

EsoDoom.AotBlocks[0x2baf0] = function(S)
        -- 0x0002baf0 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002baf4 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002baf8 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002bafc LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002bb00 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002bb04 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002bb08 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002bb0c LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002bb10 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002bb14 ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0002bb18 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002bb1c ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002bb20 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2baf0] = 13

EsoDoom.AotBlocks[0x2bb24] = function(S)
        -- 0x0002bb24 LUI
        S.R10 = 0x69000
        -- 0x0002bb28 ADDI
        S.R10 = BitAnd((S.R10 + (2012)), 0xFFFFFFFF)
        -- 0x0002bb2c JAL
        S.R1 = 0x2bb30
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x2bb24] = 3

EsoDoom.AotBlocks[0x2bb30] = function(S)
        -- 0x0002bb30 ADDI
        S.R23 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002bb34 JAL
        S.pc = 0x2badc
        return
end
EsoDoom.AotBlockInsnCounts[0x2bb30] = 2

EsoDoom.AotBlocks[0x2bb38] = function(S)
        -- 0x0002bb38 LH
        do local a = S.R18 + (22); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R13 = h end
        -- 0x0002bb3c LW
        S.R14 = S.mem[(S.R3 + (-224))] or 0
        -- 0x0002bb40 SLLI
        S.R15 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0002bb44 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0002bb48 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002bb4c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0002bb50 LW
        S.R15 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002bb54 LW
        S.R11 = S.mem[(S.R9 + (0))] or 0
        -- 0x0002bb58 LUI
        S.R14 = 0x8000
        -- 0x0002bb5c LH
        do local a = S.R15 + (8); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R15 = h end
        -- 0x0002bb60 SW
        S.mem[(S.R23 + (16))] = S.R14
        -- 0x0002bb64 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002bb68 SH
        do local a = S.R9 + (8)
          local v = S.R15; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            local newv = (math.floor(old / 0x10000) * 0x10000) + (v % 0x10000)
            S.mem[a] = newv
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low8 = old % 0x100
            local high8 = math.floor(old / 0x1000000)
            local mid = v % 0x10000
            S.mem[base] = low8 + ((mid % 0x100) * 0x100)
                       + (math.floor(mid / 0x100) * 0x10000)
                       + (high8 * 0x1000000)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x10000) + ((v % 0x10000) * 0x10000)
          else
            local base1 = a - 3; local old1 = S.mem[base1] or 0
            S.mem[base1] = (old1 % 0x1000000) + ((v % 0x100) * 0x1000000)
            local base2 = a + 1; local old2 = S.mem[base2] or 0
            S.mem[base2] = (old2 - (old2 % 0x100)) + (math.floor(v / 0x100) % 0x100)
          end end
        -- 0x0002bb6c JAL
        S.R1 = 0x2bb70
        S.pc = 0x359f8
        return
end
EsoDoom.AotBlockInsnCounts[0x2bb38] = 14

EsoDoom.AotBlocks[0x2bb70] = function(S)
        -- 0x0002bb70 SW
        S.mem[(S.R23 + (24))] = S.R10
        -- 0x0002bb74 SW
        S.mem[(S.R23 + (28))] = S.R0
        -- 0x0002bb78 SW
        S.mem[(S.R23 + (36))] = S.R0
        -- 0x0002bb7c SH
        do local a = S.R9 + (14)
          local v = S.R0; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            local newv = (math.floor(old / 0x10000) * 0x10000) + (v % 0x10000)
            S.mem[a] = newv
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low8 = old % 0x100
            local high8 = math.floor(old / 0x1000000)
            local mid = v % 0x10000
            S.mem[base] = low8 + ((mid % 0x100) * 0x100)
                       + (math.floor(mid / 0x100) * 0x10000)
                       + (high8 * 0x1000000)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x10000) + ((v % 0x10000) * 0x10000)
          else
            local base1 = a - 3; local old1 = S.mem[base1] or 0
            S.mem[base1] = (old1 % 0x1000000) + ((v % 0x100) * 0x1000000)
            local base2 = a + 1; local old2 = S.mem[base2] or 0
            S.mem[base2] = (old2 - (old2 % 0x100)) + (math.floor(v / 0x100) % 0x100)
          end end
        -- 0x0002bb80 JAL
        S.pc = 0x2baa0
        return
end
EsoDoom.AotBlockInsnCounts[0x2bb70] = 5

EsoDoom.AotBlocks[0x2bb84] = function(S)
        -- 0x0002bb84 LH
        do local a = S.R18 + (22); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R13 = h end
        -- 0x0002bb88 LW
        S.R14 = S.mem[(S.R3 + (-224))] or 0
        -- 0x0002bb8c SLLI
        S.R15 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0002bb90 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0002bb94 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002bb98 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0002bb9c LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002bba0 LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x0002bba4 LUI
        S.R14 = 0x8000
        -- 0x0002bba8 LH
        do local a = S.R13 + (8); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R13 = h end
        -- 0x0002bbac SW
        S.mem[(S.R23 + (16))] = S.R14
        -- 0x0002bbb0 SLLI
        S.R14 = BitAnd((S.R24 * 65536), 0xFFFFFFFF)
        -- 0x0002bbb4 SH
        do local a = S.R9 + (8)
          local v = S.R13; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            local newv = (math.floor(old / 0x10000) * 0x10000) + (v % 0x10000)
            S.mem[a] = newv
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low8 = old % 0x100
            local high8 = math.floor(old / 0x1000000)
            local mid = v % 0x10000
            S.mem[base] = low8 + ((mid % 0x100) * 0x100)
                       + (math.floor(mid / 0x100) * 0x10000)
                       + (high8 * 0x1000000)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x10000) + ((v % 0x10000) * 0x10000)
          else
            local base1 = a - 3; local old1 = S.mem[base1] or 0
            S.mem[base1] = (old1 % 0x1000000) + ((v % 0x100) * 0x1000000)
            local base2 = a + 1; local old2 = S.mem[base2] or 0
            S.mem[base2] = (old2 - (old2 % 0x100)) + (math.floor(v / 0x100) % 0x100)
          end end
        -- 0x0002bbb8 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002bbbc SW
        S.mem[(S.R23 + (28))] = S.R0
        -- 0x0002bbc0 SW
        S.mem[(S.R23 + (36))] = S.R0
        -- 0x0002bbc4 SW
        S.mem[(S.R23 + (24))] = S.R15
        -- 0x0002bbc8 JAL
        S.pc = 0x2baa0
        return
end
EsoDoom.AotBlockInsnCounts[0x2bb84] = 18

EsoDoom.AotBlocks[0x2bbcc] = function(S)
        -- 0x0002bbcc LUI
        S.R15 = 0x10000
        -- 0x0002bbd0 SW
        S.mem[(S.R23 + (16))] = S.R15
        -- 0x0002bbd4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002bbd8 JAL
        S.R1 = 0x2bbdc
        S.pc = 0x3593c
        return
end
EsoDoom.AotBlockInsnCounts[0x2bbcc] = 4

EsoDoom.AotBlocks[0x2bbdc] = function(S)
        -- 0x0002bbdc LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x0002bbe0 BGE
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2bbe8 else S.pc = 0x2bbe4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bbdc] = 2

EsoDoom.AotBlocks[0x2bbe4] = function(S)
        -- 0x0002bbe4 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002bbe8 SW
        S.mem[(S.R23 + (20))] = S.R15
        -- 0x0002bbec ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002bbf0 JAL
        S.R1 = 0x2bbf4
        S.pc = 0x35994
        return
end
EsoDoom.AotBlockInsnCounts[0x2bbe4] = 4

EsoDoom.AotBlocks[0x2bbe8] = function(S)
        -- 0x0002bbe8 SW
        S.mem[(S.R23 + (20))] = S.R15
        -- 0x0002bbec ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002bbf0 JAL
        S.R1 = 0x2bbf4
        S.pc = 0x35994
        return
end
EsoDoom.AotBlockInsnCounts[0x2bbe8] = 3

EsoDoom.AotBlocks[0x2bbf4] = function(S)
        -- 0x0002bbf4 LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x0002bbf8 BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2bc00 else S.pc = 0x2bbfc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bbf4] = 2

EsoDoom.AotBlocks[0x2bbfc] = function(S)
        -- 0x0002bbfc ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002bc00 ADDI
        S.R14 = BitAnd((S.R0 + (105)), 0xFFFFFFFF)
        -- 0x0002bc04 SW
        S.mem[(S.R23 + (24))] = S.R15
        -- 0x0002bc08 SW
        S.mem[(S.R23 + (28))] = S.R14
        -- 0x0002bc0c JAL
        S.R1 = 0x2bc10
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2bbfc] = 5

EsoDoom.AotBlocks[0x2bc00] = function(S)
        -- 0x0002bc00 ADDI
        S.R14 = BitAnd((S.R0 + (105)), 0xFFFFFFFF)
        -- 0x0002bc04 SW
        S.mem[(S.R23 + (24))] = S.R15
        -- 0x0002bc08 SW
        S.mem[(S.R23 + (28))] = S.R14
        -- 0x0002bc0c JAL
        S.R1 = 0x2bc10
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2bc00] = 4

EsoDoom.AotBlocks[0x2bc10] = function(S)
        -- 0x0002bc10 ANDI
        S.R15 = EsoDoom.BitAnd(S.R10, 0x1)
        -- 0x0002bc14 SW
        S.mem[(S.R23 + (36))] = S.R15
        -- 0x0002bc18 JAL
        S.pc = 0x2baa0
        return
end
EsoDoom.AotBlockInsnCounts[0x2bc10] = 3

EsoDoom.AotBlocks[0x2bc1c] = function(S)
        -- 0x0002bc1c LUI
        S.R15 = 0x80000
        -- 0x0002bc20 JAL
        S.pc = 0x2ba70
        return
end
EsoDoom.AotBlockInsnCounts[0x2bc1c] = 2

EsoDoom.AotBlocks[0x2bc24] = function(S)
        -- 0x0002bc24 LUI
        S.R15 = 0x49a000
        -- 0x0002bc28 ADDI
        S.R15 = BitAnd((S.R15 + (-452)), 0xFFFFFFFF)
        -- 0x0002bc2c ADDI
        S.R12 = BitAnd((S.R15 + (120)), 0xFFFFFFFF)
        -- 0x0002bc30 ADDI
        S.R17 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0002bc34 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002bc38 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0002bc3c BEQ
        if S.R14 == S.R0 then S.pc = 0x2bc54 else S.pc = 0x2bc40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bc24] = 7

EsoDoom.AotBlocks[0x2bc34] = function(S)
        -- 0x0002bc34 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002bc38 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0002bc3c BEQ
        if S.R14 == S.R0 then S.pc = 0x2bc54 else S.pc = 0x2bc40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bc34] = 3

EsoDoom.AotBlocks[0x2bc40] = function(S)
        -- 0x0002bc40 LW
        S.R13 = S.mem[(S.R14 + (36))] or 0
        -- 0x0002bc44 BEQ
        if S.R13 == S.R17 then S.pc = 0x2bc54 else S.pc = 0x2bc48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bc40] = 2

EsoDoom.AotBlocks[0x2bc48] = function(S)
        -- 0x0002bc48 LH
        do local a = S.R10 + (20); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R11 = h end
        -- 0x0002bc4c LW
        S.R16 = S.mem[(S.R14 + (48))] or 0
        -- 0x0002bc50 BEQ
        if S.R16 == S.R11 then S.pc = 0x2bc5c else S.pc = 0x2bc54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bc48] = 3

EsoDoom.AotBlocks[0x2bc54] = function(S)
        -- 0x0002bc54 BNE
        if S.R12 ~= S.R15 then S.pc = 0x2bc34 else S.pc = 0x2bc58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bc54] = 1

EsoDoom.AotBlocks[0x2bc58] = function(S)
        -- 0x0002bc58 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bc58] = 1

EsoDoom.AotBlocks[0x2bc5c] = function(S)
        -- 0x0002bc5c SW
        S.mem[(S.R14 + (40))] = S.R13
        -- 0x0002bc60 SW
        S.mem[(S.R14 + (36))] = S.R17
        -- 0x0002bc64 SW
        S.mem[(S.R14 + (8))] = S.R0
        -- 0x0002bc68 BNE
        if S.R12 ~= S.R15 then S.pc = 0x2bc34 else S.pc = 0x2bc6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bc5c] = 4

EsoDoom.AotBlocks[0x2bc6c] = function(S)
        -- 0x0002bc6c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bc6c] = 1

EsoDoom.AotBlocks[0x2bc70] = function(S)
        -- 0x0002bc70 LUI
        S.R11 = 0x49a000
        -- 0x0002bc74 ADDI
        S.R11 = BitAnd((S.R11 + (-452)), 0xFFFFFFFF)
        -- 0x0002bc78 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002bc7c ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002bc80 ADDI
        S.R12 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x0002bc84 JAL
        S.pc = 0x2bc90
        return
end
EsoDoom.AotBlockInsnCounts[0x2bc70] = 6

EsoDoom.AotBlocks[0x2bc88] = function(S)
        -- 0x0002bc88 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0002bc8c BEQ
        if S.R15 == S.R12 then S.pc = 0x2bcac else S.pc = 0x2bc90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bc88] = 2

EsoDoom.AotBlocks[0x2bc90] = function(S)
        -- 0x0002bc90 LW
        S.R13 = S.mem[(S.R14 + (0))] or 0
        -- 0x0002bc94 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x0002bc98 BNE
        if S.R13 ~= S.R0 then S.pc = 0x2bc88 else S.pc = 0x2bc9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bc90] = 3

EsoDoom.AotBlocks[0x2bc9c] = function(S)
        -- 0x0002bc9c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002bca0 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0002bca4 SW
        S.mem[(S.R11 + (0))] = S.R10
        -- 0x0002bca8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bc9c] = 4

EsoDoom.AotBlocks[0x2bcac] = function(S)
        -- 0x0002bcac LUI
        S.R10 = 0x69000
        -- 0x0002bcb0 ADDI
        S.R10 = BitAnd((S.R10 + (2012)), 0xFFFFFFFF)
        -- 0x0002bcb4 JAL
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x2bcac] = 3

EsoDoom.AotBlocks[0x2bcb8] = function(S)
        -- 0x0002bcb8 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0002bcbc SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0002bcc0 SLLI
        S.R8 = BitAnd((S.R11 * 16), 0xFFFFFFFF)
        -- 0x0002bcc4 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0002bcc8 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x0002bccc ADDI
        S.R19 = BitAnd((S.R8 + (252)), 0xFFFFFFFF)
        -- 0x0002bcd0 LUI
        S.R20 = 0x488000
        -- 0x0002bcd4 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0002bcd8 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0002bcdc SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0002bce0 ADDI
        S.R18 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002bce4 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002bce8 ADD
        S.R19 = BitAnd((S.R10 + S.R19), 0xFFFFFFFF)
        -- 0x0002bcec ADD
        S.R8 = BitAnd((S.R10 + S.R8), 0xFFFFFFFF)
        -- 0x0002bcf0 ADDI
        S.R20 = BitAnd((S.R20 + (-1456)), 0xFFFFFFFF)
        -- 0x0002bcf4 JAL
        S.pc = 0x2bd40
        return
end
EsoDoom.AotBlockInsnCounts[0x2bcb8] = 16

EsoDoom.AotBlocks[0x2bcf8] = function(S)
        -- 0x0002bcf8 LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002bcfc LW
        S.R13 = S.mem[(S.R15 + (20))] or 0
        -- 0x0002bd00 SW
        S.mem[(S.R8 + (252))] = S.R15
        -- 0x0002bd04 SW
        S.mem[(S.R8 + (256))] = S.R12
        -- 0x0002bd08 SLLI
        S.R12 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002bd0c BEQ
        if S.R13 == S.R0 then S.pc = 0x2bd20 else S.pc = 0x2bd10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bcf8] = 6

EsoDoom.AotBlocks[0x2bd10] = function(S)
        -- 0x0002bd10 LW
        S.R13 = S.mem[(S.R15 + (24))] or 0
        -- 0x0002bd14 SW
        S.mem[(S.R8 + (260))] = S.R12
        -- 0x0002bd18 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002bd1c SW
        S.mem[(S.R8 + (264))] = S.R13
        -- 0x0002bd20 LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002bd24 BEQ
        if S.R14 == S.R0 then S.pc = 0x2bd34 else S.pc = 0x2bd28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bd10] = 6

EsoDoom.AotBlocks[0x2bd20] = function(S)
        -- 0x0002bd20 LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002bd24 BEQ
        if S.R14 == S.R0 then S.pc = 0x2bd34 else S.pc = 0x2bd28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bd20] = 2

EsoDoom.AotBlocks[0x2bd28] = function(S)
        -- 0x0002bd28 JALR
        do local t = S.R14 + (0); S.R1 = 0x2bd2c; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bd28] = 1

EsoDoom.AotBlocks[0x2bd34] = function(S)
        -- 0x0002bd34 LW
        S.R14 = S.mem[(S.R8 + (256))] or 0
        -- 0x0002bd38 LW
        S.R12 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002bd3c BNE
        if S.R14 ~= S.R0 then S.pc = 0x2bd6c else S.pc = 0x2bd40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bd34] = 3

EsoDoom.AotBlocks[0x2bd40] = function(S)
        -- 0x0002bd40 SLLI
        S.R14 = BitAnd((S.R12 * 8), 0xFFFFFFFF)
        -- 0x0002bd44 SUB
        S.R15 = BitAnd((S.R14 - S.R12), 0xFFFFFFFF)
        -- 0x0002bd48 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002bd4c ADD
        S.R15 = BitAnd((S.R20 + S.R15), 0xFFFFFFFF)
        -- 0x0002bd50 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0002bd54 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002bd58 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002bd5c BNE
        if S.R12 ~= S.R0 then S.pc = 0x2bcf8 else S.pc = 0x2bd60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bd40] = 8

EsoDoom.AotBlocks[0x2bd60] = function(S)
        -- 0x0002bd60 SLLI
        S.R18 = BitAnd((S.R18 * 16), 0xFFFFFFFF)
        -- 0x0002bd64 ADD
        S.R9 = BitAnd((S.R9 + S.R18), 0xFFFFFFFF)
        -- 0x0002bd68 SW
        S.mem[(S.R9 + (252))] = S.R0
        -- 0x0002bd6c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002bd70 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002bd74 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002bd78 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002bd7c LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002bd80 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002bd84 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002bd88 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bd60] = 11

EsoDoom.AotBlocks[0x2bd6c] = function(S)
        -- 0x0002bd6c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002bd70 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002bd74 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002bd78 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002bd7c LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002bd80 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002bd84 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002bd88 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bd6c] = 8

EsoDoom.AotBlocks[0x2bd8c] = function(S)
        -- 0x0002bd8c LW
        S.R12 = S.mem[(S.R10 + (120))] or 0
        -- 0x0002bd90 LUI
        S.R11 = 0x484000
        -- 0x0002bd94 ADDI
        S.R11 = BitAnd((S.R11 + (588)), 0xFFFFFFFF)
        -- 0x0002bd98 SLLI
        S.R13 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x0002bd9c ADD
        S.R15 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x0002bda0 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0002bda4 ADD
        S.R15 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0002bda8 ADDI
        S.R16 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0002bdac LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002bdb0 BEQ
        if S.R12 == S.R16 then S.pc = 0x2bf74 else S.pc = 0x2bdb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bd8c] = 10

EsoDoom.AotBlocks[0x2bdb4] = function(S)
        -- 0x0002bdb4 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0002bdb8 BEQ
        if S.R12 == S.R15 then S.pc = 0x2bea8 else S.pc = 0x2bdbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bdb4] = 2

EsoDoom.AotBlocks[0x2bdbc] = function(S)
        -- 0x0002bdbc ADDI
        S.R16 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002bdc0 ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0002bdc4 BEQ
        if S.R14 == S.R15 then S.pc = 0x2beb4 else S.pc = 0x2bdc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bdbc] = 3

EsoDoom.AotBlocks[0x2bdc0] = function(S)
        -- 0x0002bdc0 ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0002bdc4 BEQ
        if S.R14 == S.R15 then S.pc = 0x2beb4 else S.pc = 0x2bdc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bdc0] = 2

EsoDoom.AotBlocks[0x2bdc8] = function(S)
        -- 0x0002bdc8 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0002bdcc ADD
        S.R14 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0002bdd0 LW
        S.R14 = S.mem[(S.R14 + (164))] or 0
        -- 0x0002bdd4 BGE
        do local a = S.R14; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2beb4 else S.pc = 0x2bdd8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bdc8] = 4

EsoDoom.AotBlocks[0x2bdd8] = function(S)
        -- 0x0002bdd8 LW
        S.R14 = S.mem[(S.R10 + (148))] or 0
        -- 0x0002bddc ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0002bde0 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0002bde4 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0002bde8 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0002bdec BEQ
        if S.R14 == S.R0 then S.pc = 0x2bebc else S.pc = 0x2bdf0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bdd8] = 6

EsoDoom.AotBlocks[0x2bdf0] = function(S)
        -- 0x0002bdf0 LW
        S.R14 = S.mem[(S.R10 + (172))] or 0
        -- 0x0002bdf4 BEQ
        if S.R14 == S.R0 then S.pc = 0x2bebc else S.pc = 0x2bdf8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bdf0] = 2

EsoDoom.AotBlocks[0x2bdf8] = function(S)
        -- 0x0002bdf8 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x0002bdfc BEQ
        if S.R14 == S.R0 then S.pc = 0x2bebc else S.pc = 0x2be00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bdf8] = 2

EsoDoom.AotBlocks[0x2be00] = function(S)
        -- 0x0002be00 ADD
        S.R13 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x0002be04 SLLI
        S.R13 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0002be08 ADD
        S.R13 = BitAnd((S.R11 + S.R13), 0xFFFFFFFF)
        -- 0x0002be0c LUI
        S.R18 = 0x488000
        -- 0x0002be10 LW
        S.R13 = S.mem[(S.R13 + (8))] or 0
        -- 0x0002be14 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002be18 SW
        S.mem[(S.R10 + (124))] = S.R15
        -- 0x0002be1c ADDI
        S.R18 = BitAnd((S.R18 + (-1456)), 0xFFFFFFFF)
        -- 0x0002be20 JAL
        S.pc = 0x2be6c
        return
end
EsoDoom.AotBlockInsnCounts[0x2be00] = 9

EsoDoom.AotBlocks[0x2be24] = function(S)
        -- 0x0002be24 LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002be28 LW
        S.R13 = S.mem[(S.R15 + (20))] or 0
        -- 0x0002be2c SW
        S.mem[(S.R8 + (252))] = S.R15
        -- 0x0002be30 SW
        S.mem[(S.R8 + (256))] = S.R12
        -- 0x0002be34 SLLI
        S.R16 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002be38 BEQ
        if S.R13 == S.R0 then S.pc = 0x2be4c else S.pc = 0x2be3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2be24] = 6

EsoDoom.AotBlocks[0x2be3c] = function(S)
        -- 0x0002be3c LW
        S.R13 = S.mem[(S.R15 + (24))] or 0
        -- 0x0002be40 SW
        S.mem[(S.R8 + (260))] = S.R16
        -- 0x0002be44 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002be48 SW
        S.mem[(S.R8 + (264))] = S.R13
        -- 0x0002be4c LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002be50 BEQ
        if S.R14 == S.R0 then S.pc = 0x2be64 else S.pc = 0x2be54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2be3c] = 6

EsoDoom.AotBlocks[0x2be4c] = function(S)
        -- 0x0002be4c LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002be50 BEQ
        if S.R14 == S.R0 then S.pc = 0x2be64 else S.pc = 0x2be54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2be4c] = 2

EsoDoom.AotBlocks[0x2be54] = function(S)
        -- 0x0002be54 JALR
        do local t = S.R14 + (0); S.R1 = 0x2be58; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2be54] = 1

EsoDoom.AotBlocks[0x2be64] = function(S)
        -- 0x0002be64 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002be68 BNE
        if S.R12 ~= S.R0 then S.pc = 0x2be90 else S.pc = 0x2be6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2be64] = 2

EsoDoom.AotBlocks[0x2be6c] = function(S)
        -- 0x0002be6c SLLI
        S.R14 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0002be70 SUB
        S.R15 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0002be74 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002be78 ADD
        S.R15 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0002be7c ADDI
        S.R11 = BitAnd((S.R8 + (252)), 0xFFFFFFFF)
        -- 0x0002be80 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002be84 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002be88 BNE
        if S.R13 ~= S.R0 then S.pc = 0x2be24 else S.pc = 0x2be8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2be6c] = 8

EsoDoom.AotBlocks[0x2be8c] = function(S)
        -- 0x0002be8c SW
        S.mem[(S.R8 + (252))] = S.R0
        -- 0x0002be90 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002be94 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002be98 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002be9c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002bea0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002bea4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2be8c] = 7

EsoDoom.AotBlocks[0x2be90] = function(S)
        -- 0x0002be90 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002be94 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002be98 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002be9c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002bea0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002bea4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2be90] = 6

EsoDoom.AotBlocks[0x2bea8] = function(S)
        -- 0x0002bea8 ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0002beac ADDI
        S.R16 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0002beb0 BNE
        if S.R14 ~= S.R15 then S.pc = 0x2bdc8 else S.pc = 0x2beb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bea8] = 3

EsoDoom.AotBlocks[0x2beb4] = function(S)
        -- 0x0002beb4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002beb8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2beb4] = 2

EsoDoom.AotBlocks[0x2bebc] = function(S)
        -- 0x0002bebc LW
        S.R15 = S.mem[(S.R10 + (160))] or 0
        -- 0x0002bec0 BEQ
        if S.R15 == S.R0 then S.pc = 0x2bed8 else S.pc = 0x2bec4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bebc] = 2

EsoDoom.AotBlocks[0x2bec4] = function(S)
        -- 0x0002bec4 LW
        S.R14 = S.mem[(S.R10 + (168))] or 0
        -- 0x0002bec8 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0002becc BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2bed8 else S.pc = 0x2bed0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bec4] = 3

EsoDoom.AotBlocks[0x2bed0] = function(S)
        -- 0x0002bed0 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x0002bed4 BEQ
        if S.R14 == S.R15 then S.pc = 0x2bf6c else S.pc = 0x2bed8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bed0] = 2

EsoDoom.AotBlocks[0x2bed8] = function(S)
        -- 0x0002bed8 LW
        S.R15 = S.mem[(S.R10 + (140))] or 0
        -- 0x0002bedc BEQ
        if S.R15 == S.R0 then S.pc = 0x2bef0 else S.pc = 0x2bee0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bed8] = 2

EsoDoom.AotBlocks[0x2bee0] = function(S)
        -- 0x0002bee0 LW
        S.R15 = S.mem[(S.R10 + (164))] or 0
        -- 0x0002bee4 BEQ
        if S.R15 == S.R0 then S.pc = 0x2bf10 else S.pc = 0x2bee8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bee0] = 2

EsoDoom.AotBlocks[0x2bee8] = function(S)
        -- 0x0002bee8 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0002beec JAL
        S.pc = 0x2be00
        return
end
EsoDoom.AotBlockInsnCounts[0x2bee8] = 2

EsoDoom.AotBlocks[0x2bef0] = function(S)
        -- 0x0002bef0 LW
        S.R15 = S.mem[(S.R10 + (136))] or 0
        -- 0x0002bef4 BEQ
        if S.R15 == S.R0 then S.pc = 0x2bf00 else S.pc = 0x2bef8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bef0] = 2

EsoDoom.AotBlocks[0x2bef8] = function(S)
        -- 0x0002bef8 LW
        S.R15 = S.mem[(S.R10 + (168))] or 0
        -- 0x0002befc BNE
        if S.R15 ~= S.R0 then S.pc = 0x2bf20 else S.pc = 0x2bf00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bef8] = 2

EsoDoom.AotBlocks[0x2bf00] = function(S)
        -- 0x0002bf00 LW
        S.R15 = S.mem[(S.R10 + (164))] or 0
        -- 0x0002bf04 BEQ
        if S.R15 == S.R0 then S.pc = 0x2bf28 else S.pc = 0x2bf08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bf00] = 2

EsoDoom.AotBlocks[0x2bf08] = function(S)
        -- 0x0002bf08 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002bf0c JAL
        S.pc = 0x2be00
        return
end
EsoDoom.AotBlockInsnCounts[0x2bf08] = 2

EsoDoom.AotBlocks[0x2bf10] = function(S)
        -- 0x0002bf10 LW
        S.R15 = S.mem[(S.R10 + (136))] or 0
        -- 0x0002bf14 BEQ
        if S.R15 == S.R0 then S.pc = 0x2bf28 else S.pc = 0x2bf18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bf10] = 2

EsoDoom.AotBlocks[0x2bf18] = function(S)
        -- 0x0002bf18 LW
        S.R15 = S.mem[(S.R10 + (168))] or 0
        -- 0x0002bf1c BEQ
        if S.R15 == S.R0 then S.pc = 0x2bf28 else S.pc = 0x2bf20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bf18] = 2

EsoDoom.AotBlocks[0x2bf1c] = function(S)
        -- 0x0002bf1c BEQ
        if S.R15 == S.R0 then S.pc = 0x2bf28 else S.pc = 0x2bf20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bf1c] = 1

EsoDoom.AotBlocks[0x2bf20] = function(S)
        -- 0x0002bf20 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0002bf24 JAL
        S.pc = 0x2be00
        return
end
EsoDoom.AotBlockInsnCounts[0x2bf20] = 2

EsoDoom.AotBlocks[0x2bf28] = function(S)
        -- 0x0002bf28 LW
        S.R15 = S.mem[(S.R10 + (156))] or 0
        -- 0x0002bf2c BNE
        if S.R15 ~= S.R0 then S.pc = 0x2bf64 else S.pc = 0x2bf30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bf28] = 2

EsoDoom.AotBlocks[0x2bf30] = function(S)
        -- 0x0002bf30 LW
        S.R14 = S.mem[(S.R10 + (144))] or 0
        -- 0x0002bf34 BEQ
        if S.R14 == S.R0 then S.pc = 0x2bf40 else S.pc = 0x2bf38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bf30] = 2

EsoDoom.AotBlocks[0x2bf38] = function(S)
        -- 0x0002bf38 LW
        S.R14 = S.mem[(S.R10 + (176))] or 0
        -- 0x0002bf3c BNE
        if S.R14 ~= S.R0 then S.pc = 0x2bf7c else S.pc = 0x2bf40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bf38] = 2

EsoDoom.AotBlocks[0x2bf40] = function(S)
        -- 0x0002bf40 LW
        S.R14 = S.mem[(S.R10 + (152))] or 0
        -- 0x0002bf44 BEQ
        if S.R14 == S.R0 then S.pc = 0x2be00 else S.pc = 0x2bf48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bf40] = 2

EsoDoom.AotBlocks[0x2bf48] = function(S)
        -- 0x0002bf48 LW
        S.R16 = S.mem[(S.R10 + (172))] or 0
        -- 0x0002bf4c ADDI
        S.R14 = BitAnd((S.R0 + (40)), 0xFFFFFFFF)
        -- 0x0002bf50 BGE
        do local a = S.R14; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2be00 else S.pc = 0x2bf54 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bf48] = 3

EsoDoom.AotBlocks[0x2bf54] = function(S)
        -- 0x0002bf54 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x0002bf58 BEQ
        if S.R14 == S.R0 then S.pc = 0x2be00 else S.pc = 0x2bf5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bf54] = 2

EsoDoom.AotBlocks[0x2bf5c] = function(S)
        -- 0x0002bf5c ADDI
        S.R15 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0002bf60 JAL
        S.pc = 0x2be00
        return
end
EsoDoom.AotBlockInsnCounts[0x2bf5c] = 2

EsoDoom.AotBlocks[0x2bf64] = function(S)
        -- 0x0002bf64 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0002bf68 JAL
        S.pc = 0x2be00
        return
end
EsoDoom.AotBlockInsnCounts[0x2bf64] = 2

EsoDoom.AotBlocks[0x2bf6c] = function(S)
        -- 0x0002bf6c ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0002bf70 JAL
        S.pc = 0x2be00
        return
end
EsoDoom.AotBlockInsnCounts[0x2bf6c] = 2

EsoDoom.AotBlocks[0x2bf74] = function(S)
        -- 0x0002bf74 ADDI
        S.R16 = BitAnd((S.R0 + (40)), 0xFFFFFFFF)
        -- 0x0002bf78 JAL
        S.pc = 0x2bdc0
        return
end
EsoDoom.AotBlockInsnCounts[0x2bf74] = 2

EsoDoom.AotBlocks[0x2bf7c] = function(S)
        -- 0x0002bf7c ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0002bf80 JAL
        S.pc = 0x2be00
        return
end
EsoDoom.AotBlockInsnCounts[0x2bf7c] = 2

EsoDoom.AotBlocks[0x2bf84] = function(S)
        -- 0x0002bf84 LW
        S.R13 = S.mem[(S.R10 + (120))] or 0
        -- 0x0002bf88 LUI
        S.R15 = 0x484000
        -- 0x0002bf8c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0002bf90 SLLI
        S.R14 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0002bf94 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0002bf98 ADDI
        S.R15 = BitAnd((S.R15 + (588)), 0xFFFFFFFF)
        -- 0x0002bf9c SLLI
        S.R14 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x0002bfa0 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0002bfa4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002bfa8 LUI
        S.R18 = 0x488000
        -- 0x0002bfac SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0002bfb0 LW
        S.R13 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002bfb4 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0002bfb8 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002bfbc ADDI
        S.R18 = BitAnd((S.R18 + (-1456)), 0xFFFFFFFF)
        -- 0x0002bfc0 JAL
        S.pc = 0x2c00c
        return
end
EsoDoom.AotBlockInsnCounts[0x2bf84] = 16

EsoDoom.AotBlocks[0x2bfc4] = function(S)
        -- 0x0002bfc4 LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002bfc8 LW
        S.R13 = S.mem[(S.R15 + (20))] or 0
        -- 0x0002bfcc SW
        S.mem[(S.R8 + (252))] = S.R15
        -- 0x0002bfd0 SW
        S.mem[(S.R8 + (256))] = S.R12
        -- 0x0002bfd4 SLLI
        S.R16 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002bfd8 BEQ
        if S.R13 == S.R0 then S.pc = 0x2bfec else S.pc = 0x2bfdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bfc4] = 6

EsoDoom.AotBlocks[0x2bfdc] = function(S)
        -- 0x0002bfdc LW
        S.R13 = S.mem[(S.R15 + (24))] or 0
        -- 0x0002bfe0 SW
        S.mem[(S.R8 + (260))] = S.R16
        -- 0x0002bfe4 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002bfe8 SW
        S.mem[(S.R8 + (264))] = S.R13
        -- 0x0002bfec LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002bff0 BEQ
        if S.R14 == S.R0 then S.pc = 0x2c004 else S.pc = 0x2bff4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bfdc] = 6

EsoDoom.AotBlocks[0x2bfec] = function(S)
        -- 0x0002bfec LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002bff0 BEQ
        if S.R14 == S.R0 then S.pc = 0x2c004 else S.pc = 0x2bff4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bfec] = 2

EsoDoom.AotBlocks[0x2bff4] = function(S)
        -- 0x0002bff4 JALR
        do local t = S.R14 + (0); S.R1 = 0x2bff8; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bff4] = 1

EsoDoom.AotBlocks[0x2c000] = function(S)
        -- 0x0002c000 LW
        S.R12 = S.mem[(S.R8 + (256))] or 0
        -- 0x0002c004 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002c008 BNE
        if S.R12 ~= S.R0 then S.pc = 0x2c030 else S.pc = 0x2c00c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c000] = 3

EsoDoom.AotBlocks[0x2c004] = function(S)
        -- 0x0002c004 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002c008 BNE
        if S.R12 ~= S.R0 then S.pc = 0x2c030 else S.pc = 0x2c00c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c004] = 2

EsoDoom.AotBlocks[0x2c00c] = function(S)
        -- 0x0002c00c SLLI
        S.R14 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0002c010 SUB
        S.R15 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0002c014 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002c018 ADD
        S.R15 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0002c01c ADDI
        S.R11 = BitAnd((S.R8 + (252)), 0xFFFFFFFF)
        -- 0x0002c020 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002c024 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002c028 BNE
        if S.R13 ~= S.R0 then S.pc = 0x2bfc4 else S.pc = 0x2c02c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c00c] = 8

EsoDoom.AotBlocks[0x2c02c] = function(S)
        -- 0x0002c02c SW
        S.mem[(S.R8 + (252))] = S.R0
        -- 0x0002c030 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002c034 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002c038 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002c03c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002c040 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c02c] = 6

EsoDoom.AotBlocks[0x2c030] = function(S)
        -- 0x0002c030 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002c034 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002c038 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002c03c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002c040 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c030] = 5

EsoDoom.AotBlocks[0x2c044] = function(S)
        -- 0x0002c044 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0002c048 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0002c04c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002c050 LW
        S.R10 = S.mem[(S.R10 + (0))] or 0
        -- 0x0002c054 LUI
        S.R15 = 0x489000
        -- 0x0002c058 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0002c05c LW
        S.R14 = S.mem[(S.R10 + (100))] or 0
        -- 0x0002c060 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0002c064 ADDI
        S.R15 = BitAnd((S.R15 + (-1240)), 0xFFFFFFFF)
        -- 0x0002c068 ADDI
        S.R18 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002c06c BEQ
        if S.R14 == S.R15 then S.pc = 0x2c234 else S.pc = 0x2c070 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c044] = 11

EsoDoom.AotBlocks[0x2c070] = function(S)
        -- 0x0002c070 LUI
        S.R15 = 0x489000
        -- 0x0002c074 ADDI
        S.R15 = BitAnd((S.R15 + (-1212)), 0xFFFFFFFF)
        -- 0x0002c078 BEQ
        if S.R14 == S.R15 then S.pc = 0x2c234 else S.pc = 0x2c07c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c070] = 3

EsoDoom.AotBlocks[0x2c07c] = function(S)
        -- 0x0002c07c LW
        S.R14 = S.mem[(S.R8 + (124))] or 0
        -- 0x0002c080 ADDI
        S.R15 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0002c084 BNE
        if S.R14 ~= S.R15 then S.pc = 0x2c188 else S.pc = 0x2c088 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c07c] = 3

EsoDoom.AotBlocks[0x2c088] = function(S)
        -- 0x0002c088 LW
        S.R15 = S.mem[(S.R8 + (40))] or 0
        -- 0x0002c08c BEQ
        if S.R15 == S.R0 then S.pc = 0x2c188 else S.pc = 0x2c090 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c088] = 2

EsoDoom.AotBlocks[0x2c090] = function(S)
        -- 0x0002c090 LBU
        do local a = S.R8 + (13); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002c094 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0002c098 BEQ
        if S.R15 == S.R0 then S.pc = 0x2c240 else S.pc = 0x2c09c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c090] = 3

EsoDoom.AotBlocks[0x2c09c] = function(S)
        -- 0x0002c09c LW
        S.R15 = S.mem[(S.R8 + (196))] or 0
        -- 0x0002c0a0 BEQ
        if S.R15 == S.R0 then S.pc = 0x2c0b4 else S.pc = 0x2c0a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c09c] = 2

EsoDoom.AotBlocks[0x2c0a4] = function(S)
        -- 0x0002c0a4 LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x0002c0a8 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0002c0ac ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffd)
        -- 0x0002c0b0 BEQ
        if S.R15 == S.R14 then S.pc = 0x2c2c8 else S.pc = 0x2c0b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c0a4] = 4

EsoDoom.AotBlocks[0x2c0b4] = function(S)
        -- 0x0002c0b4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002c0b8 SW
        S.mem[(S.R8 + (196))] = S.R15
        -- 0x0002c0bc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002c0c0 JAL
        S.R1 = 0x2c0c4
        S.pc = 0x2bd8c
        return
end
EsoDoom.AotBlockInsnCounts[0x2c0b4] = 4

EsoDoom.AotBlocks[0x2c0c4] = function(S)
        -- 0x0002c0c4 BEQ
        if S.R10 == S.R0 then S.pc = 0x2c220 else S.pc = 0x2c0c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c0c4] = 1

EsoDoom.AotBlocks[0x2c0c8] = function(S)
        -- 0x0002c0c8 LW
        S.R10 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002c0cc ADDI
        S.R11 = BitAnd((S.R0 + (154)), 0xFFFFFFFF)
        -- 0x0002c0d0 LUI
        S.R18 = 0x488000
        -- 0x0002c0d4 JAL
        S.R1 = 0x2c0d8
        S.pc = 0x29c90
        return
end
EsoDoom.AotBlockInsnCounts[0x2c0c8] = 4

EsoDoom.AotBlocks[0x2c0d8] = function(S)
        -- 0x0002c0d8 LW
        S.R13 = S.mem[(S.R8 + (120))] or 0
        -- 0x0002c0dc LUI
        S.R15 = 0x484000
        -- 0x0002c0e0 ADDI
        S.R15 = BitAnd((S.R15 + (588)), 0xFFFFFFFF)
        -- 0x0002c0e4 SLLI
        S.R14 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0002c0e8 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0002c0ec SLLI
        S.R14 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x0002c0f0 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002c0f4 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002c0f8 ADDI
        S.R18 = BitAnd((S.R18 + (-1456)), 0xFFFFFFFF)
        -- 0x0002c0fc JAL
        S.pc = 0x2c148
        return
end
EsoDoom.AotBlockInsnCounts[0x2c0d8] = 10

EsoDoom.AotBlocks[0x2c100] = function(S)
        -- 0x0002c100 LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002c104 LW
        S.R13 = S.mem[(S.R15 + (20))] or 0
        -- 0x0002c108 SW
        S.mem[(S.R8 + (252))] = S.R15
        -- 0x0002c10c SW
        S.mem[(S.R8 + (256))] = S.R12
        -- 0x0002c110 SLLI
        S.R16 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002c114 BEQ
        if S.R13 == S.R0 then S.pc = 0x2c128 else S.pc = 0x2c118 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c100] = 6

EsoDoom.AotBlocks[0x2c118] = function(S)
        -- 0x0002c118 LW
        S.R13 = S.mem[(S.R15 + (24))] or 0
        -- 0x0002c11c SW
        S.mem[(S.R8 + (260))] = S.R16
        -- 0x0002c120 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002c124 SW
        S.mem[(S.R8 + (264))] = S.R13
        -- 0x0002c128 LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002c12c BEQ
        if S.R14 == S.R0 then S.pc = 0x2c140 else S.pc = 0x2c130 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c118] = 6

EsoDoom.AotBlocks[0x2c128] = function(S)
        -- 0x0002c128 LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002c12c BEQ
        if S.R14 == S.R0 then S.pc = 0x2c140 else S.pc = 0x2c130 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c128] = 2

EsoDoom.AotBlocks[0x2c130] = function(S)
        -- 0x0002c130 JALR
        do local t = S.R14 + (0); S.R1 = 0x2c134; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c130] = 1

EsoDoom.AotBlocks[0x2c140] = function(S)
        -- 0x0002c140 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002c144 BNE
        if S.R12 ~= S.R0 then S.pc = 0x2c16c else S.pc = 0x2c148 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c140] = 2

EsoDoom.AotBlocks[0x2c148] = function(S)
        -- 0x0002c148 SLLI
        S.R14 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0002c14c SUB
        S.R15 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0002c150 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002c154 ADD
        S.R15 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0002c158 ADDI
        S.R11 = BitAnd((S.R8 + (252)), 0xFFFFFFFF)
        -- 0x0002c15c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002c160 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002c164 BNE
        if S.R13 ~= S.R0 then S.pc = 0x2c100 else S.pc = 0x2c168 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c148] = 8

EsoDoom.AotBlocks[0x2c168] = function(S)
        -- 0x0002c168 SW
        S.mem[(S.R8 + (252))] = S.R0
        -- 0x0002c16c LW
        S.R11 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002c170 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002c174 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002c178 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002c17c ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002c180 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002c184 JAL
        S.pc = 0x207a8
        return
end
EsoDoom.AotBlockInsnCounts[0x2c168] = 8

EsoDoom.AotBlocks[0x2c16c] = function(S)
        -- 0x0002c16c LW
        S.R11 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002c170 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002c174 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002c178 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002c17c ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002c180 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002c184 JAL
        S.pc = 0x207a8
        return
end
EsoDoom.AotBlockInsnCounts[0x2c16c] = 7

EsoDoom.AotBlocks[0x2c188] = function(S)
        -- 0x0002c188 LW
        S.R13 = S.mem[(S.R8 + (120))] or 0
        -- 0x0002c18c LUI
        S.R15 = 0x484000
        -- 0x0002c190 ADDI
        S.R15 = BitAnd((S.R15 + (588)), 0xFFFFFFFF)
        -- 0x0002c194 SLLI
        S.R14 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0002c198 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0002c19c SLLI
        S.R14 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x0002c1a0 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002c1a4 LUI
        S.R18 = 0x488000
        -- 0x0002c1a8 LW
        S.R13 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002c1ac ADDI
        S.R18 = BitAnd((S.R18 + (-1456)), 0xFFFFFFFF)
        -- 0x0002c1b0 JAL
        S.pc = 0x2c1fc
        return
end
EsoDoom.AotBlockInsnCounts[0x2c188] = 11

EsoDoom.AotBlocks[0x2c1b4] = function(S)
        -- 0x0002c1b4 LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002c1b8 LW
        S.R13 = S.mem[(S.R15 + (20))] or 0
        -- 0x0002c1bc SW
        S.mem[(S.R8 + (252))] = S.R15
        -- 0x0002c1c0 SW
        S.mem[(S.R8 + (256))] = S.R12
        -- 0x0002c1c4 SLLI
        S.R16 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002c1c8 BEQ
        if S.R13 == S.R0 then S.pc = 0x2c1dc else S.pc = 0x2c1cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c1b4] = 6

EsoDoom.AotBlocks[0x2c1cc] = function(S)
        -- 0x0002c1cc LW
        S.R13 = S.mem[(S.R15 + (24))] or 0
        -- 0x0002c1d0 SW
        S.mem[(S.R8 + (260))] = S.R16
        -- 0x0002c1d4 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002c1d8 SW
        S.mem[(S.R8 + (264))] = S.R13
        -- 0x0002c1dc LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002c1e0 BEQ
        if S.R14 == S.R0 then S.pc = 0x2c1f4 else S.pc = 0x2c1e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c1cc] = 6

EsoDoom.AotBlocks[0x2c1dc] = function(S)
        -- 0x0002c1dc LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002c1e0 BEQ
        if S.R14 == S.R0 then S.pc = 0x2c1f4 else S.pc = 0x2c1e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c1dc] = 2

EsoDoom.AotBlocks[0x2c1e4] = function(S)
        -- 0x0002c1e4 JALR
        do local t = S.R14 + (0); S.R1 = 0x2c1e8; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c1e4] = 1

EsoDoom.AotBlocks[0x2c1f4] = function(S)
        -- 0x0002c1f4 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002c1f8 BNE
        if S.R12 ~= S.R0 then S.pc = 0x2c220 else S.pc = 0x2c1fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c1f4] = 2

EsoDoom.AotBlocks[0x2c1fc] = function(S)
        -- 0x0002c1fc SLLI
        S.R14 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0002c200 SUB
        S.R15 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0002c204 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002c208 ADD
        S.R15 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0002c20c ADDI
        S.R11 = BitAnd((S.R8 + (252)), 0xFFFFFFFF)
        -- 0x0002c210 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002c214 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002c218 BNE
        if S.R13 ~= S.R0 then S.pc = 0x2c1b4 else S.pc = 0x2c21c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c1fc] = 8

EsoDoom.AotBlocks[0x2c21c] = function(S)
        -- 0x0002c21c SW
        S.mem[(S.R8 + (252))] = S.R0
        -- 0x0002c220 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002c224 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002c228 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002c22c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002c230 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c21c] = 6

EsoDoom.AotBlocks[0x2c220] = function(S)
        -- 0x0002c220 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002c224 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002c228 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002c22c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002c230 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c220] = 5

EsoDoom.AotBlocks[0x2c234] = function(S)
        -- 0x0002c234 ADDI
        S.R11 = BitAnd((S.R0 + (149)), 0xFFFFFFFF)
        -- 0x0002c238 JAL
        S.R1 = 0x2c23c
        S.pc = 0x29c90
        return
end
EsoDoom.AotBlockInsnCounts[0x2c234] = 2

EsoDoom.AotBlocks[0x2c23c] = function(S)
        -- 0x0002c23c JAL
        S.pc = 0x2c07c
        return
end
EsoDoom.AotBlockInsnCounts[0x2c23c] = 1

EsoDoom.AotBlocks[0x2c240] = function(S)
        -- 0x0002c240 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x0002c244 SW
        S.mem[(S.R8 + (196))] = S.R0
        -- 0x0002c248 LW
        S.R15 = S.mem[(S.R3 + (-112))] or 0
        -- 0x0002c24c LW
        S.R14 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x0002c250 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x3f)
        -- 0x0002c254 SLLI
        S.R13 = BitAnd((S.R13 * 512), 0xFFFFFFFF)
        -- 0x0002c258 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0002c25c LW
        S.R11 = S.mem[(S.R14 + (0))] or 0
        -- 0x0002c260 LW
        S.R10 = S.mem[(S.R8 + (36))] or 0
        -- 0x0002c264 SLLI
        S.R9 = BitAnd((S.R15 * 128), 0xFFFFFFFF)
        -- 0x0002c268 JAL
        S.R1 = 0x2c26c
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x2c240] = 11

EsoDoom.AotBlocks[0x2c248] = function(S)
        -- 0x0002c248 LW
        S.R15 = S.mem[(S.R3 + (-112))] or 0
        -- 0x0002c24c LW
        S.R14 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x0002c250 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x3f)
        -- 0x0002c254 SLLI
        S.R13 = BitAnd((S.R13 * 512), 0xFFFFFFFF)
        -- 0x0002c258 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0002c25c LW
        S.R11 = S.mem[(S.R14 + (0))] or 0
        -- 0x0002c260 LW
        S.R10 = S.mem[(S.R8 + (36))] or 0
        -- 0x0002c264 SLLI
        S.R9 = BitAnd((S.R15 * 128), 0xFFFFFFFF)
        -- 0x0002c268 JAL
        S.R1 = 0x2c26c
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x2c248] = 9

EsoDoom.AotBlocks[0x2c26c] = function(S)
        -- 0x0002c26c LUI
        S.R15 = 0x1000
        -- 0x0002c270 ADDI
        S.R15 = BitAnd((S.R15 + (-128)), 0xFFFFFFFF)
        -- 0x0002c274 AND
        S.R15 = EsoDoom.BitAnd(S.R9, S.R15)
        -- 0x0002c278 LUI
        S.R14 = 0x6e000
        -- 0x0002c27c ADDI
        S.R14 = BitAnd((S.R14 + (-1044)), 0xFFFFFFFF)
        -- 0x0002c280 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002c284 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0002c288 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002c28c LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002c290 LW
        S.R10 = S.mem[(S.R8 + (36))] or 0
        -- 0x0002c294 LUI
        S.R15 = 0x10000
        -- 0x0002c298 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0002c29c SW
        S.mem[(S.R18 + (8))] = S.R15
        -- 0x0002c2a0 JAL
        S.R1 = 0x2c2a4
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x2c26c] = 14

EsoDoom.AotBlocks[0x2c2a4] = function(S)
        -- 0x0002c2a4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002c2a8 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002c2ac LUI
        S.R15 = 0x200000
        -- 0x0002c2b0 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0002c2b4 SW
        S.mem[(S.R18 + (12))] = S.R10
        -- 0x0002c2b8 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0002c2bc LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002c2c0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002c2c4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c2a4] = 9

EsoDoom.AotBlocks[0x2c2c8] = function(S)
        -- 0x0002c2c8 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x0002c2cc JAL
        S.pc = 0x2c248
        return
end
EsoDoom.AotBlockInsnCounts[0x2c2c8] = 2

EsoDoom.AotBlocks[0x2c2d0] = function(S)
        -- 0x0002c2d0 LBU
        do local a = S.R10 + (13); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002c2d4 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002c2d8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x0002c2dc BEQ
        if S.R14 == S.R0 then S.pc = 0x2c2ec else S.pc = 0x2c2e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c2d0] = 4

EsoDoom.AotBlocks[0x2c2e0] = function(S)
        -- 0x0002c2e0 LW
        S.R13 = S.mem[(S.R10 + (124))] or 0
        -- 0x0002c2e4 ADDI
        S.R14 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0002c2e8 BEQ
        if S.R13 == S.R14 then S.pc = 0x2c2f8 else S.pc = 0x2c2ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c2e0] = 3

EsoDoom.AotBlocks[0x2c2ec] = function(S)
        -- 0x0002c2ec SW
        S.mem[(S.R15 + (208))] = S.R0
        -- 0x0002c2f0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002c2f4 JAL
        S.pc = 0x2bd8c
        return
end
EsoDoom.AotBlockInsnCounts[0x2c2ec] = 3

EsoDoom.AotBlocks[0x2c2f8] = function(S)
        -- 0x0002c2f8 LW
        S.R14 = S.mem[(S.R10 + (40))] or 0
        -- 0x0002c2fc BEQ
        if S.R14 == S.R0 then S.pc = 0x2c2ec else S.pc = 0x2c300 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c2f8] = 2

EsoDoom.AotBlocks[0x2c300] = function(S)
        -- 0x0002c300 LW
        S.R14 = S.mem[(S.R10 + (208))] or 0
        -- 0x0002c304 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0002c308 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0002c30c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0002c310 SW
        S.mem[(S.R10 + (208))] = S.R14
        -- 0x0002c314 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0002c318 JAL
        S.R1 = 0x2c31c
        S.pc = 0x2bd8c
        return
end
EsoDoom.AotBlockInsnCounts[0x2c300] = 7

EsoDoom.AotBlocks[0x2c31c] = function(S)
        -- 0x0002c31c BNE
        if S.R10 ~= S.R0 then S.pc = 0x2c32c else S.pc = 0x2c320 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c31c] = 1

EsoDoom.AotBlocks[0x2c320] = function(S)
        -- 0x0002c320 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002c324 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002c328 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c320] = 3

EsoDoom.AotBlocks[0x2c32c] = function(S)
        -- 0x0002c32c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002c330 ADDI
        S.R11 = BitAnd((S.R0 + (154)), 0xFFFFFFFF)
        -- 0x0002c334 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0002c338 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002c33c JAL
        S.R1 = 0x2c340
        S.pc = 0x29c90
        return
end
EsoDoom.AotBlockInsnCounts[0x2c32c] = 5

EsoDoom.AotBlocks[0x2c340] = function(S)
        -- 0x0002c340 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002c344 LUI
        S.R14 = 0x484000
        -- 0x0002c348 ADDI
        S.R14 = BitAnd((S.R14 + (588)), 0xFFFFFFFF)
        -- 0x0002c34c LW
        S.R12 = S.mem[(S.R15 + (120))] or 0
        -- 0x0002c350 LUI
        S.R17 = 0x488000
        -- 0x0002c354 ADDI
        S.R8 = BitAnd((S.R15 + (252)), 0xFFFFFFFF)
        -- 0x0002c358 SLLI
        S.R13 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x0002c35c ADD
        S.R13 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x0002c360 SLLI
        S.R13 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0002c364 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0002c368 LW
        S.R12 = S.mem[(S.R14 + (16))] or 0
        -- 0x0002c36c ADDI
        S.R17 = BitAnd((S.R17 + (-1456)), 0xFFFFFFFF)
        -- 0x0002c370 JAL
        S.pc = 0x2c3cc
        return
end
EsoDoom.AotBlockInsnCounts[0x2c340] = 13

EsoDoom.AotBlocks[0x2c374] = function(S)
        -- 0x0002c374 LW
        S.R16 = S.mem[(S.R14 + (8))] or 0
        -- 0x0002c378 LW
        S.R12 = S.mem[(S.R14 + (20))] or 0
        -- 0x0002c37c SW
        S.mem[(S.R15 + (252))] = S.R14
        -- 0x0002c380 SW
        S.mem[(S.R15 + (256))] = S.R16
        -- 0x0002c384 SLLI
        S.R6 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x0002c388 BEQ
        if S.R12 == S.R0 then S.pc = 0x2c39c else S.pc = 0x2c38c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c374] = 6

EsoDoom.AotBlocks[0x2c38c] = function(S)
        -- 0x0002c38c LW
        S.R12 = S.mem[(S.R14 + (24))] or 0
        -- 0x0002c390 SW
        S.mem[(S.R15 + (260))] = S.R6
        -- 0x0002c394 SLLI
        S.R12 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x0002c398 SW
        S.mem[(S.R15 + (264))] = S.R12
        -- 0x0002c39c LW
        S.R13 = S.mem[(S.R13 + (12))] or 0
        -- 0x0002c3a0 BEQ
        if S.R13 == S.R0 then S.pc = 0x2c3c4 else S.pc = 0x2c3a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c38c] = 6

EsoDoom.AotBlocks[0x2c39c] = function(S)
        -- 0x0002c39c LW
        S.R13 = S.mem[(S.R13 + (12))] or 0
        -- 0x0002c3a0 BEQ
        if S.R13 == S.R0 then S.pc = 0x2c3c4 else S.pc = 0x2c3a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c39c] = 2

EsoDoom.AotBlocks[0x2c3a4] = function(S)
        -- 0x0002c3a4 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0002c3a8 JALR
        do local t = S.R13 + (0); S.R1 = 0x2c3ac; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c3a4] = 2

EsoDoom.AotBlocks[0x2c3c4] = function(S)
        -- 0x0002c3c4 LW
        S.R12 = S.mem[(S.R14 + (16))] or 0
        -- 0x0002c3c8 BNE
        if S.R16 ~= S.R0 then S.pc = 0x2c3f0 else S.pc = 0x2c3cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c3c4] = 2

EsoDoom.AotBlocks[0x2c3cc] = function(S)
        -- 0x0002c3cc SLLI
        S.R13 = BitAnd((S.R12 * 8), 0xFFFFFFFF)
        -- 0x0002c3d0 SUB
        S.R14 = BitAnd((S.R13 - S.R12), 0xFFFFFFFF)
        -- 0x0002c3d4 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0002c3d8 ADD
        S.R14 = BitAnd((S.R17 + S.R14), 0xFFFFFFFF)
        -- 0x0002c3dc ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002c3e0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002c3e4 ADDI
        S.R13 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0002c3e8 BNE
        if S.R12 ~= S.R0 then S.pc = 0x2c374 else S.pc = 0x2c3ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c3cc] = 8

EsoDoom.AotBlocks[0x2c3ec] = function(S)
        -- 0x0002c3ec SW
        S.mem[(S.R15 + (252))] = S.R0
        -- 0x0002c3f0 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002c3f4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002c3f8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002c3fc ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002c400 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002c404 JAL
        S.pc = 0x207a8
        return
end
EsoDoom.AotBlockInsnCounts[0x2c3ec] = 7

EsoDoom.AotBlocks[0x2c3f0] = function(S)
        -- 0x0002c3f0 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002c3f4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002c3f8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002c3fc ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002c400 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002c404 JAL
        S.pc = 0x207a8
        return
end
EsoDoom.AotBlockInsnCounts[0x2c3f0] = 6

EsoDoom.AotBlocks[0x2c408] = function(S)
        -- 0x0002c408 JAL
        S.pc = 0x2bd8c
        return
end
EsoDoom.AotBlockInsnCounts[0x2c408] = 1

EsoDoom.AotBlocks[0x2c40c] = function(S)
        -- 0x0002c40c LW
        S.R15 = S.mem[(S.R11 + (12))] or 0
        -- 0x0002c410 LUI
        S.R13 = 0x60000
        -- 0x0002c414 LUI
        S.R14 = 0x800000
        -- 0x0002c418 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0002c41c SW
        S.mem[(S.R11 + (12))] = S.R15
        -- 0x0002c420 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2c51c else S.pc = 0x2c424 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c40c] = 6

EsoDoom.AotBlocks[0x2c424] = function(S)
        -- 0x0002c424 LW
        S.R13 = S.mem[(S.R10 + (4))] or 0
        -- 0x0002c428 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002c42c BEQ
        if S.R13 == S.R15 then S.pc = 0x2c520 else S.pc = 0x2c430 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c424] = 3

EsoDoom.AotBlocks[0x2c430] = function(S)
        -- 0x0002c430 LW
        S.R15 = S.mem[(S.R10 + (40))] or 0
        -- 0x0002c434 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0002c438 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0002c43c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0002c440 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002c444 BEQ
        if S.R15 == S.R0 then S.pc = 0x2c4f4 else S.pc = 0x2c448 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c430] = 6

EsoDoom.AotBlocks[0x2c448] = function(S)
        -- 0x0002c448 LW
        S.R12 = S.mem[(S.R10 + (124))] or 0
        -- 0x0002c44c LUI
        S.R15 = 0x484000
        -- 0x0002c450 ADDI
        S.R15 = BitAnd((S.R15 + (588)), 0xFFFFFFFF)
        -- 0x0002c454 SLLI
        S.R13 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x0002c458 ADD
        S.R13 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x0002c45c SLLI
        S.R13 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0002c460 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0002c464 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0002c468 ADDI
        S.R11 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0002c46c LUI
        S.R18 = 0x488000
        -- 0x0002c470 LW
        S.R13 = S.mem[(S.R15 + (4))] or 0
        -- 0x0002c474 SW
        S.mem[(S.R10 + (120))] = S.R12
        -- 0x0002c478 ADDI
        S.R18 = BitAnd((S.R18 + (-1456)), 0xFFFFFFFF)
        -- 0x0002c47c SW
        S.mem[(S.R10 + (264))] = S.R14
        -- 0x0002c480 SW
        S.mem[(S.R10 + (124))] = S.R11
        -- 0x0002c484 JAL
        S.pc = 0x2c4d0
        return
end
EsoDoom.AotBlockInsnCounts[0x2c448] = 16

EsoDoom.AotBlocks[0x2c488] = function(S)
        -- 0x0002c488 LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002c48c LW
        S.R13 = S.mem[(S.R15 + (20))] or 0
        -- 0x0002c490 SW
        S.mem[(S.R8 + (252))] = S.R15
        -- 0x0002c494 SW
        S.mem[(S.R8 + (256))] = S.R12
        -- 0x0002c498 SLLI
        S.R16 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002c49c BEQ
        if S.R13 == S.R0 then S.pc = 0x2c4b0 else S.pc = 0x2c4a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c488] = 6

EsoDoom.AotBlocks[0x2c4a0] = function(S)
        -- 0x0002c4a0 LW
        S.R13 = S.mem[(S.R15 + (24))] or 0
        -- 0x0002c4a4 SW
        S.mem[(S.R8 + (260))] = S.R16
        -- 0x0002c4a8 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002c4ac SW
        S.mem[(S.R8 + (264))] = S.R13
        -- 0x0002c4b0 LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002c4b4 BEQ
        if S.R14 == S.R0 then S.pc = 0x2c4c8 else S.pc = 0x2c4b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c4a0] = 6

EsoDoom.AotBlocks[0x2c4b0] = function(S)
        -- 0x0002c4b0 LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002c4b4 BEQ
        if S.R14 == S.R0 then S.pc = 0x2c4c8 else S.pc = 0x2c4b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c4b0] = 2

EsoDoom.AotBlocks[0x2c4b8] = function(S)
        -- 0x0002c4b8 JALR
        do local t = S.R14 + (0); S.R1 = 0x2c4bc; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c4b8] = 1

EsoDoom.AotBlocks[0x2c4c8] = function(S)
        -- 0x0002c4c8 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002c4cc BNE
        if S.R12 ~= S.R0 then S.pc = 0x2c508 else S.pc = 0x2c4d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c4c8] = 2

EsoDoom.AotBlocks[0x2c4d0] = function(S)
        -- 0x0002c4d0 SLLI
        S.R14 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0002c4d4 SUB
        S.R15 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0002c4d8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002c4dc ADD
        S.R15 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0002c4e0 ADDI
        S.R11 = BitAnd((S.R8 + (252)), 0xFFFFFFFF)
        -- 0x0002c4e4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002c4e8 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002c4ec BNE
        if S.R13 ~= S.R0 then S.pc = 0x2c488 else S.pc = 0x2c4f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c4d0] = 8

EsoDoom.AotBlocks[0x2c4f0] = function(S)
        -- 0x0002c4f0 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002c4f4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002c4f8 SW
        S.mem[(S.R8 + (252))] = S.R0
        -- 0x0002c4fc LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002c500 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002c504 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c4f0] = 6

EsoDoom.AotBlocks[0x2c4f4] = function(S)
        -- 0x0002c4f4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002c4f8 SW
        S.mem[(S.R8 + (252))] = S.R0
        -- 0x0002c4fc LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002c500 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002c504 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c4f4] = 5

EsoDoom.AotBlocks[0x2c504] = function(S)
        -- 0x0002c504 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c504] = 1

EsoDoom.AotBlocks[0x2c508] = function(S)
        -- 0x0002c508 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002c50c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002c510 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002c514 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002c518 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c508] = 5

EsoDoom.AotBlocks[0x2c51c] = function(S)
        -- 0x0002c51c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c51c] = 1

EsoDoom.AotBlocks[0x2c520] = function(S)
        -- 0x0002c520 SW
        S.mem[(S.R11 + (12))] = S.R14
        -- 0x0002c524 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c520] = 2

EsoDoom.AotBlocks[0x2c528] = function(S)
        -- 0x0002c528 LW
        S.R15 = S.mem[(S.R11 + (12))] or 0
        -- 0x0002c52c LUI
        S.R13 = 0xfffa0000
        -- 0x0002c530 LUI
        S.R14 = 0x200000
        -- 0x0002c534 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0002c538 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2c544 else S.pc = 0x2c53c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c528] = 5

EsoDoom.AotBlocks[0x2c53c] = function(S)
        -- 0x0002c53c SW
        S.mem[(S.R11 + (12))] = S.R15
        -- 0x0002c540 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c53c] = 2

EsoDoom.AotBlocks[0x2c540] = function(S)
        -- 0x0002c540 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c540] = 1

EsoDoom.AotBlocks[0x2c544] = function(S)
        -- 0x0002c544 LW
        S.R13 = S.mem[(S.R10 + (120))] or 0
        -- 0x0002c548 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0002c54c SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0002c550 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0002c554 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0002c558 SW
        S.mem[(S.R11 + (12))] = S.R14
        -- 0x0002c55c SLLI
        S.R14 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0002c560 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0002c564 LUI
        S.R15 = 0x484000
        -- 0x0002c568 ADDI
        S.R15 = BitAnd((S.R15 + (588)), 0xFFFFFFFF)
        -- 0x0002c56c SLLI
        S.R14 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x0002c570 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002c574 LUI
        S.R18 = 0x488000
        -- 0x0002c578 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002c57c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002c580 ADDI
        S.R18 = BitAnd((S.R18 + (-1456)), 0xFFFFFFFF)
        -- 0x0002c584 JAL
        S.pc = 0x2c5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x2c544] = 17

EsoDoom.AotBlocks[0x2c55c] = function(S)
        -- 0x0002c55c SLLI
        S.R14 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0002c560 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0002c564 LUI
        S.R15 = 0x484000
        -- 0x0002c568 ADDI
        S.R15 = BitAnd((S.R15 + (588)), 0xFFFFFFFF)
        -- 0x0002c56c SLLI
        S.R14 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x0002c570 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002c574 LUI
        S.R18 = 0x488000
        -- 0x0002c578 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002c57c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002c580 ADDI
        S.R18 = BitAnd((S.R18 + (-1456)), 0xFFFFFFFF)
        -- 0x0002c584 JAL
        S.pc = 0x2c5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x2c55c] = 11

EsoDoom.AotBlocks[0x2c588] = function(S)
        -- 0x0002c588 LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002c58c LW
        S.R13 = S.mem[(S.R15 + (20))] or 0
        -- 0x0002c590 SW
        S.mem[(S.R8 + (252))] = S.R15
        -- 0x0002c594 SW
        S.mem[(S.R8 + (256))] = S.R12
        -- 0x0002c598 SLLI
        S.R16 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002c59c BEQ
        if S.R13 == S.R0 then S.pc = 0x2c5b0 else S.pc = 0x2c5a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c588] = 6

EsoDoom.AotBlocks[0x2c5a0] = function(S)
        -- 0x0002c5a0 LW
        S.R13 = S.mem[(S.R15 + (24))] or 0
        -- 0x0002c5a4 SW
        S.mem[(S.R8 + (260))] = S.R16
        -- 0x0002c5a8 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002c5ac SW
        S.mem[(S.R8 + (264))] = S.R13
        -- 0x0002c5b0 LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002c5b4 BEQ
        if S.R14 == S.R0 then S.pc = 0x2c5c8 else S.pc = 0x2c5b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c5a0] = 6

EsoDoom.AotBlocks[0x2c5b0] = function(S)
        -- 0x0002c5b0 LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002c5b4 BEQ
        if S.R14 == S.R0 then S.pc = 0x2c5c8 else S.pc = 0x2c5b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c5b0] = 2

EsoDoom.AotBlocks[0x2c5b8] = function(S)
        -- 0x0002c5b8 JALR
        do local t = S.R14 + (0); S.R1 = 0x2c5bc; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c5b8] = 1

EsoDoom.AotBlocks[0x2c5c8] = function(S)
        -- 0x0002c5c8 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002c5cc BNE
        if S.R12 ~= S.R0 then S.pc = 0x2c5f4 else S.pc = 0x2c5d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c5c8] = 2

EsoDoom.AotBlocks[0x2c5d0] = function(S)
        -- 0x0002c5d0 SLLI
        S.R14 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0002c5d4 SUB
        S.R15 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0002c5d8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002c5dc ADD
        S.R15 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0002c5e0 ADDI
        S.R11 = BitAnd((S.R8 + (252)), 0xFFFFFFFF)
        -- 0x0002c5e4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002c5e8 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002c5ec BNE
        if S.R13 ~= S.R0 then S.pc = 0x2c588 else S.pc = 0x2c5f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c5d0] = 8

EsoDoom.AotBlocks[0x2c5f0] = function(S)
        -- 0x0002c5f0 SW
        S.mem[(S.R8 + (252))] = S.R0
        -- 0x0002c5f4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002c5f8 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002c5fc LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002c600 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002c604 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c5f0] = 6

EsoDoom.AotBlocks[0x2c5f4] = function(S)
        -- 0x0002c5f4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002c5f8 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002c5fc LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002c600 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002c604 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c5f4] = 5

EsoDoom.AotBlocks[0x2c608] = function(S)
        -- 0x0002c608 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0002c60c SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0002c610 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002c614 LW
        S.R10 = S.mem[(S.R10 + (0))] or 0
        -- 0x0002c618 ADDI
        S.R11 = BitAnd((S.R0 + (155)), 0xFFFFFFFF)
        -- 0x0002c61c SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0002c620 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0002c624 JAL
        S.R1 = 0x2c628
        S.pc = 0x29c90
        return
end
EsoDoom.AotBlockInsnCounts[0x2c608] = 8

EsoDoom.AotBlocks[0x2c628] = function(S)
        -- 0x0002c628 LW
        S.R13 = S.mem[(S.R8 + (120))] or 0
        -- 0x0002c62c LUI
        S.R15 = 0x484000
        -- 0x0002c630 ADDI
        S.R15 = BitAnd((S.R15 + (588)), 0xFFFFFFFF)
        -- 0x0002c634 SLLI
        S.R14 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0002c638 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0002c63c SLLI
        S.R14 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x0002c640 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002c644 LUI
        S.R18 = 0x488000
        -- 0x0002c648 LW
        S.R13 = S.mem[(S.R15 + (20))] or 0
        -- 0x0002c64c ADDI
        S.R18 = BitAnd((S.R18 + (-1456)), 0xFFFFFFFF)
        -- 0x0002c650 JAL
        S.pc = 0x2c69c
        return
end
EsoDoom.AotBlockInsnCounts[0x2c628] = 11

EsoDoom.AotBlocks[0x2c654] = function(S)
        -- 0x0002c654 LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002c658 LW
        S.R13 = S.mem[(S.R15 + (20))] or 0
        -- 0x0002c65c SW
        S.mem[(S.R8 + (268))] = S.R15
        -- 0x0002c660 SW
        S.mem[(S.R8 + (272))] = S.R12
        -- 0x0002c664 SLLI
        S.R16 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002c668 BEQ
        if S.R13 == S.R0 then S.pc = 0x2c67c else S.pc = 0x2c66c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c654] = 6

EsoDoom.AotBlocks[0x2c66c] = function(S)
        -- 0x0002c66c LW
        S.R13 = S.mem[(S.R15 + (24))] or 0
        -- 0x0002c670 SW
        S.mem[(S.R8 + (276))] = S.R16
        -- 0x0002c674 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002c678 SW
        S.mem[(S.R8 + (280))] = S.R13
        -- 0x0002c67c LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002c680 BEQ
        if S.R14 == S.R0 then S.pc = 0x2c694 else S.pc = 0x2c684 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c66c] = 6

EsoDoom.AotBlocks[0x2c67c] = function(S)
        -- 0x0002c67c LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002c680 BEQ
        if S.R14 == S.R0 then S.pc = 0x2c694 else S.pc = 0x2c684 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c67c] = 2

EsoDoom.AotBlocks[0x2c684] = function(S)
        -- 0x0002c684 JALR
        do local t = S.R14 + (0); S.R1 = 0x2c688; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c684] = 1

EsoDoom.AotBlocks[0x2c694] = function(S)
        -- 0x0002c694 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002c698 BNE
        if S.R12 ~= S.R0 then S.pc = 0x2c6c0 else S.pc = 0x2c69c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c694] = 2

EsoDoom.AotBlocks[0x2c69c] = function(S)
        -- 0x0002c69c SLLI
        S.R14 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0002c6a0 SUB
        S.R15 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0002c6a4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002c6a8 ADD
        S.R15 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0002c6ac ADDI
        S.R11 = BitAnd((S.R8 + (268)), 0xFFFFFFFF)
        -- 0x0002c6b0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002c6b4 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002c6b8 BNE
        if S.R13 ~= S.R0 then S.pc = 0x2c654 else S.pc = 0x2c6bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c69c] = 8

EsoDoom.AotBlocks[0x2c6bc] = function(S)
        -- 0x0002c6bc SW
        S.mem[(S.R8 + (268))] = S.R0
        -- 0x0002c6c0 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002c6c4 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002c6c8 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002c6cc ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002c6d0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c6bc] = 6

EsoDoom.AotBlocks[0x2c6c0] = function(S)
        -- 0x0002c6c0 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002c6c4 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002c6c8 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002c6cc ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002c6d0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c6c0] = 5

EsoDoom.AotBlocks[0x2c6d4] = function(S)
        -- 0x0002c6d4 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0002c6d8 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0002c6dc SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0002c6e0 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002c6e4 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0002c6e8 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0002c6ec JAL
        S.R1 = 0x2c6f0
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2c6d4] = 7

EsoDoom.AotBlocks[0x2c6f0] = function(S)
        -- 0x0002c6f0 LUI
        S.R15 = 0x66666000
        -- 0x0002c6f4 ADDI
        S.R15 = BitAnd((S.R15 + (1639)), 0xFFFFFFFF)
        -- 0x0002c6f8 MULH
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x0002c6fc SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x0002c700 LW
        S.R13 = S.mem[(S.R8 + (56))] or 0
        -- 0x0002c704 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x0002c708 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0002c70c SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002c710 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0002c714 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0002c718 SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x0002c71c ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0002c720 SLLI
        S.R14 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x0002c724 BEQ
        if S.R13 == S.R0 then S.pc = 0x2c734 else S.pc = 0x2c728 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c6f0] = 14

EsoDoom.AotBlocks[0x2c728] = function(S)
        -- 0x0002c728 SLLI
        S.R10 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0002c72c ADD
        S.R14 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0002c730 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0002c734 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002c738 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0002c73c LW
        S.R9 = S.mem[(S.R15 + (32))] or 0
        -- 0x0002c740 JAL
        S.R1 = 0x2c744
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2c728] = 7

EsoDoom.AotBlocks[0x2c734] = function(S)
        -- 0x0002c734 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002c738 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0002c73c LW
        S.R9 = S.mem[(S.R15 + (32))] or 0
        -- 0x0002c740 JAL
        S.R1 = 0x2c744
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2c734] = 4

EsoDoom.AotBlocks[0x2c744] = function(S)
        -- 0x0002c744 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002c748 JAL
        S.R1 = 0x2c74c
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2c744] = 2

EsoDoom.AotBlocks[0x2c74c] = function(S)
        -- 0x0002c74c SUB
        S.R11 = BitAnd((S.R18 - S.R10), 0xFFFFFFFF)
        -- 0x0002c750 SLLI
        S.R11 = BitAnd((S.R11 * 262144), 0xFFFFFFFF)
        -- 0x0002c754 LW
        S.R10 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002c758 ADD
        S.R9 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x0002c75c ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002c760 LUI
        S.R12 = 0x400000
        -- 0x0002c764 JAL
        S.R1 = 0x2c768
        S.pc = 0x282e4
        return
end
EsoDoom.AotBlockInsnCounts[0x2c74c] = 7

EsoDoom.AotBlocks[0x2c768] = function(S)
        -- 0x0002c768 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002c76c LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002c770 LW
        S.R10 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002c774 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002c778 LUI
        S.R12 = 0x400000
        -- 0x0002c77c JAL
        S.R1 = 0x2c780
        S.pc = 0x283c4
        return
end
EsoDoom.AotBlockInsnCounts[0x2c768] = 6

EsoDoom.AotBlocks[0x2c780] = function(S)
        -- 0x0002c780 LW
        S.R15 = S.mem[(S.R3 + (-396))] or 0
        -- 0x0002c784 BEQ
        if S.R15 == S.R0 then S.pc = 0x2c7a4 else S.pc = 0x2c788 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c780] = 2

EsoDoom.AotBlocks[0x2c788] = function(S)
        -- 0x0002c788 LW
        S.R8 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002c78c LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002c790 LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002c794 LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x0002c798 LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x0002c79c JAL
        S.R1 = 0x2c7a0
        S.pc = 0x3c1a4
        return
end
EsoDoom.AotBlockInsnCounts[0x2c788] = 6

EsoDoom.AotBlocks[0x2c7a0] = function(S)
        -- 0x0002c7a0 SW
        S.mem[(S.R8 + (32))] = S.R10
        -- 0x0002c7a4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002c7a8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002c7ac LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002c7b0 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002c7b4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002c7b8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c7a0] = 7

EsoDoom.AotBlocks[0x2c7a4] = function(S)
        -- 0x0002c7a4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002c7a8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002c7ac LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002c7b0 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002c7b4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002c7b8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c7a4] = 6

EsoDoom.AotBlocks[0x2c7bc] = function(S)
        -- 0x0002c7bc ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0002c7c0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0002c7c4 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0002c7c8 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0002c7cc SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0002c7d0 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002c7d4 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0002c7d8 JAL
        S.R1 = 0x2c7dc
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2c7bc] = 8

EsoDoom.AotBlocks[0x2c7dc] = function(S)
        -- 0x0002c7dc LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x0002c7e0 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002c7e4 LW
        S.R18 = S.mem[(S.R15 + (32))] or 0
        -- 0x0002c7e8 JAL
        S.R1 = 0x2c7ec
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2c7dc] = 4

EsoDoom.AotBlocks[0x2c7ec] = function(S)
        -- 0x0002c7ec ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002c7f0 JAL
        S.R1 = 0x2c7f4
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2c7ec] = 2

EsoDoom.AotBlocks[0x2c7f4] = function(S)
        -- 0x0002c7f4 SUB
        S.R11 = BitAnd((S.R19 - S.R10), 0xFFFFFFFF)
        -- 0x0002c7f8 SLLI
        S.R11 = BitAnd((S.R11 * 262144), 0xFFFFFFFF)
        -- 0x0002c7fc LW
        S.R10 = S.mem[(S.R9 + (0))] or 0
        -- 0x0002c800 ADD
        S.R18 = BitAnd((S.R11 + S.R18), 0xFFFFFFFF)
        -- 0x0002c804 LUI
        S.R12 = 0x400000
        -- 0x0002c808 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002c80c ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0002c810 JAL
        S.R1 = 0x2c814
        S.pc = 0x282e4
        return
end
EsoDoom.AotBlockInsnCounts[0x2c7f4] = 8

EsoDoom.AotBlocks[0x2c814] = function(S)
        -- 0x0002c814 LUI
        S.R15 = 0x66666000
        -- 0x0002c818 ADDI
        S.R15 = BitAnd((S.R15 + (1639)), 0xFFFFFFFF)
        -- 0x0002c81c MULH
        do local a = S.R8; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x0002c820 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 31), 0xFFFFFFFF)
        -- 0x0002c824 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002c828 LW
        S.R10 = S.mem[(S.R9 + (0))] or 0
        -- 0x0002c82c LUI
        S.R12 = 0x400000
        -- 0x0002c830 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002c834 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0002c838 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x0002c83c SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0002c840 SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002c844 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0002c848 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0002c84c SUB
        S.R14 = BitAnd((S.R8 - S.R15), 0xFFFFFFFF)
        -- 0x0002c850 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0002c854 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0002c858 JAL
        S.R1 = 0x2c85c
        S.pc = 0x283c4
        return
end
EsoDoom.AotBlockInsnCounts[0x2c814] = 18

EsoDoom.AotBlocks[0x2c85c] = function(S)
        -- 0x0002c85c LW
        S.R15 = S.mem[(S.R3 + (-396))] or 0
        -- 0x0002c860 BEQ
        if S.R15 == S.R0 then S.pc = 0x2c8b0 else S.pc = 0x2c864 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c85c] = 2

EsoDoom.AotBlocks[0x2c864] = function(S)
        -- 0x0002c864 LW
        S.R14 = S.mem[(S.R9 + (0))] or 0
        -- 0x0002c868 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002c86c LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002c870 LW
        S.R11 = S.mem[(S.R14 + (16))] or 0
        -- 0x0002c874 LW
        S.R10 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002c878 JAL
        S.R1 = 0x2c87c
        S.pc = 0x3c1a4
        return
end
EsoDoom.AotBlockInsnCounts[0x2c864] = 6

EsoDoom.AotBlocks[0x2c87c] = function(S)
        -- 0x0002c87c LW
        S.R14 = S.mem[(S.R9 + (0))] or 0
        -- 0x0002c880 LUI
        S.R12 = 0x80000000
        -- 0x0002c884 LW
        S.R15 = S.mem[(S.R14 + (32))] or 0
        -- 0x0002c888 SUB
        S.R13 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x0002c88c BGEU
        if S.R12 >= S.R13 then S.pc = 0x2c8cc else S.pc = 0x2c890 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c87c] = 5

EsoDoom.AotBlocks[0x2c890] = function(S)
        -- 0x0002c890 LUI
        S.R12 = 0xfcccd000
        -- 0x0002c894 ADDI
        S.R12 = BitAnd((S.R12 + (-819)), 0xFFFFFFFF)
        -- 0x0002c898 BLT
        do local a = S.R13; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2c8e8 else S.pc = 0x2c89c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c890] = 3

EsoDoom.AotBlocks[0x2c89c] = function(S)
        -- 0x0002c89c ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0002c8a0 LW
        S.R13 = S.mem[(S.R14 + (104))] or 0
        -- 0x0002c8a4 SW
        S.mem[(S.R14 + (32))] = S.R15
        -- 0x0002c8a8 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R13, 0x80), 0xFFFFFFFF)
        -- 0x0002c8ac SW
        S.mem[(S.R14 + (104))] = S.R15
        -- 0x0002c8b0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002c8b4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002c8b8 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002c8bc LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002c8c0 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002c8c4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002c8c8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c89c] = 12

EsoDoom.AotBlocks[0x2c8a0] = function(S)
        -- 0x0002c8a0 LW
        S.R13 = S.mem[(S.R14 + (104))] or 0
        -- 0x0002c8a4 SW
        S.mem[(S.R14 + (32))] = S.R15
        -- 0x0002c8a8 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R13, 0x80), 0xFFFFFFFF)
        -- 0x0002c8ac SW
        S.mem[(S.R14 + (104))] = S.R15
        -- 0x0002c8b0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002c8b4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002c8b8 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002c8bc LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002c8c0 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002c8c4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002c8c8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c8a0] = 11

EsoDoom.AotBlocks[0x2c8b0] = function(S)
        -- 0x0002c8b0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002c8b4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002c8b8 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002c8bc LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002c8c0 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002c8c4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002c8c8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c8b0] = 7

EsoDoom.AotBlocks[0x2c8cc] = function(S)
        -- 0x0002c8cc LUI
        S.R12 = 0x3333000
        -- 0x0002c8d0 ADDI
        S.R12 = BitAnd((S.R12 + (819)), 0xFFFFFFFF)
        -- 0x0002c8d4 BGEU
        if S.R12 >= S.R13 then S.pc = 0x2c89c else S.pc = 0x2c8d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c8cc] = 3

EsoDoom.AotBlocks[0x2c8d8] = function(S)
        -- 0x0002c8d8 LUI
        S.R15 = 0xfcf3d000
        -- 0x0002c8dc ADDI
        S.R15 = BitAnd((S.R15 + (-195)), 0xFFFFFFFF)
        -- 0x0002c8e0 ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0002c8e4 JAL
        S.pc = 0x2c8a0
        return
end
EsoDoom.AotBlockInsnCounts[0x2c8d8] = 4

EsoDoom.AotBlocks[0x2c8e8] = function(S)
        -- 0x0002c8e8 LUI
        S.R15 = 0x30c3000
        -- 0x0002c8ec ADDI
        S.R15 = BitAnd((S.R15 + (195)), 0xFFFFFFFF)
        -- 0x0002c8f0 ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0002c8f4 JAL
        S.pc = 0x2c8a0
        return
end
EsoDoom.AotBlockInsnCounts[0x2c8e8] = 4

EsoDoom.AotBlocks[0x2c8f8] = function(S)
        -- 0x0002c8f8 LW
        S.R13 = S.mem[(S.R10 + (120))] or 0
        -- 0x0002c8fc LUI
        S.R15 = 0x484000
        -- 0x0002c900 ADDI
        S.R15 = BitAnd((S.R15 + (588)), 0xFFFFFFFF)
        -- 0x0002c904 SLLI
        S.R14 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0002c908 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0002c90c SLLI
        S.R14 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x0002c910 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002c914 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002c918 ADDI
        S.R11 = BitAnd((S.R0 + (33)), 0xFFFFFFFF)
        -- 0x0002c91c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002c920 ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0002c924 LW
        S.R14 = S.mem[(S.R15 + (164))] or 0
        -- 0x0002c928 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0002c92c SW
        S.mem[(S.R15 + (164))] = S.R14
        -- 0x0002c930 LW
        S.R10 = S.mem[(S.R10 + (0))] or 0
        -- 0x0002c934 JAL
        S.pc = 0x2b5f0
        return
end
EsoDoom.AotBlockInsnCounts[0x2c8f8] = 16

EsoDoom.AotBlocks[0x2c938] = function(S)
        -- 0x0002c938 LW
        S.R13 = S.mem[(S.R10 + (120))] or 0
        -- 0x0002c93c LUI
        S.R15 = 0x484000
        -- 0x0002c940 ADDI
        S.R15 = BitAnd((S.R15 + (588)), 0xFFFFFFFF)
        -- 0x0002c944 SLLI
        S.R14 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0002c948 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0002c94c SLLI
        S.R14 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x0002c950 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002c954 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002c958 ADDI
        S.R11 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x0002c95c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002c960 ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0002c964 LW
        S.R14 = S.mem[(S.R15 + (164))] or 0
        -- 0x0002c968 ADDI
        S.R14 = BitAnd((S.R14 + (-40)), 0xFFFFFFFF)
        -- 0x0002c96c SW
        S.mem[(S.R15 + (164))] = S.R14
        -- 0x0002c970 LW
        S.R10 = S.mem[(S.R10 + (0))] or 0
        -- 0x0002c974 JAL
        S.pc = 0x2b5f0
        return
end
EsoDoom.AotBlockInsnCounts[0x2c938] = 16

EsoDoom.AotBlocks[0x2c978] = function(S)
        -- 0x0002c978 LW
        S.R12 = S.mem[(S.R10 + (120))] or 0
        -- 0x0002c97c LUI
        S.R14 = 0x484000
        -- 0x0002c980 ADDI
        S.R14 = BitAnd((S.R14 + (588)), 0xFFFFFFFF)
        -- 0x0002c984 SLLI
        S.R13 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x0002c988 ADD
        S.R15 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x0002c98c SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0002c990 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0002c994 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002c998 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0002c99c ADD
        S.R13 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x0002c9a0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002c9a4 ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0002c9a8 LW
        S.R11 = S.mem[(S.R15 + (164))] or 0
        -- 0x0002c9ac SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0002c9b0 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x0002c9b4 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0002c9b8 SLLI
        S.R13 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0002c9bc SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0002c9c0 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x0002c9c4 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0002c9c8 SW
        S.mem[(S.R15 + (164))] = S.R11
        -- 0x0002c9cc LW
        S.R9 = S.mem[(S.R14 + (20))] or 0
        -- 0x0002c9d0 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002c9d4 JAL
        S.R1 = 0x2c9d8
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2c978] = 24

EsoDoom.AotBlocks[0x2c9d8] = function(S)
        -- 0x0002c9d8 ANDI
        S.R13 = EsoDoom.BitAnd(S.R10, 0x1)
        -- 0x0002c9dc LUI
        S.R18 = 0x488000
        -- 0x0002c9e0 ADD
        S.R13 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x0002c9e4 ADDI
        S.R18 = BitAnd((S.R18 + (-1456)), 0xFFFFFFFF)
        -- 0x0002c9e8 JAL
        S.pc = 0x2ca34
        return
end
EsoDoom.AotBlockInsnCounts[0x2c9d8] = 5

EsoDoom.AotBlocks[0x2c9ec] = function(S)
        -- 0x0002c9ec LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002c9f0 LW
        S.R13 = S.mem[(S.R15 + (20))] or 0
        -- 0x0002c9f4 SW
        S.mem[(S.R8 + (268))] = S.R15
        -- 0x0002c9f8 SW
        S.mem[(S.R8 + (272))] = S.R12
        -- 0x0002c9fc SLLI
        S.R16 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002ca00 BEQ
        if S.R13 == S.R0 then S.pc = 0x2ca14 else S.pc = 0x2ca04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c9ec] = 6

EsoDoom.AotBlocks[0x2ca04] = function(S)
        -- 0x0002ca04 LW
        S.R13 = S.mem[(S.R15 + (24))] or 0
        -- 0x0002ca08 SW
        S.mem[(S.R8 + (276))] = S.R16
        -- 0x0002ca0c SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002ca10 SW
        S.mem[(S.R8 + (280))] = S.R13
        -- 0x0002ca14 LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002ca18 BEQ
        if S.R14 == S.R0 then S.pc = 0x2ca2c else S.pc = 0x2ca1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ca04] = 6

EsoDoom.AotBlocks[0x2ca14] = function(S)
        -- 0x0002ca14 LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002ca18 BEQ
        if S.R14 == S.R0 then S.pc = 0x2ca2c else S.pc = 0x2ca1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ca14] = 2

EsoDoom.AotBlocks[0x2ca1c] = function(S)
        -- 0x0002ca1c JALR
        do local t = S.R14 + (0); S.R1 = 0x2ca20; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ca1c] = 1

EsoDoom.AotBlocks[0x2ca2c] = function(S)
        -- 0x0002ca2c LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002ca30 BNE
        if S.R12 ~= S.R0 then S.pc = 0x2ca58 else S.pc = 0x2ca34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ca2c] = 2

EsoDoom.AotBlocks[0x2ca34] = function(S)
        -- 0x0002ca34 SLLI
        S.R14 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0002ca38 SUB
        S.R15 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0002ca3c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002ca40 ADD
        S.R15 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0002ca44 ADDI
        S.R11 = BitAnd((S.R8 + (268)), 0xFFFFFFFF)
        -- 0x0002ca48 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002ca4c ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002ca50 BNE
        if S.R13 ~= S.R0 then S.pc = 0x2c9ec else S.pc = 0x2ca54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ca34] = 8

EsoDoom.AotBlocks[0x2ca54] = function(S)
        -- 0x0002ca54 SW
        S.mem[(S.R8 + (268))] = S.R0
        -- 0x0002ca58 LW
        S.R10 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002ca5c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002ca60 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002ca64 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0002ca68 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002ca6c ADDI
        S.R11 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x0002ca70 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002ca74 JAL
        S.pc = 0x2b5f0
        return
end
EsoDoom.AotBlockInsnCounts[0x2ca54] = 9

EsoDoom.AotBlocks[0x2ca58] = function(S)
        -- 0x0002ca58 LW
        S.R10 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002ca5c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002ca60 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002ca64 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0002ca68 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002ca6c ADDI
        S.R11 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x0002ca70 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002ca74 JAL
        S.pc = 0x2b5f0
        return
end
EsoDoom.AotBlockInsnCounts[0x2ca58] = 8

EsoDoom.AotBlocks[0x2ca78] = function(S)
        -- 0x0002ca78 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0002ca7c SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0002ca80 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002ca84 LW
        S.R10 = S.mem[(S.R10 + (0))] or 0
        -- 0x0002ca88 ADDI
        S.R11 = BitAnd((S.R0 + (155)), 0xFFFFFFFF)
        -- 0x0002ca8c SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0002ca90 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0002ca94 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0002ca98 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0002ca9c JAL
        S.R1 = 0x2caa0
        S.pc = 0x29c90
        return
end
EsoDoom.AotBlockInsnCounts[0x2ca78] = 10

EsoDoom.AotBlocks[0x2caa0] = function(S)
        -- 0x0002caa0 LW
        S.R12 = S.mem[(S.R8 + (120))] or 0
        -- 0x0002caa4 LUI
        S.R14 = 0x484000
        -- 0x0002caa8 ADDI
        S.R14 = BitAnd((S.R14 + (588)), 0xFFFFFFFF)
        -- 0x0002caac SLLI
        S.R13 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x0002cab0 ADD
        S.R15 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x0002cab4 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0002cab8 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0002cabc LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002cac0 ADD
        S.R13 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x0002cac4 SLLI
        S.R13 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0002cac8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002cacc ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x0002cad0 LW
        S.R11 = S.mem[(S.R15 + (164))] or 0
        -- 0x0002cad4 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0002cad8 LUI
        S.R18 = 0x488000
        -- 0x0002cadc ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x0002cae0 SW
        S.mem[(S.R15 + (164))] = S.R11
        -- 0x0002cae4 LW
        S.R13 = S.mem[(S.R14 + (20))] or 0
        -- 0x0002cae8 ADDI
        S.R18 = BitAnd((S.R18 + (-1456)), 0xFFFFFFFF)
        -- 0x0002caec ADDI
        S.R9 = BitAnd((S.R8 + (268)), 0xFFFFFFFF)
        -- 0x0002caf0 JAL
        S.pc = 0x2cb3c
        return
end
EsoDoom.AotBlockInsnCounts[0x2caa0] = 21

EsoDoom.AotBlocks[0x2caf4] = function(S)
        -- 0x0002caf4 LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002caf8 LW
        S.R13 = S.mem[(S.R15 + (20))] or 0
        -- 0x0002cafc SW
        S.mem[(S.R8 + (268))] = S.R15
        -- 0x0002cb00 SW
        S.mem[(S.R8 + (272))] = S.R12
        -- 0x0002cb04 SLLI
        S.R16 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002cb08 BEQ
        if S.R13 == S.R0 then S.pc = 0x2cb1c else S.pc = 0x2cb0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2caf4] = 6

EsoDoom.AotBlocks[0x2cb0c] = function(S)
        -- 0x0002cb0c LW
        S.R13 = S.mem[(S.R15 + (24))] or 0
        -- 0x0002cb10 SW
        S.mem[(S.R8 + (276))] = S.R16
        -- 0x0002cb14 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002cb18 SW
        S.mem[(S.R8 + (280))] = S.R13
        -- 0x0002cb1c LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002cb20 BEQ
        if S.R14 == S.R0 then S.pc = 0x2cb34 else S.pc = 0x2cb24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2cb0c] = 6

EsoDoom.AotBlocks[0x2cb1c] = function(S)
        -- 0x0002cb1c LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002cb20 BEQ
        if S.R14 == S.R0 then S.pc = 0x2cb34 else S.pc = 0x2cb24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2cb1c] = 2

EsoDoom.AotBlocks[0x2cb24] = function(S)
        -- 0x0002cb24 JALR
        do local t = S.R14 + (0); S.R1 = 0x2cb28; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2cb24] = 1

EsoDoom.AotBlocks[0x2cb34] = function(S)
        -- 0x0002cb34 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002cb38 BNE
        if S.R12 ~= S.R0 then S.pc = 0x2cb60 else S.pc = 0x2cb3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2cb34] = 2

EsoDoom.AotBlocks[0x2cb3c] = function(S)
        -- 0x0002cb3c SLLI
        S.R14 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0002cb40 SUB
        S.R15 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0002cb44 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002cb48 ADD
        S.R15 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0002cb4c ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002cb50 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002cb54 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002cb58 BNE
        if S.R13 ~= S.R0 then S.pc = 0x2caf4 else S.pc = 0x2cb5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2cb3c] = 8

EsoDoom.AotBlocks[0x2cb5c] = function(S)
        -- 0x0002cb5c SW
        S.mem[(S.R8 + (268))] = S.R0
        -- 0x0002cb60 LW
        S.R9 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002cb64 LUI
        S.R12 = 0x4000000
        -- 0x0002cb68 LW
        S.R15 = S.mem[(S.R9 + (32))] or 0
        -- 0x0002cb6c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002cb70 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002cb74 ADDI
        S.R19 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002cb78 JAL
        S.R1 = 0x2cb7c
        S.pc = 0x282e4
        return
end
EsoDoom.AotBlockInsnCounts[0x2cb5c] = 8

EsoDoom.AotBlocks[0x2cb60] = function(S)
        -- 0x0002cb60 LW
        S.R9 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002cb64 LUI
        S.R12 = 0x4000000
        -- 0x0002cb68 LW
        S.R15 = S.mem[(S.R9 + (32))] or 0
        -- 0x0002cb6c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002cb70 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002cb74 ADDI
        S.R19 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002cb78 JAL
        S.R1 = 0x2cb7c
        S.pc = 0x282e4
        return
end
EsoDoom.AotBlockInsnCounts[0x2cb60] = 7

EsoDoom.AotBlocks[0x2cb7c] = function(S)
        -- 0x0002cb7c LW
        S.R14 = S.mem[(S.R3 + (-396))] or 0
        -- 0x0002cb80 SW
        S.mem[(S.R3 + (-292))] = S.R10
        -- 0x0002cb84 BEQ
        if S.R14 == S.R0 then S.pc = 0x2cc1c else S.pc = 0x2cb88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2cb7c] = 3

EsoDoom.AotBlocks[0x2cb88] = function(S)
        -- 0x0002cb88 LW
        S.R9 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002cb8c LW
        S.R8 = S.mem[(S.R8 + (208))] or 0
        -- 0x0002cb90 JAL
        S.R1 = 0x2cb94
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2cb88] = 3

EsoDoom.AotBlocks[0x2cb94] = function(S)
        -- 0x0002cb94 LUI
        S.R15 = 0x55555000
        -- 0x0002cb98 ADDI
        S.R15 = BitAnd((S.R15 + (1366)), 0xFFFFFFFF)
        -- 0x0002cb9c MULH
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x0002cba0 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x0002cba4 LW
        S.R11 = S.mem[(S.R9 + (32))] or 0
        -- 0x0002cba8 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0002cbac SLLI
        S.R14 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0002cbb0 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0002cbb4 SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x0002cbb8 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0002cbbc SLLI
        S.R14 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0002cbc0 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0002cbc4 BNE
        if S.R8 ~= S.R0 then S.pc = 0x2cbf0 else S.pc = 0x2cbc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2cb94] = 13

EsoDoom.AotBlocks[0x2cbc8] = function(S)
        -- 0x0002cbc8 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002cbcc LW
        S.R13 = S.mem[(S.R3 + (-292))] or 0
        -- 0x0002cbd0 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002cbd4 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002cbd8 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002cbdc ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002cbe0 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002cbe4 LUI
        S.R12 = 0x8000000
        -- 0x0002cbe8 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002cbec JAL
        S.pc = 0x283c4
        return
end
EsoDoom.AotBlockInsnCounts[0x2cbc8] = 10

EsoDoom.AotBlocks[0x2cbf0] = function(S)
        -- 0x0002cbf0 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0002cbf4 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0002cbf8 JAL
        S.R1 = 0x2cbfc
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2cbf0] = 3

EsoDoom.AotBlocks[0x2cbfc] = function(S)
        -- 0x0002cbfc ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002cc00 JAL
        S.R1 = 0x2cc04
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2cbfc] = 2

EsoDoom.AotBlocks[0x2cc04] = function(S)
        -- 0x0002cc04 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002cc08 SUB
        S.R8 = BitAnd((S.R8 - S.R10), 0xFFFFFFFF)
        -- 0x0002cc0c SLLI
        S.R8 = BitAnd((S.R8 * 262144), 0xFFFFFFFF)
        -- 0x0002cc10 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002cc14 ADD
        S.R11 = BitAnd((S.R11 + S.R8), 0xFFFFFFFF)
        -- 0x0002cc18 JAL
        S.pc = 0x2cbc8
        return
end
EsoDoom.AotBlockInsnCounts[0x2cc04] = 6

EsoDoom.AotBlocks[0x2cc1c] = function(S)
        -- 0x0002cc1c LUI
        S.R12 = 0x4000000
        -- 0x0002cc20 ADD
        S.R11 = BitAnd((S.R19 + S.R12), 0xFFFFFFFF)
        -- 0x0002cc24 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002cc28 JAL
        S.R1 = 0x2cc2c
        S.pc = 0x282e4
        return
end
EsoDoom.AotBlockInsnCounts[0x2cc1c] = 4

EsoDoom.AotBlocks[0x2cc2c] = function(S)
        -- 0x0002cc2c LW
        S.R15 = S.mem[(S.R3 + (-396))] or 0
        -- 0x0002cc30 SW
        S.mem[(S.R3 + (-292))] = S.R10
        -- 0x0002cc34 LUI
        S.R12 = 0x4000000
        -- 0x0002cc38 BNE
        if S.R15 ~= S.R0 then S.pc = 0x2cb88 else S.pc = 0x2cc3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2cc2c] = 4

EsoDoom.AotBlocks[0x2cc3c] = function(S)
        -- 0x0002cc3c SUB
        S.R11 = BitAnd((S.R19 - S.R12), 0xFFFFFFFF)
        -- 0x0002cc40 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002cc44 JAL
        S.R1 = 0x2cc48
        S.pc = 0x282e4
        return
end
EsoDoom.AotBlockInsnCounts[0x2cc3c] = 3

EsoDoom.AotBlocks[0x2cc48] = function(S)
        -- 0x0002cc48 SW
        S.mem[(S.R3 + (-292))] = S.R10
        -- 0x0002cc4c JAL
        S.pc = 0x2cb88
        return
end
EsoDoom.AotBlockInsnCounts[0x2cc48] = 2

EsoDoom.AotBlocks[0x2cc50] = function(S)
        -- 0x0002cc50 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0002cc54 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0002cc58 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002cc5c LW
        S.R10 = S.mem[(S.R10 + (0))] or 0
        -- 0x0002cc60 ADDI
        S.R11 = BitAnd((S.R0 + (155)), 0xFFFFFFFF)
        -- 0x0002cc64 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0002cc68 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0002cc6c SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0002cc70 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0002cc74 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0002cc78 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x0002cc7c SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x0002cc80 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x0002cc84 JAL
        S.R1 = 0x2cc88
        S.pc = 0x29c90
        return
end
EsoDoom.AotBlockInsnCounts[0x2cc50] = 14

EsoDoom.AotBlocks[0x2cc88] = function(S)
        -- 0x0002cc88 LW
        S.R12 = S.mem[(S.R8 + (120))] or 0
        -- 0x0002cc8c LUI
        S.R14 = 0x484000
        -- 0x0002cc90 ADDI
        S.R14 = BitAnd((S.R14 + (588)), 0xFFFFFFFF)
        -- 0x0002cc94 SLLI
        S.R13 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x0002cc98 ADD
        S.R15 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x0002cc9c SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0002cca0 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0002cca4 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002cca8 ADD
        S.R13 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x0002ccac SLLI
        S.R13 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0002ccb0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002ccb4 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x0002ccb8 LW
        S.R11 = S.mem[(S.R15 + (164))] or 0
        -- 0x0002ccbc ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0002ccc0 LUI
        S.R18 = 0x488000
        -- 0x0002ccc4 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x0002ccc8 SW
        S.mem[(S.R15 + (164))] = S.R11
        -- 0x0002cccc LW
        S.R13 = S.mem[(S.R14 + (20))] or 0
        -- 0x0002ccd0 ADDI
        S.R18 = BitAnd((S.R18 + (-1456)), 0xFFFFFFFF)
        -- 0x0002ccd4 JAL
        S.pc = 0x2cd20
        return
end
EsoDoom.AotBlockInsnCounts[0x2cc88] = 20

EsoDoom.AotBlocks[0x2ccd8] = function(S)
        -- 0x0002ccd8 LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002ccdc LW
        S.R13 = S.mem[(S.R15 + (20))] or 0
        -- 0x0002cce0 SW
        S.mem[(S.R8 + (268))] = S.R15
        -- 0x0002cce4 SW
        S.mem[(S.R8 + (272))] = S.R12
        -- 0x0002cce8 SLLI
        S.R16 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002ccec BEQ
        if S.R13 == S.R0 then S.pc = 0x2cd00 else S.pc = 0x2ccf0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ccd8] = 6

EsoDoom.AotBlocks[0x2ccf0] = function(S)
        -- 0x0002ccf0 LW
        S.R13 = S.mem[(S.R15 + (24))] or 0
        -- 0x0002ccf4 SW
        S.mem[(S.R8 + (276))] = S.R16
        -- 0x0002ccf8 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002ccfc SW
        S.mem[(S.R8 + (280))] = S.R13
        -- 0x0002cd00 LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002cd04 BEQ
        if S.R14 == S.R0 then S.pc = 0x2cd18 else S.pc = 0x2cd08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ccf0] = 6

EsoDoom.AotBlocks[0x2cd00] = function(S)
        -- 0x0002cd00 LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002cd04 BEQ
        if S.R14 == S.R0 then S.pc = 0x2cd18 else S.pc = 0x2cd08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2cd00] = 2

EsoDoom.AotBlocks[0x2cd08] = function(S)
        -- 0x0002cd08 JALR
        do local t = S.R14 + (0); S.R1 = 0x2cd0c; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2cd08] = 1

EsoDoom.AotBlocks[0x2cd18] = function(S)
        -- 0x0002cd18 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002cd1c BNE
        if S.R12 ~= S.R0 then S.pc = 0x2cd44 else S.pc = 0x2cd20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2cd18] = 2

EsoDoom.AotBlocks[0x2cd20] = function(S)
        -- 0x0002cd20 SLLI
        S.R14 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0002cd24 SUB
        S.R15 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0002cd28 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002cd2c ADD
        S.R15 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0002cd30 ADDI
        S.R11 = BitAnd((S.R8 + (268)), 0xFFFFFFFF)
        -- 0x0002cd34 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002cd38 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002cd3c BNE
        if S.R13 ~= S.R0 then S.pc = 0x2ccd8 else S.pc = 0x2cd40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2cd20] = 8

EsoDoom.AotBlocks[0x2cd40] = function(S)
        -- 0x0002cd40 SW
        S.mem[(S.R8 + (268))] = S.R0
        -- 0x0002cd44 LW
        S.R9 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002cd48 LUI
        S.R12 = 0x4000000
        -- 0x0002cd4c LW
        S.R18 = S.mem[(S.R9 + (32))] or 0
        -- 0x0002cd50 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002cd54 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002cd58 JAL
        S.R1 = 0x2cd5c
        S.pc = 0x282e4
        return
end
EsoDoom.AotBlockInsnCounts[0x2cd40] = 7

EsoDoom.AotBlocks[0x2cd44] = function(S)
        -- 0x0002cd44 LW
        S.R9 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002cd48 LUI
        S.R12 = 0x4000000
        -- 0x0002cd4c LW
        S.R18 = S.mem[(S.R9 + (32))] or 0
        -- 0x0002cd50 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002cd54 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002cd58 JAL
        S.R1 = 0x2cd5c
        S.pc = 0x282e4
        return
end
EsoDoom.AotBlockInsnCounts[0x2cd44] = 6

EsoDoom.AotBlocks[0x2cd5c] = function(S)
        -- 0x0002cd5c LW
        S.R15 = S.mem[(S.R3 + (-396))] or 0
        -- 0x0002cd60 SW
        S.mem[(S.R3 + (-292))] = S.R10
        -- 0x0002cd64 BEQ
        if S.R15 == S.R0 then S.pc = 0x2ce04 else S.pc = 0x2cd68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2cd5c] = 3

EsoDoom.AotBlocks[0x2cd68] = function(S)
        -- 0x0002cd68 LUI
        S.R19 = 0x55555000
        -- 0x0002cd6c ADDI
        S.R19 = BitAnd((S.R19 + (1366)), 0xFFFFFFFF)
        -- 0x0002cd70 ADDI
        S.R21 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0002cd74 LW
        S.R22 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002cd78 JAL
        S.R1 = 0x2cd7c
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2cd68] = 5

EsoDoom.AotBlocks[0x2cd74] = function(S)
        -- 0x0002cd74 LW
        S.R22 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002cd78 JAL
        S.R1 = 0x2cd7c
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2cd74] = 2

EsoDoom.AotBlocks[0x2cd7c] = function(S)
        -- 0x0002cd7c ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002cd80 LW
        S.R23 = S.mem[(S.R22 + (32))] or 0
        -- 0x0002cd84 JAL
        S.R1 = 0x2cd88
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2cd7c] = 3

EsoDoom.AotBlocks[0x2cd88] = function(S)
        -- 0x0002cd88 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002cd8c JAL
        S.R1 = 0x2cd90
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2cd88] = 2

EsoDoom.AotBlocks[0x2cd90] = function(S)
        -- 0x0002cd90 MULH
        do local a = S.R9; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x0002cd94 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 31), 0xFFFFFFFF)
        -- 0x0002cd98 SUB
        S.R18 = BitAnd((S.R18 - S.R10), 0xFFFFFFFF)
        -- 0x0002cd9c LW
        S.R13 = S.mem[(S.R3 + (-292))] or 0
        -- 0x0002cda0 SLLI
        S.R18 = BitAnd((S.R18 * 262144), 0xFFFFFFFF)
        -- 0x0002cda4 ADD
        S.R11 = BitAnd((S.R18 + S.R23), 0xFFFFFFFF)
        -- 0x0002cda8 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002cdac LUI
        S.R12 = 0x8000000
        -- 0x0002cdb0 ADDI
        S.R21 = BitAnd((S.R21 + (-1)), 0xFFFFFFFF)
        -- 0x0002cdb4 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0002cdb8 SLLI
        S.R14 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0002cdbc ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0002cdc0 SUB
        S.R9 = BitAnd((S.R9 - S.R15), 0xFFFFFFFF)
        -- 0x0002cdc4 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0002cdc8 SLLI
        S.R14 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x0002cdcc ADD
        S.R14 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x0002cdd0 JAL
        S.R1 = 0x2cdd4
        S.pc = 0x283c4
        return
end
EsoDoom.AotBlockInsnCounts[0x2cd90] = 17

EsoDoom.AotBlocks[0x2cdd4] = function(S)
        -- 0x0002cdd4 BNE
        if S.R21 ~= S.R0 then S.pc = 0x2cd74 else S.pc = 0x2cdd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2cdd4] = 1

EsoDoom.AotBlocks[0x2cdd8] = function(S)
        -- 0x0002cdd8 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002cddc LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002cde0 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002cde4 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002cde8 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002cdec LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002cdf0 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002cdf4 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002cdf8 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002cdfc ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002ce00 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2cdd8] = 11

EsoDoom.AotBlocks[0x2ce04] = function(S)
        -- 0x0002ce04 LUI
        S.R21 = 0x4000000
        -- 0x0002ce08 ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0002ce0c ADD
        S.R11 = BitAnd((S.R18 + S.R21), 0xFFFFFFFF)
        -- 0x0002ce10 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002ce14 JAL
        S.R1 = 0x2ce18
        S.pc = 0x282e4
        return
end
EsoDoom.AotBlockInsnCounts[0x2ce04] = 5

EsoDoom.AotBlocks[0x2ce18] = function(S)
        -- 0x0002ce18 LW
        S.R15 = S.mem[(S.R3 + (-396))] or 0
        -- 0x0002ce1c SW
        S.mem[(S.R3 + (-292))] = S.R10
        -- 0x0002ce20 BNE
        if S.R15 ~= S.R0 then S.pc = 0x2cd68 else S.pc = 0x2ce24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ce18] = 3

EsoDoom.AotBlocks[0x2ce24] = function(S)
        -- 0x0002ce24 SUB
        S.R11 = BitAnd((S.R18 - S.R21), 0xFFFFFFFF)
        -- 0x0002ce28 ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0002ce2c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002ce30 JAL
        S.R1 = 0x2ce34
        S.pc = 0x282e4
        return
end
EsoDoom.AotBlockInsnCounts[0x2ce24] = 4

EsoDoom.AotBlocks[0x2ce34] = function(S)
        -- 0x0002ce34 SW
        S.mem[(S.R3 + (-292))] = S.R10
        -- 0x0002ce38 JAL
        S.pc = 0x2cd68
        return
end
EsoDoom.AotBlockInsnCounts[0x2ce34] = 2

EsoDoom.AotBlocks[0x2ce3c] = function(S)
        -- 0x0002ce3c ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0002ce40 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0002ce44 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002ce48 LW
        S.R10 = S.mem[(S.R10 + (0))] or 0
        -- 0x0002ce4c ADDI
        S.R11 = BitAnd((S.R0 + (155)), 0xFFFFFFFF)
        -- 0x0002ce50 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0002ce54 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0002ce58 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0002ce5c SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0002ce60 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0002ce64 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x0002ce68 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x0002ce6c SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x0002ce70 JAL
        S.R1 = 0x2ce74
        S.pc = 0x29c90
        return
end
EsoDoom.AotBlockInsnCounts[0x2ce3c] = 14

EsoDoom.AotBlocks[0x2ce74] = function(S)
        -- 0x0002ce74 LW
        S.R12 = S.mem[(S.R19 + (120))] or 0
        -- 0x0002ce78 LUI
        S.R14 = 0x484000
        -- 0x0002ce7c ADDI
        S.R14 = BitAnd((S.R14 + (588)), 0xFFFFFFFF)
        -- 0x0002ce80 SLLI
        S.R13 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x0002ce84 ADD
        S.R15 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x0002ce88 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0002ce8c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0002ce90 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002ce94 ADD
        S.R13 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x0002ce98 SLLI
        S.R13 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0002ce9c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002cea0 ADD
        S.R15 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x0002cea4 LW
        S.R11 = S.mem[(S.R15 + (164))] or 0
        -- 0x0002cea8 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0002ceac LUI
        S.R9 = 0x488000
        -- 0x0002ceb0 ADDI
        S.R11 = BitAnd((S.R11 + (-2)), 0xFFFFFFFF)
        -- 0x0002ceb4 SW
        S.mem[(S.R15 + (164))] = S.R11
        -- 0x0002ceb8 LW
        S.R13 = S.mem[(S.R14 + (20))] or 0
        -- 0x0002cebc ADDI
        S.R9 = BitAnd((S.R9 + (-1456)), 0xFFFFFFFF)
        -- 0x0002cec0 ADDI
        S.R8 = BitAnd((S.R19 + (268)), 0xFFFFFFFF)
        -- 0x0002cec4 JAL
        S.pc = 0x2cf10
        return
end
EsoDoom.AotBlockInsnCounts[0x2ce74] = 21

EsoDoom.AotBlocks[0x2cec8] = function(S)
        -- 0x0002cec8 LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002cecc LW
        S.R13 = S.mem[(S.R15 + (20))] or 0
        -- 0x0002ced0 SW
        S.mem[(S.R19 + (268))] = S.R15
        -- 0x0002ced4 SW
        S.mem[(S.R19 + (272))] = S.R12
        -- 0x0002ced8 SLLI
        S.R16 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002cedc BEQ
        if S.R13 == S.R0 then S.pc = 0x2cef0 else S.pc = 0x2cee0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2cec8] = 6

EsoDoom.AotBlocks[0x2cee0] = function(S)
        -- 0x0002cee0 LW
        S.R13 = S.mem[(S.R15 + (24))] or 0
        -- 0x0002cee4 SW
        S.mem[(S.R19 + (276))] = S.R16
        -- 0x0002cee8 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002ceec SW
        S.mem[(S.R19 + (280))] = S.R13
        -- 0x0002cef0 LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002cef4 BEQ
        if S.R14 == S.R0 then S.pc = 0x2cf08 else S.pc = 0x2cef8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2cee0] = 6

EsoDoom.AotBlocks[0x2cef0] = function(S)
        -- 0x0002cef0 LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002cef4 BEQ
        if S.R14 == S.R0 then S.pc = 0x2cf08 else S.pc = 0x2cef8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2cef0] = 2

EsoDoom.AotBlocks[0x2cef8] = function(S)
        -- 0x0002cef8 JALR
        do local t = S.R14 + (0); S.R1 = 0x2cefc; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2cef8] = 1

EsoDoom.AotBlocks[0x2cf08] = function(S)
        -- 0x0002cf08 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002cf0c BNE
        if S.R12 ~= S.R0 then S.pc = 0x2cf34 else S.pc = 0x2cf10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2cf08] = 2

EsoDoom.AotBlocks[0x2cf10] = function(S)
        -- 0x0002cf10 SLLI
        S.R14 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0002cf14 SUB
        S.R15 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0002cf18 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002cf1c ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x0002cf20 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002cf24 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0002cf28 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002cf2c BNE
        if S.R13 ~= S.R0 then S.pc = 0x2cec8 else S.pc = 0x2cf30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2cf10] = 8

EsoDoom.AotBlocks[0x2cf30] = function(S)
        -- 0x0002cf30 SW
        S.mem[(S.R19 + (268))] = S.R0
        -- 0x0002cf34 LW
        S.R8 = S.mem[(S.R19 + (0))] or 0
        -- 0x0002cf38 LUI
        S.R12 = 0x4000000
        -- 0x0002cf3c LW
        S.R9 = S.mem[(S.R8 + (32))] or 0
        -- 0x0002cf40 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002cf44 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002cf48 JAL
        S.R1 = 0x2cf4c
        S.pc = 0x282e4
        return
end
EsoDoom.AotBlockInsnCounts[0x2cf30] = 7

EsoDoom.AotBlocks[0x2cf34] = function(S)
        -- 0x0002cf34 LW
        S.R8 = S.mem[(S.R19 + (0))] or 0
        -- 0x0002cf38 LUI
        S.R12 = 0x4000000
        -- 0x0002cf3c LW
        S.R9 = S.mem[(S.R8 + (32))] or 0
        -- 0x0002cf40 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002cf44 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002cf48 JAL
        S.R1 = 0x2cf4c
        S.pc = 0x282e4
        return
end
EsoDoom.AotBlockInsnCounts[0x2cf34] = 6

EsoDoom.AotBlocks[0x2cf4c] = function(S)
        -- 0x0002cf4c LW
        S.R15 = S.mem[(S.R3 + (-396))] or 0
        -- 0x0002cf50 SW
        S.mem[(S.R3 + (-292))] = S.R10
        -- 0x0002cf54 BEQ
        if S.R15 == S.R0 then S.pc = 0x2d014 else S.pc = 0x2cf58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2cf4c] = 3

EsoDoom.AotBlocks[0x2cf58] = function(S)
        -- 0x0002cf58 LUI
        S.R20 = 0x55555000
        -- 0x0002cf5c ADDI
        S.R20 = BitAnd((S.R20 + (1366)), 0xFFFFFFFF)
        -- 0x0002cf60 ADDI
        S.R22 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x0002cf64 JAL
        S.R1 = 0x2cf68
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2cf58] = 4

EsoDoom.AotBlocks[0x2cf64] = function(S)
        -- 0x0002cf64 JAL
        S.R1 = 0x2cf68
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2cf64] = 1

EsoDoom.AotBlocks[0x2cf68] = function(S)
        -- 0x0002cf68 LW
        S.R15 = S.mem[(S.R19 + (0))] or 0
        -- 0x0002cf6c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002cf70 ADDI
        S.R22 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x0002cf74 LW
        S.R23 = S.mem[(S.R15 + (32))] or 0
        -- 0x0002cf78 JAL
        S.R1 = 0x2cf7c
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2cf68] = 5

EsoDoom.AotBlocks[0x2cf7c] = function(S)
        -- 0x0002cf7c ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002cf80 JAL
        S.R1 = 0x2cf84
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2cf7c] = 2

EsoDoom.AotBlocks[0x2cf84] = function(S)
        -- 0x0002cf84 SUB
        S.R18 = BitAnd((S.R18 - S.R10), 0xFFFFFFFF)
        -- 0x0002cf88 SLLI
        S.R18 = BitAnd((S.R18 * 524288), 0xFFFFFFFF)
        -- 0x0002cf8c ADD
        S.R18 = BitAnd((S.R18 + S.R23), 0xFFFFFFFF)
        -- 0x0002cf90 LW
        S.R23 = S.mem[(S.R19 + (0))] or 0
        -- 0x0002cf94 JAL
        S.R1 = 0x2cf98
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2cf84] = 5

EsoDoom.AotBlocks[0x2cf98] = function(S)
        -- 0x0002cf98 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002cf9c JAL
        S.R1 = 0x2cfa0
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2cf98] = 2

EsoDoom.AotBlocks[0x2cfa0] = function(S)
        -- 0x0002cfa0 MULH
        do local a = S.R8; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x0002cfa4 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 31), 0xFFFFFFFF)
        -- 0x0002cfa8 LW
        S.R13 = S.mem[(S.R3 + (-292))] or 0
        -- 0x0002cfac SUB
        S.R9 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x0002cfb0 SLLI
        S.R9 = BitAnd((S.R9 * 32), 0xFFFFFFFF)
        -- 0x0002cfb4 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002cfb8 ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0002cfbc ADD
        S.R13 = BitAnd((S.R9 + S.R13), 0xFFFFFFFF)
        -- 0x0002cfc0 LUI
        S.R12 = 0x8000000
        -- 0x0002cfc4 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0002cfc8 SLLI
        S.R14 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0002cfcc ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0002cfd0 SUB
        S.R8 = BitAnd((S.R8 - S.R15), 0xFFFFFFFF)
        -- 0x0002cfd4 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0002cfd8 SLLI
        S.R14 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x0002cfdc ADD
        S.R14 = BitAnd((S.R14 + S.R8), 0xFFFFFFFF)
        -- 0x0002cfe0 JAL
        S.R1 = 0x2cfe4
        S.pc = 0x283c4
        return
end
EsoDoom.AotBlockInsnCounts[0x2cfa0] = 17

EsoDoom.AotBlocks[0x2cfe4] = function(S)
        -- 0x0002cfe4 BNE
        if S.R22 ~= S.R0 then S.pc = 0x2cf64 else S.pc = 0x2cfe8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2cfe4] = 1

EsoDoom.AotBlocks[0x2cfe8] = function(S)
        -- 0x0002cfe8 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002cfec LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002cff0 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002cff4 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002cff8 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002cffc LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002d000 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002d004 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002d008 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002d00c ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002d010 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2cfe8] = 11

EsoDoom.AotBlocks[0x2d014] = function(S)
        -- 0x0002d014 LUI
        S.R20 = 0x4000000
        -- 0x0002d018 ADDI
        S.R12 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0002d01c ADD
        S.R11 = BitAnd((S.R9 + S.R20), 0xFFFFFFFF)
        -- 0x0002d020 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002d024 JAL
        S.R1 = 0x2d028
        S.pc = 0x282e4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d014] = 5

EsoDoom.AotBlocks[0x2d028] = function(S)
        -- 0x0002d028 LW
        S.R15 = S.mem[(S.R3 + (-396))] or 0
        -- 0x0002d02c SW
        S.mem[(S.R3 + (-292))] = S.R10
        -- 0x0002d030 BNE
        if S.R15 ~= S.R0 then S.pc = 0x2cf58 else S.pc = 0x2d034 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d028] = 3

EsoDoom.AotBlocks[0x2d034] = function(S)
        -- 0x0002d034 SUB
        S.R11 = BitAnd((S.R9 - S.R20), 0xFFFFFFFF)
        -- 0x0002d038 ADDI
        S.R12 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0002d03c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002d040 JAL
        S.R1 = 0x2d044
        S.pc = 0x282e4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d034] = 4

EsoDoom.AotBlocks[0x2d044] = function(S)
        -- 0x0002d044 SW
        S.mem[(S.R3 + (-292))] = S.R10
        -- 0x0002d048 JAL
        S.pc = 0x2cf58
        return
end
EsoDoom.AotBlockInsnCounts[0x2d044] = 2

EsoDoom.AotBlocks[0x2d04c] = function(S)
        -- 0x0002d04c LW
        S.R14 = S.mem[(S.R10 + (120))] or 0
        -- 0x0002d050 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0002d054 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0002d058 SLLI
        S.R15 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0002d05c LUI
        S.R9 = 0x484000
        -- 0x0002d060 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002d064 ADDI
        S.R9 = BitAnd((S.R9 + (588)), 0xFFFFFFFF)
        -- 0x0002d068 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0002d06c ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x0002d070 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002d074 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0002d078 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002d07c ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0002d080 LW
        S.R15 = S.mem[(S.R15 + (164))] or 0
        -- 0x0002d084 BNE
        if S.R15 ~= S.R0 then S.pc = 0x2d098 else S.pc = 0x2d088 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d04c] = 15

EsoDoom.AotBlocks[0x2d088] = function(S)
        -- 0x0002d088 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002d08c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002d090 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002d094 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d088] = 4

EsoDoom.AotBlocks[0x2d098] = function(S)
        -- 0x0002d098 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0002d09c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002d0a0 LW
        S.R10 = S.mem[(S.R10 + (0))] or 0
        -- 0x0002d0a4 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0002d0a8 ADDI
        S.R18 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002d0ac ADDI
        S.R11 = BitAnd((S.R0 + (155)), 0xFFFFFFFF)
        -- 0x0002d0b0 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0002d0b4 JAL
        S.R1 = 0x2d0b8
        S.pc = 0x29c90
        return
end
EsoDoom.AotBlockInsnCounts[0x2d098] = 8

EsoDoom.AotBlocks[0x2d0b8] = function(S)
        -- 0x0002d0b8 LW
        S.R13 = S.mem[(S.R8 + (120))] or 0
        -- 0x0002d0bc SLLI
        S.R14 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0002d0c0 ADD
        S.R15 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0002d0c4 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0002d0c8 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x0002d0cc LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002d0d0 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0002d0d4 SLLI
        S.R14 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x0002d0d8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002d0dc ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x0002d0e0 LW
        S.R12 = S.mem[(S.R15 + (164))] or 0
        -- 0x0002d0e4 ADD
        S.R9 = BitAnd((S.R9 + S.R14), 0xFFFFFFFF)
        -- 0x0002d0e8 LUI
        S.R14 = 0x488000
        -- 0x0002d0ec ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0002d0f0 SW
        S.mem[(S.R15 + (164))] = S.R12
        -- 0x0002d0f4 LW
        S.R12 = S.mem[(S.R9 + (20))] or 0
        -- 0x0002d0f8 LW
        S.R13 = S.mem[(S.R18 + (0))] or 0
        -- 0x0002d0fc LUI
        S.R18 = 0x488000
        -- 0x0002d100 SLLI
        S.R15 = BitAnd((S.R12 * 8), 0xFFFFFFFF)
        -- 0x0002d104 SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x0002d108 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002d10c ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0002d110 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0002d114 SUB
        S.R13 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x0002d118 LUI
        S.R15 = 0xb6db7000
        -- 0x0002d11c SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 2), 0xFFFFFFFF)
        -- 0x0002d120 ADDI
        S.R15 = BitAnd((S.R15 + (-585)), 0xFFFFFFFF)
        -- 0x0002d124 MUL
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0002d128 ADDI
        S.R18 = BitAnd((S.R18 + (-1456)), 0xFFFFFFFF)
        -- 0x0002d12c ADDI
        S.R9 = BitAnd((S.R8 + (268)), 0xFFFFFFFF)
        -- 0x0002d130 JAL
        S.pc = 0x2d17c
        return
end
EsoDoom.AotBlockInsnCounts[0x2d0b8] = 31

EsoDoom.AotBlocks[0x2d134] = function(S)
        -- 0x0002d134 LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002d138 LW
        S.R13 = S.mem[(S.R15 + (20))] or 0
        -- 0x0002d13c SW
        S.mem[(S.R8 + (268))] = S.R15
        -- 0x0002d140 SW
        S.mem[(S.R8 + (272))] = S.R12
        -- 0x0002d144 SLLI
        S.R16 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002d148 BEQ
        if S.R13 == S.R0 then S.pc = 0x2d15c else S.pc = 0x2d14c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d134] = 6

EsoDoom.AotBlocks[0x2d14c] = function(S)
        -- 0x0002d14c LW
        S.R13 = S.mem[(S.R15 + (24))] or 0
        -- 0x0002d150 SW
        S.mem[(S.R8 + (276))] = S.R16
        -- 0x0002d154 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002d158 SW
        S.mem[(S.R8 + (280))] = S.R13
        -- 0x0002d15c LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002d160 BEQ
        if S.R14 == S.R0 then S.pc = 0x2d174 else S.pc = 0x2d164 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d14c] = 6

EsoDoom.AotBlocks[0x2d15c] = function(S)
        -- 0x0002d15c LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002d160 BEQ
        if S.R14 == S.R0 then S.pc = 0x2d174 else S.pc = 0x2d164 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d15c] = 2

EsoDoom.AotBlocks[0x2d164] = function(S)
        -- 0x0002d164 JALR
        do local t = S.R14 + (0); S.R1 = 0x2d168; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d164] = 1

EsoDoom.AotBlocks[0x2d174] = function(S)
        -- 0x0002d174 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002d178 BNE
        if S.R12 ~= S.R0 then S.pc = 0x2d1a0 else S.pc = 0x2d17c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d174] = 2

EsoDoom.AotBlocks[0x2d17c] = function(S)
        -- 0x0002d17c SLLI
        S.R14 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0002d180 SUB
        S.R15 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0002d184 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002d188 ADD
        S.R15 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0002d18c ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002d190 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002d194 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002d198 BNE
        if S.R13 ~= S.R0 then S.pc = 0x2d134 else S.pc = 0x2d19c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d17c] = 8

EsoDoom.AotBlocks[0x2d19c] = function(S)
        -- 0x0002d19c SW
        S.mem[(S.R8 + (268))] = S.R0
        -- 0x0002d1a0 LW
        S.R9 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002d1a4 LUI
        S.R12 = 0x4000000
        -- 0x0002d1a8 LW
        S.R15 = S.mem[(S.R9 + (32))] or 0
        -- 0x0002d1ac ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002d1b0 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002d1b4 ADDI
        S.R19 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002d1b8 JAL
        S.R1 = 0x2d1bc
        S.pc = 0x282e4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d19c] = 8

EsoDoom.AotBlocks[0x2d1a0] = function(S)
        -- 0x0002d1a0 LW
        S.R9 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002d1a4 LUI
        S.R12 = 0x4000000
        -- 0x0002d1a8 LW
        S.R15 = S.mem[(S.R9 + (32))] or 0
        -- 0x0002d1ac ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002d1b0 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002d1b4 ADDI
        S.R19 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002d1b8 JAL
        S.R1 = 0x2d1bc
        S.pc = 0x282e4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d1a0] = 7

EsoDoom.AotBlocks[0x2d1bc] = function(S)
        -- 0x0002d1bc LW
        S.R14 = S.mem[(S.R3 + (-396))] or 0
        -- 0x0002d1c0 SW
        S.mem[(S.R3 + (-292))] = S.R10
        -- 0x0002d1c4 BEQ
        if S.R14 == S.R0 then S.pc = 0x2d25c else S.pc = 0x2d1c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d1bc] = 3

EsoDoom.AotBlocks[0x2d1c8] = function(S)
        -- 0x0002d1c8 LW
        S.R9 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002d1cc LW
        S.R8 = S.mem[(S.R8 + (208))] or 0
        -- 0x0002d1d0 JAL
        S.R1 = 0x2d1d4
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2d1c8] = 3

EsoDoom.AotBlocks[0x2d1d4] = function(S)
        -- 0x0002d1d4 LUI
        S.R15 = 0x55555000
        -- 0x0002d1d8 ADDI
        S.R15 = BitAnd((S.R15 + (1366)), 0xFFFFFFFF)
        -- 0x0002d1dc MULH
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x0002d1e0 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x0002d1e4 LW
        S.R11 = S.mem[(S.R9 + (32))] or 0
        -- 0x0002d1e8 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0002d1ec SLLI
        S.R14 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0002d1f0 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0002d1f4 SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x0002d1f8 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0002d1fc SLLI
        S.R14 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0002d200 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0002d204 BNE
        if S.R8 ~= S.R0 then S.pc = 0x2d230 else S.pc = 0x2d208 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d1d4] = 13

EsoDoom.AotBlocks[0x2d208] = function(S)
        -- 0x0002d208 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002d20c LW
        S.R13 = S.mem[(S.R3 + (-292))] or 0
        -- 0x0002d210 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002d214 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002d218 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002d21c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002d220 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002d224 LUI
        S.R12 = 0x8000000
        -- 0x0002d228 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002d22c JAL
        S.pc = 0x283c4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d208] = 10

EsoDoom.AotBlocks[0x2d230] = function(S)
        -- 0x0002d230 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0002d234 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0002d238 JAL
        S.R1 = 0x2d23c
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2d230] = 3

EsoDoom.AotBlocks[0x2d23c] = function(S)
        -- 0x0002d23c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002d240 JAL
        S.R1 = 0x2d244
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2d23c] = 2

EsoDoom.AotBlocks[0x2d244] = function(S)
        -- 0x0002d244 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002d248 SUB
        S.R8 = BitAnd((S.R8 - S.R10), 0xFFFFFFFF)
        -- 0x0002d24c SLLI
        S.R8 = BitAnd((S.R8 * 262144), 0xFFFFFFFF)
        -- 0x0002d250 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002d254 ADD
        S.R11 = BitAnd((S.R11 + S.R8), 0xFFFFFFFF)
        -- 0x0002d258 JAL
        S.pc = 0x2d208
        return
end
EsoDoom.AotBlockInsnCounts[0x2d244] = 6

EsoDoom.AotBlocks[0x2d25c] = function(S)
        -- 0x0002d25c LUI
        S.R12 = 0x4000000
        -- 0x0002d260 ADD
        S.R11 = BitAnd((S.R19 + S.R12), 0xFFFFFFFF)
        -- 0x0002d264 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002d268 JAL
        S.R1 = 0x2d26c
        S.pc = 0x282e4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d25c] = 4

EsoDoom.AotBlocks[0x2d26c] = function(S)
        -- 0x0002d26c LW
        S.R15 = S.mem[(S.R3 + (-396))] or 0
        -- 0x0002d270 SW
        S.mem[(S.R3 + (-292))] = S.R10
        -- 0x0002d274 LUI
        S.R12 = 0x4000000
        -- 0x0002d278 BNE
        if S.R15 ~= S.R0 then S.pc = 0x2d1c8 else S.pc = 0x2d27c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d26c] = 4

EsoDoom.AotBlocks[0x2d27c] = function(S)
        -- 0x0002d27c SUB
        S.R11 = BitAnd((S.R19 - S.R12), 0xFFFFFFFF)
        -- 0x0002d280 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002d284 JAL
        S.R1 = 0x2d288
        S.pc = 0x282e4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d27c] = 3

EsoDoom.AotBlocks[0x2d288] = function(S)
        -- 0x0002d288 SW
        S.mem[(S.R3 + (-292))] = S.R10
        -- 0x0002d28c JAL
        S.pc = 0x2d1c8
        return
end
EsoDoom.AotBlockInsnCounts[0x2d288] = 2

EsoDoom.AotBlocks[0x2d290] = function(S)
        -- 0x0002d290 SW
        S.mem[(S.R10 + (240))] = S.R0
        -- 0x0002d294 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d290] = 2

EsoDoom.AotBlocks[0x2d298] = function(S)
        -- 0x0002d298 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d29c SW
        S.mem[(S.R10 + (240))] = S.R15
        -- 0x0002d2a0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d298] = 3

EsoDoom.AotBlocks[0x2d2a4] = function(S)
        -- 0x0002d2a4 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0002d2a8 SW
        S.mem[(S.R10 + (240))] = S.R15
        -- 0x0002d2ac JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d2a4] = 3

EsoDoom.AotBlocks[0x2d2b0] = function(S)
        -- 0x0002d2b0 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0002d2b4 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x0002d2b8 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x0002d2bc LUI
        S.R21 = 0x40000000
        -- 0x0002d2c0 LUI
        S.R22 = 0x199a000
        -- 0x0002d2c4 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0002d2c8 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0002d2cc SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0002d2d0 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x0002d2d4 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0002d2d8 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0002d2dc SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0002d2e0 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002d2e4 ADDI
        S.R22 = BitAnd((S.R22 + (-1639)), 0xFFFFFFFF)
        -- 0x0002d2e8 ADDI
        S.R21 = BitAnd((S.R21 + (-24)), 0xFFFFFFFF)
        -- 0x0002d2ec ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002d2f0 LUI
        S.R23 = 0xe0000000
        -- 0x0002d2f4 JAL
        S.pc = 0x2d300
        return
end
EsoDoom.AotBlockInsnCounts[0x2d2b0] = 18

EsoDoom.AotBlocks[0x2d2f8] = function(S)
        -- 0x0002d2f8 ADD
        S.R18 = BitAnd((S.R18 + S.R22), 0xFFFFFFFF)
        -- 0x0002d2fc BEQ
        if S.R18 == S.R21 then S.pc = 0x2d37c else S.pc = 0x2d300 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d2f8] = 2

EsoDoom.AotBlocks[0x2d300] = function(S)
        -- 0x0002d300 LW
        S.R11 = S.mem[(S.R19 + (32))] or 0
        -- 0x0002d304 LW
        S.R10 = S.mem[(S.R19 + (120))] or 0
        -- 0x0002d308 LUI
        S.R12 = 0x4000000
        -- 0x0002d30c ADD
        S.R11 = BitAnd((S.R11 + S.R23), 0xFFFFFFFF)
        -- 0x0002d310 ADD
        S.R11 = BitAnd((S.R11 + S.R18), 0xFFFFFFFF)
        -- 0x0002d314 JAL
        S.R1 = 0x2d318
        S.pc = 0x282e4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d300] = 6

EsoDoom.AotBlocks[0x2d318] = function(S)
        -- 0x0002d318 LW
        S.R15 = S.mem[(S.R3 + (-396))] or 0
        -- 0x0002d31c BEQ
        if S.R15 == S.R0 then S.pc = 0x2d2f8 else S.pc = 0x2d320 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d318] = 2

EsoDoom.AotBlocks[0x2d320] = function(S)
        -- 0x0002d320 LW
        S.R14 = S.mem[(S.R15 + (68))] or 0
        -- 0x0002d324 LW
        S.R12 = S.mem[(S.R15 + (20))] or 0
        -- 0x0002d328 LW
        S.R11 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002d32c LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002d330 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 2), 0xFFFFFFFF)
        -- 0x0002d334 ADD
        S.R12 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0002d338 ADDI
        S.R13 = BitAnd((S.R0 + (42)), 0xFFFFFFFF)
        -- 0x0002d33c JAL
        S.R1 = 0x2d340
        S.pc = 0x29a38
        return
end
EsoDoom.AotBlockInsnCounts[0x2d320] = 8

EsoDoom.AotBlocks[0x2d340] = function(S)
        -- 0x0002d340 ADDI
        S.R8 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0002d344 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002d348 JAL
        S.R1 = 0x2d34c
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2d340] = 3

EsoDoom.AotBlocks[0x2d348] = function(S)
        -- 0x0002d348 JAL
        S.R1 = 0x2d34c
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2d348] = 1

EsoDoom.AotBlocks[0x2d34c] = function(S)
        -- 0x0002d34c ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0x7)
        -- 0x0002d350 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0002d354 ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x0002d358 ADD
        S.R9 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x0002d35c BNE
        if S.R8 ~= S.R0 then S.pc = 0x2d348 else S.pc = 0x2d360 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d34c] = 5

EsoDoom.AotBlocks[0x2d360] = function(S)
        -- 0x0002d360 LW
        S.R12 = S.mem[(S.R19 + (120))] or 0
        -- 0x0002d364 LW
        S.R10 = S.mem[(S.R3 + (-396))] or 0
        -- 0x0002d368 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002d36c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d370 ADD
        S.R18 = BitAnd((S.R18 + S.R22), 0xFFFFFFFF)
        -- 0x0002d374 JAL
        S.R1 = 0x2d378
        S.pc = 0x260b0
        return
end
EsoDoom.AotBlockInsnCounts[0x2d360] = 6

EsoDoom.AotBlocks[0x2d378] = function(S)
        -- 0x0002d378 BNE
        if S.R18 ~= S.R21 then S.pc = 0x2d300 else S.pc = 0x2d37c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d378] = 1

EsoDoom.AotBlocks[0x2d37c] = function(S)
        -- 0x0002d37c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002d380 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002d384 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002d388 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002d38c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002d390 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002d394 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002d398 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002d39c LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002d3a0 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002d3a4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d37c] = 11

EsoDoom.AotBlocks[0x2d3a8] = function(S)
        -- 0x0002d3a8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d3a8] = 1

EsoDoom.AotBlocks[0x2d3ac] = function(S)
        -- 0x0002d3ac LW
        S.R13 = S.mem[(S.R10 + (120))] or 0
        -- 0x0002d3b0 LUI
        S.R15 = 0x484000
        -- 0x0002d3b4 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0002d3b8 SLLI
        S.R14 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0002d3bc ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0002d3c0 SLLI
        S.R14 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x0002d3c4 ADDI
        S.R15 = BitAnd((S.R15 + (588)), 0xFFFFFFFF)
        -- 0x0002d3c8 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0002d3cc SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0002d3d0 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0002d3d4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002d3d8 ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0002d3dc LUI
        S.R14 = 0x800000
        -- 0x0002d3e0 LUI
        S.R18 = 0x488000
        -- 0x0002d3e4 LW
        S.R13 = S.mem[(S.R15 + (4))] or 0
        -- 0x0002d3e8 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002d3ec SW
        S.mem[(S.R10 + (268))] = S.R0
        -- 0x0002d3f0 SW
        S.mem[(S.R10 + (124))] = S.R12
        -- 0x0002d3f4 SW
        S.mem[(S.R10 + (264))] = S.R14
        -- 0x0002d3f8 ADDI
        S.R18 = BitAnd((S.R18 + (-1456)), 0xFFFFFFFF)
        -- 0x0002d3fc JAL
        S.pc = 0x2d448
        return
end
EsoDoom.AotBlockInsnCounts[0x2d3ac] = 21

EsoDoom.AotBlocks[0x2d400] = function(S)
        -- 0x0002d400 LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002d404 LW
        S.R13 = S.mem[(S.R15 + (20))] or 0
        -- 0x0002d408 SW
        S.mem[(S.R8 + (252))] = S.R15
        -- 0x0002d40c SW
        S.mem[(S.R8 + (256))] = S.R12
        -- 0x0002d410 SLLI
        S.R16 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002d414 BEQ
        if S.R13 == S.R0 then S.pc = 0x2d428 else S.pc = 0x2d418 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d400] = 6

EsoDoom.AotBlocks[0x2d418] = function(S)
        -- 0x0002d418 LW
        S.R13 = S.mem[(S.R15 + (24))] or 0
        -- 0x0002d41c SW
        S.mem[(S.R8 + (260))] = S.R16
        -- 0x0002d420 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002d424 SW
        S.mem[(S.R8 + (264))] = S.R13
        -- 0x0002d428 LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002d42c BEQ
        if S.R14 == S.R0 then S.pc = 0x2d440 else S.pc = 0x2d430 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d418] = 6

EsoDoom.AotBlocks[0x2d428] = function(S)
        -- 0x0002d428 LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002d42c BEQ
        if S.R14 == S.R0 then S.pc = 0x2d440 else S.pc = 0x2d430 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d428] = 2

EsoDoom.AotBlocks[0x2d430] = function(S)
        -- 0x0002d430 JALR
        do local t = S.R14 + (0); S.R1 = 0x2d434; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d430] = 1

EsoDoom.AotBlocks[0x2d440] = function(S)
        -- 0x0002d440 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002d444 BNE
        if S.R12 ~= S.R0 then S.pc = 0x2d46c else S.pc = 0x2d448 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d440] = 2

EsoDoom.AotBlocks[0x2d448] = function(S)
        -- 0x0002d448 SLLI
        S.R14 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0002d44c SUB
        S.R15 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0002d450 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002d454 ADD
        S.R15 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0002d458 ADDI
        S.R11 = BitAnd((S.R8 + (252)), 0xFFFFFFFF)
        -- 0x0002d45c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002d460 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002d464 BNE
        if S.R13 ~= S.R0 then S.pc = 0x2d400 else S.pc = 0x2d468 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d448] = 8

EsoDoom.AotBlocks[0x2d468] = function(S)
        -- 0x0002d468 SW
        S.mem[(S.R8 + (252))] = S.R0
        -- 0x0002d46c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002d470 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002d474 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002d478 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002d47c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d468] = 6

EsoDoom.AotBlocks[0x2d46c] = function(S)
        -- 0x0002d46c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002d470 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002d474 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002d478 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002d47c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d46c] = 5

EsoDoom.AotBlocks[0x2d480] = function(S)
        -- 0x0002d480 LW
        S.R13 = S.mem[(S.R10 + (252))] or 0
        -- 0x0002d484 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0002d488 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0002d48c ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002d490 BEQ
        if S.R13 == S.R0 then S.pc = 0x2d4ac else S.pc = 0x2d494 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d480] = 5

EsoDoom.AotBlocks[0x2d494] = function(S)
        -- 0x0002d494 LW
        S.R14 = S.mem[(S.R10 + (256))] or 0
        -- 0x0002d498 ADDI
        S.R12 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0002d49c BEQ
        if S.R14 == S.R12 then S.pc = 0x2d4ac else S.pc = 0x2d4a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d494] = 3

EsoDoom.AotBlocks[0x2d4a0] = function(S)
        -- 0x0002d4a0 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0002d4a4 SW
        S.mem[(S.R10 + (256))] = S.R14
        -- 0x0002d4a8 BEQ
        if S.R14 == S.R0 then S.pc = 0x2d4e8 else S.pc = 0x2d4ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d4a0] = 3

EsoDoom.AotBlocks[0x2d4ac] = function(S)
        -- 0x0002d4ac LW
        S.R13 = S.mem[(S.R15 + (268))] or 0
        -- 0x0002d4b0 BEQ
        if S.R13 == S.R0 then S.pc = 0x2d4cc else S.pc = 0x2d4b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d4ac] = 2

EsoDoom.AotBlocks[0x2d4b4] = function(S)
        -- 0x0002d4b4 LW
        S.R14 = S.mem[(S.R15 + (272))] or 0
        -- 0x0002d4b8 ADDI
        S.R12 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0002d4bc BEQ
        if S.R14 == S.R12 then S.pc = 0x2d4cc else S.pc = 0x2d4c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d4b4] = 3

EsoDoom.AotBlocks[0x2d4c0] = function(S)
        -- 0x0002d4c0 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0002d4c4 SW
        S.mem[(S.R15 + (272))] = S.R14
        -- 0x0002d4c8 BEQ
        if S.R14 == S.R0 then S.pc = 0x2d500 else S.pc = 0x2d4cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d4c0] = 3

EsoDoom.AotBlocks[0x2d4cc] = function(S)
        -- 0x0002d4cc LW
        S.R13 = S.mem[(S.R15 + (264))] or 0
        -- 0x0002d4d0 LW
        S.R14 = S.mem[(S.R15 + (260))] or 0
        -- 0x0002d4d4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002d4d8 SW
        S.mem[(S.R15 + (280))] = S.R13
        -- 0x0002d4dc SW
        S.mem[(S.R15 + (276))] = S.R14
        -- 0x0002d4e0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002d4e4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d4cc] = 7

EsoDoom.AotBlocks[0x2d4e8] = function(S)
        -- 0x0002d4e8 LW
        S.R12 = S.mem[(S.R13 + (16))] or 0
        -- 0x0002d4ec ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002d4f0 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0002d4f4 JAL
        S.R1 = 0x2d4f8
        S.pc = 0x2bcb8
        return
end
EsoDoom.AotBlockInsnCounts[0x2d4e8] = 4

EsoDoom.AotBlocks[0x2d4f8] = function(S)
        -- 0x0002d4f8 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002d4fc JAL
        S.pc = 0x2d4ac
        return
end
EsoDoom.AotBlockInsnCounts[0x2d4f8] = 2

EsoDoom.AotBlocks[0x2d500] = function(S)
        -- 0x0002d500 LW
        S.R12 = S.mem[(S.R13 + (16))] or 0
        -- 0x0002d504 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002d508 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d50c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0002d510 JAL
        S.R1 = 0x2d514
        S.pc = 0x2bcb8
        return
end
EsoDoom.AotBlockInsnCounts[0x2d500] = 5

EsoDoom.AotBlocks[0x2d514] = function(S)
        -- 0x0002d514 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002d518 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002d51c LW
        S.R13 = S.mem[(S.R15 + (264))] or 0
        -- 0x0002d520 LW
        S.R14 = S.mem[(S.R15 + (260))] or 0
        -- 0x0002d524 SW
        S.mem[(S.R15 + (280))] = S.R13
        -- 0x0002d528 SW
        S.mem[(S.R15 + (276))] = S.R14
        -- 0x0002d52c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002d530 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d514] = 8

EsoDoom.AotBlocks[0x2d534] = function(S)
        -- 0x0002d534 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0002d538 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0002d53c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002d540 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d544 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0002d548 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d54c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002d550 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002d554 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0002d558 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0002d55c SB
        do local a = S.R2 + (15)
          local v = S.R8; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x0002d560 JAL
        S.R1 = 0x2d564
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d534] = 12

EsoDoom.AotBlocks[0x2d564] = function(S)
        -- 0x0002d564 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002d568 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002d56c BEQ
        if S.R10 == S.R0 then S.pc = 0x2d600 else S.pc = 0x2d570 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d564] = 3

EsoDoom.AotBlocks[0x2d570] = function(S)
        -- 0x0002d570 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002d574 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d578 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 8), 0xFFFFFFFF)
        -- 0x0002d57c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d580 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002d584 SB
        do local a = S.R2 + (15)
          local v = S.R15; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x0002d588 JAL
        S.R1 = 0x2d58c
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d570] = 7

EsoDoom.AotBlocks[0x2d58c] = function(S)
        -- 0x0002d58c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002d590 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002d594 BEQ
        if S.R10 == S.R0 then S.pc = 0x2d628 else S.pc = 0x2d598 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d58c] = 3

EsoDoom.AotBlocks[0x2d598] = function(S)
        -- 0x0002d598 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002d59c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d5a0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x0002d5a4 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d5a8 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002d5ac SB
        do local a = S.R2 + (15)
          local v = S.R15; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x0002d5b0 JAL
        S.R1 = 0x2d5b4
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d598] = 7

EsoDoom.AotBlocks[0x2d5b4] = function(S)
        -- 0x0002d5b4 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002d5b8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002d5bc BEQ
        if S.R10 == S.R0 then S.pc = 0x2d650 else S.pc = 0x2d5c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d5b4] = 3

EsoDoom.AotBlocks[0x2d5c0] = function(S)
        -- 0x0002d5c0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002d5c4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d5c8 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R8, 24), 0xFFFFFFFF)
        -- 0x0002d5cc ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002d5d0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d5d4 SB
        do local a = S.R2 + (15)
          local v = S.R8; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x0002d5d8 JAL
        S.R1 = 0x2d5dc
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d5c0] = 7

EsoDoom.AotBlocks[0x2d5dc] = function(S)
        -- 0x0002d5dc LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002d5e0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002d5e4 BEQ
        if S.R10 == S.R0 then S.pc = 0x2d678 else S.pc = 0x2d5e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d5dc] = 3

EsoDoom.AotBlocks[0x2d5e8] = function(S)
        -- 0x0002d5e8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002d5ec LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002d5f0 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002d5f4 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002d5f8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002d5fc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d5e8] = 6

EsoDoom.AotBlocks[0x2d600] = function(S)
        -- 0x0002d600 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002d604 LUI
        S.R10 = 0x69000
        -- 0x0002d608 ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x0002d60c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002d610 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002d614 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d618 JAL
        S.R1 = 0x2d61c
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d600] = 7

EsoDoom.AotBlocks[0x2d61c] = function(S)
        -- 0x0002d61c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d620 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002d624 JAL
        S.pc = 0x2d570
        return
end
EsoDoom.AotBlockInsnCounts[0x2d61c] = 3

EsoDoom.AotBlocks[0x2d628] = function(S)
        -- 0x0002d628 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002d62c LUI
        S.R10 = 0x69000
        -- 0x0002d630 ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x0002d634 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002d638 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002d63c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d640 JAL
        S.R1 = 0x2d644
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d628] = 7

EsoDoom.AotBlocks[0x2d644] = function(S)
        -- 0x0002d644 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d648 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002d64c JAL
        S.pc = 0x2d598
        return
end
EsoDoom.AotBlockInsnCounts[0x2d644] = 3

EsoDoom.AotBlocks[0x2d650] = function(S)
        -- 0x0002d650 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002d654 LUI
        S.R10 = 0x69000
        -- 0x0002d658 ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x0002d65c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002d660 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002d664 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d668 JAL
        S.R1 = 0x2d66c
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d650] = 7

EsoDoom.AotBlocks[0x2d66c] = function(S)
        -- 0x0002d66c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d670 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002d674 JAL
        S.pc = 0x2d5c0
        return
end
EsoDoom.AotBlockInsnCounts[0x2d66c] = 3

EsoDoom.AotBlocks[0x2d678] = function(S)
        -- 0x0002d678 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002d67c LUI
        S.R10 = 0x69000
        -- 0x0002d680 ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x0002d684 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002d688 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002d68c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d690 JAL
        S.R1 = 0x2d694
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d678] = 7

EsoDoom.AotBlocks[0x2d694] = function(S)
        -- 0x0002d694 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002d698 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002d69c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d6a0 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002d6a4 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002d6a8 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002d6ac ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002d6b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d694] = 8

EsoDoom.AotBlocks[0x2d6b4] = function(S)
        -- 0x0002d6b4 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0002d6b8 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0002d6bc LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002d6c0 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d6c4 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002d6c8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d6cc SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0002d6d0 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0002d6d4 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0002d6d8 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0002d6dc SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0002d6e0 JAL
        S.R1 = 0x2d6e4
        S.pc = 0x52848
        return
end
EsoDoom.AotBlockInsnCounts[0x2d6b4] = 12

EsoDoom.AotBlocks[0x2d6e0] = function(S)
        -- 0x0002d6e0 JAL
        S.R1 = 0x2d6e4
        S.pc = 0x52848
        return
end
EsoDoom.AotBlockInsnCounts[0x2d6e0] = 1

EsoDoom.AotBlocks[0x2d6e4] = function(S)
        -- 0x0002d6e4 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002d6e8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002d6ec BEQ
        if S.R10 == S.R0 then S.pc = 0x2d798 else S.pc = 0x2d6f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d6e4] = 3

EsoDoom.AotBlocks[0x2d6f0] = function(S)
        -- 0x0002d6f0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002d6f4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d6f8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d6fc ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002d700 LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R20 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002d704 JAL
        S.R1 = 0x2d708
        S.pc = 0x52848
        return
end
EsoDoom.AotBlockInsnCounts[0x2d6f0] = 6

EsoDoom.AotBlocks[0x2d708] = function(S)
        -- 0x0002d708 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002d70c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002d710 BEQ
        if S.R10 == S.R0 then S.pc = 0x2d7c0 else S.pc = 0x2d714 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d708] = 3

EsoDoom.AotBlocks[0x2d714] = function(S)
        -- 0x0002d714 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002d718 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d71c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d720 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002d724 LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R19 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002d728 JAL
        S.R1 = 0x2d72c
        S.pc = 0x52848
        return
end
EsoDoom.AotBlockInsnCounts[0x2d714] = 6

EsoDoom.AotBlocks[0x2d72c] = function(S)
        -- 0x0002d72c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002d730 SLLI
        S.R19 = BitAnd((S.R19 * 256), 0xFFFFFFFF)
        -- 0x0002d734 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002d738 BEQ
        if S.R10 == S.R0 then S.pc = 0x2d7e8 else S.pc = 0x2d73c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d72c] = 4

EsoDoom.AotBlocks[0x2d73c] = function(S)
        -- 0x0002d73c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002d740 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d744 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002d748 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d74c LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R8 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002d750 JAL
        S.R1 = 0x2d754
        S.pc = 0x52848
        return
end
EsoDoom.AotBlockInsnCounts[0x2d73c] = 6

EsoDoom.AotBlocks[0x2d754] = function(S)
        -- 0x0002d754 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002d758 SLLI
        S.R8 = BitAnd((S.R8 * 65536), 0xFFFFFFFF)
        -- 0x0002d75c OR
        S.R8 = BitAnd(EsoDoom.BitOr(S.R8, S.R19), 0xFFFFFFFF)
        -- 0x0002d760 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002d764 OR
        S.R8 = BitAnd(EsoDoom.BitOr(S.R8, S.R20), 0xFFFFFFFF)
        -- 0x0002d768 BEQ
        if S.R10 == S.R0 then S.pc = 0x2d810 else S.pc = 0x2d76c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d754] = 6

EsoDoom.AotBlocks[0x2d76c] = function(S)
        -- 0x0002d76c LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002d770 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002d774 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002d778 SLLI
        S.R10 = BitAnd((S.R10 * 16777216), 0xFFFFFFFF)
        -- 0x0002d77c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R8), 0xFFFFFFFF)
        -- 0x0002d780 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002d784 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002d788 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002d78c LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002d790 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002d794 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d76c] = 11

EsoDoom.AotBlocks[0x2d798] = function(S)
        -- 0x0002d798 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002d79c LUI
        S.R10 = 0x6a000
        -- 0x0002d7a0 ADDI
        S.R10 = BitAnd((S.R10 + (-2004)), 0xFFFFFFFF)
        -- 0x0002d7a4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002d7a8 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002d7ac ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d7b0 JAL
        S.R1 = 0x2d7b4
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d798] = 7

EsoDoom.AotBlocks[0x2d7b4] = function(S)
        -- 0x0002d7b4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d7b8 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002d7bc JAL
        S.pc = 0x2d6f0
        return
end
EsoDoom.AotBlockInsnCounts[0x2d7b4] = 3

EsoDoom.AotBlocks[0x2d7c0] = function(S)
        -- 0x0002d7c0 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002d7c4 LUI
        S.R10 = 0x6a000
        -- 0x0002d7c8 ADDI
        S.R10 = BitAnd((S.R10 + (-2004)), 0xFFFFFFFF)
        -- 0x0002d7cc LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002d7d0 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002d7d4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d7d8 JAL
        S.R1 = 0x2d7dc
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d7c0] = 7

EsoDoom.AotBlocks[0x2d7dc] = function(S)
        -- 0x0002d7dc ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d7e0 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002d7e4 JAL
        S.pc = 0x2d714
        return
end
EsoDoom.AotBlockInsnCounts[0x2d7dc] = 3

EsoDoom.AotBlocks[0x2d7e8] = function(S)
        -- 0x0002d7e8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002d7ec LUI
        S.R10 = 0x6a000
        -- 0x0002d7f0 ADDI
        S.R10 = BitAnd((S.R10 + (-2004)), 0xFFFFFFFF)
        -- 0x0002d7f4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002d7f8 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002d7fc ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d800 JAL
        S.R1 = 0x2d804
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d7e8] = 7

EsoDoom.AotBlocks[0x2d804] = function(S)
        -- 0x0002d804 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d808 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002d80c JAL
        S.pc = 0x2d73c
        return
end
EsoDoom.AotBlockInsnCounts[0x2d804] = 3

EsoDoom.AotBlocks[0x2d810] = function(S)
        -- 0x0002d810 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002d814 LUI
        S.R10 = 0x6a000
        -- 0x0002d818 ADDI
        S.R10 = BitAnd((S.R10 + (-2004)), 0xFFFFFFFF)
        -- 0x0002d81c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002d820 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002d824 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d828 JAL
        S.R1 = 0x2d82c
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d810] = 7

EsoDoom.AotBlocks[0x2d82c] = function(S)
        -- 0x0002d82c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d830 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002d834 JAL
        S.pc = 0x2d76c
        return
end
EsoDoom.AotBlockInsnCounts[0x2d82c] = 3

EsoDoom.AotBlocks[0x2d838] = function(S)
        -- 0x0002d838 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0002d83c SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0002d840 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002d844 LW
        S.R10 = S.mem[(S.R10 + (0))] or 0
        -- 0x0002d848 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0002d84c SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0002d850 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0002d854 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0002d858 JAL
        S.R1 = 0x2d85c
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2d838] = 9

EsoDoom.AotBlocks[0x2d85c] = function(S)
        -- 0x0002d85c LW
        S.R10 = S.mem[(S.R8 + (4))] or 0
        -- 0x0002d860 JAL
        S.R1 = 0x2d864
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2d85c] = 2

EsoDoom.AotBlocks[0x2d864] = function(S)
        -- 0x0002d864 LW
        S.R10 = S.mem[(S.R8 + (8))] or 0
        -- 0x0002d868 JAL
        S.R1 = 0x2d86c
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2d864] = 2

EsoDoom.AotBlocks[0x2d86c] = function(S)
        -- 0x0002d86c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002d870 LW
        S.R9 = S.mem[(S.R8 + (12))] or 0
        -- 0x0002d874 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d878 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002d87c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d880 SB
        do local a = S.R2 + (15)
          local v = S.R9; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x0002d884 JAL
        S.R1 = 0x2d888
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d86c] = 7

EsoDoom.AotBlocks[0x2d888] = function(S)
        -- 0x0002d888 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002d88c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002d890 BEQ
        if S.R10 == S.R0 then S.pc = 0x2da14 else S.pc = 0x2d894 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d888] = 3

EsoDoom.AotBlocks[0x2d894] = function(S)
        -- 0x0002d894 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002d898 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d89c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 8), 0xFFFFFFFF)
        -- 0x0002d8a0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d8a4 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002d8a8 SB
        do local a = S.R2 + (15)
          local v = S.R15; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x0002d8ac JAL
        S.R1 = 0x2d8b0
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d894] = 7

EsoDoom.AotBlocks[0x2d8a8] = function(S)
        -- 0x0002d8a8 SB
        do local a = S.R2 + (15)
          local v = S.R15; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x0002d8ac JAL
        S.R1 = 0x2d8b0
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d8a8] = 2

EsoDoom.AotBlocks[0x2d8b0] = function(S)
        -- 0x0002d8b0 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002d8b4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002d8b8 BEQ
        if S.R10 == S.R0 then S.pc = 0x2da3c else S.pc = 0x2d8bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d8b0] = 3

EsoDoom.AotBlocks[0x2d8bc] = function(S)
        -- 0x0002d8bc LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002d8c0 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d8c4 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x0002d8c8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d8cc ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002d8d0 SB
        do local a = S.R2 + (15)
          local v = S.R15; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x0002d8d4 JAL
        S.R1 = 0x2d8d8
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d8bc] = 7

EsoDoom.AotBlocks[0x2d8d8] = function(S)
        -- 0x0002d8d8 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002d8dc OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002d8e0 BEQ
        if S.R10 == S.R0 then S.pc = 0x2da64 else S.pc = 0x2d8e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d8d8] = 3

EsoDoom.AotBlocks[0x2d8e4] = function(S)
        -- 0x0002d8e4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002d8e8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d8ec SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R9, 24), 0xFFFFFFFF)
        -- 0x0002d8f0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d8f4 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002d8f8 SB
        do local a = S.R2 + (15)
          local v = S.R9; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x0002d8fc JAL
        S.R1 = 0x2d900
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d8e4] = 7

EsoDoom.AotBlocks[0x2d900] = function(S)
        -- 0x0002d900 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002d904 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002d908 BEQ
        if S.R10 == S.R0 then S.pc = 0x2da8c else S.pc = 0x2d90c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d900] = 3

EsoDoom.AotBlocks[0x2d90c] = function(S)
        -- 0x0002d90c LW
        S.R14 = S.mem[(S.R3 + (-192))] or 0
        -- 0x0002d910 LW
        S.R9 = S.mem[(S.R8 + (16))] or 0
        -- 0x0002d914 LUI
        S.R15 = 0xba2e9000
        -- 0x0002d918 ADDI
        S.R15 = BitAnd((S.R15 + (-1117)), 0xFFFFFFFF)
        -- 0x0002d91c SUB
        S.R9 = BitAnd((S.R9 - S.R14), 0xFFFFFFFF)
        -- 0x0002d920 SRAI
        S.R9 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 3), 0xFFFFFFFF)
        -- 0x0002d924 MUL
        do local a = S.R9; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R9 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0002d928 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002d92c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d930 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d934 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002d938 SB
        do local a = S.R2 + (15)
          local v = S.R9; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x0002d93c JAL
        S.R1 = 0x2d940
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d90c] = 13

EsoDoom.AotBlocks[0x2d940] = function(S)
        -- 0x0002d940 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002d944 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002d948 BEQ
        if S.R10 == S.R0 then S.pc = 0x2dab4 else S.pc = 0x2d94c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d940] = 3

EsoDoom.AotBlocks[0x2d94c] = function(S)
        -- 0x0002d94c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002d950 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d954 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 8), 0xFFFFFFFF)
        -- 0x0002d958 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d95c ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002d960 SB
        do local a = S.R2 + (15)
          local v = S.R15; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x0002d964 JAL
        S.R1 = 0x2d968
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d94c] = 7

EsoDoom.AotBlocks[0x2d968] = function(S)
        -- 0x0002d968 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002d96c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002d970 BEQ
        if S.R10 == S.R0 then S.pc = 0x2dadc else S.pc = 0x2d974 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d968] = 3

EsoDoom.AotBlocks[0x2d974] = function(S)
        -- 0x0002d974 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002d978 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d97c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x0002d980 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d984 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002d988 SB
        do local a = S.R2 + (15)
          local v = S.R15; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x0002d98c JAL
        S.R1 = 0x2d990
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d974] = 7

EsoDoom.AotBlocks[0x2d990] = function(S)
        -- 0x0002d990 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002d994 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002d998 BEQ
        if S.R10 == S.R0 then S.pc = 0x2db04 else S.pc = 0x2d99c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d990] = 3

EsoDoom.AotBlocks[0x2d99c] = function(S)
        -- 0x0002d99c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002d9a0 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d9a4 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R9, 24), 0xFFFFFFFF)
        -- 0x0002d9a8 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002d9ac ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d9b0 SB
        do local a = S.R2 + (15)
          local v = S.R9; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x0002d9b4 JAL
        S.R1 = 0x2d9b8
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d99c] = 7

EsoDoom.AotBlocks[0x2d9b8] = function(S)
        -- 0x0002d9b8 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002d9bc OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002d9c0 BEQ
        if S.R10 == S.R0 then S.pc = 0x2db2c else S.pc = 0x2d9c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d9b8] = 3

EsoDoom.AotBlocks[0x2d9c4] = function(S)
        -- 0x0002d9c4 LW
        S.R10 = S.mem[(S.R8 + (20))] or 0
        -- 0x0002d9c8 JAL
        S.R1 = 0x2d9cc
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2d9c4] = 2

EsoDoom.AotBlocks[0x2d9cc] = function(S)
        -- 0x0002d9cc LW
        S.R10 = S.mem[(S.R8 + (24))] or 0
        -- 0x0002d9d0 JAL
        S.R1 = 0x2d9d4
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2d9cc] = 2

EsoDoom.AotBlocks[0x2d9d4] = function(S)
        -- 0x0002d9d4 LW
        S.R10 = S.mem[(S.R8 + (28))] or 0
        -- 0x0002d9d8 JAL
        S.R1 = 0x2d9dc
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2d9d4] = 2

EsoDoom.AotBlocks[0x2d9dc] = function(S)
        -- 0x0002d9dc LW
        S.R10 = S.mem[(S.R8 + (32))] or 0
        -- 0x0002d9e0 JAL
        S.R1 = 0x2d9e4
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2d9dc] = 2

EsoDoom.AotBlocks[0x2d9e4] = function(S)
        -- 0x0002d9e4 LW
        S.R10 = S.mem[(S.R8 + (36))] or 0
        -- 0x0002d9e8 JAL
        S.R1 = 0x2d9ec
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2d9e4] = 2

EsoDoom.AotBlocks[0x2d9ec] = function(S)
        -- 0x0002d9ec LW
        S.R10 = S.mem[(S.R8 + (40))] or 0
        -- 0x0002d9f0 JAL
        S.R1 = 0x2d9f4
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2d9ec] = 2

EsoDoom.AotBlocks[0x2d9f4] = function(S)
        -- 0x0002d9f4 LW
        S.R10 = S.mem[(S.R8 + (44))] or 0
        -- 0x0002d9f8 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002d9fc LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002da00 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002da04 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002da08 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002da0c ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002da10 JAL
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x2d9f4] = 8

EsoDoom.AotBlocks[0x2da14] = function(S)
        -- 0x0002da14 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002da18 LUI
        S.R10 = 0x69000
        -- 0x0002da1c ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x0002da20 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002da24 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002da28 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002da2c JAL
        S.R1 = 0x2da30
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x2da14] = 7

EsoDoom.AotBlocks[0x2da30] = function(S)
        -- 0x0002da30 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002da34 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002da38 JAL
        S.pc = 0x2d894
        return
end
EsoDoom.AotBlockInsnCounts[0x2da30] = 3

EsoDoom.AotBlocks[0x2da3c] = function(S)
        -- 0x0002da3c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002da40 LUI
        S.R10 = 0x69000
        -- 0x0002da44 ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x0002da48 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002da4c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002da50 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002da54 JAL
        S.R1 = 0x2da58
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x2da3c] = 7

EsoDoom.AotBlocks[0x2da58] = function(S)
        -- 0x0002da58 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002da5c SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002da60 JAL
        S.pc = 0x2d8bc
        return
end
EsoDoom.AotBlockInsnCounts[0x2da58] = 3

EsoDoom.AotBlocks[0x2da64] = function(S)
        -- 0x0002da64 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002da68 LUI
        S.R10 = 0x69000
        -- 0x0002da6c ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x0002da70 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002da74 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002da78 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002da7c JAL
        S.R1 = 0x2da80
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x2da64] = 7

EsoDoom.AotBlocks[0x2da80] = function(S)
        -- 0x0002da80 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002da84 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002da88 JAL
        S.pc = 0x2d8e4
        return
end
EsoDoom.AotBlockInsnCounts[0x2da80] = 3

EsoDoom.AotBlocks[0x2da8c] = function(S)
        -- 0x0002da8c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002da90 LUI
        S.R10 = 0x69000
        -- 0x0002da94 ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x0002da98 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002da9c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002daa0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002daa4 JAL
        S.R1 = 0x2daa8
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x2da8c] = 7

EsoDoom.AotBlocks[0x2daa8] = function(S)
        -- 0x0002daa8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002daac SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002dab0 JAL
        S.pc = 0x2d90c
        return
end
EsoDoom.AotBlockInsnCounts[0x2daa8] = 3

EsoDoom.AotBlocks[0x2dab4] = function(S)
        -- 0x0002dab4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002dab8 LUI
        S.R10 = 0x69000
        -- 0x0002dabc ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x0002dac0 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002dac4 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002dac8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002dacc JAL
        S.R1 = 0x2dad0
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x2dab4] = 7

EsoDoom.AotBlocks[0x2dad0] = function(S)
        -- 0x0002dad0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002dad4 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002dad8 JAL
        S.pc = 0x2d94c
        return
end
EsoDoom.AotBlockInsnCounts[0x2dad0] = 3

EsoDoom.AotBlocks[0x2dadc] = function(S)
        -- 0x0002dadc LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002dae0 LUI
        S.R10 = 0x69000
        -- 0x0002dae4 ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x0002dae8 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002daec ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002daf0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002daf4 JAL
        S.R1 = 0x2daf8
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x2dadc] = 7

EsoDoom.AotBlocks[0x2daf8] = function(S)
        -- 0x0002daf8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002dafc SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002db00 JAL
        S.pc = 0x2d974
        return
end
EsoDoom.AotBlockInsnCounts[0x2daf8] = 3

EsoDoom.AotBlocks[0x2db04] = function(S)
        -- 0x0002db04 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002db08 LUI
        S.R10 = 0x69000
        -- 0x0002db0c ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x0002db10 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002db14 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002db18 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002db1c JAL
        S.R1 = 0x2db20
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x2db04] = 7

EsoDoom.AotBlocks[0x2db20] = function(S)
        -- 0x0002db20 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002db24 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002db28 JAL
        S.pc = 0x2d99c
        return
end
EsoDoom.AotBlockInsnCounts[0x2db20] = 3

EsoDoom.AotBlocks[0x2db2c] = function(S)
        -- 0x0002db2c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002db30 LUI
        S.R10 = 0x69000
        -- 0x0002db34 ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x0002db38 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002db3c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002db40 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002db44 JAL
        S.R1 = 0x2db48
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x2db2c] = 7

EsoDoom.AotBlocks[0x2db48] = function(S)
        -- 0x0002db48 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002db4c SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002db50 JAL
        S.pc = 0x2d9c4
        return
end
EsoDoom.AotBlockInsnCounts[0x2db48] = 3

EsoDoom.AotBlocks[0x2db54] = function(S)
        -- 0x0002db54 LW
        S.R10 = S.mem[(S.R3 + (-280))] or 0
        -- 0x0002db58 BEQ
        if S.R10 == S.R0 then S.pc = 0x2db60 else S.pc = 0x2db5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2db54] = 2

EsoDoom.AotBlocks[0x2db5c] = function(S)
        -- 0x0002db5c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2db5c] = 1

EsoDoom.AotBlocks[0x2db60] = function(S)
        -- 0x0002db60 LW
        S.R10 = S.mem[(S.R3 + (-1004))] or 0
        -- 0x0002db64 LUI
        S.R11 = 0x6a000
        -- 0x0002db68 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0002db6c ADDI
        S.R11 = BitAnd((S.R11 + (-1940)), 0xFFFFFFFF)
        -- 0x0002db70 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002db74 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0002db78 JAL
        S.R1 = 0x2db7c
        S.pc = 0x1f3dc
        return
end
EsoDoom.AotBlockInsnCounts[0x2db60] = 7

EsoDoom.AotBlocks[0x2db7c] = function(S)
        -- 0x0002db7c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002db80 SW
        S.mem[(S.R3 + (-280))] = S.R10
        -- 0x0002db84 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002db88 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2db7c] = 4

EsoDoom.AotBlocks[0x2db8c] = function(S)
        -- 0x0002db8c ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x0002db90 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x0002db94 LW
        S.R15 = S.mem[(S.R3 + (-284))] or 0
        -- 0x0002db98 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x0002db9c SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x0002dba0 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x0002dba4 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002dba8 BEQ
        if S.R15 == S.R0 then S.pc = 0x2dbf8 else S.pc = 0x2dbac end
        return
end
EsoDoom.AotBlockInsnCounts[0x2db8c] = 8

EsoDoom.AotBlocks[0x2dbac] = function(S)
        -- 0x0002dbac LUI
        S.R12 = 0x6a000
        -- 0x0002dbb0 ADDI
        S.R10 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002dbb4 ADDI
        S.R12 = BitAnd((S.R12 + (-1928)), 0xFFFFFFFF)
        -- 0x0002dbb8 ADDI
        S.R11 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0002dbbc JAL
        S.R1 = 0x2dbc0
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x2dbac] = 5

