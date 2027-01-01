-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x218b0] = function(S)
        -- 0x000218b0 LW
        S.R14 = S.mem[(S.R10 + (104))] or 0
        -- 0x000218b4 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000218b8 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x000218bc LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x000218c0 LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x000218c4 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x000218c8 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000218cc LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x000218d0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xffffffdf)
        -- 0x000218d4 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000218d8 SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x000218dc JAL
        S.R1 = 0x218e0
        S.pc = 0x3c0c0
        return
end
EsoDoom.AotBlockInsnCounts[0x218b0] = 12

EsoDoom.AotBlocks[0x218e0] = function(S)
        -- 0x000218e0 LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x000218e4 SW
        S.mem[(S.R8 + (32))] = S.R10
        -- 0x000218e8 LW
        S.R15 = S.mem[(S.R15 + (104))] or 0
        -- 0x000218ec SLLI
        S.R14 = BitAnd((S.R15 * 8192), 0xFFFFFFFF)
        -- 0x000218f0 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x21904 else S.pc = 0x218f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x218e0] = 5

EsoDoom.AotBlocks[0x218f4] = function(S)
        -- 0x000218f4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000218f8 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000218fc ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00021900 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x218f4] = 4

EsoDoom.AotBlocks[0x21904] = function(S)
        -- 0x00021904 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x00021908 JAL
        S.R1 = 0x2190c
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x21904] = 2

EsoDoom.AotBlocks[0x2190c] = function(S)
        -- 0x0002190c ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021910 JAL
        S.R1 = 0x21914
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2190c] = 2

EsoDoom.AotBlocks[0x21914] = function(S)
        -- 0x00021914 LW
        S.R15 = S.mem[(S.R8 + (32))] or 0
        -- 0x00021918 SUB
        S.R10 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x0002191c SLLI
        S.R10 = BitAnd((S.R10 * 2097152), 0xFFFFFFFF)
        -- 0x00021920 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00021924 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00021928 SW
        S.mem[(S.R8 + (32))] = S.R15
        -- 0x0002192c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00021930 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00021934 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00021938 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21914] = 10

EsoDoom.AotBlocks[0x2193c] = function(S)
        -- 0x0002193c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2193c] = 1

EsoDoom.AotBlocks[0x21940] = function(S)
        -- 0x00021940 LW
        S.R15 = S.mem[(S.R10 + (120))] or 0
        -- 0x00021944 BEQ
        if S.R15 == S.R0 then S.pc = 0x21a24 else S.pc = 0x21948 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21940] = 2

EsoDoom.AotBlocks[0x21948] = function(S)
        -- 0x00021948 LW
        S.R14 = S.mem[(S.R10 + (104))] or 0
        -- 0x0002194c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00021950 LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x00021954 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00021958 LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002195c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00021960 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021964 LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x00021968 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xffffffdf)
        -- 0x0002196c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00021970 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00021974 SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x00021978 JAL
        S.R1 = 0x2197c
        S.pc = 0x3c0c0
        return
end
EsoDoom.AotBlockInsnCounts[0x21948] = 13

EsoDoom.AotBlocks[0x2197c] = function(S)
        -- 0x0002197c LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x00021980 SW
        S.mem[(S.R8 + (32))] = S.R10
        -- 0x00021984 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021988 LW
        S.R15 = S.mem[(S.R15 + (104))] or 0
        -- 0x0002198c SLLI
        S.R14 = BitAnd((S.R15 * 8192), 0xFFFFFFFF)
        -- 0x00021990 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x21a28 else S.pc = 0x21994 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2197c] = 6

EsoDoom.AotBlocks[0x21994] = function(S)
        -- 0x00021994 LUI
        S.R12 = 0x8000000
        -- 0x00021998 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002199c SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x000219a0 JAL
        S.R1 = 0x219a4
        S.pc = 0x28200
        return
end
EsoDoom.AotBlockInsnCounts[0x21994] = 4

EsoDoom.AotBlocks[0x219a4] = function(S)
        -- 0x000219a4 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x000219a8 JAL
        S.R1 = 0x219ac
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x219a4] = 2

EsoDoom.AotBlocks[0x219ac] = function(S)
        -- 0x000219ac ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000219b0 JAL
        S.R1 = 0x219b4
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x219ac] = 2

EsoDoom.AotBlocks[0x219b4] = function(S)
        -- 0x000219b4 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x000219b8 SUB
        S.R15 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x000219bc SLLI
        S.R15 = BitAnd((S.R15 * 1048576), 0xFFFFFFFF)
        -- 0x000219c0 ADD
        S.R11 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x000219c4 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x000219c8 JAL
        S.R1 = 0x219cc
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x219b4] = 6

EsoDoom.AotBlocks[0x219cc] = function(S)
        -- 0x000219cc LUI
        S.R15 = 0x66666000
        -- 0x000219d0 ADDI
        S.R15 = BitAnd((S.R15 + (1639)), 0xFFFFFFFF)
        -- 0x000219d4 MULH
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x000219d8 SRAI
        S.R16 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x000219dc ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000219e0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000219e4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000219e8 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x000219ec LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x000219f0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000219f4 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000219f8 LUI
        S.R12 = 0x8000000
        -- 0x000219fc SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00021a00 SUB
        S.R15 = BitAnd((S.R15 - S.R16), 0xFFFFFFFF)
        -- 0x00021a04 SLLI
        S.R16 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00021a08 ADD
        S.R15 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x00021a0c SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00021a10 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00021a14 SLLI
        S.R15 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00021a18 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00021a1c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00021a20 JAL
        S.pc = 0x282e0
        return
end
EsoDoom.AotBlockInsnCounts[0x219cc] = 22

EsoDoom.AotBlocks[0x21a24] = function(S)
        -- 0x00021a24 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21a24] = 1

EsoDoom.AotBlocks[0x21a28] = function(S)
        -- 0x00021a28 JAL
        S.R1 = 0x21a2c
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x21a28] = 1

EsoDoom.AotBlocks[0x21a2c] = function(S)
        -- 0x00021a2c ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021a30 JAL
        S.R1 = 0x21a34
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x21a2c] = 2

EsoDoom.AotBlocks[0x21a34] = function(S)
        -- 0x00021a34 LW
        S.R15 = S.mem[(S.R8 + (32))] or 0
        -- 0x00021a38 SUB
        S.R11 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x00021a3c SLLI
        S.R11 = BitAnd((S.R11 * 2097152), 0xFFFFFFFF)
        -- 0x00021a40 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x00021a44 SW
        S.mem[(S.R8 + (32))] = S.R11
        -- 0x00021a48 JAL
        S.pc = 0x21994
        return
end
EsoDoom.AotBlockInsnCounts[0x21a34] = 6

EsoDoom.AotBlocks[0x21a4c] = function(S)
        -- 0x00021a4c LW
        S.R15 = S.mem[(S.R10 + (120))] or 0
        -- 0x00021a50 BEQ
        if S.R15 == S.R0 then S.pc = 0x21b58 else S.pc = 0x21a54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21a4c] = 2

EsoDoom.AotBlocks[0x21a54] = function(S)
        -- 0x00021a54 LW
        S.R14 = S.mem[(S.R10 + (104))] or 0
        -- 0x00021a58 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00021a5c LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00021a60 LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x00021a64 LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x00021a68 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00021a6c ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021a70 LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x00021a74 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xffffffdf)
        -- 0x00021a78 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00021a7c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00021a80 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00021a84 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00021a88 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x00021a8c SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x00021a90 SW
        S.mem[(S.R9 + (104))] = S.R15
        -- 0x00021a94 JAL
        S.R1 = 0x21a98
        S.pc = 0x3c0c0
        return
end
EsoDoom.AotBlockInsnCounts[0x21a54] = 17

EsoDoom.AotBlocks[0x21a98] = function(S)
        -- 0x00021a98 LW
        S.R15 = S.mem[(S.R9 + (120))] or 0
        -- 0x00021a9c SW
        S.mem[(S.R9 + (32))] = S.R10
        -- 0x00021aa0 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021aa4 LW
        S.R15 = S.mem[(S.R15 + (104))] or 0
        -- 0x00021aa8 SLLI
        S.R14 = BitAnd((S.R15 * 8192), 0xFFFFFFFF)
        -- 0x00021aac BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x21b5c else S.pc = 0x21ab0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x21a98] = 6

EsoDoom.AotBlocks[0x21ab0] = function(S)
        -- 0x00021ab0 LUI
        S.R12 = 0x8000000
        -- 0x00021ab4 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00021ab8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00021abc JAL
        S.R1 = 0x21ac0
        S.pc = 0x28200
        return
end
EsoDoom.AotBlockInsnCounts[0x21ab0] = 4

EsoDoom.AotBlocks[0x21ac0] = function(S)
        -- 0x00021ac0 LUI
        S.R19 = 0x66666000
        -- 0x00021ac4 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021ac8 ADDI
        S.R19 = BitAnd((S.R19 + (1639)), 0xFFFFFFFF)
        -- 0x00021acc ADDI
        S.R20 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00021ad0 JAL
        S.R1 = 0x21ad4
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x21ac0] = 5

EsoDoom.AotBlocks[0x21ad0] = function(S)
        -- 0x00021ad0 JAL
        S.R1 = 0x21ad4
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x21ad0] = 1

EsoDoom.AotBlocks[0x21ad4] = function(S)
        -- 0x00021ad4 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021ad8 JAL
        S.R1 = 0x21adc
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x21ad4] = 2

EsoDoom.AotBlocks[0x21adc] = function(S)
        -- 0x00021adc SUB
        S.R8 = BitAnd((S.R8 - S.R10), 0xFFFFFFFF)
        -- 0x00021ae0 JAL
        S.R1 = 0x21ae4
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x21adc] = 2

EsoDoom.AotBlocks[0x21ae4] = function(S)
        -- 0x00021ae4 MULH
        do local a = S.R10; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00021ae8 SRAI
        S.R16 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x00021aec ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021af0 SLLI
        S.R8 = BitAnd((S.R8 * 1048576), 0xFFFFFFFF)
        -- 0x00021af4 ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x00021af8 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021afc ADDI
        S.R13 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00021b00 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00021b04 LUI
        S.R12 = 0x8000000
        -- 0x00021b08 ADDI
        S.R20 = BitAnd((S.R20 + (-1)), 0xFFFFFFFF)
        -- 0x00021b0c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00021b10 SUB
        S.R15 = BitAnd((S.R15 - S.R16), 0xFFFFFFFF)
        -- 0x00021b14 SLLI
        S.R16 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00021b18 ADD
        S.R15 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x00021b1c SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00021b20 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00021b24 SLLI
        S.R15 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00021b28 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00021b2c JAL
        S.R1 = 0x21b30
        S.pc = 0x282e0
        return
end
EsoDoom.AotBlockInsnCounts[0x21ae4] = 19

EsoDoom.AotBlocks[0x21b30] = function(S)
        -- 0x00021b30 BNE
        if S.R20 ~= S.R0 then S.pc = 0x21ad0 else S.pc = 0x21b34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21b30] = 1

EsoDoom.AotBlocks[0x21b34] = function(S)
        -- 0x00021b34 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00021b38 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00021b3c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00021b40 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00021b44 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00021b48 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00021b4c LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x00021b50 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00021b54 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21b34] = 9

EsoDoom.AotBlocks[0x21b58] = function(S)
        -- 0x00021b58 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21b58] = 1

EsoDoom.AotBlocks[0x21b5c] = function(S)
        -- 0x00021b5c JAL
        S.R1 = 0x21b60
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x21b5c] = 1

EsoDoom.AotBlocks[0x21b60] = function(S)
        -- 0x00021b60 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021b64 JAL
        S.R1 = 0x21b68
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x21b60] = 2

EsoDoom.AotBlocks[0x21b68] = function(S)
        -- 0x00021b68 LW
        S.R15 = S.mem[(S.R9 + (32))] or 0
        -- 0x00021b6c SUB
        S.R18 = BitAnd((S.R18 - S.R10), 0xFFFFFFFF)
        -- 0x00021b70 SLLI
        S.R18 = BitAnd((S.R18 * 2097152), 0xFFFFFFFF)
        -- 0x00021b74 ADD
        S.R18 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x00021b78 SW
        S.mem[(S.R9 + (32))] = S.R18
        -- 0x00021b7c JAL
        S.pc = 0x21ab0
        return
end
EsoDoom.AotBlockInsnCounts[0x21b68] = 6

EsoDoom.AotBlocks[0x21b80] = function(S)
        -- 0x00021b80 LW
        S.R15 = S.mem[(S.R10 + (120))] or 0
        -- 0x00021b84 BEQ
        if S.R15 == S.R0 then S.pc = 0x21c64 else S.pc = 0x21b88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21b80] = 2

EsoDoom.AotBlocks[0x21b88] = function(S)
        -- 0x00021b88 LW
        S.R14 = S.mem[(S.R10 + (104))] or 0
        -- 0x00021b8c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00021b90 LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x00021b94 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00021b98 LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x00021b9c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00021ba0 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021ba4 LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x00021ba8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xffffffdf)
        -- 0x00021bac SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00021bb0 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00021bb4 SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x00021bb8 JAL
        S.R1 = 0x21bbc
        S.pc = 0x3c0c0
        return
end
EsoDoom.AotBlockInsnCounts[0x21b88] = 13

EsoDoom.AotBlocks[0x21ba8] = function(S)
        -- 0x00021ba8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xffffffdf)
        -- 0x00021bac SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00021bb0 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00021bb4 SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x00021bb8 JAL
        S.R1 = 0x21bbc
        S.pc = 0x3c0c0
        return
end
EsoDoom.AotBlockInsnCounts[0x21ba8] = 5

EsoDoom.AotBlocks[0x21bbc] = function(S)
        -- 0x00021bbc LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x00021bc0 SW
        S.mem[(S.R8 + (32))] = S.R10
        -- 0x00021bc4 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021bc8 LW
        S.R15 = S.mem[(S.R15 + (104))] or 0
        -- 0x00021bcc SLLI
        S.R14 = BitAnd((S.R15 * 8192), 0xFFFFFFFF)
        -- 0x00021bd0 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x21c68 else S.pc = 0x21bd4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x21bbc] = 6

EsoDoom.AotBlocks[0x21bd4] = function(S)
        -- 0x00021bd4 LUI
        S.R12 = 0x8000000
        -- 0x00021bd8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021bdc SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x00021be0 JAL
        S.R1 = 0x21be4
        S.pc = 0x28200
        return
end
EsoDoom.AotBlockInsnCounts[0x21bd4] = 4

EsoDoom.AotBlocks[0x21be4] = function(S)
        -- 0x00021be4 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00021be8 JAL
        S.R1 = 0x21bec
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x21be4] = 2

EsoDoom.AotBlocks[0x21bec] = function(S)
        -- 0x00021bec ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021bf0 JAL
        S.R1 = 0x21bf4
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x21bec] = 2

EsoDoom.AotBlocks[0x21bf4] = function(S)
        -- 0x00021bf4 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00021bf8 SUB
        S.R15 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x00021bfc SLLI
        S.R15 = BitAnd((S.R15 * 1048576), 0xFFFFFFFF)
        -- 0x00021c00 ADD
        S.R11 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00021c04 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x00021c08 JAL
        S.R1 = 0x21c0c
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x21bf4] = 6

EsoDoom.AotBlocks[0x21c0c] = function(S)
        -- 0x00021c0c LUI
        S.R15 = 0x66666000
        -- 0x00021c10 ADDI
        S.R15 = BitAnd((S.R15 + (1639)), 0xFFFFFFFF)
        -- 0x00021c14 MULH
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00021c18 SRAI
        S.R16 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x00021c1c ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021c20 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021c24 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00021c28 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00021c2c LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00021c30 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00021c34 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00021c38 LUI
        S.R12 = 0x8000000
        -- 0x00021c3c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00021c40 SUB
        S.R15 = BitAnd((S.R15 - S.R16), 0xFFFFFFFF)
        -- 0x00021c44 SLLI
        S.R16 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00021c48 ADD
        S.R15 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x00021c4c SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00021c50 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00021c54 SLLI
        S.R15 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00021c58 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00021c5c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00021c60 JAL
        S.pc = 0x282e0
        return
end
EsoDoom.AotBlockInsnCounts[0x21c0c] = 22

EsoDoom.AotBlocks[0x21c64] = function(S)
        -- 0x00021c64 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21c64] = 1

EsoDoom.AotBlocks[0x21c68] = function(S)
        -- 0x00021c68 JAL
        S.R1 = 0x21c6c
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x21c68] = 1

EsoDoom.AotBlocks[0x21c6c] = function(S)
        -- 0x00021c6c ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021c70 JAL
        S.R1 = 0x21c74
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x21c6c] = 2

EsoDoom.AotBlocks[0x21c74] = function(S)
        -- 0x00021c74 LW
        S.R15 = S.mem[(S.R8 + (32))] or 0
        -- 0x00021c78 SUB
        S.R11 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x00021c7c SLLI
        S.R11 = BitAnd((S.R11 * 2097152), 0xFFFFFFFF)
        -- 0x00021c80 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x00021c84 SW
        S.mem[(S.R8 + (32))] = S.R11
        -- 0x00021c88 JAL
        S.pc = 0x21bd4
        return
end
EsoDoom.AotBlockInsnCounts[0x21c74] = 6

EsoDoom.AotBlocks[0x21c8c] = function(S)
        -- 0x00021c8c LW
        S.R15 = S.mem[(S.R10 + (120))] or 0
        -- 0x00021c90 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00021c94 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00021c98 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00021c9c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021ca0 BEQ
        if S.R15 == S.R0 then S.pc = 0x21cd8 else S.pc = 0x21ca4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21c8c] = 6

EsoDoom.AotBlocks[0x21ca4] = function(S)
        -- 0x00021ca4 LW
        S.R14 = S.mem[(S.R10 + (104))] or 0
        -- 0x00021ca8 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00021cac LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x00021cb0 LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x00021cb4 LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x00021cb8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xffffffdf)
        -- 0x00021cbc SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x00021cc0 JAL
        S.R1 = 0x21cc4
        S.pc = 0x3c0c0
        return
end
EsoDoom.AotBlockInsnCounts[0x21ca4] = 8

EsoDoom.AotBlocks[0x21cc4] = function(S)
        -- 0x00021cc4 LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x00021cc8 SW
        S.mem[(S.R8 + (32))] = S.R10
        -- 0x00021ccc LW
        S.R15 = S.mem[(S.R15 + (104))] or 0
        -- 0x00021cd0 SLLI
        S.R14 = BitAnd((S.R15 * 8192), 0xFFFFFFFF)
        -- 0x00021cd4 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x21d10 else S.pc = 0x21cd8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x21cc4] = 5

EsoDoom.AotBlocks[0x21cd8] = function(S)
        -- 0x00021cd8 JAL
        S.R1 = 0x21cdc
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x21cd8] = 1

EsoDoom.AotBlocks[0x21cdc] = function(S)
        -- 0x00021cdc ADDI
        S.R15 = BitAnd((S.R0 + (39)), 0xFFFFFFFF)
        -- 0x00021ce0 BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x21d44 else S.pc = 0x21ce4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x21cdc] = 2

EsoDoom.AotBlocks[0x21ce4] = function(S)
        -- 0x00021ce4 LW
        S.R11 = S.mem[(S.R8 + (120))] or 0
        -- 0x00021ce8 BEQ
        if S.R11 == S.R0 then S.pc = 0x21cf4 else S.pc = 0x21cec end
        return
end
EsoDoom.AotBlockInsnCounts[0x21ce4] = 2

EsoDoom.AotBlocks[0x21cec] = function(S)
        -- 0x00021cec LW
        S.R15 = S.mem[(S.R11 + (108))] or 0
        -- 0x00021cf0 BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x21d54 else S.pc = 0x21cf4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x21cec] = 2

EsoDoom.AotBlocks[0x21cf4] = function(S)
        -- 0x00021cf4 LW
        S.R15 = S.mem[(S.R8 + (92))] or 0
        -- 0x00021cf8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021cfc LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00021d00 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00021d04 LW
        S.R11 = S.mem[(S.R15 + (12))] or 0
        -- 0x00021d08 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00021d0c JAL
        S.pc = 0x29bac
        return
end
EsoDoom.AotBlockInsnCounts[0x21cf4] = 7

EsoDoom.AotBlocks[0x21d10] = function(S)
        -- 0x00021d10 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x00021d14 JAL
        S.R1 = 0x21d18
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x21d10] = 2

EsoDoom.AotBlocks[0x21d18] = function(S)
        -- 0x00021d18 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021d1c JAL
        S.R1 = 0x21d20
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x21d18] = 2

EsoDoom.AotBlocks[0x21d20] = function(S)
        -- 0x00021d20 LW
        S.R15 = S.mem[(S.R8 + (32))] or 0
        -- 0x00021d24 SUB
        S.R10 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x00021d28 SLLI
        S.R10 = BitAnd((S.R10 * 2097152), 0xFFFFFFFF)
        -- 0x00021d2c ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00021d30 SW
        S.mem[(S.R8 + (32))] = S.R15
        -- 0x00021d34 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00021d38 JAL
        S.R1 = 0x21d3c
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x21d20] = 7

EsoDoom.AotBlocks[0x21d3c] = function(S)
        -- 0x00021d3c ADDI
        S.R15 = BitAnd((S.R0 + (39)), 0xFFFFFFFF)
        -- 0x00021d40 BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x21ce4 else S.pc = 0x21d44 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x21d3c] = 2

EsoDoom.AotBlocks[0x21d44] = function(S)
        -- 0x00021d44 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00021d48 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00021d4c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00021d50 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21d44] = 4

EsoDoom.AotBlocks[0x21d54] = function(S)
        -- 0x00021d54 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021d58 JAL
        S.R1 = 0x21d5c
        S.pc = 0x35528
        return
end
EsoDoom.AotBlockInsnCounts[0x21d54] = 2

EsoDoom.AotBlocks[0x21d5c] = function(S)
        -- 0x00021d5c BNE
        if S.R10 ~= S.R0 then S.pc = 0x21d44 else S.pc = 0x21d60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21d5c] = 1

EsoDoom.AotBlocks[0x21d60] = function(S)
        -- 0x00021d60 LW
        S.R15 = S.mem[(S.R8 + (92))] or 0
        -- 0x00021d64 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021d68 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00021d6c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00021d70 LW
        S.R11 = S.mem[(S.R15 + (12))] or 0
        -- 0x00021d74 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00021d78 JAL
        S.pc = 0x29bac
        return
end
EsoDoom.AotBlockInsnCounts[0x21d60] = 7

EsoDoom.AotBlocks[0x21d7c] = function(S)
        -- 0x00021d7c LW
        S.R15 = S.mem[(S.R10 + (120))] or 0
        -- 0x00021d80 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00021d84 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00021d88 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00021d8c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021d90 BEQ
        if S.R15 == S.R0 then S.pc = 0x21dc8 else S.pc = 0x21d94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21d7c] = 6

EsoDoom.AotBlocks[0x21d94] = function(S)
        -- 0x00021d94 LW
        S.R14 = S.mem[(S.R10 + (104))] or 0
        -- 0x00021d98 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00021d9c LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x00021da0 LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x00021da4 LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x00021da8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xffffffdf)
        -- 0x00021dac SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x00021db0 JAL
        S.R1 = 0x21db4
        S.pc = 0x3c0c0
        return
end
EsoDoom.AotBlockInsnCounts[0x21d94] = 8

EsoDoom.AotBlocks[0x21db4] = function(S)
        -- 0x00021db4 LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x00021db8 SW
        S.mem[(S.R8 + (32))] = S.R10
        -- 0x00021dbc LW
        S.R15 = S.mem[(S.R15 + (104))] or 0
        -- 0x00021dc0 SLLI
        S.R14 = BitAnd((S.R15 * 8192), 0xFFFFFFFF)
        -- 0x00021dc4 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x21e00 else S.pc = 0x21dc8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x21db4] = 5

EsoDoom.AotBlocks[0x21dc8] = function(S)
        -- 0x00021dc8 JAL
        S.R1 = 0x21dcc
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x21dc8] = 1

EsoDoom.AotBlocks[0x21dcc] = function(S)
        -- 0x00021dcc ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00021dd0 BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x21e34 else S.pc = 0x21dd4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x21dcc] = 2

EsoDoom.AotBlocks[0x21dd4] = function(S)
        -- 0x00021dd4 LW
        S.R11 = S.mem[(S.R8 + (120))] or 0
        -- 0x00021dd8 BEQ
        if S.R11 == S.R0 then S.pc = 0x21de4 else S.pc = 0x21ddc end
        return
end
EsoDoom.AotBlockInsnCounts[0x21dd4] = 2

EsoDoom.AotBlocks[0x21ddc] = function(S)
        -- 0x00021ddc LW
        S.R15 = S.mem[(S.R11 + (108))] or 0
        -- 0x00021de0 BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x21e44 else S.pc = 0x21de4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x21ddc] = 2

EsoDoom.AotBlocks[0x21de4] = function(S)
        -- 0x00021de4 LW
        S.R15 = S.mem[(S.R8 + (92))] or 0
        -- 0x00021de8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021dec LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00021df0 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00021df4 LW
        S.R11 = S.mem[(S.R15 + (12))] or 0
        -- 0x00021df8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00021dfc JAL
        S.pc = 0x29bac
        return
end
EsoDoom.AotBlockInsnCounts[0x21de4] = 7

EsoDoom.AotBlocks[0x21e00] = function(S)
        -- 0x00021e00 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x00021e04 JAL
        S.R1 = 0x21e08
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x21e00] = 2

EsoDoom.AotBlocks[0x21e08] = function(S)
        -- 0x00021e08 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021e0c JAL
        S.R1 = 0x21e10
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x21e08] = 2

EsoDoom.AotBlocks[0x21e10] = function(S)
        -- 0x00021e10 LW
        S.R15 = S.mem[(S.R8 + (32))] or 0
        -- 0x00021e14 SUB
        S.R10 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x00021e18 SLLI
        S.R10 = BitAnd((S.R10 * 2097152), 0xFFFFFFFF)
        -- 0x00021e1c ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00021e20 SW
        S.mem[(S.R8 + (32))] = S.R15
        -- 0x00021e24 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00021e28 JAL
        S.R1 = 0x21e2c
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x21e10] = 7

EsoDoom.AotBlocks[0x21e2c] = function(S)
        -- 0x00021e2c ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00021e30 BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x21dd4 else S.pc = 0x21e34 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x21e2c] = 2

EsoDoom.AotBlocks[0x21e34] = function(S)
        -- 0x00021e34 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00021e38 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00021e3c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00021e40 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21e34] = 4

EsoDoom.AotBlocks[0x21e44] = function(S)
        -- 0x00021e44 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021e48 JAL
        S.R1 = 0x21e4c
        S.pc = 0x35528
        return
end
EsoDoom.AotBlockInsnCounts[0x21e44] = 2

EsoDoom.AotBlocks[0x21e4c] = function(S)
        -- 0x00021e4c BNE
        if S.R10 ~= S.R0 then S.pc = 0x21e34 else S.pc = 0x21e50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21e4c] = 1

EsoDoom.AotBlocks[0x21e50] = function(S)
        -- 0x00021e50 LW
        S.R15 = S.mem[(S.R8 + (92))] or 0
        -- 0x00021e54 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021e58 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00021e5c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00021e60 LW
        S.R11 = S.mem[(S.R15 + (12))] or 0
        -- 0x00021e64 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00021e68 JAL
        S.pc = 0x29bac
        return
end
EsoDoom.AotBlockInsnCounts[0x21e50] = 7

EsoDoom.AotBlocks[0x21e6c] = function(S)
        -- 0x00021e6c LW
        S.R14 = S.mem[(S.R10 + (120))] or 0
        -- 0x00021e70 BEQ
        if S.R14 == S.R0 then S.pc = 0x21ed0 else S.pc = 0x21e74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21e6c] = 2

EsoDoom.AotBlocks[0x21e74] = function(S)
        -- 0x00021e74 LW
        S.R16 = S.mem[(S.R10 + (104))] or 0
        -- 0x00021e78 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00021e7c ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021e80 LW
        S.R13 = S.mem[(S.R14 + (16))] or 0
        -- 0x00021e84 LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x00021e88 LW
        S.R12 = S.mem[(S.R14 + (12))] or 0
        -- 0x00021e8c LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x00021e90 ANDI
        S.R14 = EsoDoom.BitAnd(S.R16, 0xffffffdf)
        -- 0x00021e94 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00021e98 SW
        S.mem[(S.R15 + (104))] = S.R14
        -- 0x00021e9c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00021ea0 JAL
        S.R1 = 0x21ea4
        S.pc = 0x3c0c0
        return
end
EsoDoom.AotBlockInsnCounts[0x21e74] = 12

EsoDoom.AotBlocks[0x21ea4] = function(S)
        -- 0x00021ea4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00021ea8 LW
        S.R11 = S.mem[(S.R15 + (120))] or 0
        -- 0x00021eac SW
        S.mem[(S.R15 + (32))] = S.R10
        -- 0x00021eb0 LW
        S.R14 = S.mem[(S.R11 + (104))] or 0
        -- 0x00021eb4 SLLI
        S.R13 = BitAnd((S.R14 * 8192), 0xFFFFFFFF)
        -- 0x00021eb8 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x21ed4 else S.pc = 0x21ebc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x21ea4] = 6

EsoDoom.AotBlocks[0x21ebc] = function(S)
        -- 0x00021ebc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00021ec0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00021ec4 ADDI
        S.R12 = BitAnd((S.R0 + (36)), 0xFFFFFFFF)
        -- 0x00021ec8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00021ecc JAL
        S.pc = 0x2b348
        return
end
EsoDoom.AotBlockInsnCounts[0x21ebc] = 5

EsoDoom.AotBlocks[0x21ed0] = function(S)
        -- 0x00021ed0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21ed0] = 1

EsoDoom.AotBlocks[0x21ed4] = function(S)
        -- 0x00021ed4 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00021ed8 JAL
        S.R1 = 0x21edc
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x21ed4] = 2

EsoDoom.AotBlocks[0x21edc] = function(S)
        -- 0x00021edc ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021ee0 JAL
        S.R1 = 0x21ee4
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x21edc] = 2

EsoDoom.AotBlocks[0x21ee4] = function(S)
        -- 0x00021ee4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00021ee8 SUB
        S.R10 = BitAnd((S.R8 - S.R10), 0xFFFFFFFF)
        -- 0x00021eec SLLI
        S.R10 = BitAnd((S.R10 * 2097152), 0xFFFFFFFF)
        -- 0x00021ef0 LW
        S.R14 = S.mem[(S.R15 + (32))] or 0
        -- 0x00021ef4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00021ef8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00021efc ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x00021f00 LW
        S.R11 = S.mem[(S.R15 + (120))] or 0
        -- 0x00021f04 SW
        S.mem[(S.R15 + (32))] = S.R14
        -- 0x00021f08 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00021f0c ADDI
        S.R12 = BitAnd((S.R0 + (36)), 0xFFFFFFFF)
        -- 0x00021f10 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00021f14 JAL
        S.pc = 0x2b348
        return
end
EsoDoom.AotBlockInsnCounts[0x21ee4] = 13

EsoDoom.AotBlocks[0x21f18] = function(S)
        -- 0x00021f18 LW
        S.R15 = S.mem[(S.R10 + (120))] or 0
        -- 0x00021f1c BEQ
        if S.R15 == S.R0 then S.pc = 0x2203c else S.pc = 0x21f20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21f18] = 2

EsoDoom.AotBlocks[0x21f20] = function(S)
        -- 0x00021f20 LW
        S.R14 = S.mem[(S.R10 + (104))] or 0
        -- 0x00021f24 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00021f28 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00021f2c LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x00021f30 LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x00021f34 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00021f38 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021f3c LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x00021f40 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xffffffdf)
        -- 0x00021f44 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00021f48 SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x00021f4c JAL
        S.R1 = 0x21f50
        S.pc = 0x3c0c0
        return
end
EsoDoom.AotBlockInsnCounts[0x21f20] = 12

EsoDoom.AotBlocks[0x21f50] = function(S)
        -- 0x00021f50 LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x00021f54 SW
        S.mem[(S.R8 + (32))] = S.R10
        -- 0x00021f58 LW
        S.R14 = S.mem[(S.R15 + (104))] or 0
        -- 0x00021f5c SLLI
        S.R13 = BitAnd((S.R14 * 8192), 0xFFFFFFFF)
        -- 0x00021f60 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x21ff0 else S.pc = 0x21f64 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x21f50] = 5

EsoDoom.AotBlocks[0x21f64] = function(S)
        -- 0x00021f64 LW
        S.R11 = S.mem[(S.R15 + (16))] or 0
        -- 0x00021f68 LW
        S.R13 = S.mem[(S.R8 + (16))] or 0
        -- 0x00021f6c LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x00021f70 LW
        S.R14 = S.mem[(S.R8 + (12))] or 0
        -- 0x00021f74 SUB
        S.R11 = BitAnd((S.R11 - S.R13), 0xFFFFFFFF)
        -- 0x00021f78 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00021f7c SUB
        S.R10 = BitAnd((S.R10 - S.R14), 0xFFFFFFFF)
        -- 0x00021f80 JAL
        S.R1 = 0x21f84
        S.pc = 0x28540
        return
end
EsoDoom.AotBlockInsnCounts[0x21f64] = 8

EsoDoom.AotBlocks[0x21f84] = function(S)
        -- 0x00021f84 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00021f88 LUI
        S.R13 = 0x2c0000
        -- 0x00021f8c ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00021f90 LW
        S.R15 = S.mem[(S.R15 + (92))] or 0
        -- 0x00021f94 LW
        S.R14 = S.mem[(S.R15 + (64))] or 0
        -- 0x00021f98 LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x00021f9c ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00021fa0 BLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x22020 else S.pc = 0x21fa4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x21f84] = 8

EsoDoom.AotBlocks[0x21fa4] = function(S)
        -- 0x00021fa4 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00021fa8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021fac JAL
        S.R1 = 0x21fb0
        S.pc = 0x35528
        return
end
EsoDoom.AotBlockInsnCounts[0x21fa4] = 3

EsoDoom.AotBlocks[0x21fb0] = function(S)
        -- 0x00021fb0 BEQ
        if S.R10 == S.R0 then S.pc = 0x22050 else S.pc = 0x21fb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21fb0] = 1

EsoDoom.AotBlocks[0x21fb4] = function(S)
        -- 0x00021fb4 JAL
        S.R1 = 0x21fb8
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x21fb4] = 1

EsoDoom.AotBlocks[0x21fb8] = function(S)
        -- 0x00021fb8 LUI
        S.R15 = 0x80000000
        -- 0x00021fbc ADDI
        S.R15 = BitAnd((S.R15 + (7)), 0xFFFFFFFF)
        -- 0x00021fc0 AND
        S.R10 = EsoDoom.BitAnd(S.R10, S.R15)
        -- 0x00021fc4 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x22040 else S.pc = 0x21fc8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x21fb8] = 4

EsoDoom.AotBlocks[0x21fc8] = function(S)
        -- 0x00021fc8 ADDI
        S.R13 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00021fcc ADDI
        S.R12 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021fd0 LW
        S.R10 = S.mem[(S.R8 + (120))] or 0
        -- 0x00021fd4 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021fd8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00021fdc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00021fe0 SLLI
        S.R15 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00021fe4 ADD
        S.R13 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00021fe8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00021fec JAL
        S.pc = 0x25fcc
        return
end
EsoDoom.AotBlockInsnCounts[0x21fc8] = 10

EsoDoom.AotBlocks[0x21ff0] = function(S)
        -- 0x00021ff0 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00021ff4 JAL
        S.R1 = 0x21ff8
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x21ff0] = 2

EsoDoom.AotBlocks[0x21ff8] = function(S)
        -- 0x00021ff8 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021ffc JAL
        S.R1 = 0x22000
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x21ff8] = 2

EsoDoom.AotBlocks[0x22000] = function(S)
        -- 0x00022000 LW
        S.R14 = S.mem[(S.R8 + (32))] or 0
        -- 0x00022004 SUB
        S.R10 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x00022008 SLLI
        S.R10 = BitAnd((S.R10 * 2097152), 0xFFFFFFFF)
        -- 0x0002200c LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x00022010 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x00022014 SW
        S.mem[(S.R8 + (32))] = S.R14
        -- 0x00022018 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002201c BNE
        if S.R15 ~= S.R0 then S.pc = 0x21f64 else S.pc = 0x22020 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22000] = 8

EsoDoom.AotBlocks[0x22020] = function(S)
        -- 0x00022020 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00022024 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00022028 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002202c ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00022030 ADDI
        S.R12 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x00022034 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00022038 JAL
        S.pc = 0x2b348
        return
end
EsoDoom.AotBlockInsnCounts[0x22020] = 7

EsoDoom.AotBlocks[0x2203c] = function(S)
        -- 0x0002203c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2203c] = 1

EsoDoom.AotBlocks[0x22040] = function(S)
        -- 0x00022040 ADDI
        S.R10 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x00022044 ORI
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, 0xfffffff8), 0xFFFFFFFF)
        -- 0x00022048 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0002204c JAL
        S.pc = 0x21fc8
        return
end
EsoDoom.AotBlockInsnCounts[0x22040] = 4

EsoDoom.AotBlocks[0x22050] = function(S)
        -- 0x00022050 LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x00022054 JAL
        S.pc = 0x22020
        return
end
EsoDoom.AotBlockInsnCounts[0x22050] = 2

EsoDoom.AotBlocks[0x22058] = function(S)
        -- 0x00022058 LW
        S.R15 = S.mem[(S.R10 + (120))] or 0
        -- 0x0002205c BEQ
        if S.R15 == S.R0 then S.pc = 0x22184 else S.pc = 0x22060 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22058] = 2

EsoDoom.AotBlocks[0x22060] = function(S)
        -- 0x00022060 LW
        S.R14 = S.mem[(S.R10 + (104))] or 0
        -- 0x00022064 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00022068 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002206c LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x00022070 LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x00022074 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00022078 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002207c LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x00022080 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xffffffdf)
        -- 0x00022084 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00022088 SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x0002208c JAL
        S.R1 = 0x22090
        S.pc = 0x3c0c0
        return
end
EsoDoom.AotBlockInsnCounts[0x22060] = 12

EsoDoom.AotBlocks[0x22090] = function(S)
        -- 0x00022090 LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x00022094 SW
        S.mem[(S.R8 + (32))] = S.R10
        -- 0x00022098 LW
        S.R14 = S.mem[(S.R15 + (104))] or 0
        -- 0x0002209c SLLI
        S.R13 = BitAnd((S.R14 * 8192), 0xFFFFFFFF)
        -- 0x000220a0 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x22144 else S.pc = 0x220a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x22090] = 5

EsoDoom.AotBlocks[0x220a4] = function(S)
        -- 0x000220a4 LW
        S.R11 = S.mem[(S.R15 + (16))] or 0
        -- 0x000220a8 LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x000220ac LW
        S.R14 = S.mem[(S.R8 + (12))] or 0
        -- 0x000220b0 LW
        S.R13 = S.mem[(S.R8 + (16))] or 0
        -- 0x000220b4 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000220b8 SUB
        S.R10 = BitAnd((S.R10 - S.R14), 0xFFFFFFFF)
        -- 0x000220bc SUB
        S.R11 = BitAnd((S.R11 - S.R13), 0xFFFFFFFF)
        -- 0x000220c0 JAL
        S.R1 = 0x220c4
        S.pc = 0x28540
        return
end
EsoDoom.AotBlockInsnCounts[0x220a4] = 8

EsoDoom.AotBlocks[0x220c4] = function(S)
        -- 0x000220c4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000220c8 LUI
        S.R14 = 0x2c0000
        -- 0x000220cc ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x000220d0 LW
        S.R15 = S.mem[(S.R15 + (92))] or 0
        -- 0x000220d4 LW
        S.R15 = S.mem[(S.R15 + (64))] or 0
        -- 0x000220d8 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000220dc BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x22174 else S.pc = 0x220e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x220c4] = 7

EsoDoom.AotBlocks[0x220e0] = function(S)
        -- 0x000220e0 LW
        S.R11 = S.mem[(S.R8 + (120))] or 0
        -- 0x000220e4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000220e8 JAL
        S.R1 = 0x220ec
        S.pc = 0x35528
        return
end
EsoDoom.AotBlockInsnCounts[0x220e0] = 3

EsoDoom.AotBlocks[0x220ec] = function(S)
        -- 0x000220ec BEQ
        if S.R10 == S.R0 then S.pc = 0x22174 else S.pc = 0x220f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x220ec] = 1

EsoDoom.AotBlocks[0x220f0] = function(S)
        -- 0x000220f0 JAL
        S.R1 = 0x220f4
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x220f0] = 1

EsoDoom.AotBlocks[0x220f4] = function(S)
        -- 0x000220f4 LUI
        S.R15 = 0x66666000
        -- 0x000220f8 ADDI
        S.R15 = BitAnd((S.R15 + (1639)), 0xFFFFFFFF)
        -- 0x000220fc MULH
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00022100 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x00022104 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00022108 ADDI
        S.R12 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002210c LW
        S.R10 = S.mem[(S.R8 + (120))] or 0
        -- 0x00022110 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00022114 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00022118 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002211c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00022120 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00022124 SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00022128 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0002212c SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00022130 SUB
        S.R13 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x00022134 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00022138 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0002213c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00022140 JAL
        S.pc = 0x25fcc
        return
end
EsoDoom.AotBlockInsnCounts[0x220f4] = 20

EsoDoom.AotBlocks[0x22104] = function(S)
        -- 0x00022104 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00022108 ADDI
        S.R12 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002210c LW
        S.R10 = S.mem[(S.R8 + (120))] or 0
        -- 0x00022110 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00022114 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00022118 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002211c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00022120 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00022124 SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00022128 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0002212c SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00022130 SUB
        S.R13 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x00022134 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00022138 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0002213c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00022140 JAL
        S.pc = 0x25fcc
        return
end
EsoDoom.AotBlockInsnCounts[0x22104] = 16

EsoDoom.AotBlocks[0x2210c] = function(S)
        -- 0x0002210c LW
        S.R10 = S.mem[(S.R8 + (120))] or 0
        -- 0x00022110 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00022114 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00022118 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002211c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00022120 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00022124 SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00022128 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0002212c SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00022130 SUB
        S.R13 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x00022134 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00022138 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0002213c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00022140 JAL
        S.pc = 0x25fcc
        return
end
EsoDoom.AotBlockInsnCounts[0x2210c] = 14

EsoDoom.AotBlocks[0x22144] = function(S)
        -- 0x00022144 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00022148 JAL
        S.R1 = 0x2214c
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x22144] = 2

EsoDoom.AotBlocks[0x2214c] = function(S)
        -- 0x0002214c ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00022150 JAL
        S.R1 = 0x22154
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2214c] = 2

EsoDoom.AotBlocks[0x22154] = function(S)
        -- 0x00022154 LW
        S.R14 = S.mem[(S.R8 + (32))] or 0
        -- 0x00022158 SUB
        S.R10 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x0002215c SLLI
        S.R10 = BitAnd((S.R10 * 2097152), 0xFFFFFFFF)
        -- 0x00022160 LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x00022164 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x00022168 SW
        S.mem[(S.R8 + (32))] = S.R14
        -- 0x0002216c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00022170 BNE
        if S.R15 ~= S.R0 then S.pc = 0x220a4 else S.pc = 0x22174 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22154] = 8

EsoDoom.AotBlocks[0x22174] = function(S)
        -- 0x00022174 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00022178 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002217c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00022180 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22174] = 4

EsoDoom.AotBlocks[0x22184] = function(S)
        -- 0x00022184 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22184] = 1

EsoDoom.AotBlocks[0x22188] = function(S)
        -- 0x00022188 LW
        S.R15 = S.mem[(S.R10 + (120))] or 0
        -- 0x0002218c BEQ
        if S.R15 == S.R0 then S.pc = 0x222c8 else S.pc = 0x22190 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22188] = 2

EsoDoom.AotBlocks[0x22190] = function(S)
        -- 0x00022190 LW
        S.R14 = S.mem[(S.R10 + (104))] or 0
        -- 0x00022194 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00022198 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002219c LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x000221a0 LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x000221a4 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x000221a8 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000221ac LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x000221b0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xffffffdf)
        -- 0x000221b4 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000221b8 SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x000221bc JAL
        S.R1 = 0x221c0
        S.pc = 0x3c0c0
        return
end
EsoDoom.AotBlockInsnCounts[0x22190] = 12

EsoDoom.AotBlocks[0x221c0] = function(S)
        -- 0x000221c0 LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x000221c4 SW
        S.mem[(S.R8 + (32))] = S.R10
        -- 0x000221c8 LW
        S.R14 = S.mem[(S.R15 + (104))] or 0
        -- 0x000221cc SLLI
        S.R13 = BitAnd((S.R14 * 8192), 0xFFFFFFFF)
        -- 0x000221d0 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2227c else S.pc = 0x221d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x221c0] = 5

EsoDoom.AotBlocks[0x221d4] = function(S)
        -- 0x000221d4 LW
        S.R11 = S.mem[(S.R15 + (16))] or 0
        -- 0x000221d8 LW
        S.R13 = S.mem[(S.R8 + (16))] or 0
        -- 0x000221dc LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x000221e0 LW
        S.R14 = S.mem[(S.R8 + (12))] or 0
        -- 0x000221e4 SUB
        S.R11 = BitAnd((S.R11 - S.R13), 0xFFFFFFFF)
        -- 0x000221e8 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000221ec SUB
        S.R10 = BitAnd((S.R10 - S.R14), 0xFFFFFFFF)
        -- 0x000221f0 JAL
        S.R1 = 0x221f4
        S.pc = 0x28540
        return
end
EsoDoom.AotBlockInsnCounts[0x221d4] = 8

EsoDoom.AotBlocks[0x221f4] = function(S)
        -- 0x000221f4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000221f8 LUI
        S.R13 = 0x2c0000
        -- 0x000221fc ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00022200 LW
        S.R15 = S.mem[(S.R15 + (92))] or 0
        -- 0x00022204 LW
        S.R14 = S.mem[(S.R15 + (64))] or 0
        -- 0x00022208 LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x0002220c ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00022210 BLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x222ac else S.pc = 0x22214 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x221f4] = 8

EsoDoom.AotBlocks[0x22214] = function(S)
        -- 0x00022214 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00022218 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002221c JAL
        S.R1 = 0x22220
        S.pc = 0x35528
        return
end
EsoDoom.AotBlockInsnCounts[0x22214] = 3

EsoDoom.AotBlocks[0x22220] = function(S)
        -- 0x00022220 BEQ
        if S.R10 == S.R0 then S.pc = 0x222cc else S.pc = 0x22224 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22220] = 1

EsoDoom.AotBlocks[0x22224] = function(S)
        -- 0x00022224 JAL
        S.R1 = 0x22228
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x22224] = 1

EsoDoom.AotBlocks[0x22228] = function(S)
        -- 0x00022228 LUI
        S.R14 = 0x2aaab000
        -- 0x0002222c ADDI
        S.R14 = BitAnd((S.R14 + (-1365)), 0xFFFFFFFF)
        -- 0x00022230 MULH
        do local a = S.R10; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R14 = math.floor(p / 0x100000000) end
        -- 0x00022234 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x00022238 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002223c ADDI
        S.R12 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00022240 LW
        S.R10 = S.mem[(S.R8 + (120))] or 0
        -- 0x00022244 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00022248 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002224c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00022250 SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x00022254 SLLI
        S.R13 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00022258 ADD
        S.R14 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0002225c SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00022260 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00022264 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00022268 SLLI
        S.R13 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002226c ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00022270 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00022274 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00022278 JAL
        S.pc = 0x25fcc
        return
end
EsoDoom.AotBlockInsnCounts[0x22228] = 21

EsoDoom.AotBlocks[0x2227c] = function(S)
        -- 0x0002227c SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00022280 JAL
        S.R1 = 0x22284
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2227c] = 2

EsoDoom.AotBlocks[0x22284] = function(S)
        -- 0x00022284 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00022288 JAL
        S.R1 = 0x2228c
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x22284] = 2

EsoDoom.AotBlocks[0x2228c] = function(S)
        -- 0x0002228c LW
        S.R14 = S.mem[(S.R8 + (32))] or 0
        -- 0x00022290 SUB
        S.R10 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x00022294 SLLI
        S.R10 = BitAnd((S.R10 * 2097152), 0xFFFFFFFF)
        -- 0x00022298 LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x0002229c ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x000222a0 SW
        S.mem[(S.R8 + (32))] = S.R14
        -- 0x000222a4 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000222a8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x221d4 else S.pc = 0x222ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x2228c] = 8

EsoDoom.AotBlocks[0x222ac] = function(S)
        -- 0x000222ac ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000222b0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000222b4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000222b8 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000222bc ADDI
        S.R12 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x000222c0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000222c4 JAL
        S.pc = 0x2b348
        return
end
EsoDoom.AotBlockInsnCounts[0x222ac] = 7

EsoDoom.AotBlocks[0x222c8] = function(S)
        -- 0x000222c8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x222c8] = 1

EsoDoom.AotBlocks[0x222cc] = function(S)
        -- 0x000222cc LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x000222d0 JAL
        S.pc = 0x222ac
        return
end
EsoDoom.AotBlockInsnCounts[0x222cc] = 2

EsoDoom.AotBlocks[0x222d4] = function(S)
        -- 0x000222d4 LW
        S.R14 = S.mem[(S.R10 + (120))] or 0
        -- 0x000222d8 BEQ
        if S.R14 == S.R0 then S.pc = 0x22338 else S.pc = 0x222dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x222d4] = 2

EsoDoom.AotBlocks[0x222dc] = function(S)
        -- 0x000222dc LW
        S.R16 = S.mem[(S.R10 + (104))] or 0
        -- 0x000222e0 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000222e4 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000222e8 LW
        S.R13 = S.mem[(S.R14 + (16))] or 0
        -- 0x000222ec LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x000222f0 LW
        S.R12 = S.mem[(S.R14 + (12))] or 0
        -- 0x000222f4 LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x000222f8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R16, 0xffffffdf)
        -- 0x000222fc SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00022300 SW
        S.mem[(S.R15 + (104))] = S.R14
        -- 0x00022304 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00022308 JAL
        S.R1 = 0x2230c
        S.pc = 0x3c0c0
        return
end
EsoDoom.AotBlockInsnCounts[0x222dc] = 12

EsoDoom.AotBlocks[0x2230c] = function(S)
        -- 0x0002230c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00022310 LW
        S.R11 = S.mem[(S.R15 + (120))] or 0
        -- 0x00022314 SW
        S.mem[(S.R15 + (32))] = S.R10
        -- 0x00022318 LW
        S.R14 = S.mem[(S.R11 + (104))] or 0
        -- 0x0002231c SLLI
        S.R13 = BitAnd((S.R14 * 8192), 0xFFFFFFFF)
        -- 0x00022320 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2233c else S.pc = 0x22324 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2230c] = 6

EsoDoom.AotBlocks[0x22324] = function(S)
        -- 0x00022324 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00022328 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002232c ADDI
        S.R12 = BitAnd((S.R0 + (33)), 0xFFFFFFFF)
        -- 0x00022330 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00022334 JAL
        S.pc = 0x2b348
        return
end
EsoDoom.AotBlockInsnCounts[0x22324] = 5

EsoDoom.AotBlocks[0x22338] = function(S)
        -- 0x00022338 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22338] = 1

EsoDoom.AotBlocks[0x2233c] = function(S)
        -- 0x0002233c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00022340 JAL
        S.R1 = 0x22344
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2233c] = 2

EsoDoom.AotBlocks[0x22344] = function(S)
        -- 0x00022344 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00022348 JAL
        S.R1 = 0x2234c
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x22344] = 2

EsoDoom.AotBlocks[0x2234c] = function(S)
        -- 0x0002234c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00022350 SUB
        S.R10 = BitAnd((S.R8 - S.R10), 0xFFFFFFFF)
        -- 0x00022354 SLLI
        S.R10 = BitAnd((S.R10 * 2097152), 0xFFFFFFFF)
        -- 0x00022358 LW
        S.R14 = S.mem[(S.R15 + (32))] or 0
        -- 0x0002235c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00022360 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00022364 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x00022368 LW
        S.R11 = S.mem[(S.R15 + (120))] or 0
        -- 0x0002236c SW
        S.mem[(S.R15 + (32))] = S.R14
        -- 0x00022370 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00022374 ADDI
        S.R12 = BitAnd((S.R0 + (33)), 0xFFFFFFFF)
        -- 0x00022378 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002237c JAL
        S.pc = 0x2b348
        return
end
EsoDoom.AotBlockInsnCounts[0x2234c] = 13

EsoDoom.AotBlocks[0x22380] = function(S)
        -- 0x00022380 LW
        S.R15 = S.mem[(S.R10 + (120))] or 0
        -- 0x00022384 BEQ
        if S.R15 == S.R0 then S.pc = 0x22440 else S.pc = 0x22388 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22380] = 2

EsoDoom.AotBlocks[0x22388] = function(S)
        -- 0x00022388 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002238c LW
        S.R14 = S.mem[(S.R12 + (12))] or 0
        -- 0x00022390 LW
        S.R11 = S.mem[(S.R15 + (16))] or 0
        -- 0x00022394 LW
        S.R13 = S.mem[(S.R10 + (16))] or 0
        -- 0x00022398 LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002239c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000223a0 SUB
        S.R11 = BitAnd((S.R11 - S.R13), 0xFFFFFFFF)
        -- 0x000223a4 SUB
        S.R10 = BitAnd((S.R10 - S.R14), 0xFFFFFFFF)
        -- 0x000223a8 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000223ac SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x000223b0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000223b4 JAL
        S.R1 = 0x223b8
        S.pc = 0x28540
        return
end
EsoDoom.AotBlockInsnCounts[0x22388] = 12

EsoDoom.AotBlocks[0x223b8] = function(S)
        -- 0x000223b8 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000223bc LUI
        S.R14 = 0x2c0000
        -- 0x000223c0 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x000223c4 LW
        S.R15 = S.mem[(S.R15 + (92))] or 0
        -- 0x000223c8 LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x000223cc LW
        S.R15 = S.mem[(S.R15 + (64))] or 0
        -- 0x000223d0 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000223d4 BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x223f0 else S.pc = 0x223d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x223b8] = 8

EsoDoom.AotBlocks[0x223d8] = function(S)
        -- 0x000223d8 LW
        S.R11 = S.mem[(S.R12 + (120))] or 0
        -- 0x000223dc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000223e0 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000223e4 ADDI
        S.R12 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x000223e8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000223ec JAL
        S.pc = 0x2b348
        return
end
EsoDoom.AotBlockInsnCounts[0x223d8] = 6

EsoDoom.AotBlocks[0x223f0] = function(S)
        -- 0x000223f0 LW
        S.R11 = S.mem[(S.R12 + (120))] or 0
        -- 0x000223f4 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000223f8 JAL
        S.R1 = 0x223fc
        S.pc = 0x35528
        return
end
EsoDoom.AotBlockInsnCounts[0x223f0] = 3

EsoDoom.AotBlocks[0x223fc] = function(S)
        -- 0x000223fc LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x00022400 BEQ
        if S.R10 == S.R0 then S.pc = 0x223d8 else S.pc = 0x22404 end
        return
end
EsoDoom.AotBlockInsnCounts[0x223fc] = 2

EsoDoom.AotBlocks[0x22404] = function(S)
        -- 0x00022404 JAL
        S.R1 = 0x22408
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x22404] = 1

EsoDoom.AotBlocks[0x22408] = function(S)
        -- 0x00022408 LUI
        S.R15 = 0x80000000
        -- 0x0002240c ADDI
        S.R15 = BitAnd((S.R15 + (7)), 0xFFFFFFFF)
        -- 0x00022410 AND
        S.R10 = EsoDoom.BitAnd(S.R10, S.R15)
        -- 0x00022414 LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x00022418 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x22444 else S.pc = 0x2241c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x22408] = 5

EsoDoom.AotBlocks[0x22410] = function(S)
        -- 0x00022410 AND
        S.R10 = EsoDoom.BitAnd(S.R10, S.R15)
        -- 0x00022414 LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x00022418 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x22444 else S.pc = 0x2241c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x22410] = 3

EsoDoom.AotBlocks[0x2241c] = function(S)
        -- 0x0002241c ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00022420 SLLI
        S.R13 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x00022424 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00022428 ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0002242c LW
        S.R10 = S.mem[(S.R12 + (120))] or 0
        -- 0x00022430 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00022434 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00022438 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002243c JAL
        S.pc = 0x25fcc
        return
end
EsoDoom.AotBlockInsnCounts[0x2241c] = 9

EsoDoom.AotBlocks[0x22440] = function(S)
        -- 0x00022440 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22440] = 1

EsoDoom.AotBlocks[0x22444] = function(S)
        -- 0x00022444 ADDI
        S.R10 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x00022448 ORI
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, 0xfffffff8), 0xFFFFFFFF)
        -- 0x0002244c ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00022450 JAL
        S.pc = 0x2241c
        return
end
EsoDoom.AotBlockInsnCounts[0x22444] = 4

EsoDoom.AotBlocks[0x22454] = function(S)
        -- 0x00022454 LW
        S.R15 = S.mem[(S.R10 + (120))] or 0
        -- 0x00022458 BEQ
        if S.R15 == S.R0 then S.pc = 0x22504 else S.pc = 0x2245c end
        return
end
EsoDoom.AotBlockInsnCounts[0x22454] = 2

EsoDoom.AotBlocks[0x2245c] = function(S)
        -- 0x0002245c LW
        S.R14 = S.mem[(S.R10 + (104))] or 0
        -- 0x00022460 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00022464 LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x00022468 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002246c LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x00022470 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00022474 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00022478 LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x0002247c ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xffffffdf)
        -- 0x00022480 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00022484 SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x00022488 JAL
        S.R1 = 0x2248c
        S.pc = 0x3c0c0
        return
end
EsoDoom.AotBlockInsnCounts[0x2245c] = 12

EsoDoom.AotBlocks[0x2248c] = function(S)
        -- 0x0002248c LW
        S.R11 = S.mem[(S.R8 + (120))] or 0
        -- 0x00022490 SW
        S.mem[(S.R8 + (32))] = S.R10
        -- 0x00022494 LW
        S.R15 = S.mem[(S.R11 + (104))] or 0
        -- 0x00022498 SLLI
        S.R14 = BitAnd((S.R15 * 8192), 0xFFFFFFFF)
        -- 0x0002249c BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x22508 else S.pc = 0x224a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2248c] = 5

EsoDoom.AotBlocks[0x224a0] = function(S)
        -- 0x000224a0 LW
        S.R15 = S.mem[(S.R8 + (20))] or 0
        -- 0x000224a4 LUI
        S.R16 = 0x100000
        -- 0x000224a8 ADDI
        S.R12 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x000224ac ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x000224b0 SW
        S.mem[(S.R8 + (20))] = S.R15
        -- 0x000224b4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000224b8 JAL
        S.R1 = 0x224bc
        S.pc = 0x2b348
        return
end
EsoDoom.AotBlockInsnCounts[0x224a0] = 7

EsoDoom.AotBlocks[0x224bc] = function(S)
        -- 0x000224bc LW
        S.R13 = S.mem[(S.R8 + (20))] or 0
        -- 0x000224c0 LW
        S.R14 = S.mem[(S.R10 + (12))] or 0
        -- 0x000224c4 LW
        S.R15 = S.mem[(S.R10 + (16))] or 0
        -- 0x000224c8 LW
        S.R17 = S.mem[(S.R10 + (72))] or 0
        -- 0x000224cc LW
        S.R11 = S.mem[(S.R10 + (76))] or 0
        -- 0x000224d0 LUI
        S.R16 = 0x100000
        -- 0x000224d4 LW
        S.R12 = S.mem[(S.R8 + (120))] or 0
        -- 0x000224d8 SUB
        S.R13 = BitAnd((S.R13 - S.R16), 0xFFFFFFFF)
        -- 0x000224dc SW
        S.mem[(S.R8 + (20))] = S.R13
        -- 0x000224e0 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000224e4 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000224e8 ADD
        S.R14 = BitAnd((S.R14 + S.R17), 0xFFFFFFFF)
        -- 0x000224ec ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x000224f0 SW
        S.mem[(S.R10 + (152))] = S.R12
        -- 0x000224f4 SW
        S.mem[(S.R10 + (12))] = S.R14
        -- 0x000224f8 SW
        S.mem[(S.R10 + (16))] = S.R15
        -- 0x000224fc ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00022500 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x224bc] = 18

EsoDoom.AotBlocks[0x22504] = function(S)
        -- 0x00022504 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22504] = 1

EsoDoom.AotBlocks[0x22508] = function(S)
        -- 0x00022508 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x0002250c JAL
        S.R1 = 0x22510
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x22508] = 2

EsoDoom.AotBlocks[0x22510] = function(S)
        -- 0x00022510 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00022514 JAL
        S.R1 = 0x22518
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x22510] = 2

EsoDoom.AotBlocks[0x22518] = function(S)
        -- 0x00022518 LW
        S.R15 = S.mem[(S.R8 + (32))] or 0
        -- 0x0002251c SUB
        S.R10 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x00022520 SLLI
        S.R10 = BitAnd((S.R10 * 2097152), 0xFFFFFFFF)
        -- 0x00022524 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00022528 LW
        S.R11 = S.mem[(S.R8 + (120))] or 0
        -- 0x0002252c LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00022530 SW
        S.mem[(S.R8 + (32))] = S.R15
        -- 0x00022534 JAL
        S.pc = 0x224a0
        return
end
EsoDoom.AotBlockInsnCounts[0x22518] = 8

EsoDoom.AotBlocks[0x22538] = function(S)
        -- 0x00022538 LW
        S.R15 = S.mem[(S.R3 + (-1104))] or 0
        -- 0x0002253c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x3)
        -- 0x00022540 BEQ
        if S.R15 == S.R0 then S.pc = 0x22548 else S.pc = 0x22544 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22538] = 3

EsoDoom.AotBlocks[0x22544] = function(S)
        -- 0x00022544 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22544] = 1

EsoDoom.AotBlocks[0x22548] = function(S)
        -- 0x00022548 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0002254c LW
        S.R12 = S.mem[(S.R10 + (20))] or 0
        -- 0x00022550 LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x00022554 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00022558 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002255c LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x00022560 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00022564 JAL
        S.R1 = 0x22568
        S.pc = 0x2b064
        return
end
EsoDoom.AotBlockInsnCounts[0x22548] = 8

EsoDoom.AotBlocks[0x22568] = function(S)
        -- 0x00022568 LW
        S.R14 = S.mem[(S.R8 + (76))] or 0
        -- 0x0002256c LW
        S.R15 = S.mem[(S.R8 + (72))] or 0
        -- 0x00022570 LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x00022574 LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x00022578 LW
        S.R12 = S.mem[(S.R8 + (20))] or 0
        -- 0x0002257c SUB
        S.R11 = BitAnd((S.R11 - S.R14), 0xFFFFFFFF)
        -- 0x00022580 SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x00022584 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00022588 JAL
        S.R1 = 0x2258c
        S.pc = 0x29954
        return
end
EsoDoom.AotBlockInsnCounts[0x22568] = 9

EsoDoom.AotBlocks[0x2258c] = function(S)
        -- 0x0002258c LUI
        S.R15 = 0x10000
        -- 0x00022590 SW
        S.mem[(S.R10 + (80))] = S.R15
        -- 0x00022594 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00022598 JAL
        S.R1 = 0x2259c
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2258c] = 4

EsoDoom.AotBlocks[0x2259c] = function(S)
        -- 0x0002259c LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x000225a0 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0x3)
        -- 0x000225a4 LW
        S.R15 = S.mem[(S.R14 + (96))] or 0
        -- 0x000225a8 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x000225ac BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x225b4 else S.pc = 0x225b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2259c] = 5

EsoDoom.AotBlocks[0x225b0] = function(S)
        -- 0x000225b0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000225b4 SW
        S.mem[(S.R14 + (96))] = S.R15
        -- 0x000225b8 LW
        S.R14 = S.mem[(S.R8 + (152))] or 0
        -- 0x000225bc BEQ
        if S.R14 == S.R0 then S.pc = 0x226c0 else S.pc = 0x225c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x225b0] = 4

EsoDoom.AotBlocks[0x225b4] = function(S)
        -- 0x000225b4 SW
        S.mem[(S.R14 + (96))] = S.R15
        -- 0x000225b8 LW
        S.R14 = S.mem[(S.R8 + (152))] or 0
        -- 0x000225bc BEQ
        if S.R14 == S.R0 then S.pc = 0x226c0 else S.pc = 0x225c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x225b4] = 3

EsoDoom.AotBlocks[0x225c0] = function(S)
        -- 0x000225c0 LW
        S.R15 = S.mem[(S.R14 + (108))] or 0
        -- 0x000225c4 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x226c0 else S.pc = 0x225c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x225c0] = 2

EsoDoom.AotBlocks[0x225c8] = function(S)
        -- 0x000225c8 LW
        S.R13 = S.mem[(S.R14 + (16))] or 0
        -- 0x000225cc LW
        S.R12 = S.mem[(S.R14 + (12))] or 0
        -- 0x000225d0 LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x000225d4 LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x000225d8 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x000225dc JAL
        S.R1 = 0x225e0
        S.pc = 0x3c0c0
        return
end
EsoDoom.AotBlockInsnCounts[0x225c8] = 6

EsoDoom.AotBlocks[0x225e0] = function(S)
        -- 0x000225e0 LW
        S.R15 = S.mem[(S.R8 + (32))] or 0
        -- 0x000225e4 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x000225e8 BEQ
        if S.R15 == S.R10 then S.pc = 0x2260c else S.pc = 0x225ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x225e0] = 3

EsoDoom.AotBlocks[0x225ec] = function(S)
        -- 0x000225ec SUB
        S.R13 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x000225f0 LUI
        S.R12 = 0x80000000
        -- 0x000225f4 LW
        S.R11 = S.mem[(S.R3 + (-1392))] or 0
        -- 0x000225f8 BGEU
        if S.R12 >= S.R13 then S.pc = 0x226f4 else S.pc = 0x225fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x225ec] = 4

EsoDoom.AotBlocks[0x225fc] = function(S)
        -- 0x000225fc SUB
        S.R13 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x00022600 ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x00022604 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2270c else S.pc = 0x22608 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x225fc] = 3

EsoDoom.AotBlocks[0x22608] = function(S)
        -- 0x00022608 SW
        S.mem[(S.R8 + (32))] = S.R10
        -- 0x0002260c LW
        S.R13 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x00022610 LW
        S.R12 = S.mem[(S.R8 + (92))] or 0
        -- 0x00022614 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 19), 0xFFFFFFFF)
        -- 0x00022618 SLLI
        S.R15 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0002261c ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00022620 LW
        S.R11 = S.mem[(S.R13 + (0))] or 0
        -- 0x00022624 LW
        S.R10 = S.mem[(S.R12 + (60))] or 0
        -- 0x00022628 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0002262c SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00022630 JAL
        S.R1 = 0x22634
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x22608] = 11

EsoDoom.AotBlocks[0x2260c] = function(S)
        -- 0x0002260c LW
        S.R13 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x00022610 LW
        S.R12 = S.mem[(S.R8 + (92))] or 0
        -- 0x00022614 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 19), 0xFFFFFFFF)
        -- 0x00022618 SLLI
        S.R15 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0002261c ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00022620 LW
        S.R11 = S.mem[(S.R13 + (0))] or 0
        -- 0x00022624 LW
        S.R10 = S.mem[(S.R12 + (60))] or 0
        -- 0x00022628 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0002262c SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00022630 JAL
        S.R1 = 0x22634
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x2260c] = 10

EsoDoom.AotBlocks[0x22634] = function(S)
        -- 0x00022634 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00022638 LW
        S.R12 = S.mem[(S.R8 + (92))] or 0
        -- 0x0002263c LUI
        S.R13 = 0x6e000
        -- 0x00022640 ADDI
        S.R13 = BitAnd((S.R13 + (-1292)), 0xFFFFFFFF)
        -- 0x00022644 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00022648 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002264c SW
        S.mem[(S.R8 + (72))] = S.R10
        -- 0x00022650 LW
        S.R10 = S.mem[(S.R12 + (60))] or 0
        -- 0x00022654 JAL
        S.R1 = 0x22658
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x22634] = 9

EsoDoom.AotBlocks[0x22658] = function(S)
        -- 0x00022658 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002265c LW
        S.R13 = S.mem[(S.R8 + (16))] or 0
        -- 0x00022660 LW
        S.R15 = S.mem[(S.R8 + (12))] or 0
        -- 0x00022664 LW
        S.R11 = S.mem[(S.R14 + (16))] or 0
        -- 0x00022668 SW
        S.mem[(S.R8 + (76))] = S.R10
        -- 0x0002266c LW
        S.R10 = S.mem[(S.R14 + (12))] or 0
        -- 0x00022670 SUB
        S.R11 = BitAnd((S.R11 - S.R13), 0xFFFFFFFF)
        -- 0x00022674 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00022678 SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x0002267c JAL
        S.R1 = 0x22680
        S.pc = 0x28540
        return
end
EsoDoom.AotBlockInsnCounts[0x22658] = 10

EsoDoom.AotBlocks[0x22680] = function(S)
        -- 0x00022680 LW
        S.R13 = S.mem[(S.R8 + (92))] or 0
        -- 0x00022684 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00022688 LUI
        S.R12 = 0x280000
        -- 0x0002268c LW
        S.R13 = S.mem[(S.R13 + (60))] or 0
        -- 0x00022690 LW
        S.R15 = S.mem[(S.R14 + (20))] or 0
        -- 0x00022694 LW
        S.R14 = S.mem[(S.R8 + (20))] or 0
        -- 0x00022698 DIV
        do local a = S.R10; local b = S.R13; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R10 = r end
        -- 0x0002269c ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x000226a0 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x000226a4 LW
        S.R14 = S.mem[(S.R8 + (80))] or 0
        -- 0x000226a8 BGE
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x226ec else S.pc = 0x226ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x22680] = 11

EsoDoom.AotBlocks[0x226ac] = function(S)
        -- 0x000226ac DIV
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
        -- 0x000226b0 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x226d0 else S.pc = 0x226b4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x226ac] = 2

EsoDoom.AotBlocks[0x226b4] = function(S)
        -- 0x000226b4 LUI
        S.R15 = 0xffffe000
        -- 0x000226b8 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000226bc SW
        S.mem[(S.R8 + (80))] = S.R14
        -- 0x000226c0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000226c4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000226c8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000226cc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x226b4] = 7

EsoDoom.AotBlocks[0x226c0] = function(S)
        -- 0x000226c0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000226c4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000226c8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000226cc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x226c0] = 4

EsoDoom.AotBlocks[0x226d0] = function(S)
        -- 0x000226d0 LUI
        S.R15 = 0x2000
        -- 0x000226d4 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000226d8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000226dc SW
        S.mem[(S.R8 + (80))] = S.R14
        -- 0x000226e0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000226e4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000226e8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x226d0] = 7

EsoDoom.AotBlocks[0x226ec] = function(S)
        -- 0x000226ec ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000226f0 JAL
        S.pc = 0x226ac
        return
end
EsoDoom.AotBlockInsnCounts[0x226ec] = 2

EsoDoom.AotBlocks[0x226f4] = function(S)
        -- 0x000226f4 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x000226f8 SUB
        S.R13 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x000226fc BLTU
        if S.R12 < S.R13 then S.pc = 0x22608 else S.pc = 0x22700 end
        return
end
EsoDoom.AotBlockInsnCounts[0x226f4] = 3

EsoDoom.AotBlocks[0x22700] = function(S)
        -- 0x00022700 SW
        S.mem[(S.R8 + (32))] = S.R15
        -- 0x00022704 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00022708 JAL
        S.pc = 0x2260c
        return
end
EsoDoom.AotBlockInsnCounts[0x22700] = 3

EsoDoom.AotBlocks[0x2270c] = function(S)
        -- 0x0002270c SUB
        S.R10 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x00022710 SW
        S.mem[(S.R8 + (32))] = S.R10
        -- 0x00022714 JAL
        S.pc = 0x2260c
        return
end
EsoDoom.AotBlockInsnCounts[0x2270c] = 3

EsoDoom.AotBlocks[0x22718] = function(S)
        -- 0x00022718 LW
        S.R14 = S.mem[(S.R10 + (120))] or 0
        -- 0x0002271c BEQ
        if S.R14 == S.R0 then S.pc = 0x22774 else S.pc = 0x22720 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22718] = 2

EsoDoom.AotBlocks[0x22720] = function(S)
        -- 0x00022720 LW
        S.R16 = S.mem[(S.R10 + (104))] or 0
        -- 0x00022724 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00022728 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002272c LW
        S.R13 = S.mem[(S.R14 + (16))] or 0
        -- 0x00022730 LW
        S.R12 = S.mem[(S.R14 + (12))] or 0
        -- 0x00022734 LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x00022738 LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x0002273c ANDI
        S.R14 = EsoDoom.BitAnd(S.R16, 0xffffffdf)
        -- 0x00022740 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00022744 SW
        S.mem[(S.R15 + (104))] = S.R14
        -- 0x00022748 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0002274c JAL
        S.R1 = 0x22750
        S.pc = 0x3c0c0
        return
end
EsoDoom.AotBlockInsnCounts[0x22720] = 12

EsoDoom.AotBlocks[0x22750] = function(S)
        -- 0x00022750 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00022754 LW
        S.R14 = S.mem[(S.R15 + (120))] or 0
        -- 0x00022758 SW
        S.mem[(S.R15 + (32))] = S.R10
        -- 0x0002275c LW
        S.R14 = S.mem[(S.R14 + (104))] or 0
        -- 0x00022760 SLLI
        S.R13 = BitAnd((S.R14 * 8192), 0xFFFFFFFF)
        -- 0x00022764 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x22778 else S.pc = 0x22768 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x22750] = 6

EsoDoom.AotBlocks[0x22768] = function(S)
        -- 0x00022768 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002276c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00022770 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22768] = 3

EsoDoom.AotBlocks[0x22774] = function(S)
        -- 0x00022774 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22774] = 1

EsoDoom.AotBlocks[0x22778] = function(S)
        -- 0x00022778 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0002277c JAL
        S.R1 = 0x22780
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x22778] = 2

EsoDoom.AotBlocks[0x22780] = function(S)
        -- 0x00022780 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00022784 JAL
        S.R1 = 0x22788
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x22780] = 2

EsoDoom.AotBlocks[0x22788] = function(S)
        -- 0x00022788 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002278c SUB
        S.R10 = BitAnd((S.R8 - S.R10), 0xFFFFFFFF)
        -- 0x00022790 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00022794 LW
        S.R14 = S.mem[(S.R15 + (32))] or 0
        -- 0x00022798 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002279c SLLI
        S.R10 = BitAnd((S.R10 * 2097152), 0xFFFFFFFF)
        -- 0x000227a0 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x000227a4 SW
        S.mem[(S.R15 + (32))] = S.R14
        -- 0x000227a8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000227ac JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22788] = 10

EsoDoom.AotBlocks[0x227b0] = function(S)
        -- 0x000227b0 LW
        S.R15 = S.mem[(S.R10 + (120))] or 0
        -- 0x000227b4 BEQ
        if S.R15 == S.R0 then S.pc = 0x228e4 else S.pc = 0x227b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x227b0] = 2

EsoDoom.AotBlocks[0x227b8] = function(S)
        -- 0x000227b8 LW
        S.R14 = S.mem[(S.R10 + (104))] or 0
        -- 0x000227bc ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000227c0 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x000227c4 LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x000227c8 LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x000227cc SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x000227d0 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000227d4 LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x000227d8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xffffffdf)
        -- 0x000227dc SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000227e0 SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x000227e4 JAL
        S.R1 = 0x227e8
        S.pc = 0x3c0c0
        return
end
EsoDoom.AotBlockInsnCounts[0x227b8] = 12

EsoDoom.AotBlocks[0x227e8] = function(S)
        -- 0x000227e8 LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x000227ec SW
        S.mem[(S.R8 + (32))] = S.R10
        -- 0x000227f0 LW
        S.R14 = S.mem[(S.R15 + (104))] or 0
        -- 0x000227f4 SLLI
        S.R13 = BitAnd((S.R14 * 8192), 0xFFFFFFFF)
        -- 0x000227f8 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x228a4 else S.pc = 0x227fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x227e8] = 5

EsoDoom.AotBlocks[0x227fc] = function(S)
        -- 0x000227fc LW
        S.R11 = S.mem[(S.R15 + (16))] or 0
        -- 0x00022800 LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x00022804 LW
        S.R14 = S.mem[(S.R8 + (12))] or 0
        -- 0x00022808 LW
        S.R13 = S.mem[(S.R8 + (16))] or 0
        -- 0x0002280c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00022810 SUB
        S.R10 = BitAnd((S.R10 - S.R14), 0xFFFFFFFF)
        -- 0x00022814 SUB
        S.R11 = BitAnd((S.R11 - S.R13), 0xFFFFFFFF)
        -- 0x00022818 JAL
        S.R1 = 0x2281c
        S.pc = 0x28540
        return
end
EsoDoom.AotBlockInsnCounts[0x227fc] = 8

EsoDoom.AotBlocks[0x2281c] = function(S)
        -- 0x0002281c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00022820 LUI
        S.R14 = 0x2c0000
        -- 0x00022824 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00022828 LW
        S.R15 = S.mem[(S.R15 + (92))] or 0
        -- 0x0002282c LW
        S.R15 = S.mem[(S.R15 + (64))] or 0
        -- 0x00022830 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00022834 BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x228d4 else S.pc = 0x22838 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2281c] = 7

EsoDoom.AotBlocks[0x22838] = function(S)
        -- 0x00022838 LW
        S.R11 = S.mem[(S.R8 + (120))] or 0
        -- 0x0002283c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00022840 JAL
        S.R1 = 0x22844
        S.pc = 0x35528
        return
end
EsoDoom.AotBlockInsnCounts[0x22838] = 3

EsoDoom.AotBlocks[0x22844] = function(S)
        -- 0x00022844 BEQ
        if S.R10 == S.R0 then S.pc = 0x228d4 else S.pc = 0x22848 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22844] = 1

EsoDoom.AotBlocks[0x22848] = function(S)
        -- 0x00022848 JAL
        S.R1 = 0x2284c
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x22848] = 1

EsoDoom.AotBlocks[0x2284c] = function(S)
        -- 0x0002284c LUI
        S.R15 = 0x66666000
        -- 0x00022850 ADDI
        S.R15 = BitAnd((S.R15 + (1639)), 0xFFFFFFFF)
        -- 0x00022854 MULH
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00022858 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x0002285c ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00022860 ADDI
        S.R12 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00022864 LW
        S.R10 = S.mem[(S.R8 + (120))] or 0
        -- 0x00022868 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002286c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00022870 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00022874 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00022878 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x0002287c SLLI
        S.R13 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00022880 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00022884 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00022888 SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x0002288c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00022890 SLLI
        S.R13 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00022894 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00022898 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0002289c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000228a0 JAL
        S.pc = 0x25fcc
        return
end
EsoDoom.AotBlockInsnCounts[0x2284c] = 22

EsoDoom.AotBlocks[0x228a4] = function(S)
        -- 0x000228a4 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x000228a8 JAL
        S.R1 = 0x228ac
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x228a4] = 2

EsoDoom.AotBlocks[0x228ac] = function(S)
        -- 0x000228ac ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000228b0 JAL
        S.R1 = 0x228b4
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x228ac] = 2

EsoDoom.AotBlocks[0x228b4] = function(S)
        -- 0x000228b4 LW
        S.R14 = S.mem[(S.R8 + (32))] or 0
        -- 0x000228b8 SUB
        S.R10 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x000228bc SLLI
        S.R10 = BitAnd((S.R10 * 2097152), 0xFFFFFFFF)
        -- 0x000228c0 LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x000228c4 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x000228c8 SW
        S.mem[(S.R8 + (32))] = S.R14
        -- 0x000228cc LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000228d0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x227fc else S.pc = 0x228d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x228b4] = 8

EsoDoom.AotBlocks[0x228d4] = function(S)
        -- 0x000228d4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000228d8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000228dc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000228e0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x228d4] = 4

EsoDoom.AotBlocks[0x228e4] = function(S)
        -- 0x000228e4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x228e4] = 1

EsoDoom.AotBlocks[0x228e8] = function(S)
        -- 0x000228e8 LW
        S.R15 = S.mem[(S.R10 + (112))] or 0
        -- 0x000228ec ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000228f0 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x000228f4 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000228f8 ADDI
        S.R14 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000228fc ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00022900 BEQ
        if S.R15 == S.R14 then S.pc = 0x22aa8 else S.pc = 0x22904 end
        return
end
EsoDoom.AotBlockInsnCounts[0x228e8] = 7

EsoDoom.AotBlocks[0x22904] = function(S)
        -- 0x00022904 LW
        S.R12 = S.mem[(S.R10 + (92))] or 0
        -- 0x00022908 LUI
        S.R13 = 0x490000
        -- 0x0002290c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00022910 ADDI
        S.R13 = BitAnd((S.R13 + (-672)), 0xFFFFFFFF)
        -- 0x00022914 LUI
        S.R14 = 0x490000
        -- 0x00022918 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0002291c ADDI
        S.R14 = BitAnd((S.R14 + (-704)), 0xFFFFFFFF)
        -- 0x00022920 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00022924 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00022928 LW
        S.R15 = S.mem[(S.R12 + (60))] or 0
        -- 0x0002292c LW
        S.R6 = S.mem[(S.R14 + (0))] or 0
        -- 0x00022930 LW
        S.R17 = S.mem[(S.R10 + (12))] or 0
        -- 0x00022934 MUL
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00022938 LW
        S.R14 = S.mem[(S.R3 + (-248))] or 0
        -- 0x0002293c LW
        S.R10 = S.mem[(S.R10 + (16))] or 0
        -- 0x00022940 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00022944 LUI
        S.R12 = 0x400000
        -- 0x00022948 LUI
        S.R18 = 0xffc00000
        -- 0x0002294c MUL
        do local a = S.R15; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00022950 ADD
        S.R13 = BitAnd((S.R13 + S.R17), 0xFFFFFFFF)
        -- 0x00022954 SUB
        S.R14 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x00022958 ADD
        S.R18 = BitAnd((S.R14 + S.R18), 0xFFFFFFFF)
        -- 0x0002295c ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00022960 SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x00022964 SW
        S.mem[(S.R3 + (-456))] = S.R20
        -- 0x00022968 SRAI
        S.R21 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 23), 0xFFFFFFFF)
        -- 0x0002296c SW
        S.mem[(S.R3 + (-460))] = S.R13
        -- 0x00022970 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00022974 SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 23), 0xFFFFFFFF)
        -- 0x00022978 SW
        S.mem[(S.R3 + (-464))] = S.R15
        -- 0x0002297c LW
        S.R14 = S.mem[(S.R3 + (-252))] or 0
        -- 0x00022980 BLT
        do local a = S.R21; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x22ae0 else S.pc = 0x22984 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x22904] = 32

EsoDoom.AotBlocks[0x22984] = function(S)
        -- 0x00022984 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00022988 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0002298c SW
        S.mem[(S.R2 + (0))] = S.R22
        -- 0x00022990 LUI
        S.R19 = 0x20000
        -- 0x00022994 SUB
        S.R22 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00022998 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0002299c SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x000229a0 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x000229a4 SRAI
        S.R22 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R22, 23), 0xFFFFFFFF)
        -- 0x000229a8 SRAI
        S.R9 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 23), 0xFFFFFFFF)
        -- 0x000229ac ADDI
        S.R19 = BitAnd((S.R19 + (596)), 0xFFFFFFFF)
        -- 0x000229b0 ADDI
        S.R8 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000229b4 BGE
        do local a = S.R9; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x229c0 else S.pc = 0x229b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x22984] = 13

EsoDoom.AotBlocks[0x229b0] = function(S)
        -- 0x000229b0 ADDI
        S.R8 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000229b4 BGE
        do local a = S.R9; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x229c0 else S.pc = 0x229b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x229b0] = 2

EsoDoom.AotBlocks[0x229b8] = function(S)
        -- 0x000229b8 JAL
        S.pc = 0x22a88
        return
end
EsoDoom.AotBlockInsnCounts[0x229b8] = 1

EsoDoom.AotBlocks[0x229bc] = function(S)
        -- 0x000229bc BLT
        do local a = S.R9; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x22a88 else S.pc = 0x229c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x229bc] = 1

EsoDoom.AotBlocks[0x229c0] = function(S)
        -- 0x000229c0 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000229c4 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000229c8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000229cc JAL
        S.R1 = 0x229d0
        S.pc = 0x28c40
        return
end
EsoDoom.AotBlockInsnCounts[0x229c0] = 4

EsoDoom.AotBlocks[0x229d0] = function(S)
        -- 0x000229d0 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x000229d4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x229bc else S.pc = 0x229d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x229d0] = 2

EsoDoom.AotBlocks[0x229d8] = function(S)
        -- 0x000229d8 LW
        S.R15 = S.mem[(S.R3 + (-452))] or 0
        -- 0x000229dc LW
        S.R8 = S.mem[(S.R20 + (120))] or 0
        -- 0x000229e0 SW
        S.mem[(S.R20 + (120))] = S.R15
        -- 0x000229e4 BEQ
        if S.R15 == S.R0 then S.pc = 0x22a1c else S.pc = 0x229e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x229d8] = 4

EsoDoom.AotBlocks[0x229e8] = function(S)
        -- 0x000229e8 LW
        S.R14 = S.mem[(S.R20 + (104))] or 0
        -- 0x000229ec LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x000229f0 LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x000229f4 LW
        S.R11 = S.mem[(S.R20 + (16))] or 0
        -- 0x000229f8 LW
        S.R10 = S.mem[(S.R20 + (12))] or 0
        -- 0x000229fc ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xffffffdf)
        -- 0x00022a00 SW
        S.mem[(S.R20 + (104))] = S.R15
        -- 0x00022a04 JAL
        S.R1 = 0x22a08
        S.pc = 0x3c0c0
        return
end
EsoDoom.AotBlockInsnCounts[0x229e8] = 8

EsoDoom.AotBlocks[0x22a08] = function(S)
        -- 0x00022a08 LW
        S.R15 = S.mem[(S.R20 + (120))] or 0
        -- 0x00022a0c SW
        S.mem[(S.R20 + (32))] = S.R10
        -- 0x00022a10 LW
        S.R15 = S.mem[(S.R15 + (104))] or 0
        -- 0x00022a14 SLLI
        S.R14 = BitAnd((S.R15 * 8192), 0xFFFFFFFF)
        -- 0x00022a18 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x22abc else S.pc = 0x22a1c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x22a08] = 5

EsoDoom.AotBlocks[0x22a1c] = function(S)
        -- 0x00022a1c SW
        S.mem[(S.R20 + (120))] = S.R8
        -- 0x00022a20 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00022a24 ADDI
        S.R11 = BitAnd((S.R0 + (266)), 0xFFFFFFFF)
        -- 0x00022a28 JAL
        S.R1 = 0x22a2c
        S.pc = 0x29bac
        return
end
EsoDoom.AotBlockInsnCounts[0x22a1c] = 4

EsoDoom.AotBlocks[0x22a2c] = function(S)
        -- 0x00022a2c LW
        S.R10 = S.mem[(S.R3 + (-452))] or 0
        -- 0x00022a30 LW
        S.R8 = S.mem[(S.R10 + (92))] or 0
        -- 0x00022a34 LW
        S.R11 = S.mem[(S.R8 + (88))] or 0
        -- 0x00022a38 JAL
        S.R1 = 0x22a3c
        S.pc = 0x29bac
        return
end
EsoDoom.AotBlockInsnCounts[0x22a2c] = 4

EsoDoom.AotBlocks[0x22a3c] = function(S)
        -- 0x00022a3c LW
        S.R15 = S.mem[(S.R3 + (-452))] or 0
        -- 0x00022a40 LW
        S.R12 = S.mem[(S.R8 + (84))] or 0
        -- 0x00022a44 LW
        S.R13 = S.mem[(S.R8 + (8))] or 0
        -- 0x00022a48 LW
        S.R14 = S.mem[(S.R15 + (68))] or 0
        -- 0x00022a4c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00022a50 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00022a54 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00022a58 SW
        S.mem[(S.R15 + (104))] = S.R12
        -- 0x00022a5c SW
        S.mem[(S.R15 + (108))] = S.R13
        -- 0x00022a60 SW
        S.mem[(S.R15 + (68))] = S.R14
        -- 0x00022a64 SW
        S.mem[(S.R15 + (120))] = S.R0
        -- 0x00022a68 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00022a6c LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00022a70 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00022a74 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x00022a78 LW
        S.R22 = S.mem[(S.R2 + (0))] or 0
        -- 0x00022a7c LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00022a80 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00022a84 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22a3c] = 19

EsoDoom.AotBlocks[0x22a88] = function(S)
        -- 0x00022a88 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x00022a8c BGE
        do local a = S.R21; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x229b0 else S.pc = 0x22a90 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x22a88] = 2

EsoDoom.AotBlocks[0x22a90] = function(S)
        -- 0x00022a90 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00022a94 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00022a98 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00022a9c LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00022aa0 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x00022aa4 LW
        S.R22 = S.mem[(S.R2 + (0))] or 0
        -- 0x00022aa8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00022aac ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00022ab0 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00022ab4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00022ab8 JAL
        S.pc = 0x2149c
        return
end
EsoDoom.AotBlockInsnCounts[0x22a90] = 11

EsoDoom.AotBlocks[0x22aa8] = function(S)
        -- 0x00022aa8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00022aac ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00022ab0 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00022ab4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00022ab8 JAL
        S.pc = 0x2149c
        return
end
EsoDoom.AotBlockInsnCounts[0x22aa8] = 5

EsoDoom.AotBlocks[0x22abc] = function(S)
        -- 0x00022abc JAL
        S.R1 = 0x22ac0
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x22abc] = 1

EsoDoom.AotBlocks[0x22ac0] = function(S)
        -- 0x00022ac0 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00022ac4 JAL
        S.R1 = 0x22ac8
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x22ac0] = 2

EsoDoom.AotBlocks[0x22ac8] = function(S)
        -- 0x00022ac8 LW
        S.R14 = S.mem[(S.R20 + (32))] or 0
        -- 0x00022acc SUB
        S.R15 = BitAnd((S.R18 - S.R10), 0xFFFFFFFF)
        -- 0x00022ad0 SLLI
        S.R15 = BitAnd((S.R15 * 2097152), 0xFFFFFFFF)
        -- 0x00022ad4 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00022ad8 SW
        S.mem[(S.R20 + (32))] = S.R14
        -- 0x00022adc JAL
        S.pc = 0x22a1c
        return
end
EsoDoom.AotBlockInsnCounts[0x22ac8] = 6

EsoDoom.AotBlocks[0x22ae0] = function(S)
        -- 0x00022ae0 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00022ae4 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x00022ae8 JAL
        S.pc = 0x22aa8
        return
end
EsoDoom.AotBlockInsnCounts[0x22ae0] = 3

EsoDoom.AotBlocks[0x22aec] = function(S)
        -- 0x00022aec JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22aec] = 1

EsoDoom.AotBlocks[0x22af0] = function(S)
        -- 0x00022af0 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00022af4 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00022af8 LW
        S.R9 = S.mem[(S.R10 + (152))] or 0
        -- 0x00022afc SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00022b00 BEQ
        if S.R9 == S.R0 then S.pc = 0x22b24 else S.pc = 0x22b04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22af0] = 5

EsoDoom.AotBlocks[0x22af8] = function(S)
        -- 0x00022af8 LW
        S.R9 = S.mem[(S.R10 + (152))] or 0
        -- 0x00022afc SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00022b00 BEQ
        if S.R9 == S.R0 then S.pc = 0x22b24 else S.pc = 0x22b04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22af8] = 3

EsoDoom.AotBlocks[0x22b04] = function(S)
        -- 0x00022b04 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00022b08 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00022b0c LW
        S.R10 = S.mem[(S.R10 + (120))] or 0
        -- 0x00022b10 JAL
        S.R1 = 0x22b14
        S.pc = 0x2b324
        return
end
EsoDoom.AotBlockInsnCounts[0x22b04] = 4

EsoDoom.AotBlocks[0x22b14] = function(S)
        -- 0x00022b14 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00022b18 JAL
        S.R1 = 0x22b1c
        S.pc = 0x35528
        return
end
EsoDoom.AotBlockInsnCounts[0x22b14] = 2

EsoDoom.AotBlocks[0x22b1c] = function(S)
        -- 0x00022b1c BNE
        if S.R10 ~= S.R0 then S.pc = 0x22b34 else S.pc = 0x22b20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22b1c] = 1

EsoDoom.AotBlocks[0x22b20] = function(S)
        -- 0x00022b20 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00022b24 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00022b28 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00022b2c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00022b30 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22b20] = 5

EsoDoom.AotBlocks[0x22b24] = function(S)
        -- 0x00022b24 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00022b28 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00022b2c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00022b30 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22b24] = 4

EsoDoom.AotBlocks[0x22b34] = function(S)
        -- 0x00022b34 LW
        S.R15 = S.mem[(S.R9 + (32))] or 0
        -- 0x00022b38 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00022b3c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 19), 0xFFFFFFFF)
        -- 0x00022b40 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00022b44 JAL
        S.R1 = 0x22b48
        S.pc = 0x289c4
        return
end
EsoDoom.AotBlockInsnCounts[0x22b34] = 5

EsoDoom.AotBlocks[0x22b48] = function(S)
        -- 0x00022b48 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00022b4c LW
        S.R14 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x00022b50 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00022b54 LW
        S.R13 = S.mem[(S.R9 + (12))] or 0
        -- 0x00022b58 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00022b5c LW
        S.R11 = S.mem[(S.R14 + (0))] or 0
        -- 0x00022b60 LUI
        S.R10 = 0x180000
        -- 0x00022b64 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00022b68 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00022b6c JAL
        S.R1 = 0x22b70
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x22b48] = 10

EsoDoom.AotBlocks[0x22b70] = function(S)
        -- 0x00022b70 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00022b74 LUI
        S.R14 = 0x6e000
        -- 0x00022b78 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00022b7c ADDI
        S.R14 = BitAnd((S.R14 + (-1292)), 0xFFFFFFFF)
        -- 0x00022b80 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00022b84 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00022b88 LW
        S.R15 = S.mem[(S.R9 + (16))] or 0
        -- 0x00022b8c ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x00022b90 SW
        S.mem[(S.R8 + (12))] = S.R13
        -- 0x00022b94 LUI
        S.R10 = 0x180000
        -- 0x00022b98 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00022b9c JAL
        S.R1 = 0x22ba0
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x22b70] = 12

EsoDoom.AotBlocks[0x22ba0] = function(S)
        -- 0x00022ba0 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00022ba4 LW
        S.R14 = S.mem[(S.R9 + (20))] or 0
        -- 0x00022ba8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00022bac ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00022bb0 SW
        S.mem[(S.R8 + (16))] = S.R15
        -- 0x00022bb4 SW
        S.mem[(S.R8 + (20))] = S.R14
        -- 0x00022bb8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00022bbc LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00022bc0 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00022bc4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00022bc8 JAL
        S.pc = 0x28a7c
        return
end
EsoDoom.AotBlockInsnCounts[0x22ba0] = 11

EsoDoom.AotBlocks[0x22bcc] = function(S)
        -- 0x00022bcc ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00022bd0 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00022bd4 LW
        S.R9 = S.mem[(S.R10 + (152))] or 0
        -- 0x00022bd8 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00022bdc BEQ
        if S.R9 == S.R0 then S.pc = 0x22c00 else S.pc = 0x22be0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22bcc] = 5

EsoDoom.AotBlocks[0x22be0] = function(S)
        -- 0x00022be0 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00022be4 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00022be8 LW
        S.R10 = S.mem[(S.R10 + (120))] or 0
        -- 0x00022bec JAL
        S.R1 = 0x22bf0
        S.pc = 0x2b324
        return
end
EsoDoom.AotBlockInsnCounts[0x22be0] = 4

EsoDoom.AotBlocks[0x22bf0] = function(S)
        -- 0x00022bf0 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00022bf4 JAL
        S.R1 = 0x22bf8
        S.pc = 0x35528
        return
end
EsoDoom.AotBlockInsnCounts[0x22bf0] = 2

EsoDoom.AotBlocks[0x22bf8] = function(S)
        -- 0x00022bf8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x22c10 else S.pc = 0x22bfc end
        return
end
EsoDoom.AotBlockInsnCounts[0x22bf8] = 1

EsoDoom.AotBlocks[0x22bfc] = function(S)
        -- 0x00022bfc LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00022c00 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00022c04 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00022c08 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00022c0c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22bfc] = 5

EsoDoom.AotBlocks[0x22c00] = function(S)
        -- 0x00022c00 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00022c04 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00022c08 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00022c0c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22c00] = 4

EsoDoom.AotBlocks[0x22c10] = function(S)
        -- 0x00022c10 LW
        S.R15 = S.mem[(S.R9 + (32))] or 0
        -- 0x00022c14 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00022c18 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 19), 0xFFFFFFFF)
        -- 0x00022c1c SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00022c20 JAL
        S.R1 = 0x22c24
        S.pc = 0x289c4
        return
end
EsoDoom.AotBlockInsnCounts[0x22c10] = 5

EsoDoom.AotBlocks[0x22c24] = function(S)
        -- 0x00022c24 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00022c28 LW
        S.R14 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x00022c2c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00022c30 LW
        S.R13 = S.mem[(S.R9 + (12))] or 0
        -- 0x00022c34 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00022c38 LW
        S.R11 = S.mem[(S.R14 + (0))] or 0
        -- 0x00022c3c LUI
        S.R10 = 0x180000
        -- 0x00022c40 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00022c44 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00022c48 JAL
        S.R1 = 0x22c4c
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x22c24] = 10

EsoDoom.AotBlocks[0x22c4c] = function(S)
        -- 0x00022c4c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00022c50 LUI
        S.R14 = 0x6e000
        -- 0x00022c54 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00022c58 ADDI
        S.R14 = BitAnd((S.R14 + (-1292)), 0xFFFFFFFF)
        -- 0x00022c5c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00022c60 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00022c64 LW
        S.R15 = S.mem[(S.R9 + (16))] or 0
        -- 0x00022c68 ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x00022c6c SW
        S.mem[(S.R8 + (12))] = S.R13
        -- 0x00022c70 LUI
        S.R10 = 0x180000
        -- 0x00022c74 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00022c78 JAL
        S.R1 = 0x22c7c
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x22c4c] = 12

EsoDoom.AotBlocks[0x22c7c] = function(S)
        -- 0x00022c7c LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00022c80 LW
        S.R14 = S.mem[(S.R9 + (20))] or 0
        -- 0x00022c84 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00022c88 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00022c8c SW
        S.mem[(S.R8 + (16))] = S.R15
        -- 0x00022c90 SW
        S.mem[(S.R8 + (20))] = S.R14
        -- 0x00022c94 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00022c98 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00022c9c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00022ca0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00022ca4 JAL
        S.pc = 0x28a7c
        return
end
EsoDoom.AotBlockInsnCounts[0x22c7c] = 11

EsoDoom.AotBlocks[0x22ca8] = function(S)
        -- 0x00022ca8 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00022cac SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00022cb0 LW
        S.R9 = S.mem[(S.R10 + (152))] or 0
        -- 0x00022cb4 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00022cb8 BEQ
        if S.R9 == S.R0 then S.pc = 0x22cdc else S.pc = 0x22cbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x22ca8] = 5

EsoDoom.AotBlocks[0x22cbc] = function(S)
        -- 0x00022cbc SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00022cc0 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00022cc4 LW
        S.R10 = S.mem[(S.R10 + (120))] or 0
        -- 0x00022cc8 JAL
        S.R1 = 0x22ccc
        S.pc = 0x2b324
        return
end
EsoDoom.AotBlockInsnCounts[0x22cbc] = 4

EsoDoom.AotBlocks[0x22ccc] = function(S)
        -- 0x00022ccc ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00022cd0 JAL
        S.R1 = 0x22cd4
        S.pc = 0x35528
        return
end
EsoDoom.AotBlockInsnCounts[0x22ccc] = 2

EsoDoom.AotBlocks[0x22cd4] = function(S)
        -- 0x00022cd4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x22cec else S.pc = 0x22cd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22cd4] = 1

EsoDoom.AotBlocks[0x22cd8] = function(S)
        -- 0x00022cd8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00022cdc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00022ce0 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00022ce4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00022ce8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22cd8] = 5

EsoDoom.AotBlocks[0x22cdc] = function(S)
        -- 0x00022cdc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00022ce0 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00022ce4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00022ce8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22cdc] = 4

EsoDoom.AotBlocks[0x22cec] = function(S)
        -- 0x00022cec LW
        S.R15 = S.mem[(S.R9 + (32))] or 0
        -- 0x00022cf0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00022cf4 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 19), 0xFFFFFFFF)
        -- 0x00022cf8 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00022cfc JAL
        S.R1 = 0x22d00
        S.pc = 0x289c4
        return
end
EsoDoom.AotBlockInsnCounts[0x22cec] = 5

EsoDoom.AotBlocks[0x22d00] = function(S)
        -- 0x00022d00 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00022d04 LW
        S.R14 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x00022d08 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00022d0c LW
        S.R13 = S.mem[(S.R9 + (12))] or 0
        -- 0x00022d10 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00022d14 LW
        S.R11 = S.mem[(S.R14 + (0))] or 0
        -- 0x00022d18 LUI
        S.R10 = 0x180000
        -- 0x00022d1c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00022d20 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00022d24 JAL
        S.R1 = 0x22d28
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x22d00] = 10

EsoDoom.AotBlocks[0x22d28] = function(S)
        -- 0x00022d28 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00022d2c LUI
        S.R14 = 0x6e000
        -- 0x00022d30 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00022d34 ADDI
        S.R14 = BitAnd((S.R14 + (-1292)), 0xFFFFFFFF)
        -- 0x00022d38 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00022d3c LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00022d40 LW
        S.R15 = S.mem[(S.R9 + (16))] or 0
        -- 0x00022d44 ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x00022d48 SW
        S.mem[(S.R8 + (12))] = S.R13
        -- 0x00022d4c LUI
        S.R10 = 0x180000
        -- 0x00022d50 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00022d54 JAL
        S.R1 = 0x22d58
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x22d28] = 12

EsoDoom.AotBlocks[0x22d58] = function(S)
        -- 0x00022d58 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00022d5c LW
        S.R14 = S.mem[(S.R9 + (20))] or 0
        -- 0x00022d60 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00022d64 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00022d68 SW
        S.mem[(S.R8 + (16))] = S.R15
        -- 0x00022d6c SW
        S.mem[(S.R8 + (20))] = S.R14
        -- 0x00022d70 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00022d74 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00022d78 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00022d7c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00022d80 JAL
        S.pc = 0x28a7c
        return
end
EsoDoom.AotBlockInsnCounts[0x22d58] = 11

EsoDoom.AotBlocks[0x22d84] = function(S)
        -- 0x00022d84 LW
        S.R15 = S.mem[(S.R10 + (120))] or 0
        -- 0x00022d88 BEQ
        if S.R15 == S.R0 then S.pc = 0x22e04 else S.pc = 0x22d8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x22d84] = 2

EsoDoom.AotBlocks[0x22d8c] = function(S)
        -- 0x00022d8c LW
        S.R14 = S.mem[(S.R10 + (104))] or 0
        -- 0x00022d90 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00022d94 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00022d98 LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x00022d9c LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x00022da0 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00022da4 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00022da8 LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x00022dac ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xffffffdf)
        -- 0x00022db0 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00022db4 SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x00022db8 JAL
        S.R1 = 0x22dbc
        S.pc = 0x3c0c0
        return
end
EsoDoom.AotBlockInsnCounts[0x22d8c] = 12

EsoDoom.AotBlocks[0x22dbc] = function(S)
        -- 0x00022dbc LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x00022dc0 SW
        S.mem[(S.R8 + (32))] = S.R10
        -- 0x00022dc4 LW
        S.R14 = S.mem[(S.R15 + (104))] or 0
        -- 0x00022dc8 SLLI
        S.R13 = BitAnd((S.R14 * 8192), 0xFFFFFFFF)
        -- 0x00022dcc BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x22e08 else S.pc = 0x22dd0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x22dbc] = 5

EsoDoom.AotBlocks[0x22dd0] = function(S)
        -- 0x00022dd0 LW
        S.R11 = S.mem[(S.R15 + (12))] or 0
        -- 0x00022dd4 LW
        S.R12 = S.mem[(S.R15 + (20))] or 0
        -- 0x00022dd8 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00022ddc ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00022de0 JAL
        S.R1 = 0x22de4
        S.pc = 0x29954
        return
end
EsoDoom.AotBlockInsnCounts[0x22dd0] = 5

EsoDoom.AotBlocks[0x22de4] = function(S)
        -- 0x00022de4 SW
        S.mem[(S.R8 + (152))] = S.R10
        -- 0x00022de8 SW
        S.mem[(S.R10 + (120))] = S.R8
        -- 0x00022dec LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x00022df0 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00022df4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00022df8 SW
        S.mem[(S.R10 + (152))] = S.R15
        -- 0x00022dfc ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00022e00 JAL
        S.pc = 0x22ca8
        return
end
EsoDoom.AotBlockInsnCounts[0x22de4] = 8

EsoDoom.AotBlocks[0x22e04] = function(S)
        -- 0x00022e04 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22e04] = 1

EsoDoom.AotBlocks[0x22e08] = function(S)
        -- 0x00022e08 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x00022e0c JAL
        S.R1 = 0x22e10
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x22e08] = 2

EsoDoom.AotBlocks[0x22e10] = function(S)
        -- 0x00022e10 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00022e14 JAL
        S.R1 = 0x22e18
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x22e10] = 2

EsoDoom.AotBlocks[0x22e18] = function(S)
        -- 0x00022e18 LW
        S.R14 = S.mem[(S.R8 + (32))] or 0
        -- 0x00022e1c SUB
        S.R10 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x00022e20 SLLI
        S.R10 = BitAnd((S.R10 * 2097152), 0xFFFFFFFF)
        -- 0x00022e24 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x00022e28 LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x00022e2c LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00022e30 SW
        S.mem[(S.R8 + (32))] = S.R14
        -- 0x00022e34 JAL
        S.pc = 0x22dd0
        return
end
EsoDoom.AotBlockInsnCounts[0x22e18] = 8

EsoDoom.AotBlocks[0x22e38] = function(S)
        -- 0x00022e38 LW
        S.R15 = S.mem[(S.R10 + (120))] or 0
        -- 0x00022e3c BEQ
        if S.R15 == S.R0 then S.pc = 0x22f6c else S.pc = 0x22e40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22e38] = 2

EsoDoom.AotBlocks[0x22e40] = function(S)
        -- 0x00022e40 LW
        S.R14 = S.mem[(S.R10 + (104))] or 0
        -- 0x00022e44 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00022e48 LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x00022e4c LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00022e50 LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x00022e54 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00022e58 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00022e5c LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x00022e60 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xffffffdf)
        -- 0x00022e64 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00022e68 SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x00022e6c JAL
        S.R1 = 0x22e70
        S.pc = 0x3c0c0
        return
end
EsoDoom.AotBlockInsnCounts[0x22e40] = 12

EsoDoom.AotBlocks[0x22e58] = function(S)
        -- 0x00022e58 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00022e5c LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x00022e60 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xffffffdf)
        -- 0x00022e64 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00022e68 SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x00022e6c JAL
        S.R1 = 0x22e70
        S.pc = 0x3c0c0
        return
end
EsoDoom.AotBlockInsnCounts[0x22e58] = 6

EsoDoom.AotBlocks[0x22e70] = function(S)
        -- 0x00022e70 LW
        S.R11 = S.mem[(S.R8 + (120))] or 0
        -- 0x00022e74 SW
        S.mem[(S.R8 + (32))] = S.R10
        -- 0x00022e78 LW
        S.R15 = S.mem[(S.R11 + (104))] or 0
        -- 0x00022e7c SLLI
        S.R14 = BitAnd((S.R15 * 8192), 0xFFFFFFFF)
        -- 0x00022e80 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x22f70 else S.pc = 0x22e84 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x22e70] = 5

EsoDoom.AotBlocks[0x22e84] = function(S)
        -- 0x00022e84 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00022e88 JAL
        S.R1 = 0x22e8c
        S.pc = 0x35528
        return
end
EsoDoom.AotBlockInsnCounts[0x22e84] = 2

EsoDoom.AotBlocks[0x22e8c] = function(S)
        -- 0x00022e8c BNE
        if S.R10 ~= S.R0 then S.pc = 0x22ea0 else S.pc = 0x22e90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22e8c] = 1

EsoDoom.AotBlocks[0x22e90] = function(S)
        -- 0x00022e90 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00022e94 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00022e98 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00022e9c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22e90] = 4

EsoDoom.AotBlocks[0x22ea0] = function(S)
        -- 0x00022ea0 LW
        S.R10 = S.mem[(S.R8 + (120))] or 0
        -- 0x00022ea4 ADDI
        S.R13 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x00022ea8 ADDI
        S.R12 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00022eac ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00022eb0 JAL
        S.R1 = 0x22eb4
        S.pc = 0x25fcc
        return
end
EsoDoom.AotBlockInsnCounts[0x22ea0] = 5

EsoDoom.AotBlocks[0x22eb4] = function(S)
        -- 0x00022eb4 LW
        S.R14 = S.mem[(S.R8 + (120))] or 0
        -- 0x00022eb8 LUI
        S.R15 = 0x3e80000
        -- 0x00022ebc LW
        S.R13 = S.mem[(S.R8 + (152))] or 0
        -- 0x00022ec0 LW
        S.R12 = S.mem[(S.R14 + (92))] or 0
        -- 0x00022ec4 LW
        S.R12 = S.mem[(S.R12 + (72))] or 0
        -- 0x00022ec8 DIV
        do local a = S.R15; local b = S.R12; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R15 = r end
        -- 0x00022ecc SW
        S.mem[(S.R14 + (80))] = S.R15
        -- 0x00022ed0 BEQ
        if S.R13 == S.R0 then S.pc = 0x22e90 else S.pc = 0x22ed4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22eb4] = 8

EsoDoom.AotBlocks[0x22ed4] = function(S)
        -- 0x00022ed4 LW
        S.R15 = S.mem[(S.R8 + (32))] or 0
        -- 0x00022ed8 LW
        S.R12 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x00022edc SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 19), 0xFFFFFFFF)
        -- 0x00022ee0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00022ee4 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00022ee8 LW
        S.R11 = S.mem[(S.R12 + (0))] or 0
        -- 0x00022eec LW
        S.R12 = S.mem[(S.R14 + (12))] or 0
        -- 0x00022ef0 LUI
        S.R10 = 0x180000
        -- 0x00022ef4 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00022ef8 SW
        S.mem[(S.R2 + (4))] = S.R12
        -- 0x00022efc SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00022f00 JAL
        S.R1 = 0x22f04
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x22ed4] = 12

EsoDoom.AotBlocks[0x22f04] = function(S)
        -- 0x00022f04 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00022f08 LUI
        S.R14 = 0x6e000
        -- 0x00022f0c ADDI
        S.R14 = BitAnd((S.R14 + (-1292)), 0xFFFFFFFF)
        -- 0x00022f10 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00022f14 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00022f18 LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x00022f1c LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x00022f20 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00022f24 LW
        S.R15 = S.mem[(S.R15 + (16))] or 0
        -- 0x00022f28 SUB
        S.R12 = BitAnd((S.R12 - S.R10), 0xFFFFFFFF)
        -- 0x00022f2c SW
        S.mem[(S.R13 + (12))] = S.R12
        -- 0x00022f30 LUI
        S.R10 = 0x180000
        -- 0x00022f34 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00022f38 SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x00022f3c JAL
        S.R1 = 0x22f40
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x22f04] = 15

EsoDoom.AotBlocks[0x22f40] = function(S)
        -- 0x00022f40 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x00022f44 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00022f48 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00022f4c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00022f50 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00022f54 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00022f58 SW
        S.mem[(S.R13 + (16))] = S.R15
        -- 0x00022f5c ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00022f60 ADDI
        S.R12 = BitAnd((S.R0 + (70)), 0xFFFFFFFF)
        -- 0x00022f64 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00022f68 JAL
        S.pc = 0x283c0
        return
end
EsoDoom.AotBlockInsnCounts[0x22f40] = 11

EsoDoom.AotBlocks[0x22f6c] = function(S)
        -- 0x00022f6c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22f6c] = 1

EsoDoom.AotBlocks[0x22f70] = function(S)
        -- 0x00022f70 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00022f74 JAL
        S.R1 = 0x22f78
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x22f70] = 2

EsoDoom.AotBlocks[0x22f78] = function(S)
        -- 0x00022f78 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00022f7c JAL
        S.R1 = 0x22f80
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x22f78] = 2

EsoDoom.AotBlocks[0x22f80] = function(S)
        -- 0x00022f80 LW
        S.R15 = S.mem[(S.R8 + (32))] or 0
        -- 0x00022f84 SUB
        S.R10 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x00022f88 SLLI
        S.R10 = BitAnd((S.R10 * 2097152), 0xFFFFFFFF)
        -- 0x00022f8c LW
        S.R11 = S.mem[(S.R8 + (120))] or 0
        -- 0x00022f90 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00022f94 SW
        S.mem[(S.R8 + (32))] = S.R15
        -- 0x00022f98 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00022f9c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00022fa0 JAL
        S.R1 = 0x22fa4
        S.pc = 0x35528
        return
end
EsoDoom.AotBlockInsnCounts[0x22f80] = 9

EsoDoom.AotBlocks[0x22fa4] = function(S)
        -- 0x00022fa4 BEQ
        if S.R10 == S.R0 then S.pc = 0x22e90 else S.pc = 0x22fa8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22fa4] = 1

EsoDoom.AotBlocks[0x22fa8] = function(S)
        -- 0x00022fa8 JAL
        S.pc = 0x22ea0
        return
end
EsoDoom.AotBlockInsnCounts[0x22fa8] = 1

EsoDoom.AotBlocks[0x22fac] = function(S)
        -- 0x00022fac LW
        S.R15 = S.mem[(S.R10 + (120))] or 0
        -- 0x00022fb0 BEQ
        if S.R15 == S.R0 then S.pc = 0x23040 else S.pc = 0x22fb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22fac] = 2

EsoDoom.AotBlocks[0x22fb4] = function(S)
        -- 0x00022fb4 LW
        S.R14 = S.mem[(S.R10 + (104))] or 0
        -- 0x00022fb8 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00022fbc LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00022fc0 LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x00022fc4 LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x00022fc8 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00022fcc ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00022fd0 LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x00022fd4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xffffffdf)
        -- 0x00022fd8 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00022fdc SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x00022fe0 JAL
        S.R1 = 0x22fe4
        S.pc = 0x3c0c0
        return
end
EsoDoom.AotBlockInsnCounts[0x22fb4] = 12

EsoDoom.AotBlocks[0x22fe4] = function(S)
        -- 0x00022fe4 LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x00022fe8 SW
        S.mem[(S.R8 + (32))] = S.R10
        -- 0x00022fec LW
        S.R15 = S.mem[(S.R15 + (104))] or 0
        -- 0x00022ff0 SLLI
        S.R14 = BitAnd((S.R15 * 8192), 0xFFFFFFFF)
        -- 0x00022ff4 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x23008 else S.pc = 0x22ff8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x22fe4] = 5

EsoDoom.AotBlocks[0x22ff8] = function(S)
        -- 0x00022ff8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00022ffc LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00023000 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00023004 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22ff8] = 4

EsoDoom.AotBlocks[0x23008] = function(S)
        -- 0x00023008 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x0002300c JAL
        S.R1 = 0x23010
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x23008] = 2

EsoDoom.AotBlocks[0x23010] = function(S)
        -- 0x00023010 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00023014 JAL
        S.R1 = 0x23018
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x23010] = 2

EsoDoom.AotBlocks[0x23018] = function(S)
        -- 0x00023018 LW
        S.R15 = S.mem[(S.R8 + (32))] or 0
        -- 0x0002301c SUB
        S.R10 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x00023020 SLLI
        S.R10 = BitAnd((S.R10 * 2097152), 0xFFFFFFFF)
        -- 0x00023024 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00023028 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002302c SW
        S.mem[(S.R8 + (32))] = S.R15
        -- 0x00023030 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00023034 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00023038 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002303c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23018] = 10

EsoDoom.AotBlocks[0x23040] = function(S)
        -- 0x00023040 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23040] = 1

EsoDoom.AotBlocks[0x23044] = function(S)
        -- 0x00023044 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00023048 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0002304c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00023050 LW
        S.R10 = S.mem[(S.R10 + (120))] or 0
        -- 0x00023054 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00023058 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0002305c BEQ
        if S.R10 == S.R0 then S.pc = 0x2315c else S.pc = 0x23060 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23044] = 7

EsoDoom.AotBlocks[0x23060] = function(S)
        -- 0x00023060 LW
        S.R15 = S.mem[(S.R8 + (104))] or 0
        -- 0x00023064 LW
        S.R13 = S.mem[(S.R10 + (16))] or 0
        -- 0x00023068 LW
        S.R12 = S.mem[(S.R10 + (12))] or 0
        -- 0x0002306c LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x00023070 LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x00023074 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xffffffdf)
        -- 0x00023078 SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x0002307c JAL
        S.R1 = 0x23080
        S.pc = 0x3c0c0
        return
end
EsoDoom.AotBlockInsnCounts[0x23060] = 8

EsoDoom.AotBlocks[0x23080] = function(S)
        -- 0x00023080 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00023084 LW
        S.R10 = S.mem[(S.R8 + (120))] or 0
        -- 0x00023088 SW
        S.mem[(S.R8 + (32))] = S.R15
        -- 0x0002308c LW
        S.R14 = S.mem[(S.R10 + (104))] or 0
        -- 0x00023090 SLLI
        S.R13 = BitAnd((S.R14 * 8192), 0xFFFFFFFF)
        -- 0x00023094 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x23138 else S.pc = 0x23098 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x23080] = 6

EsoDoom.AotBlocks[0x23098] = function(S)
        -- 0x00023098 LUI
        S.R9 = 0x8000000
        -- 0x0002309c ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x000230a0 SW
        S.mem[(S.R8 + (32))] = S.R15
        -- 0x000230a4 JAL
        S.R1 = 0x230a8
        S.pc = 0x2b324
        return
end
EsoDoom.AotBlockInsnCounts[0x23098] = 4

EsoDoom.AotBlocks[0x230a8] = function(S)
        -- 0x000230a8 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000230ac SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x000230b0 ADDI
        S.R12 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000230b4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000230b8 JAL
        S.R1 = 0x230bc
        S.pc = 0x2b348
        return
end
EsoDoom.AotBlockInsnCounts[0x230a8] = 5

EsoDoom.AotBlocks[0x230bc] = function(S)
        -- 0x000230bc LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x000230c0 ADDI
        S.R12 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000230c4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000230c8 JAL
        S.R1 = 0x230cc
        S.pc = 0x2b348
        return
end
EsoDoom.AotBlockInsnCounts[0x230bc] = 4

EsoDoom.AotBlocks[0x230cc] = function(S)
        -- 0x000230cc LW
        S.R15 = S.mem[(S.R10 + (32))] or 0
        -- 0x000230d0 LW
        S.R14 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x000230d4 ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x000230d8 LW
        S.R13 = S.mem[(S.R10 + (92))] or 0
        -- 0x000230dc SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R15, 19), 0xFFFFFFFF)
        -- 0x000230e0 SLLI
        S.R9 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x000230e4 SW
        S.mem[(S.R10 + (32))] = S.R15
        -- 0x000230e8 ADD
        S.R15 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x000230ec ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000230f0 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x000230f4 LW
        S.R10 = S.mem[(S.R13 + (60))] or 0
        -- 0x000230f8 JAL
        S.R1 = 0x230fc
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x230cc] = 12

EsoDoom.AotBlocks[0x230fc] = function(S)
        -- 0x000230fc LW
        S.R13 = S.mem[(S.R8 + (92))] or 0
        -- 0x00023100 LUI
        S.R15 = 0x6e000
        -- 0x00023104 ADDI
        S.R15 = BitAnd((S.R15 + (-1292)), 0xFFFFFFFF)
        -- 0x00023108 ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x0002310c ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00023110 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00023114 LW
        S.R10 = S.mem[(S.R13 + (60))] or 0
        -- 0x00023118 SW
        S.mem[(S.R8 + (72))] = S.R14
        -- 0x0002311c JAL
        S.R1 = 0x23120
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x230fc] = 9

EsoDoom.AotBlocks[0x23120] = function(S)
        -- 0x00023120 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00023124 SW
        S.mem[(S.R8 + (76))] = S.R10
        -- 0x00023128 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002312c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00023130 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00023134 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23120] = 6

EsoDoom.AotBlocks[0x23138] = function(S)
        -- 0x00023138 JAL
        S.R1 = 0x2313c
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x23138] = 1

EsoDoom.AotBlocks[0x2313c] = function(S)
        -- 0x0002313c ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00023140 JAL
        S.R1 = 0x23144
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2313c] = 2

EsoDoom.AotBlocks[0x23144] = function(S)
        -- 0x00023144 LW
        S.R14 = S.mem[(S.R8 + (32))] or 0
        -- 0x00023148 SUB
        S.R15 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x0002314c SLLI
        S.R15 = BitAnd((S.R15 * 2097152), 0xFFFFFFFF)
        -- 0x00023150 LW
        S.R10 = S.mem[(S.R8 + (120))] or 0
        -- 0x00023154 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00023158 JAL
        S.pc = 0x23098
        return
end
EsoDoom.AotBlockInsnCounts[0x23144] = 6

EsoDoom.AotBlocks[0x2315c] = function(S)
        -- 0x0002315c LW
        S.R15 = S.mem[(S.R8 + (32))] or 0
        -- 0x00023160 JAL
        S.pc = 0x23098
        return
end
EsoDoom.AotBlockInsnCounts[0x2315c] = 2

EsoDoom.AotBlocks[0x23164] = function(S)
        -- 0x00023164 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00023168 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0002316c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00023170 LW
        S.R10 = S.mem[(S.R10 + (120))] or 0
        -- 0x00023174 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00023178 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x0002317c BEQ
        if S.R10 == S.R0 then S.pc = 0x23280 else S.pc = 0x23180 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23164] = 7

EsoDoom.AotBlocks[0x23180] = function(S)
        -- 0x00023180 LW
        S.R15 = S.mem[(S.R8 + (104))] or 0
        -- 0x00023184 LW
        S.R13 = S.mem[(S.R10 + (16))] or 0
        -- 0x00023188 LW
        S.R12 = S.mem[(S.R10 + (12))] or 0
        -- 0x0002318c LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x00023190 LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x00023194 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xffffffdf)
        -- 0x00023198 SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x0002319c JAL
        S.R1 = 0x231a0
        S.pc = 0x3c0c0
        return
end
EsoDoom.AotBlockInsnCounts[0x23180] = 8

EsoDoom.AotBlocks[0x231a0] = function(S)
        -- 0x000231a0 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000231a4 LW
        S.R10 = S.mem[(S.R8 + (120))] or 0
        -- 0x000231a8 SW
        S.mem[(S.R8 + (32))] = S.R15
        -- 0x000231ac LW
        S.R14 = S.mem[(S.R10 + (104))] or 0
        -- 0x000231b0 SLLI
        S.R13 = BitAnd((S.R14 * 8192), 0xFFFFFFFF)
        -- 0x000231b4 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2325c else S.pc = 0x231b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x231a0] = 6

EsoDoom.AotBlocks[0x231b8] = function(S)
        -- 0x000231b8 LUI
        S.R14 = 0xf8000000
        -- 0x000231bc ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000231c0 SW
        S.mem[(S.R8 + (32))] = S.R15
        -- 0x000231c4 JAL
        S.R1 = 0x231c8
        S.pc = 0x2b324
        return
end
EsoDoom.AotBlockInsnCounts[0x231b8] = 4

EsoDoom.AotBlocks[0x231c0] = function(S)
        -- 0x000231c0 SW
        S.mem[(S.R8 + (32))] = S.R15
        -- 0x000231c4 JAL
        S.R1 = 0x231c8
        S.pc = 0x2b324
        return
end
EsoDoom.AotBlockInsnCounts[0x231c0] = 2

EsoDoom.AotBlocks[0x231c8] = function(S)
        -- 0x000231c8 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000231cc ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000231d0 ADDI
        S.R12 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000231d4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000231d8 JAL
        S.R1 = 0x231dc
        S.pc = 0x2b348
        return
end
EsoDoom.AotBlockInsnCounts[0x231c8] = 5

EsoDoom.AotBlocks[0x231dc] = function(S)
        -- 0x000231dc ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000231e0 ADDI
        S.R12 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000231e4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000231e8 JAL
        S.R1 = 0x231ec
        S.pc = 0x2b348
        return
end
EsoDoom.AotBlockInsnCounts[0x231dc] = 4

EsoDoom.AotBlocks[0x231ec] = function(S)
        -- 0x000231ec LW
        S.R15 = S.mem[(S.R10 + (32))] or 0
        -- 0x000231f0 LUI
        S.R13 = 0xf0000000
        -- 0x000231f4 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000231f8 LW
        S.R14 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x000231fc LW
        S.R13 = S.mem[(S.R10 + (92))] or 0
        -- 0x00023200 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R15, 19), 0xFFFFFFFF)
        -- 0x00023204 SLLI
        S.R9 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x00023208 SW
        S.mem[(S.R10 + (32))] = S.R15
        -- 0x0002320c ADD
        S.R15 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x00023210 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00023214 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00023218 LW
        S.R10 = S.mem[(S.R13 + (60))] or 0
        -- 0x0002321c JAL
        S.R1 = 0x23220
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x231ec] = 13

EsoDoom.AotBlocks[0x23220] = function(S)
        -- 0x00023220 LW
        S.R13 = S.mem[(S.R8 + (92))] or 0
        -- 0x00023224 LUI
        S.R15 = 0x6e000
        -- 0x00023228 ADDI
        S.R15 = BitAnd((S.R15 + (-1292)), 0xFFFFFFFF)
        -- 0x0002322c ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x00023230 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00023234 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00023238 LW
        S.R10 = S.mem[(S.R13 + (60))] or 0
        -- 0x0002323c SW
        S.mem[(S.R8 + (72))] = S.R14
        -- 0x00023240 JAL
        S.R1 = 0x23244
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x23220] = 9

EsoDoom.AotBlocks[0x23244] = function(S)
        -- 0x00023244 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00023248 SW
        S.mem[(S.R8 + (76))] = S.R10
        -- 0x0002324c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00023250 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00023254 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00023258 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23244] = 6

EsoDoom.AotBlocks[0x2325c] = function(S)
        -- 0x0002325c JAL
        S.R1 = 0x23260
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2325c] = 1

EsoDoom.AotBlocks[0x23260] = function(S)
        -- 0x00023260 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00023264 JAL
        S.R1 = 0x23268
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x23260] = 2

EsoDoom.AotBlocks[0x23268] = function(S)
        -- 0x00023268 LW
        S.R14 = S.mem[(S.R8 + (32))] or 0
        -- 0x0002326c SUB
        S.R15 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x00023270 SLLI
        S.R15 = BitAnd((S.R15 * 2097152), 0xFFFFFFFF)
        -- 0x00023274 LW
        S.R10 = S.mem[(S.R8 + (120))] or 0
        -- 0x00023278 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002327c JAL
        S.pc = 0x231b8
        return
end
EsoDoom.AotBlockInsnCounts[0x23268] = 6

EsoDoom.AotBlocks[0x23280] = function(S)
        -- 0x00023280 LW
        S.R15 = S.mem[(S.R8 + (32))] or 0
        -- 0x00023284 JAL
        S.pc = 0x231b8
        return
end
EsoDoom.AotBlockInsnCounts[0x23280] = 2

EsoDoom.AotBlocks[0x23288] = function(S)
        -- 0x00023288 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0002328c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00023290 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00023294 LW
        S.R10 = S.mem[(S.R10 + (120))] or 0
        -- 0x00023298 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0002329c SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x000232a0 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x000232a4 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x000232a8 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x000232ac SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x000232b0 BEQ
        if S.R10 == S.R0 then S.pc = 0x232e8 else S.pc = 0x232b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23288] = 11

EsoDoom.AotBlocks[0x232b4] = function(S)
        -- 0x000232b4 LW
        S.R15 = S.mem[(S.R8 + (104))] or 0
        -- 0x000232b8 LW
        S.R13 = S.mem[(S.R10 + (16))] or 0
        -- 0x000232bc LW
        S.R12 = S.mem[(S.R10 + (12))] or 0
        -- 0x000232c0 LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x000232c4 LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x000232c8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xffffffdf)
        -- 0x000232cc SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x000232d0 JAL
        S.R1 = 0x232d4
        S.pc = 0x3c0c0
        return
end
EsoDoom.AotBlockInsnCounts[0x232b4] = 8

EsoDoom.AotBlocks[0x232d4] = function(S)
        -- 0x000232d4 SW
        S.mem[(S.R8 + (32))] = S.R10
        -- 0x000232d8 LW
        S.R10 = S.mem[(S.R8 + (120))] or 0
        -- 0x000232dc LW
        S.R15 = S.mem[(S.R10 + (104))] or 0
        -- 0x000232e0 SLLI
        S.R14 = BitAnd((S.R15 * 8192), 0xFFFFFFFF)
        -- 0x000232e4 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x233e0 else S.pc = 0x232e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x232d4] = 5

EsoDoom.AotBlocks[0x232e8] = function(S)
        -- 0x000232e8 JAL
        S.R1 = 0x232ec
        S.pc = 0x2b324
        return
end
EsoDoom.AotBlockInsnCounts[0x232e8] = 1

EsoDoom.AotBlocks[0x232ec] = function(S)
        -- 0x000232ec ADDI
        S.R12 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000232f0 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000232f4 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000232f8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000232fc JAL
        S.R1 = 0x23300
        S.pc = 0x2b348
        return
end
EsoDoom.AotBlockInsnCounts[0x232ec] = 5

EsoDoom.AotBlocks[0x23300] = function(S)
        -- 0x00023300 LW
        S.R15 = S.mem[(S.R10 + (32))] or 0
        -- 0x00023304 LUI
        S.R14 = 0xfc000000
        -- 0x00023308 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002330c LW
        S.R14 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x00023310 LW
        S.R13 = S.mem[(S.R10 + (92))] or 0
        -- 0x00023314 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R15, 19), 0xFFFFFFFF)
        -- 0x00023318 SLLI
        S.R19 = BitAnd((S.R19 * 4), 0xFFFFFFFF)
        -- 0x0002331c SW
        S.mem[(S.R10 + (32))] = S.R15
        -- 0x00023320 ADD
        S.R15 = BitAnd((S.R14 + S.R19), 0xFFFFFFFF)
        -- 0x00023324 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00023328 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002332c LW
        S.R10 = S.mem[(S.R13 + (60))] or 0
        -- 0x00023330 LUI
        S.R9 = 0x6e000
        -- 0x00023334 ADDI
        S.R9 = BitAnd((S.R9 + (-1292)), 0xFFFFFFFF)
        -- 0x00023338 JAL
        S.R1 = 0x2333c
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x23300] = 15

EsoDoom.AotBlocks[0x2333c] = function(S)
        -- 0x0002333c LW
        S.R15 = S.mem[(S.R18 + (92))] or 0
        -- 0x00023340 ADD
        S.R19 = BitAnd((S.R9 + S.R19), 0xFFFFFFFF)
        -- 0x00023344 LW
        S.R11 = S.mem[(S.R19 + (0))] or 0
        -- 0x00023348 SW
        S.mem[(S.R18 + (72))] = S.R10
        -- 0x0002334c LW
        S.R10 = S.mem[(S.R15 + (60))] or 0
        -- 0x00023350 JAL
        S.R1 = 0x23354
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x2333c] = 6

EsoDoom.AotBlocks[0x23354] = function(S)
        -- 0x00023354 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00023358 SW
        S.mem[(S.R18 + (76))] = S.R10
        -- 0x0002335c ADDI
        S.R12 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00023360 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00023364 JAL
        S.R1 = 0x23368
        S.pc = 0x2b348
        return
end
EsoDoom.AotBlockInsnCounts[0x23354] = 5

EsoDoom.AotBlocks[0x23368] = function(S)
        -- 0x00023368 LW
        S.R15 = S.mem[(S.R10 + (32))] or 0
        -- 0x0002336c LUI
        S.R13 = 0x4000000
        -- 0x00023370 LW
        S.R14 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x00023374 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00023378 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R15, 19), 0xFFFFFFFF)
        -- 0x0002337c LW
        S.R13 = S.mem[(S.R10 + (92))] or 0
        -- 0x00023380 SLLI
        S.R18 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x00023384 SW
        S.mem[(S.R10 + (32))] = S.R15
        -- 0x00023388 ADD
        S.R15 = BitAnd((S.R14 + S.R18), 0xFFFFFFFF)
        -- 0x0002338c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00023390 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00023394 LW
        S.R10 = S.mem[(S.R13 + (60))] or 0
        -- 0x00023398 ADD
        S.R9 = BitAnd((S.R9 + S.R18), 0xFFFFFFFF)
        -- 0x0002339c JAL
        S.R1 = 0x233a0
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x23368] = 14

EsoDoom.AotBlocks[0x233a0] = function(S)
        -- 0x000233a0 LW
        S.R14 = S.mem[(S.R8 + (92))] or 0
        -- 0x000233a4 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000233a8 LW
        S.R11 = S.mem[(S.R9 + (0))] or 0
        -- 0x000233ac LW
        S.R10 = S.mem[(S.R14 + (60))] or 0
        -- 0x000233b0 SW
        S.mem[(S.R8 + (72))] = S.R15
        -- 0x000233b4 JAL
        S.R1 = 0x233b8
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x233a0] = 6

EsoDoom.AotBlocks[0x233b0] = function(S)
        -- 0x000233b0 SW
        S.mem[(S.R8 + (72))] = S.R15
        -- 0x000233b4 JAL
        S.R1 = 0x233b8
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x233b0] = 2

EsoDoom.AotBlocks[0x233b8] = function(S)
        -- 0x000233b8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000233bc SW
        S.mem[(S.R8 + (76))] = S.R10
        -- 0x000233c0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000233c4 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000233c8 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x000233cc LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x000233d0 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x000233d4 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x000233d8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000233dc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x233b8] = 10

EsoDoom.AotBlocks[0x233e0] = function(S)
        -- 0x000233e0 JAL
        S.R1 = 0x233e4
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x233e0] = 1

EsoDoom.AotBlocks[0x233e4] = function(S)
        -- 0x000233e4 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000233e8 JAL
        S.R1 = 0x233ec
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x233e4] = 2

EsoDoom.AotBlocks[0x233ec] = function(S)
        -- 0x000233ec LW
        S.R15 = S.mem[(S.R8 + (32))] or 0
        -- 0x000233f0 SUB
        S.R9 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x000233f4 SLLI
        S.R9 = BitAnd((S.R9 * 2097152), 0xFFFFFFFF)
        -- 0x000233f8 ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x000233fc LW
        S.R10 = S.mem[(S.R8 + (120))] or 0
        -- 0x00023400 SW
        S.mem[(S.R8 + (32))] = S.R15
        -- 0x00023404 JAL
        S.pc = 0x232e8
        return
end
EsoDoom.AotBlockInsnCounts[0x233ec] = 7

EsoDoom.AotBlocks[0x23404] = function(S)
        -- 0x00023404 JAL
        S.pc = 0x232e8
        return
end
EsoDoom.AotBlockInsnCounts[0x23404] = 1

EsoDoom.AotBlocks[0x23408] = function(S)
        -- 0x00023408 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0002340c SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00023410 LW
        S.R9 = S.mem[(S.R10 + (120))] or 0
        -- 0x00023414 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00023418 BEQ
        if S.R9 == S.R0 then S.pc = 0x23504 else S.pc = 0x2341c end
        return
end
EsoDoom.AotBlockInsnCounts[0x23408] = 5

EsoDoom.AotBlocks[0x2341c] = function(S)
        -- 0x0002341c LW
        S.R15 = S.mem[(S.R10 + (104))] or 0
        -- 0x00023420 LUI
        S.R14 = 0x1000000
        -- 0x00023424 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00023428 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xffffffdf)
        -- 0x0002342c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00023430 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00023434 LW
        S.R13 = S.mem[(S.R9 + (16))] or 0
        -- 0x00023438 LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x0002343c SW
        S.mem[(S.R10 + (104))] = S.R15
        -- 0x00023440 LW
        S.R12 = S.mem[(S.R9 + (12))] or 0
        -- 0x00023444 LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x00023448 JAL
        S.R1 = 0x2344c
        S.pc = 0x3c0c0
        return
end
EsoDoom.AotBlockInsnCounts[0x2341c] = 12

EsoDoom.AotBlocks[0x2344c] = function(S)
        -- 0x0002344c LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x00023450 SW
        S.mem[(S.R8 + (32))] = S.R10
        -- 0x00023454 LW
        S.R15 = S.mem[(S.R15 + (104))] or 0
        -- 0x00023458 SLLI
        S.R14 = BitAnd((S.R15 * 8192), 0xFFFFFFFF)
        -- 0x0002345c BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2351c else S.pc = 0x23460 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2344c] = 5

EsoDoom.AotBlocks[0x23460] = function(S)
        -- 0x00023460 LW
        S.R14 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x00023464 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 19), 0xFFFFFFFF)
        -- 0x00023468 SLLI
        S.R15 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0002346c ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00023470 LW
        S.R11 = S.mem[(S.R14 + (0))] or 0
        -- 0x00023474 LUI
        S.R10 = 0x140000
        -- 0x00023478 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0002347c JAL
        S.R1 = 0x23480
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x23460] = 8

EsoDoom.AotBlocks[0x23480] = function(S)
        -- 0x00023480 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00023484 LUI
        S.R14 = 0x6e000
        -- 0x00023488 ADDI
        S.R14 = BitAnd((S.R14 + (-1292)), 0xFFFFFFFF)
        -- 0x0002348c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00023490 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00023494 SW
        S.mem[(S.R8 + (72))] = S.R10
        -- 0x00023498 LUI
        S.R10 = 0x140000
        -- 0x0002349c JAL
        S.R1 = 0x234a0
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x23480] = 8

EsoDoom.AotBlocks[0x234a0] = function(S)
        -- 0x000234a0 LW
        S.R15 = S.mem[(S.R8 + (12))] or 0
        -- 0x000234a4 LW
        S.R11 = S.mem[(S.R9 + (16))] or 0
        -- 0x000234a8 LW
        S.R14 = S.mem[(S.R8 + (16))] or 0
        -- 0x000234ac SW
        S.mem[(S.R8 + (76))] = S.R10
        -- 0x000234b0 LW
        S.R10 = S.mem[(S.R9 + (12))] or 0
        -- 0x000234b4 SUB
        S.R11 = BitAnd((S.R11 - S.R14), 0xFFFFFFFF)
        -- 0x000234b8 SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x000234bc JAL
        S.R1 = 0x234c0
        S.pc = 0x28540
        return
end
EsoDoom.AotBlockInsnCounts[0x234a0] = 8

EsoDoom.AotBlocks[0x234c0] = function(S)
        -- 0x000234c0 LUI
        S.R15 = 0x140000
        -- 0x000234c4 BLT
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x23514 else S.pc = 0x234c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x234c0] = 2

EsoDoom.AotBlocks[0x234c8] = function(S)
        -- 0x000234c8 LUI
        S.R14 = 0x66666000
        -- 0x000234cc ADDI
        S.R14 = BitAnd((S.R14 + (1639)), 0xFFFFFFFF)
        -- 0x000234d0 MULH
        do local a = S.R10; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R14 = math.floor(p / 0x100000000) end
        -- 0x000234d4 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x000234d8 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 19), 0xFFFFFFFF)
        -- 0x000234dc SUB
        S.R14 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x000234e0 LW
        S.R15 = S.mem[(S.R9 + (68))] or 0
        -- 0x000234e4 LW
        S.R12 = S.mem[(S.R9 + (20))] or 0
        -- 0x000234e8 LW
        S.R13 = S.mem[(S.R8 + (20))] or 0
        -- 0x000234ec SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x000234f0 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x000234f4 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x000234f8 DIV
        do local a = S.R15; local b = S.R14; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R15 = r end
        -- 0x000234fc SW
        S.mem[(S.R8 + (80))] = S.R15
        -- 0x00023500 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00023504 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00023508 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002350c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00023510 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x234c8] = 19

EsoDoom.AotBlocks[0x234e0] = function(S)
        -- 0x000234e0 LW
        S.R15 = S.mem[(S.R9 + (68))] or 0
        -- 0x000234e4 LW
        S.R12 = S.mem[(S.R9 + (20))] or 0
        -- 0x000234e8 LW
        S.R13 = S.mem[(S.R8 + (20))] or 0
        -- 0x000234ec SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x000234f0 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x000234f4 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x000234f8 DIV
        do local a = S.R15; local b = S.R14; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R15 = r end
        -- 0x000234fc SW
        S.mem[(S.R8 + (80))] = S.R15
        -- 0x00023500 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00023504 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00023508 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002350c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00023510 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x234e0] = 13

EsoDoom.AotBlocks[0x23504] = function(S)
        -- 0x00023504 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00023508 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002350c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00023510 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23504] = 4

EsoDoom.AotBlocks[0x23514] = function(S)
        -- 0x00023514 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00023518 JAL
        S.pc = 0x234e0
        return
end
EsoDoom.AotBlockInsnCounts[0x23514] = 2

EsoDoom.AotBlocks[0x2351c] = function(S)
        -- 0x0002351c SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00023520 JAL
        S.R1 = 0x23524
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2351c] = 2

EsoDoom.AotBlocks[0x23524] = function(S)
        -- 0x00023524 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00023528 JAL
        S.R1 = 0x2352c
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x23524] = 2

EsoDoom.AotBlocks[0x2352c] = function(S)
        -- 0x0002352c LW
        S.R15 = S.mem[(S.R8 + (32))] or 0
        -- 0x00023530 SUB
        S.R10 = BitAnd((S.R18 - S.R10), 0xFFFFFFFF)
        -- 0x00023534 SLLI
        S.R10 = BitAnd((S.R10 * 2097152), 0xFFFFFFFF)
        -- 0x00023538 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0002353c LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00023540 SW
        S.mem[(S.R8 + (32))] = S.R10
        -- 0x00023544 JAL
        S.pc = 0x23460
        return
end
EsoDoom.AotBlockInsnCounts[0x2352c] = 7

EsoDoom.AotBlocks[0x23548] = function(S)
        -- 0x00023548 LW
        S.R14 = S.mem[(S.R10 + (92))] or 0
        -- 0x0002354c LUI
        S.R15 = 0x485000
        -- 0x00023550 LW
        S.R15 = S.mem[(S.R15 + (-52))] or 0
        -- 0x00023554 LW
        S.R14 = S.mem[(S.R14 + (64))] or 0
        -- 0x00023558 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0002355c ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00023560 SLLI
        S.R15 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00023564 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00023568 LW
        S.R14 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x0002356c SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00023570 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R11, 19), 0xFFFFFFFF)
        -- 0x00023574 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00023578 SLLI
        S.R9 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x0002357c SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00023580 ADD
        S.R14 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x00023584 ADD
        S.R8 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00023588 LW
        S.R11 = S.mem[(S.R14 + (0))] or 0
        -- 0x0002358c LUI
        S.R15 = 0x40000
        -- 0x00023590 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 1), 0xFFFFFFFF)
        -- 0x00023594 ADD
        S.R8 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00023598 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0002359c ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000235a0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000235a4 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000235a8 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x000235ac LW
        S.R19 = S.mem[(S.R18 + (12))] or 0
        -- 0x000235b0 JAL
        S.R1 = 0x235b4
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x23548] = 27

EsoDoom.AotBlocks[0x235b4] = function(S)
        -- 0x000235b4 LUI
        S.R15 = 0x6e000
        -- 0x000235b8 ADDI
        S.R15 = BitAnd((S.R15 + (-1292)), 0xFFFFFFFF)
        -- 0x000235bc ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x000235c0 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x000235c4 ADD
        S.R19 = BitAnd((S.R19 + S.R10), 0xFFFFFFFF)
        -- 0x000235c8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000235cc LW
        S.R9 = S.mem[(S.R18 + (16))] or 0
        -- 0x000235d0 JAL
        S.R1 = 0x235d4
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x235b4] = 8

EsoDoom.AotBlocks[0x235d4] = function(S)
        -- 0x000235d4 LW
        S.R12 = S.mem[(S.R18 + (20))] or 0
        -- 0x000235d8 LUI
        S.R15 = 0x80000
        -- 0x000235dc ADD
        S.R11 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x000235e0 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x000235e4 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000235e8 ADDI
        S.R13 = BitAnd((S.R0 + (18)), 0xFFFFFFFF)
        -- 0x000235ec JAL
        S.R1 = 0x235f0
        S.pc = 0x29954
        return
end
EsoDoom.AotBlockInsnCounts[0x235d4] = 7

EsoDoom.AotBlocks[0x235f0] = function(S)
        -- 0x000235f0 LW
        S.R12 = S.mem[(S.R10 + (16))] or 0
        -- 0x000235f4 LW
        S.R11 = S.mem[(S.R10 + (12))] or 0
        -- 0x000235f8 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000235fc JAL
        S.R1 = 0x23600
        S.pc = 0x27d68
        return
end
EsoDoom.AotBlockInsnCounts[0x235f0] = 4

EsoDoom.AotBlocks[0x23600] = function(S)
        -- 0x00023600 BEQ
        if S.R10 == S.R0 then S.pc = 0x2362c else S.pc = 0x23604 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23600] = 1

EsoDoom.AotBlocks[0x23604] = function(S)
        -- 0x00023604 LW
        S.R15 = S.mem[(S.R18 + (120))] or 0
        -- 0x00023608 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002360c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00023610 SW
        S.mem[(S.R8 + (120))] = S.R15
        -- 0x00023614 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00023618 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002361c LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00023620 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00023624 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00023628 JAL
        S.pc = 0x23408
        return
end
EsoDoom.AotBlockInsnCounts[0x23604] = 10

EsoDoom.AotBlocks[0x2362c] = function(S)
        -- 0x0002362c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00023630 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00023634 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00023638 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002363c LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00023640 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00023644 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00023648 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002364c LUI
        S.R13 = 0x2000
        -- 0x00023650 ADDI
        S.R13 = BitAnd((S.R13 + (1808)), 0xFFFFFFFF)
        -- 0x00023654 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00023658 JAL
        S.pc = 0x25fcc
        return
end
EsoDoom.AotBlockInsnCounts[0x2362c] = 12

EsoDoom.AotBlocks[0x2365c] = function(S)
        -- 0x0002365c LW
        S.R15 = S.mem[(S.R10 + (120))] or 0
        -- 0x00023660 BEQ
        if S.R15 == S.R0 then S.pc = 0x2371c else S.pc = 0x23664 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2365c] = 2

EsoDoom.AotBlocks[0x23664] = function(S)
        -- 0x00023664 LW
        S.R14 = S.mem[(S.R10 + (104))] or 0
        -- 0x00023668 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0002366c ADDI
        S.R16 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00023670 LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x00023674 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00023678 LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002367c LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x00023680 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xffffffdf)
        -- 0x00023684 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00023688 SW
        S.mem[(S.R16 + (104))] = S.R15
        -- 0x0002368c SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x00023690 JAL
        S.R1 = 0x23694
        S.pc = 0x3c0c0
        return
end
EsoDoom.AotBlockInsnCounts[0x23664] = 12

EsoDoom.AotBlocks[0x23684] = function(S)
        -- 0x00023684 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00023688 SW
        S.mem[(S.R16 + (104))] = S.R15
        -- 0x0002368c SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x00023690 JAL
        S.R1 = 0x23694
        S.pc = 0x3c0c0
        return
end
EsoDoom.AotBlockInsnCounts[0x23684] = 4

EsoDoom.AotBlocks[0x23694] = function(S)
        -- 0x00023694 LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x00023698 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002369c LW
        S.R15 = S.mem[(S.R16 + (120))] or 0
        -- 0x000236a0 SW
        S.mem[(S.R16 + (32))] = S.R10
        -- 0x000236a4 LW
        S.R15 = S.mem[(S.R15 + (104))] or 0
        -- 0x000236a8 SLLI
        S.R14 = BitAnd((S.R15 * 8192), 0xFFFFFFFF)
        -- 0x000236ac BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x23720 else S.pc = 0x236b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x23694] = 7

EsoDoom.AotBlocks[0x236b0] = function(S)
        -- 0x000236b0 LUI
        S.R13 = 0x49a000
        -- 0x000236b4 ADDI
        S.R13 = BitAnd((S.R13 + (1528)), 0xFFFFFFFF)
        -- 0x000236b8 LW
        S.R15 = S.mem[(S.R13 + (4))] or 0
        -- 0x000236bc BEQ
        if S.R15 == S.R13 then S.pc = 0x2370c else S.pc = 0x236c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x236b0] = 4

EsoDoom.AotBlocks[0x236c0] = function(S)
        -- 0x000236c0 LUI
        S.R12 = 0x2a000
        -- 0x000236c4 ADDI
        S.R12 = BitAnd((S.R12 + (1948)), 0xFFFFFFFF)
        -- 0x000236c8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000236cc ADDI
        S.R17 = BitAnd((S.R0 + (18)), 0xFFFFFFFF)
        -- 0x000236d0 JAL
        S.pc = 0x236dc
        return
end
EsoDoom.AotBlockInsnCounts[0x236c0] = 5

EsoDoom.AotBlocks[0x236d4] = function(S)
        -- 0x000236d4 LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x000236d8 BEQ
        if S.R15 == S.R13 then S.pc = 0x236f8 else S.pc = 0x236dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x236d4] = 2

EsoDoom.AotBlocks[0x236dc] = function(S)
        -- 0x000236dc LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x000236e0 BNE
        if S.R14 ~= S.R12 then S.pc = 0x236d4 else S.pc = 0x236e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x236dc] = 2

EsoDoom.AotBlocks[0x236e4] = function(S)
        -- 0x000236e4 LW
        S.R14 = S.mem[(S.R15 + (88))] or 0
        -- 0x000236e8 BNE
        if S.R14 ~= S.R17 then S.pc = 0x236d4 else S.pc = 0x236ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x236e4] = 2

EsoDoom.AotBlocks[0x236ec] = function(S)
        -- 0x000236ec LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x000236f0 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x000236f4 BNE
        if S.R15 ~= S.R13 then S.pc = 0x236dc else S.pc = 0x236f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x236ec] = 3

EsoDoom.AotBlocks[0x236f8] = function(S)
        -- 0x000236f8 ADDI
        S.R15 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x000236fc BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2370c else S.pc = 0x23700 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x236f8] = 2

EsoDoom.AotBlocks[0x23700] = function(S)
        -- 0x00023700 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00023704 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00023708 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23700] = 3

EsoDoom.AotBlocks[0x2370c] = function(S)
        -- 0x0002370c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00023710 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00023714 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00023718 JAL
        S.pc = 0x23548
        return
end
EsoDoom.AotBlockInsnCounts[0x2370c] = 4

EsoDoom.AotBlocks[0x2371c] = function(S)
        -- 0x0002371c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2371c] = 1

EsoDoom.AotBlocks[0x23720] = function(S)
        -- 0x00023720 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00023724 JAL
        S.R1 = 0x23728
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x23720] = 2

EsoDoom.AotBlocks[0x23728] = function(S)
        -- 0x00023728 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002372c JAL
        S.R1 = 0x23730
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x23728] = 2

EsoDoom.AotBlocks[0x23730] = function(S)
        -- 0x00023730 LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x00023734 SUB
        S.R11 = BitAnd((S.R8 - S.R10), 0xFFFFFFFF)
        -- 0x00023738 SLLI
        S.R11 = BitAnd((S.R11 * 2097152), 0xFFFFFFFF)
        -- 0x0002373c LW
        S.R15 = S.mem[(S.R16 + (32))] or 0
        -- 0x00023740 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00023744 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x00023748 SW
        S.mem[(S.R16 + (32))] = S.R11
        -- 0x0002374c JAL
        S.pc = 0x236b0
        return
end
EsoDoom.AotBlockInsnCounts[0x23730] = 8

EsoDoom.AotBlocks[0x23750] = function(S)
        -- 0x00023750 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00023754 LW
        S.R14 = S.mem[(S.R10 + (104))] or 0
        -- 0x00023758 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0002375c LUI
        S.R8 = 0x49a000
        -- 0x00023760 ADDI
        S.R8 = BitAnd((S.R8 + (1528)), 0xFFFFFFFF)
        -- 0x00023764 LW
        S.R15 = S.mem[(S.R8 + (4))] or 0
        -- 0x00023768 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0002376c ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xfffffffd)
        -- 0x00023770 SW
        S.mem[(S.R10 + (104))] = S.R14
        -- 0x00023774 LW
        S.R11 = S.mem[(S.R10 + (32))] or 0
        -- 0x00023778 BEQ
        if S.R15 == S.R8 then S.pc = 0x23844 else S.pc = 0x2377c end
        return
end
EsoDoom.AotBlockInsnCounts[0x23750] = 11

EsoDoom.AotBlocks[0x2377c] = function(S)
        -- 0x0002377c LUI
        S.R13 = 0x2a000
        -- 0x00023780 ADDI
        S.R13 = BitAnd((S.R13 + (1948)), 0xFFFFFFFF)
        -- 0x00023784 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00023788 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002378c ADDI
        S.R17 = BitAnd((S.R0 + (18)), 0xFFFFFFFF)
        -- 0x00023790 JAL
        S.pc = 0x2379c
        return
end
EsoDoom.AotBlockInsnCounts[0x2377c] = 6

EsoDoom.AotBlocks[0x23794] = function(S)
        -- 0x00023794 LW
        S.R14 = S.mem[(S.R14 + (4))] or 0
        -- 0x00023798 BEQ
        if S.R14 == S.R8 then S.pc = 0x237b8 else S.pc = 0x2379c end
        return
end
EsoDoom.AotBlockInsnCounts[0x23794] = 2

EsoDoom.AotBlocks[0x2379c] = function(S)
        -- 0x0002379c LW
        S.R12 = S.mem[(S.R14 + (8))] or 0
        -- 0x000237a0 BNE
        if S.R12 ~= S.R13 then S.pc = 0x23794 else S.pc = 0x237a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2379c] = 2

EsoDoom.AotBlocks[0x237a4] = function(S)
        -- 0x000237a4 LW
        S.R12 = S.mem[(S.R14 + (88))] or 0
        -- 0x000237a8 BNE
        if S.R12 ~= S.R17 then S.pc = 0x23794 else S.pc = 0x237ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x237a4] = 2

EsoDoom.AotBlocks[0x237ac] = function(S)
        -- 0x000237ac LW
        S.R14 = S.mem[(S.R14 + (4))] or 0
        -- 0x000237b0 ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x000237b4 BNE
        if S.R14 ~= S.R8 then S.pc = 0x2379c else S.pc = 0x237b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x237ac] = 3

EsoDoom.AotBlocks[0x237b8] = function(S)
        -- 0x000237b8 ADDI
        S.R14 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x000237bc BGE
        do local a = S.R14; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x23844 else S.pc = 0x237c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x237b8] = 2

EsoDoom.AotBlocks[0x237c0] = function(S)
        -- 0x000237c0 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000237c4 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000237c8 ADDI
        S.R17 = BitAnd((S.R0 + (18)), 0xFFFFFFFF)
        -- 0x000237cc JAL
        S.pc = 0x237d8
        return
end
EsoDoom.AotBlockInsnCounts[0x237c0] = 4

EsoDoom.AotBlocks[0x237c4] = function(S)
        -- 0x000237c4 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000237c8 ADDI
        S.R17 = BitAnd((S.R0 + (18)), 0xFFFFFFFF)
        -- 0x000237cc JAL
        S.pc = 0x237d8
        return
end
EsoDoom.AotBlockInsnCounts[0x237c4] = 3

EsoDoom.AotBlocks[0x237d0] = function(S)
        -- 0x000237d0 LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x000237d4 BEQ
        if S.R15 == S.R8 then S.pc = 0x237f4 else S.pc = 0x237d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x237d0] = 2

EsoDoom.AotBlocks[0x237d8] = function(S)
        -- 0x000237d8 LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x000237dc BNE
        if S.R12 ~= S.R13 then S.pc = 0x237d0 else S.pc = 0x237e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x237d8] = 2

EsoDoom.AotBlocks[0x237e0] = function(S)
        -- 0x000237e0 LW
        S.R12 = S.mem[(S.R15 + (88))] or 0
        -- 0x000237e4 BNE
        if S.R12 ~= S.R17 then S.pc = 0x237d0 else S.pc = 0x237e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x237e0] = 2

EsoDoom.AotBlocks[0x237e8] = function(S)
        -- 0x000237e8 LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x000237ec ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x000237f0 BNE
        if S.R15 ~= S.R8 then S.pc = 0x237d8 else S.pc = 0x237f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x237e8] = 3

EsoDoom.AotBlocks[0x237f4] = function(S)
        -- 0x000237f4 ADDI
        S.R15 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x000237f8 BGE
        do local a = S.R15; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2388c else S.pc = 0x237fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x237f4] = 2

EsoDoom.AotBlocks[0x237fc] = function(S)
        -- 0x000237fc ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00023800 ADDI
        S.R16 = BitAnd((S.R0 + (18)), 0xFFFFFFFF)
        -- 0x00023804 JAL
        S.pc = 0x23810
        return
end
EsoDoom.AotBlockInsnCounts[0x237fc] = 3

EsoDoom.AotBlocks[0x23808] = function(S)
        -- 0x00023808 LW
        S.R14 = S.mem[(S.R14 + (4))] or 0
        -- 0x0002380c BEQ
        if S.R14 == S.R8 then S.pc = 0x2382c else S.pc = 0x23810 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23808] = 2

EsoDoom.AotBlocks[0x23810] = function(S)
        -- 0x00023810 LW
        S.R15 = S.mem[(S.R14 + (8))] or 0
        -- 0x00023814 BNE
        if S.R15 ~= S.R13 then S.pc = 0x23808 else S.pc = 0x23818 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23810] = 2

EsoDoom.AotBlocks[0x23818] = function(S)
        -- 0x00023818 LW
        S.R15 = S.mem[(S.R14 + (88))] or 0
        -- 0x0002381c BNE
        if S.R15 ~= S.R16 then S.pc = 0x23808 else S.pc = 0x23820 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23818] = 2

EsoDoom.AotBlocks[0x23820] = function(S)
        -- 0x00023820 LW
        S.R14 = S.mem[(S.R14 + (4))] or 0
        -- 0x00023824 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00023828 BNE
        if S.R14 ~= S.R8 then S.pc = 0x23810 else S.pc = 0x2382c end
        return
end
EsoDoom.AotBlockInsnCounts[0x23820] = 3

EsoDoom.AotBlocks[0x2382c] = function(S)
        -- 0x0002382c ADDI
        S.R15 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x00023830 BGE
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x23874 else S.pc = 0x23834 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2382c] = 2

EsoDoom.AotBlocks[0x23834] = function(S)
        -- 0x00023834 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00023838 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002383c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00023840 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23834] = 4

EsoDoom.AotBlocks[0x23844] = function(S)
        -- 0x00023844 LUI
        S.R15 = 0x40000000
        -- 0x00023848 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0002384c SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00023850 JAL
        S.R1 = 0x23854
        S.pc = 0x23548
        return
end
EsoDoom.AotBlockInsnCounts[0x23844] = 4

EsoDoom.AotBlocks[0x23854] = function(S)
        -- 0x00023854 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00023858 LW
        S.R15 = S.mem[(S.R8 + (4))] or 0
        -- 0x0002385c LW
        S.R11 = S.mem[(S.R10 + (32))] or 0
        -- 0x00023860 BEQ
        if S.R15 == S.R8 then S.pc = 0x2388c else S.pc = 0x23864 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23854] = 4

EsoDoom.AotBlocks[0x23864] = function(S)
        -- 0x00023864 LUI
        S.R13 = 0x2a000
        -- 0x00023868 ADDI
        S.R13 = BitAnd((S.R13 + (1948)), 0xFFFFFFFF)
        -- 0x0002386c ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00023870 JAL
        S.pc = 0x237c4
        return
end
EsoDoom.AotBlockInsnCounts[0x23864] = 4

EsoDoom.AotBlocks[0x23874] = function(S)
        -- 0x00023874 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00023878 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002387c LUI
        S.R15 = 0xc0000000
        -- 0x00023880 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x00023884 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00023888 JAL
        S.pc = 0x23548
        return
end
EsoDoom.AotBlockInsnCounts[0x23874] = 6

EsoDoom.AotBlocks[0x2388c] = function(S)
        -- 0x0002388c LUI
        S.R15 = 0x80000000
        -- 0x00023890 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x00023894 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00023898 JAL
        S.R1 = 0x2389c
        S.pc = 0x23548
        return
end
EsoDoom.AotBlockInsnCounts[0x2388c] = 4

EsoDoom.AotBlocks[0x2389c] = function(S)
        -- 0x0002389c LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x000238a0 LW
        S.R14 = S.mem[(S.R8 + (4))] or 0
        -- 0x000238a4 LW
        S.R11 = S.mem[(S.R10 + (32))] or 0
        -- 0x000238a8 BEQ
        if S.R14 == S.R8 then S.pc = 0x23874 else S.pc = 0x238ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x2389c] = 4

EsoDoom.AotBlocks[0x238ac] = function(S)
        -- 0x000238ac LUI
        S.R13 = 0x2a000
        -- 0x000238b0 ADDI
        S.R13 = BitAnd((S.R13 + (1948)), 0xFFFFFFFF)
        -- 0x000238b4 JAL
        S.pc = 0x237fc
        return
end
EsoDoom.AotBlockInsnCounts[0x238ac] = 3

EsoDoom.AotBlocks[0x238b8] = function(S)
        -- 0x000238b8 LW
        S.R15 = S.mem[(S.R10 + (92))] or 0
        -- 0x000238bc ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000238c0 LW
        S.R15 = S.mem[(S.R15 + (56))] or 0
        -- 0x000238c4 ADDI
        S.R15 = BitAnd((S.R15 + (-59)), 0xFFFFFFFF)
        -- 0x000238c8 BLTU
        if S.R14 < S.R15 then S.pc = 0x238d0 else S.pc = 0x238cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x238b8] = 5

EsoDoom.AotBlocks[0x238cc] = function(S)
        -- 0x000238cc JAL
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x238cc] = 1

EsoDoom.AotBlocks[0x238d0] = function(S)
        -- 0x000238d0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x238d0] = 1

EsoDoom.AotBlocks[0x238d4] = function(S)
        -- 0x000238d4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x238d4] = 1

EsoDoom.AotBlocks[0x238d8] = function(S)
        -- 0x000238d8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x238d8] = 1

EsoDoom.AotBlocks[0x238dc] = function(S)
        -- 0x000238dc LW
        S.R15 = S.mem[(S.R10 + (104))] or 0
        -- 0x000238e0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffd)
        -- 0x000238e4 SW
        S.mem[(S.R10 + (104))] = S.R15
        -- 0x000238e8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x238dc] = 4

EsoDoom.AotBlocks[0x238ec] = function(S)
        -- 0x000238ec LW
        S.R11 = S.mem[(S.R10 + (120))] or 0
        -- 0x000238f0 ADDI
        S.R12 = BitAnd((S.R0 + (128)), 0xFFFFFFFF)
        -- 0x000238f4 JAL
        S.pc = 0x283c0
        return
end
EsoDoom.AotBlockInsnCounts[0x238ec] = 3

EsoDoom.AotBlocks[0x238f8] = function(S)
        -- 0x000238f8 LW
        S.R17 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x000238fc ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00023900 LW
        S.R11 = S.mem[(S.R3 + (-728))] or 0
        -- 0x00023904 BEQ
        if S.R17 == S.R15 then S.pc = 0x23960 else S.pc = 0x23908 end
        return
end
EsoDoom.AotBlockInsnCounts[0x238f8] = 4

EsoDoom.AotBlocks[0x23908] = function(S)
        -- 0x00023908 LW
        S.R13 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x0002390c ADDI
        S.R14 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00023910 LW
        S.R16 = S.mem[(S.R10 + (88))] or 0
        -- 0x00023914 BGEU
        if S.R14 >= S.R13 then S.pc = 0x23940 else S.pc = 0x23918 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23908] = 4

EsoDoom.AotBlocks[0x23918] = function(S)
        -- 0x00023918 LW
        S.R14 = S.mem[(S.R3 + (-724))] or 0
        -- 0x0002391c ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00023920 BEQ
        if S.R14 == S.R13 then S.pc = 0x239dc else S.pc = 0x23924 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23918] = 3

EsoDoom.AotBlocks[0x23924] = function(S)
        -- 0x00023924 BLT
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x239cc else S.pc = 0x23928 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x23924] = 1

EsoDoom.AotBlocks[0x23928] = function(S)
        -- 0x00023928 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002392c BEQ
        if S.R14 == S.R13 then S.pc = 0x23ab8 else S.pc = 0x23930 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23928] = 2

EsoDoom.AotBlocks[0x23930] = function(S)
        -- 0x00023930 BNE
        if S.R14 ~= S.R15 then S.pc = 0x23aac else S.pc = 0x23934 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23930] = 1

EsoDoom.AotBlocks[0x23934] = function(S)
        -- 0x00023934 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00023938 BEQ
        if S.R11 == S.R15 then S.pc = 0x23af4 else S.pc = 0x2393c end
        return
end
EsoDoom.AotBlockInsnCounts[0x23934] = 2

EsoDoom.AotBlocks[0x2393c] = function(S)
        -- 0x0002393c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2393c] = 1

EsoDoom.AotBlocks[0x23940] = function(S)
        -- 0x00023940 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00023944 BNE
        if S.R11 ~= S.R15 then S.pc = 0x2393c else S.pc = 0x23948 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23940] = 2

EsoDoom.AotBlocks[0x23948] = function(S)
        -- 0x00023948 ADDI
        S.R15 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0002394c BNE
        if S.R16 ~= S.R15 then S.pc = 0x2397c else S.pc = 0x23950 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23948] = 2

EsoDoom.AotBlocks[0x23950] = function(S)
        -- 0x00023950 LW
        S.R14 = S.mem[(S.R3 + (-724))] or 0
        -- 0x00023954 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00023958 BEQ
        if S.R14 == S.R15 then S.pc = 0x2397c else S.pc = 0x2395c end
        return
end
EsoDoom.AotBlockInsnCounts[0x23950] = 3

EsoDoom.AotBlocks[0x2395c] = function(S)
        -- 0x0002395c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2395c] = 1

EsoDoom.AotBlocks[0x23960] = function(S)
        -- 0x00023960 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00023964 BNE
        if S.R11 ~= S.R15 then S.pc = 0x2393c else S.pc = 0x23968 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23960] = 2

EsoDoom.AotBlocks[0x23968] = function(S)
        -- 0x00023968 LW
        S.R16 = S.mem[(S.R10 + (88))] or 0
        -- 0x0002396c ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00023970 BEQ
        if S.R16 == S.R15 then S.pc = 0x2397c else S.pc = 0x23974 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23968] = 3

EsoDoom.AotBlocks[0x23974] = function(S)
        -- 0x00023974 ADDI
        S.R15 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x00023978 BNE
        if S.R16 ~= S.R15 then S.pc = 0x2393c else S.pc = 0x2397c end
        return
end
EsoDoom.AotBlockInsnCounts[0x23974] = 2

EsoDoom.AotBlocks[0x2397c] = function(S)
        -- 0x0002397c LUI
        S.R15 = 0x498000
        -- 0x00023980 ADDI
        S.R15 = BitAnd((S.R15 + (980)), 0xFFFFFFFF)
        -- 0x00023984 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00023988 BEQ
        if S.R14 == S.R0 then S.pc = 0x23998 else S.pc = 0x2398c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2397c] = 4

EsoDoom.AotBlocks[0x2398c] = function(S)
        -- 0x0002398c LUI
        S.R14 = 0x498000
        -- 0x00023990 LW
        S.R14 = S.mem[(S.R14 + (-132))] or 0
        -- 0x00023994 BLT
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x239fc else S.pc = 0x23998 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2398c] = 3

EsoDoom.AotBlocks[0x23998] = function(S)
        -- 0x00023998 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x0002399c BEQ
        if S.R14 == S.R0 then S.pc = 0x239ac else S.pc = 0x239a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23998] = 2

EsoDoom.AotBlocks[0x239a0] = function(S)
        -- 0x000239a0 LUI
        S.R14 = 0x498000
        -- 0x000239a4 LW
        S.R14 = S.mem[(S.R14 + (156))] or 0
        -- 0x000239a8 BLT
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x239fc else S.pc = 0x239ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x239a0] = 3

EsoDoom.AotBlocks[0x239ac] = function(S)
        -- 0x000239ac LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x000239b0 BEQ
        if S.R14 == S.R0 then S.pc = 0x239c0 else S.pc = 0x239b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x239ac] = 2

EsoDoom.AotBlocks[0x239b4] = function(S)
        -- 0x000239b4 LUI
        S.R14 = 0x498000
        -- 0x000239b8 LW
        S.R14 = S.mem[(S.R14 + (444))] or 0
        -- 0x000239bc BLT
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x239fc else S.pc = 0x239c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x239b4] = 3

EsoDoom.AotBlocks[0x239c0] = function(S)
        -- 0x000239c0 LW
        S.R15 = S.mem[(S.R15 + (12))] or 0
        -- 0x000239c4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x239f0 else S.pc = 0x239c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x239c0] = 2

EsoDoom.AotBlocks[0x239c8] = function(S)
        -- 0x000239c8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x239c8] = 1

EsoDoom.AotBlocks[0x239cc] = function(S)
        -- 0x000239cc ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000239d0 BNE
        if S.R14 ~= S.R15 then S.pc = 0x23aac else S.pc = 0x239d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x239cc] = 2

EsoDoom.AotBlocks[0x239d4] = function(S)
        -- 0x000239d4 ADDI
        S.R15 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x000239d8 BEQ
        if S.R11 == S.R15 then S.pc = 0x23af4 else S.pc = 0x239dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x239d4] = 2

EsoDoom.AotBlocks[0x239dc] = function(S)
        -- 0x000239dc ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000239e0 BNE
        if S.R11 ~= S.R15 then S.pc = 0x2393c else S.pc = 0x239e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x239dc] = 2

EsoDoom.AotBlocks[0x239e4] = function(S)
        -- 0x000239e4 ADDI
        S.R15 = BitAnd((S.R0 + (19)), 0xFFFFFFFF)
        -- 0x000239e8 BEQ
        if S.R16 == S.R15 then S.pc = 0x2397c else S.pc = 0x239ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x239e4] = 2

EsoDoom.AotBlocks[0x239ec] = function(S)
        -- 0x000239ec JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x239ec] = 1

EsoDoom.AotBlocks[0x239f0] = function(S)
        -- 0x000239f0 LUI
        S.R15 = 0x498000
        -- 0x000239f4 LW
        S.R15 = S.mem[(S.R15 + (732))] or 0
        -- 0x000239f8 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2393c else S.pc = 0x239fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x239f0] = 3

EsoDoom.AotBlocks[0x239fc] = function(S)
        -- 0x000239fc LUI
        S.R13 = 0x49a000
        -- 0x00023a00 ADDI
        S.R13 = BitAnd((S.R13 + (1528)), 0xFFFFFFFF)
        -- 0x00023a04 LW
        S.R15 = S.mem[(S.R13 + (4))] or 0
        -- 0x00023a08 BEQ
        if S.R15 == S.R13 then S.pc = 0x23a44 else S.pc = 0x23a0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x239fc] = 4

EsoDoom.AotBlocks[0x23a0c] = function(S)
        -- 0x00023a0c LUI
        S.R12 = 0x2a000
        -- 0x00023a10 ADDI
        S.R12 = BitAnd((S.R12 + (1948)), 0xFFFFFFFF)
        -- 0x00023a14 JAL
        S.pc = 0x23a20
        return
end
EsoDoom.AotBlockInsnCounts[0x23a0c] = 3

EsoDoom.AotBlocks[0x23a18] = function(S)
        -- 0x00023a18 LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x00023a1c BEQ
        if S.R15 == S.R13 then S.pc = 0x23a44 else S.pc = 0x23a20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23a18] = 2

EsoDoom.AotBlocks[0x23a20] = function(S)
        -- 0x00023a20 LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x00023a24 BNE
        if S.R14 ~= S.R12 then S.pc = 0x23a18 else S.pc = 0x23a28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23a20] = 2

EsoDoom.AotBlocks[0x23a28] = function(S)
        -- 0x00023a28 BEQ
        if S.R10 == S.R15 then S.pc = 0x23a18 else S.pc = 0x23a2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x23a28] = 1

EsoDoom.AotBlocks[0x23a2c] = function(S)
        -- 0x00023a2c LW
        S.R14 = S.mem[(S.R15 + (88))] or 0
        -- 0x00023a30 BNE
        if S.R14 ~= S.R16 then S.pc = 0x23a18 else S.pc = 0x23a34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23a2c] = 2

EsoDoom.AotBlocks[0x23a34] = function(S)
        -- 0x00023a34 LW
        S.R14 = S.mem[(S.R15 + (108))] or 0
        -- 0x00023a38 BLT
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2393c else S.pc = 0x23a3c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x23a34] = 2

EsoDoom.AotBlocks[0x23a3c] = function(S)
        -- 0x00023a3c LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x00023a40 BNE
        if S.R15 ~= S.R13 then S.pc = 0x23a20 else S.pc = 0x23a44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23a3c] = 2

EsoDoom.AotBlocks[0x23a44] = function(S)
        -- 0x00023a44 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x00023a48 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x00023a4c ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00023a50 BEQ
        if S.R17 == S.R15 then S.pc = 0x23a98 else S.pc = 0x23a54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23a44] = 4

EsoDoom.AotBlocks[0x23a54] = function(S)
        -- 0x00023a54 LW
        S.R15 = S.mem[(S.R3 + (-724))] or 0
        -- 0x00023a58 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00023a5c BEQ
        if S.R15 == S.R14 then S.pc = 0x23a78 else S.pc = 0x23a60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23a54] = 3

EsoDoom.AotBlocks[0x23a60] = function(S)
        -- 0x00023a60 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00023a64 BNE
        if S.R15 ~= S.R14 then S.pc = 0x23aa0 else S.pc = 0x23a68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23a60] = 2

EsoDoom.AotBlocks[0x23a68] = function(S)
        -- 0x00023a68 ADDI
        S.R15 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00023a6c BEQ
        if S.R11 == S.R15 then S.pc = 0x23b00 else S.pc = 0x23a70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23a68] = 2

EsoDoom.AotBlocks[0x23a70] = function(S)
        -- 0x00023a70 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00023a74 BNE
        if S.R11 ~= S.R15 then S.pc = 0x23aa0 else S.pc = 0x23a78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23a70] = 2

EsoDoom.AotBlocks[0x23a78] = function(S)
        -- 0x00023a78 ADDI
        S.R15 = BitAnd((S.R0 + (666)), 0xFFFFFFFF)
        -- 0x00023a7c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00023a80 ADDI
        S.R10 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x00023a84 SH
        do local a = S.R2 + (20)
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
        -- 0x00023a88 JAL
        S.R1 = 0x23a8c
        S.pc = 0x24200
        return
end
EsoDoom.AotBlockInsnCounts[0x23a78] = 5

EsoDoom.AotBlocks[0x23a8c] = function(S)
        -- 0x00023a8c LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00023a90 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00023a94 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23a8c] = 3

EsoDoom.AotBlocks[0x23a98] = function(S)
        -- 0x00023a98 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00023a9c BEQ
        if S.R11 == S.R15 then S.pc = 0x23acc else S.pc = 0x23aa0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23a98] = 2

EsoDoom.AotBlocks[0x23aa0] = function(S)
        -- 0x00023aa0 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00023aa4 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00023aa8 JAL
        S.pc = 0x17fa4
        return
end
EsoDoom.AotBlockInsnCounts[0x23aa0] = 3

EsoDoom.AotBlocks[0x23aac] = function(S)
        -- 0x00023aac ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00023ab0 BEQ
        if S.R11 == S.R15 then S.pc = 0x2397c else S.pc = 0x23ab4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23aac] = 2

EsoDoom.AotBlocks[0x23ab4] = function(S)
        -- 0x00023ab4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23ab4] = 1

EsoDoom.AotBlocks[0x23ab8] = function(S)
        -- 0x00023ab8 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00023abc BNE
        if S.R11 ~= S.R15 then S.pc = 0x2393c else S.pc = 0x23ac0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23ab8] = 2

EsoDoom.AotBlocks[0x23ac0] = function(S)
        -- 0x00023ac0 ADDI
        S.R15 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x00023ac4 BEQ
        if S.R16 == S.R15 then S.pc = 0x2397c else S.pc = 0x23ac8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23ac0] = 2

EsoDoom.AotBlocks[0x23ac8] = function(S)
        -- 0x00023ac8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23ac8] = 1

EsoDoom.AotBlocks[0x23acc] = function(S)
        -- 0x00023acc ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00023ad0 BEQ
        if S.R16 == S.R15 then S.pc = 0x23a78 else S.pc = 0x23ad4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23acc] = 2

EsoDoom.AotBlocks[0x23ad4] = function(S)
        -- 0x00023ad4 ADDI
        S.R15 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x00023ad8 BNE
        if S.R16 ~= S.R15 then S.pc = 0x23aa0 else S.pc = 0x23adc end
        return
end
EsoDoom.AotBlockInsnCounts[0x23ad4] = 2

EsoDoom.AotBlocks[0x23adc] = function(S)
        -- 0x00023adc ADDI
        S.R15 = BitAnd((S.R0 + (667)), 0xFFFFFFFF)
        -- 0x00023ae0 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00023ae4 ADDI
        S.R10 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x00023ae8 SH
        do local a = S.R2 + (20)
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
        -- 0x00023aec JAL
        S.R1 = 0x23af0
        S.pc = 0x24200
        return
end
EsoDoom.AotBlockInsnCounts[0x23adc] = 5

EsoDoom.AotBlocks[0x23af0] = function(S)
        -- 0x00023af0 JAL
        S.pc = 0x23a8c
        return
end
EsoDoom.AotBlockInsnCounts[0x23af0] = 1

EsoDoom.AotBlocks[0x23af4] = function(S)
        -- 0x00023af4 ADDI
        S.R15 = BitAnd((S.R0 + (21)), 0xFFFFFFFF)
        -- 0x00023af8 BEQ
        if S.R16 == S.R15 then S.pc = 0x2397c else S.pc = 0x23afc end
        return
end
EsoDoom.AotBlockInsnCounts[0x23af4] = 2

EsoDoom.AotBlocks[0x23afc] = function(S)
        -- 0x00023afc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23afc] = 1

EsoDoom.AotBlocks[0x23b00] = function(S)
        -- 0x00023b00 ADDI
        S.R15 = BitAnd((S.R0 + (666)), 0xFFFFFFFF)
        -- 0x00023b04 ADDI
        S.R10 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x00023b08 SH
        do local a = S.R2 + (20)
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
        -- 0x00023b0c JAL
        S.R1 = 0x23b10
        S.pc = 0x1fb50
        return
end
EsoDoom.AotBlockInsnCounts[0x23b00] = 4

EsoDoom.AotBlocks[0x23b10] = function(S)
        -- 0x00023b10 JAL
        S.pc = 0x23a8c
        return
end
EsoDoom.AotBlockInsnCounts[0x23b10] = 1

EsoDoom.AotBlocks[0x23b14] = function(S)
        -- 0x00023b14 JAL
        S.pc = 0x2149c
        return
end
EsoDoom.AotBlockInsnCounts[0x23b14] = 1

EsoDoom.AotBlocks[0x23b18] = function(S)
        -- 0x00023b18 JAL
        S.pc = 0x2149c
        return
end
EsoDoom.AotBlockInsnCounts[0x23b18] = 1

EsoDoom.AotBlocks[0x23b1c] = function(S)
        -- 0x00023b1c JAL
        S.pc = 0x2149c
        return
end
EsoDoom.AotBlockInsnCounts[0x23b1c] = 1

EsoDoom.AotBlocks[0x23b20] = function(S)
        -- 0x00023b20 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23b20] = 1

EsoDoom.AotBlocks[0x23b24] = function(S)
        -- 0x00023b24 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23b24] = 1

EsoDoom.AotBlocks[0x23b28] = function(S)
        -- 0x00023b28 JAL
        S.pc = 0x2c1ec
        return
end
EsoDoom.AotBlockInsnCounts[0x23b28] = 1

EsoDoom.AotBlocks[0x23b2c] = function(S)
        -- 0x00023b2c LUI
        S.R13 = 0x49a000
        -- 0x00023b30 ADDI
        S.R13 = BitAnd((S.R13 + (1528)), 0xFFFFFFFF)
        -- 0x00023b34 LW
        S.R15 = S.mem[(S.R13 + (4))] or 0
        -- 0x00023b38 SW
        S.mem[(S.R3 + (-468))] = S.R0
        -- 0x00023b3c SW
        S.mem[(S.R3 + (-472))] = S.R0
        -- 0x00023b40 BEQ
        if S.R15 == S.R13 then S.pc = 0x23ba0 else S.pc = 0x23b44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23b2c] = 6

EsoDoom.AotBlocks[0x23b44] = function(S)
        -- 0x00023b44 LUI
        S.R12 = 0x2a000
        -- 0x00023b48 LUI
        S.R16 = 0x499000
        -- 0x00023b4c ADDI
        S.R12 = BitAnd((S.R12 + (1948)), 0xFFFFFFFF)
        -- 0x00023b50 ADDI
        S.R16 = BitAnd((S.R16 + (-812)), 0xFFFFFFFF)
        -- 0x00023b54 ADDI
        S.R17 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00023b58 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00023b5c ADDI
        S.R10 = BitAnd((S.R0 + (27)), 0xFFFFFFFF)
        -- 0x00023b60 JAL
        S.pc = 0x23b6c
        return
end
EsoDoom.AotBlockInsnCounts[0x23b44] = 8

EsoDoom.AotBlocks[0x23b64] = function(S)
        -- 0x00023b64 LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x00023b68 BEQ
        if S.R15 == S.R13 then S.pc = 0x23b98 else S.pc = 0x23b6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x23b64] = 2

EsoDoom.AotBlocks[0x23b6c] = function(S)
        -- 0x00023b6c LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x00023b70 BNE
        if S.R14 ~= S.R12 then S.pc = 0x23b64 else S.pc = 0x23b74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23b6c] = 2

EsoDoom.AotBlocks[0x23b74] = function(S)
        -- 0x00023b74 LW
        S.R14 = S.mem[(S.R15 + (88))] or 0
        -- 0x00023b78 BNE
        if S.R14 ~= S.R10 then S.pc = 0x23b64 else S.pc = 0x23b7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x23b74] = 2

EsoDoom.AotBlocks[0x23b7c] = function(S)
        -- 0x00023b7c SLLI
        S.R14 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x00023b80 ADD
        S.R14 = BitAnd((S.R16 + S.R14), 0xFFFFFFFF)
        -- 0x00023b84 SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x00023b88 LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x00023b8c ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00023b90 ADDI
        S.R17 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00023b94 BNE
        if S.R15 ~= S.R13 then S.pc = 0x23b6c else S.pc = 0x23b98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23b7c] = 7

EsoDoom.AotBlocks[0x23b98] = function(S)
        -- 0x00023b98 BEQ
        if S.R17 == S.R0 then S.pc = 0x23ba0 else S.pc = 0x23b9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x23b98] = 1

EsoDoom.AotBlocks[0x23b9c] = function(S)
        -- 0x00023b9c SW
        S.mem[(S.R3 + (-468))] = S.R11
        -- 0x00023ba0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23b9c] = 2

EsoDoom.AotBlocks[0x23ba0] = function(S)
        -- 0x00023ba0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23ba0] = 1

EsoDoom.AotBlocks[0x23ba4] = function(S)
        -- 0x00023ba4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23ba4] = 1

EsoDoom.AotBlocks[0x23ba8] = function(S)
        -- 0x00023ba8 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00023bac SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00023bb0 LW
        S.R9 = S.mem[(S.R10 + (12))] or 0
        -- 0x00023bb4 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00023bb8 LUI
        S.R15 = 0xff3c0000
        -- 0x00023bbc LUI
        S.R18 = 0x1400000
        -- 0x00023bc0 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00023bc4 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x00023bc8 SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x00023bcc SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00023bd0 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00023bd4 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00023bd8 ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00023bdc ADDI
        S.R18 = BitAnd((S.R18 + (-1)), 0xFFFFFFFF)
        -- 0x00023be0 LUI
        S.R20 = 0xfec00000
        -- 0x00023be4 LUI
        S.R19 = 0x80000
        -- 0x00023be8 LW
        S.R8 = S.mem[(S.R21 + (16))] or 0
        -- 0x00023bec JAL
        S.R1 = 0x23bf0
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x23ba8] = 18

EsoDoom.AotBlocks[0x23be8] = function(S)
        -- 0x00023be8 LW
        S.R8 = S.mem[(S.R21 + (16))] or 0
        -- 0x00023bec JAL
        S.R1 = 0x23bf0
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x23be8] = 2

EsoDoom.AotBlocks[0x23bf0] = function(S)
        -- 0x00023bf0 SLLI
        S.R12 = BitAnd((S.R10 * 131072), 0xFFFFFFFF)
        -- 0x00023bf4 ADD
        S.R8 = BitAnd((S.R8 + S.R20), 0xFFFFFFFF)
        -- 0x00023bf8 ADDI
        S.R12 = BitAnd((S.R12 + (128)), 0xFFFFFFFF)
        -- 0x00023bfc ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00023c00 ADDI
        S.R13 = BitAnd((S.R0 + (33)), 0xFFFFFFFF)
        -- 0x00023c04 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00023c08 JAL
        S.R1 = 0x23c0c
        S.pc = 0x29954
        return
end
EsoDoom.AotBlockInsnCounts[0x23bf0] = 7

EsoDoom.AotBlocks[0x23c0c] = function(S)
        -- 0x00023c0c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00023c10 JAL
        S.R1 = 0x23c14
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x23c0c] = 2

EsoDoom.AotBlocks[0x23c14] = function(S)
        -- 0x00023c14 SLLI
        S.R10 = BitAnd((S.R10 * 512), 0xFFFFFFFF)
        -- 0x00023c18 SW
        S.mem[(S.R8 + (80))] = S.R10
        -- 0x00023c1c ADDI
        S.R11 = BitAnd((S.R0 + (799)), 0xFFFFFFFF)
        -- 0x00023c20 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00023c24 JAL
        S.R1 = 0x23c28
        S.pc = 0x29bac
        return
end
EsoDoom.AotBlockInsnCounts[0x23c14] = 5

EsoDoom.AotBlocks[0x23c28] = function(S)
        -- 0x00023c28 JAL
        S.R1 = 0x23c2c
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x23c28] = 1

EsoDoom.AotBlocks[0x23c2c] = function(S)
        -- 0x00023c2c LW
        S.R15 = S.mem[(S.R8 + (96))] or 0
        -- 0x00023c30 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0x7)
        -- 0x00023c34 ADD
        S.R9 = BitAnd((S.R9 + S.R19), 0xFFFFFFFF)
        -- 0x00023c38 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00023c3c BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x23c44 else S.pc = 0x23c40 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x23c2c] = 5

EsoDoom.AotBlocks[0x23c30] = function(S)
        -- 0x00023c30 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0x7)
        -- 0x00023c34 ADD
        S.R9 = BitAnd((S.R9 + S.R19), 0xFFFFFFFF)
        -- 0x00023c38 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00023c3c BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x23c44 else S.pc = 0x23c40 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x23c30] = 4

EsoDoom.AotBlocks[0x23c40] = function(S)
        -- 0x00023c40 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00023c44 SW
        S.mem[(S.R8 + (96))] = S.R15
        -- 0x00023c48 LW
        S.R15 = S.mem[(S.R21 + (12))] or 0
        -- 0x00023c4c ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x00023c50 BGE
        do local a = S.R15; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x23be8 else S.pc = 0x23c54 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x23c40] = 5

EsoDoom.AotBlocks[0x23c44] = function(S)
        -- 0x00023c44 SW
        S.mem[(S.R8 + (96))] = S.R15
        -- 0x00023c48 LW
        S.R15 = S.mem[(S.R21 + (12))] or 0
        -- 0x00023c4c ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x00023c50 BGE
        do local a = S.R15; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x23be8 else S.pc = 0x23c54 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x23c44] = 4

EsoDoom.AotBlocks[0x23c54] = function(S)
        -- 0x00023c54 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00023c58 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00023c5c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00023c60 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00023c64 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00023c68 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00023c6c LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x00023c70 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00023c74 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23c54] = 9

EsoDoom.AotBlocks[0x23c78] = function(S)
        -- 0x00023c78 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00023c7c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00023c80 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00023c84 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x00023c88 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x00023c8c LW
        S.R9 = S.mem[(S.R10 + (12))] or 0
        -- 0x00023c90 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00023c94 JAL
        S.R1 = 0x23c98
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x23c78] = 8

EsoDoom.AotBlocks[0x23c98] = function(S)
        -- 0x00023c98 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00023c9c JAL
        S.R1 = 0x23ca0
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x23c98] = 2

EsoDoom.AotBlocks[0x23ca0] = function(S)
        -- 0x00023ca0 SUB
        S.R10 = BitAnd((S.R18 - S.R10), 0xFFFFFFFF)
        -- 0x00023ca4 LW
        S.R8 = S.mem[(S.R8 + (16))] or 0
        -- 0x00023ca8 SLLI
        S.R10 = BitAnd((S.R10 * 2048), 0xFFFFFFFF)
        -- 0x00023cac ADD
        S.R9 = BitAnd((S.R10 + S.R9), 0xFFFFFFFF)
        -- 0x00023cb0 JAL
        S.R1 = 0x23cb4
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x23ca0] = 5

EsoDoom.AotBlocks[0x23cb4] = function(S)
        -- 0x00023cb4 SLLI
        S.R12 = BitAnd((S.R10 * 131072), 0xFFFFFFFF)
        -- 0x00023cb8 ADDI
        S.R12 = BitAnd((S.R12 + (128)), 0xFFFFFFFF)
        -- 0x00023cbc ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00023cc0 ADDI
        S.R13 = BitAnd((S.R0 + (33)), 0xFFFFFFFF)
        -- 0x00023cc4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00023cc8 JAL
        S.R1 = 0x23ccc
        S.pc = 0x29954
        return
end
EsoDoom.AotBlockInsnCounts[0x23cb4] = 6

EsoDoom.AotBlocks[0x23ccc] = function(S)
        -- 0x00023ccc ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00023cd0 JAL
        S.R1 = 0x23cd4
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x23ccc] = 2

EsoDoom.AotBlocks[0x23cd4] = function(S)
        -- 0x00023cd4 SLLI
        S.R10 = BitAnd((S.R10 * 512), 0xFFFFFFFF)
        -- 0x00023cd8 SW
        S.mem[(S.R8 + (80))] = S.R10
        -- 0x00023cdc ADDI
        S.R11 = BitAnd((S.R0 + (799)), 0xFFFFFFFF)
        -- 0x00023ce0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00023ce4 JAL
        S.R1 = 0x23ce8
        S.pc = 0x29bac
        return
end
EsoDoom.AotBlockInsnCounts[0x23cd4] = 5

EsoDoom.AotBlocks[0x23ce0] = function(S)
        -- 0x00023ce0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00023ce4 JAL
        S.R1 = 0x23ce8
        S.pc = 0x29bac
        return
end
EsoDoom.AotBlockInsnCounts[0x23ce0] = 2

EsoDoom.AotBlocks[0x23ce8] = function(S)
        -- 0x00023ce8 JAL
        S.R1 = 0x23cec
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x23ce8] = 1

EsoDoom.AotBlocks[0x23cec] = function(S)
        -- 0x00023cec LW
        S.R15 = S.mem[(S.R8 + (96))] or 0
        -- 0x00023cf0 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0x7)
        -- 0x00023cf4 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00023cf8 BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x23d00 else S.pc = 0x23cfc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x23cec] = 4

EsoDoom.AotBlocks[0x23cfc] = function(S)
        -- 0x00023cfc ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00023d00 SW
        S.mem[(S.R8 + (96))] = S.R15
        -- 0x00023d04 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00023d08 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00023d0c LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00023d10 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x00023d14 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00023d18 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23cfc] = 8

EsoDoom.AotBlocks[0x23d00] = function(S)
        -- 0x00023d00 SW
        S.mem[(S.R8 + (96))] = S.R15
        -- 0x00023d04 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00023d08 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00023d0c LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00023d10 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x00023d14 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00023d18 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23d00] = 7

EsoDoom.AotBlocks[0x23d1c] = function(S)
        -- 0x00023d1c JAL
        S.pc = 0x17fa4
        return
end
EsoDoom.AotBlockInsnCounts[0x23d1c] = 1

EsoDoom.AotBlocks[0x23d20] = function(S)
        -- 0x00023d20 LW
        S.R14 = S.mem[(S.R3 + (-476))] or 0
        -- 0x00023d24 LW
        S.R13 = S.mem[(S.R3 + (-716))] or 0
        -- 0x00023d28 XORI
        S.R12 = BitAnd(EsoDoom.BitXor(S.R14, 0x1), 0xFFFFFFFF)
        -- 0x00023d2c SW
        S.mem[(S.R3 + (-476))] = S.R12
        -- 0x00023d30 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00023d34 BLT
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x23d3c else S.pc = 0x23d38 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x23d20] = 6

EsoDoom.AotBlocks[0x23d38] = function(S)
        -- 0x00023d38 BEQ
        if S.R14 == S.R15 then S.pc = 0x23db8 else S.pc = 0x23d3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x23d38] = 1

EsoDoom.AotBlocks[0x23d3c] = function(S)
        -- 0x00023d3c LW
        S.R13 = S.mem[(S.R3 + (-472))] or 0
        -- 0x00023d40 LW
        S.R12 = S.mem[(S.R3 + (-468))] or 0
        -- 0x00023d44 ADDI
        S.R16 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00023d48 LUI
        S.R15 = 0x499000
        -- 0x00023d4c REM
        do local a = S.R16; local b = S.R12; local r
          if b == 0 then r = a
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local rem = a % b
            if rem < 0 then rem = rem + 0x100000000 end
            r = rem
          end
          S.R16 = r end
        -- 0x00023d50 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00023d54 ADDI
        S.R15 = BitAnd((S.R15 + (-812)), 0xFFFFFFFF)
        -- 0x00023d58 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00023d5c LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00023d60 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00023d64 ADDI
        S.R12 = BitAnd((S.R0 + (28)), 0xFFFFFFFF)
        -- 0x00023d68 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00023d6c SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x00023d70 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00023d74 SW
        S.mem[(S.R3 + (-472))] = S.R16
        -- 0x00023d78 JAL
        S.R1 = 0x23d7c
        S.pc = 0x2b348
        return
end
EsoDoom.AotBlockInsnCounts[0x23d3c] = 16

EsoDoom.AotBlocks[0x23d7c] = function(S)
        -- 0x00023d7c LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x00023d80 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00023d84 LW
        S.R13 = S.mem[(S.R10 + (76))] or 0
        -- 0x00023d88 LW
        S.R12 = S.mem[(S.R14 + (16))] or 0
        -- 0x00023d8c LW
        S.R15 = S.mem[(S.R11 + (16))] or 0
        -- 0x00023d90 LW
        S.R14 = S.mem[(S.R10 + (100))] or 0
        -- 0x00023d94 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00023d98 SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00023d9c DIV
        do local a = S.R15; local b = S.R13; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R15 = r end
        -- 0x00023da0 LW
        S.R14 = S.mem[(S.R14 + (8))] or 0
        -- 0x00023da4 SW
        S.mem[(S.R10 + (120))] = S.R11
        -- 0x00023da8 DIV
        do local a = S.R15; local b = S.R14; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R15 = r end
        -- 0x00023dac SW
        S.mem[(S.R10 + (124))] = S.R15
        -- 0x00023db0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00023db4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23d7c] = 15

EsoDoom.AotBlocks[0x23db8] = function(S)
        -- 0x00023db8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23db8] = 1

EsoDoom.AotBlocks[0x23dbc] = function(S)
        -- 0x00023dbc LW
        S.R15 = S.mem[(S.R10 + (124))] or 0
        -- 0x00023dc0 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00023dc4 SW
        S.mem[(S.R10 + (124))] = S.R15
        -- 0x00023dc8 BEQ
        if S.R15 == S.R0 then S.pc = 0x23dd0 else S.pc = 0x23dcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x23dbc] = 4

EsoDoom.AotBlocks[0x23dcc] = function(S)
        -- 0x00023dcc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23dcc] = 1

EsoDoom.AotBlocks[0x23dd0] = function(S)
        -- 0x00023dd0 JAL
        S.pc = 0x20310
        return
end
EsoDoom.AotBlockInsnCounts[0x23dd0] = 1

EsoDoom.AotBlocks[0x23dd4] = function(S)
        -- 0x00023dd4 LW
        S.R15 = S.mem[(S.R10 + (124))] or 0
        -- 0x00023dd8 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00023ddc SW
        S.mem[(S.R10 + (124))] = S.R15
        -- 0x00023de0 BEQ
        if S.R15 == S.R0 then S.pc = 0x23de8 else S.pc = 0x23de4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23dd4] = 4

EsoDoom.AotBlocks[0x23de4] = function(S)
        -- 0x00023de4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23de4] = 1

EsoDoom.AotBlocks[0x23de8] = function(S)
        -- 0x00023de8 JAL
        S.pc = 0x20310
        return
end
EsoDoom.AotBlockInsnCounts[0x23de8] = 1

EsoDoom.AotBlocks[0x23dec] = function(S)
        -- 0x00023dec JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23dec] = 1

EsoDoom.AotBlocks[0x23df0] = function(S)
        -- 0x00023df0 LW
        S.R12 = S.mem[(S.R10 + (24))] or 0
        -- 0x00023df4 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00023df8 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00023dfc SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00023e00 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00023e04 LW
        S.R13 = S.mem[(S.R15 + (20))] or 0
        -- 0x00023e08 LW
        S.R14 = S.mem[(S.R15 + (40))] or 0
        -- 0x00023e0c LW
        S.R16 = S.mem[(S.R15 + (36))] or 0
        -- 0x00023e10 LW
        S.R11 = S.mem[(S.R15 + (16))] or 0
        -- 0x00023e14 BEQ
        if S.R12 == S.R10 then S.pc = 0x23e68 else S.pc = 0x23e18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23df0] = 10

EsoDoom.AotBlocks[0x23e18] = function(S)
        -- 0x00023e18 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00023e1c BNE
        if S.R12 ~= S.R10 then S.pc = 0x23e5c else S.pc = 0x23e20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23e18] = 2

EsoDoom.AotBlocks[0x23e20] = function(S)
        -- 0x00023e20 LW
        S.R17 = S.mem[(S.R13 + (0))] or 0
        -- 0x00023e24 ADD
        S.R14 = BitAnd((S.R14 + S.R17), 0xFFFFFFFF)
        -- 0x00023e28 BLT
        do local a = S.R16; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x23ec0 else S.pc = 0x23e2c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x23e20] = 3

EsoDoom.AotBlocks[0x23e2c] = function(S)
        -- 0x00023e2c SW
        S.mem[(S.R13 + (0))] = S.R14
        -- 0x00023e30 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00023e34 SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x00023e38 SW
        S.mem[(S.R2 + (20))] = S.R12
        -- 0x00023e3c SW
        S.mem[(S.R2 + (16))] = S.R11
        -- 0x00023e40 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00023e44 JAL
        S.R1 = 0x23e48
        S.pc = 0x28494
        return
end
EsoDoom.AotBlockInsnCounts[0x23e2c] = 7

EsoDoom.AotBlocks[0x23e48] = function(S)
        -- 0x00023e48 LW
        S.R12 = S.mem[(S.R2 + (20))] or 0
        -- 0x00023e4c LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00023e50 LW
        S.R11 = S.mem[(S.R2 + (16))] or 0
        -- 0x00023e54 LW
        S.R17 = S.mem[(S.R2 + (24))] or 0
        -- 0x00023e58 BEQ
        if S.R10 == S.R12 then S.pc = 0x23ea8 else S.pc = 0x23e5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x23e48] = 5

EsoDoom.AotBlocks[0x23e5c] = function(S)
        -- 0x00023e5c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00023e60 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00023e64 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23e5c] = 3

EsoDoom.AotBlocks[0x23e68] = function(S)
        -- 0x00023e68 LW
        S.R12 = S.mem[(S.R13 + (0))] or 0
        -- 0x00023e6c SUB
        S.R14 = BitAnd((S.R12 - S.R14), 0xFFFFFFFF)
        -- 0x00023e70 BLT
        do local a = S.R14; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x23f54 else S.pc = 0x23e74 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x23e68] = 3

EsoDoom.AotBlocks[0x23e74] = function(S)
        -- 0x00023e74 SW
        S.mem[(S.R13 + (0))] = S.R14
        -- 0x00023e78 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00023e7c SW
        S.mem[(S.R2 + (20))] = S.R12
        -- 0x00023e80 SW
        S.mem[(S.R2 + (16))] = S.R11
        -- 0x00023e84 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00023e88 JAL
        S.R1 = 0x23e8c
        S.pc = 0x28494
        return
end
EsoDoom.AotBlockInsnCounts[0x23e74] = 6

EsoDoom.AotBlocks[0x23e8c] = function(S)
        -- 0x00023e8c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00023e90 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00023e94 LW
        S.R11 = S.mem[(S.R2 + (16))] or 0
        -- 0x00023e98 LW
        S.R12 = S.mem[(S.R2 + (20))] or 0
        -- 0x00023e9c BNE
        if S.R10 ~= S.R15 then S.pc = 0x23e5c else S.pc = 0x23ea0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23e8c] = 5

EsoDoom.AotBlocks[0x23ea0] = function(S)
        -- 0x00023ea0 SW
        S.mem[(S.R13 + (0))] = S.R12
        -- 0x00023ea4 JAL
        S.pc = 0x23eb0
        return
end
EsoDoom.AotBlockInsnCounts[0x23ea0] = 2

EsoDoom.AotBlocks[0x23ea8] = function(S)
        -- 0x00023ea8 BEQ
        if S.R11 == S.R10 then S.pc = 0x23e5c else S.pc = 0x23eac end
        return
end
EsoDoom.AotBlockInsnCounts[0x23ea8] = 1

EsoDoom.AotBlocks[0x23eac] = function(S)
        -- 0x00023eac SW
        S.mem[(S.R13 + (0))] = S.R17
        -- 0x00023eb0 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00023eb4 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00023eb8 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00023ebc JAL
        S.pc = 0x28494
        return
end
EsoDoom.AotBlockInsnCounts[0x23eac] = 5

EsoDoom.AotBlocks[0x23eb0] = function(S)
        -- 0x00023eb0 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00023eb4 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00023eb8 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00023ebc JAL
        S.pc = 0x28494
        return
end
EsoDoom.AotBlockInsnCounts[0x23eb0] = 4

EsoDoom.AotBlocks[0x23ec0] = function(S)
        -- 0x00023ec0 SW
        S.mem[(S.R13 + (0))] = S.R16
        -- 0x00023ec4 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00023ec8 SW
        S.mem[(S.R2 + (28))] = S.R15
        -- 0x00023ecc SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x00023ed0 SW
        S.mem[(S.R2 + (20))] = S.R12
        -- 0x00023ed4 SW
        S.mem[(S.R2 + (16))] = S.R11
        -- 0x00023ed8 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00023edc JAL
        S.R1 = 0x23ee0
        S.pc = 0x28494
        return
end
EsoDoom.AotBlockInsnCounts[0x23ec0] = 8

EsoDoom.AotBlocks[0x23ee0] = function(S)
        -- 0x00023ee0 LW
        S.R12 = S.mem[(S.R2 + (20))] or 0
        -- 0x00023ee4 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00023ee8 LW
        S.R11 = S.mem[(S.R2 + (16))] or 0
        -- 0x00023eec LW
        S.R17 = S.mem[(S.R2 + (24))] or 0
        -- 0x00023ef0 LW
        S.R15 = S.mem[(S.R2 + (28))] or 0
        -- 0x00023ef4 BEQ
        if S.R10 == S.R12 then S.pc = 0x23fa0 else S.pc = 0x23ef8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23ee0] = 6

EsoDoom.AotBlocks[0x23ef8] = function(S)
        -- 0x00023ef8 LW
        S.R13 = S.mem[(S.R15 + (20))] or 0
        -- 0x00023efc LW
        S.R14 = S.mem[(S.R15 + (24))] or 0
        -- 0x00023f00 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00023f04 SW
        S.mem[(S.R13 + (76))] = S.R0
        -- 0x00023f08 BEQ
        if S.R14 == S.R12 then S.pc = 0x23f24 else S.pc = 0x23f0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x23ef8] = 5

EsoDoom.AotBlocks[0x23f0c] = function(S)
        -- 0x00023f0c ADDI
        S.R12 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00023f10 BEQ
        if S.R14 == S.R12 then S.pc = 0x23f44 else S.pc = 0x23f14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23f0c] = 2

EsoDoom.AotBlocks[0x23f14] = function(S)
        -- 0x00023f14 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00023f18 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00023f1c ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00023f20 JAL
        S.pc = 0x38f50
        return
end
EsoDoom.AotBlockInsnCounts[0x23f14] = 4

EsoDoom.AotBlocks[0x23f24] = function(S)
        -- 0x00023f24 LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x00023f28 ADDI
        S.R14 = BitAnd((S.R0 + (11)), 0xFFFFFFFF)
        -- 0x00023f2c BNE
        if S.R12 ~= S.R14 then S.pc = 0x23f14 else S.pc = 0x23f30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23f24] = 3

EsoDoom.AotBlocks[0x23f30] = function(S)
        -- 0x00023f30 LW
        S.R12 = S.mem[(S.R15 + (28))] or 0
        -- 0x00023f34 LHU
        do local a = S.R15 + (32); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R14 = h end
        -- 0x00023f38 SH
        do local a = S.R13 + (14)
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
        -- 0x00023f3c SH
        do local a = S.R13 + (8)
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
        -- 0x00023f40 JAL
        S.pc = 0x23f14
        return
end
EsoDoom.AotBlockInsnCounts[0x23f30] = 5

EsoDoom.AotBlocks[0x23f44] = function(S)
        -- 0x00023f44 LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x00023f48 ADDI
        S.R14 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00023f4c BNE
        if S.R12 ~= S.R14 then S.pc = 0x23f14 else S.pc = 0x23f50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23f44] = 3

EsoDoom.AotBlocks[0x23f50] = function(S)
        -- 0x00023f50 JAL
        S.pc = 0x23f30
        return
end
EsoDoom.AotBlockInsnCounts[0x23f50] = 1

EsoDoom.AotBlocks[0x23f54] = function(S)
        -- 0x00023f54 SW
        S.mem[(S.R13 + (0))] = S.R16
        -- 0x00023f58 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00023f5c SW
        S.mem[(S.R2 + (24))] = S.R15
        -- 0x00023f60 SW
        S.mem[(S.R2 + (20))] = S.R12
        -- 0x00023f64 SW
        S.mem[(S.R2 + (16))] = S.R11
        -- 0x00023f68 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00023f6c JAL
        S.R1 = 0x23f70
        S.pc = 0x28494
        return
end
EsoDoom.AotBlockInsnCounts[0x23f54] = 7

EsoDoom.AotBlocks[0x23f70] = function(S)
        -- 0x00023f70 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00023f74 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00023f78 LW
        S.R11 = S.mem[(S.R2 + (16))] or 0
        -- 0x00023f7c LW
        S.R12 = S.mem[(S.R2 + (20))] or 0
        -- 0x00023f80 LW
        S.R15 = S.mem[(S.R2 + (24))] or 0
        -- 0x00023f84 BNE
        if S.R10 ~= S.R14 then S.pc = 0x23ef8 else S.pc = 0x23f88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23f70] = 6

EsoDoom.AotBlocks[0x23f88] = function(S)
        -- 0x00023f88 SW
        S.mem[(S.R13 + (0))] = S.R12
        -- 0x00023f8c ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00023f90 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00023f94 JAL
        S.R1 = 0x23f98
        S.pc = 0x28494
        return
end
EsoDoom.AotBlockInsnCounts[0x23f88] = 4

EsoDoom.AotBlocks[0x23f98] = function(S)
        -- 0x00023f98 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00023f9c JAL
        S.pc = 0x23ef8
        return
end
EsoDoom.AotBlockInsnCounts[0x23f98] = 2

EsoDoom.AotBlocks[0x23fa0] = function(S)
        -- 0x00023fa0 SW
        S.mem[(S.R13 + (0))] = S.R17
        -- 0x00023fa4 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00023fa8 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00023fac JAL
        S.R1 = 0x23fb0
        S.pc = 0x28494
        return
end
EsoDoom.AotBlockInsnCounts[0x23fa0] = 4

EsoDoom.AotBlocks[0x23fb0] = function(S)
        -- 0x00023fb0 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00023fb4 JAL
        S.pc = 0x23ef8
        return
end
EsoDoom.AotBlockInsnCounts[0x23fb0] = 2

EsoDoom.AotBlocks[0x23fb8] = function(S)
        -- 0x00023fb8 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00023fbc SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00023fc0 BEQ
        if S.R14 == S.R0 then S.pc = 0x24004 else S.pc = 0x23fc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23fb8] = 3

EsoDoom.AotBlocks[0x23fbc] = function(S)
        -- 0x00023fbc SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00023fc0 BEQ
        if S.R14 == S.R0 then S.pc = 0x24004 else S.pc = 0x23fc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23fbc] = 2

EsoDoom.AotBlocks[0x23fc4] = function(S)
        -- 0x00023fc4 ADDI
        S.R17 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00023fc8 BEQ
        if S.R14 == S.R17 then S.pc = 0x23fdc else S.pc = 0x23fcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x23fc4] = 2

EsoDoom.AotBlocks[0x23fcc] = function(S)
        -- 0x00023fcc ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00023fd0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00023fd4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00023fd8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23fcc] = 4

EsoDoom.AotBlocks[0x23fd0] = function(S)
        -- 0x00023fd0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00023fd4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00023fd8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23fd0] = 3

EsoDoom.AotBlocks[0x23fdc] = function(S)
        -- 0x00023fdc ADDI
        S.R17 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00023fe0 BEQ
        if S.R15 == S.R17 then S.pc = 0x240b8 else S.pc = 0x23fe4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23fdc] = 2

EsoDoom.AotBlocks[0x23fe4] = function(S)
        -- 0x00023fe4 BNE
        if S.R15 ~= S.R14 then S.pc = 0x23fcc else S.pc = 0x23fe8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23fe4] = 1

EsoDoom.AotBlocks[0x23fe8] = function(S)
        -- 0x00023fe8 LW
        S.R17 = S.mem[(S.R10 + (4))] or 0
        -- 0x00023fec ADD
        S.R14 = BitAnd((S.R17 + S.R11), 0xFFFFFFFF)
        -- 0x00023ff0 BLT
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x241cc else S.pc = 0x23ff4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x23fe8] = 3

EsoDoom.AotBlocks[0x23ff4] = function(S)
        -- 0x00023ff4 SW
        S.mem[(S.R10 + (4))] = S.R14
        -- 0x00023ff8 ADDI
        S.R11 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00023ffc JAL
        S.R1 = 0x24000
        S.pc = 0x28494
        return
end
EsoDoom.AotBlockInsnCounts[0x23ff4] = 3

EsoDoom.AotBlocks[0x24000] = function(S)
        -- 0x00024000 JAL
        S.pc = 0x23fcc
        return
end
EsoDoom.AotBlockInsnCounts[0x24000] = 1

EsoDoom.AotBlocks[0x24004] = function(S)
        -- 0x00024004 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00024008 BEQ
        if S.R15 == S.R14 then S.pc = 0x2406c else S.pc = 0x2400c end
        return
end
EsoDoom.AotBlockInsnCounts[0x24004] = 2

EsoDoom.AotBlocks[0x2400c] = function(S)
        -- 0x0002400c ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024010 BNE
        if S.R15 ~= S.R14 then S.pc = 0x23fcc else S.pc = 0x24014 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2400c] = 2

EsoDoom.AotBlocks[0x24014] = function(S)
        -- 0x00024014 LW
        S.R17 = S.mem[(S.R10 + (0))] or 0
        -- 0x00024018 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0002401c ADD
        S.R14 = BitAnd((S.R17 + S.R11), 0xFFFFFFFF)
        -- 0x00024020 SW
        S.mem[(S.R2 + (8))] = S.R17
        -- 0x00024024 BLT
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x24110 else S.pc = 0x24028 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x24014] = 5

EsoDoom.AotBlocks[0x24028] = function(S)
        -- 0x00024028 ADDI
        S.R11 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0002402c SW
        S.mem[(S.R10 + (0))] = S.R14
        -- 0x00024030 SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x00024034 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x00024038 JAL
        S.R1 = 0x2403c
        S.pc = 0x28494
        return
end
EsoDoom.AotBlockInsnCounts[0x24028] = 5

EsoDoom.AotBlocks[0x2403c] = function(S)
        -- 0x0002403c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00024040 LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x00024044 LW
        S.R16 = S.mem[(S.R2 + (4))] or 0
        -- 0x00024048 LW
        S.R17 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002404c BNE
        if S.R10 ~= S.R15 then S.pc = 0x23fcc else S.pc = 0x24050 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2403c] = 5

EsoDoom.AotBlocks[0x24050] = function(S)
        -- 0x00024050 BEQ
        if S.R13 == S.R10 then S.pc = 0x24064 else S.pc = 0x24054 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24050] = 1

EsoDoom.AotBlocks[0x24054] = function(S)
        -- 0x00024054 SW
        S.mem[(S.R16 + (0))] = S.R17
        -- 0x00024058 ADDI
        S.R11 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0002405c ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00024060 JAL
        S.R1 = 0x24064
        S.pc = 0x28494
        return
end
EsoDoom.AotBlockInsnCounts[0x24054] = 4

EsoDoom.AotBlocks[0x24064] = function(S)
        -- 0x00024064 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024068 JAL
        S.pc = 0x23fd0
        return
end
EsoDoom.AotBlockInsnCounts[0x24064] = 2

EsoDoom.AotBlocks[0x2406c] = function(S)
        -- 0x0002406c LW
        S.R14 = S.mem[(S.R10 + (0))] or 0
        -- 0x00024070 SUB
        S.R15 = BitAnd((S.R14 - S.R11), 0xFFFFFFFF)
        -- 0x00024074 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00024078 BLT
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x24190 else S.pc = 0x2407c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2406c] = 4

EsoDoom.AotBlocks[0x2407c] = function(S)
        -- 0x0002407c SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x00024080 ADDI
        S.R11 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00024084 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x00024088 SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x0002408c JAL
        S.R1 = 0x24090
        S.pc = 0x28494
        return
end
EsoDoom.AotBlockInsnCounts[0x2407c] = 5

EsoDoom.AotBlocks[0x24090] = function(S)
        -- 0x00024090 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024094 LW
        S.R16 = S.mem[(S.R2 + (4))] or 0
        -- 0x00024098 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002409c BNE
        if S.R10 ~= S.R15 then S.pc = 0x23fcc else S.pc = 0x240a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24090] = 4

EsoDoom.AotBlocks[0x240a0] = function(S)
        -- 0x000240a0 LW
        S.R11 = S.mem[(S.R2 + (0))] or 0
        -- 0x000240a4 SW
        S.mem[(S.R16 + (0))] = S.R14
        -- 0x000240a8 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x000240ac JAL
        S.R1 = 0x240b0
        S.pc = 0x28494
        return
end
EsoDoom.AotBlockInsnCounts[0x240a0] = 4

EsoDoom.AotBlocks[0x240b0] = function(S)
        -- 0x000240b0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000240b4 JAL
        S.pc = 0x23fd0
        return
end
EsoDoom.AotBlockInsnCounts[0x240b0] = 2

EsoDoom.AotBlocks[0x240b8] = function(S)
        -- 0x000240b8 LW
        S.R17 = S.mem[(S.R10 + (4))] or 0
        -- 0x000240bc SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x000240c0 SUB
        S.R15 = BitAnd((S.R17 - S.R11), 0xFFFFFFFF)
        -- 0x000240c4 SW
        S.mem[(S.R2 + (8))] = S.R17
        -- 0x000240c8 BLT
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x24154 else S.pc = 0x240cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x240b8] = 5

EsoDoom.AotBlocks[0x240cc] = function(S)
        -- 0x000240cc ADDI
        S.R11 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000240d0 SW
        S.mem[(S.R10 + (4))] = S.R15
        -- 0x000240d4 SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x000240d8 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x000240dc JAL
        S.R1 = 0x240e0
        S.pc = 0x28494
        return
end
EsoDoom.AotBlockInsnCounts[0x240cc] = 5

EsoDoom.AotBlocks[0x240e0] = function(S)
        -- 0x000240e0 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x000240e4 LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x000240e8 LW
        S.R16 = S.mem[(S.R2 + (4))] or 0
        -- 0x000240ec LW
        S.R17 = S.mem[(S.R2 + (8))] or 0
        -- 0x000240f0 BNE
        if S.R10 ~= S.R14 then S.pc = 0x23fcc else S.pc = 0x240f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x240e0] = 5

EsoDoom.AotBlocks[0x240f4] = function(S)
        -- 0x000240f4 BEQ
        if S.R13 == S.R10 then S.pc = 0x24064 else S.pc = 0x240f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x240f4] = 1

EsoDoom.AotBlocks[0x240f8] = function(S)
        -- 0x000240f8 SW
        S.mem[(S.R16 + (4))] = S.R17
        -- 0x000240fc ADDI
        S.R11 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00024100 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00024104 JAL
        S.R1 = 0x24108
        S.pc = 0x28494
        return
end
EsoDoom.AotBlockInsnCounts[0x240f8] = 4

EsoDoom.AotBlocks[0x24108] = function(S)
        -- 0x00024108 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002410c JAL
        S.pc = 0x23fd0
        return
end
EsoDoom.AotBlockInsnCounts[0x24108] = 2

EsoDoom.AotBlocks[0x24110] = function(S)
        -- 0x00024110 SW
        S.mem[(S.R10 + (0))] = S.R12
        -- 0x00024114 ADDI
        S.R11 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00024118 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x0002411c SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x00024120 JAL
        S.R1 = 0x24124
        S.pc = 0x28494
        return
end
EsoDoom.AotBlockInsnCounts[0x24110] = 5

EsoDoom.AotBlocks[0x24124] = function(S)
        -- 0x00024124 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00024128 LW
        S.R16 = S.mem[(S.R2 + (4))] or 0
        -- 0x0002412c LW
        S.R17 = S.mem[(S.R2 + (8))] or 0
        -- 0x00024130 BEQ
        if S.R10 == S.R15 then S.pc = 0x2413c else S.pc = 0x24134 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24124] = 4

EsoDoom.AotBlocks[0x24134] = function(S)
        -- 0x00024134 ADDI
        S.R10 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00024138 JAL
        S.pc = 0x23fd0
        return
end
EsoDoom.AotBlockInsnCounts[0x24134] = 2

EsoDoom.AotBlocks[0x2413c] = function(S)
        -- 0x0002413c LW
        S.R11 = S.mem[(S.R2 + (0))] or 0
        -- 0x00024140 SW
        S.mem[(S.R16 + (0))] = S.R17
        -- 0x00024144 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00024148 JAL
        S.R1 = 0x2414c
        S.pc = 0x28494
        return
end
EsoDoom.AotBlockInsnCounts[0x2413c] = 4

EsoDoom.AotBlocks[0x2414c] = function(S)
        -- 0x0002414c ADDI
        S.R10 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00024150 JAL
        S.pc = 0x23fd0
        return
end
EsoDoom.AotBlockInsnCounts[0x2414c] = 2

EsoDoom.AotBlocks[0x24154] = function(S)
        -- 0x00024154 SW
        S.mem[(S.R10 + (4))] = S.R12
        -- 0x00024158 ADDI
        S.R11 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0002415c SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x00024160 SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x00024164 JAL
        S.R1 = 0x24168
        S.pc = 0x28494
        return
end
EsoDoom.AotBlockInsnCounts[0x24154] = 5

EsoDoom.AotBlocks[0x24168] = function(S)
        -- 0x00024168 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002416c LW
        S.R16 = S.mem[(S.R2 + (4))] or 0
        -- 0x00024170 LW
        S.R17 = S.mem[(S.R2 + (8))] or 0
        -- 0x00024174 BNE
        if S.R10 ~= S.R14 then S.pc = 0x24134 else S.pc = 0x24178 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24168] = 4

EsoDoom.AotBlocks[0x24178] = function(S)
        -- 0x00024178 LW
        S.R11 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002417c SW
        S.mem[(S.R16 + (4))] = S.R17
        -- 0x00024180 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00024184 JAL
        S.R1 = 0x24188
        S.pc = 0x28494
        return
end
EsoDoom.AotBlockInsnCounts[0x24178] = 4

EsoDoom.AotBlocks[0x24188] = function(S)
        -- 0x00024188 ADDI
        S.R10 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0002418c JAL
        S.pc = 0x23fd0
        return
end
EsoDoom.AotBlockInsnCounts[0x24188] = 2

EsoDoom.AotBlocks[0x24190] = function(S)
        -- 0x00024190 SW
        S.mem[(S.R10 + (0))] = S.R12
        -- 0x00024194 ADDI
        S.R11 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00024198 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x0002419c SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x000241a0 JAL
        S.R1 = 0x241a4
        S.pc = 0x28494
        return
end
EsoDoom.AotBlockInsnCounts[0x24190] = 5

EsoDoom.AotBlocks[0x241a4] = function(S)
        -- 0x000241a4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000241a8 LW
        S.R16 = S.mem[(S.R2 + (4))] or 0
        -- 0x000241ac LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x000241b0 BNE
        if S.R10 ~= S.R15 then S.pc = 0x24134 else S.pc = 0x241b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x241a4] = 4

EsoDoom.AotBlocks[0x241b4] = function(S)
        -- 0x000241b4 LW
        S.R11 = S.mem[(S.R2 + (0))] or 0
        -- 0x000241b8 SW
        S.mem[(S.R16 + (0))] = S.R14
        -- 0x000241bc ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x000241c0 JAL
        S.R1 = 0x241c4
        S.pc = 0x28494
        return
end
EsoDoom.AotBlockInsnCounts[0x241b4] = 4

EsoDoom.AotBlocks[0x241c4] = function(S)
        -- 0x000241c4 ADDI
        S.R10 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000241c8 JAL
        S.pc = 0x23fd0
        return
end
EsoDoom.AotBlockInsnCounts[0x241c4] = 2

EsoDoom.AotBlocks[0x241cc] = function(S)
        -- 0x000241cc SW
        S.mem[(S.R10 + (4))] = S.R12
        -- 0x000241d0 ADDI
        S.R11 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000241d4 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000241d8 SW
        S.mem[(S.R2 + (8))] = S.R17
        -- 0x000241dc SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x000241e0 SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x000241e4 JAL
        S.R1 = 0x241e8
        S.pc = 0x28494
        return
end
EsoDoom.AotBlockInsnCounts[0x241cc] = 7

EsoDoom.AotBlocks[0x241e8] = function(S)
        -- 0x000241e8 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000241ec LW
        S.R16 = S.mem[(S.R2 + (4))] or 0
        -- 0x000241f0 LW
        S.R17 = S.mem[(S.R2 + (8))] or 0
        -- 0x000241f4 BEQ
        if S.R10 == S.R15 then S.pc = 0x24178 else S.pc = 0x241f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x241e8] = 4

EsoDoom.AotBlocks[0x241f8] = function(S)
        -- 0x000241f8 ADDI
        S.R10 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000241fc JAL
        S.pc = 0x23fd0
        return
end
EsoDoom.AotBlockInsnCounts[0x241f8] = 2

EsoDoom.AotBlocks[0x24200] = function(S)
        -- 0x00024200 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x00024204 LUI
        S.R15 = 0x6b000
        -- 0x00024208 SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x0002420c SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x00024210 ADDI
        S.R15 = BitAnd((S.R15 + (-260)), 0xFFFFFFFF)
        -- 0x00024214 SLLI
        S.R23 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x00024218 LUI
        S.R22 = 0x24000
        -- 0x0002421c SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x00024220 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x00024224 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x00024228 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x0002422c SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x00024230 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x00024234 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x00024238 SW
        S.mem[(S.R2 + (24))] = S.R24
        -- 0x0002423c ADDI
        S.R21 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00024240 ADD
        S.R23 = BitAnd((S.R23 + S.R15), 0xFFFFFFFF)
        -- 0x00024244 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024248 ADDI
        S.R22 = BitAnd((S.R22 + (-528)), 0xFFFFFFFF)
        -- 0x0002424c ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024250 ADDI
        S.R8 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00024254 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00024258 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0002425c JAL
        S.R1 = 0x24260
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x24200] = 24

EsoDoom.AotBlocks[0x24220] = function(S)
        -- 0x00024220 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x00024224 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x00024228 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x0002422c SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x00024230 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x00024234 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x00024238 SW
        S.mem[(S.R2 + (24))] = S.R24
        -- 0x0002423c ADDI
        S.R21 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00024240 ADD
        S.R23 = BitAnd((S.R23 + S.R15), 0xFFFFFFFF)
        -- 0x00024244 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024248 ADDI
        S.R22 = BitAnd((S.R22 + (-528)), 0xFFFFFFFF)
        -- 0x0002424c ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024250 ADDI
        S.R8 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00024254 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00024258 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0002425c JAL
        S.R1 = 0x24260
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x24220] = 16

EsoDoom.AotBlocks[0x24254] = function(S)
        -- 0x00024254 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00024258 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0002425c JAL
        S.R1 = 0x24260
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x24254] = 3

EsoDoom.AotBlocks[0x24260] = function(S)
        -- 0x00024260 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024264 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x24314 else S.pc = 0x24268 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x24260] = 2

EsoDoom.AotBlocks[0x24268] = function(S)
        -- 0x00024268 ADDI
        S.R15 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x0002426c MUL
        do local a = S.R8; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00024270 LW
        S.R9 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00024274 ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00024278 LW
        S.R15 = S.mem[(S.R9 + (76))] or 0
        -- 0x0002427c BNE
        if S.R15 ~= S.R0 then S.pc = 0x24254 else S.pc = 0x24280 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24268] = 6

EsoDoom.AotBlocks[0x24280] = function(S)
        -- 0x00024280 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024284 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00024288 ADDI
        S.R10 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002428c JAL
        S.R1 = 0x24290
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x24280] = 4

EsoDoom.AotBlocks[0x24290] = function(S)
        -- 0x00024290 ADDI
        S.R24 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024294 JAL
        S.R1 = 0x24298
        S.pc = 0x38f30
        return
end
EsoDoom.AotBlockInsnCounts[0x24290] = 2

EsoDoom.AotBlocks[0x24298] = function(S)
        -- 0x00024298 SW
        S.mem[(S.R9 + (76))] = S.R24
        -- 0x0002429c SW
        S.mem[(S.R24 + (8))] = S.R22
        -- 0x000242a0 SW
        S.mem[(S.R24 + (12))] = S.R21
        -- 0x000242a4 SW
        S.mem[(S.R24 + (16))] = S.R0
        -- 0x000242a8 ADDI
        S.R15 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x000242ac BLTU
        if S.R15 < S.R21 then S.pc = 0x242fc else S.pc = 0x242b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24298] = 6

EsoDoom.AotBlocks[0x242b0] = function(S)
        -- 0x000242b0 LW
        S.R15 = S.mem[(S.R23 + (0))] or 0
        -- 0x000242b4 JALR
        do local t = S.R15 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x242b0] = 2

EsoDoom.AotBlocks[0x242b8] = function(S)
        -- 0x000242b8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000242bc SW
        S.mem[(S.R24 + (16))] = S.R15
        -- 0x000242c0 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000242c4 LUI
        S.R15 = 0x10000
        -- 0x000242c8 SW
        S.mem[(S.R24 + (24))] = S.R14
        -- 0x000242cc SW
        S.mem[(S.R24 + (20))] = S.R9
        -- 0x000242d0 SW
        S.mem[(S.R24 + (40))] = S.R15
        -- 0x000242d4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000242d8 JAL
        S.R1 = 0x242dc
        S.pc = 0x35a4c
        return
end
EsoDoom.AotBlockInsnCounts[0x242b8] = 9

EsoDoom.AotBlocks[0x242c0] = function(S)
        -- 0x000242c0 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000242c4 LUI
        S.R15 = 0x10000
        -- 0x000242c8 SW
        S.mem[(S.R24 + (24))] = S.R14
        -- 0x000242cc SW
        S.mem[(S.R24 + (20))] = S.R9
        -- 0x000242d0 SW
        S.mem[(S.R24 + (40))] = S.R15
        -- 0x000242d4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000242d8 JAL
        S.R1 = 0x242dc
        S.pc = 0x35a4c
        return
end
EsoDoom.AotBlockInsnCounts[0x242c0] = 7

EsoDoom.AotBlocks[0x242dc] = function(S)
        -- 0x000242dc LW
        S.R14 = S.mem[(S.R9 + (4))] or 0
        -- 0x000242e0 BGE
        do local a = S.R10; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x242e8 else S.pc = 0x242e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x242dc] = 2

EsoDoom.AotBlocks[0x242e4] = function(S)
        -- 0x000242e4 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000242e8 ADDI
        S.R15 = BitAnd((S.R21 + (-9)), 0xFFFFFFFF)
        -- 0x000242ec SLTIU
        S.R15 = (S.R15 < 0x1) and 1 or 0
        -- 0x000242f0 SLLI
        S.R15 = BitAnd((S.R15 * 524288), 0xFFFFFFFF)
        -- 0x000242f4 SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x000242f8 SW
        S.mem[(S.R24 + (36))] = S.R14
        -- 0x000242fc ADDI
        S.R18 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024300 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00024304 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00024308 JAL
        S.R1 = 0x2430c
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x242e4] = 10

EsoDoom.AotBlocks[0x242e8] = function(S)
        -- 0x000242e8 ADDI
        S.R15 = BitAnd((S.R21 + (-9)), 0xFFFFFFFF)
        -- 0x000242ec SLTIU
        S.R15 = (S.R15 < 0x1) and 1 or 0
        -- 0x000242f0 SLLI
        S.R15 = BitAnd((S.R15 * 524288), 0xFFFFFFFF)
        -- 0x000242f4 SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x000242f8 SW
        S.mem[(S.R24 + (36))] = S.R14
        -- 0x000242fc ADDI
        S.R18 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024300 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00024304 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00024308 JAL
        S.R1 = 0x2430c
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x242e8] = 9

EsoDoom.AotBlocks[0x242fc] = function(S)
        -- 0x000242fc ADDI
        S.R18 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024300 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00024304 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00024308 JAL
        S.R1 = 0x2430c
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x242fc] = 4

EsoDoom.AotBlocks[0x24300] = function(S)
        -- 0x00024300 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00024304 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00024308 JAL
        S.R1 = 0x2430c
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x24300] = 3

EsoDoom.AotBlocks[0x2430c] = function(S)
        -- 0x0002430c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024310 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x24268 else S.pc = 0x24314 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2430c] = 2

EsoDoom.AotBlocks[0x24314] = function(S)
        -- 0x00024314 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00024318 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0002431c LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00024320 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00024324 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00024328 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002432c LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00024330 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00024334 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x00024338 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002433c LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00024340 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00024344 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24314] = 13

EsoDoom.AotBlocks[0x24348] = function(S)
        -- 0x00024348 LW
        S.R15 = S.mem[(S.R9 + (80))] or 0
        -- 0x0002434c SW
        S.mem[(S.R2 + (20))] = S.R25
        -- 0x00024350 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024354 LUI
        S.R14 = 0x10000
        -- 0x00024358 SW
        S.mem[(S.R24 + (20))] = S.R9
        -- 0x0002435c SW
        S.mem[(S.R24 + (24))] = S.R13
        -- 0x00024360 SW
        S.mem[(S.R24 + (40))] = S.R14
        -- 0x00024364 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x24cd8 else S.pc = 0x24368 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x24348] = 8

EsoDoom.AotBlocks[0x24368] = function(S)
        -- 0x00024368 LUI
        S.R15 = 0x80000000
        -- 0x0002436c ADDI
        S.R25 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00024370 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024374 JAL
        S.pc = 0x24384
        return
end
EsoDoom.AotBlockInsnCounts[0x24368] = 4

EsoDoom.AotBlocks[0x24378] = function(S)
        -- 0x00024378 LW
        S.R15 = S.mem[(S.R9 + (80))] or 0
        -- 0x0002437c ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x00024380 BGE
        do local a = S.R18; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x24400 else S.pc = 0x24384 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x24378] = 3

EsoDoom.AotBlocks[0x24384] = function(S)
        -- 0x00024384 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00024388 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002438c JAL
        S.R1 = 0x24390
        S.pc = 0x35800
        return
end
EsoDoom.AotBlockInsnCounts[0x24384] = 3

EsoDoom.AotBlocks[0x24390] = function(S)
        -- 0x00024390 BEQ
        if S.R10 == S.R0 then S.pc = 0x24378 else S.pc = 0x24394 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24390] = 1

EsoDoom.AotBlocks[0x24394] = function(S)
        -- 0x00024394 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024398 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002439c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000243a0 JAL
        S.R1 = 0x243a4
        S.pc = 0x35774
        return
end
EsoDoom.AotBlockInsnCounts[0x24394] = 4

EsoDoom.AotBlocks[0x243a4] = function(S)
        -- 0x000243a4 LH
        do local a = S.R10 + (10); local m = a % 4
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
        -- 0x000243a8 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x243c4 else S.pc = 0x243ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x243a4] = 2

EsoDoom.AotBlocks[0x243ac] = function(S)
        -- 0x000243ac LW
        S.R14 = S.mem[(S.R3 + (-24))] or 0
        -- 0x000243b0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000243b4 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000243b8 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000243bc BGE
        do local a = S.R15; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x243c4 else S.pc = 0x243c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x243ac] = 5

EsoDoom.AotBlocks[0x243c0] = function(S)
        -- 0x000243c0 ADDI
        S.R25 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000243c4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000243c8 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000243cc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000243d0 JAL
        S.R1 = 0x243d4
        S.pc = 0x35774
        return
end
EsoDoom.AotBlockInsnCounts[0x243c0] = 5

EsoDoom.AotBlocks[0x243c4] = function(S)
        -- 0x000243c4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000243c8 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000243cc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000243d0 JAL
        S.R1 = 0x243d4
        S.pc = 0x35774
        return
end
EsoDoom.AotBlockInsnCounts[0x243c4] = 4

EsoDoom.AotBlocks[0x243d4] = function(S)
        -- 0x000243d4 LH
        do local a = S.R10 + (10); local m = a % 4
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
        -- 0x000243d8 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x24378 else S.pc = 0x243dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x243d4] = 2

EsoDoom.AotBlocks[0x243dc] = function(S)
        -- 0x000243dc LW
        S.R14 = S.mem[(S.R3 + (-24))] or 0
        -- 0x000243e0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000243e4 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000243e8 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000243ec BGE
        do local a = S.R15; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x24378 else S.pc = 0x243f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x243dc] = 5

EsoDoom.AotBlocks[0x243f0] = function(S)
        -- 0x000243f0 ADDI
        S.R25 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000243f4 LW
        S.R15 = S.mem[(S.R9 + (80))] or 0
        -- 0x000243f8 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x000243fc BLT
        do local a = S.R18; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x24384 else S.pc = 0x24400 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x243f0] = 4

EsoDoom.AotBlocks[0x24400] = function(S)
        -- 0x00024400 LW
        S.R9 = S.mem[(S.R24 + (20))] or 0
        -- 0x00024404 LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x00024408 ADDI
        S.R18 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002440c ADD
        S.R15 = BitAnd((S.R15 + S.R25), 0xFFFFFFFF)
        -- 0x00024410 SW
        S.mem[(S.R24 + (36))] = S.R15
        -- 0x00024414 LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x00024418 JAL
        S.pc = 0x24300
        return
end
EsoDoom.AotBlockInsnCounts[0x24400] = 7

EsoDoom.AotBlocks[0x24404] = function(S)
        -- 0x00024404 LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x00024408 ADDI
        S.R18 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002440c ADD
        S.R15 = BitAnd((S.R15 + S.R25), 0xFFFFFFFF)
        -- 0x00024410 SW
        S.mem[(S.R24 + (36))] = S.R15
        -- 0x00024414 LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x00024418 JAL
        S.pc = 0x24300
        return
end
EsoDoom.AotBlockInsnCounts[0x24404] = 6

EsoDoom.AotBlocks[0x2441c] = function(S)
        -- 0x0002441c ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00024420 SW
        S.mem[(S.R24 + (24))] = S.R15
        -- 0x00024424 LUI
        S.R15 = 0x10000
        -- 0x00024428 SW
        S.mem[(S.R24 + (40))] = S.R15
        -- 0x0002442c SW
        S.mem[(S.R24 + (20))] = S.R9
        -- 0x00024430 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00024434 JAL
        S.R1 = 0x24438
        S.pc = 0x35858
        return
end
EsoDoom.AotBlockInsnCounts[0x2441c] = 7

EsoDoom.AotBlocks[0x24438] = function(S)
        -- 0x00024438 LHU
        do local a = S.R9 + (8); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R13 = h end
        -- 0x0002443c LW
        S.R15 = S.mem[(S.R9 + (80))] or 0
        -- 0x00024440 SW
        S.mem[(S.R24 + (36))] = S.R10
        -- 0x00024444 SH
        do local a = S.R24 + (32)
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
        -- 0x00024448 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002444c BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x24460 else S.pc = 0x24450 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x24438] = 6

EsoDoom.AotBlocks[0x24450] = function(S)
        -- 0x00024450 JAL
        S.pc = 0x242fc
        return
end
EsoDoom.AotBlockInsnCounts[0x24450] = 1

EsoDoom.AotBlocks[0x24454] = function(S)
        -- 0x00024454 LW
        S.R15 = S.mem[(S.R9 + (80))] or 0
        -- 0x00024458 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0002445c BGE
        do local a = S.R18; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x242fc else S.pc = 0x24460 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x24454] = 3

EsoDoom.AotBlocks[0x24460] = function(S)
        -- 0x00024460 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00024464 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00024468 JAL
        S.R1 = 0x2446c
        S.pc = 0x35800
        return
end
EsoDoom.AotBlockInsnCounts[0x24460] = 3

EsoDoom.AotBlocks[0x2446c] = function(S)
        -- 0x0002446c BEQ
        if S.R10 == S.R0 then S.pc = 0x24454 else S.pc = 0x24470 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2446c] = 1

EsoDoom.AotBlocks[0x24470] = function(S)
        -- 0x00024470 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024474 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00024478 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002447c JAL
        S.R1 = 0x24480
        S.pc = 0x35774
        return
end
EsoDoom.AotBlockInsnCounts[0x24470] = 4

EsoDoom.AotBlocks[0x24480] = function(S)
        -- 0x00024480 LW
        S.R14 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00024484 LW
        S.R15 = S.mem[(S.R10 + (16))] or 0
        -- 0x00024488 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0002448c LUI
        S.R14 = 0xba2e9000
        -- 0x00024490 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x00024494 ADDI
        S.R14 = BitAnd((S.R14 + (-1117)), 0xFFFFFFFF)
        -- 0x00024498 MUL
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0002449c BEQ
        if S.R15 == S.R8 then S.pc = 0x24a34 else S.pc = 0x244a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24480] = 8

EsoDoom.AotBlocks[0x244a0] = function(S)
        -- 0x000244a0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000244a4 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000244a8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000244ac JAL
        S.R1 = 0x244b0
        S.pc = 0x357b8
        return
end
EsoDoom.AotBlockInsnCounts[0x244a0] = 4

EsoDoom.AotBlocks[0x244a4] = function(S)
        -- 0x000244a4 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000244a8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000244ac JAL
        S.R1 = 0x244b0
        S.pc = 0x357b8
        return
end
EsoDoom.AotBlockInsnCounts[0x244a4] = 3

EsoDoom.AotBlocks[0x244b0] = function(S)
        -- 0x000244b0 LW
        S.R14 = S.mem[(S.R10 + (0))] or 0
        -- 0x000244b4 LW
        S.R15 = S.mem[(S.R24 + (36))] or 0
        -- 0x000244b8 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000244bc BNE
        if S.R14 ~= S.R15 then S.pc = 0x24454 else S.pc = 0x244c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x244b0] = 4

EsoDoom.AotBlocks[0x244c0] = function(S)
        -- 0x000244c0 LHU
        do local a = S.R10 + (8); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R14 = h end
        -- 0x000244c4 LH
        do local a = S.R10 + (14); local m = a % 4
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
        -- 0x000244c8 ADDI
        S.R18 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000244cc SH
        do local a = S.R24 + (32)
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
        -- 0x000244d0 SW
        S.mem[(S.R24 + (28))] = S.R15
        -- 0x000244d4 JAL
        S.pc = 0x24300
        return
end
EsoDoom.AotBlockInsnCounts[0x244c0] = 6

EsoDoom.AotBlocks[0x244d0] = function(S)
        -- 0x000244d0 SW
        S.mem[(S.R24 + (28))] = S.R15
        -- 0x000244d4 JAL
        S.pc = 0x24300
        return
end
EsoDoom.AotBlockInsnCounts[0x244d0] = 2

EsoDoom.AotBlocks[0x244d8] = function(S)
        -- 0x000244d8 LUI
        S.R18 = 0x40000
        -- 0x000244dc ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000244e0 SW
        S.mem[(S.R24 + (24))] = S.R15
        -- 0x000244e4 SW
        S.mem[(S.R24 + (20))] = S.R9
        -- 0x000244e8 SW
        S.mem[(S.R24 + (40))] = S.R18
        -- 0x000244ec ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000244f0 JAL
        S.R1 = 0x244f4
        S.pc = 0x358b0
        return
end
EsoDoom.AotBlockInsnCounts[0x244d8] = 7

EsoDoom.AotBlocks[0x244dc] = function(S)
        -- 0x000244dc ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000244e0 SW
        S.mem[(S.R24 + (24))] = S.R15
        -- 0x000244e4 SW
        S.mem[(S.R24 + (20))] = S.R9
        -- 0x000244e8 SW
        S.mem[(S.R24 + (40))] = S.R18
        -- 0x000244ec ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000244f0 JAL
        S.R1 = 0x244f4
        S.pc = 0x358b0
        return
end
EsoDoom.AotBlockInsnCounts[0x244dc] = 6

EsoDoom.AotBlocks[0x244f4] = function(S)
        -- 0x000244f4 LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x000244f8 SW
        S.mem[(S.R24 + (36))] = S.R10
        -- 0x000244fc BEQ
        if S.R10 == S.R15 then S.pc = 0x242fc else S.pc = 0x24500 end
        return
end
EsoDoom.AotBlockInsnCounts[0x244f4] = 3

EsoDoom.AotBlocks[0x24500] = function(S)
        -- 0x00024500 LUI
        S.R9 = 0x80000
        -- 0x00024504 ADD
        S.R10 = BitAnd((S.R10 + S.R9), 0xFFFFFFFF)
        -- 0x00024508 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002450c SW
        S.mem[(S.R24 + (36))] = S.R10
        -- 0x00024510 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00024514 JAL
        S.R1 = 0x24518
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x24500] = 6

EsoDoom.AotBlocks[0x24518] = function(S)
        -- 0x00024518 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002451c BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x24a3c else S.pc = 0x24520 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x24518] = 2

EsoDoom.AotBlocks[0x24520] = function(S)
        -- 0x00024520 ADDI
        S.R15 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x00024524 MUL
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00024528 LW
        S.R24 = S.mem[(S.R3 + (-192))] or 0
        -- 0x0002452c ADD
        S.R24 = BitAnd((S.R24 + S.R14), 0xFFFFFFFF)
        -- 0x00024530 LW
        S.R14 = S.mem[(S.R24 + (76))] or 0
        -- 0x00024534 BEQ
        if S.R14 == S.R0 then S.pc = 0x24c70 else S.pc = 0x24538 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24520] = 6

EsoDoom.AotBlocks[0x24538] = function(S)
        -- 0x00024538 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002453c ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00024540 JAL
        S.R1 = 0x24544
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x24538] = 3

EsoDoom.AotBlocks[0x24544] = function(S)
        -- 0x00024544 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024548 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x24a3c else S.pc = 0x2454c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x24544] = 2

EsoDoom.AotBlocks[0x2454c] = function(S)
        -- 0x0002454c ADDI
        S.R15 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x00024550 MUL
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00024554 LW
        S.R9 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00024558 ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x0002455c LW
        S.R15 = S.mem[(S.R9 + (76))] or 0
        -- 0x00024560 BNE
        if S.R15 ~= S.R0 then S.pc = 0x242fc else S.pc = 0x24564 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2454c] = 6

EsoDoom.AotBlocks[0x24564] = function(S)
        -- 0x00024564 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024568 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0002456c ADDI
        S.R10 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00024570 JAL
        S.R1 = 0x24574
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x24564] = 4

EsoDoom.AotBlocks[0x24574] = function(S)
        -- 0x00024574 ADDI
        S.R24 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024578 JAL
        S.R1 = 0x2457c
        S.pc = 0x38f30
        return
end
EsoDoom.AotBlockInsnCounts[0x24574] = 2

EsoDoom.AotBlocks[0x2457c] = function(S)
        -- 0x0002457c ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00024580 SW
        S.mem[(S.R9 + (76))] = S.R24
        -- 0x00024584 SW
        S.mem[(S.R24 + (8))] = S.R22
        -- 0x00024588 SW
        S.mem[(S.R24 + (16))] = S.R0
        -- 0x0002458c SW
        S.mem[(S.R24 + (12))] = S.R15
        -- 0x00024590 JAL
        S.pc = 0x244dc
        return
end
EsoDoom.AotBlockInsnCounts[0x2457c] = 6

EsoDoom.AotBlocks[0x24594] = function(S)
        -- 0x00024594 ADDI
        S.R18 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x00024598 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0002459c SW
        S.mem[(S.R24 + (24))] = S.R15
        -- 0x000245a0 LUI
        S.R15 = 0x10000
        -- 0x000245a4 SW
        S.mem[(S.R24 + (40))] = S.R15
        -- 0x000245a8 SW
        S.mem[(S.R24 + (20))] = S.R9
        -- 0x000245ac ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000245b0 JAL
        S.R1 = 0x245b4
        S.pc = 0x358b0
        return
end
EsoDoom.AotBlockInsnCounts[0x24594] = 8

EsoDoom.AotBlocks[0x24598] = function(S)
        -- 0x00024598 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0002459c SW
        S.mem[(S.R24 + (24))] = S.R15
        -- 0x000245a0 LUI
        S.R15 = 0x10000
        -- 0x000245a4 SW
        S.mem[(S.R24 + (40))] = S.R15
        -- 0x000245a8 SW
        S.mem[(S.R24 + (20))] = S.R9
        -- 0x000245ac ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000245b0 JAL
        S.R1 = 0x245b4
        S.pc = 0x358b0
        return
end
EsoDoom.AotBlockInsnCounts[0x24598] = 7

EsoDoom.AotBlocks[0x245b4] = function(S)
        -- 0x000245b4 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000245b8 SW
        S.mem[(S.R24 + (36))] = S.R10
        -- 0x000245bc ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000245c0 JAL
        S.R1 = 0x245c4
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x245b4] = 4

EsoDoom.AotBlocks[0x245bc] = function(S)
        -- 0x000245bc ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000245c0 JAL
        S.R1 = 0x245c4
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x245bc] = 2

EsoDoom.AotBlocks[0x245c4] = function(S)
        -- 0x000245c4 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000245c8 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x24a3c else S.pc = 0x245cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x245c4] = 2

EsoDoom.AotBlocks[0x245cc] = function(S)
        -- 0x000245cc MUL
        do local a = S.R10; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000245d0 LW
        S.R9 = S.mem[(S.R3 + (-192))] or 0
        -- 0x000245d4 ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x000245d8 LW
        S.R15 = S.mem[(S.R9 + (76))] or 0
        -- 0x000245dc BEQ
        if S.R15 == S.R0 then S.pc = 0x24b48 else S.pc = 0x245e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x245cc] = 5

EsoDoom.AotBlocks[0x245e0] = function(S)
        -- 0x000245e0 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000245e4 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000245e8 JAL
        S.R1 = 0x245ec
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x245e0] = 3

EsoDoom.AotBlocks[0x245ec] = function(S)
        -- 0x000245ec ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000245f0 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x24a3c else S.pc = 0x245f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x245ec] = 2

EsoDoom.AotBlocks[0x245f4] = function(S)
        -- 0x000245f4 MUL
        do local a = S.R10; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000245f8 LW
        S.R9 = S.mem[(S.R3 + (-192))] or 0
        -- 0x000245fc ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00024600 LW
        S.R15 = S.mem[(S.R9 + (76))] or 0
        -- 0x00024604 BNE
        if S.R15 ~= S.R0 then S.pc = 0x242fc else S.pc = 0x24608 end
        return
end
EsoDoom.AotBlockInsnCounts[0x245f4] = 5

EsoDoom.AotBlocks[0x24608] = function(S)
        -- 0x00024608 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002460c ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00024610 ADDI
        S.R10 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00024614 JAL
        S.R1 = 0x24618
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x24608] = 4

EsoDoom.AotBlocks[0x24618] = function(S)
        -- 0x00024618 ADDI
        S.R24 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002461c JAL
        S.R1 = 0x24620
        S.pc = 0x38f30
        return
end
EsoDoom.AotBlockInsnCounts[0x24618] = 2

EsoDoom.AotBlocks[0x24620] = function(S)
        -- 0x00024620 SW
        S.mem[(S.R9 + (76))] = S.R24
        -- 0x00024624 SW
        S.mem[(S.R24 + (8))] = S.R22
        -- 0x00024628 SW
        S.mem[(S.R24 + (12))] = S.R0
        -- 0x0002462c SW
        S.mem[(S.R24 + (16))] = S.R0
        -- 0x00024630 JAL
        S.pc = 0x24598
        return
end
EsoDoom.AotBlockInsnCounts[0x24620] = 5

EsoDoom.AotBlocks[0x24634] = function(S)
        -- 0x00024634 ADDI
        S.R18 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x00024638 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0002463c SW
        S.mem[(S.R24 + (24))] = S.R15
        -- 0x00024640 LUI
        S.R15 = 0x10000
        -- 0x00024644 SW
        S.mem[(S.R24 + (40))] = S.R15
        -- 0x00024648 SW
        S.mem[(S.R24 + (20))] = S.R9
        -- 0x0002464c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00024650 JAL
        S.R1 = 0x24654
        S.pc = 0x35858
        return
end
EsoDoom.AotBlockInsnCounts[0x24634] = 8

EsoDoom.AotBlocks[0x24638] = function(S)
        -- 0x00024638 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0002463c SW
        S.mem[(S.R24 + (24))] = S.R15
        -- 0x00024640 LUI
        S.R15 = 0x10000
        -- 0x00024644 SW
        S.mem[(S.R24 + (40))] = S.R15
        -- 0x00024648 SW
        S.mem[(S.R24 + (20))] = S.R9
        -- 0x0002464c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00024650 JAL
        S.R1 = 0x24654
        S.pc = 0x35858
        return
end
EsoDoom.AotBlockInsnCounts[0x24638] = 7

EsoDoom.AotBlocks[0x24654] = function(S)
        -- 0x00024654 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00024658 SW
        S.mem[(S.R24 + (36))] = S.R10
        -- 0x0002465c ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00024660 JAL
        S.R1 = 0x24664
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x24654] = 4

EsoDoom.AotBlocks[0x24664] = function(S)
        -- 0x00024664 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024668 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x24a3c else S.pc = 0x2466c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x24664] = 2

EsoDoom.AotBlocks[0x2466c] = function(S)
        -- 0x0002466c MUL
        do local a = S.R10; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00024670 LW
        S.R9 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00024674 ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00024678 LW
        S.R15 = S.mem[(S.R9 + (76))] or 0
        -- 0x0002467c BEQ
        if S.R15 == S.R0 then S.pc = 0x24af4 else S.pc = 0x24680 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2466c] = 5

EsoDoom.AotBlocks[0x24680] = function(S)
        -- 0x00024680 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024684 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00024688 JAL
        S.R1 = 0x2468c
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x24680] = 3

EsoDoom.AotBlocks[0x2468c] = function(S)
        -- 0x0002468c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024690 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x24a3c else S.pc = 0x24694 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2468c] = 2

EsoDoom.AotBlocks[0x24694] = function(S)
        -- 0x00024694 MUL
        do local a = S.R10; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00024698 LW
        S.R9 = S.mem[(S.R3 + (-192))] or 0
        -- 0x0002469c ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x000246a0 LW
        S.R15 = S.mem[(S.R9 + (76))] or 0
        -- 0x000246a4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x242fc else S.pc = 0x246a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24694] = 5

EsoDoom.AotBlocks[0x246a8] = function(S)
        -- 0x000246a8 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000246ac ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x000246b0 ADDI
        S.R10 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x000246b4 JAL
        S.R1 = 0x246b8
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x246a8] = 4

EsoDoom.AotBlocks[0x246b8] = function(S)
        -- 0x000246b8 ADDI
        S.R24 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000246bc JAL
        S.R1 = 0x246c0
        S.pc = 0x38f30
        return
end
EsoDoom.AotBlockInsnCounts[0x246b8] = 2

EsoDoom.AotBlocks[0x246c0] = function(S)
        -- 0x000246c0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000246c4 SW
        S.mem[(S.R9 + (76))] = S.R24
        -- 0x000246c8 SW
        S.mem[(S.R24 + (8))] = S.R22
        -- 0x000246cc SW
        S.mem[(S.R24 + (16))] = S.R0
        -- 0x000246d0 SW
        S.mem[(S.R24 + (12))] = S.R15
        -- 0x000246d4 JAL
        S.pc = 0x24638
        return
end
EsoDoom.AotBlockInsnCounts[0x246c0] = 6

EsoDoom.AotBlocks[0x246d8] = function(S)
        -- 0x000246d8 ADDI
        S.R18 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x000246dc LW
        S.R11 = S.mem[(S.R9 + (0))] or 0
        -- 0x000246e0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000246e4 SW
        S.mem[(S.R24 + (24))] = S.R15
        -- 0x000246e8 LUI
        S.R15 = 0x10000
        -- 0x000246ec SW
        S.mem[(S.R24 + (40))] = S.R15
        -- 0x000246f0 SW
        S.mem[(S.R24 + (20))] = S.R9
        -- 0x000246f4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000246f8 JAL
        S.R1 = 0x246fc
        S.pc = 0x35914
        return
end
EsoDoom.AotBlockInsnCounts[0x246d8] = 9

EsoDoom.AotBlocks[0x246dc] = function(S)
        -- 0x000246dc LW
        S.R11 = S.mem[(S.R9 + (0))] or 0
        -- 0x000246e0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000246e4 SW
        S.mem[(S.R24 + (24))] = S.R15
        -- 0x000246e8 LUI
        S.R15 = 0x10000
        -- 0x000246ec SW
        S.mem[(S.R24 + (40))] = S.R15
        -- 0x000246f0 SW
        S.mem[(S.R24 + (20))] = S.R9
        -- 0x000246f4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000246f8 JAL
        S.R1 = 0x246fc
        S.pc = 0x35914
        return
end
EsoDoom.AotBlockInsnCounts[0x246dc] = 8

EsoDoom.AotBlocks[0x246fc] = function(S)
        -- 0x000246fc ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00024700 SW
        S.mem[(S.R24 + (36))] = S.R10
        -- 0x00024704 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00024708 JAL
        S.R1 = 0x2470c
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x246fc] = 4

EsoDoom.AotBlocks[0x24700] = function(S)
        -- 0x00024700 SW
        S.mem[(S.R24 + (36))] = S.R10
        -- 0x00024704 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00024708 JAL
        S.R1 = 0x2470c
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x24700] = 3

EsoDoom.AotBlocks[0x2470c] = function(S)
        -- 0x0002470c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024710 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x24a3c else S.pc = 0x24714 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2470c] = 2

EsoDoom.AotBlocks[0x24714] = function(S)
        -- 0x00024714 MUL
        do local a = S.R10; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00024718 LW
        S.R9 = S.mem[(S.R3 + (-192))] or 0
        -- 0x0002471c ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00024720 LW
        S.R15 = S.mem[(S.R9 + (76))] or 0
        -- 0x00024724 BEQ
        if S.R15 == S.R0 then S.pc = 0x24a9c else S.pc = 0x24728 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24714] = 5

EsoDoom.AotBlocks[0x24728] = function(S)
        -- 0x00024728 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002472c ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00024730 JAL
        S.R1 = 0x24734
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x24728] = 3

EsoDoom.AotBlocks[0x24734] = function(S)
        -- 0x00024734 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024738 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x24a3c else S.pc = 0x2473c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x24734] = 2

EsoDoom.AotBlocks[0x2473c] = function(S)
        -- 0x0002473c MUL
        do local a = S.R10; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00024740 LW
        S.R9 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00024744 ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00024748 LW
        S.R15 = S.mem[(S.R9 + (76))] or 0
        -- 0x0002474c BNE
        if S.R15 ~= S.R0 then S.pc = 0x242fc else S.pc = 0x24750 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2473c] = 5

EsoDoom.AotBlocks[0x24750] = function(S)
        -- 0x00024750 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024754 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00024758 ADDI
        S.R10 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002475c JAL
        S.R1 = 0x24760
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x24750] = 4

EsoDoom.AotBlocks[0x24760] = function(S)
        -- 0x00024760 ADDI
        S.R24 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024764 JAL
        S.R1 = 0x24768
        S.pc = 0x38f30
        return
end
EsoDoom.AotBlockInsnCounts[0x24760] = 2

EsoDoom.AotBlocks[0x24768] = function(S)
        -- 0x00024768 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0002476c SW
        S.mem[(S.R9 + (76))] = S.R24
        -- 0x00024770 SW
        S.mem[(S.R24 + (8))] = S.R22
        -- 0x00024774 SW
        S.mem[(S.R24 + (16))] = S.R0
        -- 0x00024778 SW
        S.mem[(S.R24 + (12))] = S.R15
        -- 0x0002477c JAL
        S.pc = 0x246dc
        return
end
EsoDoom.AotBlockInsnCounts[0x24768] = 6

EsoDoom.AotBlocks[0x24780] = function(S)
        -- 0x00024780 ADDI
        S.R18 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x00024784 LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x00024788 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002478c SW
        S.mem[(S.R24 + (24))] = S.R14
        -- 0x00024790 LUI
        S.R14 = 0x180000
        -- 0x00024794 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00024798 SW
        S.mem[(S.R24 + (36))] = S.R15
        -- 0x0002479c LUI
        S.R15 = 0x10000
        -- 0x000247a0 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000247a4 SW
        S.mem[(S.R24 + (20))] = S.R9
        -- 0x000247a8 SW
        S.mem[(S.R24 + (40))] = S.R15
        -- 0x000247ac ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000247b0 JAL
        S.R1 = 0x247b4
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x24780] = 13

EsoDoom.AotBlocks[0x24784] = function(S)
        -- 0x00024784 LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x00024788 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002478c SW
        S.mem[(S.R24 + (24))] = S.R14
        -- 0x00024790 LUI
        S.R14 = 0x180000
        -- 0x00024794 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00024798 SW
        S.mem[(S.R24 + (36))] = S.R15
        -- 0x0002479c LUI
        S.R15 = 0x10000
        -- 0x000247a0 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000247a4 SW
        S.mem[(S.R24 + (20))] = S.R9
        -- 0x000247a8 SW
        S.mem[(S.R24 + (40))] = S.R15
        -- 0x000247ac ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000247b0 JAL
        S.R1 = 0x247b4
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x24784] = 12

EsoDoom.AotBlocks[0x247b4] = function(S)
        -- 0x000247b4 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000247b8 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x24a3c else S.pc = 0x247bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x247b4] = 2

EsoDoom.AotBlocks[0x247bc] = function(S)
        -- 0x000247bc MUL
        do local a = S.R10; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000247c0 LW
        S.R9 = S.mem[(S.R3 + (-192))] or 0
        -- 0x000247c4 ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x000247c8 LW
        S.R15 = S.mem[(S.R9 + (76))] or 0
        -- 0x000247cc BEQ
        if S.R15 == S.R0 then S.pc = 0x24a44 else S.pc = 0x247d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x247bc] = 5

EsoDoom.AotBlocks[0x247d0] = function(S)
        -- 0x000247d0 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000247d4 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000247d8 JAL
        S.R1 = 0x247dc
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x247d0] = 3

EsoDoom.AotBlocks[0x247dc] = function(S)
        -- 0x000247dc ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000247e0 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x24a3c else S.pc = 0x247e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x247dc] = 2

EsoDoom.AotBlocks[0x247e4] = function(S)
        -- 0x000247e4 MUL
        do local a = S.R10; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000247e8 LW
        S.R9 = S.mem[(S.R3 + (-192))] or 0
        -- 0x000247ec ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x000247f0 LW
        S.R15 = S.mem[(S.R9 + (76))] or 0
        -- 0x000247f4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x242fc else S.pc = 0x247f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x247e4] = 5

EsoDoom.AotBlocks[0x247f8] = function(S)
        -- 0x000247f8 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000247fc ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00024800 ADDI
        S.R10 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00024804 JAL
        S.R1 = 0x24808
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x247f8] = 4

EsoDoom.AotBlocks[0x24808] = function(S)
        -- 0x00024808 ADDI
        S.R24 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002480c JAL
        S.R1 = 0x24810
        S.pc = 0x38f30
        return
end
EsoDoom.AotBlockInsnCounts[0x24808] = 2

EsoDoom.AotBlocks[0x24810] = function(S)
        -- 0x00024810 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00024814 SW
        S.mem[(S.R9 + (76))] = S.R24
        -- 0x00024818 SW
        S.mem[(S.R24 + (8))] = S.R22
        -- 0x0002481c SW
        S.mem[(S.R24 + (16))] = S.R0
        -- 0x00024820 SW
        S.mem[(S.R24 + (12))] = S.R15
        -- 0x00024824 JAL
        S.pc = 0x24784
        return
end
EsoDoom.AotBlockInsnCounts[0x24810] = 6

EsoDoom.AotBlocks[0x24828] = function(S)
        -- 0x00024828 ADDI
        S.R18 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x0002482c LW
        S.R11 = S.mem[(S.R9 + (0))] or 0
        -- 0x00024830 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024834 SW
        S.mem[(S.R24 + (24))] = S.R15
        -- 0x00024838 LUI
        S.R15 = 0x40000
        -- 0x0002483c SW
        S.mem[(S.R24 + (40))] = S.R15
        -- 0x00024840 SW
        S.mem[(S.R24 + (20))] = S.R9
        -- 0x00024844 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00024848 JAL
        S.R1 = 0x2484c
        S.pc = 0x35914
        return
end
EsoDoom.AotBlockInsnCounts[0x24828] = 9

EsoDoom.AotBlocks[0x2482c] = function(S)
        -- 0x0002482c LW
        S.R11 = S.mem[(S.R9 + (0))] or 0
        -- 0x00024830 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024834 SW
        S.mem[(S.R24 + (24))] = S.R15
        -- 0x00024838 LUI
        S.R15 = 0x40000
        -- 0x0002483c SW
        S.mem[(S.R24 + (40))] = S.R15
        -- 0x00024840 SW
        S.mem[(S.R24 + (20))] = S.R9
        -- 0x00024844 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00024848 JAL
        S.R1 = 0x2484c
        S.pc = 0x35914
        return
end
EsoDoom.AotBlockInsnCounts[0x2482c] = 8

EsoDoom.AotBlocks[0x24848] = function(S)
        -- 0x00024848 JAL
        S.R1 = 0x2484c
        S.pc = 0x35914
        return
end
EsoDoom.AotBlockInsnCounts[0x24848] = 1

EsoDoom.AotBlocks[0x2484c] = function(S)
        -- 0x0002484c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00024850 SW
        S.mem[(S.R24 + (36))] = S.R10
        -- 0x00024854 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00024858 JAL
        S.R1 = 0x2485c
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x2484c] = 4

EsoDoom.AotBlocks[0x2485c] = function(S)
        -- 0x0002485c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024860 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x24a3c else S.pc = 0x24864 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2485c] = 2

EsoDoom.AotBlocks[0x24864] = function(S)
        -- 0x00024864 MUL
        do local a = S.R10; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00024868 LW
        S.R9 = S.mem[(S.R3 + (-192))] or 0
        -- 0x0002486c ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00024870 LW
        S.R15 = S.mem[(S.R9 + (76))] or 0
        -- 0x00024874 BEQ
        if S.R15 == S.R0 then S.pc = 0x24c30 else S.pc = 0x24878 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24864] = 5

EsoDoom.AotBlocks[0x24878] = function(S)
        -- 0x00024878 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002487c ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00024880 JAL
        S.R1 = 0x24884
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x24878] = 3

EsoDoom.AotBlocks[0x24884] = function(S)
        -- 0x00024884 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024888 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x24a3c else S.pc = 0x2488c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x24884] = 2

EsoDoom.AotBlocks[0x2488c] = function(S)
        -- 0x0002488c MUL
        do local a = S.R10; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00024890 LW
        S.R9 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00024894 ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00024898 LW
        S.R15 = S.mem[(S.R9 + (76))] or 0
        -- 0x0002489c BNE
        if S.R15 ~= S.R0 then S.pc = 0x242fc else S.pc = 0x248a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2488c] = 5

EsoDoom.AotBlocks[0x248a0] = function(S)
        -- 0x000248a0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000248a4 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x000248a8 ADDI
        S.R10 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x000248ac JAL
        S.R1 = 0x248b0
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x248a0] = 4

EsoDoom.AotBlocks[0x248b0] = function(S)
        -- 0x000248b0 ADDI
        S.R24 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000248b4 JAL
        S.R1 = 0x248b8
        S.pc = 0x38f30
        return
end
EsoDoom.AotBlockInsnCounts[0x248b0] = 2

EsoDoom.AotBlocks[0x248b8] = function(S)
        -- 0x000248b8 ADDI
        S.R15 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x000248bc SW
        S.mem[(S.R9 + (76))] = S.R24
        -- 0x000248c0 SW
        S.mem[(S.R24 + (8))] = S.R22
        -- 0x000248c4 SW
        S.mem[(S.R24 + (16))] = S.R0
        -- 0x000248c8 SW
        S.mem[(S.R24 + (12))] = S.R15
        -- 0x000248cc JAL
        S.pc = 0x2482c
        return
end
EsoDoom.AotBlockInsnCounts[0x248b8] = 6

EsoDoom.AotBlocks[0x248d0] = function(S)
        -- 0x000248d0 ADDI
        S.R18 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x000248d4 LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x000248d8 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000248dc SW
        S.mem[(S.R24 + (24))] = S.R14
        -- 0x000248e0 LUI
        S.R14 = 0x2000000
        -- 0x000248e4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000248e8 SW
        S.mem[(S.R24 + (36))] = S.R15
        -- 0x000248ec LUI
        S.R15 = 0x10000
        -- 0x000248f0 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000248f4 SW
        S.mem[(S.R24 + (20))] = S.R9
        -- 0x000248f8 SW
        S.mem[(S.R24 + (40))] = S.R15
        -- 0x000248fc ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00024900 JAL
        S.R1 = 0x24904
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x248d0] = 13

EsoDoom.AotBlocks[0x248d4] = function(S)
        -- 0x000248d4 LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x000248d8 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000248dc SW
        S.mem[(S.R24 + (24))] = S.R14
        -- 0x000248e0 LUI
        S.R14 = 0x2000000
        -- 0x000248e4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000248e8 SW
        S.mem[(S.R24 + (36))] = S.R15
        -- 0x000248ec LUI
        S.R15 = 0x10000
        -- 0x000248f0 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000248f4 SW
        S.mem[(S.R24 + (20))] = S.R9
        -- 0x000248f8 SW
        S.mem[(S.R24 + (40))] = S.R15
        -- 0x000248fc ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00024900 JAL
        S.R1 = 0x24904
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x248d4] = 12

EsoDoom.AotBlocks[0x24904] = function(S)
        -- 0x00024904 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024908 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x24a3c else S.pc = 0x2490c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x24904] = 2

EsoDoom.AotBlocks[0x2490c] = function(S)
        -- 0x0002490c MUL
        do local a = S.R10; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00024910 LW
        S.R9 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00024914 ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00024918 LW
        S.R15 = S.mem[(S.R9 + (76))] or 0
        -- 0x0002491c BEQ
        if S.R15 == S.R0 then S.pc = 0x24c04 else S.pc = 0x24920 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2490c] = 5

EsoDoom.AotBlocks[0x24920] = function(S)
        -- 0x00024920 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024924 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00024928 JAL
        S.R1 = 0x2492c
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x24920] = 3

EsoDoom.AotBlocks[0x2492c] = function(S)
        -- 0x0002492c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024930 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x24a3c else S.pc = 0x24934 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2492c] = 2

EsoDoom.AotBlocks[0x24934] = function(S)
        -- 0x00024934 MUL
        do local a = S.R10; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00024938 LW
        S.R9 = S.mem[(S.R3 + (-192))] or 0
        -- 0x0002493c ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00024940 LW
        S.R15 = S.mem[(S.R9 + (76))] or 0
        -- 0x00024944 BNE
        if S.R15 ~= S.R0 then S.pc = 0x242fc else S.pc = 0x24948 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24934] = 5

EsoDoom.AotBlocks[0x24948] = function(S)
        -- 0x00024948 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002494c ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00024950 ADDI
        S.R10 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00024954 JAL
        S.R1 = 0x24958
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x24948] = 4

EsoDoom.AotBlocks[0x24958] = function(S)
        -- 0x00024958 ADDI
        S.R24 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002495c JAL
        S.R1 = 0x24960
        S.pc = 0x38f30
        return
end
EsoDoom.AotBlockInsnCounts[0x24958] = 2

EsoDoom.AotBlocks[0x24960] = function(S)
        -- 0x00024960 ADDI
        S.R15 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x00024964 SW
        S.mem[(S.R9 + (76))] = S.R24
        -- 0x00024968 SW
        S.mem[(S.R24 + (8))] = S.R22
        -- 0x0002496c SW
        S.mem[(S.R24 + (16))] = S.R0
        -- 0x00024970 SW
        S.mem[(S.R24 + (12))] = S.R15
        -- 0x00024974 JAL
        S.pc = 0x248d4
        return
end
EsoDoom.AotBlockInsnCounts[0x24960] = 6

EsoDoom.AotBlocks[0x24978] = function(S)
        -- 0x00024978 ADDI
        S.R18 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x0002497c LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x00024980 LW
        S.R14 = S.mem[(S.R20 + (48))] or 0
        -- 0x00024984 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024988 SW
        S.mem[(S.R24 + (24))] = S.R13
        -- 0x0002498c LUI
        S.R13 = 0x180000
        -- 0x00024990 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00024994 LUI
        S.R13 = 0x10000
        -- 0x00024998 SW
        S.mem[(S.R24 + (40))] = S.R13
        -- 0x0002499c SW
        S.mem[(S.R24 + (36))] = S.R15
        -- 0x000249a0 LH
        do local a = S.R14 + (8); local m = a % 4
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
        -- 0x000249a4 LH
        do local a = S.R14 + (14); local m = a % 4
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
        -- 0x000249a8 SW
        S.mem[(S.R24 + (20))] = S.R9
        -- 0x000249ac ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000249b0 SH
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
        -- 0x000249b4 SH
        do local a = S.R9 + (14)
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
        -- 0x000249b8 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000249bc JAL
        S.R1 = 0x249c0
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x24978] = 18

EsoDoom.AotBlocks[0x2497c] = function(S)
        -- 0x0002497c LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x00024980 LW
        S.R14 = S.mem[(S.R20 + (48))] or 0
        -- 0x00024984 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024988 SW
        S.mem[(S.R24 + (24))] = S.R13
        -- 0x0002498c LUI
        S.R13 = 0x180000
        -- 0x00024990 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00024994 LUI
        S.R13 = 0x10000
        -- 0x00024998 SW
        S.mem[(S.R24 + (40))] = S.R13
        -- 0x0002499c SW
        S.mem[(S.R24 + (36))] = S.R15
        -- 0x000249a0 LH
        do local a = S.R14 + (8); local m = a % 4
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
        -- 0x000249a4 LH
        do local a = S.R14 + (14); local m = a % 4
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
        -- 0x000249a8 SW
        S.mem[(S.R24 + (20))] = S.R9
        -- 0x000249ac ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000249b0 SH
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
        -- 0x000249b4 SH
        do local a = S.R9 + (14)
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
        -- 0x000249b8 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000249bc JAL
        S.R1 = 0x249c0
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x2497c] = 17

EsoDoom.AotBlocks[0x249c0] = function(S)
        -- 0x000249c0 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000249c4 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x24a3c else S.pc = 0x249c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x249c0] = 2

EsoDoom.AotBlocks[0x249c8] = function(S)
        -- 0x000249c8 MUL
        do local a = S.R10; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000249cc LW
        S.R9 = S.mem[(S.R3 + (-192))] or 0
        -- 0x000249d0 ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x000249d4 LW
        S.R15 = S.mem[(S.R9 + (76))] or 0
        -- 0x000249d8 BEQ
        if S.R15 == S.R0 then S.pc = 0x24b98 else S.pc = 0x249dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x249c8] = 5

EsoDoom.AotBlocks[0x249dc] = function(S)
        -- 0x000249dc ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000249e0 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000249e4 JAL
        S.R1 = 0x249e8
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x249dc] = 3

EsoDoom.AotBlocks[0x249e8] = function(S)
        -- 0x000249e8 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000249ec BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x24a3c else S.pc = 0x249f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x249e8] = 2

EsoDoom.AotBlocks[0x249f0] = function(S)
        -- 0x000249f0 MUL
        do local a = S.R10; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000249f4 LW
        S.R9 = S.mem[(S.R3 + (-192))] or 0
        -- 0x000249f8 ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x000249fc LW
        S.R15 = S.mem[(S.R9 + (76))] or 0
        -- 0x00024a00 BNE
        if S.R15 ~= S.R0 then S.pc = 0x242fc else S.pc = 0x24a04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x249f0] = 5

EsoDoom.AotBlocks[0x24a04] = function(S)
        -- 0x00024a04 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024a08 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00024a0c ADDI
        S.R10 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00024a10 JAL
        S.R1 = 0x24a14
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x24a04] = 4

EsoDoom.AotBlocks[0x24a14] = function(S)
        -- 0x00024a14 ADDI
        S.R24 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024a18 JAL
        S.R1 = 0x24a1c
        S.pc = 0x38f30
        return
end
EsoDoom.AotBlockInsnCounts[0x24a14] = 2

EsoDoom.AotBlocks[0x24a1c] = function(S)
        -- 0x00024a1c ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00024a20 SW
        S.mem[(S.R9 + (76))] = S.R24
        -- 0x00024a24 SW
        S.mem[(S.R24 + (8))] = S.R22
        -- 0x00024a28 SW
        S.mem[(S.R24 + (16))] = S.R0
        -- 0x00024a2c SW
        S.mem[(S.R24 + (12))] = S.R15
        -- 0x00024a30 JAL
        S.pc = 0x2497c
        return
end
EsoDoom.AotBlockInsnCounts[0x24a1c] = 6

EsoDoom.AotBlocks[0x24a34] = function(S)
        -- 0x00024a34 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024a38 JAL
        S.pc = 0x244a4
        return
end
EsoDoom.AotBlockInsnCounts[0x24a34] = 2

EsoDoom.AotBlocks[0x24a3c] = function(S)
        -- 0x00024a3c ADDI
        S.R18 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024a40 JAL
        S.pc = 0x24314
        return
end
EsoDoom.AotBlockInsnCounts[0x24a3c] = 2

EsoDoom.AotBlocks[0x24a44] = function(S)
        -- 0x00024a44 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024a48 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00024a4c ADDI
        S.R10 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00024a50 JAL
        S.R1 = 0x24a54
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x24a44] = 4

EsoDoom.AotBlocks[0x24a54] = function(S)
        -- 0x00024a54 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024a58 JAL
        S.R1 = 0x24a5c
        S.pc = 0x38f30
        return
end
EsoDoom.AotBlockInsnCounts[0x24a54] = 2

EsoDoom.AotBlocks[0x24a5c] = function(S)
        -- 0x00024a5c LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x00024a60 SW
        S.mem[(S.R9 + (76))] = S.R18
        -- 0x00024a64 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00024a68 LUI
        S.R13 = 0x180000
        -- 0x00024a6c ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00024a70 SW
        S.mem[(S.R18 + (36))] = S.R15
        -- 0x00024a74 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024a78 LUI
        S.R15 = 0x10000
        -- 0x00024a7c SW
        S.mem[(S.R18 + (8))] = S.R22
        -- 0x00024a80 SW
        S.mem[(S.R18 + (16))] = S.R0
        -- 0x00024a84 SW
        S.mem[(S.R18 + (24))] = S.R13
        -- 0x00024a88 SW
        S.mem[(S.R18 + (20))] = S.R9
        -- 0x00024a8c SW
        S.mem[(S.R18 + (40))] = S.R15
        -- 0x00024a90 SW
        S.mem[(S.R18 + (12))] = S.R14
        -- 0x00024a94 ADDI
        S.R18 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024a98 JAL
        S.pc = 0x24300
        return
end
EsoDoom.AotBlockInsnCounts[0x24a5c] = 16

EsoDoom.AotBlocks[0x24a6c] = function(S)
        -- 0x00024a6c ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00024a70 SW
        S.mem[(S.R18 + (36))] = S.R15
        -- 0x00024a74 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024a78 LUI
        S.R15 = 0x10000
        -- 0x00024a7c SW
        S.mem[(S.R18 + (8))] = S.R22
        -- 0x00024a80 SW
        S.mem[(S.R18 + (16))] = S.R0
        -- 0x00024a84 SW
        S.mem[(S.R18 + (24))] = S.R13
        -- 0x00024a88 SW
        S.mem[(S.R18 + (20))] = S.R9
        -- 0x00024a8c SW
        S.mem[(S.R18 + (40))] = S.R15
        -- 0x00024a90 SW
        S.mem[(S.R18 + (12))] = S.R14
        -- 0x00024a94 ADDI
        S.R18 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024a98 JAL
        S.pc = 0x24300
        return
end
EsoDoom.AotBlockInsnCounts[0x24a6c] = 12

EsoDoom.AotBlocks[0x24a9c] = function(S)
        -- 0x00024a9c ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00024aa0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024aa4 ADDI
        S.R10 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00024aa8 JAL
        S.R1 = 0x24aac
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x24a9c] = 4

EsoDoom.AotBlocks[0x24aac] = function(S)
        -- 0x00024aac ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024ab0 JAL
        S.R1 = 0x24ab4
        S.pc = 0x38f30
        return
end
EsoDoom.AotBlockInsnCounts[0x24aac] = 2

EsoDoom.AotBlocks[0x24ab4] = function(S)
        -- 0x00024ab4 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024ab8 SW
        S.mem[(S.R9 + (76))] = S.R18
        -- 0x00024abc LW
        S.R11 = S.mem[(S.R9 + (0))] or 0
        -- 0x00024ac0 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00024ac4 SW
        S.mem[(S.R18 + (24))] = S.R14
        -- 0x00024ac8 SW
        S.mem[(S.R18 + (8))] = S.R22
        -- 0x00024acc SW
        S.mem[(S.R18 + (16))] = S.R0
        -- 0x00024ad0 SW
        S.mem[(S.R18 + (20))] = S.R9
        -- 0x00024ad4 LUI
        S.R14 = 0x10000
        -- 0x00024ad8 SW
        S.mem[(S.R18 + (40))] = S.R14
        -- 0x00024adc SW
        S.mem[(S.R18 + (12))] = S.R15
        -- 0x00024ae0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00024ae4 JAL
        S.R1 = 0x24ae8
        S.pc = 0x35914
        return
end
EsoDoom.AotBlockInsnCounts[0x24ab4] = 13

EsoDoom.AotBlocks[0x24ad8] = function(S)
        -- 0x00024ad8 SW
        S.mem[(S.R18 + (40))] = S.R14
        -- 0x00024adc SW
        S.mem[(S.R18 + (12))] = S.R15
        -- 0x00024ae0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00024ae4 JAL
        S.R1 = 0x24ae8
        S.pc = 0x35914
        return
end
EsoDoom.AotBlockInsnCounts[0x24ad8] = 4

EsoDoom.AotBlocks[0x24ae8] = function(S)
        -- 0x00024ae8 SW
        S.mem[(S.R18 + (36))] = S.R10
        -- 0x00024aec ADDI
        S.R18 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024af0 JAL
        S.pc = 0x24300
        return
end
EsoDoom.AotBlockInsnCounts[0x24ae8] = 3

EsoDoom.AotBlocks[0x24af4] = function(S)
        -- 0x00024af4 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024af8 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00024afc ADDI
        S.R10 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00024b00 JAL
        S.R1 = 0x24b04
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x24af4] = 4

EsoDoom.AotBlocks[0x24b04] = function(S)
        -- 0x00024b04 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024b08 JAL
        S.R1 = 0x24b0c
        S.pc = 0x38f30
        return
end
EsoDoom.AotBlockInsnCounts[0x24b04] = 2

EsoDoom.AotBlocks[0x24b0c] = function(S)
        -- 0x00024b0c ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00024b10 SW
        S.mem[(S.R9 + (76))] = S.R18
        -- 0x00024b14 SW
        S.mem[(S.R18 + (24))] = S.R14
        -- 0x00024b18 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024b1c LUI
        S.R14 = 0x10000
        -- 0x00024b20 SW
        S.mem[(S.R18 + (8))] = S.R22
        -- 0x00024b24 SW
        S.mem[(S.R18 + (16))] = S.R0
        -- 0x00024b28 SW
        S.mem[(S.R18 + (20))] = S.R9
        -- 0x00024b2c SW
        S.mem[(S.R18 + (40))] = S.R14
        -- 0x00024b30 SW
        S.mem[(S.R18 + (12))] = S.R15
        -- 0x00024b34 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00024b38 JAL
        S.R1 = 0x24b3c
        S.pc = 0x35858
        return
end
EsoDoom.AotBlockInsnCounts[0x24b0c] = 12

EsoDoom.AotBlocks[0x24b3c] = function(S)
        -- 0x00024b3c SW
        S.mem[(S.R18 + (36))] = S.R10
        -- 0x00024b40 ADDI
        S.R18 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024b44 JAL
        S.pc = 0x24300
        return
end
EsoDoom.AotBlockInsnCounts[0x24b3c] = 3

EsoDoom.AotBlocks[0x24b48] = function(S)
        -- 0x00024b48 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024b4c ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00024b50 ADDI
        S.R10 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00024b54 JAL
        S.R1 = 0x24b58
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x24b48] = 4

EsoDoom.AotBlocks[0x24b58] = function(S)
        -- 0x00024b58 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024b5c JAL
        S.R1 = 0x24b60
        S.pc = 0x38f30
        return
end
EsoDoom.AotBlockInsnCounts[0x24b58] = 2

EsoDoom.AotBlocks[0x24b60] = function(S)
        -- 0x00024b60 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00024b64 SW
        S.mem[(S.R9 + (76))] = S.R18
        -- 0x00024b68 SW
        S.mem[(S.R18 + (24))] = S.R15
        -- 0x00024b6c LUI
        S.R15 = 0x10000
        -- 0x00024b70 SW
        S.mem[(S.R18 + (8))] = S.R22
        -- 0x00024b74 SW
        S.mem[(S.R18 + (12))] = S.R0
        -- 0x00024b78 SW
        S.mem[(S.R18 + (16))] = S.R0
        -- 0x00024b7c SW
        S.mem[(S.R18 + (20))] = S.R9
        -- 0x00024b80 SW
        S.mem[(S.R18 + (40))] = S.R15
        -- 0x00024b84 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00024b88 JAL
        S.R1 = 0x24b8c
        S.pc = 0x358b0
        return
end
EsoDoom.AotBlockInsnCounts[0x24b60] = 11

EsoDoom.AotBlocks[0x24b8c] = function(S)
        -- 0x00024b8c SW
        S.mem[(S.R18 + (36))] = S.R10
        -- 0x00024b90 ADDI
        S.R18 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024b94 JAL
        S.pc = 0x24300
        return
end
EsoDoom.AotBlockInsnCounts[0x24b8c] = 3

EsoDoom.AotBlocks[0x24b98] = function(S)
        -- 0x00024b98 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024b9c ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00024ba0 ADDI
        S.R10 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00024ba4 JAL
        S.R1 = 0x24ba8
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x24b98] = 4

EsoDoom.AotBlocks[0x24ba8] = function(S)
        -- 0x00024ba8 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024bac JAL
        S.R1 = 0x24bb0
        S.pc = 0x38f30
        return
end
EsoDoom.AotBlockInsnCounts[0x24ba8] = 2

EsoDoom.AotBlocks[0x24bb0] = function(S)
        -- 0x00024bb0 LW
        S.R14 = S.mem[(S.R20 + (48))] or 0
        -- 0x00024bb4 LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x00024bb8 SW
        S.mem[(S.R9 + (76))] = S.R18
        -- 0x00024bbc LH
        do local a = S.R14 + (8); local m = a % 4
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
        -- 0x00024bc0 LUI
        S.R12 = 0x180000
        -- 0x00024bc4 LH
        do local a = S.R14 + (14); local m = a % 4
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
        -- 0x00024bc8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024bcc SW
        S.mem[(S.R18 + (24))] = S.R11
        -- 0x00024bd0 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00024bd4 LUI
        S.R11 = 0x10000
        -- 0x00024bd8 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00024bdc SW
        S.mem[(S.R18 + (8))] = S.R22
        -- 0x00024be0 SW
        S.mem[(S.R18 + (16))] = S.R0
        -- 0x00024be4 SW
        S.mem[(S.R18 + (20))] = S.R9
        -- 0x00024be8 SW
        S.mem[(S.R18 + (40))] = S.R11
        -- 0x00024bec SW
        S.mem[(S.R18 + (36))] = S.R15
        -- 0x00024bf0 SW
        S.mem[(S.R18 + (12))] = S.R12
        -- 0x00024bf4 SH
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
        -- 0x00024bf8 SH
        do local a = S.R9 + (14)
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
        -- 0x00024bfc ADDI
        S.R18 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024c00 JAL
        S.pc = 0x24300
        return
end
EsoDoom.AotBlockInsnCounts[0x24bb0] = 21

EsoDoom.AotBlocks[0x24c04] = function(S)
        -- 0x00024c04 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024c08 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00024c0c ADDI
        S.R10 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00024c10 JAL
        S.R1 = 0x24c14
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x24c04] = 4

EsoDoom.AotBlocks[0x24c14] = function(S)
        -- 0x00024c14 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024c18 JAL
        S.R1 = 0x24c1c
        S.pc = 0x38f30
        return
end
EsoDoom.AotBlockInsnCounts[0x24c14] = 2

EsoDoom.AotBlocks[0x24c1c] = function(S)
        -- 0x00024c1c LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x00024c20 SW
        S.mem[(S.R9 + (76))] = S.R18
        -- 0x00024c24 ADDI
        S.R14 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x00024c28 LUI
        S.R13 = 0x2000000
        -- 0x00024c2c JAL
        S.pc = 0x24a6c
        return
end
EsoDoom.AotBlockInsnCounts[0x24c1c] = 5

EsoDoom.AotBlocks[0x24c30] = function(S)
        -- 0x00024c30 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00024c34 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024c38 ADDI
        S.R10 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00024c3c JAL
        S.R1 = 0x24c40
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x24c30] = 4

EsoDoom.AotBlocks[0x24c40] = function(S)
        -- 0x00024c40 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024c44 JAL
        S.R1 = 0x24c48
        S.pc = 0x38f30
        return
end
EsoDoom.AotBlockInsnCounts[0x24c40] = 2

EsoDoom.AotBlocks[0x24c48] = function(S)
        -- 0x00024c48 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024c4c SW
        S.mem[(S.R9 + (76))] = S.R18
        -- 0x00024c50 LW
        S.R11 = S.mem[(S.R9 + (0))] or 0
        -- 0x00024c54 ADDI
        S.R15 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00024c58 SW
        S.mem[(S.R18 + (24))] = S.R14
        -- 0x00024c5c SW
        S.mem[(S.R18 + (8))] = S.R22
        -- 0x00024c60 SW
        S.mem[(S.R18 + (16))] = S.R0
        -- 0x00024c64 SW
        S.mem[(S.R18 + (20))] = S.R9
        -- 0x00024c68 LUI
        S.R14 = 0x40000
        -- 0x00024c6c JAL
        S.pc = 0x24ad8
        return
end
EsoDoom.AotBlockInsnCounts[0x24c48] = 10

EsoDoom.AotBlocks[0x24c70] = function(S)
        -- 0x00024c70 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024c74 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00024c78 ADDI
        S.R10 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00024c7c JAL
        S.R1 = 0x24c80
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x24c70] = 4

EsoDoom.AotBlocks[0x24c80] = function(S)
        -- 0x00024c80 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00024c84 JAL
        S.R1 = 0x24c88
        S.pc = 0x38f30
        return
end
EsoDoom.AotBlockInsnCounts[0x24c80] = 2

EsoDoom.AotBlocks[0x24c88] = function(S)
        -- 0x00024c88 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00024c8c ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00024c90 ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00024c94 SW
        S.mem[(S.R24 + (76))] = S.R15
        -- 0x00024c98 SW
        S.mem[(S.R15 + (12))] = S.R14
        -- 0x00024c9c SW
        S.mem[(S.R15 + (8))] = S.R22
        -- 0x00024ca0 SW
        S.mem[(S.R15 + (16))] = S.R0
        -- 0x00024ca4 SW
        S.mem[(S.R15 + (24))] = S.R13
        -- 0x00024ca8 SW
        S.mem[(S.R15 + (20))] = S.R24
        -- 0x00024cac SW
        S.mem[(S.R15 + (40))] = S.R18
        -- 0x00024cb0 ADDI
        S.R10 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00024cb4 JAL
        S.R1 = 0x24cb8
        S.pc = 0x358b0
        return
end
EsoDoom.AotBlockInsnCounts[0x24c88] = 12

EsoDoom.AotBlocks[0x24cb8] = function(S)
        -- 0x00024cb8 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00024cbc LW
        S.R14 = S.mem[(S.R24 + (0))] or 0
        -- 0x00024cc0 SW
        S.mem[(S.R15 + (36))] = S.R10
        -- 0x00024cc4 BEQ
        if S.R10 == S.R14 then S.pc = 0x242fc else S.pc = 0x24cc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24cb8] = 4

EsoDoom.AotBlocks[0x24cc8] = function(S)
        -- 0x00024cc8 ADD
        S.R10 = BitAnd((S.R10 + S.R9), 0xFFFFFFFF)
        -- 0x00024ccc SW
        S.mem[(S.R15 + (36))] = S.R10
        -- 0x00024cd0 ADDI
        S.R18 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024cd4 JAL
        S.pc = 0x24300
        return
end
EsoDoom.AotBlockInsnCounts[0x24cc8] = 4

EsoDoom.AotBlocks[0x24cd8] = function(S)
        -- 0x00024cd8 LUI
        S.R15 = 0x80000000
        -- 0x00024cdc ADDI
        S.R25 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00024ce0 JAL
        S.pc = 0x24404
        return
end
EsoDoom.AotBlockInsnCounts[0x24cd8] = 3

EsoDoom.AotBlocks[0x24ce4] = function(S)
        -- 0x00024ce4 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x00024ce8 SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x00024cec LUI
        S.R25 = 0xba2e9000
        -- 0x00024cf0 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x00024cf4 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x00024cf8 SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x00024cfc SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x00024d00 SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x00024d04 SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x00024d08 SW
        S.mem[(S.R2 + (40))] = S.R24
        -- 0x00024d0c SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x00024d10 SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x00024d14 SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x00024d18 SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x00024d1c SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x00024d20 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024d24 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x00024d28 ADDI
        S.R25 = BitAnd((S.R25 + (-1117)), 0xFFFFFFFF)
        -- 0x00024d2c ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024d30 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024d34 ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024d38 ADDI
        S.R24 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00024d3c ADDI
        S.R19 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024d40 ADDI
        S.R18 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x00024d44 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00024d48 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00024d4c JAL
        S.R1 = 0x24d50
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x24ce4] = 27

EsoDoom.AotBlocks[0x24d40] = function(S)
        -- 0x00024d40 ADDI
        S.R18 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x00024d44 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00024d48 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00024d4c JAL
        S.R1 = 0x24d50
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x24d40] = 4

EsoDoom.AotBlocks[0x24d44] = function(S)
        -- 0x00024d44 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00024d48 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00024d4c JAL
        S.R1 = 0x24d50
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x24d44] = 3

EsoDoom.AotBlocks[0x24d50] = function(S)
        -- 0x00024d50 ADDI
        S.R24 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024d54 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x24e64 else S.pc = 0x24d58 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x24d50] = 2

EsoDoom.AotBlocks[0x24d58] = function(S)
        -- 0x00024d58 MUL
        do local a = S.R24; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00024d5c LW
        S.R23 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00024d60 ADD
        S.R23 = BitAnd((S.R23 + S.R15), 0xFFFFFFFF)
        -- 0x00024d64 LW
        S.R15 = S.mem[(S.R23 + (76))] or 0
        -- 0x00024d68 BNE
        if S.R15 ~= S.R0 then S.pc = 0x24d44 else S.pc = 0x24d6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x24d58] = 5

EsoDoom.AotBlocks[0x24d6c] = function(S)
        -- 0x00024d6c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024d70 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00024d74 ADDI
        S.R10 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00024d78 JAL
        S.R1 = 0x24d7c
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x24d6c] = 4

EsoDoom.AotBlocks[0x24d7c] = function(S)
        -- 0x00024d7c ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024d80 JAL
        S.R1 = 0x24d84
        S.pc = 0x38f30
        return
end
EsoDoom.AotBlockInsnCounts[0x24d7c] = 2

EsoDoom.AotBlocks[0x24d84] = function(S)
        -- 0x00024d84 LUI
        S.R18 = 0x24000
        -- 0x00024d88 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00024d8c SW
        S.mem[(S.R23 + (76))] = S.R22
        -- 0x00024d90 ADDI
        S.R18 = BitAnd((S.R18 + (-528)), 0xFFFFFFFF)
        -- 0x00024d94 SW
        S.mem[(S.R22 + (24))] = S.R19
        -- 0x00024d98 SW
        S.mem[(S.R22 + (20))] = S.R23
        -- 0x00024d9c SW
        S.mem[(S.R22 + (8))] = S.R18
        -- 0x00024da0 BEQ
        if S.R15 == S.R0 then S.pc = 0x24eb0 else S.pc = 0x24da4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24d84] = 8

EsoDoom.AotBlocks[0x24d9c] = function(S)
        -- 0x00024d9c SW
        S.mem[(S.R22 + (8))] = S.R18
        -- 0x00024da0 BEQ
        if S.R15 == S.R0 then S.pc = 0x24eb0 else S.pc = 0x24da4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24d9c] = 2

EsoDoom.AotBlocks[0x24da4] = function(S)
        -- 0x00024da4 BEQ
        if S.R15 == S.R19 then S.pc = 0x24ea4 else S.pc = 0x24da8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24da4] = 1

EsoDoom.AotBlocks[0x24da8] = function(S)
        -- 0x00024da8 LW
        S.R26 = S.mem[(S.R23 + (0))] or 0
        -- 0x00024dac LH
        do local a = S.R23 + (8); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R27 = h end
        -- 0x00024db0 SW
        S.mem[(S.R22 + (40))] = S.R20
        -- 0x00024db4 ADD
        S.R26 = BitAnd((S.R9 + S.R26), 0xFFFFFFFF)
        -- 0x00024db8 SW
        S.mem[(S.R22 + (36))] = S.R26
        -- 0x00024dbc LW
        S.R10 = S.mem[(S.R23 + (80))] or 0
        -- 0x00024dc0 ADDI
        S.R22 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024dc4 BGE
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x24d40 else S.pc = 0x24dc8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x24da8] = 8

EsoDoom.AotBlocks[0x24dbc] = function(S)
        -- 0x00024dbc LW
        S.R10 = S.mem[(S.R23 + (80))] or 0
        -- 0x00024dc0 ADDI
        S.R22 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024dc4 BGE
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x24d40 else S.pc = 0x24dc8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x24dbc] = 3

EsoDoom.AotBlocks[0x24dc8] = function(S)
        -- 0x00024dc8 LW
        S.R14 = S.mem[(S.R23 + (84))] or 0
        -- 0x00024dcc LW
        S.R11 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00024dd0 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024dd4 LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x00024dd8 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00024ddc ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00024de0 LHU
        do local a = S.R12 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x00024de4 ADDI
        S.R22 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024de8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x00024dec BEQ
        if S.R15 == S.R0 then S.pc = 0x24e1c else S.pc = 0x24df0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24dc8] = 10

EsoDoom.AotBlocks[0x24dd4] = function(S)
        -- 0x00024dd4 LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x00024dd8 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00024ddc ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00024de0 LHU
        do local a = S.R12 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x00024de4 ADDI
        S.R22 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024de8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x00024dec BEQ
        if S.R15 == S.R0 then S.pc = 0x24e1c else S.pc = 0x24df0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24dd4] = 7

EsoDoom.AotBlocks[0x24df0] = function(S)
        -- 0x00024df0 LW
        S.R15 = S.mem[(S.R12 + (48))] or 0
        -- 0x00024df4 SUB
        S.R15 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x00024df8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x00024dfc MUL
        do local a = S.R15; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00024e00 BNE
        if S.R24 ~= S.R15 then S.pc = 0x24e1c else S.pc = 0x24e04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24df0] = 5

EsoDoom.AotBlocks[0x24e00] = function(S)
        -- 0x00024e00 BNE
        if S.R24 ~= S.R15 then S.pc = 0x24e1c else S.pc = 0x24e04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24e00] = 1

EsoDoom.AotBlocks[0x24e04] = function(S)
        -- 0x00024e04 LW
        S.R23 = S.mem[(S.R12 + (52))] or 0
        -- 0x00024e08 LH
        do local a = S.R23 + (8); local m = a % 4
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
        -- 0x00024e0c BNE
        if S.R15 ~= S.R27 then S.pc = 0x24e1c else S.pc = 0x24e10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24e04] = 3

EsoDoom.AotBlocks[0x24e10] = function(S)
        -- 0x00024e10 LW
        S.R15 = S.mem[(S.R23 + (76))] or 0
        -- 0x00024e14 ADD
        S.R26 = BitAnd((S.R26 + S.R9), 0xFFFFFFFF)
        -- 0x00024e18 BEQ
        if S.R15 == S.R0 then S.pc = 0x24e24 else S.pc = 0x24e1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x24e10] = 3

EsoDoom.AotBlocks[0x24e1c] = function(S)
        -- 0x00024e1c BNE
        if S.R10 ~= S.R13 then S.pc = 0x24dd4 else S.pc = 0x24e20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24e1c] = 1

EsoDoom.AotBlocks[0x24e20] = function(S)
        -- 0x00024e20 JAL
        S.pc = 0x24d40
        return
end
EsoDoom.AotBlockInsnCounts[0x24e20] = 1

EsoDoom.AotBlocks[0x24e24] = function(S)
        -- 0x00024e24 SUB
        S.R11 = BitAnd((S.R23 - S.R11), 0xFFFFFFFF)
        -- 0x00024e28 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 3), 0xFFFFFFFF)
        -- 0x00024e2c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024e30 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00024e34 ADDI
        S.R10 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00024e38 MUL
        do local a = S.R15; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R24 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00024e3c JAL
        S.R1 = 0x24e40
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x24e24] = 7

EsoDoom.AotBlocks[0x24e40] = function(S)
        -- 0x00024e40 ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024e44 JAL
        S.R1 = 0x24e48
        S.pc = 0x38f30
        return
end
EsoDoom.AotBlockInsnCounts[0x24e40] = 2

EsoDoom.AotBlocks[0x24e48] = function(S)
        -- 0x00024e48 SW
        S.mem[(S.R23 + (76))] = S.R22
        -- 0x00024e4c SW
        S.mem[(S.R22 + (8))] = S.R18
        -- 0x00024e50 SW
        S.mem[(S.R22 + (24))] = S.R19
        -- 0x00024e54 SW
        S.mem[(S.R22 + (20))] = S.R23
        -- 0x00024e58 SW
        S.mem[(S.R22 + (40))] = S.R20
        -- 0x00024e5c SW
        S.mem[(S.R22 + (36))] = S.R26
        -- 0x00024e60 JAL
        S.pc = 0x24dbc
        return
end
EsoDoom.AotBlockInsnCounts[0x24e48] = 7

EsoDoom.AotBlocks[0x24e4c] = function(S)
        -- 0x00024e4c SW
        S.mem[(S.R22 + (8))] = S.R18
        -- 0x00024e50 SW
        S.mem[(S.R22 + (24))] = S.R19
        -- 0x00024e54 SW
        S.mem[(S.R22 + (20))] = S.R23
        -- 0x00024e58 SW
        S.mem[(S.R22 + (40))] = S.R20
        -- 0x00024e5c SW
        S.mem[(S.R22 + (36))] = S.R26
        -- 0x00024e60 JAL
        S.pc = 0x24dbc
        return
end
EsoDoom.AotBlockInsnCounts[0x24e4c] = 6

EsoDoom.AotBlocks[0x24e50] = function(S)
        -- 0x00024e50 SW
        S.mem[(S.R22 + (24))] = S.R19
        -- 0x00024e54 SW
        S.mem[(S.R22 + (20))] = S.R23
        -- 0x00024e58 SW
        S.mem[(S.R22 + (40))] = S.R20
        -- 0x00024e5c SW
        S.mem[(S.R22 + (36))] = S.R26
        -- 0x00024e60 JAL
        S.pc = 0x24dbc
        return
end
EsoDoom.AotBlockInsnCounts[0x24e50] = 5

EsoDoom.AotBlocks[0x24e64] = function(S)
        -- 0x00024e64 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00024e68 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x00024e6c LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x00024e70 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x00024e74 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x00024e78 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x00024e7c LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x00024e80 LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x00024e84 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x00024e88 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x00024e8c LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x00024e90 LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x00024e94 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00024e98 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x00024e9c ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00024ea0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24e64] = 16

EsoDoom.AotBlocks[0x24e9c] = function(S)
        -- 0x00024e9c ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00024ea0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24e9c] = 2

EsoDoom.AotBlocks[0x24ea4] = function(S)
        -- 0x00024ea4 LUI
        S.R20 = 0x40000
        -- 0x00024ea8 LUI
        S.R9 = 0x100000
        -- 0x00024eac JAL
        S.pc = 0x24da8
        return
end
EsoDoom.AotBlockInsnCounts[0x24ea4] = 3

EsoDoom.AotBlocks[0x24eb0] = function(S)
        -- 0x00024eb0 LUI
        S.R20 = 0x4000
        -- 0x00024eb4 LUI
        S.R9 = 0x80000
        -- 0x00024eb8 JAL
        S.pc = 0x24da8
        return
end
EsoDoom.AotBlockInsnCounts[0x24eb0] = 3

EsoDoom.AotBlocks[0x24ebc] = function(S)
        -- 0x00024ebc ADDI
        S.R13 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00024ec0 BEQ
        if S.R11 == S.R13 then S.pc = 0x24f48 else S.pc = 0x24ec4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24ebc] = 2

EsoDoom.AotBlocks[0x24ec4] = function(S)
        -- 0x00024ec4 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00024ec8 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00024ecc ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024ed0 BLTU
        if S.R13 < S.R11 then S.pc = 0x24f50 else S.pc = 0x24ed4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24ec4] = 4

EsoDoom.AotBlocks[0x24ed4] = function(S)
        -- 0x00024ed4 SLLI
        S.R17 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x00024ed8 ADD
        S.R11 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x00024edc LW
        S.R10 = S.mem[(S.R11 + (164))] or 0
        -- 0x00024ee0 LW
        S.R16 = S.mem[(S.R11 + (180))] or 0
        -- 0x00024ee4 BEQ
        if S.R10 == S.R16 then S.pc = 0x24f48 else S.pc = 0x24ee8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24ed4] = 5

EsoDoom.AotBlocks[0x24ee8] = function(S)
        -- 0x00024ee8 LUI
        S.R13 = 0x490000
        -- 0x00024eec ADDI
        S.R13 = BitAnd((S.R13 + (-588)), 0xFFFFFFFF)
        -- 0x00024ef0 ADD
        S.R13 = BitAnd((S.R13 + S.R17), 0xFFFFFFFF)
        -- 0x00024ef4 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00024ef8 BEQ
        if S.R12 == S.R0 then S.pc = 0x2500c else S.pc = 0x24efc end
        return
end
EsoDoom.AotBlockInsnCounts[0x24ee8] = 5

EsoDoom.AotBlocks[0x24efc] = function(S)
        -- 0x00024efc MUL
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00024f00 LW
        S.R13 = S.mem[(S.R3 + (-716))] or 0
        -- 0x00024f04 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0xfffffffb)
        -- 0x00024f08 BNE
        if S.R13 ~= S.R0 then S.pc = 0x24f10 else S.pc = 0x24f0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x24efc] = 4

EsoDoom.AotBlocks[0x24f00] = function(S)
        -- 0x00024f00 LW
        S.R13 = S.mem[(S.R3 + (-716))] or 0
        -- 0x00024f04 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0xfffffffb)
        -- 0x00024f08 BNE
        if S.R13 ~= S.R0 then S.pc = 0x24f10 else S.pc = 0x24f0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x24f00] = 3

EsoDoom.AotBlocks[0x24f0c] = function(S)
        -- 0x00024f0c SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x00024f10 ADD
        S.R12 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x00024f14 BGE
        do local a = S.R16; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x24f1c else S.pc = 0x24f18 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x24f0c] = 3

EsoDoom.AotBlocks[0x24f10] = function(S)
        -- 0x00024f10 ADD
        S.R12 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x00024f14 BGE
        do local a = S.R16; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x24f1c else S.pc = 0x24f18 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x24f10] = 2

EsoDoom.AotBlocks[0x24f18] = function(S)
        -- 0x00024f18 ADDI
        S.R12 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00024f1c SW
        S.mem[(S.R11 + (164))] = S.R12
        -- 0x00024f20 BNE
        if S.R10 ~= S.R0 then S.pc = 0x24f40 else S.pc = 0x24f24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24f18] = 3

EsoDoom.AotBlocks[0x24f1c] = function(S)
        -- 0x00024f1c SW
        S.mem[(S.R11 + (164))] = S.R12
        -- 0x00024f20 BNE
        if S.R10 ~= S.R0 then S.pc = 0x24f40 else S.pc = 0x24f24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24f1c] = 2

EsoDoom.AotBlocks[0x24f24] = function(S)
        -- 0x00024f24 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00024f28 BEQ
        if S.R15 == S.R13 then S.pc = 0x25074 else S.pc = 0x24f2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x24f24] = 2

EsoDoom.AotBlocks[0x24f2c] = function(S)
        -- 0x00024f2c BLTU
        if S.R13 < S.R15 then S.pc = 0x25024 else S.pc = 0x24f30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24f2c] = 1

EsoDoom.AotBlocks[0x24f30] = function(S)
        -- 0x00024f30 BEQ
        if S.R15 == S.R0 then S.pc = 0x25058 else S.pc = 0x24f34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24f30] = 1

EsoDoom.AotBlocks[0x24f34] = function(S)
        -- 0x00024f34 LW
        S.R12 = S.mem[(S.R14 + (120))] or 0
        -- 0x00024f38 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024f3c BGEU
        if S.R15 >= S.R12 then S.pc = 0x250b0 else S.pc = 0x24f40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24f34] = 3

EsoDoom.AotBlocks[0x24f40] = function(S)
        -- 0x00024f40 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024f44 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24f40] = 2

EsoDoom.AotBlocks[0x24f48] = function(S)
        -- 0x00024f48 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024f4c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24f48] = 2

EsoDoom.AotBlocks[0x24f50] = function(S)
        -- 0x00024f50 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00024f54 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00024f58 LUI
        S.R10 = 0x69000
        -- 0x00024f5c ADDI
        S.R10 = BitAnd((S.R10 + (548)), 0xFFFFFFFF)
        -- 0x00024f60 SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x00024f64 SW
        S.mem[(S.R2 + (4))] = S.R11
        -- 0x00024f68 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00024f6c JAL
        S.R1 = 0x24f70
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x24f50] = 8

EsoDoom.AotBlocks[0x24f70] = function(S)
        -- 0x00024f70 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x00024f74 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00024f78 LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x00024f7c SLLI
        S.R17 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00024f80 ADD
        S.R11 = BitAnd((S.R14 + S.R17), 0xFFFFFFFF)
        -- 0x00024f84 LW
        S.R10 = S.mem[(S.R11 + (164))] or 0
        -- 0x00024f88 LW
        S.R16 = S.mem[(S.R11 + (180))] or 0
        -- 0x00024f8c BEQ
        if S.R10 == S.R16 then S.pc = 0x25048 else S.pc = 0x24f90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24f70] = 8

EsoDoom.AotBlocks[0x24f90] = function(S)
        -- 0x00024f90 LUI
        S.R13 = 0x490000
        -- 0x00024f94 ADDI
        S.R13 = BitAnd((S.R13 + (-588)), 0xFFFFFFFF)
        -- 0x00024f98 ADD
        S.R13 = BitAnd((S.R13 + S.R17), 0xFFFFFFFF)
        -- 0x00024f9c LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00024fa0 BNE
        if S.R12 ~= S.R0 then S.pc = 0x2501c else S.pc = 0x24fa4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24f90] = 5

EsoDoom.AotBlocks[0x24fa4] = function(S)
        -- 0x00024fa4 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00024fa8 ADD
        S.R12 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x00024fac SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 1), 0xFFFFFFFF)
        -- 0x00024fb0 LW
        S.R13 = S.mem[(S.R3 + (-716))] or 0
        -- 0x00024fb4 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0xfffffffb)
        -- 0x00024fb8 BNE
        if S.R13 ~= S.R0 then S.pc = 0x24fc0 else S.pc = 0x24fbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x24fa4] = 6

EsoDoom.AotBlocks[0x24fb0] = function(S)
        -- 0x00024fb0 LW
        S.R13 = S.mem[(S.R3 + (-716))] or 0
        -- 0x00024fb4 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0xfffffffb)
        -- 0x00024fb8 BNE
        if S.R13 ~= S.R0 then S.pc = 0x24fc0 else S.pc = 0x24fbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x24fb0] = 3

EsoDoom.AotBlocks[0x24fbc] = function(S)
        -- 0x00024fbc SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x00024fc0 ADD
        S.R12 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x00024fc4 BGE
        do local a = S.R16; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x24fcc else S.pc = 0x24fc8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x24fbc] = 3

EsoDoom.AotBlocks[0x24fc0] = function(S)
        -- 0x00024fc0 ADD
        S.R12 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x00024fc4 BGE
        do local a = S.R16; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x24fcc else S.pc = 0x24fc8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x24fc0] = 2

EsoDoom.AotBlocks[0x24fc8] = function(S)
        -- 0x00024fc8 ADDI
        S.R12 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00024fcc SW
        S.mem[(S.R11 + (164))] = S.R12
        -- 0x00024fd0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x24ffc else S.pc = 0x24fd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24fc8] = 3

EsoDoom.AotBlocks[0x24fcc] = function(S)
        -- 0x00024fcc SW
        S.mem[(S.R11 + (164))] = S.R12
        -- 0x00024fd0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x24ffc else S.pc = 0x24fd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24fcc] = 2

EsoDoom.AotBlocks[0x24fd4] = function(S)
        -- 0x00024fd4 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00024fd8 BEQ
        if S.R15 == S.R13 then S.pc = 0x250e4 else S.pc = 0x24fdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x24fd4] = 2

EsoDoom.AotBlocks[0x24fdc] = function(S)
        -- 0x00024fdc BLTU
        if S.R13 < S.R15 then S.pc = 0x250c0 else S.pc = 0x24fe0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24fdc] = 1

EsoDoom.AotBlocks[0x24fe0] = function(S)
        -- 0x00024fe0 BEQ
        if S.R15 == S.R0 then S.pc = 0x25094 else S.pc = 0x24fe4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24fe0] = 1

EsoDoom.AotBlocks[0x24fe4] = function(S)
        -- 0x00024fe4 LW
        S.R12 = S.mem[(S.R14 + (120))] or 0
        -- 0x00024fe8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024fec BLTU
        if S.R15 < S.R12 then S.pc = 0x24ffc else S.pc = 0x24ff0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24fe4] = 3

EsoDoom.AotBlocks[0x24ff0] = function(S)
        -- 0x00024ff0 LW
        S.R15 = S.mem[(S.R14 + (136))] or 0
        -- 0x00024ff4 BEQ
        if S.R15 == S.R0 then S.pc = 0x24ffc else S.pc = 0x24ff8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24ff0] = 2

EsoDoom.AotBlocks[0x24ff8] = function(S)
        -- 0x00024ff8 SW
        S.mem[(S.R14 + (124))] = S.R13
        -- 0x00024ffc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00025000 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025004 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00025008 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24ff8] = 5

EsoDoom.AotBlocks[0x24ffc] = function(S)
        -- 0x00024ffc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00025000 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025004 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00025008 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24ffc] = 4

EsoDoom.AotBlocks[0x2500c] = function(S)
        -- 0x0002500c SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00025010 ADD
        S.R12 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x00025014 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 1), 0xFFFFFFFF)
        -- 0x00025018 JAL
        S.pc = 0x24f00
        return
end
EsoDoom.AotBlockInsnCounts[0x2500c] = 4

EsoDoom.AotBlocks[0x2501c] = function(S)
        -- 0x0002501c MUL
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00025020 JAL
        S.pc = 0x24fb0
        return
end
EsoDoom.AotBlockInsnCounts[0x2501c] = 2

EsoDoom.AotBlocks[0x25024] = function(S)
        -- 0x00025024 ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00025028 BNE
        if S.R15 ~= S.R13 then S.pc = 0x24f40 else S.pc = 0x2502c end
        return
end
EsoDoom.AotBlockInsnCounts[0x25024] = 2

EsoDoom.AotBlocks[0x2502c] = function(S)
        -- 0x0002502c LW
        S.R15 = S.mem[(S.R14 + (120))] or 0
        -- 0x00025030 BNE
        if S.R15 ~= S.R0 then S.pc = 0x24f40 else S.pc = 0x25034 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2502c] = 2

EsoDoom.AotBlocks[0x25034] = function(S)
        -- 0x00025034 LW
        S.R15 = S.mem[(S.R14 + (144))] or 0
        -- 0x00025038 BEQ
        if S.R15 == S.R0 then S.pc = 0x24f40 else S.pc = 0x2503c end
        return
end
EsoDoom.AotBlockInsnCounts[0x25034] = 2

EsoDoom.AotBlocks[0x2503c] = function(S)
        -- 0x0002503c ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00025040 SW
        S.mem[(S.R14 + (124))] = S.R15
        -- 0x00025044 JAL
        S.pc = 0x24f40
        return
end
EsoDoom.AotBlockInsnCounts[0x2503c] = 3

EsoDoom.AotBlocks[0x25048] = function(S)
        -- 0x00025048 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002504c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00025050 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00025054 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25048] = 4

EsoDoom.AotBlocks[0x25058] = function(S)
        -- 0x00025058 LW
        S.R15 = S.mem[(S.R14 + (120))] or 0
        -- 0x0002505c BNE
        if S.R15 ~= S.R0 then S.pc = 0x24f40 else S.pc = 0x25060 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25058] = 2

EsoDoom.AotBlocks[0x25060] = function(S)
        -- 0x00025060 LW
        S.R15 = S.mem[(S.R14 + (140))] or 0
        -- 0x00025064 BEQ
        if S.R15 == S.R0 then S.pc = 0x25104 else S.pc = 0x25068 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25060] = 2

EsoDoom.AotBlocks[0x25068] = function(S)
        -- 0x00025068 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0002506c SW
        S.mem[(S.R14 + (124))] = S.R15
        -- 0x00025070 JAL
        S.pc = 0x24f40
        return
end
EsoDoom.AotBlockInsnCounts[0x25068] = 3

EsoDoom.AotBlocks[0x25074] = function(S)
        -- 0x00025074 LW
        S.R13 = S.mem[(S.R14 + (120))] or 0
        -- 0x00025078 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002507c BLTU
        if S.R15 < S.R13 then S.pc = 0x24f40 else S.pc = 0x25080 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25074] = 3

EsoDoom.AotBlocks[0x25080] = function(S)
        -- 0x00025080 LW
        S.R15 = S.mem[(S.R14 + (148))] or 0
        -- 0x00025084 BEQ
        if S.R15 == S.R0 then S.pc = 0x24f40 else S.pc = 0x25088 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25080] = 2

EsoDoom.AotBlocks[0x25088] = function(S)
        -- 0x00025088 ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0002508c SW
        S.mem[(S.R14 + (124))] = S.R15
        -- 0x00025090 JAL
        S.pc = 0x24f40
        return
end
EsoDoom.AotBlockInsnCounts[0x25088] = 3

EsoDoom.AotBlocks[0x25094] = function(S)
        -- 0x00025094 LW
        S.R15 = S.mem[(S.R14 + (120))] or 0
        -- 0x00025098 BNE
        if S.R15 ~= S.R0 then S.pc = 0x24ffc else S.pc = 0x2509c end
        return
end
EsoDoom.AotBlockInsnCounts[0x25094] = 2

EsoDoom.AotBlocks[0x2509c] = function(S)
        -- 0x0002509c LW
        S.R15 = S.mem[(S.R14 + (140))] or 0
        -- 0x000250a0 BEQ
        if S.R15 == S.R0 then S.pc = 0x25110 else S.pc = 0x250a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2509c] = 2

EsoDoom.AotBlocks[0x250a4] = function(S)
        -- 0x000250a4 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000250a8 SW
        S.mem[(S.R14 + (124))] = S.R15
        -- 0x000250ac JAL
        S.pc = 0x24ffc
        return
end
EsoDoom.AotBlockInsnCounts[0x250a4] = 3

EsoDoom.AotBlocks[0x250b0] = function(S)
        -- 0x000250b0 LW
        S.R15 = S.mem[(S.R14 + (136))] or 0
        -- 0x000250b4 BEQ
        if S.R15 == S.R0 then S.pc = 0x24f40 else S.pc = 0x250b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x250b0] = 2

EsoDoom.AotBlocks[0x250b8] = function(S)
        -- 0x000250b8 SW
        S.mem[(S.R14 + (124))] = S.R13
        -- 0x000250bc JAL
        S.pc = 0x24f40
        return
end
EsoDoom.AotBlockInsnCounts[0x250b8] = 2

EsoDoom.AotBlocks[0x250c0] = function(S)
        -- 0x000250c0 ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000250c4 BNE
        if S.R15 ~= S.R13 then S.pc = 0x24ffc else S.pc = 0x250c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x250c0] = 2

EsoDoom.AotBlocks[0x250c8] = function(S)
        -- 0x000250c8 LW
        S.R15 = S.mem[(S.R14 + (120))] or 0
        -- 0x000250cc BNE
        if S.R15 ~= S.R0 then S.pc = 0x24ffc else S.pc = 0x250d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x250c8] = 2

EsoDoom.AotBlocks[0x250d0] = function(S)
        -- 0x000250d0 LW
        S.R15 = S.mem[(S.R14 + (144))] or 0
        -- 0x000250d4 BEQ
        if S.R15 == S.R0 then S.pc = 0x24ffc else S.pc = 0x250d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x250d0] = 2

EsoDoom.AotBlocks[0x250d8] = function(S)
        -- 0x000250d8 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000250dc SW
        S.mem[(S.R14 + (124))] = S.R15
        -- 0x000250e0 JAL
        S.pc = 0x24ffc
        return
end
EsoDoom.AotBlockInsnCounts[0x250d8] = 3

EsoDoom.AotBlocks[0x250e4] = function(S)
        -- 0x000250e4 LW
        S.R13 = S.mem[(S.R14 + (120))] or 0
        -- 0x000250e8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000250ec BLTU
        if S.R15 < S.R13 then S.pc = 0x24ffc else S.pc = 0x250f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x250e4] = 3

EsoDoom.AotBlocks[0x250f0] = function(S)
        -- 0x000250f0 LW
        S.R15 = S.mem[(S.R14 + (148))] or 0
        -- 0x000250f4 BEQ
        if S.R15 == S.R0 then S.pc = 0x24ffc else S.pc = 0x250f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x250f0] = 2

EsoDoom.AotBlocks[0x250f8] = function(S)
        -- 0x000250f8 ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000250fc SW
        S.mem[(S.R14 + (124))] = S.R15
        -- 0x00025100 JAL
        S.pc = 0x24ffc
        return
end
EsoDoom.AotBlockInsnCounts[0x250f8] = 3

EsoDoom.AotBlocks[0x25104] = function(S)
        -- 0x00025104 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025108 SW
        S.mem[(S.R14 + (124))] = S.R15
        -- 0x0002510c JAL
        S.pc = 0x24f40
        return
end
EsoDoom.AotBlockInsnCounts[0x25104] = 3

EsoDoom.AotBlocks[0x25110] = function(S)
        -- 0x00025110 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025114 SW
        S.mem[(S.R14 + (124))] = S.R15
        -- 0x00025118 JAL
        S.pc = 0x24ffc
        return
end
EsoDoom.AotBlockInsnCounts[0x25110] = 3

EsoDoom.AotBlocks[0x2511c] = function(S)
        -- 0x0002511c LW
        S.R14 = S.mem[(S.R3 + (-772))] or 0
        -- 0x00025120 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00025124 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00025128 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002512c ADDI
        S.R16 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00025130 BEQ
        if S.R14 == S.R0 then S.pc = 0x251b4 else S.pc = 0x25134 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2511c] = 6

EsoDoom.AotBlocks[0x25134] = function(S)
        -- 0x00025134 LW
        S.R14 = S.mem[(S.R3 + (-768))] or 0
        -- 0x00025138 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0002513c BEQ
        if S.R14 == S.R13 then S.pc = 0x251b4 else S.pc = 0x25140 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25134] = 3

EsoDoom.AotBlocks[0x25140] = function(S)
        -- 0x00025140 BNE
        if S.R12 ~= S.R0 then S.pc = 0x25268 else S.pc = 0x25144 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25140] = 1

EsoDoom.AotBlocks[0x25144] = function(S)
        -- 0x00025144 SLLI
        S.R12 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x00025148 ADD
        S.R12 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x0002514c LW
        S.R11 = S.mem[(S.R12 + (128))] or 0
        -- 0x00025150 BNE
        if S.R11 ~= S.R0 then S.pc = 0x251a4 else S.pc = 0x25154 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25144] = 4

EsoDoom.AotBlocks[0x25154] = function(S)
        -- 0x00025154 LW
        S.R6 = S.mem[(S.R10 + (232))] or 0
        -- 0x00025158 SLLI
        S.R17 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0002515c ADD
        S.R17 = BitAnd((S.R17 + S.R15), 0xFFFFFFFF)
        -- 0x00025160 ADDI
        S.R6 = BitAnd((S.R6 + (6)), 0xFFFFFFFF)
        -- 0x00025164 LUI
        S.R11 = 0x484000
        -- 0x00025168 SW
        S.mem[(S.R10 + (232))] = S.R6
        -- 0x0002516c SLLI
        S.R17 = BitAnd((S.R17 * 8), 0xFFFFFFFF)
        -- 0x00025170 ADDI
        S.R11 = BitAnd((S.R11 + (588)), 0xFFFFFFFF)
        -- 0x00025174 ADDI
        S.R6 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025178 ADD
        S.R11 = BitAnd((S.R11 + S.R17), 0xFFFFFFFF)
        -- 0x0002517c SW
        S.mem[(S.R12 + (128))] = S.R6
        -- 0x00025180 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00025184 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00025188 LW
        S.R11 = S.mem[(S.R11 + (0))] or 0
        -- 0x0002518c BEQ
        if S.R14 == S.R0 then S.pc = 0x25294 else S.pc = 0x25190 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25154] = 15

EsoDoom.AotBlocks[0x25190] = function(S)
        -- 0x00025190 ADDI
        S.R12 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00025194 JAL
        S.R1 = 0x25198
        S.pc = 0x24ebc
        return
end
EsoDoom.AotBlockInsnCounts[0x25190] = 2

EsoDoom.AotBlocks[0x25198] = function(S)
        -- 0x00025198 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002519c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000251a0 SW
        S.mem[(S.R16 + (124))] = S.R15
        -- 0x000251a4 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000251a8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000251ac ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000251b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25198] = 7

EsoDoom.AotBlocks[0x251a4] = function(S)
        -- 0x000251a4 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000251a8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000251ac ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000251b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x251a4] = 4

EsoDoom.AotBlocks[0x251a8] = function(S)
        -- 0x000251a8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000251ac ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000251b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x251a8] = 3

EsoDoom.AotBlocks[0x251b4] = function(S)
        -- 0x000251b4 SLLI
        S.R13 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x000251b8 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x000251bc LUI
        S.R14 = 0x484000
        -- 0x000251c0 SLLI
        S.R13 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x000251c4 ADDI
        S.R14 = BitAnd((S.R14 + (588)), 0xFFFFFFFF)
        -- 0x000251c8 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x000251cc LW
        S.R11 = S.mem[(S.R14 + (0))] or 0
        -- 0x000251d0 ADDI
        S.R14 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000251d4 BEQ
        if S.R11 == S.R14 then S.pc = 0x2522c else S.pc = 0x251d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x251b4] = 9

EsoDoom.AotBlocks[0x251d8] = function(S)
        -- 0x000251d8 BNE
        if S.R12 ~= S.R0 then S.pc = 0x25248 else S.pc = 0x251dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x251d8] = 1

EsoDoom.AotBlocks[0x251dc] = function(S)
        -- 0x000251dc ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x000251e0 ADDI
        S.R12 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000251e4 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000251e8 SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x000251ec JAL
        S.R1 = 0x251f0
        S.pc = 0x24ebc
        return
end
EsoDoom.AotBlockInsnCounts[0x251dc] = 5

EsoDoom.AotBlocks[0x251f0] = function(S)
        -- 0x000251f0 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000251f4 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x000251f8 ADDI
        S.R14 = BitAnd((S.R15 + (32)), 0xFFFFFFFF)
        -- 0x000251fc SLLI
        S.R13 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00025200 ADD
        S.R13 = BitAnd((S.R16 + S.R13), 0xFFFFFFFF)
        -- 0x00025204 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00025208 BNE
        if S.R13 ~= S.R0 then S.pc = 0x25220 else S.pc = 0x2520c end
        return
end
EsoDoom.AotBlockInsnCounts[0x251f0] = 7

EsoDoom.AotBlocks[0x251f8] = function(S)
        -- 0x000251f8 ADDI
        S.R14 = BitAnd((S.R15 + (32)), 0xFFFFFFFF)
        -- 0x000251fc SLLI
        S.R13 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00025200 ADD
        S.R13 = BitAnd((S.R16 + S.R13), 0xFFFFFFFF)
        -- 0x00025204 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00025208 BNE
        if S.R13 ~= S.R0 then S.pc = 0x25220 else S.pc = 0x2520c end
        return
end
EsoDoom.AotBlockInsnCounts[0x251f8] = 5

EsoDoom.AotBlocks[0x2520c] = function(S)
        -- 0x0002520c SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00025210 ADD
        S.R14 = BitAnd((S.R16 + S.R14), 0xFFFFFFFF)
        -- 0x00025214 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025218 SW
        S.mem[(S.R14 + (0))] = S.R10
        -- 0x0002521c SW
        S.mem[(S.R16 + (124))] = S.R15
        -- 0x00025220 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00025224 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00025228 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2520c] = 8

EsoDoom.AotBlocks[0x25220] = function(S)
        -- 0x00025220 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00025224 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00025228 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25220] = 3

EsoDoom.AotBlocks[0x2522c] = function(S)
        -- 0x0002522c ADDI
        S.R14 = BitAnd((S.R15 + (32)), 0xFFFFFFFF)
        -- 0x00025230 SLLI
        S.R13 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00025234 ADD
        S.R13 = BitAnd((S.R16 + S.R13), 0xFFFFFFFF)
        -- 0x00025238 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x0002523c BEQ
        if S.R13 == S.R0 then S.pc = 0x2520c else S.pc = 0x25240 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2522c] = 5

EsoDoom.AotBlocks[0x25240] = function(S)
        -- 0x00025240 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00025244 JAL
        S.pc = 0x251a8
        return
end
EsoDoom.AotBlockInsnCounts[0x25240] = 2

EsoDoom.AotBlocks[0x25248] = function(S)
        -- 0x00025248 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0002524c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025250 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00025254 SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x00025258 JAL
        S.R1 = 0x2525c
        S.pc = 0x24ebc
        return
end
EsoDoom.AotBlockInsnCounts[0x25248] = 5

EsoDoom.AotBlocks[0x2525c] = function(S)
        -- 0x0002525c LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x00025260 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00025264 JAL
        S.pc = 0x251f8
        return
end
EsoDoom.AotBlockInsnCounts[0x2525c] = 3

EsoDoom.AotBlocks[0x25268] = function(S)
        -- 0x00025268 SLLI
        S.R13 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x0002526c ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00025270 LUI
        S.R14 = 0x484000
        -- 0x00025274 SLLI
        S.R13 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x00025278 ADDI
        S.R14 = BitAnd((S.R14 + (588)), 0xFFFFFFFF)
        -- 0x0002527c ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00025280 LW
        S.R11 = S.mem[(S.R14 + (0))] or 0
        -- 0x00025284 ADDI
        S.R14 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00025288 BNE
        if S.R11 ~= S.R14 then S.pc = 0x25248 else S.pc = 0x2528c end
        return
end
EsoDoom.AotBlockInsnCounts[0x25268] = 9

EsoDoom.AotBlocks[0x2528c] = function(S)
        -- 0x0002528c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00025290 JAL
        S.pc = 0x251f8
        return
end
EsoDoom.AotBlockInsnCounts[0x2528c] = 2

EsoDoom.AotBlocks[0x25294] = function(S)
        -- 0x00025294 ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00025298 JAL
        S.R1 = 0x2529c
        S.pc = 0x24ebc
        return
end
EsoDoom.AotBlockInsnCounts[0x25294] = 2

EsoDoom.AotBlocks[0x2529c] = function(S)
        -- 0x0002529c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000252a0 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x000252a4 SW
        S.mem[(S.R16 + (124))] = S.R15
        -- 0x000252a8 JAL
        S.pc = 0x251a4
        return
end
EsoDoom.AotBlockInsnCounts[0x2529c] = 4

EsoDoom.AotBlocks[0x252ac] = function(S)
        -- 0x000252ac ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000252b0 BLTU
        if S.R15 < S.R11 then S.pc = 0x25364 else S.pc = 0x252b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x252ac] = 2

EsoDoom.AotBlocks[0x252b4] = function(S)
        -- 0x000252b4 LUI
        S.R15 = 0x6b000
        -- 0x000252b8 SLLI
        S.R11 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x000252bc ADDI
        S.R15 = BitAnd((S.R15 + (-208)), 0xFFFFFFFF)
        -- 0x000252c0 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x000252c4 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000252c8 JALR
        do local t = S.R15 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x252b4] = 6

EsoDoom.AotBlocks[0x252cc] = function(S)
        -- 0x000252cc LUI
        S.R15 = 0x1000
        -- 0x000252d0 ADDI
        S.R15 = BitAnd((S.R15 + (104)), 0xFFFFFFFF)
        -- 0x000252d4 SW
        S.mem[(S.R10 + (72))] = S.R15
        -- 0x000252d8 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000252dc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x252cc] = 5

EsoDoom.AotBlocks[0x252e0] = function(S)
        -- 0x000252e0 ADDI
        S.R15 = BitAnd((S.R0 + (1050)), 0xFFFFFFFF)
        -- 0x000252e4 SW
        S.mem[(S.R10 + (52))] = S.R15
        -- 0x000252e8 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000252ec JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x252e0] = 4

EsoDoom.AotBlocks[0x252f0] = function(S)
        -- 0x000252f0 LW
        S.R15 = S.mem[(S.R10 + (40))] or 0
        -- 0x000252f4 ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x000252f8 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x25318 else S.pc = 0x252fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x252f0] = 3

EsoDoom.AotBlocks[0x252fc] = function(S)
        -- 0x000252fc ADDI
        S.R15 = BitAnd((S.R15 + (100)), 0xFFFFFFFF)
        -- 0x00025300 ADDI
        S.R14 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00025304 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2530c else S.pc = 0x25308 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x252fc] = 3

EsoDoom.AotBlocks[0x25308] = function(S)
        -- 0x00025308 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0002530c LW
        S.R14 = S.mem[(S.R10 + (0))] or 0
        -- 0x00025310 SW
        S.mem[(S.R10 + (40))] = S.R15
        -- 0x00025314 SW
        S.mem[(S.R14 + (108))] = S.R15
        -- 0x00025318 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002531c SW
        S.mem[(S.R10 + (56))] = S.R15
        -- 0x00025320 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025324 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25308] = 8

EsoDoom.AotBlocks[0x2530c] = function(S)
        -- 0x0002530c LW
        S.R14 = S.mem[(S.R10 + (0))] or 0
        -- 0x00025310 SW
        S.mem[(S.R10 + (40))] = S.R15
        -- 0x00025314 SW
        S.mem[(S.R14 + (108))] = S.R15
        -- 0x00025318 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002531c SW
        S.mem[(S.R10 + (56))] = S.R15
        -- 0x00025320 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025324 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2530c] = 7

EsoDoom.AotBlocks[0x25318] = function(S)
        -- 0x00025318 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002531c SW
        S.mem[(S.R10 + (56))] = S.R15
        -- 0x00025320 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025324 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25318] = 4

EsoDoom.AotBlocks[0x25328] = function(S)
        -- 0x00025328 LW
        S.R13 = S.mem[(S.R10 + (0))] or 0
        -- 0x0002532c LUI
        S.R14 = 0x1000
        -- 0x00025330 LUI
        S.R12 = 0x40000
        -- 0x00025334 LW
        S.R15 = S.mem[(S.R13 + (104))] or 0
        -- 0x00025338 ADDI
        S.R14 = BitAnd((S.R14 + (-1996)), 0xFFFFFFFF)
        -- 0x0002533c SW
        S.mem[(S.R10 + (60))] = S.R14
        -- 0x00025340 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00025344 SW
        S.mem[(S.R13 + (104))] = S.R15
        -- 0x00025348 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002534c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25328] = 10

EsoDoom.AotBlocks[0x25350] = function(S)
        -- 0x00025350 LUI
        S.R15 = 0x1000
        -- 0x00025354 ADDI
        S.R15 = BitAnd((S.R15 + (-1996)), 0xFFFFFFFF)
        -- 0x00025358 SW
        S.mem[(S.R10 + (64))] = S.R15
        -- 0x0002535c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025360 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25350] = 5

EsoDoom.AotBlocks[0x25364] = function(S)
        -- 0x00025364 SLLI
        S.R11 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x00025368 ADD
        S.R10 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x0002536c LW
        S.R15 = S.mem[(S.R10 + (52))] or 0
        -- 0x00025370 BNE
        if S.R15 ~= S.R0 then S.pc = 0x25384 else S.pc = 0x25374 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25364] = 4

EsoDoom.AotBlocks[0x25368] = function(S)
        -- 0x00025368 ADD
        S.R10 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x0002536c LW
        S.R15 = S.mem[(S.R10 + (52))] or 0
        -- 0x00025370 BNE
        if S.R15 ~= S.R0 then S.pc = 0x25384 else S.pc = 0x25374 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25368] = 3

EsoDoom.AotBlocks[0x25374] = function(S)
        -- 0x00025374 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025378 SW
        S.mem[(S.R10 + (52))] = S.R15
        -- 0x0002537c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025380 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25374] = 4

EsoDoom.AotBlocks[0x25384] = function(S)
        -- 0x00025384 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00025388 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25384] = 2

EsoDoom.AotBlocks[0x2538c] = function(S)
        -- 0x0002538c LW
        S.R15 = S.mem[(S.R10 + (20))] or 0
        -- 0x00025390 LW
        S.R13 = S.mem[(S.R11 + (20))] or 0
        -- 0x00025394 LW
        S.R14 = S.mem[(S.R11 + (68))] or 0
        -- 0x00025398 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x0002539c BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x253e8 else S.pc = 0x253a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2538c] = 5

EsoDoom.AotBlocks[0x253a0] = function(S)
        -- 0x000253a0 LUI
        S.R14 = 0xfff80000
        -- 0x000253a4 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x253e8 else S.pc = 0x253a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x253a0] = 2

EsoDoom.AotBlocks[0x253a8] = function(S)
        -- 0x000253a8 LW
        S.R15 = S.mem[(S.R11 + (108))] or 0
        -- 0x000253ac BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x253e8 else S.pc = 0x253b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x253a8] = 2

EsoDoom.AotBlocks[0x253b0] = function(S)
        -- 0x000253b0 LW
        S.R15 = S.mem[(S.R10 + (36))] or 0
        -- 0x000253b4 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000253b8 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000253bc ADDI
        S.R12 = BitAnd((S.R0 + (38)), 0xFFFFFFFF)
        -- 0x000253c0 ADDI
        S.R15 = BitAnd((S.R15 + (-55)), 0xFFFFFFFF)
        -- 0x000253c4 LW
        S.R13 = S.mem[(S.R11 + (132))] or 0
        -- 0x000253c8 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000253cc BLTU
        if S.R12 < S.R15 then S.pc = 0x253ec else S.pc = 0x253d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x253b0] = 8

EsoDoom.AotBlocks[0x253d0] = function(S)
        -- 0x000253d0 LUI
        S.R12 = 0x6b000
        -- 0x000253d4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000253d8 ADDI
        S.R12 = BitAnd((S.R12 + (-184)), 0xFFFFFFFF)
        -- 0x000253dc ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x000253e0 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000253e4 JALR
        do local t = S.R15 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x253d0] = 6

EsoDoom.AotBlocks[0x253e8] = function(S)
        -- 0x000253e8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x253e8] = 1

EsoDoom.AotBlocks[0x253ec] = function(S)
        -- 0x000253ec LUI
        S.R10 = 0x69000
        -- 0x000253f0 ADDI
        S.R10 = BitAnd((S.R10 + (1556)), 0xFFFFFFFF)
        -- 0x000253f4 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x000253f8 SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x000253fc JAL
        S.R1 = 0x25400
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x253ec] = 5

EsoDoom.AotBlocks[0x25400] = function(S)
        -- 0x00025400 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00025404 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x00025408 LW
        S.R15 = S.mem[(S.R14 + (104))] or 0
        -- 0x0002540c SLLI
        S.R12 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00025410 BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x25420 else S.pc = 0x25414 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25400] = 5

EsoDoom.AotBlocks[0x25408] = function(S)
        -- 0x00025408 LW
        S.R15 = S.mem[(S.R14 + (104))] or 0
        -- 0x0002540c SLLI
        S.R12 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00025410 BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x25420 else S.pc = 0x25414 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25408] = 3

EsoDoom.AotBlocks[0x25414] = function(S)
        -- 0x00025414 LW
        S.R15 = S.mem[(S.R13 + (216))] or 0
        -- 0x00025418 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0002541c SW
        S.mem[(S.R13 + (216))] = S.R15
        -- 0x00025420 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00025424 SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x00025428 JAL
        S.R1 = 0x2542c
        S.pc = 0x29ae8
        return
end
EsoDoom.AotBlockInsnCounts[0x25414] = 6

EsoDoom.AotBlocks[0x25420] = function(S)
        -- 0x00025420 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00025424 SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x00025428 JAL
        S.R1 = 0x2542c
        S.pc = 0x29ae8
        return
end
EsoDoom.AotBlockInsnCounts[0x25420] = 3

EsoDoom.AotBlocks[0x2542c] = function(S)
        -- 0x0002542c LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x00025430 LW
        S.R15 = S.mem[(S.R13 + (232))] or 0
        -- 0x00025434 ADDI
        S.R15 = BitAnd((S.R15 + (6)), 0xFFFFFFFF)
        -- 0x00025438 SW
        S.mem[(S.R13 + (232))] = S.R15
        -- 0x0002543c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00025440 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00025444 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2542c] = 7

EsoDoom.AotBlocks[0x2543c] = function(S)
        -- 0x0002543c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00025440 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00025444 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2543c] = 3

EsoDoom.AotBlocks[0x25448] = function(S)
        -- 0x00025448 LW
        S.R12 = S.mem[(S.R13 + (44))] or 0
        -- 0x0002544c ADDI
        S.R15 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00025450 BLT
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2543c else S.pc = 0x25454 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25448] = 3

EsoDoom.AotBlocks[0x25454] = function(S)
        -- 0x00025454 LUI
        S.R15 = 0x69000
        -- 0x00025458 ADDI
        S.R15 = BitAnd((S.R15 + (572)), 0xFFFFFFFF)
        -- 0x0002545c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025460 ADDI
        S.R12 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00025464 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025468 SW
        S.mem[(S.R13 + (48))] = S.R11
        -- 0x0002546c SW
        S.mem[(S.R13 + (44))] = S.R12
        -- 0x00025470 JAL
        S.pc = 0x25408
        return
end
EsoDoom.AotBlockInsnCounts[0x25454] = 8

EsoDoom.AotBlocks[0x25474] = function(S)
        -- 0x00025474 LW
        S.R12 = S.mem[(S.R13 + (44))] or 0
        -- 0x00025478 ADDI
        S.R15 = BitAnd((S.R0 + (199)), 0xFFFFFFFF)
        -- 0x0002547c BLT
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2543c else S.pc = 0x25480 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25474] = 3

EsoDoom.AotBlocks[0x25480] = function(S)
        -- 0x00025480 LUI
        S.R15 = 0x69000
        -- 0x00025484 ADDI
        S.R15 = BitAnd((S.R15 + (596)), 0xFFFFFFFF)
        -- 0x00025488 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0002548c ADDI
        S.R12 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x00025490 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025494 SW
        S.mem[(S.R13 + (48))] = S.R11
        -- 0x00025498 SW
        S.mem[(S.R13 + (44))] = S.R12
        -- 0x0002549c JAL
        S.pc = 0x25408
        return
end
EsoDoom.AotBlockInsnCounts[0x25480] = 8

EsoDoom.AotBlocks[0x254a0] = function(S)
        -- 0x000254a0 LW
        S.R15 = S.mem[(S.R13 + (40))] or 0
        -- 0x000254a4 ADDI
        S.R12 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x000254a8 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000254ac BGE
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x254b4 else S.pc = 0x254b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x254a0] = 4

EsoDoom.AotBlocks[0x254b0] = function(S)
        -- 0x000254b0 ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000254b4 LW
        S.R11 = S.mem[(S.R13 + (0))] or 0
        -- 0x000254b8 SW
        S.mem[(S.R13 + (40))] = S.R15
        -- 0x000254bc LUI
        S.R12 = 0x69000
        -- 0x000254c0 SW
        S.mem[(S.R11 + (108))] = S.R15
        -- 0x000254c4 ADDI
        S.R15 = BitAnd((S.R12 + (624)), 0xFFFFFFFF)
        -- 0x000254c8 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x000254cc JAL
        S.pc = 0x25408
        return
end
EsoDoom.AotBlockInsnCounts[0x254b0] = 8

EsoDoom.AotBlocks[0x254b4] = function(S)
        -- 0x000254b4 LW
        S.R11 = S.mem[(S.R13 + (0))] or 0
        -- 0x000254b8 SW
        S.mem[(S.R13 + (40))] = S.R15
        -- 0x000254bc LUI
        S.R12 = 0x69000
        -- 0x000254c0 SW
        S.mem[(S.R11 + (108))] = S.R15
        -- 0x000254c4 ADDI
        S.R15 = BitAnd((S.R12 + (624)), 0xFFFFFFFF)
        -- 0x000254c8 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x000254cc JAL
        S.pc = 0x25408
        return
end
EsoDoom.AotBlockInsnCounts[0x254b4] = 7

EsoDoom.AotBlocks[0x254d0] = function(S)
        -- 0x000254d0 LW
        S.R15 = S.mem[(S.R13 + (44))] or 0
        -- 0x000254d4 ADDI
        S.R12 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x000254d8 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000254dc BGE
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x254e4 else S.pc = 0x254e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x254d0] = 4

EsoDoom.AotBlocks[0x254e0] = function(S)
        -- 0x000254e0 ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000254e4 LW
        S.R12 = S.mem[(S.R13 + (48))] or 0
        -- 0x000254e8 SW
        S.mem[(S.R13 + (44))] = S.R15
        -- 0x000254ec BNE
        if S.R12 ~= S.R0 then S.pc = 0x254f8 else S.pc = 0x254f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x254e0] = 4

EsoDoom.AotBlocks[0x254e4] = function(S)
        -- 0x000254e4 LW
        S.R12 = S.mem[(S.R13 + (48))] or 0
        -- 0x000254e8 SW
        S.mem[(S.R13 + (44))] = S.R15
        -- 0x000254ec BNE
        if S.R12 ~= S.R0 then S.pc = 0x254f8 else S.pc = 0x254f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x254e4] = 3

EsoDoom.AotBlocks[0x254f0] = function(S)
        -- 0x000254f0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000254f4 SW
        S.mem[(S.R13 + (48))] = S.R15
        -- 0x000254f8 LUI
        S.R15 = 0x69000
        -- 0x000254fc ADDI
        S.R15 = BitAnd((S.R15 + (652)), 0xFFFFFFFF)
        -- 0x00025500 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025504 JAL
        S.pc = 0x25408
        return
end
EsoDoom.AotBlockInsnCounts[0x254f0] = 6

EsoDoom.AotBlocks[0x254f8] = function(S)
        -- 0x000254f8 LUI
        S.R15 = 0x69000
        -- 0x000254fc ADDI
        S.R15 = BitAnd((S.R15 + (652)), 0xFFFFFFFF)
        -- 0x00025500 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025504 JAL
        S.pc = 0x25408
        return
end
EsoDoom.AotBlockInsnCounts[0x254f8] = 4

EsoDoom.AotBlocks[0x25504] = function(S)
        -- 0x00025504 JAL
        S.pc = 0x25408
        return
end
EsoDoom.AotBlockInsnCounts[0x25504] = 1

EsoDoom.AotBlocks[0x25508] = function(S)
        -- 0x00025508 LW
        S.R15 = S.mem[(S.R13 + (76))] or 0
        -- 0x0002550c BNE
        if S.R15 ~= S.R0 then S.pc = 0x2552c else S.pc = 0x25510 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25508] = 2

EsoDoom.AotBlocks[0x25510] = function(S)
        -- 0x00025510 LUI
        S.R15 = 0x69000
        -- 0x00025514 ADDI
        S.R15 = BitAnd((S.R15 + (708)), 0xFFFFFFFF)
        -- 0x00025518 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0002551c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025520 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025524 SW
        S.mem[(S.R13 + (232))] = S.R11
        -- 0x00025528 SW
        S.mem[(S.R13 + (76))] = S.R12
        -- 0x0002552c LW
        S.R15 = S.mem[(S.R3 + (-772))] or 0
        -- 0x00025530 BEQ
        if S.R15 == S.R0 then S.pc = 0x25408 else S.pc = 0x25534 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25510] = 9

EsoDoom.AotBlocks[0x2552c] = function(S)
        -- 0x0002552c LW
        S.R15 = S.mem[(S.R3 + (-772))] or 0
        -- 0x00025530 BEQ
        if S.R15 == S.R0 then S.pc = 0x25408 else S.pc = 0x25534 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2552c] = 2

EsoDoom.AotBlocks[0x25534] = function(S)
        -- 0x00025534 JAL
        S.pc = 0x2543c
        return
end
EsoDoom.AotBlockInsnCounts[0x25534] = 1

EsoDoom.AotBlocks[0x25538] = function(S)
        -- 0x00025538 LW
        S.R15 = S.mem[(S.R13 + (84))] or 0
        -- 0x0002553c BNE
        if S.R15 ~= S.R0 then S.pc = 0x2552c else S.pc = 0x25540 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25538] = 2

EsoDoom.AotBlocks[0x25540] = function(S)
        -- 0x00025540 LUI
        S.R15 = 0x69000
        -- 0x00025544 ADDI
        S.R15 = BitAnd((S.R15 + (764)), 0xFFFFFFFF)
        -- 0x00025548 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0002554c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025550 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025554 SW
        S.mem[(S.R13 + (232))] = S.R11
        -- 0x00025558 SW
        S.mem[(S.R13 + (84))] = S.R12
        -- 0x0002555c JAL
        S.pc = 0x2552c
        return
end
EsoDoom.AotBlockInsnCounts[0x25540] = 8

EsoDoom.AotBlocks[0x25550] = function(S)
        -- 0x00025550 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025554 SW
        S.mem[(S.R13 + (232))] = S.R11
        -- 0x00025558 SW
        S.mem[(S.R13 + (84))] = S.R12
        -- 0x0002555c JAL
        S.pc = 0x2552c
        return
end
EsoDoom.AotBlockInsnCounts[0x25550] = 4

EsoDoom.AotBlocks[0x25560] = function(S)
        -- 0x00025560 LW
        S.R15 = S.mem[(S.R13 + (80))] or 0
        -- 0x00025564 BNE
        if S.R15 ~= S.R0 then S.pc = 0x2552c else S.pc = 0x25568 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25560] = 2

EsoDoom.AotBlocks[0x25568] = function(S)
        -- 0x00025568 LUI
        S.R15 = 0x69000
        -- 0x0002556c ADDI
        S.R15 = BitAnd((S.R15 + (736)), 0xFFFFFFFF)
        -- 0x00025570 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00025574 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025578 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x0002557c SW
        S.mem[(S.R13 + (232))] = S.R11
        -- 0x00025580 SW
        S.mem[(S.R13 + (80))] = S.R12
        -- 0x00025584 JAL
        S.pc = 0x2552c
        return
end
EsoDoom.AotBlockInsnCounts[0x25568] = 8

EsoDoom.AotBlocks[0x25588] = function(S)
        -- 0x00025588 LW
        S.R15 = S.mem[(S.R13 + (88))] or 0
        -- 0x0002558c BNE
        if S.R15 ~= S.R0 then S.pc = 0x2552c else S.pc = 0x25590 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25588] = 2

EsoDoom.AotBlocks[0x25590] = function(S)
        -- 0x00025590 LUI
        S.R15 = 0x69000
        -- 0x00025594 ADDI
        S.R15 = BitAnd((S.R15 + (792)), 0xFFFFFFFF)
        -- 0x00025598 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0002559c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000255a0 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x000255a4 SW
        S.mem[(S.R13 + (232))] = S.R11
        -- 0x000255a8 SW
        S.mem[(S.R13 + (88))] = S.R12
        -- 0x000255ac JAL
        S.pc = 0x2552c
        return
end
EsoDoom.AotBlockInsnCounts[0x25590] = 8

EsoDoom.AotBlocks[0x255b0] = function(S)
        -- 0x000255b0 LW
        S.R15 = S.mem[(S.R13 + (96))] or 0
        -- 0x000255b4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x2552c else S.pc = 0x255b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x255b0] = 2

EsoDoom.AotBlocks[0x255b8] = function(S)
        -- 0x000255b8 LUI
        S.R15 = 0x69000
        -- 0x000255bc ADDI
        S.R15 = BitAnd((S.R15 + (852)), 0xFFFFFFFF)
        -- 0x000255c0 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x000255c4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000255c8 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x000255cc SW
        S.mem[(S.R13 + (232))] = S.R11
        -- 0x000255d0 SW
        S.mem[(S.R13 + (96))] = S.R12
        -- 0x000255d4 JAL
        S.pc = 0x2552c
        return
end
EsoDoom.AotBlockInsnCounts[0x255b8] = 8

EsoDoom.AotBlocks[0x255d8] = function(S)
        -- 0x000255d8 LW
        S.R15 = S.mem[(S.R13 + (92))] or 0
        -- 0x000255dc BNE
        if S.R15 ~= S.R0 then S.pc = 0x2552c else S.pc = 0x255e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x255d8] = 2

EsoDoom.AotBlocks[0x255e0] = function(S)
        -- 0x000255e0 LUI
        S.R15 = 0x69000
        -- 0x000255e4 ADDI
        S.R15 = BitAnd((S.R15 + (820)), 0xFFFFFFFF)
        -- 0x000255e8 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x000255ec ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000255f0 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x000255f4 SW
        S.mem[(S.R13 + (232))] = S.R11
        -- 0x000255f8 SW
        S.mem[(S.R13 + (92))] = S.R12
        -- 0x000255fc JAL
        S.pc = 0x2552c
        return
end
EsoDoom.AotBlockInsnCounts[0x255e0] = 8

EsoDoom.AotBlocks[0x25600] = function(S)
        -- 0x00025600 LW
        S.R15 = S.mem[(S.R13 + (40))] or 0
        -- 0x00025604 ADDI
        S.R12 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00025608 BLT
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2543c else S.pc = 0x2560c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25600] = 3

EsoDoom.AotBlocks[0x2560c] = function(S)
        -- 0x0002560c ADDI
        S.R15 = BitAnd((S.R15 + (10)), 0xFFFFFFFF)
        -- 0x00025610 ADDI
        S.R12 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00025614 BGE
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2561c else S.pc = 0x25618 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2560c] = 3

EsoDoom.AotBlocks[0x25618] = function(S)
        -- 0x00025618 ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002561c LW
        S.R11 = S.mem[(S.R13 + (0))] or 0
        -- 0x00025620 SW
        S.mem[(S.R13 + (40))] = S.R15
        -- 0x00025624 LUI
        S.R12 = 0x69000
        -- 0x00025628 SW
        S.mem[(S.R11 + (108))] = S.R15
        -- 0x0002562c ADDI
        S.R15 = BitAnd((S.R12 + (880)), 0xFFFFFFFF)
        -- 0x00025630 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025634 JAL
        S.pc = 0x25408
        return
end
EsoDoom.AotBlockInsnCounts[0x25618] = 8

EsoDoom.AotBlocks[0x2561c] = function(S)
        -- 0x0002561c LW
        S.R11 = S.mem[(S.R13 + (0))] or 0
        -- 0x00025620 SW
        S.mem[(S.R13 + (40))] = S.R15
        -- 0x00025624 LUI
        S.R12 = 0x69000
        -- 0x00025628 SW
        S.mem[(S.R11 + (108))] = S.R15
        -- 0x0002562c ADDI
        S.R15 = BitAnd((S.R12 + (880)), 0xFFFFFFFF)
        -- 0x00025630 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025634 JAL
        S.pc = 0x25408
        return
end
EsoDoom.AotBlockInsnCounts[0x2561c] = 7

EsoDoom.AotBlocks[0x25638] = function(S)
        -- 0x00025638 LW
        S.R15 = S.mem[(S.R13 + (40))] or 0
        -- 0x0002563c ADDI
        S.R12 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00025640 BLT
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2543c else S.pc = 0x25644 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25638] = 3

EsoDoom.AotBlocks[0x25644] = function(S)
        -- 0x00025644 ADDI
        S.R15 = BitAnd((S.R15 + (25)), 0xFFFFFFFF)
        -- 0x00025648 ADDI
        S.R12 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x0002564c LW
        S.R11 = S.mem[(S.R13 + (0))] or 0
        -- 0x00025650 BLT
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x25cfc else S.pc = 0x25654 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25644] = 4

EsoDoom.AotBlocks[0x25654] = function(S)
        -- 0x00025654 SW
        S.mem[(S.R13 + (40))] = S.R15
        -- 0x00025658 SW
        S.mem[(S.R11 + (108))] = S.R15
        -- 0x0002565c ADDI
        S.R12 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x00025660 BLT
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x25d04 else S.pc = 0x25664 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25654] = 4

EsoDoom.AotBlocks[0x25664] = function(S)
        -- 0x00025664 LUI
        S.R15 = 0x69000
        -- 0x00025668 ADDI
        S.R15 = BitAnd((S.R15 + (904)), 0xFFFFFFFF)
        -- 0x0002566c SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025670 JAL
        S.pc = 0x25408
        return
end
EsoDoom.AotBlockInsnCounts[0x25664] = 4

EsoDoom.AotBlocks[0x25674] = function(S)
        -- 0x00025674 LW
        S.R15 = S.mem[(S.R13 + (40))] or 0
        -- 0x00025678 ADDI
        S.R12 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x0002567c ADDI
        S.R15 = BitAnd((S.R15 + (100)), 0xFFFFFFFF)
        -- 0x00025680 BGE
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x25688 else S.pc = 0x25684 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25674] = 4

EsoDoom.AotBlocks[0x25684] = function(S)
        -- 0x00025684 ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00025688 LW
        S.R11 = S.mem[(S.R13 + (0))] or 0
        -- 0x0002568c SW
        S.mem[(S.R13 + (40))] = S.R15
        -- 0x00025690 LUI
        S.R12 = 0x69000
        -- 0x00025694 SW
        S.mem[(S.R11 + (108))] = S.R15
        -- 0x00025698 ADDI
        S.R15 = BitAnd((S.R12 + (680)), 0xFFFFFFFF)
        -- 0x0002569c SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x000256a0 JAL
        S.pc = 0x25408
        return
end
EsoDoom.AotBlockInsnCounts[0x25684] = 8

EsoDoom.AotBlocks[0x25688] = function(S)
        -- 0x00025688 LW
        S.R11 = S.mem[(S.R13 + (0))] or 0
        -- 0x0002568c SW
        S.mem[(S.R13 + (40))] = S.R15
        -- 0x00025690 LUI
        S.R12 = 0x69000
        -- 0x00025694 SW
        S.mem[(S.R11 + (108))] = S.R15
        -- 0x00025698 ADDI
        S.R15 = BitAnd((S.R12 + (680)), 0xFFFFFFFF)
        -- 0x0002569c SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x000256a0 JAL
        S.pc = 0x25408
        return
end
EsoDoom.AotBlockInsnCounts[0x25688] = 7

EsoDoom.AotBlocks[0x256a4] = function(S)
        -- 0x000256a4 LUI
        S.R15 = 0x69000
        -- 0x000256a8 ADDI
        S.R15 = BitAnd((S.R15 + (972)), 0xFFFFFFFF)
        -- 0x000256ac ADDI
        S.R12 = BitAnd((S.R0 + (1050)), 0xFFFFFFFF)
        -- 0x000256b0 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x000256b4 SW
        S.mem[(S.R13 + (52))] = S.R12
        -- 0x000256b8 JAL
        S.pc = 0x25408
        return
end
EsoDoom.AotBlockInsnCounts[0x256a4] = 6

EsoDoom.AotBlocks[0x256bc] = function(S)
        -- 0x000256bc LW
        S.R15 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x000256c0 ADDI
        S.R12 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000256c4 BNE
        if S.R15 ~= S.R12 then S.pc = 0x2543c else S.pc = 0x256c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x256bc] = 3

EsoDoom.AotBlocks[0x256c8] = function(S)
        -- 0x000256c8 LW
        S.R11 = S.mem[(S.R13 + (0))] or 0
        -- 0x000256cc ADDI
        S.R12 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x000256d0 LW
        S.R10 = S.mem[(S.R13 + (44))] or 0
        -- 0x000256d4 SW
        S.mem[(S.R13 + (40))] = S.R12
        -- 0x000256d8 SW
        S.mem[(S.R11 + (108))] = S.R12
        -- 0x000256dc ADDI
        S.R11 = BitAnd((S.R0 + (199)), 0xFFFFFFFF)
        -- 0x000256e0 BLT
        do local a = S.R11; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x256ec else S.pc = 0x256e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x256c8] = 7

EsoDoom.AotBlocks[0x256e4] = function(S)
        -- 0x000256e4 SW
        S.mem[(S.R13 + (48))] = S.R15
        -- 0x000256e8 SW
        S.mem[(S.R13 + (44))] = S.R12
        -- 0x000256ec LUI
        S.R15 = 0x69000
        -- 0x000256f0 ADDI
        S.R15 = BitAnd((S.R15 + (696)), 0xFFFFFFFF)
        -- 0x000256f4 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x000256f8 JAL
        S.pc = 0x25408
        return
end
EsoDoom.AotBlockInsnCounts[0x256e4] = 6

EsoDoom.AotBlocks[0x256ec] = function(S)
        -- 0x000256ec LUI
        S.R15 = 0x69000
        -- 0x000256f0 ADDI
        S.R15 = BitAnd((S.R15 + (696)), 0xFFFFFFFF)
        -- 0x000256f4 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x000256f8 JAL
        S.pc = 0x25408
        return
end
EsoDoom.AotBlockInsnCounts[0x256ec] = 4

EsoDoom.AotBlocks[0x256fc] = function(S)
        -- 0x000256fc LUI
        S.R15 = 0x69000
        -- 0x00025700 LUI
        S.R12 = 0x1000
        -- 0x00025704 ADDI
        S.R12 = BitAnd((S.R12 + (-1996)), 0xFFFFFFFF)
        -- 0x00025708 ADDI
        S.R15 = BitAnd((S.R15 + (1028)), 0xFFFFFFFF)
        -- 0x0002570c SW
        S.mem[(S.R13 + (64))] = S.R12
        -- 0x00025710 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025714 JAL
        S.pc = 0x25408
        return
end
EsoDoom.AotBlockInsnCounts[0x256fc] = 7

EsoDoom.AotBlocks[0x25718] = function(S)
        -- 0x00025718 LW
        S.R15 = S.mem[(S.R13 + (68))] or 0
        -- 0x0002571c BNE
        if S.R15 ~= S.R0 then S.pc = 0x2543c else S.pc = 0x25720 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25718] = 2

EsoDoom.AotBlocks[0x25720] = function(S)
        -- 0x00025720 LUI
        S.R15 = 0x69000
        -- 0x00025724 ADDI
        S.R15 = BitAnd((S.R15 + (1056)), 0xFFFFFFFF)
        -- 0x00025728 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002572c SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025730 SW
        S.mem[(S.R13 + (68))] = S.R12
        -- 0x00025734 JAL
        S.pc = 0x25408
        return
end
EsoDoom.AotBlockInsnCounts[0x25720] = 6

EsoDoom.AotBlocks[0x25738] = function(S)
        -- 0x00025738 LUI
        S.R15 = 0x69000
        -- 0x0002573c LUI
        S.R12 = 0x1000
        -- 0x00025740 ADDI
        S.R12 = BitAnd((S.R12 + (104)), 0xFFFFFFFF)
        -- 0x00025744 ADDI
        S.R15 = BitAnd((S.R15 + (1076)), 0xFFFFFFFF)
        -- 0x00025748 SW
        S.mem[(S.R13 + (72))] = S.R12
        -- 0x0002574c SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025750 JAL
        S.pc = 0x25408
        return
end
EsoDoom.AotBlockInsnCounts[0x25738] = 7

EsoDoom.AotBlocks[0x25754] = function(S)
        -- 0x00025754 LW
        S.R15 = S.mem[(S.R13 + (40))] or 0
        -- 0x00025758 ADDI
        S.R12 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x0002575c BLT
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2577c else S.pc = 0x25760 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25754] = 3

EsoDoom.AotBlocks[0x25760] = function(S)
        -- 0x00025760 ADDI
        S.R15 = BitAnd((S.R15 + (100)), 0xFFFFFFFF)
        -- 0x00025764 ADDI
        S.R12 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00025768 BGE
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x25770 else S.pc = 0x2576c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25760] = 3

EsoDoom.AotBlocks[0x2576c] = function(S)
        -- 0x0002576c ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00025770 LW
        S.R12 = S.mem[(S.R13 + (0))] or 0
        -- 0x00025774 SW
        S.mem[(S.R13 + (40))] = S.R15
        -- 0x00025778 SW
        S.mem[(S.R12 + (108))] = S.R15
        -- 0x0002577c LUI
        S.R15 = 0x69000
        -- 0x00025780 LW
        S.R12 = S.mem[(S.R13 + (120))] or 0
        -- 0x00025784 ADDI
        S.R15 = BitAnd((S.R15 + (992)), 0xFFFFFFFF)
        -- 0x00025788 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002578c SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025790 SW
        S.mem[(S.R13 + (56))] = S.R11
        -- 0x00025794 BEQ
        if S.R12 == S.R0 then S.pc = 0x25408 else S.pc = 0x25798 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2576c] = 11

EsoDoom.AotBlocks[0x25770] = function(S)
        -- 0x00025770 LW
        S.R12 = S.mem[(S.R13 + (0))] or 0
        -- 0x00025774 SW
        S.mem[(S.R13 + (40))] = S.R15
        -- 0x00025778 SW
        S.mem[(S.R12 + (108))] = S.R15
        -- 0x0002577c LUI
        S.R15 = 0x69000
        -- 0x00025780 LW
        S.R12 = S.mem[(S.R13 + (120))] or 0
        -- 0x00025784 ADDI
        S.R15 = BitAnd((S.R15 + (992)), 0xFFFFFFFF)
        -- 0x00025788 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002578c SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025790 SW
        S.mem[(S.R13 + (56))] = S.R11
        -- 0x00025794 BEQ
        if S.R12 == S.R0 then S.pc = 0x25408 else S.pc = 0x25798 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25770] = 10

EsoDoom.AotBlocks[0x2577c] = function(S)
        -- 0x0002577c LUI
        S.R15 = 0x69000
        -- 0x00025780 LW
        S.R12 = S.mem[(S.R13 + (120))] or 0
        -- 0x00025784 ADDI
        S.R15 = BitAnd((S.R15 + (992)), 0xFFFFFFFF)
        -- 0x00025788 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002578c SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025790 SW
        S.mem[(S.R13 + (56))] = S.R11
        -- 0x00025794 BEQ
        if S.R12 == S.R0 then S.pc = 0x25408 else S.pc = 0x25798 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2577c] = 7

EsoDoom.AotBlocks[0x25798] = function(S)
        -- 0x00025798 SW
        S.mem[(S.R13 + (124))] = S.R0
        -- 0x0002579c JAL
        S.pc = 0x25408
        return
end
EsoDoom.AotBlockInsnCounts[0x25798] = 2

EsoDoom.AotBlocks[0x257a0] = function(S)
        -- 0x000257a0 LW
        S.R11 = S.mem[(S.R13 + (0))] or 0
        -- 0x000257a4 LUI
        S.R15 = 0x1000
        -- 0x000257a8 ADDI
        S.R15 = BitAnd((S.R15 + (-1996)), 0xFFFFFFFF)
        -- 0x000257ac LW
        S.R12 = S.mem[(S.R11 + (104))] or 0
        -- 0x000257b0 LUI
        S.R10 = 0x40000
        -- 0x000257b4 SW
        S.mem[(S.R13 + (60))] = S.R15
        -- 0x000257b8 OR
        S.R12 = BitAnd(EsoDoom.BitOr(S.R12, S.R10), 0xFFFFFFFF)
        -- 0x000257bc LUI
        S.R15 = 0x69000
        -- 0x000257c0 SW
        S.mem[(S.R11 + (104))] = S.R12
        -- 0x000257c4 ADDI
        S.R15 = BitAnd((S.R15 + (1004)), 0xFFFFFFFF)
        -- 0x000257c8 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x000257cc JAL
        S.pc = 0x25408
        return
end
EsoDoom.AotBlockInsnCounts[0x257a0] = 12

EsoDoom.AotBlocks[0x257d0] = function(S)
        -- 0x000257d0 LW
        S.R15 = S.mem[(S.R10 + (104))] or 0
        -- 0x000257d4 LW
        S.R12 = S.mem[(S.R13 + (164))] or 0
        -- 0x000257d8 LW
        S.R11 = S.mem[(S.R13 + (180))] or 0
        -- 0x000257dc SLLI
        S.R10 = BitAnd((S.R15 * 16384), 0xFFFFFFFF)
        -- 0x000257e0 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x25cdc else S.pc = 0x257e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x257d0] = 5

EsoDoom.AotBlocks[0x257e4] = function(S)
        -- 0x000257e4 BEQ
        if S.R11 == S.R12 then S.pc = 0x2543c else S.pc = 0x257e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x257e4] = 1

EsoDoom.AotBlocks[0x257e8] = function(S)
        -- 0x000257e8 LUI
        S.R15 = 0x490000
        -- 0x000257ec LW
        S.R16 = S.mem[(S.R15 + (-588))] or 0
        -- 0x000257f0 LW
        S.R10 = S.mem[(S.R3 + (-716))] or 0
        -- 0x000257f4 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R16, 31), 0xFFFFFFFF)
        -- 0x000257f8 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x000257fc ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0xfffffffb)
        -- 0x00025800 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00025804 BEQ
        if S.R10 == S.R0 then S.pc = 0x25cf4 else S.pc = 0x25808 end
        return
end
EsoDoom.AotBlockInsnCounts[0x257e8] = 8

EsoDoom.AotBlocks[0x25804] = function(S)
        -- 0x00025804 BEQ
        if S.R10 == S.R0 then S.pc = 0x25cf4 else S.pc = 0x25808 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25804] = 1

EsoDoom.AotBlocks[0x25808] = function(S)
        -- 0x00025808 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0002580c BGE
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x25814 else S.pc = 0x25810 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25808] = 2

EsoDoom.AotBlocks[0x25810] = function(S)
        -- 0x00025810 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00025814 SW
        S.mem[(S.R13 + (164))] = S.R15
        -- 0x00025818 BNE
        if S.R12 ~= S.R0 then S.pc = 0x25834 else S.pc = 0x2581c end
        return
end
EsoDoom.AotBlockInsnCounts[0x25810] = 3

EsoDoom.AotBlocks[0x25814] = function(S)
        -- 0x00025814 SW
        S.mem[(S.R13 + (164))] = S.R15
        -- 0x00025818 BNE
        if S.R12 ~= S.R0 then S.pc = 0x25834 else S.pc = 0x2581c end
        return
end
EsoDoom.AotBlockInsnCounts[0x25814] = 2

EsoDoom.AotBlocks[0x2581c] = function(S)
        -- 0x0002581c LW
        S.R15 = S.mem[(S.R13 + (120))] or 0
        -- 0x00025820 BNE
        if S.R15 ~= S.R0 then S.pc = 0x25834 else S.pc = 0x25824 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2581c] = 2

EsoDoom.AotBlocks[0x25824] = function(S)
        -- 0x00025824 LW
        S.R15 = S.mem[(S.R13 + (140))] or 0
        -- 0x00025828 BEQ
        if S.R15 == S.R0 then S.pc = 0x25d70 else S.pc = 0x2582c end
        return
end
EsoDoom.AotBlockInsnCounts[0x25824] = 2

EsoDoom.AotBlocks[0x2582c] = function(S)
        -- 0x0002582c ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00025830 SW
        S.mem[(S.R13 + (124))] = S.R15
        -- 0x00025834 LUI
        S.R15 = 0x69000
        -- 0x00025838 ADDI
        S.R15 = BitAnd((S.R15 + (1104)), 0xFFFFFFFF)
        -- 0x0002583c SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025840 JAL
        S.pc = 0x25408
        return
end
EsoDoom.AotBlockInsnCounts[0x2582c] = 6

EsoDoom.AotBlocks[0x25834] = function(S)
        -- 0x00025834 LUI
        S.R15 = 0x69000
        -- 0x00025838 ADDI
        S.R15 = BitAnd((S.R15 + (1104)), 0xFFFFFFFF)
        -- 0x0002583c SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025840 JAL
        S.pc = 0x25408
        return
end
EsoDoom.AotBlockInsnCounts[0x25834] = 4

EsoDoom.AotBlocks[0x25844] = function(S)
        -- 0x00025844 LW
        S.R12 = S.mem[(S.R13 + (164))] or 0
        -- 0x00025848 LW
        S.R11 = S.mem[(S.R13 + (180))] or 0
        -- 0x0002584c BEQ
        if S.R12 == S.R11 then S.pc = 0x2543c else S.pc = 0x25850 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25844] = 3

EsoDoom.AotBlocks[0x25850] = function(S)
        -- 0x00025850 LUI
        S.R10 = 0x490000
        -- 0x00025854 LW
        S.R16 = S.mem[(S.R10 + (-588))] or 0
        -- 0x00025858 LW
        S.R10 = S.mem[(S.R3 + (-716))] or 0
        -- 0x0002585c SLLI
        S.R15 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x00025860 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0xfffffffb)
        -- 0x00025864 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x00025868 BNE
        if S.R10 ~= S.R0 then S.pc = 0x25870 else S.pc = 0x2586c end
        return
end
EsoDoom.AotBlockInsnCounts[0x25850] = 7

EsoDoom.AotBlocks[0x2586c] = function(S)
        -- 0x0002586c SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00025870 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00025874 BGE
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2587c else S.pc = 0x25878 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2586c] = 3

EsoDoom.AotBlocks[0x25870] = function(S)
        -- 0x00025870 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00025874 BGE
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2587c else S.pc = 0x25878 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25870] = 2

EsoDoom.AotBlocks[0x25878] = function(S)
        -- 0x00025878 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002587c SW
        S.mem[(S.R13 + (164))] = S.R15
        -- 0x00025880 BNE
        if S.R12 ~= S.R0 then S.pc = 0x2589c else S.pc = 0x25884 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25878] = 3

EsoDoom.AotBlocks[0x2587c] = function(S)
        -- 0x0002587c SW
        S.mem[(S.R13 + (164))] = S.R15
        -- 0x00025880 BNE
        if S.R12 ~= S.R0 then S.pc = 0x2589c else S.pc = 0x25884 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2587c] = 2

EsoDoom.AotBlocks[0x25884] = function(S)
        -- 0x00025884 LW
        S.R15 = S.mem[(S.R13 + (120))] or 0
        -- 0x00025888 BNE
        if S.R15 ~= S.R0 then S.pc = 0x2589c else S.pc = 0x2588c end
        return
end
EsoDoom.AotBlockInsnCounts[0x25884] = 2

EsoDoom.AotBlocks[0x2588c] = function(S)
        -- 0x0002588c LW
        S.R15 = S.mem[(S.R13 + (140))] or 0
        -- 0x00025890 BEQ
        if S.R15 == S.R0 then S.pc = 0x25d64 else S.pc = 0x25894 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2588c] = 2

EsoDoom.AotBlocks[0x25894] = function(S)
        -- 0x00025894 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00025898 SW
        S.mem[(S.R13 + (124))] = S.R15
        -- 0x0002589c LUI
        S.R15 = 0x69000
        -- 0x000258a0 ADDI
        S.R15 = BitAnd((S.R15 + (1124)), 0xFFFFFFFF)
        -- 0x000258a4 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x000258a8 JAL
        S.pc = 0x25408
        return
end
EsoDoom.AotBlockInsnCounts[0x25894] = 6

EsoDoom.AotBlocks[0x2589c] = function(S)
        -- 0x0002589c LUI
        S.R15 = 0x69000
        -- 0x000258a0 ADDI
        S.R15 = BitAnd((S.R15 + (1124)), 0xFFFFFFFF)
        -- 0x000258a4 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x000258a8 JAL
        S.pc = 0x25408
        return
end
EsoDoom.AotBlockInsnCounts[0x2589c] = 4

EsoDoom.AotBlocks[0x258ac] = function(S)
        -- 0x000258ac LW
        S.R12 = S.mem[(S.R13 + (176))] or 0
        -- 0x000258b0 LW
        S.R11 = S.mem[(S.R13 + (192))] or 0
        -- 0x000258b4 BEQ
        if S.R12 == S.R11 then S.pc = 0x2543c else S.pc = 0x258b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x258ac] = 3

EsoDoom.AotBlocks[0x258b8] = function(S)
        -- 0x000258b8 LW
        S.R10 = S.mem[(S.R3 + (-716))] or 0
        -- 0x000258bc LUI
        S.R15 = 0x490000
        -- 0x000258c0 LW
        S.R15 = S.mem[(S.R15 + (-576))] or 0
        -- 0x000258c4 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0xfffffffb)
        -- 0x000258c8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x258d0 else S.pc = 0x258cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x258b8] = 5

EsoDoom.AotBlocks[0x258cc] = function(S)
        -- 0x000258cc SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x000258d0 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x000258d4 BGE
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x258dc else S.pc = 0x258d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x258cc] = 3

EsoDoom.AotBlocks[0x258d0] = function(S)
        -- 0x000258d0 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x000258d4 BGE
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x258dc else S.pc = 0x258d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x258d0] = 2

EsoDoom.AotBlocks[0x258d8] = function(S)
        -- 0x000258d8 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000258dc SW
        S.mem[(S.R13 + (176))] = S.R15
        -- 0x000258e0 BNE
        if S.R12 ~= S.R0 then S.pc = 0x258fc else S.pc = 0x258e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x258d8] = 3

EsoDoom.AotBlocks[0x258dc] = function(S)
        -- 0x000258dc SW
        S.mem[(S.R13 + (176))] = S.R15
        -- 0x000258e0 BNE
        if S.R12 ~= S.R0 then S.pc = 0x258fc else S.pc = 0x258e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x258dc] = 2

EsoDoom.AotBlocks[0x258e4] = function(S)
        -- 0x000258e4 LW
        S.R15 = S.mem[(S.R13 + (120))] or 0
        -- 0x000258e8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x258fc else S.pc = 0x258ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x258e4] = 2

EsoDoom.AotBlocks[0x258ec] = function(S)
        -- 0x000258ec LW
        S.R15 = S.mem[(S.R13 + (144))] or 0
        -- 0x000258f0 BEQ
        if S.R15 == S.R0 then S.pc = 0x258fc else S.pc = 0x258f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x258ec] = 2

EsoDoom.AotBlocks[0x258f4] = function(S)
        -- 0x000258f4 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000258f8 SW
        S.mem[(S.R13 + (124))] = S.R15
        -- 0x000258fc LUI
        S.R15 = 0x69000
        -- 0x00025900 ADDI
        S.R15 = BitAnd((S.R15 + (1152)), 0xFFFFFFFF)
        -- 0x00025904 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025908 JAL
        S.pc = 0x25408
        return
end
EsoDoom.AotBlockInsnCounts[0x258f4] = 6

EsoDoom.AotBlocks[0x258fc] = function(S)
        -- 0x000258fc LUI
        S.R15 = 0x69000
        -- 0x00025900 ADDI
        S.R15 = BitAnd((S.R15 + (1152)), 0xFFFFFFFF)
        -- 0x00025904 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025908 JAL
        S.pc = 0x25408
        return
end
EsoDoom.AotBlockInsnCounts[0x258fc] = 4

EsoDoom.AotBlocks[0x2590c] = function(S)
        -- 0x0002590c LW
        S.R12 = S.mem[(S.R13 + (176))] or 0
        -- 0x00025910 LW
        S.R11 = S.mem[(S.R13 + (192))] or 0
        -- 0x00025914 BEQ
        if S.R12 == S.R11 then S.pc = 0x2543c else S.pc = 0x25918 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2590c] = 3

EsoDoom.AotBlocks[0x25918] = function(S)
        -- 0x00025918 LUI
        S.R10 = 0x490000
        -- 0x0002591c LW
        S.R16 = S.mem[(S.R10 + (-576))] or 0
        -- 0x00025920 LW
        S.R10 = S.mem[(S.R3 + (-716))] or 0
        -- 0x00025924 SLLI
        S.R15 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x00025928 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0xfffffffb)
        -- 0x0002592c ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x00025930 BNE
        if S.R10 ~= S.R0 then S.pc = 0x25938 else S.pc = 0x25934 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25918] = 7

EsoDoom.AotBlocks[0x25934] = function(S)
        -- 0x00025934 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00025938 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0002593c BGE
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x25944 else S.pc = 0x25940 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25934] = 3

EsoDoom.AotBlocks[0x25938] = function(S)
        -- 0x00025938 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0002593c BGE
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x25944 else S.pc = 0x25940 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25938] = 2

EsoDoom.AotBlocks[0x25940] = function(S)
        -- 0x00025940 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00025944 SW
        S.mem[(S.R13 + (176))] = S.R15
        -- 0x00025948 BNE
        if S.R12 ~= S.R0 then S.pc = 0x25964 else S.pc = 0x2594c end
        return
end
EsoDoom.AotBlockInsnCounts[0x25940] = 3

EsoDoom.AotBlocks[0x25944] = function(S)
        -- 0x00025944 SW
        S.mem[(S.R13 + (176))] = S.R15
        -- 0x00025948 BNE
        if S.R12 ~= S.R0 then S.pc = 0x25964 else S.pc = 0x2594c end
        return
end
EsoDoom.AotBlockInsnCounts[0x25944] = 2

EsoDoom.AotBlocks[0x2594c] = function(S)
        -- 0x0002594c LW
        S.R15 = S.mem[(S.R13 + (120))] or 0
        -- 0x00025950 BNE
        if S.R15 ~= S.R0 then S.pc = 0x25964 else S.pc = 0x25954 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2594c] = 2

EsoDoom.AotBlocks[0x25954] = function(S)
        -- 0x00025954 LW
        S.R15 = S.mem[(S.R13 + (144))] or 0
        -- 0x00025958 BEQ
        if S.R15 == S.R0 then S.pc = 0x25964 else S.pc = 0x2595c end
        return
end
EsoDoom.AotBlockInsnCounts[0x25954] = 2

EsoDoom.AotBlocks[0x2595c] = function(S)
        -- 0x0002595c ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00025960 SW
        S.mem[(S.R13 + (124))] = S.R15
        -- 0x00025964 LUI
        S.R15 = 0x69000
        -- 0x00025968 ADDI
        S.R15 = BitAnd((S.R15 + (1172)), 0xFFFFFFFF)
        -- 0x0002596c SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025970 JAL
        S.pc = 0x25408
        return
end
EsoDoom.AotBlockInsnCounts[0x2595c] = 6

EsoDoom.AotBlocks[0x25964] = function(S)
        -- 0x00025964 LUI
        S.R15 = 0x69000
        -- 0x00025968 ADDI
        S.R15 = BitAnd((S.R15 + (1172)), 0xFFFFFFFF)
        -- 0x0002596c SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025970 JAL
        S.pc = 0x25408
        return
end
EsoDoom.AotBlockInsnCounts[0x25964] = 4

EsoDoom.AotBlocks[0x25974] = function(S)
        -- 0x00025974 LW
        S.R12 = S.mem[(S.R13 + (172))] or 0
        -- 0x00025978 LW
        S.R11 = S.mem[(S.R13 + (188))] or 0
        -- 0x0002597c BEQ
        if S.R12 == S.R11 then S.pc = 0x2543c else S.pc = 0x25980 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25974] = 3

EsoDoom.AotBlocks[0x25980] = function(S)
        -- 0x00025980 LW
        S.R10 = S.mem[(S.R3 + (-716))] or 0
        -- 0x00025984 LUI
        S.R15 = 0x490000
        -- 0x00025988 LW
        S.R15 = S.mem[(S.R15 + (-580))] or 0
        -- 0x0002598c ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0xfffffffb)
        -- 0x00025990 BNE
        if S.R10 ~= S.R0 then S.pc = 0x25998 else S.pc = 0x25994 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25980] = 5

EsoDoom.AotBlocks[0x25994] = function(S)
        -- 0x00025994 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00025998 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0002599c BGE
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x259a4 else S.pc = 0x259a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25994] = 3

EsoDoom.AotBlocks[0x25998] = function(S)
        -- 0x00025998 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0002599c BGE
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x259a4 else S.pc = 0x259a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25998] = 2

EsoDoom.AotBlocks[0x259a0] = function(S)
        -- 0x000259a0 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000259a4 SW
        S.mem[(S.R13 + (172))] = S.R15
        -- 0x000259a8 BNE
        if S.R12 ~= S.R0 then S.pc = 0x259b8 else S.pc = 0x259ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x259a0] = 3

EsoDoom.AotBlocks[0x259a4] = function(S)
        -- 0x000259a4 SW
        S.mem[(S.R13 + (172))] = S.R15
        -- 0x000259a8 BNE
        if S.R12 ~= S.R0 then S.pc = 0x259b8 else S.pc = 0x259ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x259a4] = 2

EsoDoom.AotBlocks[0x259a8] = function(S)
        -- 0x000259a8 BNE
        if S.R12 ~= S.R0 then S.pc = 0x259b8 else S.pc = 0x259ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x259a8] = 1

EsoDoom.AotBlocks[0x259ac] = function(S)
        -- 0x000259ac LW
        S.R12 = S.mem[(S.R13 + (120))] or 0
        -- 0x000259b0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000259b4 BGEU
        if S.R15 >= S.R12 then S.pc = 0x25d14 else S.pc = 0x259b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x259ac] = 3

EsoDoom.AotBlocks[0x259b8] = function(S)
        -- 0x000259b8 LUI
        S.R15 = 0x69000
        -- 0x000259bc ADDI
        S.R15 = BitAnd((S.R15 + (1200)), 0xFFFFFFFF)
        -- 0x000259c0 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x000259c4 JAL
        S.pc = 0x25408
        return
end
EsoDoom.AotBlockInsnCounts[0x259b8] = 4

EsoDoom.AotBlocks[0x259c8] = function(S)
        -- 0x000259c8 LW
        S.R12 = S.mem[(S.R13 + (172))] or 0
        -- 0x000259cc LW
        S.R11 = S.mem[(S.R13 + (188))] or 0
        -- 0x000259d0 BEQ
        if S.R12 == S.R11 then S.pc = 0x2543c else S.pc = 0x259d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x259c8] = 3

EsoDoom.AotBlocks[0x259d4] = function(S)
        -- 0x000259d4 LUI
        S.R10 = 0x490000
        -- 0x000259d8 LW
        S.R16 = S.mem[(S.R10 + (-580))] or 0
        -- 0x000259dc LW
        S.R10 = S.mem[(S.R3 + (-716))] or 0
        -- 0x000259e0 SLLI
        S.R15 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x000259e4 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0xfffffffb)
        -- 0x000259e8 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x000259ec BNE
        if S.R10 ~= S.R0 then S.pc = 0x259f4 else S.pc = 0x259f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x259d4] = 7

EsoDoom.AotBlocks[0x259f0] = function(S)
        -- 0x000259f0 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x000259f4 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x000259f8 BGE
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x25a00 else S.pc = 0x259fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x259f0] = 3

EsoDoom.AotBlocks[0x259f4] = function(S)
        -- 0x000259f4 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x000259f8 BGE
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x25a00 else S.pc = 0x259fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x259f4] = 2

EsoDoom.AotBlocks[0x259fc] = function(S)
        -- 0x000259fc ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00025a00 SW
        S.mem[(S.R13 + (172))] = S.R15
        -- 0x00025a04 BNE
        if S.R12 ~= S.R0 then S.pc = 0x25a14 else S.pc = 0x25a08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x259fc] = 3

EsoDoom.AotBlocks[0x25a00] = function(S)
        -- 0x00025a00 SW
        S.mem[(S.R13 + (172))] = S.R15
        -- 0x00025a04 BNE
        if S.R12 ~= S.R0 then S.pc = 0x25a14 else S.pc = 0x25a08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25a00] = 2

EsoDoom.AotBlocks[0x25a04] = function(S)
        -- 0x00025a04 BNE
        if S.R12 ~= S.R0 then S.pc = 0x25a14 else S.pc = 0x25a08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25a04] = 1

EsoDoom.AotBlocks[0x25a08] = function(S)
        -- 0x00025a08 LW
        S.R12 = S.mem[(S.R13 + (120))] or 0
        -- 0x00025a0c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025a10 BGEU
        if S.R15 >= S.R12 then S.pc = 0x25d28 else S.pc = 0x25a14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25a08] = 3

EsoDoom.AotBlocks[0x25a14] = function(S)
        -- 0x00025a14 LUI
        S.R15 = 0x69000
        -- 0x00025a18 ADDI
        S.R15 = BitAnd((S.R15 + (1228)), 0xFFFFFFFF)
        -- 0x00025a1c SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025a20 JAL
        S.pc = 0x25408
        return
end
EsoDoom.AotBlockInsnCounts[0x25a14] = 4

EsoDoom.AotBlocks[0x25a24] = function(S)
        -- 0x00025a24 LW
        S.R12 = S.mem[(S.R13 + (168))] or 0
        -- 0x00025a28 LW
        S.R11 = S.mem[(S.R13 + (184))] or 0
        -- 0x00025a2c BEQ
        if S.R12 == S.R11 then S.pc = 0x2543c else S.pc = 0x25a30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25a24] = 3

EsoDoom.AotBlocks[0x25a30] = function(S)
        -- 0x00025a30 LW
        S.R10 = S.mem[(S.R3 + (-716))] or 0
        -- 0x00025a34 LUI
        S.R15 = 0x490000
        -- 0x00025a38 LW
        S.R15 = S.mem[(S.R15 + (-584))] or 0
        -- 0x00025a3c ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0xfffffffb)
        -- 0x00025a40 BNE
        if S.R10 ~= S.R0 then S.pc = 0x25a48 else S.pc = 0x25a44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25a30] = 5

EsoDoom.AotBlocks[0x25a44] = function(S)
        -- 0x00025a44 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00025a48 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00025a4c BGE
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x25a54 else S.pc = 0x25a50 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25a44] = 3

EsoDoom.AotBlocks[0x25a48] = function(S)
        -- 0x00025a48 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00025a4c BGE
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x25a54 else S.pc = 0x25a50 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25a48] = 2

EsoDoom.AotBlocks[0x25a50] = function(S)
        -- 0x00025a50 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00025a54 SW
        S.mem[(S.R13 + (168))] = S.R15
        -- 0x00025a58 BNE
        if S.R12 ~= S.R0 then S.pc = 0x25a68 else S.pc = 0x25a5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x25a50] = 3

EsoDoom.AotBlocks[0x25a54] = function(S)
        -- 0x00025a54 SW
        S.mem[(S.R13 + (168))] = S.R15
        -- 0x00025a58 BNE
        if S.R12 ~= S.R0 then S.pc = 0x25a68 else S.pc = 0x25a5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x25a54] = 2

EsoDoom.AotBlocks[0x25a5c] = function(S)
        -- 0x00025a5c LW
        S.R12 = S.mem[(S.R13 + (120))] or 0
        -- 0x00025a60 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025a64 BGEU
        if S.R15 >= S.R12 then S.pc = 0x25d3c else S.pc = 0x25a68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25a5c] = 3

EsoDoom.AotBlocks[0x25a68] = function(S)
        -- 0x00025a68 LUI
        S.R15 = 0x69000
        -- 0x00025a6c ADDI
        S.R15 = BitAnd((S.R15 + (1260)), 0xFFFFFFFF)
        -- 0x00025a70 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025a74 JAL
        S.pc = 0x25408
        return
end
EsoDoom.AotBlockInsnCounts[0x25a68] = 4

EsoDoom.AotBlocks[0x25a78] = function(S)
        -- 0x00025a78 LW
        S.R12 = S.mem[(S.R13 + (168))] or 0
        -- 0x00025a7c LW
        S.R11 = S.mem[(S.R13 + (184))] or 0
        -- 0x00025a80 BEQ
        if S.R12 == S.R11 then S.pc = 0x2543c else S.pc = 0x25a84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25a78] = 3

EsoDoom.AotBlocks[0x25a84] = function(S)
        -- 0x00025a84 LUI
        S.R10 = 0x490000
        -- 0x00025a88 LW
        S.R16 = S.mem[(S.R10 + (-584))] or 0
        -- 0x00025a8c LW
        S.R10 = S.mem[(S.R3 + (-716))] or 0
        -- 0x00025a90 SLLI
        S.R15 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x00025a94 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0xfffffffb)
        -- 0x00025a98 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x00025a9c BNE
        if S.R10 ~= S.R0 then S.pc = 0x25aa4 else S.pc = 0x25aa0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25a84] = 7

EsoDoom.AotBlocks[0x25aa0] = function(S)
        -- 0x00025aa0 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00025aa4 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00025aa8 BGE
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x25ab0 else S.pc = 0x25aac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25aa0] = 3

EsoDoom.AotBlocks[0x25aa4] = function(S)
        -- 0x00025aa4 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00025aa8 BGE
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x25ab0 else S.pc = 0x25aac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25aa4] = 2

EsoDoom.AotBlocks[0x25aac] = function(S)
        -- 0x00025aac ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00025ab0 SW
        S.mem[(S.R13 + (168))] = S.R15
        -- 0x00025ab4 BNE
        if S.R12 ~= S.R0 then S.pc = 0x25ac4 else S.pc = 0x25ab8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25aac] = 3

EsoDoom.AotBlocks[0x25ab0] = function(S)
        -- 0x00025ab0 SW
        S.mem[(S.R13 + (168))] = S.R15
        -- 0x00025ab4 BNE
        if S.R12 ~= S.R0 then S.pc = 0x25ac4 else S.pc = 0x25ab8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25ab0] = 2

EsoDoom.AotBlocks[0x25ab8] = function(S)
        -- 0x00025ab8 LW
        S.R12 = S.mem[(S.R13 + (120))] or 0
        -- 0x00025abc ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025ac0 BGEU
        if S.R15 >= S.R12 then S.pc = 0x25d50 else S.pc = 0x25ac4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25ab8] = 3

EsoDoom.AotBlocks[0x25ac4] = function(S)
        -- 0x00025ac4 LUI
        S.R15 = 0x69000
        -- 0x00025ac8 ADDI
        S.R15 = BitAnd((S.R15 + (1288)), 0xFFFFFFFF)
        -- 0x00025acc SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025ad0 JAL
        S.pc = 0x25408
        return
end
EsoDoom.AotBlockInsnCounts[0x25ac4] = 4

EsoDoom.AotBlocks[0x25ad4] = function(S)
        -- 0x00025ad4 LW
        S.R15 = S.mem[(S.R13 + (100))] or 0
        -- 0x00025ad8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x25b14 else S.pc = 0x25adc end
        return
end
EsoDoom.AotBlockInsnCounts[0x25ad4] = 2

EsoDoom.AotBlocks[0x25adc] = function(S)
        -- 0x00025adc LW
        S.R10 = S.mem[(S.R13 + (180))] or 0
        -- 0x00025ae0 LW
        S.R11 = S.mem[(S.R13 + (184))] or 0
        -- 0x00025ae4 LW
        S.R12 = S.mem[(S.R13 + (188))] or 0
        -- 0x00025ae8 LW
        S.R15 = S.mem[(S.R13 + (192))] or 0
        -- 0x00025aec SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x00025af0 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00025af4 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x00025af8 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00025afc ADDI
        S.R16 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025b00 SW
        S.mem[(S.R13 + (180))] = S.R10
        -- 0x00025b04 SW
        S.mem[(S.R13 + (184))] = S.R11
        -- 0x00025b08 SW
        S.mem[(S.R13 + (188))] = S.R12
        -- 0x00025b0c SW
        S.mem[(S.R13 + (192))] = S.R15
        -- 0x00025b10 SW
        S.mem[(S.R13 + (100))] = S.R16
        -- 0x00025b14 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00025b18 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00025b1c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025b20 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00025b24 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x00025b28 SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x00025b2c JAL
        S.R1 = 0x25b30
        S.pc = 0x24ebc
        return
end
EsoDoom.AotBlockInsnCounts[0x25adc] = 21

EsoDoom.AotBlocks[0x25af0] = function(S)
        -- 0x00025af0 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00025af4 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x00025af8 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00025afc ADDI
        S.R16 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025b00 SW
        S.mem[(S.R13 + (180))] = S.R10
        -- 0x00025b04 SW
        S.mem[(S.R13 + (184))] = S.R11
        -- 0x00025b08 SW
        S.mem[(S.R13 + (188))] = S.R12
        -- 0x00025b0c SW
        S.mem[(S.R13 + (192))] = S.R15
        -- 0x00025b10 SW
        S.mem[(S.R13 + (100))] = S.R16
        -- 0x00025b14 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00025b18 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00025b1c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025b20 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00025b24 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x00025b28 SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x00025b2c JAL
        S.R1 = 0x25b30
        S.pc = 0x24ebc
        return
end
EsoDoom.AotBlockInsnCounts[0x25af0] = 16

EsoDoom.AotBlocks[0x25b14] = function(S)
        -- 0x00025b14 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00025b18 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00025b1c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025b20 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00025b24 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x00025b28 SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x00025b2c JAL
        S.R1 = 0x25b30
        S.pc = 0x24ebc
        return
end
EsoDoom.AotBlockInsnCounts[0x25b14] = 7

EsoDoom.AotBlocks[0x25b18] = function(S)
        -- 0x00025b18 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00025b1c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025b20 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00025b24 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x00025b28 SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x00025b2c JAL
        S.R1 = 0x25b30
        S.pc = 0x24ebc
        return
end
EsoDoom.AotBlockInsnCounts[0x25b18] = 6

EsoDoom.AotBlocks[0x25b30] = function(S)
        -- 0x00025b30 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00025b34 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00025b38 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x00025b3c ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00025b40 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x00025b44 BNE
        if S.R11 ~= S.R15 then S.pc = 0x25b18 else S.pc = 0x25b48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25b30] = 6

EsoDoom.AotBlocks[0x25b48] = function(S)
        -- 0x00025b48 LUI
        S.R15 = 0x69000
        -- 0x00025b4c ADDI
        S.R15 = BitAnd((S.R15 + (1324)), 0xFFFFFFFF)
        -- 0x00025b50 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025b54 JAL
        S.pc = 0x25408
        return
end
EsoDoom.AotBlockInsnCounts[0x25b48] = 4

EsoDoom.AotBlocks[0x25b58] = function(S)
        -- 0x00025b58 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00025b5c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00025b60 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00025b64 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00025b68 SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x00025b6c JAL
        S.R1 = 0x25b70
        S.pc = 0x2511c
        return
end
EsoDoom.AotBlockInsnCounts[0x25b58] = 6

