-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x21c44] = function(S)
        -- 0x00021c44 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021c48 JAL
        S.R1 = 0x21c4c
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x21c44] = 2

EsoDoom.AotBlocks[0x21c4c] = function(S)
        -- 0x00021c4c LW
        S.R15 = S.mem[(S.R9 + (32))] or 0
        -- 0x00021c50 SUB
        S.R18 = BitAnd((S.R18 - S.R10), 0xFFFFFFFF)
        -- 0x00021c54 SLLI
        S.R18 = BitAnd((S.R18 * 2097152), 0xFFFFFFFF)
        -- 0x00021c58 ADD
        S.R18 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x00021c5c SW
        S.mem[(S.R9 + (32))] = S.R18
        -- 0x00021c60 JAL
        S.pc = 0x21b94
        return
end
EsoDoom.AotBlockInsnCounts[0x21c4c] = 6

EsoDoom.AotBlocks[0x21c64] = function(S)
        -- 0x00021c64 LW
        S.R15 = S.mem[(S.R10 + (120))] or 0
        -- 0x00021c68 BEQ
        if S.R15 == S.R0 then S.pc = 0x21d48 else S.pc = 0x21c6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x21c64] = 2

EsoDoom.AotBlocks[0x21c6c] = function(S)
        -- 0x00021c6c LW
        S.R14 = S.mem[(S.R10 + (104))] or 0
        -- 0x00021c70 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00021c74 LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x00021c78 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00021c7c LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x00021c80 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00021c84 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021c88 LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x00021c8c ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xffffffdf)
        -- 0x00021c90 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00021c94 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00021c98 SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x00021c9c JAL
        S.R1 = 0x21ca0
        S.pc = 0x3c1a4
        return
end
EsoDoom.AotBlockInsnCounts[0x21c6c] = 13

EsoDoom.AotBlocks[0x21ca0] = function(S)
        -- 0x00021ca0 LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x00021ca4 SW
        S.mem[(S.R8 + (32))] = S.R10
        -- 0x00021ca8 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021cac LW
        S.R15 = S.mem[(S.R15 + (104))] or 0
        -- 0x00021cb0 SLLI
        S.R14 = BitAnd((S.R15 * 8192), 0xFFFFFFFF)
        -- 0x00021cb4 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x21d4c else S.pc = 0x21cb8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x21ca0] = 6

EsoDoom.AotBlocks[0x21cb8] = function(S)
        -- 0x00021cb8 LUI
        S.R12 = 0x8000000
        -- 0x00021cbc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021cc0 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x00021cc4 JAL
        S.R1 = 0x21cc8
        S.pc = 0x282e4
        return
end
EsoDoom.AotBlockInsnCounts[0x21cb8] = 4

EsoDoom.AotBlocks[0x21cc8] = function(S)
        -- 0x00021cc8 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00021ccc JAL
        S.R1 = 0x21cd0
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x21cc8] = 2

EsoDoom.AotBlocks[0x21cd0] = function(S)
        -- 0x00021cd0 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021cd4 JAL
        S.R1 = 0x21cd8
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x21cd0] = 2

EsoDoom.AotBlocks[0x21cd8] = function(S)
        -- 0x00021cd8 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00021cdc SUB
        S.R15 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x00021ce0 SLLI
        S.R15 = BitAnd((S.R15 * 1048576), 0xFFFFFFFF)
        -- 0x00021ce4 ADD
        S.R11 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00021ce8 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x00021cec JAL
        S.R1 = 0x21cf0
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x21cd8] = 6

EsoDoom.AotBlocks[0x21cf0] = function(S)
        -- 0x00021cf0 LUI
        S.R15 = 0x66666000
        -- 0x00021cf4 ADDI
        S.R15 = BitAnd((S.R15 + (1639)), 0xFFFFFFFF)
        -- 0x00021cf8 MULH
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00021cfc SRAI
        S.R16 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x00021d00 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021d04 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021d08 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00021d0c LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00021d10 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00021d14 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00021d18 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00021d1c LUI
        S.R12 = 0x8000000
        -- 0x00021d20 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00021d24 SUB
        S.R15 = BitAnd((S.R15 - S.R16), 0xFFFFFFFF)
        -- 0x00021d28 SLLI
        S.R16 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00021d2c ADD
        S.R15 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x00021d30 SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00021d34 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00021d38 SLLI
        S.R15 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00021d3c ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00021d40 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00021d44 JAL
        S.pc = 0x283c4
        return
end
EsoDoom.AotBlockInsnCounts[0x21cf0] = 22

EsoDoom.AotBlocks[0x21d48] = function(S)
        -- 0x00021d48 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21d48] = 1

EsoDoom.AotBlocks[0x21d4c] = function(S)
        -- 0x00021d4c JAL
        S.R1 = 0x21d50
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x21d4c] = 1

EsoDoom.AotBlocks[0x21d50] = function(S)
        -- 0x00021d50 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021d54 JAL
        S.R1 = 0x21d58
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x21d50] = 2

EsoDoom.AotBlocks[0x21d58] = function(S)
        -- 0x00021d58 LW
        S.R15 = S.mem[(S.R8 + (32))] or 0
        -- 0x00021d5c SUB
        S.R11 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x00021d60 SLLI
        S.R11 = BitAnd((S.R11 * 2097152), 0xFFFFFFFF)
        -- 0x00021d64 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x00021d68 SW
        S.mem[(S.R8 + (32))] = S.R11
        -- 0x00021d6c JAL
        S.pc = 0x21cb8
        return
end
EsoDoom.AotBlockInsnCounts[0x21d58] = 6

EsoDoom.AotBlocks[0x21d70] = function(S)
        -- 0x00021d70 LW
        S.R15 = S.mem[(S.R10 + (120))] or 0
        -- 0x00021d74 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00021d78 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00021d7c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00021d80 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021d84 BEQ
        if S.R15 == S.R0 then S.pc = 0x21dbc else S.pc = 0x21d88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21d70] = 6

EsoDoom.AotBlocks[0x21d88] = function(S)
        -- 0x00021d88 LW
        S.R14 = S.mem[(S.R10 + (104))] or 0
        -- 0x00021d8c LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00021d90 LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x00021d94 LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x00021d98 LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x00021d9c ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xffffffdf)
        -- 0x00021da0 SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x00021da4 JAL
        S.R1 = 0x21da8
        S.pc = 0x3c1a4
        return
end
EsoDoom.AotBlockInsnCounts[0x21d88] = 8

EsoDoom.AotBlocks[0x21da8] = function(S)
        -- 0x00021da8 LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x00021dac SW
        S.mem[(S.R8 + (32))] = S.R10
        -- 0x00021db0 LW
        S.R15 = S.mem[(S.R15 + (104))] or 0
        -- 0x00021db4 SLLI
        S.R14 = BitAnd((S.R15 * 8192), 0xFFFFFFFF)
        -- 0x00021db8 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x21df4 else S.pc = 0x21dbc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x21da8] = 5

EsoDoom.AotBlocks[0x21dbc] = function(S)
        -- 0x00021dbc JAL
        S.R1 = 0x21dc0
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x21dbc] = 1

EsoDoom.AotBlocks[0x21dc0] = function(S)
        -- 0x00021dc0 ADDI
        S.R15 = BitAnd((S.R0 + (39)), 0xFFFFFFFF)
        -- 0x00021dc4 BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x21e28 else S.pc = 0x21dc8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x21dc0] = 2

EsoDoom.AotBlocks[0x21dc8] = function(S)
        -- 0x00021dc8 LW
        S.R11 = S.mem[(S.R8 + (120))] or 0
        -- 0x00021dcc BEQ
        if S.R11 == S.R0 then S.pc = 0x21dd8 else S.pc = 0x21dd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21dc8] = 2

EsoDoom.AotBlocks[0x21dd0] = function(S)
        -- 0x00021dd0 LW
        S.R15 = S.mem[(S.R11 + (108))] or 0
        -- 0x00021dd4 BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x21e38 else S.pc = 0x21dd8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x21dd0] = 2

EsoDoom.AotBlocks[0x21dd8] = function(S)
        -- 0x00021dd8 LW
        S.R15 = S.mem[(S.R8 + (92))] or 0
        -- 0x00021ddc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021de0 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00021de4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00021de8 LW
        S.R11 = S.mem[(S.R15 + (12))] or 0
        -- 0x00021dec ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00021df0 JAL
        S.pc = 0x29c90
        return
end
EsoDoom.AotBlockInsnCounts[0x21dd8] = 7

EsoDoom.AotBlocks[0x21df4] = function(S)
        -- 0x00021df4 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x00021df8 JAL
        S.R1 = 0x21dfc
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x21df4] = 2

EsoDoom.AotBlocks[0x21dfc] = function(S)
        -- 0x00021dfc ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021e00 JAL
        S.R1 = 0x21e04
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x21dfc] = 2

EsoDoom.AotBlocks[0x21e04] = function(S)
        -- 0x00021e04 LW
        S.R15 = S.mem[(S.R8 + (32))] or 0
        -- 0x00021e08 SUB
        S.R10 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x00021e0c SLLI
        S.R10 = BitAnd((S.R10 * 2097152), 0xFFFFFFFF)
        -- 0x00021e10 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00021e14 SW
        S.mem[(S.R8 + (32))] = S.R15
        -- 0x00021e18 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00021e1c JAL
        S.R1 = 0x21e20
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x21e04] = 7

EsoDoom.AotBlocks[0x21e20] = function(S)
        -- 0x00021e20 ADDI
        S.R15 = BitAnd((S.R0 + (39)), 0xFFFFFFFF)
        -- 0x00021e24 BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x21dc8 else S.pc = 0x21e28 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x21e20] = 2

EsoDoom.AotBlocks[0x21e28] = function(S)
        -- 0x00021e28 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00021e2c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00021e30 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00021e34 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21e28] = 4

EsoDoom.AotBlocks[0x21e38] = function(S)
        -- 0x00021e38 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021e3c JAL
        S.R1 = 0x21e40
        S.pc = 0x3560c
        return
end
EsoDoom.AotBlockInsnCounts[0x21e38] = 2

EsoDoom.AotBlocks[0x21e40] = function(S)
        -- 0x00021e40 BNE
        if S.R10 ~= S.R0 then S.pc = 0x21e28 else S.pc = 0x21e44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21e40] = 1

EsoDoom.AotBlocks[0x21e44] = function(S)
        -- 0x00021e44 LW
        S.R15 = S.mem[(S.R8 + (92))] or 0
        -- 0x00021e48 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021e4c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00021e50 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00021e54 LW
        S.R11 = S.mem[(S.R15 + (12))] or 0
        -- 0x00021e58 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00021e5c JAL
        S.pc = 0x29c90
        return
end
EsoDoom.AotBlockInsnCounts[0x21e44] = 7

EsoDoom.AotBlocks[0x21e60] = function(S)
        -- 0x00021e60 LW
        S.R15 = S.mem[(S.R10 + (120))] or 0
        -- 0x00021e64 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00021e68 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00021e6c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00021e70 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021e74 BEQ
        if S.R15 == S.R0 then S.pc = 0x21eac else S.pc = 0x21e78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21e60] = 6

EsoDoom.AotBlocks[0x21e78] = function(S)
        -- 0x00021e78 LW
        S.R14 = S.mem[(S.R10 + (104))] or 0
        -- 0x00021e7c LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00021e80 LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x00021e84 LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x00021e88 LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x00021e8c ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xffffffdf)
        -- 0x00021e90 SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x00021e94 JAL
        S.R1 = 0x21e98
        S.pc = 0x3c1a4
        return
end
EsoDoom.AotBlockInsnCounts[0x21e78] = 8

EsoDoom.AotBlocks[0x21e98] = function(S)
        -- 0x00021e98 LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x00021e9c SW
        S.mem[(S.R8 + (32))] = S.R10
        -- 0x00021ea0 LW
        S.R15 = S.mem[(S.R15 + (104))] or 0
        -- 0x00021ea4 SLLI
        S.R14 = BitAnd((S.R15 * 8192), 0xFFFFFFFF)
        -- 0x00021ea8 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x21ee4 else S.pc = 0x21eac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x21e98] = 5

EsoDoom.AotBlocks[0x21eac] = function(S)
        -- 0x00021eac JAL
        S.R1 = 0x21eb0
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x21eac] = 1

EsoDoom.AotBlocks[0x21eb0] = function(S)
        -- 0x00021eb0 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00021eb4 BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x21f18 else S.pc = 0x21eb8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x21eb0] = 2

EsoDoom.AotBlocks[0x21eb8] = function(S)
        -- 0x00021eb8 LW
        S.R11 = S.mem[(S.R8 + (120))] or 0
        -- 0x00021ebc BEQ
        if S.R11 == S.R0 then S.pc = 0x21ec8 else S.pc = 0x21ec0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21eb8] = 2

EsoDoom.AotBlocks[0x21ec0] = function(S)
        -- 0x00021ec0 LW
        S.R15 = S.mem[(S.R11 + (108))] or 0
        -- 0x00021ec4 BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x21f28 else S.pc = 0x21ec8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x21ec0] = 2

EsoDoom.AotBlocks[0x21ec8] = function(S)
        -- 0x00021ec8 LW
        S.R15 = S.mem[(S.R8 + (92))] or 0
        -- 0x00021ecc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021ed0 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00021ed4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00021ed8 LW
        S.R11 = S.mem[(S.R15 + (12))] or 0
        -- 0x00021edc ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00021ee0 JAL
        S.pc = 0x29c90
        return
end
EsoDoom.AotBlockInsnCounts[0x21ec8] = 7

EsoDoom.AotBlocks[0x21ee4] = function(S)
        -- 0x00021ee4 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x00021ee8 JAL
        S.R1 = 0x21eec
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x21ee4] = 2

EsoDoom.AotBlocks[0x21eec] = function(S)
        -- 0x00021eec ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021ef0 JAL
        S.R1 = 0x21ef4
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x21eec] = 2

EsoDoom.AotBlocks[0x21ef4] = function(S)
        -- 0x00021ef4 LW
        S.R15 = S.mem[(S.R8 + (32))] or 0
        -- 0x00021ef8 SUB
        S.R10 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x00021efc SLLI
        S.R10 = BitAnd((S.R10 * 2097152), 0xFFFFFFFF)
        -- 0x00021f00 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00021f04 SW
        S.mem[(S.R8 + (32))] = S.R15
        -- 0x00021f08 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00021f0c JAL
        S.R1 = 0x21f10
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x21ef4] = 7

EsoDoom.AotBlocks[0x21f10] = function(S)
        -- 0x00021f10 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00021f14 BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x21eb8 else S.pc = 0x21f18 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x21f10] = 2

EsoDoom.AotBlocks[0x21f18] = function(S)
        -- 0x00021f18 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00021f1c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00021f20 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00021f24 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21f18] = 4

EsoDoom.AotBlocks[0x21f28] = function(S)
        -- 0x00021f28 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021f2c JAL
        S.R1 = 0x21f30
        S.pc = 0x3560c
        return
end
EsoDoom.AotBlockInsnCounts[0x21f28] = 2

EsoDoom.AotBlocks[0x21f30] = function(S)
        -- 0x00021f30 BNE
        if S.R10 ~= S.R0 then S.pc = 0x21f18 else S.pc = 0x21f34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21f30] = 1

EsoDoom.AotBlocks[0x21f34] = function(S)
        -- 0x00021f34 LW
        S.R15 = S.mem[(S.R8 + (92))] or 0
        -- 0x00021f38 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021f3c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00021f40 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00021f44 LW
        S.R11 = S.mem[(S.R15 + (12))] or 0
        -- 0x00021f48 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00021f4c JAL
        S.pc = 0x29c90
        return
end
EsoDoom.AotBlockInsnCounts[0x21f34] = 7

EsoDoom.AotBlocks[0x21f50] = function(S)
        -- 0x00021f50 LW
        S.R14 = S.mem[(S.R10 + (120))] or 0
        -- 0x00021f54 BEQ
        if S.R14 == S.R0 then S.pc = 0x21fb4 else S.pc = 0x21f58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21f50] = 2

EsoDoom.AotBlocks[0x21f58] = function(S)
        -- 0x00021f58 LW
        S.R16 = S.mem[(S.R10 + (104))] or 0
        -- 0x00021f5c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00021f60 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021f64 LW
        S.R13 = S.mem[(S.R14 + (16))] or 0
        -- 0x00021f68 LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x00021f6c LW
        S.R12 = S.mem[(S.R14 + (12))] or 0
        -- 0x00021f70 LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x00021f74 ANDI
        S.R14 = EsoDoom.BitAnd(S.R16, 0xffffffdf)
        -- 0x00021f78 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00021f7c SW
        S.mem[(S.R15 + (104))] = S.R14
        -- 0x00021f80 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00021f84 JAL
        S.R1 = 0x21f88
        S.pc = 0x3c1a4
        return
end
EsoDoom.AotBlockInsnCounts[0x21f58] = 12

EsoDoom.AotBlocks[0x21f88] = function(S)
        -- 0x00021f88 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00021f8c LW
        S.R11 = S.mem[(S.R15 + (120))] or 0
        -- 0x00021f90 SW
        S.mem[(S.R15 + (32))] = S.R10
        -- 0x00021f94 LW
        S.R14 = S.mem[(S.R11 + (104))] or 0
        -- 0x00021f98 SLLI
        S.R13 = BitAnd((S.R14 * 8192), 0xFFFFFFFF)
        -- 0x00021f9c BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x21fb8 else S.pc = 0x21fa0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x21f88] = 6

EsoDoom.AotBlocks[0x21fa0] = function(S)
        -- 0x00021fa0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00021fa4 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00021fa8 ADDI
        S.R12 = BitAnd((S.R0 + (36)), 0xFFFFFFFF)
        -- 0x00021fac ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00021fb0 JAL
        S.pc = 0x2b42c
        return
end
EsoDoom.AotBlockInsnCounts[0x21fa0] = 5

EsoDoom.AotBlocks[0x21fb4] = function(S)
        -- 0x00021fb4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21fb4] = 1

EsoDoom.AotBlocks[0x21fb8] = function(S)
        -- 0x00021fb8 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00021fbc JAL
        S.R1 = 0x21fc0
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x21fb8] = 2

EsoDoom.AotBlocks[0x21fc0] = function(S)
        -- 0x00021fc0 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021fc4 JAL
        S.R1 = 0x21fc8
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x21fc0] = 2

EsoDoom.AotBlocks[0x21fc8] = function(S)
        -- 0x00021fc8 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00021fcc SUB
        S.R10 = BitAnd((S.R8 - S.R10), 0xFFFFFFFF)
        -- 0x00021fd0 SLLI
        S.R10 = BitAnd((S.R10 * 2097152), 0xFFFFFFFF)
        -- 0x00021fd4 LW
        S.R14 = S.mem[(S.R15 + (32))] or 0
        -- 0x00021fd8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00021fdc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00021fe0 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x00021fe4 LW
        S.R11 = S.mem[(S.R15 + (120))] or 0
        -- 0x00021fe8 SW
        S.mem[(S.R15 + (32))] = S.R14
        -- 0x00021fec ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00021ff0 ADDI
        S.R12 = BitAnd((S.R0 + (36)), 0xFFFFFFFF)
        -- 0x00021ff4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00021ff8 JAL
        S.pc = 0x2b42c
        return
end
EsoDoom.AotBlockInsnCounts[0x21fc8] = 13

EsoDoom.AotBlocks[0x21ffc] = function(S)
        -- 0x00021ffc LW
        S.R15 = S.mem[(S.R10 + (120))] or 0
        -- 0x00022000 BEQ
        if S.R15 == S.R0 then S.pc = 0x22120 else S.pc = 0x22004 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21ffc] = 2

EsoDoom.AotBlocks[0x22004] = function(S)
        -- 0x00022004 LW
        S.R14 = S.mem[(S.R10 + (104))] or 0
        -- 0x00022008 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0002200c LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00022010 LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x00022014 LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x00022018 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0002201c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00022020 LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x00022024 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xffffffdf)
        -- 0x00022028 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0002202c SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x00022030 JAL
        S.R1 = 0x22034
        S.pc = 0x3c1a4
        return
end
EsoDoom.AotBlockInsnCounts[0x22004] = 12

EsoDoom.AotBlocks[0x22034] = function(S)
        -- 0x00022034 LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x00022038 SW
        S.mem[(S.R8 + (32))] = S.R10
        -- 0x0002203c LW
        S.R14 = S.mem[(S.R15 + (104))] or 0
        -- 0x00022040 SLLI
        S.R13 = BitAnd((S.R14 * 8192), 0xFFFFFFFF)
        -- 0x00022044 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x220d4 else S.pc = 0x22048 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x22034] = 5

EsoDoom.AotBlocks[0x22048] = function(S)
        -- 0x00022048 LW
        S.R11 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002204c LW
        S.R13 = S.mem[(S.R8 + (16))] or 0
        -- 0x00022050 LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x00022054 LW
        S.R14 = S.mem[(S.R8 + (12))] or 0
        -- 0x00022058 SUB
        S.R11 = BitAnd((S.R11 - S.R13), 0xFFFFFFFF)
        -- 0x0002205c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00022060 SUB
        S.R10 = BitAnd((S.R10 - S.R14), 0xFFFFFFFF)
        -- 0x00022064 JAL
        S.R1 = 0x22068
        S.pc = 0x28624
        return
end
EsoDoom.AotBlockInsnCounts[0x22048] = 8

EsoDoom.AotBlocks[0x22068] = function(S)
        -- 0x00022068 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002206c LUI
        S.R13 = 0x2c0000
        -- 0x00022070 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00022074 LW
        S.R15 = S.mem[(S.R15 + (92))] or 0
        -- 0x00022078 LW
        S.R14 = S.mem[(S.R15 + (64))] or 0
        -- 0x0002207c LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x00022080 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00022084 BLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x22104 else S.pc = 0x22088 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x22068] = 8

EsoDoom.AotBlocks[0x22088] = function(S)
        -- 0x00022088 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002208c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00022090 JAL
        S.R1 = 0x22094
        S.pc = 0x3560c
        return
end
EsoDoom.AotBlockInsnCounts[0x22088] = 3

EsoDoom.AotBlocks[0x22094] = function(S)
        -- 0x00022094 BEQ
        if S.R10 == S.R0 then S.pc = 0x22134 else S.pc = 0x22098 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22094] = 1

EsoDoom.AotBlocks[0x22098] = function(S)
        -- 0x00022098 JAL
        S.R1 = 0x2209c
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x22098] = 1

EsoDoom.AotBlocks[0x2209c] = function(S)
        -- 0x0002209c LUI
        S.R15 = 0x80000000
        -- 0x000220a0 ADDI
        S.R15 = BitAnd((S.R15 + (7)), 0xFFFFFFFF)
        -- 0x000220a4 AND
        S.R10 = EsoDoom.BitAnd(S.R10, S.R15)
        -- 0x000220a8 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x22124 else S.pc = 0x220ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2209c] = 4

EsoDoom.AotBlocks[0x220ac] = function(S)
        -- 0x000220ac ADDI
        S.R13 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x000220b0 ADDI
        S.R12 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000220b4 LW
        S.R10 = S.mem[(S.R8 + (120))] or 0
        -- 0x000220b8 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000220bc LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000220c0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000220c4 SLLI
        S.R15 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x000220c8 ADD
        S.R13 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000220cc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000220d0 JAL
        S.pc = 0x260b0
        return
end
EsoDoom.AotBlockInsnCounts[0x220ac] = 10

EsoDoom.AotBlocks[0x220d4] = function(S)
        -- 0x000220d4 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x000220d8 JAL
        S.R1 = 0x220dc
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x220d4] = 2

EsoDoom.AotBlocks[0x220dc] = function(S)
        -- 0x000220dc ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000220e0 JAL
        S.R1 = 0x220e4
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x220dc] = 2

EsoDoom.AotBlocks[0x220e4] = function(S)
        -- 0x000220e4 LW
        S.R14 = S.mem[(S.R8 + (32))] or 0
        -- 0x000220e8 SUB
        S.R10 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x000220ec SLLI
        S.R10 = BitAnd((S.R10 * 2097152), 0xFFFFFFFF)
        -- 0x000220f0 LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x000220f4 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x000220f8 SW
        S.mem[(S.R8 + (32))] = S.R14
        -- 0x000220fc LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00022100 BNE
        if S.R15 ~= S.R0 then S.pc = 0x22048 else S.pc = 0x22104 end
        return
end
EsoDoom.AotBlockInsnCounts[0x220e4] = 8

EsoDoom.AotBlocks[0x22104] = function(S)
        -- 0x00022104 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00022108 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002210c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00022110 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00022114 ADDI
        S.R12 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x00022118 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002211c JAL
        S.pc = 0x2b42c
        return
end
EsoDoom.AotBlockInsnCounts[0x22104] = 7

EsoDoom.AotBlocks[0x2210c] = function(S)
        -- 0x0002210c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00022110 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00022114 ADDI
        S.R12 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x00022118 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002211c JAL
        S.pc = 0x2b42c
        return
end
EsoDoom.AotBlockInsnCounts[0x2210c] = 5

EsoDoom.AotBlocks[0x22120] = function(S)
        -- 0x00022120 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22120] = 1

EsoDoom.AotBlocks[0x22124] = function(S)
        -- 0x00022124 ADDI
        S.R10 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x00022128 ORI
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, 0xfffffff8), 0xFFFFFFFF)
        -- 0x0002212c ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00022130 JAL
        S.pc = 0x220ac
        return
end
EsoDoom.AotBlockInsnCounts[0x22124] = 4

EsoDoom.AotBlocks[0x22134] = function(S)
        -- 0x00022134 LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x00022138 JAL
        S.pc = 0x22104
        return
end
EsoDoom.AotBlockInsnCounts[0x22134] = 2

EsoDoom.AotBlocks[0x2213c] = function(S)
        -- 0x0002213c LW
        S.R15 = S.mem[(S.R10 + (120))] or 0
        -- 0x00022140 BEQ
        if S.R15 == S.R0 then S.pc = 0x22268 else S.pc = 0x22144 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2213c] = 2

EsoDoom.AotBlocks[0x22144] = function(S)
        -- 0x00022144 LW
        S.R14 = S.mem[(S.R10 + (104))] or 0
        -- 0x00022148 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0002214c LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00022150 LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x00022154 LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x00022158 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0002215c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00022160 LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x00022164 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xffffffdf)
        -- 0x00022168 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0002216c SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x00022170 JAL
        S.R1 = 0x22174
        S.pc = 0x3c1a4
        return
end
EsoDoom.AotBlockInsnCounts[0x22144] = 12

EsoDoom.AotBlocks[0x22174] = function(S)
        -- 0x00022174 LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x00022178 SW
        S.mem[(S.R8 + (32))] = S.R10
        -- 0x0002217c LW
        S.R14 = S.mem[(S.R15 + (104))] or 0
        -- 0x00022180 SLLI
        S.R13 = BitAnd((S.R14 * 8192), 0xFFFFFFFF)
        -- 0x00022184 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x22228 else S.pc = 0x22188 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x22174] = 5

EsoDoom.AotBlocks[0x22188] = function(S)
        -- 0x00022188 LW
        S.R11 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002218c LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x00022190 LW
        S.R14 = S.mem[(S.R8 + (12))] or 0
        -- 0x00022194 LW
        S.R13 = S.mem[(S.R8 + (16))] or 0
        -- 0x00022198 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0002219c SUB
        S.R10 = BitAnd((S.R10 - S.R14), 0xFFFFFFFF)
        -- 0x000221a0 SUB
        S.R11 = BitAnd((S.R11 - S.R13), 0xFFFFFFFF)
        -- 0x000221a4 JAL
        S.R1 = 0x221a8
        S.pc = 0x28624
        return
end
EsoDoom.AotBlockInsnCounts[0x22188] = 8

EsoDoom.AotBlocks[0x221a8] = function(S)
        -- 0x000221a8 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000221ac LUI
        S.R14 = 0x2c0000
        -- 0x000221b0 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x000221b4 LW
        S.R15 = S.mem[(S.R15 + (92))] or 0
        -- 0x000221b8 LW
        S.R15 = S.mem[(S.R15 + (64))] or 0
        -- 0x000221bc ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000221c0 BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x22258 else S.pc = 0x221c4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x221a8] = 7

EsoDoom.AotBlocks[0x221c4] = function(S)
        -- 0x000221c4 LW
        S.R11 = S.mem[(S.R8 + (120))] or 0
        -- 0x000221c8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000221cc JAL
        S.R1 = 0x221d0
        S.pc = 0x3560c
        return
end
EsoDoom.AotBlockInsnCounts[0x221c4] = 3

EsoDoom.AotBlocks[0x221d0] = function(S)
        -- 0x000221d0 BEQ
        if S.R10 == S.R0 then S.pc = 0x22258 else S.pc = 0x221d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x221d0] = 1

EsoDoom.AotBlocks[0x221d4] = function(S)
        -- 0x000221d4 JAL
        S.R1 = 0x221d8
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x221d4] = 1

EsoDoom.AotBlocks[0x221d8] = function(S)
        -- 0x000221d8 LUI
        S.R15 = 0x66666000
        -- 0x000221dc ADDI
        S.R15 = BitAnd((S.R15 + (1639)), 0xFFFFFFFF)
        -- 0x000221e0 MULH
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x000221e4 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x000221e8 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000221ec ADDI
        S.R12 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000221f0 LW
        S.R10 = S.mem[(S.R8 + (120))] or 0
        -- 0x000221f4 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000221f8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000221fc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00022200 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00022204 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00022208 SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002220c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00022210 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00022214 SUB
        S.R13 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x00022218 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0002221c SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00022220 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00022224 JAL
        S.pc = 0x260b0
        return
end
EsoDoom.AotBlockInsnCounts[0x221d8] = 20

EsoDoom.AotBlocks[0x22228] = function(S)
        -- 0x00022228 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0002222c JAL
        S.R1 = 0x22230
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x22228] = 2

EsoDoom.AotBlocks[0x22230] = function(S)
        -- 0x00022230 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00022234 JAL
        S.R1 = 0x22238
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x22230] = 2

EsoDoom.AotBlocks[0x22238] = function(S)
        -- 0x00022238 LW
        S.R14 = S.mem[(S.R8 + (32))] or 0
        -- 0x0002223c SUB
        S.R10 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x00022240 SLLI
        S.R10 = BitAnd((S.R10 * 2097152), 0xFFFFFFFF)
        -- 0x00022244 LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x00022248 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0002224c SW
        S.mem[(S.R8 + (32))] = S.R14
        -- 0x00022250 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00022254 BNE
        if S.R15 ~= S.R0 then S.pc = 0x22188 else S.pc = 0x22258 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22238] = 8

EsoDoom.AotBlocks[0x22258] = function(S)
        -- 0x00022258 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002225c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00022260 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00022264 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22258] = 4

EsoDoom.AotBlocks[0x22268] = function(S)
        -- 0x00022268 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22268] = 1

EsoDoom.AotBlocks[0x2226c] = function(S)
        -- 0x0002226c LW
        S.R15 = S.mem[(S.R10 + (120))] or 0
        -- 0x00022270 BEQ
        if S.R15 == S.R0 then S.pc = 0x223ac else S.pc = 0x22274 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2226c] = 2

EsoDoom.AotBlocks[0x22274] = function(S)
        -- 0x00022274 LW
        S.R14 = S.mem[(S.R10 + (104))] or 0
        -- 0x00022278 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0002227c LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00022280 LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x00022284 LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x00022288 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0002228c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00022290 LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x00022294 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xffffffdf)
        -- 0x00022298 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0002229c SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x000222a0 JAL
        S.R1 = 0x222a4
        S.pc = 0x3c1a4
        return
end
EsoDoom.AotBlockInsnCounts[0x22274] = 12

EsoDoom.AotBlocks[0x222a4] = function(S)
        -- 0x000222a4 LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x000222a8 SW
        S.mem[(S.R8 + (32))] = S.R10
        -- 0x000222ac LW
        S.R14 = S.mem[(S.R15 + (104))] or 0
        -- 0x000222b0 SLLI
        S.R13 = BitAnd((S.R14 * 8192), 0xFFFFFFFF)
        -- 0x000222b4 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x22360 else S.pc = 0x222b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x222a4] = 5

EsoDoom.AotBlocks[0x222b8] = function(S)
        -- 0x000222b8 LW
        S.R11 = S.mem[(S.R15 + (16))] or 0
        -- 0x000222bc LW
        S.R13 = S.mem[(S.R8 + (16))] or 0
        -- 0x000222c0 LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x000222c4 LW
        S.R14 = S.mem[(S.R8 + (12))] or 0
        -- 0x000222c8 SUB
        S.R11 = BitAnd((S.R11 - S.R13), 0xFFFFFFFF)
        -- 0x000222cc SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000222d0 SUB
        S.R10 = BitAnd((S.R10 - S.R14), 0xFFFFFFFF)
        -- 0x000222d4 JAL
        S.R1 = 0x222d8
        S.pc = 0x28624
        return
end
EsoDoom.AotBlockInsnCounts[0x222b8] = 8

EsoDoom.AotBlocks[0x222d8] = function(S)
        -- 0x000222d8 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000222dc LUI
        S.R13 = 0x2c0000
        -- 0x000222e0 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x000222e4 LW
        S.R15 = S.mem[(S.R15 + (92))] or 0
        -- 0x000222e8 LW
        S.R14 = S.mem[(S.R15 + (64))] or 0
        -- 0x000222ec LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x000222f0 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x000222f4 BLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x22390 else S.pc = 0x222f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x222d8] = 8

EsoDoom.AotBlocks[0x222f8] = function(S)
        -- 0x000222f8 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000222fc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00022300 JAL
        S.R1 = 0x22304
        S.pc = 0x3560c
        return
end
EsoDoom.AotBlockInsnCounts[0x222f8] = 3

EsoDoom.AotBlocks[0x22304] = function(S)
        -- 0x00022304 BEQ
        if S.R10 == S.R0 then S.pc = 0x223b0 else S.pc = 0x22308 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22304] = 1

EsoDoom.AotBlocks[0x22308] = function(S)
        -- 0x00022308 JAL
        S.R1 = 0x2230c
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x22308] = 1

EsoDoom.AotBlocks[0x2230c] = function(S)
        -- 0x0002230c LUI
        S.R14 = 0x2aaab000
        -- 0x00022310 ADDI
        S.R14 = BitAnd((S.R14 + (-1365)), 0xFFFFFFFF)
        -- 0x00022314 MULH
        do local a = S.R10; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R14 = math.floor(p / 0x100000000) end
        -- 0x00022318 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x0002231c ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00022320 ADDI
        S.R12 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00022324 LW
        S.R10 = S.mem[(S.R8 + (120))] or 0
        -- 0x00022328 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002232c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00022330 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00022334 SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x00022338 SLLI
        S.R13 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0002233c ADD
        S.R14 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00022340 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00022344 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00022348 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0002234c SLLI
        S.R13 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00022350 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00022354 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00022358 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002235c JAL
        S.pc = 0x260b0
        return
end
EsoDoom.AotBlockInsnCounts[0x2230c] = 21

EsoDoom.AotBlocks[0x22360] = function(S)
        -- 0x00022360 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00022364 JAL
        S.R1 = 0x22368
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x22360] = 2

EsoDoom.AotBlocks[0x22368] = function(S)
        -- 0x00022368 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002236c JAL
        S.R1 = 0x22370
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x22368] = 2

EsoDoom.AotBlocks[0x22370] = function(S)
        -- 0x00022370 LW
        S.R14 = S.mem[(S.R8 + (32))] or 0
        -- 0x00022374 SUB
        S.R10 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x00022378 SLLI
        S.R10 = BitAnd((S.R10 * 2097152), 0xFFFFFFFF)
        -- 0x0002237c LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x00022380 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x00022384 SW
        S.mem[(S.R8 + (32))] = S.R14
        -- 0x00022388 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002238c BNE
        if S.R15 ~= S.R0 then S.pc = 0x222b8 else S.pc = 0x22390 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22370] = 8

EsoDoom.AotBlocks[0x22390] = function(S)
        -- 0x00022390 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00022394 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00022398 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002239c ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000223a0 ADDI
        S.R12 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x000223a4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000223a8 JAL
        S.pc = 0x2b42c
        return
end
EsoDoom.AotBlockInsnCounts[0x22390] = 7

EsoDoom.AotBlocks[0x223ac] = function(S)
        -- 0x000223ac JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x223ac] = 1

EsoDoom.AotBlocks[0x223b0] = function(S)
        -- 0x000223b0 LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x000223b4 JAL
        S.pc = 0x22390
        return
end
EsoDoom.AotBlockInsnCounts[0x223b0] = 2

EsoDoom.AotBlocks[0x223b8] = function(S)
        -- 0x000223b8 LW
        S.R14 = S.mem[(S.R10 + (120))] or 0
        -- 0x000223bc BEQ
        if S.R14 == S.R0 then S.pc = 0x2241c else S.pc = 0x223c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x223b8] = 2

EsoDoom.AotBlocks[0x223c0] = function(S)
        -- 0x000223c0 LW
        S.R16 = S.mem[(S.R10 + (104))] or 0
        -- 0x000223c4 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000223c8 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000223cc LW
        S.R13 = S.mem[(S.R14 + (16))] or 0
        -- 0x000223d0 LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x000223d4 LW
        S.R12 = S.mem[(S.R14 + (12))] or 0
        -- 0x000223d8 LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x000223dc ANDI
        S.R14 = EsoDoom.BitAnd(S.R16, 0xffffffdf)
        -- 0x000223e0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000223e4 SW
        S.mem[(S.R15 + (104))] = S.R14
        -- 0x000223e8 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000223ec JAL
        S.R1 = 0x223f0
        S.pc = 0x3c1a4
        return
end
EsoDoom.AotBlockInsnCounts[0x223c0] = 12

EsoDoom.AotBlocks[0x223f0] = function(S)
        -- 0x000223f0 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000223f4 LW
        S.R11 = S.mem[(S.R15 + (120))] or 0
        -- 0x000223f8 SW
        S.mem[(S.R15 + (32))] = S.R10
        -- 0x000223fc LW
        S.R14 = S.mem[(S.R11 + (104))] or 0
        -- 0x00022400 SLLI
        S.R13 = BitAnd((S.R14 * 8192), 0xFFFFFFFF)
        -- 0x00022404 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x22420 else S.pc = 0x22408 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x223f0] = 6

EsoDoom.AotBlocks[0x22408] = function(S)
        -- 0x00022408 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002240c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00022410 ADDI
        S.R12 = BitAnd((S.R0 + (33)), 0xFFFFFFFF)
        -- 0x00022414 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00022418 JAL
        S.pc = 0x2b42c
        return
end
EsoDoom.AotBlockInsnCounts[0x22408] = 5

EsoDoom.AotBlocks[0x22410] = function(S)
        -- 0x00022410 ADDI
        S.R12 = BitAnd((S.R0 + (33)), 0xFFFFFFFF)
        -- 0x00022414 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00022418 JAL
        S.pc = 0x2b42c
        return
end
EsoDoom.AotBlockInsnCounts[0x22410] = 3

EsoDoom.AotBlocks[0x2241c] = function(S)
        -- 0x0002241c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2241c] = 1

EsoDoom.AotBlocks[0x22420] = function(S)
        -- 0x00022420 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00022424 JAL
        S.R1 = 0x22428
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x22420] = 2

EsoDoom.AotBlocks[0x22428] = function(S)
        -- 0x00022428 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002242c JAL
        S.R1 = 0x22430
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x22428] = 2

EsoDoom.AotBlocks[0x22430] = function(S)
        -- 0x00022430 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00022434 SUB
        S.R10 = BitAnd((S.R8 - S.R10), 0xFFFFFFFF)
        -- 0x00022438 SLLI
        S.R10 = BitAnd((S.R10 * 2097152), 0xFFFFFFFF)
        -- 0x0002243c LW
        S.R14 = S.mem[(S.R15 + (32))] or 0
        -- 0x00022440 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00022444 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00022448 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0002244c LW
        S.R11 = S.mem[(S.R15 + (120))] or 0
        -- 0x00022450 SW
        S.mem[(S.R15 + (32))] = S.R14
        -- 0x00022454 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00022458 ADDI
        S.R12 = BitAnd((S.R0 + (33)), 0xFFFFFFFF)
        -- 0x0002245c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00022460 JAL
        S.pc = 0x2b42c
        return
end
EsoDoom.AotBlockInsnCounts[0x22430] = 13

EsoDoom.AotBlocks[0x22464] = function(S)
        -- 0x00022464 LW
        S.R15 = S.mem[(S.R10 + (120))] or 0
        -- 0x00022468 BEQ
        if S.R15 == S.R0 then S.pc = 0x22524 else S.pc = 0x2246c end
        return
end
EsoDoom.AotBlockInsnCounts[0x22464] = 2

EsoDoom.AotBlocks[0x2246c] = function(S)
        -- 0x0002246c ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00022470 LW
        S.R14 = S.mem[(S.R12 + (12))] or 0
        -- 0x00022474 LW
        S.R11 = S.mem[(S.R15 + (16))] or 0
        -- 0x00022478 LW
        S.R13 = S.mem[(S.R10 + (16))] or 0
        -- 0x0002247c LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x00022480 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00022484 SUB
        S.R11 = BitAnd((S.R11 - S.R13), 0xFFFFFFFF)
        -- 0x00022488 SUB
        S.R10 = BitAnd((S.R10 - S.R14), 0xFFFFFFFF)
        -- 0x0002248c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00022490 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x00022494 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00022498 JAL
        S.R1 = 0x2249c
        S.pc = 0x28624
        return
end
EsoDoom.AotBlockInsnCounts[0x2246c] = 12

EsoDoom.AotBlocks[0x2249c] = function(S)
        -- 0x0002249c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000224a0 LUI
        S.R14 = 0x2c0000
        -- 0x000224a4 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x000224a8 LW
        S.R15 = S.mem[(S.R15 + (92))] or 0
        -- 0x000224ac LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x000224b0 LW
        S.R15 = S.mem[(S.R15 + (64))] or 0
        -- 0x000224b4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000224b8 BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x224d4 else S.pc = 0x224bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2249c] = 8

EsoDoom.AotBlocks[0x224bc] = function(S)
        -- 0x000224bc LW
        S.R11 = S.mem[(S.R12 + (120))] or 0
        -- 0x000224c0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000224c4 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000224c8 ADDI
        S.R12 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x000224cc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000224d0 JAL
        S.pc = 0x2b42c
        return
end
EsoDoom.AotBlockInsnCounts[0x224bc] = 6

EsoDoom.AotBlocks[0x224d4] = function(S)
        -- 0x000224d4 LW
        S.R11 = S.mem[(S.R12 + (120))] or 0
        -- 0x000224d8 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000224dc JAL
        S.R1 = 0x224e0
        S.pc = 0x3560c
        return
end
EsoDoom.AotBlockInsnCounts[0x224d4] = 3

EsoDoom.AotBlocks[0x224e0] = function(S)
        -- 0x000224e0 LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x000224e4 BEQ
        if S.R10 == S.R0 then S.pc = 0x224bc else S.pc = 0x224e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x224e0] = 2

EsoDoom.AotBlocks[0x224e8] = function(S)
        -- 0x000224e8 JAL
        S.R1 = 0x224ec
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x224e8] = 1

EsoDoom.AotBlocks[0x224ec] = function(S)
        -- 0x000224ec LUI
        S.R15 = 0x80000000
        -- 0x000224f0 ADDI
        S.R15 = BitAnd((S.R15 + (7)), 0xFFFFFFFF)
        -- 0x000224f4 AND
        S.R10 = EsoDoom.BitAnd(S.R10, S.R15)
        -- 0x000224f8 LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x000224fc BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x22528 else S.pc = 0x22500 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x224ec] = 5

EsoDoom.AotBlocks[0x22500] = function(S)
        -- 0x00022500 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00022504 SLLI
        S.R13 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x00022508 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002250c ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x00022510 LW
        S.R10 = S.mem[(S.R12 + (120))] or 0
        -- 0x00022514 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00022518 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002251c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00022520 JAL
        S.pc = 0x260b0
        return
end
EsoDoom.AotBlockInsnCounts[0x22500] = 9

EsoDoom.AotBlocks[0x22524] = function(S)
        -- 0x00022524 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22524] = 1

EsoDoom.AotBlocks[0x22528] = function(S)
        -- 0x00022528 ADDI
        S.R10 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x0002252c ORI
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, 0xfffffff8), 0xFFFFFFFF)
        -- 0x00022530 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00022534 JAL
        S.pc = 0x22500
        return
end
EsoDoom.AotBlockInsnCounts[0x22528] = 4

EsoDoom.AotBlocks[0x22538] = function(S)
        -- 0x00022538 LW
        S.R15 = S.mem[(S.R10 + (120))] or 0
        -- 0x0002253c BEQ
        if S.R15 == S.R0 then S.pc = 0x225e8 else S.pc = 0x22540 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22538] = 2

EsoDoom.AotBlocks[0x22540] = function(S)
        -- 0x00022540 LW
        S.R14 = S.mem[(S.R10 + (104))] or 0
        -- 0x00022544 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00022548 LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x0002254c LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00022550 LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x00022554 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00022558 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002255c LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x00022560 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xffffffdf)
        -- 0x00022564 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00022568 SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x0002256c JAL
        S.R1 = 0x22570
        S.pc = 0x3c1a4
        return
end
EsoDoom.AotBlockInsnCounts[0x22540] = 12

EsoDoom.AotBlocks[0x22570] = function(S)
        -- 0x00022570 LW
        S.R11 = S.mem[(S.R8 + (120))] or 0
        -- 0x00022574 SW
        S.mem[(S.R8 + (32))] = S.R10
        -- 0x00022578 LW
        S.R15 = S.mem[(S.R11 + (104))] or 0
        -- 0x0002257c SLLI
        S.R14 = BitAnd((S.R15 * 8192), 0xFFFFFFFF)
        -- 0x00022580 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x225ec else S.pc = 0x22584 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x22570] = 5

EsoDoom.AotBlocks[0x22584] = function(S)
        -- 0x00022584 LW
        S.R15 = S.mem[(S.R8 + (20))] or 0
        -- 0x00022588 LUI
        S.R16 = 0x100000
        -- 0x0002258c ADDI
        S.R12 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00022590 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x00022594 SW
        S.mem[(S.R8 + (20))] = S.R15
        -- 0x00022598 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002259c JAL
        S.R1 = 0x225a0
        S.pc = 0x2b42c
        return
end
EsoDoom.AotBlockInsnCounts[0x22584] = 7

EsoDoom.AotBlocks[0x225a0] = function(S)
        -- 0x000225a0 LW
        S.R13 = S.mem[(S.R8 + (20))] or 0
        -- 0x000225a4 LW
        S.R14 = S.mem[(S.R10 + (12))] or 0
        -- 0x000225a8 LW
        S.R15 = S.mem[(S.R10 + (16))] or 0
        -- 0x000225ac LW
        S.R17 = S.mem[(S.R10 + (72))] or 0
        -- 0x000225b0 LW
        S.R11 = S.mem[(S.R10 + (76))] or 0
        -- 0x000225b4 LUI
        S.R16 = 0x100000
        -- 0x000225b8 LW
        S.R12 = S.mem[(S.R8 + (120))] or 0
        -- 0x000225bc SUB
        S.R13 = BitAnd((S.R13 - S.R16), 0xFFFFFFFF)
        -- 0x000225c0 SW
        S.mem[(S.R8 + (20))] = S.R13
        -- 0x000225c4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000225c8 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000225cc ADD
        S.R14 = BitAnd((S.R14 + S.R17), 0xFFFFFFFF)
        -- 0x000225d0 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x000225d4 SW
        S.mem[(S.R10 + (152))] = S.R12
        -- 0x000225d8 SW
        S.mem[(S.R10 + (12))] = S.R14
        -- 0x000225dc SW
        S.mem[(S.R10 + (16))] = S.R15
        -- 0x000225e0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000225e4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x225a0] = 18

EsoDoom.AotBlocks[0x225e8] = function(S)
        -- 0x000225e8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x225e8] = 1

EsoDoom.AotBlocks[0x225ec] = function(S)
        -- 0x000225ec SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x000225f0 JAL
        S.R1 = 0x225f4
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x225ec] = 2

EsoDoom.AotBlocks[0x225f4] = function(S)
        -- 0x000225f4 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000225f8 JAL
        S.R1 = 0x225fc
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x225f4] = 2

EsoDoom.AotBlocks[0x225fc] = function(S)
        -- 0x000225fc LW
        S.R15 = S.mem[(S.R8 + (32))] or 0
        -- 0x00022600 SUB
        S.R10 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x00022604 SLLI
        S.R10 = BitAnd((S.R10 * 2097152), 0xFFFFFFFF)
        -- 0x00022608 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0002260c LW
        S.R11 = S.mem[(S.R8 + (120))] or 0
        -- 0x00022610 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00022614 SW
        S.mem[(S.R8 + (32))] = S.R15
        -- 0x00022618 JAL
        S.pc = 0x22584
        return
end
EsoDoom.AotBlockInsnCounts[0x225fc] = 8

EsoDoom.AotBlocks[0x2261c] = function(S)
        -- 0x0002261c LW
        S.R15 = S.mem[(S.R3 + (-1104))] or 0
        -- 0x00022620 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x3)
        -- 0x00022624 BEQ
        if S.R15 == S.R0 then S.pc = 0x2262c else S.pc = 0x22628 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2261c] = 3

EsoDoom.AotBlocks[0x22628] = function(S)
        -- 0x00022628 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22628] = 1

EsoDoom.AotBlocks[0x2262c] = function(S)
        -- 0x0002262c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00022630 LW
        S.R12 = S.mem[(S.R10 + (20))] or 0
        -- 0x00022634 LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x00022638 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0002263c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00022640 LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x00022644 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00022648 JAL
        S.R1 = 0x2264c
        S.pc = 0x2b148
        return
end
EsoDoom.AotBlockInsnCounts[0x2262c] = 8

EsoDoom.AotBlocks[0x2264c] = function(S)
        -- 0x0002264c LW
        S.R14 = S.mem[(S.R8 + (76))] or 0
        -- 0x00022650 LW
        S.R15 = S.mem[(S.R8 + (72))] or 0
        -- 0x00022654 LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x00022658 LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x0002265c LW
        S.R12 = S.mem[(S.R8 + (20))] or 0
        -- 0x00022660 SUB
        S.R11 = BitAnd((S.R11 - S.R14), 0xFFFFFFFF)
        -- 0x00022664 SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x00022668 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0002266c JAL
        S.R1 = 0x22670
        S.pc = 0x29a38
        return
end
EsoDoom.AotBlockInsnCounts[0x2264c] = 9

EsoDoom.AotBlocks[0x22670] = function(S)
        -- 0x00022670 LUI
        S.R15 = 0x10000
        -- 0x00022674 SW
        S.mem[(S.R10 + (80))] = S.R15
        -- 0x00022678 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x0002267c JAL
        S.R1 = 0x22680
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x22670] = 4

EsoDoom.AotBlocks[0x22680] = function(S)
        -- 0x00022680 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00022684 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0x3)
        -- 0x00022688 LW
        S.R15 = S.mem[(S.R14 + (96))] or 0
        -- 0x0002268c SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00022690 BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x22698 else S.pc = 0x22694 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x22680] = 5

EsoDoom.AotBlocks[0x22694] = function(S)
        -- 0x00022694 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00022698 SW
        S.mem[(S.R14 + (96))] = S.R15
        -- 0x0002269c LW
        S.R14 = S.mem[(S.R8 + (152))] or 0
        -- 0x000226a0 BEQ
        if S.R14 == S.R0 then S.pc = 0x227a4 else S.pc = 0x226a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22694] = 4

EsoDoom.AotBlocks[0x22698] = function(S)
        -- 0x00022698 SW
        S.mem[(S.R14 + (96))] = S.R15
        -- 0x0002269c LW
        S.R14 = S.mem[(S.R8 + (152))] or 0
        -- 0x000226a0 BEQ
        if S.R14 == S.R0 then S.pc = 0x227a4 else S.pc = 0x226a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22698] = 3

EsoDoom.AotBlocks[0x226a4] = function(S)
        -- 0x000226a4 LW
        S.R15 = S.mem[(S.R14 + (108))] or 0
        -- 0x000226a8 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x227a4 else S.pc = 0x226ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x226a4] = 2

EsoDoom.AotBlocks[0x226ac] = function(S)
        -- 0x000226ac LW
        S.R13 = S.mem[(S.R14 + (16))] or 0
        -- 0x000226b0 LW
        S.R12 = S.mem[(S.R14 + (12))] or 0
        -- 0x000226b4 LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x000226b8 LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x000226bc SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x000226c0 JAL
        S.R1 = 0x226c4
        S.pc = 0x3c1a4
        return
end
EsoDoom.AotBlockInsnCounts[0x226ac] = 6

EsoDoom.AotBlocks[0x226c4] = function(S)
        -- 0x000226c4 LW
        S.R15 = S.mem[(S.R8 + (32))] or 0
        -- 0x000226c8 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x000226cc BEQ
        if S.R15 == S.R10 then S.pc = 0x226f0 else S.pc = 0x226d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x226c4] = 3

EsoDoom.AotBlocks[0x226d0] = function(S)
        -- 0x000226d0 SUB
        S.R13 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x000226d4 LUI
        S.R12 = 0x80000000
        -- 0x000226d8 LW
        S.R11 = S.mem[(S.R3 + (-1392))] or 0
        -- 0x000226dc BGEU
        if S.R12 >= S.R13 then S.pc = 0x227d8 else S.pc = 0x226e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x226d0] = 4

EsoDoom.AotBlocks[0x226e0] = function(S)
        -- 0x000226e0 SUB
        S.R13 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x000226e4 ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x000226e8 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x227f0 else S.pc = 0x226ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x226e0] = 3

EsoDoom.AotBlocks[0x226ec] = function(S)
        -- 0x000226ec SW
        S.mem[(S.R8 + (32))] = S.R10
        -- 0x000226f0 LW
        S.R13 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x000226f4 LW
        S.R12 = S.mem[(S.R8 + (92))] or 0
        -- 0x000226f8 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 19), 0xFFFFFFFF)
        -- 0x000226fc SLLI
        S.R15 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x00022700 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00022704 LW
        S.R11 = S.mem[(S.R13 + (0))] or 0
        -- 0x00022708 LW
        S.R10 = S.mem[(S.R12 + (60))] or 0
        -- 0x0002270c SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00022710 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00022714 JAL
        S.R1 = 0x22718
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x226ec] = 11

EsoDoom.AotBlocks[0x226f0] = function(S)
        -- 0x000226f0 LW
        S.R13 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x000226f4 LW
        S.R12 = S.mem[(S.R8 + (92))] or 0
        -- 0x000226f8 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 19), 0xFFFFFFFF)
        -- 0x000226fc SLLI
        S.R15 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x00022700 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00022704 LW
        S.R11 = S.mem[(S.R13 + (0))] or 0
        -- 0x00022708 LW
        S.R10 = S.mem[(S.R12 + (60))] or 0
        -- 0x0002270c SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00022710 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00022714 JAL
        S.R1 = 0x22718
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x226f0] = 10

EsoDoom.AotBlocks[0x22718] = function(S)
        -- 0x00022718 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002271c LW
        S.R12 = S.mem[(S.R8 + (92))] or 0
        -- 0x00022720 LUI
        S.R13 = 0x6e000
        -- 0x00022724 ADDI
        S.R13 = BitAnd((S.R13 + (-1044)), 0xFFFFFFFF)
        -- 0x00022728 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0002272c LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00022730 SW
        S.mem[(S.R8 + (72))] = S.R10
        -- 0x00022734 LW
        S.R10 = S.mem[(S.R12 + (60))] or 0
        -- 0x00022738 JAL
        S.R1 = 0x2273c
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x22718] = 9

EsoDoom.AotBlocks[0x2273c] = function(S)
        -- 0x0002273c LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x00022740 LW
        S.R13 = S.mem[(S.R8 + (16))] or 0
        -- 0x00022744 LW
        S.R15 = S.mem[(S.R8 + (12))] or 0
        -- 0x00022748 LW
        S.R11 = S.mem[(S.R14 + (16))] or 0
        -- 0x0002274c SW
        S.mem[(S.R8 + (76))] = S.R10
        -- 0x00022750 LW
        S.R10 = S.mem[(S.R14 + (12))] or 0
        -- 0x00022754 SUB
        S.R11 = BitAnd((S.R11 - S.R13), 0xFFFFFFFF)
        -- 0x00022758 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0002275c SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x00022760 JAL
        S.R1 = 0x22764
        S.pc = 0x28624
        return
end
EsoDoom.AotBlockInsnCounts[0x2273c] = 10

EsoDoom.AotBlocks[0x22764] = function(S)
        -- 0x00022764 LW
        S.R13 = S.mem[(S.R8 + (92))] or 0
        -- 0x00022768 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002276c LUI
        S.R12 = 0x280000
        -- 0x00022770 LW
        S.R13 = S.mem[(S.R13 + (60))] or 0
        -- 0x00022774 LW
        S.R15 = S.mem[(S.R14 + (20))] or 0
        -- 0x00022778 LW
        S.R14 = S.mem[(S.R8 + (20))] or 0
        -- 0x0002277c DIV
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
        -- 0x00022780 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00022784 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00022788 LW
        S.R14 = S.mem[(S.R8 + (80))] or 0
        -- 0x0002278c BGE
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x227d0 else S.pc = 0x22790 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x22764] = 11

EsoDoom.AotBlocks[0x22790] = function(S)
        -- 0x00022790 DIV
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
        -- 0x00022794 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x227b4 else S.pc = 0x22798 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x22790] = 2

EsoDoom.AotBlocks[0x22798] = function(S)
        -- 0x00022798 LUI
        S.R15 = 0xffffe000
        -- 0x0002279c ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000227a0 SW
        S.mem[(S.R8 + (80))] = S.R14
        -- 0x000227a4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000227a8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000227ac ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000227b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22798] = 7

EsoDoom.AotBlocks[0x227a4] = function(S)
        -- 0x000227a4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000227a8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000227ac ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000227b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x227a4] = 4

EsoDoom.AotBlocks[0x227b4] = function(S)
        -- 0x000227b4 LUI
        S.R15 = 0x2000
        -- 0x000227b8 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000227bc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000227c0 SW
        S.mem[(S.R8 + (80))] = S.R14
        -- 0x000227c4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000227c8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000227cc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x227b4] = 7

EsoDoom.AotBlocks[0x227d0] = function(S)
        -- 0x000227d0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000227d4 JAL
        S.pc = 0x22790
        return
end
EsoDoom.AotBlockInsnCounts[0x227d0] = 2

EsoDoom.AotBlocks[0x227d8] = function(S)
        -- 0x000227d8 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x000227dc SUB
        S.R13 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x000227e0 BLTU
        if S.R12 < S.R13 then S.pc = 0x226ec else S.pc = 0x227e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x227d8] = 3

EsoDoom.AotBlocks[0x227e4] = function(S)
        -- 0x000227e4 SW
        S.mem[(S.R8 + (32))] = S.R15
        -- 0x000227e8 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000227ec JAL
        S.pc = 0x226f0
        return
end
EsoDoom.AotBlockInsnCounts[0x227e4] = 3

EsoDoom.AotBlocks[0x227f0] = function(S)
        -- 0x000227f0 SUB
        S.R10 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x000227f4 SW
        S.mem[(S.R8 + (32))] = S.R10
        -- 0x000227f8 JAL
        S.pc = 0x226f0
        return
end
EsoDoom.AotBlockInsnCounts[0x227f0] = 3

EsoDoom.AotBlocks[0x227fc] = function(S)
        -- 0x000227fc LW
        S.R14 = S.mem[(S.R10 + (120))] or 0
        -- 0x00022800 BEQ
        if S.R14 == S.R0 then S.pc = 0x22858 else S.pc = 0x22804 end
        return
end
EsoDoom.AotBlockInsnCounts[0x227fc] = 2

EsoDoom.AotBlocks[0x22804] = function(S)
        -- 0x00022804 LW
        S.R16 = S.mem[(S.R10 + (104))] or 0
        -- 0x00022808 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0002280c ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00022810 LW
        S.R13 = S.mem[(S.R14 + (16))] or 0
        -- 0x00022814 LW
        S.R12 = S.mem[(S.R14 + (12))] or 0
        -- 0x00022818 LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x0002281c LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x00022820 ANDI
        S.R14 = EsoDoom.BitAnd(S.R16, 0xffffffdf)
        -- 0x00022824 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00022828 SW
        S.mem[(S.R15 + (104))] = S.R14
        -- 0x0002282c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00022830 JAL
        S.R1 = 0x22834
        S.pc = 0x3c1a4
        return
end
EsoDoom.AotBlockInsnCounts[0x22804] = 12

EsoDoom.AotBlocks[0x22834] = function(S)
        -- 0x00022834 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00022838 LW
        S.R14 = S.mem[(S.R15 + (120))] or 0
        -- 0x0002283c SW
        S.mem[(S.R15 + (32))] = S.R10
        -- 0x00022840 LW
        S.R14 = S.mem[(S.R14 + (104))] or 0
        -- 0x00022844 SLLI
        S.R13 = BitAnd((S.R14 * 8192), 0xFFFFFFFF)
        -- 0x00022848 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2285c else S.pc = 0x2284c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x22834] = 6

EsoDoom.AotBlocks[0x2284c] = function(S)
        -- 0x0002284c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00022850 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00022854 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2284c] = 3

EsoDoom.AotBlocks[0x22858] = function(S)
        -- 0x00022858 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22858] = 1

EsoDoom.AotBlocks[0x2285c] = function(S)
        -- 0x0002285c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00022860 JAL
        S.R1 = 0x22864
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2285c] = 2

EsoDoom.AotBlocks[0x22864] = function(S)
        -- 0x00022864 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00022868 JAL
        S.R1 = 0x2286c
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x22864] = 2

EsoDoom.AotBlocks[0x2286c] = function(S)
        -- 0x0002286c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00022870 SUB
        S.R10 = BitAnd((S.R8 - S.R10), 0xFFFFFFFF)
        -- 0x00022874 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00022878 LW
        S.R14 = S.mem[(S.R15 + (32))] or 0
        -- 0x0002287c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00022880 SLLI
        S.R10 = BitAnd((S.R10 * 2097152), 0xFFFFFFFF)
        -- 0x00022884 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x00022888 SW
        S.mem[(S.R15 + (32))] = S.R14
        -- 0x0002288c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00022890 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2286c] = 10

EsoDoom.AotBlocks[0x22894] = function(S)
        -- 0x00022894 LW
        S.R15 = S.mem[(S.R10 + (120))] or 0
        -- 0x00022898 BEQ
        if S.R15 == S.R0 then S.pc = 0x229c8 else S.pc = 0x2289c end
        return
end
EsoDoom.AotBlockInsnCounts[0x22894] = 2

EsoDoom.AotBlocks[0x2289c] = function(S)
        -- 0x0002289c LW
        S.R14 = S.mem[(S.R10 + (104))] or 0
        -- 0x000228a0 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000228a4 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x000228a8 LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x000228ac LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x000228b0 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x000228b4 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000228b8 LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x000228bc ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xffffffdf)
        -- 0x000228c0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000228c4 SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x000228c8 JAL
        S.R1 = 0x228cc
        S.pc = 0x3c1a4
        return
end
EsoDoom.AotBlockInsnCounts[0x2289c] = 12

EsoDoom.AotBlocks[0x228cc] = function(S)
        -- 0x000228cc LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x000228d0 SW
        S.mem[(S.R8 + (32))] = S.R10
        -- 0x000228d4 LW
        S.R14 = S.mem[(S.R15 + (104))] or 0
        -- 0x000228d8 SLLI
        S.R13 = BitAnd((S.R14 * 8192), 0xFFFFFFFF)
        -- 0x000228dc BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x22988 else S.pc = 0x228e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x228cc] = 5

EsoDoom.AotBlocks[0x228e0] = function(S)
        -- 0x000228e0 LW
        S.R11 = S.mem[(S.R15 + (16))] or 0
        -- 0x000228e4 LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x000228e8 LW
        S.R14 = S.mem[(S.R8 + (12))] or 0
        -- 0x000228ec LW
        S.R13 = S.mem[(S.R8 + (16))] or 0
        -- 0x000228f0 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000228f4 SUB
        S.R10 = BitAnd((S.R10 - S.R14), 0xFFFFFFFF)
        -- 0x000228f8 SUB
        S.R11 = BitAnd((S.R11 - S.R13), 0xFFFFFFFF)
        -- 0x000228fc JAL
        S.R1 = 0x22900
        S.pc = 0x28624
        return
end
EsoDoom.AotBlockInsnCounts[0x228e0] = 8

EsoDoom.AotBlocks[0x22900] = function(S)
        -- 0x00022900 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00022904 LUI
        S.R14 = 0x2c0000
        -- 0x00022908 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0002290c LW
        S.R15 = S.mem[(S.R15 + (92))] or 0
        -- 0x00022910 LW
        S.R15 = S.mem[(S.R15 + (64))] or 0
        -- 0x00022914 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00022918 BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x229b8 else S.pc = 0x2291c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x22900] = 7

EsoDoom.AotBlocks[0x2291c] = function(S)
        -- 0x0002291c LW
        S.R11 = S.mem[(S.R8 + (120))] or 0
        -- 0x00022920 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00022924 JAL
        S.R1 = 0x22928
        S.pc = 0x3560c
        return
end
EsoDoom.AotBlockInsnCounts[0x2291c] = 3

EsoDoom.AotBlocks[0x22928] = function(S)
        -- 0x00022928 BEQ
        if S.R10 == S.R0 then S.pc = 0x229b8 else S.pc = 0x2292c end
        return
end
EsoDoom.AotBlockInsnCounts[0x22928] = 1

EsoDoom.AotBlocks[0x2292c] = function(S)
        -- 0x0002292c JAL
        S.R1 = 0x22930
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2292c] = 1

EsoDoom.AotBlocks[0x22930] = function(S)
        -- 0x00022930 LUI
        S.R15 = 0x66666000
        -- 0x00022934 ADDI
        S.R15 = BitAnd((S.R15 + (1639)), 0xFFFFFFFF)
        -- 0x00022938 MULH
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x0002293c SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x00022940 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00022944 ADDI
        S.R12 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00022948 LW
        S.R10 = S.mem[(S.R8 + (120))] or 0
        -- 0x0002294c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00022950 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00022954 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00022958 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x0002295c SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00022960 SLLI
        S.R13 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00022964 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00022968 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0002296c SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00022970 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00022974 SLLI
        S.R13 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00022978 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0002297c SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00022980 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00022984 JAL
        S.pc = 0x260b0
        return
end
EsoDoom.AotBlockInsnCounts[0x22930] = 22

EsoDoom.AotBlocks[0x22988] = function(S)
        -- 0x00022988 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0002298c JAL
        S.R1 = 0x22990
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x22988] = 2

EsoDoom.AotBlocks[0x22990] = function(S)
        -- 0x00022990 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00022994 JAL
        S.R1 = 0x22998
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x22990] = 2

EsoDoom.AotBlocks[0x22998] = function(S)
        -- 0x00022998 LW
        S.R14 = S.mem[(S.R8 + (32))] or 0
        -- 0x0002299c SUB
        S.R10 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x000229a0 SLLI
        S.R10 = BitAnd((S.R10 * 2097152), 0xFFFFFFFF)
        -- 0x000229a4 LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x000229a8 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x000229ac SW
        S.mem[(S.R8 + (32))] = S.R14
        -- 0x000229b0 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000229b4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x228e0 else S.pc = 0x229b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22998] = 8

EsoDoom.AotBlocks[0x229b8] = function(S)
        -- 0x000229b8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000229bc LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000229c0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000229c4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x229b8] = 4

EsoDoom.AotBlocks[0x229c8] = function(S)
        -- 0x000229c8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x229c8] = 1

EsoDoom.AotBlocks[0x229cc] = function(S)
        -- 0x000229cc LW
        S.R15 = S.mem[(S.R10 + (112))] or 0
        -- 0x000229d0 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000229d4 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x000229d8 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000229dc ADDI
        S.R14 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000229e0 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000229e4 BEQ
        if S.R15 == S.R14 then S.pc = 0x22b8c else S.pc = 0x229e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x229cc] = 7

EsoDoom.AotBlocks[0x229e8] = function(S)
        -- 0x000229e8 LW
        S.R12 = S.mem[(S.R10 + (92))] or 0
        -- 0x000229ec LUI
        S.R13 = 0x490000
        -- 0x000229f0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000229f4 ADDI
        S.R13 = BitAnd((S.R13 + (-672)), 0xFFFFFFFF)
        -- 0x000229f8 LUI
        S.R14 = 0x490000
        -- 0x000229fc ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00022a00 ADDI
        S.R14 = BitAnd((S.R14 + (-704)), 0xFFFFFFFF)
        -- 0x00022a04 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00022a08 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00022a0c LW
        S.R15 = S.mem[(S.R12 + (60))] or 0
        -- 0x00022a10 LW
        S.R6 = S.mem[(S.R14 + (0))] or 0
        -- 0x00022a14 LW
        S.R17 = S.mem[(S.R10 + (12))] or 0
        -- 0x00022a18 MUL
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00022a1c LW
        S.R14 = S.mem[(S.R3 + (-248))] or 0
        -- 0x00022a20 LW
        S.R10 = S.mem[(S.R10 + (16))] or 0
        -- 0x00022a24 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00022a28 LUI
        S.R12 = 0x400000
        -- 0x00022a2c LUI
        S.R18 = 0xffc00000
        -- 0x00022a30 MUL
        do local a = S.R15; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00022a34 ADD
        S.R13 = BitAnd((S.R13 + S.R17), 0xFFFFFFFF)
        -- 0x00022a38 SUB
        S.R14 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x00022a3c ADD
        S.R18 = BitAnd((S.R14 + S.R18), 0xFFFFFFFF)
        -- 0x00022a40 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00022a44 SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x00022a48 SW
        S.mem[(S.R3 + (-456))] = S.R20
        -- 0x00022a4c SRAI
        S.R21 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 23), 0xFFFFFFFF)
        -- 0x00022a50 SW
        S.mem[(S.R3 + (-460))] = S.R13
        -- 0x00022a54 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00022a58 SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 23), 0xFFFFFFFF)
        -- 0x00022a5c SW
        S.mem[(S.R3 + (-464))] = S.R15
        -- 0x00022a60 LW
        S.R14 = S.mem[(S.R3 + (-252))] or 0
        -- 0x00022a64 BLT
        do local a = S.R21; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x22bc4 else S.pc = 0x22a68 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x229e8] = 32

EsoDoom.AotBlocks[0x22a68] = function(S)
        -- 0x00022a68 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00022a6c SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00022a70 SW
        S.mem[(S.R2 + (0))] = S.R22
        -- 0x00022a74 LUI
        S.R19 = 0x20000
        -- 0x00022a78 SUB
        S.R22 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00022a7c ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00022a80 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00022a84 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00022a88 SRAI
        S.R22 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R22, 23), 0xFFFFFFFF)
        -- 0x00022a8c SRAI
        S.R9 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 23), 0xFFFFFFFF)
        -- 0x00022a90 ADDI
        S.R19 = BitAnd((S.R19 + (824)), 0xFFFFFFFF)
        -- 0x00022a94 ADDI
        S.R8 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00022a98 BGE
        do local a = S.R9; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x22aa4 else S.pc = 0x22a9c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x22a68] = 13

EsoDoom.AotBlocks[0x22a94] = function(S)
        -- 0x00022a94 ADDI
        S.R8 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00022a98 BGE
        do local a = S.R9; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x22aa4 else S.pc = 0x22a9c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x22a94] = 2

EsoDoom.AotBlocks[0x22a9c] = function(S)
        -- 0x00022a9c JAL
        S.pc = 0x22b6c
        return
end
EsoDoom.AotBlockInsnCounts[0x22a9c] = 1

EsoDoom.AotBlocks[0x22aa0] = function(S)
        -- 0x00022aa0 BLT
        do local a = S.R9; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x22b6c else S.pc = 0x22aa4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x22aa0] = 1

EsoDoom.AotBlocks[0x22aa4] = function(S)
        -- 0x00022aa4 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00022aa8 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00022aac ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00022ab0 JAL
        S.R1 = 0x22ab4
        S.pc = 0x28d24
        return
end
EsoDoom.AotBlockInsnCounts[0x22aa4] = 4

EsoDoom.AotBlocks[0x22ab4] = function(S)
        -- 0x00022ab4 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00022ab8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x22aa0 else S.pc = 0x22abc end
        return
end
EsoDoom.AotBlockInsnCounts[0x22ab4] = 2

EsoDoom.AotBlocks[0x22abc] = function(S)
        -- 0x00022abc LW
        S.R15 = S.mem[(S.R3 + (-452))] or 0
        -- 0x00022ac0 LW
        S.R8 = S.mem[(S.R20 + (120))] or 0
        -- 0x00022ac4 SW
        S.mem[(S.R20 + (120))] = S.R15
        -- 0x00022ac8 BEQ
        if S.R15 == S.R0 then S.pc = 0x22b00 else S.pc = 0x22acc end
        return
end
EsoDoom.AotBlockInsnCounts[0x22abc] = 4

EsoDoom.AotBlocks[0x22acc] = function(S)
        -- 0x00022acc LW
        S.R14 = S.mem[(S.R20 + (104))] or 0
        -- 0x00022ad0 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00022ad4 LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x00022ad8 LW
        S.R11 = S.mem[(S.R20 + (16))] or 0
        -- 0x00022adc LW
        S.R10 = S.mem[(S.R20 + (12))] or 0
        -- 0x00022ae0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xffffffdf)
        -- 0x00022ae4 SW
        S.mem[(S.R20 + (104))] = S.R15
        -- 0x00022ae8 JAL
        S.R1 = 0x22aec
        S.pc = 0x3c1a4
        return
end
EsoDoom.AotBlockInsnCounts[0x22acc] = 8

EsoDoom.AotBlocks[0x22aec] = function(S)
        -- 0x00022aec LW
        S.R15 = S.mem[(S.R20 + (120))] or 0
        -- 0x00022af0 SW
        S.mem[(S.R20 + (32))] = S.R10
        -- 0x00022af4 LW
        S.R15 = S.mem[(S.R15 + (104))] or 0
        -- 0x00022af8 SLLI
        S.R14 = BitAnd((S.R15 * 8192), 0xFFFFFFFF)
        -- 0x00022afc BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x22ba0 else S.pc = 0x22b00 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x22aec] = 5

EsoDoom.AotBlocks[0x22af8] = function(S)
        -- 0x00022af8 SLLI
        S.R14 = BitAnd((S.R15 * 8192), 0xFFFFFFFF)
        -- 0x00022afc BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x22ba0 else S.pc = 0x22b00 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x22af8] = 2

EsoDoom.AotBlocks[0x22b00] = function(S)
        -- 0x00022b00 SW
        S.mem[(S.R20 + (120))] = S.R8
        -- 0x00022b04 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00022b08 ADDI
        S.R11 = BitAnd((S.R0 + (266)), 0xFFFFFFFF)
        -- 0x00022b0c JAL
        S.R1 = 0x22b10
        S.pc = 0x29c90
        return
end
EsoDoom.AotBlockInsnCounts[0x22b00] = 4

EsoDoom.AotBlocks[0x22b10] = function(S)
        -- 0x00022b10 LW
        S.R10 = S.mem[(S.R3 + (-452))] or 0
        -- 0x00022b14 LW
        S.R8 = S.mem[(S.R10 + (92))] or 0
        -- 0x00022b18 LW
        S.R11 = S.mem[(S.R8 + (88))] or 0
        -- 0x00022b1c JAL
        S.R1 = 0x22b20
        S.pc = 0x29c90
        return
end
EsoDoom.AotBlockInsnCounts[0x22b10] = 4

EsoDoom.AotBlocks[0x22b20] = function(S)
        -- 0x00022b20 LW
        S.R15 = S.mem[(S.R3 + (-452))] or 0
        -- 0x00022b24 LW
        S.R12 = S.mem[(S.R8 + (84))] or 0
        -- 0x00022b28 LW
        S.R13 = S.mem[(S.R8 + (8))] or 0
        -- 0x00022b2c LW
        S.R14 = S.mem[(S.R15 + (68))] or 0
        -- 0x00022b30 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00022b34 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00022b38 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00022b3c SW
        S.mem[(S.R15 + (104))] = S.R12
        -- 0x00022b40 SW
        S.mem[(S.R15 + (108))] = S.R13
        -- 0x00022b44 SW
        S.mem[(S.R15 + (68))] = S.R14
        -- 0x00022b48 SW
        S.mem[(S.R15 + (120))] = S.R0
        -- 0x00022b4c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00022b50 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00022b54 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00022b58 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x00022b5c LW
        S.R22 = S.mem[(S.R2 + (0))] or 0
        -- 0x00022b60 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00022b64 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00022b68 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22b20] = 19

EsoDoom.AotBlocks[0x22b6c] = function(S)
        -- 0x00022b6c ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x00022b70 BGE
        do local a = S.R21; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x22a94 else S.pc = 0x22b74 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x22b6c] = 2

EsoDoom.AotBlocks[0x22b74] = function(S)
        -- 0x00022b74 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00022b78 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00022b7c LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00022b80 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00022b84 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x00022b88 LW
        S.R22 = S.mem[(S.R2 + (0))] or 0
        -- 0x00022b8c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00022b90 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00022b94 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00022b98 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00022b9c JAL
        S.pc = 0x21580
        return
end
EsoDoom.AotBlockInsnCounts[0x22b74] = 11

EsoDoom.AotBlocks[0x22b8c] = function(S)
        -- 0x00022b8c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00022b90 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00022b94 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00022b98 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00022b9c JAL
        S.pc = 0x21580
        return
end
EsoDoom.AotBlockInsnCounts[0x22b8c] = 5

EsoDoom.AotBlocks[0x22ba0] = function(S)
        -- 0x00022ba0 JAL
        S.R1 = 0x22ba4
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x22ba0] = 1

EsoDoom.AotBlocks[0x22ba4] = function(S)
        -- 0x00022ba4 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00022ba8 JAL
        S.R1 = 0x22bac
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x22ba4] = 2

EsoDoom.AotBlocks[0x22bac] = function(S)
        -- 0x00022bac LW
        S.R14 = S.mem[(S.R20 + (32))] or 0
        -- 0x00022bb0 SUB
        S.R15 = BitAnd((S.R18 - S.R10), 0xFFFFFFFF)
        -- 0x00022bb4 SLLI
        S.R15 = BitAnd((S.R15 * 2097152), 0xFFFFFFFF)
        -- 0x00022bb8 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00022bbc SW
        S.mem[(S.R20 + (32))] = S.R14
        -- 0x00022bc0 JAL
        S.pc = 0x22b00
        return
end
EsoDoom.AotBlockInsnCounts[0x22bac] = 6

EsoDoom.AotBlocks[0x22bc4] = function(S)
        -- 0x00022bc4 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00022bc8 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x00022bcc JAL
        S.pc = 0x22b8c
        return
end
EsoDoom.AotBlockInsnCounts[0x22bc4] = 3

EsoDoom.AotBlocks[0x22bd0] = function(S)
        -- 0x00022bd0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22bd0] = 1

EsoDoom.AotBlocks[0x22bd4] = function(S)
        -- 0x00022bd4 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00022bd8 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00022bdc LW
        S.R9 = S.mem[(S.R10 + (152))] or 0
        -- 0x00022be0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00022be4 BEQ
        if S.R9 == S.R0 then S.pc = 0x22c08 else S.pc = 0x22be8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22bd4] = 5

EsoDoom.AotBlocks[0x22be8] = function(S)
        -- 0x00022be8 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00022bec ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00022bf0 LW
        S.R10 = S.mem[(S.R10 + (120))] or 0
        -- 0x00022bf4 JAL
        S.R1 = 0x22bf8
        S.pc = 0x2b408
        return
end
EsoDoom.AotBlockInsnCounts[0x22be8] = 4

EsoDoom.AotBlocks[0x22bf8] = function(S)
        -- 0x00022bf8 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00022bfc JAL
        S.R1 = 0x22c00
        S.pc = 0x3560c
        return
end
EsoDoom.AotBlockInsnCounts[0x22bf8] = 2

EsoDoom.AotBlocks[0x22c00] = function(S)
        -- 0x00022c00 BNE
        if S.R10 ~= S.R0 then S.pc = 0x22c18 else S.pc = 0x22c04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22c00] = 1

EsoDoom.AotBlocks[0x22c04] = function(S)
        -- 0x00022c04 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00022c08 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00022c0c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00022c10 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00022c14 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22c04] = 5

EsoDoom.AotBlocks[0x22c08] = function(S)
        -- 0x00022c08 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00022c0c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00022c10 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00022c14 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22c08] = 4

EsoDoom.AotBlocks[0x22c18] = function(S)
        -- 0x00022c18 LW
        S.R15 = S.mem[(S.R9 + (32))] or 0
        -- 0x00022c1c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00022c20 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 19), 0xFFFFFFFF)
        -- 0x00022c24 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00022c28 JAL
        S.R1 = 0x22c2c
        S.pc = 0x28aa8
        return
end
EsoDoom.AotBlockInsnCounts[0x22c18] = 5

EsoDoom.AotBlocks[0x22c2c] = function(S)
        -- 0x00022c2c LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00022c30 LW
        S.R14 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x00022c34 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00022c38 LW
        S.R13 = S.mem[(S.R9 + (12))] or 0
        -- 0x00022c3c ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00022c40 LW
        S.R11 = S.mem[(S.R14 + (0))] or 0
        -- 0x00022c44 LUI
        S.R10 = 0x180000
        -- 0x00022c48 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00022c4c SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00022c50 JAL
        S.R1 = 0x22c54
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x22c2c] = 10

EsoDoom.AotBlocks[0x22c54] = function(S)
        -- 0x00022c54 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00022c58 LUI
        S.R14 = 0x6e000
        -- 0x00022c5c LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00022c60 ADDI
        S.R14 = BitAnd((S.R14 + (-1044)), 0xFFFFFFFF)
        -- 0x00022c64 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00022c68 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00022c6c LW
        S.R15 = S.mem[(S.R9 + (16))] or 0
        -- 0x00022c70 ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x00022c74 SW
        S.mem[(S.R8 + (12))] = S.R13
        -- 0x00022c78 LUI
        S.R10 = 0x180000
        -- 0x00022c7c SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00022c80 JAL
        S.R1 = 0x22c84
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x22c54] = 12

EsoDoom.AotBlocks[0x22c84] = function(S)
        -- 0x00022c84 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00022c88 LW
        S.R14 = S.mem[(S.R9 + (20))] or 0
        -- 0x00022c8c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00022c90 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00022c94 SW
        S.mem[(S.R8 + (16))] = S.R15
        -- 0x00022c98 SW
        S.mem[(S.R8 + (20))] = S.R14
        -- 0x00022c9c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00022ca0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00022ca4 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00022ca8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00022cac JAL
        S.pc = 0x28b60
        return
end
EsoDoom.AotBlockInsnCounts[0x22c84] = 11

EsoDoom.AotBlocks[0x22cb0] = function(S)
        -- 0x00022cb0 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00022cb4 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00022cb8 LW
        S.R9 = S.mem[(S.R10 + (152))] or 0
        -- 0x00022cbc SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00022cc0 BEQ
        if S.R9 == S.R0 then S.pc = 0x22ce4 else S.pc = 0x22cc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22cb0] = 5

EsoDoom.AotBlocks[0x22cc4] = function(S)
        -- 0x00022cc4 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00022cc8 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00022ccc LW
        S.R10 = S.mem[(S.R10 + (120))] or 0
        -- 0x00022cd0 JAL
        S.R1 = 0x22cd4
        S.pc = 0x2b408
        return
end
EsoDoom.AotBlockInsnCounts[0x22cc4] = 4

EsoDoom.AotBlocks[0x22cd4] = function(S)
        -- 0x00022cd4 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00022cd8 JAL
        S.R1 = 0x22cdc
        S.pc = 0x3560c
        return
end
EsoDoom.AotBlockInsnCounts[0x22cd4] = 2

EsoDoom.AotBlocks[0x22cdc] = function(S)
        -- 0x00022cdc BNE
        if S.R10 ~= S.R0 then S.pc = 0x22cf4 else S.pc = 0x22ce0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22cdc] = 1

EsoDoom.AotBlocks[0x22ce0] = function(S)
        -- 0x00022ce0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00022ce4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00022ce8 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00022cec ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00022cf0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22ce0] = 5

EsoDoom.AotBlocks[0x22ce4] = function(S)
        -- 0x00022ce4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00022ce8 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00022cec ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00022cf0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22ce4] = 4

EsoDoom.AotBlocks[0x22cf4] = function(S)
        -- 0x00022cf4 LW
        S.R15 = S.mem[(S.R9 + (32))] or 0
        -- 0x00022cf8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00022cfc SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 19), 0xFFFFFFFF)
        -- 0x00022d00 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00022d04 JAL
        S.R1 = 0x22d08
        S.pc = 0x28aa8
        return
end
EsoDoom.AotBlockInsnCounts[0x22cf4] = 5

EsoDoom.AotBlocks[0x22d08] = function(S)
        -- 0x00022d08 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00022d0c LW
        S.R14 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x00022d10 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00022d14 LW
        S.R13 = S.mem[(S.R9 + (12))] or 0
        -- 0x00022d18 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00022d1c LW
        S.R11 = S.mem[(S.R14 + (0))] or 0
        -- 0x00022d20 LUI
        S.R10 = 0x180000
        -- 0x00022d24 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00022d28 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00022d2c JAL
        S.R1 = 0x22d30
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x22d08] = 10

EsoDoom.AotBlocks[0x22d30] = function(S)
        -- 0x00022d30 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00022d34 LUI
        S.R14 = 0x6e000
        -- 0x00022d38 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00022d3c ADDI
        S.R14 = BitAnd((S.R14 + (-1044)), 0xFFFFFFFF)
        -- 0x00022d40 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00022d44 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00022d48 LW
        S.R15 = S.mem[(S.R9 + (16))] or 0
        -- 0x00022d4c ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x00022d50 SW
        S.mem[(S.R8 + (12))] = S.R13
        -- 0x00022d54 LUI
        S.R10 = 0x180000
        -- 0x00022d58 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00022d5c JAL
        S.R1 = 0x22d60
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x22d30] = 12

EsoDoom.AotBlocks[0x22d60] = function(S)
        -- 0x00022d60 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00022d64 LW
        S.R14 = S.mem[(S.R9 + (20))] or 0
        -- 0x00022d68 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00022d6c ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00022d70 SW
        S.mem[(S.R8 + (16))] = S.R15
        -- 0x00022d74 SW
        S.mem[(S.R8 + (20))] = S.R14
        -- 0x00022d78 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00022d7c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00022d80 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00022d84 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00022d88 JAL
        S.pc = 0x28b60
        return
end
EsoDoom.AotBlockInsnCounts[0x22d60] = 11

EsoDoom.AotBlocks[0x22d8c] = function(S)
        -- 0x00022d8c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00022d90 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00022d94 LW
        S.R9 = S.mem[(S.R10 + (152))] or 0
        -- 0x00022d98 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00022d9c BEQ
        if S.R9 == S.R0 then S.pc = 0x22dc0 else S.pc = 0x22da0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22d8c] = 5

EsoDoom.AotBlocks[0x22da0] = function(S)
        -- 0x00022da0 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00022da4 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00022da8 LW
        S.R10 = S.mem[(S.R10 + (120))] or 0
        -- 0x00022dac JAL
        S.R1 = 0x22db0
        S.pc = 0x2b408
        return
end
EsoDoom.AotBlockInsnCounts[0x22da0] = 4

EsoDoom.AotBlocks[0x22db0] = function(S)
        -- 0x00022db0 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00022db4 JAL
        S.R1 = 0x22db8
        S.pc = 0x3560c
        return
end
EsoDoom.AotBlockInsnCounts[0x22db0] = 2

EsoDoom.AotBlocks[0x22db8] = function(S)
        -- 0x00022db8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x22dd0 else S.pc = 0x22dbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x22db8] = 1

EsoDoom.AotBlocks[0x22dbc] = function(S)
        -- 0x00022dbc LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00022dc0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00022dc4 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00022dc8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00022dcc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22dbc] = 5

EsoDoom.AotBlocks[0x22dc0] = function(S)
        -- 0x00022dc0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00022dc4 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00022dc8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00022dcc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22dc0] = 4

EsoDoom.AotBlocks[0x22dd0] = function(S)
        -- 0x00022dd0 LW
        S.R15 = S.mem[(S.R9 + (32))] or 0
        -- 0x00022dd4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00022dd8 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 19), 0xFFFFFFFF)
        -- 0x00022ddc SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00022de0 JAL
        S.R1 = 0x22de4
        S.pc = 0x28aa8
        return
end
EsoDoom.AotBlockInsnCounts[0x22dd0] = 5

EsoDoom.AotBlocks[0x22de4] = function(S)
        -- 0x00022de4 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00022de8 LW
        S.R14 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x00022dec SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00022df0 LW
        S.R13 = S.mem[(S.R9 + (12))] or 0
        -- 0x00022df4 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00022df8 LW
        S.R11 = S.mem[(S.R14 + (0))] or 0
        -- 0x00022dfc LUI
        S.R10 = 0x180000
        -- 0x00022e00 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00022e04 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00022e08 JAL
        S.R1 = 0x22e0c
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x22de4] = 10

EsoDoom.AotBlocks[0x22e0c] = function(S)
        -- 0x00022e0c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00022e10 LUI
        S.R14 = 0x6e000
        -- 0x00022e14 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00022e18 ADDI
        S.R14 = BitAnd((S.R14 + (-1044)), 0xFFFFFFFF)
        -- 0x00022e1c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00022e20 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00022e24 LW
        S.R15 = S.mem[(S.R9 + (16))] or 0
        -- 0x00022e28 ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x00022e2c SW
        S.mem[(S.R8 + (12))] = S.R13
        -- 0x00022e30 LUI
        S.R10 = 0x180000
        -- 0x00022e34 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00022e38 JAL
        S.R1 = 0x22e3c
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x22e0c] = 12

EsoDoom.AotBlocks[0x22e3c] = function(S)
        -- 0x00022e3c LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00022e40 LW
        S.R14 = S.mem[(S.R9 + (20))] or 0
        -- 0x00022e44 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00022e48 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00022e4c SW
        S.mem[(S.R8 + (16))] = S.R15
        -- 0x00022e50 SW
        S.mem[(S.R8 + (20))] = S.R14
        -- 0x00022e54 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00022e58 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00022e5c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00022e60 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00022e64 JAL
        S.pc = 0x28b60
        return
end
EsoDoom.AotBlockInsnCounts[0x22e3c] = 11

EsoDoom.AotBlocks[0x22e58] = function(S)
        -- 0x00022e58 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00022e5c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00022e60 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00022e64 JAL
        S.pc = 0x28b60
        return
end
EsoDoom.AotBlockInsnCounts[0x22e58] = 4

EsoDoom.AotBlocks[0x22e68] = function(S)
        -- 0x00022e68 LW
        S.R15 = S.mem[(S.R10 + (120))] or 0
        -- 0x00022e6c BEQ
        if S.R15 == S.R0 then S.pc = 0x22ee8 else S.pc = 0x22e70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22e68] = 2

EsoDoom.AotBlocks[0x22e70] = function(S)
        -- 0x00022e70 LW
        S.R14 = S.mem[(S.R10 + (104))] or 0
        -- 0x00022e74 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00022e78 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00022e7c LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x00022e80 LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x00022e84 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00022e88 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00022e8c LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x00022e90 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xffffffdf)
        -- 0x00022e94 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00022e98 SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x00022e9c JAL
        S.R1 = 0x22ea0
        S.pc = 0x3c1a4
        return
end
EsoDoom.AotBlockInsnCounts[0x22e70] = 12

EsoDoom.AotBlocks[0x22ea0] = function(S)
        -- 0x00022ea0 LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x00022ea4 SW
        S.mem[(S.R8 + (32))] = S.R10
        -- 0x00022ea8 LW
        S.R14 = S.mem[(S.R15 + (104))] or 0
        -- 0x00022eac SLLI
        S.R13 = BitAnd((S.R14 * 8192), 0xFFFFFFFF)
        -- 0x00022eb0 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x22eec else S.pc = 0x22eb4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x22ea0] = 5

EsoDoom.AotBlocks[0x22eb4] = function(S)
        -- 0x00022eb4 LW
        S.R11 = S.mem[(S.R15 + (12))] or 0
        -- 0x00022eb8 LW
        S.R12 = S.mem[(S.R15 + (20))] or 0
        -- 0x00022ebc ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00022ec0 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00022ec4 JAL
        S.R1 = 0x22ec8
        S.pc = 0x29a38
        return
end
EsoDoom.AotBlockInsnCounts[0x22eb4] = 5

EsoDoom.AotBlocks[0x22ec8] = function(S)
        -- 0x00022ec8 SW
        S.mem[(S.R8 + (152))] = S.R10
        -- 0x00022ecc SW
        S.mem[(S.R10 + (120))] = S.R8
        -- 0x00022ed0 LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x00022ed4 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00022ed8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00022edc SW
        S.mem[(S.R10 + (152))] = S.R15
        -- 0x00022ee0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00022ee4 JAL
        S.pc = 0x22d8c
        return
end
EsoDoom.AotBlockInsnCounts[0x22ec8] = 8

EsoDoom.AotBlocks[0x22ee8] = function(S)
        -- 0x00022ee8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22ee8] = 1

EsoDoom.AotBlocks[0x22eec] = function(S)
        -- 0x00022eec SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x00022ef0 JAL
        S.R1 = 0x22ef4
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x22eec] = 2

EsoDoom.AotBlocks[0x22ef4] = function(S)
        -- 0x00022ef4 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00022ef8 JAL
        S.R1 = 0x22efc
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x22ef4] = 2

EsoDoom.AotBlocks[0x22efc] = function(S)
        -- 0x00022efc LW
        S.R14 = S.mem[(S.R8 + (32))] or 0
        -- 0x00022f00 SUB
        S.R10 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x00022f04 SLLI
        S.R10 = BitAnd((S.R10 * 2097152), 0xFFFFFFFF)
        -- 0x00022f08 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x00022f0c LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x00022f10 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00022f14 SW
        S.mem[(S.R8 + (32))] = S.R14
        -- 0x00022f18 JAL
        S.pc = 0x22eb4
        return
end
EsoDoom.AotBlockInsnCounts[0x22efc] = 8

EsoDoom.AotBlocks[0x22f1c] = function(S)
        -- 0x00022f1c LW
        S.R15 = S.mem[(S.R10 + (120))] or 0
        -- 0x00022f20 BEQ
        if S.R15 == S.R0 then S.pc = 0x23050 else S.pc = 0x22f24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22f1c] = 2

EsoDoom.AotBlocks[0x22f24] = function(S)
        -- 0x00022f24 LW
        S.R14 = S.mem[(S.R10 + (104))] or 0
        -- 0x00022f28 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00022f2c LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x00022f30 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00022f34 LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x00022f38 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00022f3c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00022f40 LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x00022f44 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xffffffdf)
        -- 0x00022f48 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00022f4c SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x00022f50 JAL
        S.R1 = 0x22f54
        S.pc = 0x3c1a4
        return
end
EsoDoom.AotBlockInsnCounts[0x22f24] = 12

EsoDoom.AotBlocks[0x22f54] = function(S)
        -- 0x00022f54 LW
        S.R11 = S.mem[(S.R8 + (120))] or 0
        -- 0x00022f58 SW
        S.mem[(S.R8 + (32))] = S.R10
        -- 0x00022f5c LW
        S.R15 = S.mem[(S.R11 + (104))] or 0
        -- 0x00022f60 SLLI
        S.R14 = BitAnd((S.R15 * 8192), 0xFFFFFFFF)
        -- 0x00022f64 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x23054 else S.pc = 0x22f68 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x22f54] = 5

EsoDoom.AotBlocks[0x22f68] = function(S)
        -- 0x00022f68 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00022f6c JAL
        S.R1 = 0x22f70
        S.pc = 0x3560c
        return
end
EsoDoom.AotBlockInsnCounts[0x22f68] = 2

EsoDoom.AotBlocks[0x22f70] = function(S)
        -- 0x00022f70 BNE
        if S.R10 ~= S.R0 then S.pc = 0x22f84 else S.pc = 0x22f74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22f70] = 1

EsoDoom.AotBlocks[0x22f74] = function(S)
        -- 0x00022f74 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00022f78 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00022f7c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00022f80 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22f74] = 4

EsoDoom.AotBlocks[0x22f84] = function(S)
        -- 0x00022f84 LW
        S.R10 = S.mem[(S.R8 + (120))] or 0
        -- 0x00022f88 ADDI
        S.R13 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x00022f8c ADDI
        S.R12 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00022f90 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00022f94 JAL
        S.R1 = 0x22f98
        S.pc = 0x260b0
        return
end
EsoDoom.AotBlockInsnCounts[0x22f84] = 5

EsoDoom.AotBlocks[0x22f98] = function(S)
        -- 0x00022f98 LW
        S.R14 = S.mem[(S.R8 + (120))] or 0
        -- 0x00022f9c LUI
        S.R15 = 0x3e80000
        -- 0x00022fa0 LW
        S.R13 = S.mem[(S.R8 + (152))] or 0
        -- 0x00022fa4 LW
        S.R12 = S.mem[(S.R14 + (92))] or 0
        -- 0x00022fa8 LW
        S.R12 = S.mem[(S.R12 + (72))] or 0
        -- 0x00022fac DIV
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
        -- 0x00022fb0 SW
        S.mem[(S.R14 + (80))] = S.R15
        -- 0x00022fb4 BEQ
        if S.R13 == S.R0 then S.pc = 0x22f74 else S.pc = 0x22fb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x22f98] = 8

EsoDoom.AotBlocks[0x22fb8] = function(S)
        -- 0x00022fb8 LW
        S.R15 = S.mem[(S.R8 + (32))] or 0
        -- 0x00022fbc LW
        S.R12 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x00022fc0 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 19), 0xFFFFFFFF)
        -- 0x00022fc4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00022fc8 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00022fcc LW
        S.R11 = S.mem[(S.R12 + (0))] or 0
        -- 0x00022fd0 LW
        S.R12 = S.mem[(S.R14 + (12))] or 0
        -- 0x00022fd4 LUI
        S.R10 = 0x180000
        -- 0x00022fd8 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00022fdc SW
        S.mem[(S.R2 + (4))] = S.R12
        -- 0x00022fe0 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00022fe4 JAL
        S.R1 = 0x22fe8
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x22fb8] = 12

EsoDoom.AotBlocks[0x22fe8] = function(S)
        -- 0x00022fe8 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00022fec LUI
        S.R14 = 0x6e000
        -- 0x00022ff0 ADDI
        S.R14 = BitAnd((S.R14 + (-1044)), 0xFFFFFFFF)
        -- 0x00022ff4 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00022ff8 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00022ffc LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x00023000 LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x00023004 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00023008 LW
        S.R15 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002300c SUB
        S.R12 = BitAnd((S.R12 - S.R10), 0xFFFFFFFF)
        -- 0x00023010 SW
        S.mem[(S.R13 + (12))] = S.R12
        -- 0x00023014 LUI
        S.R10 = 0x180000
        -- 0x00023018 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x0002301c SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x00023020 JAL
        S.R1 = 0x23024
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x22fe8] = 15

EsoDoom.AotBlocks[0x23024] = function(S)
        -- 0x00023024 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x00023028 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002302c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00023030 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00023034 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00023038 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0002303c SW
        S.mem[(S.R13 + (16))] = S.R15
        -- 0x00023040 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00023044 ADDI
        S.R12 = BitAnd((S.R0 + (70)), 0xFFFFFFFF)
        -- 0x00023048 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002304c JAL
        S.pc = 0x284a4
        return
end
EsoDoom.AotBlockInsnCounts[0x23024] = 11

EsoDoom.AotBlocks[0x23050] = function(S)
        -- 0x00023050 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23050] = 1

EsoDoom.AotBlocks[0x23054] = function(S)
        -- 0x00023054 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00023058 JAL
        S.R1 = 0x2305c
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x23054] = 2

EsoDoom.AotBlocks[0x2305c] = function(S)
        -- 0x0002305c ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00023060 JAL
        S.R1 = 0x23064
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2305c] = 2

EsoDoom.AotBlocks[0x23064] = function(S)
        -- 0x00023064 LW
        S.R15 = S.mem[(S.R8 + (32))] or 0
        -- 0x00023068 SUB
        S.R10 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x0002306c SLLI
        S.R10 = BitAnd((S.R10 * 2097152), 0xFFFFFFFF)
        -- 0x00023070 LW
        S.R11 = S.mem[(S.R8 + (120))] or 0
        -- 0x00023074 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00023078 SW
        S.mem[(S.R8 + (32))] = S.R15
        -- 0x0002307c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00023080 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00023084 JAL
        S.R1 = 0x23088
        S.pc = 0x3560c
        return
end
EsoDoom.AotBlockInsnCounts[0x23064] = 9

EsoDoom.AotBlocks[0x23088] = function(S)
        -- 0x00023088 BEQ
        if S.R10 == S.R0 then S.pc = 0x22f74 else S.pc = 0x2308c end
        return
end
EsoDoom.AotBlockInsnCounts[0x23088] = 1

EsoDoom.AotBlocks[0x2308c] = function(S)
        -- 0x0002308c JAL
        S.pc = 0x22f84
        return
end
EsoDoom.AotBlockInsnCounts[0x2308c] = 1

EsoDoom.AotBlocks[0x23090] = function(S)
        -- 0x00023090 LW
        S.R15 = S.mem[(S.R10 + (120))] or 0
        -- 0x00023094 BEQ
        if S.R15 == S.R0 then S.pc = 0x23124 else S.pc = 0x23098 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23090] = 2

EsoDoom.AotBlocks[0x23098] = function(S)
        -- 0x00023098 LW
        S.R14 = S.mem[(S.R10 + (104))] or 0
        -- 0x0002309c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000230a0 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x000230a4 LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x000230a8 LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x000230ac SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x000230b0 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000230b4 LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x000230b8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xffffffdf)
        -- 0x000230bc SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000230c0 SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x000230c4 JAL
        S.R1 = 0x230c8
        S.pc = 0x3c1a4
        return
end
EsoDoom.AotBlockInsnCounts[0x23098] = 12

EsoDoom.AotBlocks[0x230c8] = function(S)
        -- 0x000230c8 LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x000230cc SW
        S.mem[(S.R8 + (32))] = S.R10
        -- 0x000230d0 LW
        S.R15 = S.mem[(S.R15 + (104))] or 0
        -- 0x000230d4 SLLI
        S.R14 = BitAnd((S.R15 * 8192), 0xFFFFFFFF)
        -- 0x000230d8 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x230ec else S.pc = 0x230dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x230c8] = 5

EsoDoom.AotBlocks[0x230dc] = function(S)
        -- 0x000230dc LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000230e0 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000230e4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000230e8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x230dc] = 4

EsoDoom.AotBlocks[0x230ec] = function(S)
        -- 0x000230ec SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x000230f0 JAL
        S.R1 = 0x230f4
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x230ec] = 2

EsoDoom.AotBlocks[0x230f4] = function(S)
        -- 0x000230f4 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000230f8 JAL
        S.R1 = 0x230fc
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x230f4] = 2

EsoDoom.AotBlocks[0x230fc] = function(S)
        -- 0x000230fc LW
        S.R15 = S.mem[(S.R8 + (32))] or 0
        -- 0x00023100 SUB
        S.R10 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x00023104 SLLI
        S.R10 = BitAnd((S.R10 * 2097152), 0xFFFFFFFF)
        -- 0x00023108 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0002310c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00023110 SW
        S.mem[(S.R8 + (32))] = S.R15
        -- 0x00023114 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00023118 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0002311c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00023120 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x230fc] = 10

EsoDoom.AotBlocks[0x23124] = function(S)
        -- 0x00023124 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23124] = 1

EsoDoom.AotBlocks[0x23128] = function(S)
        -- 0x00023128 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0002312c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00023130 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00023134 LW
        S.R10 = S.mem[(S.R10 + (120))] or 0
        -- 0x00023138 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0002313c SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00023140 BEQ
        if S.R10 == S.R0 then S.pc = 0x23240 else S.pc = 0x23144 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23128] = 7

EsoDoom.AotBlocks[0x23144] = function(S)
        -- 0x00023144 LW
        S.R15 = S.mem[(S.R8 + (104))] or 0
        -- 0x00023148 LW
        S.R13 = S.mem[(S.R10 + (16))] or 0
        -- 0x0002314c LW
        S.R12 = S.mem[(S.R10 + (12))] or 0
        -- 0x00023150 LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x00023154 LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x00023158 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xffffffdf)
        -- 0x0002315c SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x00023160 JAL
        S.R1 = 0x23164
        S.pc = 0x3c1a4
        return
end
EsoDoom.AotBlockInsnCounts[0x23144] = 8

EsoDoom.AotBlocks[0x23164] = function(S)
        -- 0x00023164 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00023168 LW
        S.R10 = S.mem[(S.R8 + (120))] or 0
        -- 0x0002316c SW
        S.mem[(S.R8 + (32))] = S.R15
        -- 0x00023170 LW
        S.R14 = S.mem[(S.R10 + (104))] or 0
        -- 0x00023174 SLLI
        S.R13 = BitAnd((S.R14 * 8192), 0xFFFFFFFF)
        -- 0x00023178 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2321c else S.pc = 0x2317c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x23164] = 6

EsoDoom.AotBlocks[0x2317c] = function(S)
        -- 0x0002317c LUI
        S.R9 = 0x8000000
        -- 0x00023180 ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x00023184 SW
        S.mem[(S.R8 + (32))] = S.R15
        -- 0x00023188 JAL
        S.R1 = 0x2318c
        S.pc = 0x2b408
        return
end
EsoDoom.AotBlockInsnCounts[0x2317c] = 4

EsoDoom.AotBlocks[0x2318c] = function(S)
        -- 0x0002318c ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00023190 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00023194 ADDI
        S.R12 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00023198 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002319c JAL
        S.R1 = 0x231a0
        S.pc = 0x2b42c
        return
end
EsoDoom.AotBlockInsnCounts[0x2318c] = 5

EsoDoom.AotBlocks[0x231a0] = function(S)
        -- 0x000231a0 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x000231a4 ADDI
        S.R12 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000231a8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000231ac JAL
        S.R1 = 0x231b0
        S.pc = 0x2b42c
        return
end
EsoDoom.AotBlockInsnCounts[0x231a0] = 4

EsoDoom.AotBlocks[0x231b0] = function(S)
        -- 0x000231b0 LW
        S.R15 = S.mem[(S.R10 + (32))] or 0
        -- 0x000231b4 LW
        S.R14 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x000231b8 ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x000231bc LW
        S.R13 = S.mem[(S.R10 + (92))] or 0
        -- 0x000231c0 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R15, 19), 0xFFFFFFFF)
        -- 0x000231c4 SLLI
        S.R9 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x000231c8 SW
        S.mem[(S.R10 + (32))] = S.R15
        -- 0x000231cc ADD
        S.R15 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x000231d0 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000231d4 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x000231d8 LW
        S.R10 = S.mem[(S.R13 + (60))] or 0
        -- 0x000231dc JAL
        S.R1 = 0x231e0
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x231b0] = 12

EsoDoom.AotBlocks[0x231c0] = function(S)
        -- 0x000231c0 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R15, 19), 0xFFFFFFFF)
        -- 0x000231c4 SLLI
        S.R9 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x000231c8 SW
        S.mem[(S.R10 + (32))] = S.R15
        -- 0x000231cc ADD
        S.R15 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x000231d0 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000231d4 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x000231d8 LW
        S.R10 = S.mem[(S.R13 + (60))] or 0
        -- 0x000231dc JAL
        S.R1 = 0x231e0
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x231c0] = 8

EsoDoom.AotBlocks[0x231e0] = function(S)
        -- 0x000231e0 LW
        S.R13 = S.mem[(S.R8 + (92))] or 0
        -- 0x000231e4 LUI
        S.R15 = 0x6e000
        -- 0x000231e8 ADDI
        S.R15 = BitAnd((S.R15 + (-1044)), 0xFFFFFFFF)
        -- 0x000231ec ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x000231f0 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000231f4 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x000231f8 LW
        S.R10 = S.mem[(S.R13 + (60))] or 0
        -- 0x000231fc SW
        S.mem[(S.R8 + (72))] = S.R14
        -- 0x00023200 JAL
        S.R1 = 0x23204
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x231e0] = 9

EsoDoom.AotBlocks[0x23204] = function(S)
        -- 0x00023204 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00023208 SW
        S.mem[(S.R8 + (76))] = S.R10
        -- 0x0002320c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00023210 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00023214 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00023218 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23204] = 6

EsoDoom.AotBlocks[0x2321c] = function(S)
        -- 0x0002321c JAL
        S.R1 = 0x23220
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2321c] = 1

EsoDoom.AotBlocks[0x23220] = function(S)
        -- 0x00023220 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00023224 JAL
        S.R1 = 0x23228
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x23220] = 2

EsoDoom.AotBlocks[0x23228] = function(S)
        -- 0x00023228 LW
        S.R14 = S.mem[(S.R8 + (32))] or 0
        -- 0x0002322c SUB
        S.R15 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x00023230 SLLI
        S.R15 = BitAnd((S.R15 * 2097152), 0xFFFFFFFF)
        -- 0x00023234 LW
        S.R10 = S.mem[(S.R8 + (120))] or 0
        -- 0x00023238 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002323c JAL
        S.pc = 0x2317c
        return
end
EsoDoom.AotBlockInsnCounts[0x23228] = 6

EsoDoom.AotBlocks[0x23240] = function(S)
        -- 0x00023240 LW
        S.R15 = S.mem[(S.R8 + (32))] or 0
        -- 0x00023244 JAL
        S.pc = 0x2317c
        return
end
EsoDoom.AotBlockInsnCounts[0x23240] = 2

EsoDoom.AotBlocks[0x23248] = function(S)
        -- 0x00023248 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0002324c SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00023250 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00023254 LW
        S.R10 = S.mem[(S.R10 + (120))] or 0
        -- 0x00023258 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0002325c SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x00023260 BEQ
        if S.R10 == S.R0 then S.pc = 0x23364 else S.pc = 0x23264 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23248] = 7

EsoDoom.AotBlocks[0x23264] = function(S)
        -- 0x00023264 LW
        S.R15 = S.mem[(S.R8 + (104))] or 0
        -- 0x00023268 LW
        S.R13 = S.mem[(S.R10 + (16))] or 0
        -- 0x0002326c LW
        S.R12 = S.mem[(S.R10 + (12))] or 0
        -- 0x00023270 LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x00023274 LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x00023278 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xffffffdf)
        -- 0x0002327c SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x00023280 JAL
        S.R1 = 0x23284
        S.pc = 0x3c1a4
        return
end
EsoDoom.AotBlockInsnCounts[0x23264] = 8

EsoDoom.AotBlocks[0x23284] = function(S)
        -- 0x00023284 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00023288 LW
        S.R10 = S.mem[(S.R8 + (120))] or 0
        -- 0x0002328c SW
        S.mem[(S.R8 + (32))] = S.R15
        -- 0x00023290 LW
        S.R14 = S.mem[(S.R10 + (104))] or 0
        -- 0x00023294 SLLI
        S.R13 = BitAnd((S.R14 * 8192), 0xFFFFFFFF)
        -- 0x00023298 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x23340 else S.pc = 0x2329c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x23284] = 6

EsoDoom.AotBlocks[0x2329c] = function(S)
        -- 0x0002329c LUI
        S.R14 = 0xf8000000
        -- 0x000232a0 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000232a4 SW
        S.mem[(S.R8 + (32))] = S.R15
        -- 0x000232a8 JAL
        S.R1 = 0x232ac
        S.pc = 0x2b408
        return
end
EsoDoom.AotBlockInsnCounts[0x2329c] = 4

EsoDoom.AotBlocks[0x232ac] = function(S)
        -- 0x000232ac ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000232b0 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000232b4 ADDI
        S.R12 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000232b8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000232bc JAL
        S.R1 = 0x232c0
        S.pc = 0x2b42c
        return
end
EsoDoom.AotBlockInsnCounts[0x232ac] = 5

EsoDoom.AotBlocks[0x232c0] = function(S)
        -- 0x000232c0 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000232c4 ADDI
        S.R12 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000232c8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000232cc JAL
        S.R1 = 0x232d0
        S.pc = 0x2b42c
        return
end
EsoDoom.AotBlockInsnCounts[0x232c0] = 4

EsoDoom.AotBlocks[0x232d0] = function(S)
        -- 0x000232d0 LW
        S.R15 = S.mem[(S.R10 + (32))] or 0
        -- 0x000232d4 LUI
        S.R13 = 0xf0000000
        -- 0x000232d8 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000232dc LW
        S.R14 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x000232e0 LW
        S.R13 = S.mem[(S.R10 + (92))] or 0
        -- 0x000232e4 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R15, 19), 0xFFFFFFFF)
        -- 0x000232e8 SLLI
        S.R9 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x000232ec SW
        S.mem[(S.R10 + (32))] = S.R15
        -- 0x000232f0 ADD
        S.R15 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x000232f4 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000232f8 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x000232fc LW
        S.R10 = S.mem[(S.R13 + (60))] or 0
        -- 0x00023300 JAL
        S.R1 = 0x23304
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x232d0] = 13

EsoDoom.AotBlocks[0x23304] = function(S)
        -- 0x00023304 LW
        S.R13 = S.mem[(S.R8 + (92))] or 0
        -- 0x00023308 LUI
        S.R15 = 0x6e000
        -- 0x0002330c ADDI
        S.R15 = BitAnd((S.R15 + (-1044)), 0xFFFFFFFF)
        -- 0x00023310 ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x00023314 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00023318 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002331c LW
        S.R10 = S.mem[(S.R13 + (60))] or 0
        -- 0x00023320 SW
        S.mem[(S.R8 + (72))] = S.R14
        -- 0x00023324 JAL
        S.R1 = 0x23328
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x23304] = 9

EsoDoom.AotBlocks[0x23328] = function(S)
        -- 0x00023328 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002332c SW
        S.mem[(S.R8 + (76))] = S.R10
        -- 0x00023330 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00023334 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00023338 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002333c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23328] = 6

EsoDoom.AotBlocks[0x23340] = function(S)
        -- 0x00023340 JAL
        S.R1 = 0x23344
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x23340] = 1

EsoDoom.AotBlocks[0x23344] = function(S)
        -- 0x00023344 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00023348 JAL
        S.R1 = 0x2334c
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x23344] = 2

EsoDoom.AotBlocks[0x2334c] = function(S)
        -- 0x0002334c LW
        S.R14 = S.mem[(S.R8 + (32))] or 0
        -- 0x00023350 SUB
        S.R15 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x00023354 SLLI
        S.R15 = BitAnd((S.R15 * 2097152), 0xFFFFFFFF)
        -- 0x00023358 LW
        S.R10 = S.mem[(S.R8 + (120))] or 0
        -- 0x0002335c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00023360 JAL
        S.pc = 0x2329c
        return
end
EsoDoom.AotBlockInsnCounts[0x2334c] = 6

EsoDoom.AotBlocks[0x23364] = function(S)
        -- 0x00023364 LW
        S.R15 = S.mem[(S.R8 + (32))] or 0
        -- 0x00023368 JAL
        S.pc = 0x2329c
        return
end
EsoDoom.AotBlockInsnCounts[0x23364] = 2

EsoDoom.AotBlocks[0x2336c] = function(S)
        -- 0x0002336c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00023370 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00023374 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00023378 LW
        S.R10 = S.mem[(S.R10 + (120))] or 0
        -- 0x0002337c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00023380 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00023384 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00023388 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0002338c SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x00023390 SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x00023394 BEQ
        if S.R10 == S.R0 then S.pc = 0x233cc else S.pc = 0x23398 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2336c] = 11

EsoDoom.AotBlocks[0x23398] = function(S)
        -- 0x00023398 LW
        S.R15 = S.mem[(S.R8 + (104))] or 0
        -- 0x0002339c LW
        S.R13 = S.mem[(S.R10 + (16))] or 0
        -- 0x000233a0 LW
        S.R12 = S.mem[(S.R10 + (12))] or 0
        -- 0x000233a4 LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x000233a8 LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x000233ac ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xffffffdf)
        -- 0x000233b0 SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x000233b4 JAL
        S.R1 = 0x233b8
        S.pc = 0x3c1a4
        return
end
EsoDoom.AotBlockInsnCounts[0x23398] = 8

EsoDoom.AotBlocks[0x233b0] = function(S)
        -- 0x000233b0 SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x000233b4 JAL
        S.R1 = 0x233b8
        S.pc = 0x3c1a4
        return
end
EsoDoom.AotBlockInsnCounts[0x233b0] = 2

EsoDoom.AotBlocks[0x233b8] = function(S)
        -- 0x000233b8 SW
        S.mem[(S.R8 + (32))] = S.R10
        -- 0x000233bc LW
        S.R10 = S.mem[(S.R8 + (120))] or 0
        -- 0x000233c0 LW
        S.R15 = S.mem[(S.R10 + (104))] or 0
        -- 0x000233c4 SLLI
        S.R14 = BitAnd((S.R15 * 8192), 0xFFFFFFFF)
        -- 0x000233c8 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x234c4 else S.pc = 0x233cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x233b8] = 5

EsoDoom.AotBlocks[0x233cc] = function(S)
        -- 0x000233cc JAL
        S.R1 = 0x233d0
        S.pc = 0x2b408
        return
end
EsoDoom.AotBlockInsnCounts[0x233cc] = 1

EsoDoom.AotBlocks[0x233d0] = function(S)
        -- 0x000233d0 ADDI
        S.R12 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000233d4 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000233d8 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000233dc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000233e0 JAL
        S.R1 = 0x233e4
        S.pc = 0x2b42c
        return
end
EsoDoom.AotBlockInsnCounts[0x233d0] = 5

EsoDoom.AotBlocks[0x233e4] = function(S)
        -- 0x000233e4 LW
        S.R15 = S.mem[(S.R10 + (32))] or 0
        -- 0x000233e8 LUI
        S.R14 = 0xfc000000
        -- 0x000233ec ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000233f0 LW
        S.R14 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x000233f4 LW
        S.R13 = S.mem[(S.R10 + (92))] or 0
        -- 0x000233f8 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R15, 19), 0xFFFFFFFF)
        -- 0x000233fc SLLI
        S.R19 = BitAnd((S.R19 * 4), 0xFFFFFFFF)
        -- 0x00023400 SW
        S.mem[(S.R10 + (32))] = S.R15
        -- 0x00023404 ADD
        S.R15 = BitAnd((S.R14 + S.R19), 0xFFFFFFFF)
        -- 0x00023408 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002340c LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00023410 LW
        S.R10 = S.mem[(S.R13 + (60))] or 0
        -- 0x00023414 LUI
        S.R9 = 0x6e000
        -- 0x00023418 ADDI
        S.R9 = BitAnd((S.R9 + (-1044)), 0xFFFFFFFF)
        -- 0x0002341c JAL
        S.R1 = 0x23420
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x233e4] = 15

EsoDoom.AotBlocks[0x23404] = function(S)
        -- 0x00023404 ADD
        S.R15 = BitAnd((S.R14 + S.R19), 0xFFFFFFFF)
        -- 0x00023408 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002340c LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00023410 LW
        S.R10 = S.mem[(S.R13 + (60))] or 0
        -- 0x00023414 LUI
        S.R9 = 0x6e000
        -- 0x00023418 ADDI
        S.R9 = BitAnd((S.R9 + (-1044)), 0xFFFFFFFF)
        -- 0x0002341c JAL
        S.R1 = 0x23420
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x23404] = 7

EsoDoom.AotBlocks[0x23420] = function(S)
        -- 0x00023420 LW
        S.R15 = S.mem[(S.R18 + (92))] or 0
        -- 0x00023424 ADD
        S.R19 = BitAnd((S.R9 + S.R19), 0xFFFFFFFF)
        -- 0x00023428 LW
        S.R11 = S.mem[(S.R19 + (0))] or 0
        -- 0x0002342c SW
        S.mem[(S.R18 + (72))] = S.R10
        -- 0x00023430 LW
        S.R10 = S.mem[(S.R15 + (60))] or 0
        -- 0x00023434 JAL
        S.R1 = 0x23438
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x23420] = 6

EsoDoom.AotBlocks[0x23438] = function(S)
        -- 0x00023438 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0002343c SW
        S.mem[(S.R18 + (76))] = S.R10
        -- 0x00023440 ADDI
        S.R12 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00023444 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00023448 JAL
        S.R1 = 0x2344c
        S.pc = 0x2b42c
        return
end
EsoDoom.AotBlockInsnCounts[0x23438] = 5

EsoDoom.AotBlocks[0x2344c] = function(S)
        -- 0x0002344c LW
        S.R15 = S.mem[(S.R10 + (32))] or 0
        -- 0x00023450 LUI
        S.R13 = 0x4000000
        -- 0x00023454 LW
        S.R14 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x00023458 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0002345c SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R15, 19), 0xFFFFFFFF)
        -- 0x00023460 LW
        S.R13 = S.mem[(S.R10 + (92))] or 0
        -- 0x00023464 SLLI
        S.R18 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x00023468 SW
        S.mem[(S.R10 + (32))] = S.R15
        -- 0x0002346c ADD
        S.R15 = BitAnd((S.R14 + S.R18), 0xFFFFFFFF)
        -- 0x00023470 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00023474 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00023478 LW
        S.R10 = S.mem[(S.R13 + (60))] or 0
        -- 0x0002347c ADD
        S.R9 = BitAnd((S.R9 + S.R18), 0xFFFFFFFF)
        -- 0x00023480 JAL
        S.R1 = 0x23484
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x2344c] = 14

EsoDoom.AotBlocks[0x23484] = function(S)
        -- 0x00023484 LW
        S.R14 = S.mem[(S.R8 + (92))] or 0
        -- 0x00023488 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002348c LW
        S.R11 = S.mem[(S.R9 + (0))] or 0
        -- 0x00023490 LW
        S.R10 = S.mem[(S.R14 + (60))] or 0
        -- 0x00023494 SW
        S.mem[(S.R8 + (72))] = S.R15
        -- 0x00023498 JAL
        S.R1 = 0x2349c
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x23484] = 6

EsoDoom.AotBlocks[0x2349c] = function(S)
        -- 0x0002349c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000234a0 SW
        S.mem[(S.R8 + (76))] = S.R10
        -- 0x000234a4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000234a8 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000234ac LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x000234b0 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x000234b4 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x000234b8 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x000234bc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000234c0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2349c] = 10

EsoDoom.AotBlocks[0x234c4] = function(S)
        -- 0x000234c4 JAL
        S.R1 = 0x234c8
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x234c4] = 1

EsoDoom.AotBlocks[0x234c8] = function(S)
        -- 0x000234c8 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000234cc JAL
        S.R1 = 0x234d0
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x234c8] = 2

EsoDoom.AotBlocks[0x234d0] = function(S)
        -- 0x000234d0 LW
        S.R15 = S.mem[(S.R8 + (32))] or 0
        -- 0x000234d4 SUB
        S.R9 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x000234d8 SLLI
        S.R9 = BitAnd((S.R9 * 2097152), 0xFFFFFFFF)
        -- 0x000234dc ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x000234e0 LW
        S.R10 = S.mem[(S.R8 + (120))] or 0
        -- 0x000234e4 SW
        S.mem[(S.R8 + (32))] = S.R15
        -- 0x000234e8 JAL
        S.pc = 0x233cc
        return
end
EsoDoom.AotBlockInsnCounts[0x234d0] = 7

EsoDoom.AotBlocks[0x234ec] = function(S)
        -- 0x000234ec ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000234f0 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x000234f4 LW
        S.R9 = S.mem[(S.R10 + (120))] or 0
        -- 0x000234f8 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000234fc BEQ
        if S.R9 == S.R0 then S.pc = 0x235e8 else S.pc = 0x23500 end
        return
end
EsoDoom.AotBlockInsnCounts[0x234ec] = 5

EsoDoom.AotBlocks[0x23500] = function(S)
        -- 0x00023500 LW
        S.R15 = S.mem[(S.R10 + (104))] or 0
        -- 0x00023504 LUI
        S.R14 = 0x1000000
        -- 0x00023508 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0002350c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xffffffdf)
        -- 0x00023510 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00023514 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00023518 LW
        S.R13 = S.mem[(S.R9 + (16))] or 0
        -- 0x0002351c LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x00023520 SW
        S.mem[(S.R10 + (104))] = S.R15
        -- 0x00023524 LW
        S.R12 = S.mem[(S.R9 + (12))] or 0
        -- 0x00023528 LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x0002352c JAL
        S.R1 = 0x23530
        S.pc = 0x3c1a4
        return
end
EsoDoom.AotBlockInsnCounts[0x23500] = 12

EsoDoom.AotBlocks[0x23530] = function(S)
        -- 0x00023530 LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x00023534 SW
        S.mem[(S.R8 + (32))] = S.R10
        -- 0x00023538 LW
        S.R15 = S.mem[(S.R15 + (104))] or 0
        -- 0x0002353c SLLI
        S.R14 = BitAnd((S.R15 * 8192), 0xFFFFFFFF)
        -- 0x00023540 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x23600 else S.pc = 0x23544 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x23530] = 5

EsoDoom.AotBlocks[0x23544] = function(S)
        -- 0x00023544 LW
        S.R14 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x00023548 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 19), 0xFFFFFFFF)
        -- 0x0002354c SLLI
        S.R15 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x00023550 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00023554 LW
        S.R11 = S.mem[(S.R14 + (0))] or 0
        -- 0x00023558 LUI
        S.R10 = 0x140000
        -- 0x0002355c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00023560 JAL
        S.R1 = 0x23564
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x23544] = 8

EsoDoom.AotBlocks[0x23564] = function(S)
        -- 0x00023564 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00023568 LUI
        S.R14 = 0x6e000
        -- 0x0002356c ADDI
        S.R14 = BitAnd((S.R14 + (-1044)), 0xFFFFFFFF)
        -- 0x00023570 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00023574 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00023578 SW
        S.mem[(S.R8 + (72))] = S.R10
        -- 0x0002357c LUI
        S.R10 = 0x140000
        -- 0x00023580 JAL
        S.R1 = 0x23584
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x23564] = 8

EsoDoom.AotBlocks[0x23584] = function(S)
        -- 0x00023584 LW
        S.R15 = S.mem[(S.R8 + (12))] or 0
        -- 0x00023588 LW
        S.R11 = S.mem[(S.R9 + (16))] or 0
        -- 0x0002358c LW
        S.R14 = S.mem[(S.R8 + (16))] or 0
        -- 0x00023590 SW
        S.mem[(S.R8 + (76))] = S.R10
        -- 0x00023594 LW
        S.R10 = S.mem[(S.R9 + (12))] or 0
        -- 0x00023598 SUB
        S.R11 = BitAnd((S.R11 - S.R14), 0xFFFFFFFF)
        -- 0x0002359c SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x000235a0 JAL
        S.R1 = 0x235a4
        S.pc = 0x28624
        return
end
EsoDoom.AotBlockInsnCounts[0x23584] = 8

EsoDoom.AotBlocks[0x235a4] = function(S)
        -- 0x000235a4 LUI
        S.R15 = 0x140000
        -- 0x000235a8 BLT
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x235f8 else S.pc = 0x235ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x235a4] = 2

EsoDoom.AotBlocks[0x235ac] = function(S)
        -- 0x000235ac LUI
        S.R14 = 0x66666000
        -- 0x000235b0 ADDI
        S.R14 = BitAnd((S.R14 + (1639)), 0xFFFFFFFF)
        -- 0x000235b4 MULH
        do local a = S.R10; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R14 = math.floor(p / 0x100000000) end
        -- 0x000235b8 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x000235bc SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 19), 0xFFFFFFFF)
        -- 0x000235c0 SUB
        S.R14 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x000235c4 LW
        S.R15 = S.mem[(S.R9 + (68))] or 0
        -- 0x000235c8 LW
        S.R12 = S.mem[(S.R9 + (20))] or 0
        -- 0x000235cc LW
        S.R13 = S.mem[(S.R8 + (20))] or 0
        -- 0x000235d0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x000235d4 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x000235d8 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x000235dc DIV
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
        -- 0x000235e0 SW
        S.mem[(S.R8 + (80))] = S.R15
        -- 0x000235e4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000235e8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000235ec LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000235f0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000235f4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x235ac] = 19

EsoDoom.AotBlocks[0x235c4] = function(S)
        -- 0x000235c4 LW
        S.R15 = S.mem[(S.R9 + (68))] or 0
        -- 0x000235c8 LW
        S.R12 = S.mem[(S.R9 + (20))] or 0
        -- 0x000235cc LW
        S.R13 = S.mem[(S.R8 + (20))] or 0
        -- 0x000235d0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x000235d4 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x000235d8 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x000235dc DIV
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
        -- 0x000235e0 SW
        S.mem[(S.R8 + (80))] = S.R15
        -- 0x000235e4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000235e8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000235ec LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000235f0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000235f4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x235c4] = 13

EsoDoom.AotBlocks[0x235e8] = function(S)
        -- 0x000235e8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000235ec LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000235f0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000235f4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x235e8] = 4

EsoDoom.AotBlocks[0x235f8] = function(S)
        -- 0x000235f8 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000235fc JAL
        S.pc = 0x235c4
        return
end
EsoDoom.AotBlockInsnCounts[0x235f8] = 2

EsoDoom.AotBlocks[0x23600] = function(S)
        -- 0x00023600 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00023604 JAL
        S.R1 = 0x23608
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x23600] = 2

EsoDoom.AotBlocks[0x23608] = function(S)
        -- 0x00023608 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002360c JAL
        S.R1 = 0x23610
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x23608] = 2

EsoDoom.AotBlocks[0x23610] = function(S)
        -- 0x00023610 LW
        S.R15 = S.mem[(S.R8 + (32))] or 0
        -- 0x00023614 SUB
        S.R10 = BitAnd((S.R18 - S.R10), 0xFFFFFFFF)
        -- 0x00023618 SLLI
        S.R10 = BitAnd((S.R10 * 2097152), 0xFFFFFFFF)
        -- 0x0002361c ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00023620 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00023624 SW
        S.mem[(S.R8 + (32))] = S.R10
        -- 0x00023628 JAL
        S.pc = 0x23544
        return
end
EsoDoom.AotBlockInsnCounts[0x23610] = 7

EsoDoom.AotBlocks[0x2362c] = function(S)
        -- 0x0002362c LW
        S.R14 = S.mem[(S.R10 + (92))] or 0
        -- 0x00023630 LUI
        S.R15 = 0x485000
        -- 0x00023634 LW
        S.R15 = S.mem[(S.R15 + (-52))] or 0
        -- 0x00023638 LW
        S.R14 = S.mem[(S.R14 + (64))] or 0
        -- 0x0002363c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00023640 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00023644 SLLI
        S.R15 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00023648 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002364c LW
        S.R14 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x00023650 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00023654 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R11, 19), 0xFFFFFFFF)
        -- 0x00023658 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0002365c SLLI
        S.R9 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x00023660 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00023664 ADD
        S.R14 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x00023668 ADD
        S.R8 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x0002366c LW
        S.R11 = S.mem[(S.R14 + (0))] or 0
        -- 0x00023670 LUI
        S.R15 = 0x40000
        -- 0x00023674 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 1), 0xFFFFFFFF)
        -- 0x00023678 ADD
        S.R8 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x0002367c SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00023680 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00023684 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00023688 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0002368c SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00023690 LW
        S.R19 = S.mem[(S.R18 + (12))] or 0
        -- 0x00023694 JAL
        S.R1 = 0x23698
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x2362c] = 27

EsoDoom.AotBlocks[0x23684] = function(S)
        -- 0x00023684 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00023688 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0002368c SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00023690 LW
        S.R19 = S.mem[(S.R18 + (12))] or 0
        -- 0x00023694 JAL
        S.R1 = 0x23698
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x23684] = 5

EsoDoom.AotBlocks[0x23698] = function(S)
        -- 0x00023698 LUI
        S.R15 = 0x6e000
        -- 0x0002369c ADDI
        S.R15 = BitAnd((S.R15 + (-1044)), 0xFFFFFFFF)
        -- 0x000236a0 ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x000236a4 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x000236a8 ADD
        S.R19 = BitAnd((S.R19 + S.R10), 0xFFFFFFFF)
        -- 0x000236ac ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000236b0 LW
        S.R9 = S.mem[(S.R18 + (16))] or 0
        -- 0x000236b4 JAL
        S.R1 = 0x236b8
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x23698] = 8

EsoDoom.AotBlocks[0x236b8] = function(S)
        -- 0x000236b8 LW
        S.R12 = S.mem[(S.R18 + (20))] or 0
        -- 0x000236bc LUI
        S.R15 = 0x80000
        -- 0x000236c0 ADD
        S.R11 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x000236c4 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x000236c8 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000236cc ADDI
        S.R13 = BitAnd((S.R0 + (18)), 0xFFFFFFFF)
        -- 0x000236d0 JAL
        S.R1 = 0x236d4
        S.pc = 0x29a38
        return
end
EsoDoom.AotBlockInsnCounts[0x236b8] = 7

EsoDoom.AotBlocks[0x236d4] = function(S)
        -- 0x000236d4 LW
        S.R12 = S.mem[(S.R10 + (16))] or 0
        -- 0x000236d8 LW
        S.R11 = S.mem[(S.R10 + (12))] or 0
        -- 0x000236dc ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000236e0 JAL
        S.R1 = 0x236e4
        S.pc = 0x27e4c
        return
end
EsoDoom.AotBlockInsnCounts[0x236d4] = 4

EsoDoom.AotBlocks[0x236e4] = function(S)
        -- 0x000236e4 BEQ
        if S.R10 == S.R0 then S.pc = 0x23710 else S.pc = 0x236e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x236e4] = 1

EsoDoom.AotBlocks[0x236e8] = function(S)
        -- 0x000236e8 LW
        S.R15 = S.mem[(S.R18 + (120))] or 0
        -- 0x000236ec ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000236f0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000236f4 SW
        S.mem[(S.R8 + (120))] = S.R15
        -- 0x000236f8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000236fc LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00023700 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00023704 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00023708 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002370c JAL
        S.pc = 0x234ec
        return
end
EsoDoom.AotBlockInsnCounts[0x236e8] = 10

EsoDoom.AotBlocks[0x23710] = function(S)
        -- 0x00023710 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00023714 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00023718 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002371c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00023720 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00023724 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00023728 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002372c LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00023730 LUI
        S.R13 = 0x2000
        -- 0x00023734 ADDI
        S.R13 = BitAnd((S.R13 + (1808)), 0xFFFFFFFF)
        -- 0x00023738 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002373c JAL
        S.pc = 0x260b0
        return
end
EsoDoom.AotBlockInsnCounts[0x23710] = 12

EsoDoom.AotBlocks[0x23740] = function(S)
        -- 0x00023740 LW
        S.R15 = S.mem[(S.R10 + (120))] or 0
        -- 0x00023744 BEQ
        if S.R15 == S.R0 then S.pc = 0x23800 else S.pc = 0x23748 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23740] = 2

EsoDoom.AotBlocks[0x23748] = function(S)
        -- 0x00023748 LW
        S.R14 = S.mem[(S.R10 + (104))] or 0
        -- 0x0002374c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00023750 ADDI
        S.R16 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00023754 LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x00023758 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002375c LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x00023760 LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x00023764 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xffffffdf)
        -- 0x00023768 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0002376c SW
        S.mem[(S.R16 + (104))] = S.R15
        -- 0x00023770 SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x00023774 JAL
        S.R1 = 0x23778
        S.pc = 0x3c1a4
        return
end
EsoDoom.AotBlockInsnCounts[0x23748] = 12

EsoDoom.AotBlocks[0x23778] = function(S)
        -- 0x00023778 LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002377c ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00023780 LW
        S.R15 = S.mem[(S.R16 + (120))] or 0
        -- 0x00023784 SW
        S.mem[(S.R16 + (32))] = S.R10
        -- 0x00023788 LW
        S.R15 = S.mem[(S.R15 + (104))] or 0
        -- 0x0002378c SLLI
        S.R14 = BitAnd((S.R15 * 8192), 0xFFFFFFFF)
        -- 0x00023790 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x23804 else S.pc = 0x23794 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x23778] = 7

EsoDoom.AotBlocks[0x23794] = function(S)
        -- 0x00023794 LUI
        S.R13 = 0x49a000
        -- 0x00023798 ADDI
        S.R13 = BitAnd((S.R13 + (1528)), 0xFFFFFFFF)
        -- 0x0002379c LW
        S.R15 = S.mem[(S.R13 + (4))] or 0
        -- 0x000237a0 BEQ
        if S.R15 == S.R13 then S.pc = 0x237f0 else S.pc = 0x237a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23794] = 4

EsoDoom.AotBlocks[0x237a4] = function(S)
        -- 0x000237a4 LUI
        S.R12 = 0x2b000
        -- 0x000237a8 ADDI
        S.R12 = BitAnd((S.R12 + (-1920)), 0xFFFFFFFF)
        -- 0x000237ac ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000237b0 ADDI
        S.R17 = BitAnd((S.R0 + (18)), 0xFFFFFFFF)
        -- 0x000237b4 JAL
        S.pc = 0x237c0
        return
end
EsoDoom.AotBlockInsnCounts[0x237a4] = 5

EsoDoom.AotBlocks[0x237b8] = function(S)
        -- 0x000237b8 LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x000237bc BEQ
        if S.R15 == S.R13 then S.pc = 0x237dc else S.pc = 0x237c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x237b8] = 2

EsoDoom.AotBlocks[0x237c0] = function(S)
        -- 0x000237c0 LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x000237c4 BNE
        if S.R14 ~= S.R12 then S.pc = 0x237b8 else S.pc = 0x237c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x237c0] = 2

EsoDoom.AotBlocks[0x237c8] = function(S)
        -- 0x000237c8 LW
        S.R14 = S.mem[(S.R15 + (88))] or 0
        -- 0x000237cc BNE
        if S.R14 ~= S.R17 then S.pc = 0x237b8 else S.pc = 0x237d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x237c8] = 2

EsoDoom.AotBlocks[0x237d0] = function(S)
        -- 0x000237d0 LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x000237d4 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x000237d8 BNE
        if S.R15 ~= S.R13 then S.pc = 0x237c0 else S.pc = 0x237dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x237d0] = 3

EsoDoom.AotBlocks[0x237dc] = function(S)
        -- 0x000237dc ADDI
        S.R15 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x000237e0 BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x237f0 else S.pc = 0x237e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x237dc] = 2

EsoDoom.AotBlocks[0x237e4] = function(S)
        -- 0x000237e4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000237e8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000237ec JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x237e4] = 3

EsoDoom.AotBlocks[0x237f0] = function(S)
        -- 0x000237f0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000237f4 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x000237f8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000237fc JAL
        S.pc = 0x2362c
        return
end
EsoDoom.AotBlockInsnCounts[0x237f0] = 4

EsoDoom.AotBlocks[0x23800] = function(S)
        -- 0x00023800 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23800] = 1

EsoDoom.AotBlocks[0x23804] = function(S)
        -- 0x00023804 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00023808 JAL
        S.R1 = 0x2380c
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x23804] = 2

EsoDoom.AotBlocks[0x2380c] = function(S)
        -- 0x0002380c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00023810 JAL
        S.R1 = 0x23814
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2380c] = 2

EsoDoom.AotBlocks[0x23814] = function(S)
        -- 0x00023814 LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x00023818 SUB
        S.R11 = BitAnd((S.R8 - S.R10), 0xFFFFFFFF)
        -- 0x0002381c SLLI
        S.R11 = BitAnd((S.R11 * 2097152), 0xFFFFFFFF)
        -- 0x00023820 LW
        S.R15 = S.mem[(S.R16 + (32))] or 0
        -- 0x00023824 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00023828 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0002382c SW
        S.mem[(S.R16 + (32))] = S.R11
        -- 0x00023830 JAL
        S.pc = 0x23794
        return
end
EsoDoom.AotBlockInsnCounts[0x23814] = 8

EsoDoom.AotBlocks[0x23834] = function(S)
        -- 0x00023834 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00023838 LW
        S.R14 = S.mem[(S.R10 + (104))] or 0
        -- 0x0002383c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00023840 LUI
        S.R8 = 0x49a000
        -- 0x00023844 ADDI
        S.R8 = BitAnd((S.R8 + (1528)), 0xFFFFFFFF)
        -- 0x00023848 LW
        S.R15 = S.mem[(S.R8 + (4))] or 0
        -- 0x0002384c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00023850 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xfffffffd)
        -- 0x00023854 SW
        S.mem[(S.R10 + (104))] = S.R14
        -- 0x00023858 LW
        S.R11 = S.mem[(S.R10 + (32))] or 0
        -- 0x0002385c BEQ
        if S.R15 == S.R8 then S.pc = 0x23928 else S.pc = 0x23860 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23834] = 11

EsoDoom.AotBlocks[0x23860] = function(S)
        -- 0x00023860 LUI
        S.R13 = 0x2b000
        -- 0x00023864 ADDI
        S.R13 = BitAnd((S.R13 + (-1920)), 0xFFFFFFFF)
        -- 0x00023868 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002386c ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00023870 ADDI
        S.R17 = BitAnd((S.R0 + (18)), 0xFFFFFFFF)
        -- 0x00023874 JAL
        S.pc = 0x23880
        return
end
EsoDoom.AotBlockInsnCounts[0x23860] = 6

EsoDoom.AotBlocks[0x23878] = function(S)
        -- 0x00023878 LW
        S.R14 = S.mem[(S.R14 + (4))] or 0
        -- 0x0002387c BEQ
        if S.R14 == S.R8 then S.pc = 0x2389c else S.pc = 0x23880 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23878] = 2

EsoDoom.AotBlocks[0x23880] = function(S)
        -- 0x00023880 LW
        S.R12 = S.mem[(S.R14 + (8))] or 0
        -- 0x00023884 BNE
        if S.R12 ~= S.R13 then S.pc = 0x23878 else S.pc = 0x23888 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23880] = 2

EsoDoom.AotBlocks[0x23888] = function(S)
        -- 0x00023888 LW
        S.R12 = S.mem[(S.R14 + (88))] or 0
        -- 0x0002388c BNE
        if S.R12 ~= S.R17 then S.pc = 0x23878 else S.pc = 0x23890 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23888] = 2

EsoDoom.AotBlocks[0x23890] = function(S)
        -- 0x00023890 LW
        S.R14 = S.mem[(S.R14 + (4))] or 0
        -- 0x00023894 ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x00023898 BNE
        if S.R14 ~= S.R8 then S.pc = 0x23880 else S.pc = 0x2389c end
        return
end
EsoDoom.AotBlockInsnCounts[0x23890] = 3

EsoDoom.AotBlocks[0x2389c] = function(S)
        -- 0x0002389c ADDI
        S.R14 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x000238a0 BGE
        do local a = S.R14; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x23928 else S.pc = 0x238a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2389c] = 2

EsoDoom.AotBlocks[0x238a4] = function(S)
        -- 0x000238a4 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000238a8 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000238ac ADDI
        S.R17 = BitAnd((S.R0 + (18)), 0xFFFFFFFF)
        -- 0x000238b0 JAL
        S.pc = 0x238bc
        return
end
EsoDoom.AotBlockInsnCounts[0x238a4] = 4

EsoDoom.AotBlocks[0x238a8] = function(S)
        -- 0x000238a8 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000238ac ADDI
        S.R17 = BitAnd((S.R0 + (18)), 0xFFFFFFFF)
        -- 0x000238b0 JAL
        S.pc = 0x238bc
        return
end
EsoDoom.AotBlockInsnCounts[0x238a8] = 3

EsoDoom.AotBlocks[0x238ac] = function(S)
        -- 0x000238ac ADDI
        S.R17 = BitAnd((S.R0 + (18)), 0xFFFFFFFF)
        -- 0x000238b0 JAL
        S.pc = 0x238bc
        return
end
EsoDoom.AotBlockInsnCounts[0x238ac] = 2

EsoDoom.AotBlocks[0x238b4] = function(S)
        -- 0x000238b4 LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x000238b8 BEQ
        if S.R15 == S.R8 then S.pc = 0x238d8 else S.pc = 0x238bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x238b4] = 2

EsoDoom.AotBlocks[0x238bc] = function(S)
        -- 0x000238bc LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x000238c0 BNE
        if S.R12 ~= S.R13 then S.pc = 0x238b4 else S.pc = 0x238c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x238bc] = 2

EsoDoom.AotBlocks[0x238c4] = function(S)
        -- 0x000238c4 LW
        S.R12 = S.mem[(S.R15 + (88))] or 0
        -- 0x000238c8 BNE
        if S.R12 ~= S.R17 then S.pc = 0x238b4 else S.pc = 0x238cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x238c4] = 2

EsoDoom.AotBlocks[0x238cc] = function(S)
        -- 0x000238cc LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x000238d0 ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x000238d4 BNE
        if S.R15 ~= S.R8 then S.pc = 0x238bc else S.pc = 0x238d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x238cc] = 3

EsoDoom.AotBlocks[0x238d8] = function(S)
        -- 0x000238d8 ADDI
        S.R15 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x000238dc BGE
        do local a = S.R15; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x23970 else S.pc = 0x238e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x238d8] = 2

EsoDoom.AotBlocks[0x238e0] = function(S)
        -- 0x000238e0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000238e4 ADDI
        S.R16 = BitAnd((S.R0 + (18)), 0xFFFFFFFF)
        -- 0x000238e8 JAL
        S.pc = 0x238f4
        return
end
EsoDoom.AotBlockInsnCounts[0x238e0] = 3

EsoDoom.AotBlocks[0x238ec] = function(S)
        -- 0x000238ec LW
        S.R14 = S.mem[(S.R14 + (4))] or 0
        -- 0x000238f0 BEQ
        if S.R14 == S.R8 then S.pc = 0x23910 else S.pc = 0x238f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x238ec] = 2

EsoDoom.AotBlocks[0x238f4] = function(S)
        -- 0x000238f4 LW
        S.R15 = S.mem[(S.R14 + (8))] or 0
        -- 0x000238f8 BNE
        if S.R15 ~= S.R13 then S.pc = 0x238ec else S.pc = 0x238fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x238f4] = 2

EsoDoom.AotBlocks[0x238fc] = function(S)
        -- 0x000238fc LW
        S.R15 = S.mem[(S.R14 + (88))] or 0
        -- 0x00023900 BNE
        if S.R15 ~= S.R16 then S.pc = 0x238ec else S.pc = 0x23904 end
        return
end
EsoDoom.AotBlockInsnCounts[0x238fc] = 2

EsoDoom.AotBlocks[0x23904] = function(S)
        -- 0x00023904 LW
        S.R14 = S.mem[(S.R14 + (4))] or 0
        -- 0x00023908 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0002390c BNE
        if S.R14 ~= S.R8 then S.pc = 0x238f4 else S.pc = 0x23910 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23904] = 3

EsoDoom.AotBlocks[0x23910] = function(S)
        -- 0x00023910 ADDI
        S.R15 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x00023914 BGE
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x23958 else S.pc = 0x23918 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x23910] = 2

EsoDoom.AotBlocks[0x23918] = function(S)
        -- 0x00023918 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002391c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00023920 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00023924 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23918] = 4

EsoDoom.AotBlocks[0x23928] = function(S)
        -- 0x00023928 LUI
        S.R15 = 0x40000000
        -- 0x0002392c ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x00023930 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00023934 JAL
        S.R1 = 0x23938
        S.pc = 0x2362c
        return
end
EsoDoom.AotBlockInsnCounts[0x23928] = 4

EsoDoom.AotBlocks[0x23938] = function(S)
        -- 0x00023938 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002393c LW
        S.R15 = S.mem[(S.R8 + (4))] or 0
        -- 0x00023940 LW
        S.R11 = S.mem[(S.R10 + (32))] or 0
        -- 0x00023944 BEQ
        if S.R15 == S.R8 then S.pc = 0x23970 else S.pc = 0x23948 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23938] = 4

EsoDoom.AotBlocks[0x23948] = function(S)
        -- 0x00023948 LUI
        S.R13 = 0x2b000
        -- 0x0002394c ADDI
        S.R13 = BitAnd((S.R13 + (-1920)), 0xFFFFFFFF)
        -- 0x00023950 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00023954 JAL
        S.pc = 0x238a8
        return
end
EsoDoom.AotBlockInsnCounts[0x23948] = 4

EsoDoom.AotBlocks[0x23958] = function(S)
        -- 0x00023958 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002395c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00023960 LUI
        S.R15 = 0xc0000000
        -- 0x00023964 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x00023968 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002396c JAL
        S.pc = 0x2362c
        return
end
EsoDoom.AotBlockInsnCounts[0x23958] = 6

EsoDoom.AotBlocks[0x23970] = function(S)
        -- 0x00023970 LUI
        S.R15 = 0x80000000
        -- 0x00023974 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x00023978 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0002397c JAL
        S.R1 = 0x23980
        S.pc = 0x2362c
        return
end
EsoDoom.AotBlockInsnCounts[0x23970] = 4

EsoDoom.AotBlocks[0x23980] = function(S)
        -- 0x00023980 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00023984 LW
        S.R14 = S.mem[(S.R8 + (4))] or 0
        -- 0x00023988 LW
        S.R11 = S.mem[(S.R10 + (32))] or 0
        -- 0x0002398c BEQ
        if S.R14 == S.R8 then S.pc = 0x23958 else S.pc = 0x23990 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23980] = 4

EsoDoom.AotBlocks[0x23990] = function(S)
        -- 0x00023990 LUI
        S.R13 = 0x2b000
        -- 0x00023994 ADDI
        S.R13 = BitAnd((S.R13 + (-1920)), 0xFFFFFFFF)
        -- 0x00023998 JAL
        S.pc = 0x238e0
        return
end
EsoDoom.AotBlockInsnCounts[0x23990] = 3

EsoDoom.AotBlocks[0x2399c] = function(S)
        -- 0x0002399c LW
        S.R15 = S.mem[(S.R10 + (92))] or 0
        -- 0x000239a0 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000239a4 LW
        S.R15 = S.mem[(S.R15 + (56))] or 0
        -- 0x000239a8 ADDI
        S.R15 = BitAnd((S.R15 + (-59)), 0xFFFFFFFF)
        -- 0x000239ac BLTU
        if S.R14 < S.R15 then S.pc = 0x239b4 else S.pc = 0x239b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2399c] = 5

EsoDoom.AotBlocks[0x239b0] = function(S)
        -- 0x000239b0 JAL
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x239b0] = 1

EsoDoom.AotBlocks[0x239b4] = function(S)
        -- 0x000239b4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x239b4] = 1

EsoDoom.AotBlocks[0x239b8] = function(S)
        -- 0x000239b8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x239b8] = 1

EsoDoom.AotBlocks[0x239bc] = function(S)
        -- 0x000239bc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x239bc] = 1

EsoDoom.AotBlocks[0x239c0] = function(S)
        -- 0x000239c0 LW
        S.R15 = S.mem[(S.R10 + (104))] or 0
        -- 0x000239c4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffd)
        -- 0x000239c8 SW
        S.mem[(S.R10 + (104))] = S.R15
        -- 0x000239cc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x239c0] = 4

EsoDoom.AotBlocks[0x239d0] = function(S)
        -- 0x000239d0 LW
        S.R11 = S.mem[(S.R10 + (120))] or 0
        -- 0x000239d4 ADDI
        S.R12 = BitAnd((S.R0 + (128)), 0xFFFFFFFF)
        -- 0x000239d8 JAL
        S.pc = 0x284a4
        return
end
EsoDoom.AotBlockInsnCounts[0x239d0] = 3

EsoDoom.AotBlocks[0x239dc] = function(S)
        -- 0x000239dc LW
        S.R17 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x000239e0 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000239e4 LW
        S.R11 = S.mem[(S.R3 + (-728))] or 0
        -- 0x000239e8 BEQ
        if S.R17 == S.R15 then S.pc = 0x23a44 else S.pc = 0x239ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x239dc] = 4

EsoDoom.AotBlocks[0x239ec] = function(S)
        -- 0x000239ec LW
        S.R13 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x000239f0 ADDI
        S.R14 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000239f4 LW
        S.R16 = S.mem[(S.R10 + (88))] or 0
        -- 0x000239f8 BGEU
        if S.R14 >= S.R13 then S.pc = 0x23a24 else S.pc = 0x239fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x239ec] = 4

EsoDoom.AotBlocks[0x239fc] = function(S)
        -- 0x000239fc LW
        S.R14 = S.mem[(S.R3 + (-724))] or 0
        -- 0x00023a00 ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00023a04 BEQ
        if S.R14 == S.R13 then S.pc = 0x23ac0 else S.pc = 0x23a08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x239fc] = 3

EsoDoom.AotBlocks[0x23a08] = function(S)
        -- 0x00023a08 BLT
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x23ab0 else S.pc = 0x23a0c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x23a08] = 1

EsoDoom.AotBlocks[0x23a0c] = function(S)
        -- 0x00023a0c ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00023a10 BEQ
        if S.R14 == S.R13 then S.pc = 0x23b9c else S.pc = 0x23a14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23a0c] = 2

EsoDoom.AotBlocks[0x23a14] = function(S)
        -- 0x00023a14 BNE
        if S.R14 ~= S.R15 then S.pc = 0x23b90 else S.pc = 0x23a18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23a14] = 1

EsoDoom.AotBlocks[0x23a18] = function(S)
        -- 0x00023a18 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00023a1c BEQ
        if S.R11 == S.R15 then S.pc = 0x23bd8 else S.pc = 0x23a20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23a18] = 2

EsoDoom.AotBlocks[0x23a20] = function(S)
        -- 0x00023a20 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23a20] = 1

EsoDoom.AotBlocks[0x23a24] = function(S)
        -- 0x00023a24 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00023a28 BNE
        if S.R11 ~= S.R15 then S.pc = 0x23a20 else S.pc = 0x23a2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x23a24] = 2

EsoDoom.AotBlocks[0x23a2c] = function(S)
        -- 0x00023a2c ADDI
        S.R15 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x00023a30 BNE
        if S.R16 ~= S.R15 then S.pc = 0x23a60 else S.pc = 0x23a34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23a2c] = 2

EsoDoom.AotBlocks[0x23a34] = function(S)
        -- 0x00023a34 LW
        S.R14 = S.mem[(S.R3 + (-724))] or 0
        -- 0x00023a38 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00023a3c BEQ
        if S.R14 == S.R15 then S.pc = 0x23a60 else S.pc = 0x23a40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23a34] = 3

EsoDoom.AotBlocks[0x23a40] = function(S)
        -- 0x00023a40 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23a40] = 1

EsoDoom.AotBlocks[0x23a44] = function(S)
        -- 0x00023a44 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00023a48 BNE
        if S.R11 ~= S.R15 then S.pc = 0x23a20 else S.pc = 0x23a4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x23a44] = 2

EsoDoom.AotBlocks[0x23a4c] = function(S)
        -- 0x00023a4c LW
        S.R16 = S.mem[(S.R10 + (88))] or 0
        -- 0x00023a50 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00023a54 BEQ
        if S.R16 == S.R15 then S.pc = 0x23a60 else S.pc = 0x23a58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23a4c] = 3

EsoDoom.AotBlocks[0x23a58] = function(S)
        -- 0x00023a58 ADDI
        S.R15 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x00023a5c BNE
        if S.R16 ~= S.R15 then S.pc = 0x23a20 else S.pc = 0x23a60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23a58] = 2

EsoDoom.AotBlocks[0x23a60] = function(S)
        -- 0x00023a60 LUI
        S.R15 = 0x498000
        -- 0x00023a64 ADDI
        S.R15 = BitAnd((S.R15 + (980)), 0xFFFFFFFF)
        -- 0x00023a68 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00023a6c BEQ
        if S.R14 == S.R0 then S.pc = 0x23a7c else S.pc = 0x23a70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23a60] = 4

EsoDoom.AotBlocks[0x23a70] = function(S)
        -- 0x00023a70 LUI
        S.R14 = 0x498000
        -- 0x00023a74 LW
        S.R14 = S.mem[(S.R14 + (-132))] or 0
        -- 0x00023a78 BLT
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x23ae0 else S.pc = 0x23a7c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x23a70] = 3

EsoDoom.AotBlocks[0x23a7c] = function(S)
        -- 0x00023a7c LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x00023a80 BEQ
        if S.R14 == S.R0 then S.pc = 0x23a90 else S.pc = 0x23a84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23a7c] = 2

EsoDoom.AotBlocks[0x23a84] = function(S)
        -- 0x00023a84 LUI
        S.R14 = 0x498000
        -- 0x00023a88 LW
        S.R14 = S.mem[(S.R14 + (156))] or 0
        -- 0x00023a8c BLT
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x23ae0 else S.pc = 0x23a90 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x23a84] = 3

EsoDoom.AotBlocks[0x23a90] = function(S)
        -- 0x00023a90 LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x00023a94 BEQ
        if S.R14 == S.R0 then S.pc = 0x23aa4 else S.pc = 0x23a98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23a90] = 2

EsoDoom.AotBlocks[0x23a98] = function(S)
        -- 0x00023a98 LUI
        S.R14 = 0x498000
        -- 0x00023a9c LW
        S.R14 = S.mem[(S.R14 + (444))] or 0
        -- 0x00023aa0 BLT
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x23ae0 else S.pc = 0x23aa4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x23a98] = 3

EsoDoom.AotBlocks[0x23aa4] = function(S)
        -- 0x00023aa4 LW
        S.R15 = S.mem[(S.R15 + (12))] or 0
        -- 0x00023aa8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x23ad4 else S.pc = 0x23aac end
        return
end
EsoDoom.AotBlockInsnCounts[0x23aa4] = 2

EsoDoom.AotBlocks[0x23aac] = function(S)
        -- 0x00023aac JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23aac] = 1

EsoDoom.AotBlocks[0x23ab0] = function(S)
        -- 0x00023ab0 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00023ab4 BNE
        if S.R14 ~= S.R15 then S.pc = 0x23b90 else S.pc = 0x23ab8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23ab0] = 2

EsoDoom.AotBlocks[0x23ab8] = function(S)
        -- 0x00023ab8 ADDI
        S.R15 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00023abc BEQ
        if S.R11 == S.R15 then S.pc = 0x23bd8 else S.pc = 0x23ac0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23ab8] = 2

EsoDoom.AotBlocks[0x23ac0] = function(S)
        -- 0x00023ac0 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00023ac4 BNE
        if S.R11 ~= S.R15 then S.pc = 0x23a20 else S.pc = 0x23ac8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23ac0] = 2

EsoDoom.AotBlocks[0x23ac8] = function(S)
        -- 0x00023ac8 ADDI
        S.R15 = BitAnd((S.R0 + (19)), 0xFFFFFFFF)
        -- 0x00023acc BEQ
        if S.R16 == S.R15 then S.pc = 0x23a60 else S.pc = 0x23ad0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23ac8] = 2

EsoDoom.AotBlocks[0x23ad0] = function(S)
        -- 0x00023ad0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23ad0] = 1

EsoDoom.AotBlocks[0x23ad4] = function(S)
        -- 0x00023ad4 LUI
        S.R15 = 0x498000
        -- 0x00023ad8 LW
        S.R15 = S.mem[(S.R15 + (732))] or 0
        -- 0x00023adc BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x23a20 else S.pc = 0x23ae0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x23ad4] = 3

EsoDoom.AotBlocks[0x23ae0] = function(S)
        -- 0x00023ae0 LUI
        S.R13 = 0x49a000
        -- 0x00023ae4 ADDI
        S.R13 = BitAnd((S.R13 + (1528)), 0xFFFFFFFF)
        -- 0x00023ae8 LW
        S.R15 = S.mem[(S.R13 + (4))] or 0
        -- 0x00023aec BEQ
        if S.R15 == S.R13 then S.pc = 0x23b28 else S.pc = 0x23af0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23ae0] = 4

EsoDoom.AotBlocks[0x23af0] = function(S)
        -- 0x00023af0 LUI
        S.R12 = 0x2b000
        -- 0x00023af4 ADDI
        S.R12 = BitAnd((S.R12 + (-1920)), 0xFFFFFFFF)
        -- 0x00023af8 JAL
        S.pc = 0x23b04
        return
end
EsoDoom.AotBlockInsnCounts[0x23af0] = 3

EsoDoom.AotBlocks[0x23afc] = function(S)
        -- 0x00023afc LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x00023b00 BEQ
        if S.R15 == S.R13 then S.pc = 0x23b28 else S.pc = 0x23b04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23afc] = 2

EsoDoom.AotBlocks[0x23b04] = function(S)
        -- 0x00023b04 LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x00023b08 BNE
        if S.R14 ~= S.R12 then S.pc = 0x23afc else S.pc = 0x23b0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x23b04] = 2

EsoDoom.AotBlocks[0x23b0c] = function(S)
        -- 0x00023b0c BEQ
        if S.R10 == S.R15 then S.pc = 0x23afc else S.pc = 0x23b10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23b0c] = 1

EsoDoom.AotBlocks[0x23b10] = function(S)
        -- 0x00023b10 LW
        S.R14 = S.mem[(S.R15 + (88))] or 0
        -- 0x00023b14 BNE
        if S.R14 ~= S.R16 then S.pc = 0x23afc else S.pc = 0x23b18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23b10] = 2

EsoDoom.AotBlocks[0x23b18] = function(S)
        -- 0x00023b18 LW
        S.R14 = S.mem[(S.R15 + (108))] or 0
        -- 0x00023b1c BLT
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x23a20 else S.pc = 0x23b20 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x23b18] = 2

EsoDoom.AotBlocks[0x23b20] = function(S)
        -- 0x00023b20 LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x00023b24 BNE
        if S.R15 ~= S.R13 then S.pc = 0x23b04 else S.pc = 0x23b28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23b20] = 2

EsoDoom.AotBlocks[0x23b28] = function(S)
        -- 0x00023b28 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x00023b2c SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x00023b30 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00023b34 BEQ
        if S.R17 == S.R15 then S.pc = 0x23b7c else S.pc = 0x23b38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23b28] = 4

EsoDoom.AotBlocks[0x23b38] = function(S)
        -- 0x00023b38 LW
        S.R15 = S.mem[(S.R3 + (-724))] or 0
        -- 0x00023b3c ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00023b40 BEQ
        if S.R15 == S.R14 then S.pc = 0x23b5c else S.pc = 0x23b44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23b38] = 3

EsoDoom.AotBlocks[0x23b44] = function(S)
        -- 0x00023b44 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00023b48 BNE
        if S.R15 ~= S.R14 then S.pc = 0x23b84 else S.pc = 0x23b4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x23b44] = 2

EsoDoom.AotBlocks[0x23b4c] = function(S)
        -- 0x00023b4c ADDI
        S.R15 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00023b50 BEQ
        if S.R11 == S.R15 then S.pc = 0x23be4 else S.pc = 0x23b54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23b4c] = 2

EsoDoom.AotBlocks[0x23b54] = function(S)
        -- 0x00023b54 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00023b58 BNE
        if S.R11 ~= S.R15 then S.pc = 0x23b84 else S.pc = 0x23b5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x23b54] = 2

EsoDoom.AotBlocks[0x23b5c] = function(S)
        -- 0x00023b5c ADDI
        S.R15 = BitAnd((S.R0 + (666)), 0xFFFFFFFF)
        -- 0x00023b60 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00023b64 ADDI
        S.R10 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x00023b68 SH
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
        -- 0x00023b6c JAL
        S.R1 = 0x23b70
        S.pc = 0x242e4
        return
end
EsoDoom.AotBlockInsnCounts[0x23b5c] = 5

EsoDoom.AotBlocks[0x23b70] = function(S)
        -- 0x00023b70 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00023b74 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00023b78 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23b70] = 3

EsoDoom.AotBlocks[0x23b7c] = function(S)
        -- 0x00023b7c ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00023b80 BEQ
        if S.R11 == S.R15 then S.pc = 0x23bb0 else S.pc = 0x23b84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23b7c] = 2

EsoDoom.AotBlocks[0x23b84] = function(S)
        -- 0x00023b84 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00023b88 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00023b8c JAL
        S.pc = 0x18088
        return
end
EsoDoom.AotBlockInsnCounts[0x23b84] = 3

EsoDoom.AotBlocks[0x23b90] = function(S)
        -- 0x00023b90 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00023b94 BEQ
        if S.R11 == S.R15 then S.pc = 0x23a60 else S.pc = 0x23b98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23b90] = 2

EsoDoom.AotBlocks[0x23b98] = function(S)
        -- 0x00023b98 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23b98] = 1

EsoDoom.AotBlocks[0x23b9c] = function(S)
        -- 0x00023b9c ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00023ba0 BNE
        if S.R11 ~= S.R15 then S.pc = 0x23a20 else S.pc = 0x23ba4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23b9c] = 2

EsoDoom.AotBlocks[0x23ba4] = function(S)
        -- 0x00023ba4 ADDI
        S.R15 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x00023ba8 BEQ
        if S.R16 == S.R15 then S.pc = 0x23a60 else S.pc = 0x23bac end
        return
end
EsoDoom.AotBlockInsnCounts[0x23ba4] = 2

EsoDoom.AotBlocks[0x23bac] = function(S)
        -- 0x00023bac JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23bac] = 1

EsoDoom.AotBlocks[0x23bb0] = function(S)
        -- 0x00023bb0 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00023bb4 BEQ
        if S.R16 == S.R15 then S.pc = 0x23b5c else S.pc = 0x23bb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23bb0] = 2

EsoDoom.AotBlocks[0x23bb8] = function(S)
        -- 0x00023bb8 ADDI
        S.R15 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x00023bbc BNE
        if S.R16 ~= S.R15 then S.pc = 0x23b84 else S.pc = 0x23bc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23bb8] = 2

EsoDoom.AotBlocks[0x23bc0] = function(S)
        -- 0x00023bc0 ADDI
        S.R15 = BitAnd((S.R0 + (667)), 0xFFFFFFFF)
        -- 0x00023bc4 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00023bc8 ADDI
        S.R10 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x00023bcc SH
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
        -- 0x00023bd0 JAL
        S.R1 = 0x23bd4
        S.pc = 0x242e4
        return
end
EsoDoom.AotBlockInsnCounts[0x23bc0] = 5

EsoDoom.AotBlocks[0x23bd4] = function(S)
        -- 0x00023bd4 JAL
        S.pc = 0x23b70
        return
end
EsoDoom.AotBlockInsnCounts[0x23bd4] = 1

EsoDoom.AotBlocks[0x23bd8] = function(S)
        -- 0x00023bd8 ADDI
        S.R15 = BitAnd((S.R0 + (21)), 0xFFFFFFFF)
        -- 0x00023bdc BEQ
        if S.R16 == S.R15 then S.pc = 0x23a60 else S.pc = 0x23be0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23bd8] = 2

EsoDoom.AotBlocks[0x23be0] = function(S)
        -- 0x00023be0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23be0] = 1

EsoDoom.AotBlocks[0x23be4] = function(S)
        -- 0x00023be4 ADDI
        S.R15 = BitAnd((S.R0 + (666)), 0xFFFFFFFF)
        -- 0x00023be8 ADDI
        S.R10 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x00023bec SH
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
        -- 0x00023bf0 JAL
        S.R1 = 0x23bf4
        S.pc = 0x1fc34
        return
end
EsoDoom.AotBlockInsnCounts[0x23be4] = 4

EsoDoom.AotBlocks[0x23bf4] = function(S)
        -- 0x00023bf4 JAL
        S.pc = 0x23b70
        return
end
EsoDoom.AotBlockInsnCounts[0x23bf4] = 1

EsoDoom.AotBlocks[0x23bf8] = function(S)
        -- 0x00023bf8 JAL
        S.pc = 0x21580
        return
end
EsoDoom.AotBlockInsnCounts[0x23bf8] = 1

EsoDoom.AotBlocks[0x23bfc] = function(S)
        -- 0x00023bfc JAL
        S.pc = 0x21580
        return
end
EsoDoom.AotBlockInsnCounts[0x23bfc] = 1

EsoDoom.AotBlocks[0x23c00] = function(S)
        -- 0x00023c00 JAL
        S.pc = 0x21580
        return
end
EsoDoom.AotBlockInsnCounts[0x23c00] = 1

EsoDoom.AotBlocks[0x23c04] = function(S)
        -- 0x00023c04 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23c04] = 1

EsoDoom.AotBlocks[0x23c08] = function(S)
        -- 0x00023c08 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23c08] = 1

EsoDoom.AotBlocks[0x23c0c] = function(S)
        -- 0x00023c0c JAL
        S.pc = 0x2c2d0
        return
end
EsoDoom.AotBlockInsnCounts[0x23c0c] = 1

EsoDoom.AotBlocks[0x23c10] = function(S)
        -- 0x00023c10 LUI
        S.R13 = 0x49a000
        -- 0x00023c14 ADDI
        S.R13 = BitAnd((S.R13 + (1528)), 0xFFFFFFFF)
        -- 0x00023c18 LW
        S.R15 = S.mem[(S.R13 + (4))] or 0
        -- 0x00023c1c SW
        S.mem[(S.R3 + (-468))] = S.R0
        -- 0x00023c20 SW
        S.mem[(S.R3 + (-472))] = S.R0
        -- 0x00023c24 BEQ
        if S.R15 == S.R13 then S.pc = 0x23c84 else S.pc = 0x23c28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23c10] = 6

EsoDoom.AotBlocks[0x23c28] = function(S)
        -- 0x00023c28 LUI
        S.R12 = 0x2b000
        -- 0x00023c2c LUI
        S.R16 = 0x499000
        -- 0x00023c30 ADDI
        S.R12 = BitAnd((S.R12 + (-1920)), 0xFFFFFFFF)
        -- 0x00023c34 ADDI
        S.R16 = BitAnd((S.R16 + (-812)), 0xFFFFFFFF)
        -- 0x00023c38 ADDI
        S.R17 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00023c3c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00023c40 ADDI
        S.R10 = BitAnd((S.R0 + (27)), 0xFFFFFFFF)
        -- 0x00023c44 JAL
        S.pc = 0x23c50
        return
end
EsoDoom.AotBlockInsnCounts[0x23c28] = 8

EsoDoom.AotBlocks[0x23c30] = function(S)
        -- 0x00023c30 ADDI
        S.R12 = BitAnd((S.R12 + (-1920)), 0xFFFFFFFF)
        -- 0x00023c34 ADDI
        S.R16 = BitAnd((S.R16 + (-812)), 0xFFFFFFFF)
        -- 0x00023c38 ADDI
        S.R17 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00023c3c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00023c40 ADDI
        S.R10 = BitAnd((S.R0 + (27)), 0xFFFFFFFF)
        -- 0x00023c44 JAL
        S.pc = 0x23c50
        return
end
EsoDoom.AotBlockInsnCounts[0x23c30] = 6

EsoDoom.AotBlocks[0x23c48] = function(S)
        -- 0x00023c48 LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x00023c4c BEQ
        if S.R15 == S.R13 then S.pc = 0x23c7c else S.pc = 0x23c50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23c48] = 2

EsoDoom.AotBlocks[0x23c50] = function(S)
        -- 0x00023c50 LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x00023c54 BNE
        if S.R14 ~= S.R12 then S.pc = 0x23c48 else S.pc = 0x23c58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23c50] = 2

EsoDoom.AotBlocks[0x23c58] = function(S)
        -- 0x00023c58 LW
        S.R14 = S.mem[(S.R15 + (88))] or 0
        -- 0x00023c5c BNE
        if S.R14 ~= S.R10 then S.pc = 0x23c48 else S.pc = 0x23c60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23c58] = 2

EsoDoom.AotBlocks[0x23c60] = function(S)
        -- 0x00023c60 SLLI
        S.R14 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x00023c64 ADD
        S.R14 = BitAnd((S.R16 + S.R14), 0xFFFFFFFF)
        -- 0x00023c68 SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x00023c6c LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x00023c70 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00023c74 ADDI
        S.R17 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00023c78 BNE
        if S.R15 ~= S.R13 then S.pc = 0x23c50 else S.pc = 0x23c7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x23c60] = 7

EsoDoom.AotBlocks[0x23c7c] = function(S)
        -- 0x00023c7c BEQ
        if S.R17 == S.R0 then S.pc = 0x23c84 else S.pc = 0x23c80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23c7c] = 1

EsoDoom.AotBlocks[0x23c80] = function(S)
        -- 0x00023c80 SW
        S.mem[(S.R3 + (-468))] = S.R11
        -- 0x00023c84 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23c80] = 2

EsoDoom.AotBlocks[0x23c84] = function(S)
        -- 0x00023c84 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23c84] = 1

EsoDoom.AotBlocks[0x23c88] = function(S)
        -- 0x00023c88 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23c88] = 1

EsoDoom.AotBlocks[0x23c8c] = function(S)
        -- 0x00023c8c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00023c90 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00023c94 LW
        S.R9 = S.mem[(S.R10 + (12))] or 0
        -- 0x00023c98 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00023c9c LUI
        S.R15 = 0xff3c0000
        -- 0x00023ca0 LUI
        S.R18 = 0x1400000
        -- 0x00023ca4 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00023ca8 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x00023cac SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x00023cb0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00023cb4 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00023cb8 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00023cbc ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00023cc0 ADDI
        S.R18 = BitAnd((S.R18 + (-1)), 0xFFFFFFFF)
        -- 0x00023cc4 LUI
        S.R20 = 0xfec00000
        -- 0x00023cc8 LUI
        S.R19 = 0x80000
        -- 0x00023ccc LW
        S.R8 = S.mem[(S.R21 + (16))] or 0
        -- 0x00023cd0 JAL
        S.R1 = 0x23cd4
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x23c8c] = 18

EsoDoom.AotBlocks[0x23ccc] = function(S)
        -- 0x00023ccc LW
        S.R8 = S.mem[(S.R21 + (16))] or 0
        -- 0x00023cd0 JAL
        S.R1 = 0x23cd4
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x23ccc] = 2

EsoDoom.AotBlocks[0x23cd4] = function(S)
        -- 0x00023cd4 SLLI
        S.R12 = BitAnd((S.R10 * 131072), 0xFFFFFFFF)
        -- 0x00023cd8 ADD
        S.R8 = BitAnd((S.R8 + S.R20), 0xFFFFFFFF)
        -- 0x00023cdc ADDI
        S.R12 = BitAnd((S.R12 + (128)), 0xFFFFFFFF)
        -- 0x00023ce0 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00023ce4 ADDI
        S.R13 = BitAnd((S.R0 + (33)), 0xFFFFFFFF)
        -- 0x00023ce8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00023cec JAL
        S.R1 = 0x23cf0
        S.pc = 0x29a38
        return
end
EsoDoom.AotBlockInsnCounts[0x23cd4] = 7

EsoDoom.AotBlocks[0x23ce0] = function(S)
        -- 0x00023ce0 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00023ce4 ADDI
        S.R13 = BitAnd((S.R0 + (33)), 0xFFFFFFFF)
        -- 0x00023ce8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00023cec JAL
        S.R1 = 0x23cf0
        S.pc = 0x29a38
        return
end
EsoDoom.AotBlockInsnCounts[0x23ce0] = 4

EsoDoom.AotBlocks[0x23cf0] = function(S)
        -- 0x00023cf0 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00023cf4 JAL
        S.R1 = 0x23cf8
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x23cf0] = 2

EsoDoom.AotBlocks[0x23cf8] = function(S)
        -- 0x00023cf8 SLLI
        S.R10 = BitAnd((S.R10 * 512), 0xFFFFFFFF)
        -- 0x00023cfc SW
        S.mem[(S.R8 + (80))] = S.R10
        -- 0x00023d00 ADDI
        S.R11 = BitAnd((S.R0 + (799)), 0xFFFFFFFF)
        -- 0x00023d04 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00023d08 JAL
        S.R1 = 0x23d0c
        S.pc = 0x29c90
        return
end
EsoDoom.AotBlockInsnCounts[0x23cf8] = 5

EsoDoom.AotBlocks[0x23d0c] = function(S)
        -- 0x00023d0c JAL
        S.R1 = 0x23d10
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x23d0c] = 1

EsoDoom.AotBlocks[0x23d10] = function(S)
        -- 0x00023d10 LW
        S.R15 = S.mem[(S.R8 + (96))] or 0
        -- 0x00023d14 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0x7)
        -- 0x00023d18 ADD
        S.R9 = BitAnd((S.R9 + S.R19), 0xFFFFFFFF)
        -- 0x00023d1c SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00023d20 BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x23d28 else S.pc = 0x23d24 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x23d10] = 5

EsoDoom.AotBlocks[0x23d24] = function(S)
        -- 0x00023d24 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00023d28 SW
        S.mem[(S.R8 + (96))] = S.R15
        -- 0x00023d2c LW
        S.R15 = S.mem[(S.R21 + (12))] or 0
        -- 0x00023d30 ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x00023d34 BGE
        do local a = S.R15; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x23ccc else S.pc = 0x23d38 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x23d24] = 5

EsoDoom.AotBlocks[0x23d28] = function(S)
        -- 0x00023d28 SW
        S.mem[(S.R8 + (96))] = S.R15
        -- 0x00023d2c LW
        S.R15 = S.mem[(S.R21 + (12))] or 0
        -- 0x00023d30 ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x00023d34 BGE
        do local a = S.R15; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x23ccc else S.pc = 0x23d38 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x23d28] = 4

EsoDoom.AotBlocks[0x23d38] = function(S)
        -- 0x00023d38 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00023d3c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00023d40 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00023d44 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00023d48 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00023d4c LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00023d50 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x00023d54 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00023d58 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23d38] = 9

EsoDoom.AotBlocks[0x23d5c] = function(S)
        -- 0x00023d5c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00023d60 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00023d64 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00023d68 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x00023d6c SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x00023d70 LW
        S.R9 = S.mem[(S.R10 + (12))] or 0
        -- 0x00023d74 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00023d78 JAL
        S.R1 = 0x23d7c
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x23d5c] = 8

EsoDoom.AotBlocks[0x23d7c] = function(S)
        -- 0x00023d7c ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00023d80 JAL
        S.R1 = 0x23d84
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x23d7c] = 2

EsoDoom.AotBlocks[0x23d84] = function(S)
        -- 0x00023d84 SUB
        S.R10 = BitAnd((S.R18 - S.R10), 0xFFFFFFFF)
        -- 0x00023d88 LW
        S.R8 = S.mem[(S.R8 + (16))] or 0
        -- 0x00023d8c SLLI
        S.R10 = BitAnd((S.R10 * 2048), 0xFFFFFFFF)
        -- 0x00023d90 ADD
        S.R9 = BitAnd((S.R10 + S.R9), 0xFFFFFFFF)
        -- 0x00023d94 JAL
        S.R1 = 0x23d98
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x23d84] = 5

EsoDoom.AotBlocks[0x23d98] = function(S)
        -- 0x00023d98 SLLI
        S.R12 = BitAnd((S.R10 * 131072), 0xFFFFFFFF)
        -- 0x00023d9c ADDI
        S.R12 = BitAnd((S.R12 + (128)), 0xFFFFFFFF)
        -- 0x00023da0 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00023da4 ADDI
        S.R13 = BitAnd((S.R0 + (33)), 0xFFFFFFFF)
        -- 0x00023da8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00023dac JAL
        S.R1 = 0x23db0
        S.pc = 0x29a38
        return
end
EsoDoom.AotBlockInsnCounts[0x23d98] = 6

EsoDoom.AotBlocks[0x23db0] = function(S)
        -- 0x00023db0 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00023db4 JAL
        S.R1 = 0x23db8
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x23db0] = 2

EsoDoom.AotBlocks[0x23db8] = function(S)
        -- 0x00023db8 SLLI
        S.R10 = BitAnd((S.R10 * 512), 0xFFFFFFFF)
        -- 0x00023dbc SW
        S.mem[(S.R8 + (80))] = S.R10
        -- 0x00023dc0 ADDI
        S.R11 = BitAnd((S.R0 + (799)), 0xFFFFFFFF)
        -- 0x00023dc4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00023dc8 JAL
        S.R1 = 0x23dcc
        S.pc = 0x29c90
        return
end
EsoDoom.AotBlockInsnCounts[0x23db8] = 5

EsoDoom.AotBlocks[0x23dcc] = function(S)
        -- 0x00023dcc JAL
        S.R1 = 0x23dd0
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x23dcc] = 1

EsoDoom.AotBlocks[0x23dd0] = function(S)
        -- 0x00023dd0 LW
        S.R15 = S.mem[(S.R8 + (96))] or 0
        -- 0x00023dd4 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0x7)
        -- 0x00023dd8 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00023ddc BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x23de4 else S.pc = 0x23de0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x23dd0] = 4

EsoDoom.AotBlocks[0x23de0] = function(S)
        -- 0x00023de0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00023de4 SW
        S.mem[(S.R8 + (96))] = S.R15
        -- 0x00023de8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00023dec LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00023df0 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00023df4 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x00023df8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00023dfc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23de0] = 8

EsoDoom.AotBlocks[0x23de4] = function(S)
        -- 0x00023de4 SW
        S.mem[(S.R8 + (96))] = S.R15
        -- 0x00023de8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00023dec LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00023df0 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00023df4 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x00023df8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00023dfc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23de4] = 7

EsoDoom.AotBlocks[0x23e00] = function(S)
        -- 0x00023e00 JAL
        S.pc = 0x18088
        return
end
EsoDoom.AotBlockInsnCounts[0x23e00] = 1

EsoDoom.AotBlocks[0x23e04] = function(S)
        -- 0x00023e04 LW
        S.R14 = S.mem[(S.R3 + (-476))] or 0
        -- 0x00023e08 LW
        S.R13 = S.mem[(S.R3 + (-716))] or 0
        -- 0x00023e0c XORI
        S.R12 = BitAnd(EsoDoom.BitXor(S.R14, 0x1), 0xFFFFFFFF)
        -- 0x00023e10 SW
        S.mem[(S.R3 + (-476))] = S.R12
        -- 0x00023e14 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00023e18 BLT
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x23e20 else S.pc = 0x23e1c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x23e04] = 6

EsoDoom.AotBlocks[0x23e1c] = function(S)
        -- 0x00023e1c BEQ
        if S.R14 == S.R15 then S.pc = 0x23e9c else S.pc = 0x23e20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23e1c] = 1

EsoDoom.AotBlocks[0x23e20] = function(S)
        -- 0x00023e20 LW
        S.R13 = S.mem[(S.R3 + (-472))] or 0
        -- 0x00023e24 LW
        S.R12 = S.mem[(S.R3 + (-468))] or 0
        -- 0x00023e28 ADDI
        S.R16 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00023e2c LUI
        S.R15 = 0x499000
        -- 0x00023e30 REM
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
        -- 0x00023e34 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00023e38 ADDI
        S.R15 = BitAnd((S.R15 + (-812)), 0xFFFFFFFF)
        -- 0x00023e3c ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00023e40 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00023e44 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00023e48 ADDI
        S.R12 = BitAnd((S.R0 + (28)), 0xFFFFFFFF)
        -- 0x00023e4c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00023e50 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x00023e54 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00023e58 SW
        S.mem[(S.R3 + (-472))] = S.R16
        -- 0x00023e5c JAL
        S.R1 = 0x23e60
        S.pc = 0x2b42c
        return
end
EsoDoom.AotBlockInsnCounts[0x23e20] = 16

EsoDoom.AotBlocks[0x23e60] = function(S)
        -- 0x00023e60 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x00023e64 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00023e68 LW
        S.R13 = S.mem[(S.R10 + (76))] or 0
        -- 0x00023e6c LW
        S.R12 = S.mem[(S.R14 + (16))] or 0
        -- 0x00023e70 LW
        S.R15 = S.mem[(S.R11 + (16))] or 0
        -- 0x00023e74 LW
        S.R14 = S.mem[(S.R10 + (100))] or 0
        -- 0x00023e78 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00023e7c SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00023e80 DIV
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
        -- 0x00023e84 LW
        S.R14 = S.mem[(S.R14 + (8))] or 0
        -- 0x00023e88 SW
        S.mem[(S.R10 + (120))] = S.R11
        -- 0x00023e8c DIV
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
        -- 0x00023e90 SW
        S.mem[(S.R10 + (124))] = S.R15
        -- 0x00023e94 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00023e98 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23e60] = 15

EsoDoom.AotBlocks[0x23e8c] = function(S)
        -- 0x00023e8c DIV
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
        -- 0x00023e90 SW
        S.mem[(S.R10 + (124))] = S.R15
        -- 0x00023e94 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00023e98 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23e8c] = 4

EsoDoom.AotBlocks[0x23e9c] = function(S)
        -- 0x00023e9c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23e9c] = 1

EsoDoom.AotBlocks[0x23ea0] = function(S)
        -- 0x00023ea0 LW
        S.R15 = S.mem[(S.R10 + (124))] or 0
        -- 0x00023ea4 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00023ea8 SW
        S.mem[(S.R10 + (124))] = S.R15
        -- 0x00023eac BEQ
        if S.R15 == S.R0 then S.pc = 0x23eb4 else S.pc = 0x23eb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23ea0] = 4

EsoDoom.AotBlocks[0x23eb0] = function(S)
        -- 0x00023eb0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23eb0] = 1

EsoDoom.AotBlocks[0x23eb4] = function(S)
        -- 0x00023eb4 JAL
        S.pc = 0x203f4
        return
end
EsoDoom.AotBlockInsnCounts[0x23eb4] = 1

EsoDoom.AotBlocks[0x23eb8] = function(S)
        -- 0x00023eb8 LW
        S.R15 = S.mem[(S.R10 + (124))] or 0
        -- 0x00023ebc ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00023ec0 SW
        S.mem[(S.R10 + (124))] = S.R15
        -- 0x00023ec4 BEQ
        if S.R15 == S.R0 then S.pc = 0x23ecc else S.pc = 0x23ec8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23eb8] = 4

EsoDoom.AotBlocks[0x23ec8] = function(S)
        -- 0x00023ec8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23ec8] = 1

EsoDoom.AotBlocks[0x23ecc] = function(S)
        -- 0x00023ecc JAL
        S.pc = 0x203f4
        return
end
EsoDoom.AotBlockInsnCounts[0x23ecc] = 1

EsoDoom.AotBlocks[0x23ed0] = function(S)
        -- 0x00023ed0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23ed0] = 1

EsoDoom.AotBlocks[0x23ed4] = function(S)
        -- 0x00023ed4 LW
        S.R12 = S.mem[(S.R10 + (24))] or 0
        -- 0x00023ed8 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00023edc ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00023ee0 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00023ee4 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00023ee8 LW
        S.R13 = S.mem[(S.R15 + (20))] or 0
        -- 0x00023eec LW
        S.R14 = S.mem[(S.R15 + (40))] or 0
        -- 0x00023ef0 LW
        S.R16 = S.mem[(S.R15 + (36))] or 0
        -- 0x00023ef4 LW
        S.R11 = S.mem[(S.R15 + (16))] or 0
        -- 0x00023ef8 BEQ
        if S.R12 == S.R10 then S.pc = 0x23f4c else S.pc = 0x23efc end
        return
end
EsoDoom.AotBlockInsnCounts[0x23ed4] = 10

EsoDoom.AotBlocks[0x23efc] = function(S)
        -- 0x00023efc ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00023f00 BNE
        if S.R12 ~= S.R10 then S.pc = 0x23f40 else S.pc = 0x23f04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23efc] = 2

EsoDoom.AotBlocks[0x23f04] = function(S)
        -- 0x00023f04 LW
        S.R17 = S.mem[(S.R13 + (0))] or 0
        -- 0x00023f08 ADD
        S.R14 = BitAnd((S.R14 + S.R17), 0xFFFFFFFF)
        -- 0x00023f0c BLT
        do local a = S.R16; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x23fa4 else S.pc = 0x23f10 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x23f04] = 3

EsoDoom.AotBlocks[0x23f10] = function(S)
        -- 0x00023f10 SW
        S.mem[(S.R13 + (0))] = S.R14
        -- 0x00023f14 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00023f18 SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x00023f1c SW
        S.mem[(S.R2 + (20))] = S.R12
        -- 0x00023f20 SW
        S.mem[(S.R2 + (16))] = S.R11
        -- 0x00023f24 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00023f28 JAL
        S.R1 = 0x23f2c
        S.pc = 0x28578
        return
end
EsoDoom.AotBlockInsnCounts[0x23f10] = 7

EsoDoom.AotBlocks[0x23f2c] = function(S)
        -- 0x00023f2c LW
        S.R12 = S.mem[(S.R2 + (20))] or 0
        -- 0x00023f30 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00023f34 LW
        S.R11 = S.mem[(S.R2 + (16))] or 0
        -- 0x00023f38 LW
        S.R17 = S.mem[(S.R2 + (24))] or 0
        -- 0x00023f3c BEQ
        if S.R10 == S.R12 then S.pc = 0x23f8c else S.pc = 0x23f40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23f2c] = 5

EsoDoom.AotBlocks[0x23f40] = function(S)
        -- 0x00023f40 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00023f44 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00023f48 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23f40] = 3

EsoDoom.AotBlocks[0x23f4c] = function(S)
        -- 0x00023f4c LW
        S.R12 = S.mem[(S.R13 + (0))] or 0
        -- 0x00023f50 SUB
        S.R14 = BitAnd((S.R12 - S.R14), 0xFFFFFFFF)
        -- 0x00023f54 BLT
        do local a = S.R14; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x24038 else S.pc = 0x23f58 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x23f4c] = 3

EsoDoom.AotBlocks[0x23f58] = function(S)
        -- 0x00023f58 SW
        S.mem[(S.R13 + (0))] = S.R14
        -- 0x00023f5c ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00023f60 SW
        S.mem[(S.R2 + (20))] = S.R12
        -- 0x00023f64 SW
        S.mem[(S.R2 + (16))] = S.R11
        -- 0x00023f68 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00023f6c JAL
        S.R1 = 0x23f70
        S.pc = 0x28578
        return
end
EsoDoom.AotBlockInsnCounts[0x23f58] = 6

EsoDoom.AotBlocks[0x23f70] = function(S)
        -- 0x00023f70 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00023f74 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00023f78 LW
        S.R11 = S.mem[(S.R2 + (16))] or 0
        -- 0x00023f7c LW
        S.R12 = S.mem[(S.R2 + (20))] or 0
        -- 0x00023f80 BNE
        if S.R10 ~= S.R15 then S.pc = 0x23f40 else S.pc = 0x23f84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23f70] = 5

EsoDoom.AotBlocks[0x23f84] = function(S)
        -- 0x00023f84 SW
        S.mem[(S.R13 + (0))] = S.R12
        -- 0x00023f88 JAL
        S.pc = 0x23f94
        return
end
EsoDoom.AotBlockInsnCounts[0x23f84] = 2

EsoDoom.AotBlocks[0x23f8c] = function(S)
        -- 0x00023f8c BEQ
        if S.R11 == S.R10 then S.pc = 0x23f40 else S.pc = 0x23f90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23f8c] = 1

EsoDoom.AotBlocks[0x23f90] = function(S)
        -- 0x00023f90 SW
        S.mem[(S.R13 + (0))] = S.R17
        -- 0x00023f94 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00023f98 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00023f9c ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00023fa0 JAL
        S.pc = 0x28578
        return
end
EsoDoom.AotBlockInsnCounts[0x23f90] = 5

EsoDoom.AotBlocks[0x23f94] = function(S)
        -- 0x00023f94 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00023f98 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00023f9c ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00023fa0 JAL
        S.pc = 0x28578
        return
end
EsoDoom.AotBlockInsnCounts[0x23f94] = 4

EsoDoom.AotBlocks[0x23fa4] = function(S)
        -- 0x00023fa4 SW
        S.mem[(S.R13 + (0))] = S.R16
        -- 0x00023fa8 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00023fac SW
        S.mem[(S.R2 + (28))] = S.R15
        -- 0x00023fb0 SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x00023fb4 SW
        S.mem[(S.R2 + (20))] = S.R12
        -- 0x00023fb8 SW
        S.mem[(S.R2 + (16))] = S.R11
        -- 0x00023fbc SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00023fc0 JAL
        S.R1 = 0x23fc4
        S.pc = 0x28578
        return
end
EsoDoom.AotBlockInsnCounts[0x23fa4] = 8

EsoDoom.AotBlocks[0x23fbc] = function(S)
        -- 0x00023fbc SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00023fc0 JAL
        S.R1 = 0x23fc4
        S.pc = 0x28578
        return
end
EsoDoom.AotBlockInsnCounts[0x23fbc] = 2

EsoDoom.AotBlocks[0x23fc4] = function(S)
        -- 0x00023fc4 LW
        S.R12 = S.mem[(S.R2 + (20))] or 0
        -- 0x00023fc8 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00023fcc LW
        S.R11 = S.mem[(S.R2 + (16))] or 0
        -- 0x00023fd0 LW
        S.R17 = S.mem[(S.R2 + (24))] or 0
        -- 0x00023fd4 LW
        S.R15 = S.mem[(S.R2 + (28))] or 0
        -- 0x00023fd8 BEQ
        if S.R10 == S.R12 then S.pc = 0x24084 else S.pc = 0x23fdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x23fc4] = 6

EsoDoom.AotBlocks[0x23fdc] = function(S)
        -- 0x00023fdc LW
        S.R13 = S.mem[(S.R15 + (20))] or 0
        -- 0x00023fe0 LW
        S.R14 = S.mem[(S.R15 + (24))] or 0
        -- 0x00023fe4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00023fe8 SW
        S.mem[(S.R13 + (76))] = S.R0
        -- 0x00023fec BEQ
        if S.R14 == S.R12 then S.pc = 0x24008 else S.pc = 0x23ff0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23fdc] = 5

EsoDoom.AotBlocks[0x23ff0] = function(S)
        -- 0x00023ff0 ADDI
        S.R12 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00023ff4 BEQ
        if S.R14 == S.R12 then S.pc = 0x24028 else S.pc = 0x23ff8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x23ff0] = 2

EsoDoom.AotBlocks[0x23ff8] = function(S)
        -- 0x00023ff8 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00023ffc ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00024000 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00024004 JAL
        S.pc = 0x39034
        return
end
EsoDoom.AotBlockInsnCounts[0x23ff8] = 4

EsoDoom.AotBlocks[0x24000] = function(S)
        -- 0x00024000 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00024004 JAL
        S.pc = 0x39034
        return
end
EsoDoom.AotBlockInsnCounts[0x24000] = 2

EsoDoom.AotBlocks[0x24008] = function(S)
        -- 0x00024008 LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002400c ADDI
        S.R14 = BitAnd((S.R0 + (11)), 0xFFFFFFFF)
        -- 0x00024010 BNE
        if S.R12 ~= S.R14 then S.pc = 0x23ff8 else S.pc = 0x24014 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24008] = 3

EsoDoom.AotBlocks[0x24014] = function(S)
        -- 0x00024014 LW
        S.R12 = S.mem[(S.R15 + (28))] or 0
        -- 0x00024018 LHU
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
        -- 0x0002401c SH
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
        -- 0x00024020 SH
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
        -- 0x00024024 JAL
        S.pc = 0x23ff8
        return
end
EsoDoom.AotBlockInsnCounts[0x24014] = 5

EsoDoom.AotBlocks[0x24028] = function(S)
        -- 0x00024028 LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002402c ADDI
        S.R14 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00024030 BNE
        if S.R12 ~= S.R14 then S.pc = 0x23ff8 else S.pc = 0x24034 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24028] = 3

EsoDoom.AotBlocks[0x24034] = function(S)
        -- 0x00024034 JAL
        S.pc = 0x24014
        return
end
EsoDoom.AotBlockInsnCounts[0x24034] = 1

EsoDoom.AotBlocks[0x24038] = function(S)
        -- 0x00024038 SW
        S.mem[(S.R13 + (0))] = S.R16
        -- 0x0002403c ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00024040 SW
        S.mem[(S.R2 + (24))] = S.R15
        -- 0x00024044 SW
        S.mem[(S.R2 + (20))] = S.R12
        -- 0x00024048 SW
        S.mem[(S.R2 + (16))] = S.R11
        -- 0x0002404c SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00024050 JAL
        S.R1 = 0x24054
        S.pc = 0x28578
        return
end
EsoDoom.AotBlockInsnCounts[0x24038] = 7

EsoDoom.AotBlocks[0x24054] = function(S)
        -- 0x00024054 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024058 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002405c LW
        S.R11 = S.mem[(S.R2 + (16))] or 0
        -- 0x00024060 LW
        S.R12 = S.mem[(S.R2 + (20))] or 0
        -- 0x00024064 LW
        S.R15 = S.mem[(S.R2 + (24))] or 0
        -- 0x00024068 BNE
        if S.R10 ~= S.R14 then S.pc = 0x23fdc else S.pc = 0x2406c end
        return
end
EsoDoom.AotBlockInsnCounts[0x24054] = 6

EsoDoom.AotBlocks[0x2406c] = function(S)
        -- 0x0002406c SW
        S.mem[(S.R13 + (0))] = S.R12
        -- 0x00024070 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00024074 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00024078 JAL
        S.R1 = 0x2407c
        S.pc = 0x28578
        return
end
EsoDoom.AotBlockInsnCounts[0x2406c] = 4

EsoDoom.AotBlocks[0x2407c] = function(S)
        -- 0x0002407c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00024080 JAL
        S.pc = 0x23fdc
        return
end
EsoDoom.AotBlockInsnCounts[0x2407c] = 2

EsoDoom.AotBlocks[0x24084] = function(S)
        -- 0x00024084 SW
        S.mem[(S.R13 + (0))] = S.R17
        -- 0x00024088 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0002408c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00024090 JAL
        S.R1 = 0x24094
        S.pc = 0x28578
        return
end
EsoDoom.AotBlockInsnCounts[0x24084] = 4

EsoDoom.AotBlocks[0x24094] = function(S)
        -- 0x00024094 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00024098 JAL
        S.pc = 0x23fdc
        return
end
EsoDoom.AotBlockInsnCounts[0x24094] = 2

EsoDoom.AotBlocks[0x2409c] = function(S)
        -- 0x0002409c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000240a0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000240a4 BEQ
        if S.R14 == S.R0 then S.pc = 0x240e8 else S.pc = 0x240a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2409c] = 3

EsoDoom.AotBlocks[0x240a8] = function(S)
        -- 0x000240a8 ADDI
        S.R17 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000240ac BEQ
        if S.R14 == S.R17 then S.pc = 0x240c0 else S.pc = 0x240b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x240a8] = 2

EsoDoom.AotBlocks[0x240b0] = function(S)
        -- 0x000240b0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000240b4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000240b8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000240bc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x240b0] = 4

EsoDoom.AotBlocks[0x240b4] = function(S)
        -- 0x000240b4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000240b8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000240bc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x240b4] = 3

EsoDoom.AotBlocks[0x240c0] = function(S)
        -- 0x000240c0 ADDI
        S.R17 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000240c4 BEQ
        if S.R15 == S.R17 then S.pc = 0x2419c else S.pc = 0x240c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x240c0] = 2

EsoDoom.AotBlocks[0x240c8] = function(S)
        -- 0x000240c8 BNE
        if S.R15 ~= S.R14 then S.pc = 0x240b0 else S.pc = 0x240cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x240c8] = 1

EsoDoom.AotBlocks[0x240cc] = function(S)
        -- 0x000240cc LW
        S.R17 = S.mem[(S.R10 + (4))] or 0
        -- 0x000240d0 ADD
        S.R14 = BitAnd((S.R17 + S.R11), 0xFFFFFFFF)
        -- 0x000240d4 BLT
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x242b0 else S.pc = 0x240d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x240cc] = 3

EsoDoom.AotBlocks[0x240d8] = function(S)
        -- 0x000240d8 SW
        S.mem[(S.R10 + (4))] = S.R14
        -- 0x000240dc ADDI
        S.R11 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000240e0 JAL
        S.R1 = 0x240e4
        S.pc = 0x28578
        return
end
EsoDoom.AotBlockInsnCounts[0x240d8] = 3

EsoDoom.AotBlocks[0x240e4] = function(S)
        -- 0x000240e4 JAL
        S.pc = 0x240b0
        return
end
EsoDoom.AotBlockInsnCounts[0x240e4] = 1

EsoDoom.AotBlocks[0x240e8] = function(S)
        -- 0x000240e8 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000240ec BEQ
        if S.R15 == S.R14 then S.pc = 0x24150 else S.pc = 0x240f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x240e8] = 2

EsoDoom.AotBlocks[0x240f0] = function(S)
        -- 0x000240f0 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000240f4 BNE
        if S.R15 ~= S.R14 then S.pc = 0x240b0 else S.pc = 0x240f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x240f0] = 2

EsoDoom.AotBlocks[0x240f8] = function(S)
        -- 0x000240f8 LW
        S.R17 = S.mem[(S.R10 + (0))] or 0
        -- 0x000240fc SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00024100 ADD
        S.R14 = BitAnd((S.R17 + S.R11), 0xFFFFFFFF)
        -- 0x00024104 SW
        S.mem[(S.R2 + (8))] = S.R17
        -- 0x00024108 BLT
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x241f4 else S.pc = 0x2410c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x240f8] = 5

EsoDoom.AotBlocks[0x2410c] = function(S)
        -- 0x0002410c ADDI
        S.R11 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00024110 SW
        S.mem[(S.R10 + (0))] = S.R14
        -- 0x00024114 SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x00024118 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x0002411c JAL
        S.R1 = 0x24120
        S.pc = 0x28578
        return
end
EsoDoom.AotBlockInsnCounts[0x2410c] = 5

EsoDoom.AotBlocks[0x24120] = function(S)
        -- 0x00024120 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00024124 LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x00024128 LW
        S.R16 = S.mem[(S.R2 + (4))] or 0
        -- 0x0002412c LW
        S.R17 = S.mem[(S.R2 + (8))] or 0
        -- 0x00024130 BNE
        if S.R10 ~= S.R15 then S.pc = 0x240b0 else S.pc = 0x24134 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24120] = 5

EsoDoom.AotBlocks[0x24134] = function(S)
        -- 0x00024134 BEQ
        if S.R13 == S.R10 then S.pc = 0x24148 else S.pc = 0x24138 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24134] = 1

EsoDoom.AotBlocks[0x24138] = function(S)
        -- 0x00024138 SW
        S.mem[(S.R16 + (0))] = S.R17
        -- 0x0002413c ADDI
        S.R11 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00024140 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00024144 JAL
        S.R1 = 0x24148
        S.pc = 0x28578
        return
end
EsoDoom.AotBlockInsnCounts[0x24138] = 4

EsoDoom.AotBlocks[0x24148] = function(S)
        -- 0x00024148 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002414c JAL
        S.pc = 0x240b4
        return
end
EsoDoom.AotBlockInsnCounts[0x24148] = 2

EsoDoom.AotBlocks[0x24150] = function(S)
        -- 0x00024150 LW
        S.R14 = S.mem[(S.R10 + (0))] or 0
        -- 0x00024154 SUB
        S.R15 = BitAnd((S.R14 - S.R11), 0xFFFFFFFF)
        -- 0x00024158 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0002415c BLT
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x24274 else S.pc = 0x24160 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x24150] = 4

EsoDoom.AotBlocks[0x24160] = function(S)
        -- 0x00024160 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x00024164 ADDI
        S.R11 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00024168 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x0002416c SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x00024170 JAL
        S.R1 = 0x24174
        S.pc = 0x28578
        return
end
EsoDoom.AotBlockInsnCounts[0x24160] = 5

EsoDoom.AotBlocks[0x24174] = function(S)
        -- 0x00024174 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024178 LW
        S.R16 = S.mem[(S.R2 + (4))] or 0
        -- 0x0002417c LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00024180 BNE
        if S.R10 ~= S.R15 then S.pc = 0x240b0 else S.pc = 0x24184 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24174] = 4

EsoDoom.AotBlocks[0x24184] = function(S)
        -- 0x00024184 LW
        S.R11 = S.mem[(S.R2 + (0))] or 0
        -- 0x00024188 SW
        S.mem[(S.R16 + (0))] = S.R14
        -- 0x0002418c ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00024190 JAL
        S.R1 = 0x24194
        S.pc = 0x28578
        return
end
EsoDoom.AotBlockInsnCounts[0x24184] = 4

EsoDoom.AotBlocks[0x24194] = function(S)
        -- 0x00024194 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024198 JAL
        S.pc = 0x240b4
        return
end
EsoDoom.AotBlockInsnCounts[0x24194] = 2

EsoDoom.AotBlocks[0x2419c] = function(S)
        -- 0x0002419c LW
        S.R17 = S.mem[(S.R10 + (4))] or 0
        -- 0x000241a0 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x000241a4 SUB
        S.R15 = BitAnd((S.R17 - S.R11), 0xFFFFFFFF)
        -- 0x000241a8 SW
        S.mem[(S.R2 + (8))] = S.R17
        -- 0x000241ac BLT
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x24238 else S.pc = 0x241b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2419c] = 5

EsoDoom.AotBlocks[0x241b0] = function(S)
        -- 0x000241b0 ADDI
        S.R11 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000241b4 SW
        S.mem[(S.R10 + (4))] = S.R15
        -- 0x000241b8 SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x000241bc SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x000241c0 JAL
        S.R1 = 0x241c4
        S.pc = 0x28578
        return
end
EsoDoom.AotBlockInsnCounts[0x241b0] = 5

EsoDoom.AotBlocks[0x241c4] = function(S)
        -- 0x000241c4 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x000241c8 LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x000241cc LW
        S.R16 = S.mem[(S.R2 + (4))] or 0
        -- 0x000241d0 LW
        S.R17 = S.mem[(S.R2 + (8))] or 0
        -- 0x000241d4 BNE
        if S.R10 ~= S.R14 then S.pc = 0x240b0 else S.pc = 0x241d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x241c4] = 5

EsoDoom.AotBlocks[0x241d8] = function(S)
        -- 0x000241d8 BEQ
        if S.R13 == S.R10 then S.pc = 0x24148 else S.pc = 0x241dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x241d8] = 1

EsoDoom.AotBlocks[0x241dc] = function(S)
        -- 0x000241dc SW
        S.mem[(S.R16 + (4))] = S.R17
        -- 0x000241e0 ADDI
        S.R11 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000241e4 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x000241e8 JAL
        S.R1 = 0x241ec
        S.pc = 0x28578
        return
end
EsoDoom.AotBlockInsnCounts[0x241dc] = 4

EsoDoom.AotBlocks[0x241ec] = function(S)
        -- 0x000241ec ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000241f0 JAL
        S.pc = 0x240b4
        return
end
EsoDoom.AotBlockInsnCounts[0x241ec] = 2

EsoDoom.AotBlocks[0x241f4] = function(S)
        -- 0x000241f4 SW
        S.mem[(S.R10 + (0))] = S.R12
        -- 0x000241f8 ADDI
        S.R11 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000241fc SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x00024200 SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x00024204 JAL
        S.R1 = 0x24208
        S.pc = 0x28578
        return
end
EsoDoom.AotBlockInsnCounts[0x241f4] = 5

EsoDoom.AotBlocks[0x24208] = function(S)
        -- 0x00024208 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002420c LW
        S.R16 = S.mem[(S.R2 + (4))] or 0
        -- 0x00024210 LW
        S.R17 = S.mem[(S.R2 + (8))] or 0
        -- 0x00024214 BEQ
        if S.R10 == S.R15 then S.pc = 0x24220 else S.pc = 0x24218 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24208] = 4

EsoDoom.AotBlocks[0x24218] = function(S)
        -- 0x00024218 ADDI
        S.R10 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0002421c JAL
        S.pc = 0x240b4
        return
end
EsoDoom.AotBlockInsnCounts[0x24218] = 2

EsoDoom.AotBlocks[0x24220] = function(S)
        -- 0x00024220 LW
        S.R11 = S.mem[(S.R2 + (0))] or 0
        -- 0x00024224 SW
        S.mem[(S.R16 + (0))] = S.R17
        -- 0x00024228 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0002422c JAL
        S.R1 = 0x24230
        S.pc = 0x28578
        return
end
EsoDoom.AotBlockInsnCounts[0x24220] = 4

EsoDoom.AotBlocks[0x24230] = function(S)
        -- 0x00024230 ADDI
        S.R10 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00024234 JAL
        S.pc = 0x240b4
        return
end
EsoDoom.AotBlockInsnCounts[0x24230] = 2

EsoDoom.AotBlocks[0x24238] = function(S)
        -- 0x00024238 SW
        S.mem[(S.R10 + (4))] = S.R12
        -- 0x0002423c ADDI
        S.R11 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00024240 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x00024244 SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x00024248 JAL
        S.R1 = 0x2424c
        S.pc = 0x28578
        return
end
EsoDoom.AotBlockInsnCounts[0x24238] = 5

EsoDoom.AotBlocks[0x2424c] = function(S)
        -- 0x0002424c LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x00024250 LW
        S.R16 = S.mem[(S.R2 + (4))] or 0
        -- 0x00024254 LW
        S.R17 = S.mem[(S.R2 + (8))] or 0
        -- 0x00024258 BNE
        if S.R10 ~= S.R14 then S.pc = 0x24218 else S.pc = 0x2425c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2424c] = 4

EsoDoom.AotBlocks[0x2425c] = function(S)
        -- 0x0002425c LW
        S.R11 = S.mem[(S.R2 + (0))] or 0
        -- 0x00024260 SW
        S.mem[(S.R16 + (4))] = S.R17
        -- 0x00024264 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00024268 JAL
        S.R1 = 0x2426c
        S.pc = 0x28578
        return
end
EsoDoom.AotBlockInsnCounts[0x2425c] = 4

EsoDoom.AotBlocks[0x2426c] = function(S)
        -- 0x0002426c ADDI
        S.R10 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00024270 JAL
        S.pc = 0x240b4
        return
end
EsoDoom.AotBlockInsnCounts[0x2426c] = 2

EsoDoom.AotBlocks[0x24274] = function(S)
        -- 0x00024274 SW
        S.mem[(S.R10 + (0))] = S.R12
        -- 0x00024278 ADDI
        S.R11 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0002427c SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x00024280 SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x00024284 JAL
        S.R1 = 0x24288
        S.pc = 0x28578
        return
end
EsoDoom.AotBlockInsnCounts[0x24274] = 5

EsoDoom.AotBlocks[0x24288] = function(S)
        -- 0x00024288 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002428c LW
        S.R16 = S.mem[(S.R2 + (4))] or 0
        -- 0x00024290 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00024294 BNE
        if S.R10 ~= S.R15 then S.pc = 0x24218 else S.pc = 0x24298 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24288] = 4

EsoDoom.AotBlocks[0x24298] = function(S)
        -- 0x00024298 LW
        S.R11 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002429c SW
        S.mem[(S.R16 + (0))] = S.R14
        -- 0x000242a0 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x000242a4 JAL
        S.R1 = 0x242a8
        S.pc = 0x28578
        return
end
EsoDoom.AotBlockInsnCounts[0x24298] = 4

EsoDoom.AotBlocks[0x242a8] = function(S)
        -- 0x000242a8 ADDI
        S.R10 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000242ac JAL
        S.pc = 0x240b4
        return
end
EsoDoom.AotBlockInsnCounts[0x242a8] = 2

EsoDoom.AotBlocks[0x242b0] = function(S)
        -- 0x000242b0 SW
        S.mem[(S.R10 + (4))] = S.R12
        -- 0x000242b4 ADDI
        S.R11 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000242b8 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000242bc SW
        S.mem[(S.R2 + (8))] = S.R17
        -- 0x000242c0 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x000242c4 SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x000242c8 JAL
        S.R1 = 0x242cc
        S.pc = 0x28578
        return
end
EsoDoom.AotBlockInsnCounts[0x242b0] = 7

EsoDoom.AotBlocks[0x242cc] = function(S)
        -- 0x000242cc LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000242d0 LW
        S.R16 = S.mem[(S.R2 + (4))] or 0
        -- 0x000242d4 LW
        S.R17 = S.mem[(S.R2 + (8))] or 0
        -- 0x000242d8 BEQ
        if S.R10 == S.R15 then S.pc = 0x2425c else S.pc = 0x242dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x242cc] = 4

EsoDoom.AotBlocks[0x242dc] = function(S)
        -- 0x000242dc ADDI
        S.R10 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000242e0 JAL
        S.pc = 0x240b4
        return
end
EsoDoom.AotBlockInsnCounts[0x242dc] = 2

EsoDoom.AotBlocks[0x242e4] = function(S)
        -- 0x000242e4 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x000242e8 LUI
        S.R15 = 0x6b000
        -- 0x000242ec SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x000242f0 SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x000242f4 ADDI
        S.R15 = BitAnd((S.R15 + (-12)), 0xFFFFFFFF)
        -- 0x000242f8 SLLI
        S.R23 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x000242fc LUI
        S.R22 = 0x24000
        -- 0x00024300 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x00024304 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x00024308 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x0002430c SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x00024310 SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x00024314 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x00024318 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x0002431c SW
        S.mem[(S.R2 + (24))] = S.R24
        -- 0x00024320 ADDI
        S.R21 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00024324 ADD
        S.R23 = BitAnd((S.R23 + S.R15), 0xFFFFFFFF)
        -- 0x00024328 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002432c ADDI
        S.R22 = BitAnd((S.R22 + (-300)), 0xFFFFFFFF)
        -- 0x00024330 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024334 ADDI
        S.R8 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00024338 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002433c ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00024340 JAL
        S.R1 = 0x24344
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x242e4] = 24

EsoDoom.AotBlocks[0x24338] = function(S)
        -- 0x00024338 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002433c ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00024340 JAL
        S.R1 = 0x24344
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x24338] = 3

EsoDoom.AotBlocks[0x24344] = function(S)
        -- 0x00024344 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024348 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x243f8 else S.pc = 0x2434c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x24344] = 2

EsoDoom.AotBlocks[0x2434c] = function(S)
        -- 0x0002434c ADDI
        S.R15 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x00024350 MUL
        do local a = S.R8; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00024354 LW
        S.R9 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00024358 ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x0002435c LW
        S.R15 = S.mem[(S.R9 + (76))] or 0
        -- 0x00024360 BNE
        if S.R15 ~= S.R0 then S.pc = 0x24338 else S.pc = 0x24364 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2434c] = 6

EsoDoom.AotBlocks[0x24364] = function(S)
        -- 0x00024364 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024368 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0002436c ADDI
        S.R10 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00024370 JAL
        S.R1 = 0x24374
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x24364] = 4

EsoDoom.AotBlocks[0x24374] = function(S)
        -- 0x00024374 ADDI
        S.R24 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024378 JAL
        S.R1 = 0x2437c
        S.pc = 0x39014
        return
end
EsoDoom.AotBlockInsnCounts[0x24374] = 2

EsoDoom.AotBlocks[0x2437c] = function(S)
        -- 0x0002437c SW
        S.mem[(S.R9 + (76))] = S.R24
        -- 0x00024380 SW
        S.mem[(S.R24 + (8))] = S.R22
        -- 0x00024384 SW
        S.mem[(S.R24 + (12))] = S.R21
        -- 0x00024388 SW
        S.mem[(S.R24 + (16))] = S.R0
        -- 0x0002438c ADDI
        S.R15 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x00024390 BLTU
        if S.R15 < S.R21 then S.pc = 0x243e0 else S.pc = 0x24394 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2437c] = 6

EsoDoom.AotBlocks[0x24394] = function(S)
        -- 0x00024394 LW
        S.R15 = S.mem[(S.R23 + (0))] or 0
        -- 0x00024398 JALR
        do local t = S.R15 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24394] = 2

EsoDoom.AotBlocks[0x2439c] = function(S)
        -- 0x0002439c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000243a0 SW
        S.mem[(S.R24 + (16))] = S.R15
        -- 0x000243a4 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000243a8 LUI
        S.R15 = 0x10000
        -- 0x000243ac SW
        S.mem[(S.R24 + (24))] = S.R14
        -- 0x000243b0 SW
        S.mem[(S.R24 + (20))] = S.R9
        -- 0x000243b4 SW
        S.mem[(S.R24 + (40))] = S.R15
        -- 0x000243b8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000243bc JAL
        S.R1 = 0x243c0
        S.pc = 0x35b30
        return
end
EsoDoom.AotBlockInsnCounts[0x2439c] = 9

EsoDoom.AotBlocks[0x243a4] = function(S)
        -- 0x000243a4 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000243a8 LUI
        S.R15 = 0x10000
        -- 0x000243ac SW
        S.mem[(S.R24 + (24))] = S.R14
        -- 0x000243b0 SW
        S.mem[(S.R24 + (20))] = S.R9
        -- 0x000243b4 SW
        S.mem[(S.R24 + (40))] = S.R15
        -- 0x000243b8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000243bc JAL
        S.R1 = 0x243c0
        S.pc = 0x35b30
        return
end
EsoDoom.AotBlockInsnCounts[0x243a4] = 7

EsoDoom.AotBlocks[0x243c0] = function(S)
        -- 0x000243c0 LW
        S.R14 = S.mem[(S.R9 + (4))] or 0
        -- 0x000243c4 BGE
        do local a = S.R10; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x243cc else S.pc = 0x243c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x243c0] = 2

EsoDoom.AotBlocks[0x243c8] = function(S)
        -- 0x000243c8 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000243cc ADDI
        S.R15 = BitAnd((S.R21 + (-9)), 0xFFFFFFFF)
        -- 0x000243d0 SLTIU
        S.R15 = (S.R15 < 0x1) and 1 or 0
        -- 0x000243d4 SLLI
        S.R15 = BitAnd((S.R15 * 524288), 0xFFFFFFFF)
        -- 0x000243d8 SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x000243dc SW
        S.mem[(S.R24 + (36))] = S.R14
        -- 0x000243e0 ADDI
        S.R18 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000243e4 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000243e8 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000243ec JAL
        S.R1 = 0x243f0
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x243c8] = 10

EsoDoom.AotBlocks[0x243cc] = function(S)
        -- 0x000243cc ADDI
        S.R15 = BitAnd((S.R21 + (-9)), 0xFFFFFFFF)
        -- 0x000243d0 SLTIU
        S.R15 = (S.R15 < 0x1) and 1 or 0
        -- 0x000243d4 SLLI
        S.R15 = BitAnd((S.R15 * 524288), 0xFFFFFFFF)
        -- 0x000243d8 SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x000243dc SW
        S.mem[(S.R24 + (36))] = S.R14
        -- 0x000243e0 ADDI
        S.R18 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000243e4 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000243e8 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000243ec JAL
        S.R1 = 0x243f0
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x243cc] = 9

EsoDoom.AotBlocks[0x243e0] = function(S)
        -- 0x000243e0 ADDI
        S.R18 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000243e4 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000243e8 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000243ec JAL
        S.R1 = 0x243f0
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x243e0] = 4

EsoDoom.AotBlocks[0x243e4] = function(S)
        -- 0x000243e4 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000243e8 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000243ec JAL
        S.R1 = 0x243f0
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x243e4] = 3

EsoDoom.AotBlocks[0x243f0] = function(S)
        -- 0x000243f0 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000243f4 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2434c else S.pc = 0x243f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x243f0] = 2

EsoDoom.AotBlocks[0x243f8] = function(S)
        -- 0x000243f8 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x000243fc LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00024400 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00024404 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00024408 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002440c LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00024410 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00024414 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00024418 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002441c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00024420 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00024424 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00024428 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x243f8] = 13

EsoDoom.AotBlocks[0x2442c] = function(S)
        -- 0x0002442c LW
        S.R15 = S.mem[(S.R9 + (80))] or 0
        -- 0x00024430 SW
        S.mem[(S.R2 + (20))] = S.R25
        -- 0x00024434 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024438 LUI
        S.R14 = 0x10000
        -- 0x0002443c SW
        S.mem[(S.R24 + (20))] = S.R9
        -- 0x00024440 SW
        S.mem[(S.R24 + (24))] = S.R13
        -- 0x00024444 SW
        S.mem[(S.R24 + (40))] = S.R14
        -- 0x00024448 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x24dbc else S.pc = 0x2444c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2442c] = 8

EsoDoom.AotBlocks[0x2444c] = function(S)
        -- 0x0002444c LUI
        S.R15 = 0x80000000
        -- 0x00024450 ADDI
        S.R25 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00024454 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024458 JAL
        S.pc = 0x24468
        return
end
EsoDoom.AotBlockInsnCounts[0x2444c] = 4

EsoDoom.AotBlocks[0x2445c] = function(S)
        -- 0x0002445c LW
        S.R15 = S.mem[(S.R9 + (80))] or 0
        -- 0x00024460 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x00024464 BGE
        do local a = S.R18; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x244e4 else S.pc = 0x24468 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2445c] = 3

EsoDoom.AotBlocks[0x24468] = function(S)
        -- 0x00024468 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002446c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00024470 JAL
        S.R1 = 0x24474
        S.pc = 0x358e4
        return
end
EsoDoom.AotBlockInsnCounts[0x24468] = 3

EsoDoom.AotBlocks[0x24474] = function(S)
        -- 0x00024474 BEQ
        if S.R10 == S.R0 then S.pc = 0x2445c else S.pc = 0x24478 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24474] = 1

EsoDoom.AotBlocks[0x24478] = function(S)
        -- 0x00024478 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002447c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00024480 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00024484 JAL
        S.R1 = 0x24488
        S.pc = 0x35858
        return
end
EsoDoom.AotBlockInsnCounts[0x24478] = 4

EsoDoom.AotBlocks[0x24488] = function(S)
        -- 0x00024488 LH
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
        -- 0x0002448c BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x244a8 else S.pc = 0x24490 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x24488] = 2

EsoDoom.AotBlocks[0x24490] = function(S)
        -- 0x00024490 LW
        S.R14 = S.mem[(S.R3 + (-24))] or 0
        -- 0x00024494 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00024498 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0002449c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000244a0 BGE
        do local a = S.R15; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x244a8 else S.pc = 0x244a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x24490] = 5

EsoDoom.AotBlocks[0x244a4] = function(S)
        -- 0x000244a4 ADDI
        S.R25 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000244a8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000244ac ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000244b0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000244b4 JAL
        S.R1 = 0x244b8
        S.pc = 0x35858
        return
end
EsoDoom.AotBlockInsnCounts[0x244a4] = 5

EsoDoom.AotBlocks[0x244a8] = function(S)
        -- 0x000244a8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000244ac ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000244b0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000244b4 JAL
        S.R1 = 0x244b8
        S.pc = 0x35858
        return
end
EsoDoom.AotBlockInsnCounts[0x244a8] = 4

EsoDoom.AotBlocks[0x244b8] = function(S)
        -- 0x000244b8 LH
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
        -- 0x000244bc BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2445c else S.pc = 0x244c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x244b8] = 2

EsoDoom.AotBlocks[0x244c0] = function(S)
        -- 0x000244c0 LW
        S.R14 = S.mem[(S.R3 + (-24))] or 0
        -- 0x000244c4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000244c8 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000244cc LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000244d0 BGE
        do local a = S.R15; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2445c else S.pc = 0x244d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x244c0] = 5

EsoDoom.AotBlocks[0x244d0] = function(S)
        -- 0x000244d0 BGE
        do local a = S.R15; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2445c else S.pc = 0x244d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x244d0] = 1

EsoDoom.AotBlocks[0x244d4] = function(S)
        -- 0x000244d4 ADDI
        S.R25 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000244d8 LW
        S.R15 = S.mem[(S.R9 + (80))] or 0
        -- 0x000244dc ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x000244e0 BLT
        do local a = S.R18; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x24468 else S.pc = 0x244e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x244d4] = 4

EsoDoom.AotBlocks[0x244e4] = function(S)
        -- 0x000244e4 LW
        S.R9 = S.mem[(S.R24 + (20))] or 0
        -- 0x000244e8 LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x000244ec ADDI
        S.R18 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000244f0 ADD
        S.R15 = BitAnd((S.R15 + S.R25), 0xFFFFFFFF)
        -- 0x000244f4 SW
        S.mem[(S.R24 + (36))] = S.R15
        -- 0x000244f8 LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x000244fc JAL
        S.pc = 0x243e4
        return
end
EsoDoom.AotBlockInsnCounts[0x244e4] = 7

EsoDoom.AotBlocks[0x244e8] = function(S)
        -- 0x000244e8 LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x000244ec ADDI
        S.R18 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000244f0 ADD
        S.R15 = BitAnd((S.R15 + S.R25), 0xFFFFFFFF)
        -- 0x000244f4 SW
        S.mem[(S.R24 + (36))] = S.R15
        -- 0x000244f8 LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x000244fc JAL
        S.pc = 0x243e4
        return
end
EsoDoom.AotBlockInsnCounts[0x244e8] = 6

EsoDoom.AotBlocks[0x24500] = function(S)
        -- 0x00024500 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00024504 SW
        S.mem[(S.R24 + (24))] = S.R15
        -- 0x00024508 LUI
        S.R15 = 0x10000
        -- 0x0002450c SW
        S.mem[(S.R24 + (40))] = S.R15
        -- 0x00024510 SW
        S.mem[(S.R24 + (20))] = S.R9
        -- 0x00024514 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00024518 JAL
        S.R1 = 0x2451c
        S.pc = 0x3593c
        return
end
EsoDoom.AotBlockInsnCounts[0x24500] = 7

EsoDoom.AotBlocks[0x2451c] = function(S)
        -- 0x0002451c LHU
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
        -- 0x00024520 LW
        S.R15 = S.mem[(S.R9 + (80))] or 0
        -- 0x00024524 SW
        S.mem[(S.R24 + (36))] = S.R10
        -- 0x00024528 SH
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
        -- 0x0002452c ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024530 BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x24544 else S.pc = 0x24534 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2451c] = 6

EsoDoom.AotBlocks[0x24534] = function(S)
        -- 0x00024534 JAL
        S.pc = 0x243e0
        return
end
EsoDoom.AotBlockInsnCounts[0x24534] = 1

EsoDoom.AotBlocks[0x24538] = function(S)
        -- 0x00024538 LW
        S.R15 = S.mem[(S.R9 + (80))] or 0
        -- 0x0002453c ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x00024540 BGE
        do local a = S.R18; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x243e0 else S.pc = 0x24544 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x24538] = 3

EsoDoom.AotBlocks[0x24544] = function(S)
        -- 0x00024544 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00024548 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002454c JAL
        S.R1 = 0x24550
        S.pc = 0x358e4
        return
end
EsoDoom.AotBlockInsnCounts[0x24544] = 3

EsoDoom.AotBlocks[0x24550] = function(S)
        -- 0x00024550 BEQ
        if S.R10 == S.R0 then S.pc = 0x24538 else S.pc = 0x24554 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24550] = 1

EsoDoom.AotBlocks[0x24554] = function(S)
        -- 0x00024554 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024558 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002455c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00024560 JAL
        S.R1 = 0x24564
        S.pc = 0x35858
        return
end
EsoDoom.AotBlockInsnCounts[0x24554] = 4

EsoDoom.AotBlocks[0x24564] = function(S)
        -- 0x00024564 LW
        S.R14 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00024568 LW
        S.R15 = S.mem[(S.R10 + (16))] or 0
        -- 0x0002456c SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00024570 LUI
        S.R14 = 0xba2e9000
        -- 0x00024574 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x00024578 ADDI
        S.R14 = BitAnd((S.R14 + (-1117)), 0xFFFFFFFF)
        -- 0x0002457c MUL
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00024580 BEQ
        if S.R15 == S.R8 then S.pc = 0x24b18 else S.pc = 0x24584 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24564] = 8

EsoDoom.AotBlocks[0x24584] = function(S)
        -- 0x00024584 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024588 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002458c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00024590 JAL
        S.R1 = 0x24594
        S.pc = 0x3589c
        return
end
EsoDoom.AotBlockInsnCounts[0x24584] = 4

EsoDoom.AotBlocks[0x24588] = function(S)
        -- 0x00024588 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002458c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00024590 JAL
        S.R1 = 0x24594
        S.pc = 0x3589c
        return
end
EsoDoom.AotBlockInsnCounts[0x24588] = 3

EsoDoom.AotBlocks[0x24594] = function(S)
        -- 0x00024594 LW
        S.R14 = S.mem[(S.R10 + (0))] or 0
        -- 0x00024598 LW
        S.R15 = S.mem[(S.R24 + (36))] or 0
        -- 0x0002459c ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000245a0 BNE
        if S.R14 ~= S.R15 then S.pc = 0x24538 else S.pc = 0x245a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24594] = 4

EsoDoom.AotBlocks[0x245a4] = function(S)
        -- 0x000245a4 LHU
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
        -- 0x000245a8 LH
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
        -- 0x000245ac ADDI
        S.R18 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000245b0 SH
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
        -- 0x000245b4 SW
        S.mem[(S.R24 + (28))] = S.R15
        -- 0x000245b8 JAL
        S.pc = 0x243e4
        return
end
EsoDoom.AotBlockInsnCounts[0x245a4] = 6

EsoDoom.AotBlocks[0x245bc] = function(S)
        -- 0x000245bc LUI
        S.R18 = 0x40000
        -- 0x000245c0 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000245c4 SW
        S.mem[(S.R24 + (24))] = S.R15
        -- 0x000245c8 SW
        S.mem[(S.R24 + (20))] = S.R9
        -- 0x000245cc SW
        S.mem[(S.R24 + (40))] = S.R18
        -- 0x000245d0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000245d4 JAL
        S.R1 = 0x245d8
        S.pc = 0x35994
        return
end
EsoDoom.AotBlockInsnCounts[0x245bc] = 7

EsoDoom.AotBlocks[0x245c0] = function(S)
        -- 0x000245c0 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000245c4 SW
        S.mem[(S.R24 + (24))] = S.R15
        -- 0x000245c8 SW
        S.mem[(S.R24 + (20))] = S.R9
        -- 0x000245cc SW
        S.mem[(S.R24 + (40))] = S.R18
        -- 0x000245d0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000245d4 JAL
        S.R1 = 0x245d8
        S.pc = 0x35994
        return
end
EsoDoom.AotBlockInsnCounts[0x245c0] = 6

EsoDoom.AotBlocks[0x245d8] = function(S)
        -- 0x000245d8 LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x000245dc SW
        S.mem[(S.R24 + (36))] = S.R10
        -- 0x000245e0 BEQ
        if S.R10 == S.R15 then S.pc = 0x243e0 else S.pc = 0x245e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x245d8] = 3

EsoDoom.AotBlocks[0x245e4] = function(S)
        -- 0x000245e4 LUI
        S.R9 = 0x80000
        -- 0x000245e8 ADD
        S.R10 = BitAnd((S.R10 + S.R9), 0xFFFFFFFF)
        -- 0x000245ec ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000245f0 SW
        S.mem[(S.R24 + (36))] = S.R10
        -- 0x000245f4 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000245f8 JAL
        S.R1 = 0x245fc
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x245e4] = 6

EsoDoom.AotBlocks[0x245fc] = function(S)
        -- 0x000245fc ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024600 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x24b20 else S.pc = 0x24604 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x245fc] = 2

EsoDoom.AotBlocks[0x24604] = function(S)
        -- 0x00024604 ADDI
        S.R15 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x00024608 MUL
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0002460c LW
        S.R24 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00024610 ADD
        S.R24 = BitAnd((S.R24 + S.R14), 0xFFFFFFFF)
        -- 0x00024614 LW
        S.R14 = S.mem[(S.R24 + (76))] or 0
        -- 0x00024618 BEQ
        if S.R14 == S.R0 then S.pc = 0x24d54 else S.pc = 0x2461c end
        return
end
EsoDoom.AotBlockInsnCounts[0x24604] = 6

EsoDoom.AotBlocks[0x2461c] = function(S)
        -- 0x0002461c ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024620 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00024624 JAL
        S.R1 = 0x24628
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x2461c] = 3

EsoDoom.AotBlocks[0x24628] = function(S)
        -- 0x00024628 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002462c BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x24b20 else S.pc = 0x24630 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x24628] = 2

EsoDoom.AotBlocks[0x24630] = function(S)
        -- 0x00024630 ADDI
        S.R15 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x00024634 MUL
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00024638 LW
        S.R9 = S.mem[(S.R3 + (-192))] or 0
        -- 0x0002463c ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00024640 LW
        S.R15 = S.mem[(S.R9 + (76))] or 0
        -- 0x00024644 BNE
        if S.R15 ~= S.R0 then S.pc = 0x243e0 else S.pc = 0x24648 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24630] = 6

EsoDoom.AotBlocks[0x24648] = function(S)
        -- 0x00024648 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002464c ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00024650 ADDI
        S.R10 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00024654 JAL
        S.R1 = 0x24658
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x24648] = 4

EsoDoom.AotBlocks[0x24658] = function(S)
        -- 0x00024658 ADDI
        S.R24 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002465c JAL
        S.R1 = 0x24660
        S.pc = 0x39014
        return
end
EsoDoom.AotBlockInsnCounts[0x24658] = 2

EsoDoom.AotBlocks[0x24660] = function(S)
        -- 0x00024660 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00024664 SW
        S.mem[(S.R9 + (76))] = S.R24
        -- 0x00024668 SW
        S.mem[(S.R24 + (8))] = S.R22
        -- 0x0002466c SW
        S.mem[(S.R24 + (16))] = S.R0
        -- 0x00024670 SW
        S.mem[(S.R24 + (12))] = S.R15
        -- 0x00024674 JAL
        S.pc = 0x245c0
        return
end
EsoDoom.AotBlockInsnCounts[0x24660] = 6

EsoDoom.AotBlocks[0x24678] = function(S)
        -- 0x00024678 ADDI
        S.R18 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x0002467c ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00024680 SW
        S.mem[(S.R24 + (24))] = S.R15
        -- 0x00024684 LUI
        S.R15 = 0x10000
        -- 0x00024688 SW
        S.mem[(S.R24 + (40))] = S.R15
        -- 0x0002468c SW
        S.mem[(S.R24 + (20))] = S.R9
        -- 0x00024690 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00024694 JAL
        S.R1 = 0x24698
        S.pc = 0x35994
        return
end
EsoDoom.AotBlockInsnCounts[0x24678] = 8

EsoDoom.AotBlocks[0x2467c] = function(S)
        -- 0x0002467c ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00024680 SW
        S.mem[(S.R24 + (24))] = S.R15
        -- 0x00024684 LUI
        S.R15 = 0x10000
        -- 0x00024688 SW
        S.mem[(S.R24 + (40))] = S.R15
        -- 0x0002468c SW
        S.mem[(S.R24 + (20))] = S.R9
        -- 0x00024690 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00024694 JAL
        S.R1 = 0x24698
        S.pc = 0x35994
        return
end
EsoDoom.AotBlockInsnCounts[0x2467c] = 7

EsoDoom.AotBlocks[0x24698] = function(S)
        -- 0x00024698 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002469c SW
        S.mem[(S.R24 + (36))] = S.R10
        -- 0x000246a0 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000246a4 JAL
        S.R1 = 0x246a8
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x24698] = 4

EsoDoom.AotBlocks[0x246a8] = function(S)
        -- 0x000246a8 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000246ac BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x24b20 else S.pc = 0x246b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x246a8] = 2

EsoDoom.AotBlocks[0x246b0] = function(S)
        -- 0x000246b0 MUL
        do local a = S.R10; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000246b4 LW
        S.R9 = S.mem[(S.R3 + (-192))] or 0
        -- 0x000246b8 ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x000246bc LW
        S.R15 = S.mem[(S.R9 + (76))] or 0
        -- 0x000246c0 BEQ
        if S.R15 == S.R0 then S.pc = 0x24c2c else S.pc = 0x246c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x246b0] = 5

EsoDoom.AotBlocks[0x246c4] = function(S)
        -- 0x000246c4 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000246c8 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000246cc JAL
        S.R1 = 0x246d0
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x246c4] = 3

EsoDoom.AotBlocks[0x246d0] = function(S)
        -- 0x000246d0 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000246d4 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x24b20 else S.pc = 0x246d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x246d0] = 2

EsoDoom.AotBlocks[0x246d8] = function(S)
        -- 0x000246d8 MUL
        do local a = S.R10; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000246dc LW
        S.R9 = S.mem[(S.R3 + (-192))] or 0
        -- 0x000246e0 ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x000246e4 LW
        S.R15 = S.mem[(S.R9 + (76))] or 0
        -- 0x000246e8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x243e0 else S.pc = 0x246ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x246d8] = 5

EsoDoom.AotBlocks[0x246ec] = function(S)
        -- 0x000246ec ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000246f0 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x000246f4 ADDI
        S.R10 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x000246f8 JAL
        S.R1 = 0x246fc
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x246ec] = 4

EsoDoom.AotBlocks[0x246fc] = function(S)
        -- 0x000246fc ADDI
        S.R24 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024700 JAL
        S.R1 = 0x24704
        S.pc = 0x39014
        return
end
EsoDoom.AotBlockInsnCounts[0x246fc] = 2

EsoDoom.AotBlocks[0x24700] = function(S)
        -- 0x00024700 JAL
        S.R1 = 0x24704
        S.pc = 0x39014
        return
end
EsoDoom.AotBlockInsnCounts[0x24700] = 1

EsoDoom.AotBlocks[0x24704] = function(S)
        -- 0x00024704 SW
        S.mem[(S.R9 + (76))] = S.R24
        -- 0x00024708 SW
        S.mem[(S.R24 + (8))] = S.R22
        -- 0x0002470c SW
        S.mem[(S.R24 + (12))] = S.R0
        -- 0x00024710 SW
        S.mem[(S.R24 + (16))] = S.R0
        -- 0x00024714 JAL
        S.pc = 0x2467c
        return
end
EsoDoom.AotBlockInsnCounts[0x24704] = 5

EsoDoom.AotBlocks[0x24718] = function(S)
        -- 0x00024718 ADDI
        S.R18 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x0002471c ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00024720 SW
        S.mem[(S.R24 + (24))] = S.R15
        -- 0x00024724 LUI
        S.R15 = 0x10000
        -- 0x00024728 SW
        S.mem[(S.R24 + (40))] = S.R15
        -- 0x0002472c SW
        S.mem[(S.R24 + (20))] = S.R9
        -- 0x00024730 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00024734 JAL
        S.R1 = 0x24738
        S.pc = 0x3593c
        return
end
EsoDoom.AotBlockInsnCounts[0x24718] = 8

EsoDoom.AotBlocks[0x2471c] = function(S)
        -- 0x0002471c ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00024720 SW
        S.mem[(S.R24 + (24))] = S.R15
        -- 0x00024724 LUI
        S.R15 = 0x10000
        -- 0x00024728 SW
        S.mem[(S.R24 + (40))] = S.R15
        -- 0x0002472c SW
        S.mem[(S.R24 + (20))] = S.R9
        -- 0x00024730 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00024734 JAL
        S.R1 = 0x24738
        S.pc = 0x3593c
        return
end
EsoDoom.AotBlockInsnCounts[0x2471c] = 7

EsoDoom.AotBlocks[0x24738] = function(S)
        -- 0x00024738 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002473c SW
        S.mem[(S.R24 + (36))] = S.R10
        -- 0x00024740 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00024744 JAL
        S.R1 = 0x24748
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x24738] = 4

EsoDoom.AotBlocks[0x24748] = function(S)
        -- 0x00024748 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002474c BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x24b20 else S.pc = 0x24750 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x24748] = 2

EsoDoom.AotBlocks[0x24750] = function(S)
        -- 0x00024750 MUL
        do local a = S.R10; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00024754 LW
        S.R9 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00024758 ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x0002475c LW
        S.R15 = S.mem[(S.R9 + (76))] or 0
        -- 0x00024760 BEQ
        if S.R15 == S.R0 then S.pc = 0x24bd8 else S.pc = 0x24764 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24750] = 5

EsoDoom.AotBlocks[0x24764] = function(S)
        -- 0x00024764 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024768 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0002476c JAL
        S.R1 = 0x24770
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x24764] = 3

EsoDoom.AotBlocks[0x24770] = function(S)
        -- 0x00024770 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024774 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x24b20 else S.pc = 0x24778 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x24770] = 2

EsoDoom.AotBlocks[0x24778] = function(S)
        -- 0x00024778 MUL
        do local a = S.R10; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0002477c LW
        S.R9 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00024780 ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00024784 LW
        S.R15 = S.mem[(S.R9 + (76))] or 0
        -- 0x00024788 BNE
        if S.R15 ~= S.R0 then S.pc = 0x243e0 else S.pc = 0x2478c end
        return
end
EsoDoom.AotBlockInsnCounts[0x24778] = 5

EsoDoom.AotBlocks[0x2478c] = function(S)
        -- 0x0002478c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024790 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00024794 ADDI
        S.R10 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00024798 JAL
        S.R1 = 0x2479c
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x2478c] = 4

EsoDoom.AotBlocks[0x2479c] = function(S)
        -- 0x0002479c ADDI
        S.R24 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000247a0 JAL
        S.R1 = 0x247a4
        S.pc = 0x39014
        return
end
EsoDoom.AotBlockInsnCounts[0x2479c] = 2

EsoDoom.AotBlocks[0x247a4] = function(S)
        -- 0x000247a4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000247a8 SW
        S.mem[(S.R9 + (76))] = S.R24
        -- 0x000247ac SW
        S.mem[(S.R24 + (8))] = S.R22
        -- 0x000247b0 SW
        S.mem[(S.R24 + (16))] = S.R0
        -- 0x000247b4 SW
        S.mem[(S.R24 + (12))] = S.R15
        -- 0x000247b8 JAL
        S.pc = 0x2471c
        return
end
EsoDoom.AotBlockInsnCounts[0x247a4] = 6

EsoDoom.AotBlocks[0x247bc] = function(S)
        -- 0x000247bc ADDI
        S.R18 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x000247c0 LW
        S.R11 = S.mem[(S.R9 + (0))] or 0
        -- 0x000247c4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000247c8 SW
        S.mem[(S.R24 + (24))] = S.R15
        -- 0x000247cc LUI
        S.R15 = 0x10000
        -- 0x000247d0 SW
        S.mem[(S.R24 + (40))] = S.R15
        -- 0x000247d4 SW
        S.mem[(S.R24 + (20))] = S.R9
        -- 0x000247d8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000247dc JAL
        S.R1 = 0x247e0
        S.pc = 0x359f8
        return
end
EsoDoom.AotBlockInsnCounts[0x247bc] = 9

EsoDoom.AotBlocks[0x247c0] = function(S)
        -- 0x000247c0 LW
        S.R11 = S.mem[(S.R9 + (0))] or 0
        -- 0x000247c4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000247c8 SW
        S.mem[(S.R24 + (24))] = S.R15
        -- 0x000247cc LUI
        S.R15 = 0x10000
        -- 0x000247d0 SW
        S.mem[(S.R24 + (40))] = S.R15
        -- 0x000247d4 SW
        S.mem[(S.R24 + (20))] = S.R9
        -- 0x000247d8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000247dc JAL
        S.R1 = 0x247e0
        S.pc = 0x359f8
        return
end
EsoDoom.AotBlockInsnCounts[0x247c0] = 8

EsoDoom.AotBlocks[0x247e0] = function(S)
        -- 0x000247e0 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000247e4 SW
        S.mem[(S.R24 + (36))] = S.R10
        -- 0x000247e8 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000247ec JAL
        S.R1 = 0x247f0
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x247e0] = 4

EsoDoom.AotBlocks[0x247f0] = function(S)
        -- 0x000247f0 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000247f4 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x24b20 else S.pc = 0x247f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x247f0] = 2

EsoDoom.AotBlocks[0x247f8] = function(S)
        -- 0x000247f8 MUL
        do local a = S.R10; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000247fc LW
        S.R9 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00024800 ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00024804 LW
        S.R15 = S.mem[(S.R9 + (76))] or 0
        -- 0x00024808 BEQ
        if S.R15 == S.R0 then S.pc = 0x24b80 else S.pc = 0x2480c end
        return
end
EsoDoom.AotBlockInsnCounts[0x247f8] = 5

EsoDoom.AotBlocks[0x2480c] = function(S)
        -- 0x0002480c ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024810 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00024814 JAL
        S.R1 = 0x24818
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x2480c] = 3

EsoDoom.AotBlocks[0x24818] = function(S)
        -- 0x00024818 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002481c BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x24b20 else S.pc = 0x24820 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x24818] = 2

EsoDoom.AotBlocks[0x24820] = function(S)
        -- 0x00024820 MUL
        do local a = S.R10; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00024824 LW
        S.R9 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00024828 ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x0002482c LW
        S.R15 = S.mem[(S.R9 + (76))] or 0
        -- 0x00024830 BNE
        if S.R15 ~= S.R0 then S.pc = 0x243e0 else S.pc = 0x24834 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24820] = 5

EsoDoom.AotBlocks[0x24834] = function(S)
        -- 0x00024834 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024838 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0002483c ADDI
        S.R10 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00024840 JAL
        S.R1 = 0x24844
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x24834] = 4

EsoDoom.AotBlocks[0x24844] = function(S)
        -- 0x00024844 ADDI
        S.R24 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024848 JAL
        S.R1 = 0x2484c
        S.pc = 0x39014
        return
end
EsoDoom.AotBlockInsnCounts[0x24844] = 2

EsoDoom.AotBlocks[0x24848] = function(S)
        -- 0x00024848 JAL
        S.R1 = 0x2484c
        S.pc = 0x39014
        return
end
EsoDoom.AotBlockInsnCounts[0x24848] = 1

EsoDoom.AotBlocks[0x2484c] = function(S)
        -- 0x0002484c ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00024850 SW
        S.mem[(S.R9 + (76))] = S.R24
        -- 0x00024854 SW
        S.mem[(S.R24 + (8))] = S.R22
        -- 0x00024858 SW
        S.mem[(S.R24 + (16))] = S.R0
        -- 0x0002485c SW
        S.mem[(S.R24 + (12))] = S.R15
        -- 0x00024860 JAL
        S.pc = 0x247c0
        return
end
EsoDoom.AotBlockInsnCounts[0x2484c] = 6

EsoDoom.AotBlocks[0x24864] = function(S)
        -- 0x00024864 ADDI
        S.R18 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x00024868 LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x0002486c ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024870 SW
        S.mem[(S.R24 + (24))] = S.R14
        -- 0x00024874 LUI
        S.R14 = 0x180000
        -- 0x00024878 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002487c SW
        S.mem[(S.R24 + (36))] = S.R15
        -- 0x00024880 LUI
        S.R15 = 0x10000
        -- 0x00024884 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00024888 SW
        S.mem[(S.R24 + (20))] = S.R9
        -- 0x0002488c SW
        S.mem[(S.R24 + (40))] = S.R15
        -- 0x00024890 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00024894 JAL
        S.R1 = 0x24898
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x24864] = 13

EsoDoom.AotBlocks[0x24868] = function(S)
        -- 0x00024868 LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x0002486c ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024870 SW
        S.mem[(S.R24 + (24))] = S.R14
        -- 0x00024874 LUI
        S.R14 = 0x180000
        -- 0x00024878 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002487c SW
        S.mem[(S.R24 + (36))] = S.R15
        -- 0x00024880 LUI
        S.R15 = 0x10000
        -- 0x00024884 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00024888 SW
        S.mem[(S.R24 + (20))] = S.R9
        -- 0x0002488c SW
        S.mem[(S.R24 + (40))] = S.R15
        -- 0x00024890 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00024894 JAL
        S.R1 = 0x24898
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x24868] = 12

EsoDoom.AotBlocks[0x24898] = function(S)
        -- 0x00024898 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002489c BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x24b20 else S.pc = 0x248a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x24898] = 2

EsoDoom.AotBlocks[0x248a0] = function(S)
        -- 0x000248a0 MUL
        do local a = S.R10; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000248a4 LW
        S.R9 = S.mem[(S.R3 + (-192))] or 0
        -- 0x000248a8 ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x000248ac LW
        S.R15 = S.mem[(S.R9 + (76))] or 0
        -- 0x000248b0 BEQ
        if S.R15 == S.R0 then S.pc = 0x24b28 else S.pc = 0x248b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x248a0] = 5

EsoDoom.AotBlocks[0x248b4] = function(S)
        -- 0x000248b4 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000248b8 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000248bc JAL
        S.R1 = 0x248c0
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x248b4] = 3

EsoDoom.AotBlocks[0x248c0] = function(S)
        -- 0x000248c0 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000248c4 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x24b20 else S.pc = 0x248c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x248c0] = 2

EsoDoom.AotBlocks[0x248c8] = function(S)
        -- 0x000248c8 MUL
        do local a = S.R10; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000248cc LW
        S.R9 = S.mem[(S.R3 + (-192))] or 0
        -- 0x000248d0 ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x000248d4 LW
        S.R15 = S.mem[(S.R9 + (76))] or 0
        -- 0x000248d8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x243e0 else S.pc = 0x248dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x248c8] = 5

EsoDoom.AotBlocks[0x248dc] = function(S)
        -- 0x000248dc ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000248e0 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x000248e4 ADDI
        S.R10 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x000248e8 JAL
        S.R1 = 0x248ec
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x248dc] = 4

EsoDoom.AotBlocks[0x248ec] = function(S)
        -- 0x000248ec ADDI
        S.R24 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000248f0 JAL
        S.R1 = 0x248f4
        S.pc = 0x39014
        return
end
EsoDoom.AotBlockInsnCounts[0x248ec] = 2

EsoDoom.AotBlocks[0x248f4] = function(S)
        -- 0x000248f4 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000248f8 SW
        S.mem[(S.R9 + (76))] = S.R24
        -- 0x000248fc SW
        S.mem[(S.R24 + (8))] = S.R22
        -- 0x00024900 SW
        S.mem[(S.R24 + (16))] = S.R0
        -- 0x00024904 SW
        S.mem[(S.R24 + (12))] = S.R15
        -- 0x00024908 JAL
        S.pc = 0x24868
        return
end
EsoDoom.AotBlockInsnCounts[0x248f4] = 6

EsoDoom.AotBlocks[0x2490c] = function(S)
        -- 0x0002490c ADDI
        S.R18 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x00024910 LW
        S.R11 = S.mem[(S.R9 + (0))] or 0
        -- 0x00024914 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024918 SW
        S.mem[(S.R24 + (24))] = S.R15
        -- 0x0002491c LUI
        S.R15 = 0x40000
        -- 0x00024920 SW
        S.mem[(S.R24 + (40))] = S.R15
        -- 0x00024924 SW
        S.mem[(S.R24 + (20))] = S.R9
        -- 0x00024928 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002492c JAL
        S.R1 = 0x24930
        S.pc = 0x359f8
        return
end
EsoDoom.AotBlockInsnCounts[0x2490c] = 9

EsoDoom.AotBlocks[0x24910] = function(S)
        -- 0x00024910 LW
        S.R11 = S.mem[(S.R9 + (0))] or 0
        -- 0x00024914 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024918 SW
        S.mem[(S.R24 + (24))] = S.R15
        -- 0x0002491c LUI
        S.R15 = 0x40000
        -- 0x00024920 SW
        S.mem[(S.R24 + (40))] = S.R15
        -- 0x00024924 SW
        S.mem[(S.R24 + (20))] = S.R9
        -- 0x00024928 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002492c JAL
        S.R1 = 0x24930
        S.pc = 0x359f8
        return
end
EsoDoom.AotBlockInsnCounts[0x24910] = 8

EsoDoom.AotBlocks[0x24930] = function(S)
        -- 0x00024930 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00024934 SW
        S.mem[(S.R24 + (36))] = S.R10
        -- 0x00024938 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0002493c JAL
        S.R1 = 0x24940
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x24930] = 4

EsoDoom.AotBlocks[0x24940] = function(S)
        -- 0x00024940 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024944 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x24b20 else S.pc = 0x24948 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x24940] = 2

EsoDoom.AotBlocks[0x24948] = function(S)
        -- 0x00024948 MUL
        do local a = S.R10; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0002494c LW
        S.R9 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00024950 ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00024954 LW
        S.R15 = S.mem[(S.R9 + (76))] or 0
        -- 0x00024958 BEQ
        if S.R15 == S.R0 then S.pc = 0x24d14 else S.pc = 0x2495c end
        return
end
EsoDoom.AotBlockInsnCounts[0x24948] = 5

EsoDoom.AotBlocks[0x2495c] = function(S)
        -- 0x0002495c ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024960 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00024964 JAL
        S.R1 = 0x24968
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x2495c] = 3

EsoDoom.AotBlocks[0x24968] = function(S)
        -- 0x00024968 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002496c BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x24b20 else S.pc = 0x24970 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x24968] = 2

EsoDoom.AotBlocks[0x24970] = function(S)
        -- 0x00024970 MUL
        do local a = S.R10; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00024974 LW
        S.R9 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00024978 ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x0002497c LW
        S.R15 = S.mem[(S.R9 + (76))] or 0
        -- 0x00024980 BNE
        if S.R15 ~= S.R0 then S.pc = 0x243e0 else S.pc = 0x24984 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24970] = 5

EsoDoom.AotBlocks[0x24984] = function(S)
        -- 0x00024984 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024988 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0002498c ADDI
        S.R10 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00024990 JAL
        S.R1 = 0x24994
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x24984] = 4

EsoDoom.AotBlocks[0x24994] = function(S)
        -- 0x00024994 ADDI
        S.R24 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024998 JAL
        S.R1 = 0x2499c
        S.pc = 0x39014
        return
end
EsoDoom.AotBlockInsnCounts[0x24994] = 2

EsoDoom.AotBlocks[0x2499c] = function(S)
        -- 0x0002499c ADDI
        S.R15 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x000249a0 SW
        S.mem[(S.R9 + (76))] = S.R24
        -- 0x000249a4 SW
        S.mem[(S.R24 + (8))] = S.R22
        -- 0x000249a8 SW
        S.mem[(S.R24 + (16))] = S.R0
        -- 0x000249ac SW
        S.mem[(S.R24 + (12))] = S.R15
        -- 0x000249b0 JAL
        S.pc = 0x24910
        return
end
EsoDoom.AotBlockInsnCounts[0x2499c] = 6

EsoDoom.AotBlocks[0x249b4] = function(S)
        -- 0x000249b4 ADDI
        S.R18 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x000249b8 LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x000249bc ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000249c0 SW
        S.mem[(S.R24 + (24))] = S.R14
        -- 0x000249c4 LUI
        S.R14 = 0x2000000
        -- 0x000249c8 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000249cc SW
        S.mem[(S.R24 + (36))] = S.R15
        -- 0x000249d0 LUI
        S.R15 = 0x10000
        -- 0x000249d4 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000249d8 SW
        S.mem[(S.R24 + (20))] = S.R9
        -- 0x000249dc SW
        S.mem[(S.R24 + (40))] = S.R15
        -- 0x000249e0 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000249e4 JAL
        S.R1 = 0x249e8
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x249b4] = 13

EsoDoom.AotBlocks[0x249b8] = function(S)
        -- 0x000249b8 LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x000249bc ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000249c0 SW
        S.mem[(S.R24 + (24))] = S.R14
        -- 0x000249c4 LUI
        S.R14 = 0x2000000
        -- 0x000249c8 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000249cc SW
        S.mem[(S.R24 + (36))] = S.R15
        -- 0x000249d0 LUI
        S.R15 = 0x10000
        -- 0x000249d4 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000249d8 SW
        S.mem[(S.R24 + (20))] = S.R9
        -- 0x000249dc SW
        S.mem[(S.R24 + (40))] = S.R15
        -- 0x000249e0 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000249e4 JAL
        S.R1 = 0x249e8
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x249b8] = 12

EsoDoom.AotBlocks[0x249e8] = function(S)
        -- 0x000249e8 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000249ec BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x24b20 else S.pc = 0x249f0 end end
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
        -- 0x00024a00 BEQ
        if S.R15 == S.R0 then S.pc = 0x24ce8 else S.pc = 0x24a04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x249f0] = 5

EsoDoom.AotBlocks[0x24a04] = function(S)
        -- 0x00024a04 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024a08 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00024a0c JAL
        S.R1 = 0x24a10
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x24a04] = 3

EsoDoom.AotBlocks[0x24a10] = function(S)
        -- 0x00024a10 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024a14 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x24b20 else S.pc = 0x24a18 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x24a10] = 2

EsoDoom.AotBlocks[0x24a18] = function(S)
        -- 0x00024a18 MUL
        do local a = S.R10; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00024a1c LW
        S.R9 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00024a20 ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00024a24 LW
        S.R15 = S.mem[(S.R9 + (76))] or 0
        -- 0x00024a28 BNE
        if S.R15 ~= S.R0 then S.pc = 0x243e0 else S.pc = 0x24a2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x24a18] = 5

EsoDoom.AotBlocks[0x24a2c] = function(S)
        -- 0x00024a2c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024a30 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00024a34 ADDI
        S.R10 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00024a38 JAL
        S.R1 = 0x24a3c
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x24a2c] = 4

EsoDoom.AotBlocks[0x24a3c] = function(S)
        -- 0x00024a3c ADDI
        S.R24 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024a40 JAL
        S.R1 = 0x24a44
        S.pc = 0x39014
        return
end
EsoDoom.AotBlockInsnCounts[0x24a3c] = 2

EsoDoom.AotBlocks[0x24a44] = function(S)
        -- 0x00024a44 ADDI
        S.R15 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x00024a48 SW
        S.mem[(S.R9 + (76))] = S.R24
        -- 0x00024a4c SW
        S.mem[(S.R24 + (8))] = S.R22
        -- 0x00024a50 SW
        S.mem[(S.R24 + (16))] = S.R0
        -- 0x00024a54 SW
        S.mem[(S.R24 + (12))] = S.R15
        -- 0x00024a58 JAL
        S.pc = 0x249b8
        return
end
EsoDoom.AotBlockInsnCounts[0x24a44] = 6

EsoDoom.AotBlocks[0x24a5c] = function(S)
        -- 0x00024a5c ADDI
        S.R18 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x00024a60 LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x00024a64 LW
        S.R14 = S.mem[(S.R20 + (48))] or 0
        -- 0x00024a68 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024a6c SW
        S.mem[(S.R24 + (24))] = S.R13
        -- 0x00024a70 LUI
        S.R13 = 0x180000
        -- 0x00024a74 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00024a78 LUI
        S.R13 = 0x10000
        -- 0x00024a7c SW
        S.mem[(S.R24 + (40))] = S.R13
        -- 0x00024a80 SW
        S.mem[(S.R24 + (36))] = S.R15
        -- 0x00024a84 LH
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
        -- 0x00024a88 LH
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
        -- 0x00024a8c SW
        S.mem[(S.R24 + (20))] = S.R9
        -- 0x00024a90 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00024a94 SH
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
        -- 0x00024a98 SH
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
        -- 0x00024a9c ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00024aa0 JAL
        S.R1 = 0x24aa4
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x24a5c] = 18

EsoDoom.AotBlocks[0x24a60] = function(S)
        -- 0x00024a60 LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x00024a64 LW
        S.R14 = S.mem[(S.R20 + (48))] or 0
        -- 0x00024a68 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024a6c SW
        S.mem[(S.R24 + (24))] = S.R13
        -- 0x00024a70 LUI
        S.R13 = 0x180000
        -- 0x00024a74 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00024a78 LUI
        S.R13 = 0x10000
        -- 0x00024a7c SW
        S.mem[(S.R24 + (40))] = S.R13
        -- 0x00024a80 SW
        S.mem[(S.R24 + (36))] = S.R15
        -- 0x00024a84 LH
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
        -- 0x00024a88 LH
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
        -- 0x00024a8c SW
        S.mem[(S.R24 + (20))] = S.R9
        -- 0x00024a90 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00024a94 SH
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
        -- 0x00024a98 SH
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
        -- 0x00024a9c ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00024aa0 JAL
        S.R1 = 0x24aa4
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x24a60] = 17

EsoDoom.AotBlocks[0x24a9c] = function(S)
        -- 0x00024a9c ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00024aa0 JAL
        S.R1 = 0x24aa4
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x24a9c] = 2

EsoDoom.AotBlocks[0x24aa4] = function(S)
        -- 0x00024aa4 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024aa8 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x24b20 else S.pc = 0x24aac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x24aa4] = 2

EsoDoom.AotBlocks[0x24aac] = function(S)
        -- 0x00024aac MUL
        do local a = S.R10; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00024ab0 LW
        S.R9 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00024ab4 ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00024ab8 LW
        S.R15 = S.mem[(S.R9 + (76))] or 0
        -- 0x00024abc BEQ
        if S.R15 == S.R0 then S.pc = 0x24c7c else S.pc = 0x24ac0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24aac] = 5

EsoDoom.AotBlocks[0x24ac0] = function(S)
        -- 0x00024ac0 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024ac4 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00024ac8 JAL
        S.R1 = 0x24acc
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x24ac0] = 3

EsoDoom.AotBlocks[0x24acc] = function(S)
        -- 0x00024acc ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024ad0 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x24b20 else S.pc = 0x24ad4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x24acc] = 2

EsoDoom.AotBlocks[0x24ad4] = function(S)
        -- 0x00024ad4 MUL
        do local a = S.R10; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00024ad8 LW
        S.R9 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00024adc ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00024ae0 LW
        S.R15 = S.mem[(S.R9 + (76))] or 0
        -- 0x00024ae4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x243e0 else S.pc = 0x24ae8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24ad4] = 5

EsoDoom.AotBlocks[0x24ae8] = function(S)
        -- 0x00024ae8 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024aec ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00024af0 ADDI
        S.R10 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00024af4 JAL
        S.R1 = 0x24af8
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x24ae8] = 4

EsoDoom.AotBlocks[0x24af8] = function(S)
        -- 0x00024af8 ADDI
        S.R24 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024afc JAL
        S.R1 = 0x24b00
        S.pc = 0x39014
        return
end
EsoDoom.AotBlockInsnCounts[0x24af8] = 2

EsoDoom.AotBlocks[0x24b00] = function(S)
        -- 0x00024b00 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00024b04 SW
        S.mem[(S.R9 + (76))] = S.R24
        -- 0x00024b08 SW
        S.mem[(S.R24 + (8))] = S.R22
        -- 0x00024b0c SW
        S.mem[(S.R24 + (16))] = S.R0
        -- 0x00024b10 SW
        S.mem[(S.R24 + (12))] = S.R15
        -- 0x00024b14 JAL
        S.pc = 0x24a60
        return
end
EsoDoom.AotBlockInsnCounts[0x24b00] = 6

EsoDoom.AotBlocks[0x24b18] = function(S)
        -- 0x00024b18 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024b1c JAL
        S.pc = 0x24588
        return
end
EsoDoom.AotBlockInsnCounts[0x24b18] = 2

EsoDoom.AotBlocks[0x24b20] = function(S)
        -- 0x00024b20 ADDI
        S.R18 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024b24 JAL
        S.pc = 0x243f8
        return
end
EsoDoom.AotBlockInsnCounts[0x24b20] = 2

EsoDoom.AotBlocks[0x24b28] = function(S)
        -- 0x00024b28 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024b2c ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00024b30 ADDI
        S.R10 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00024b34 JAL
        S.R1 = 0x24b38
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x24b28] = 4

EsoDoom.AotBlocks[0x24b38] = function(S)
        -- 0x00024b38 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024b3c JAL
        S.R1 = 0x24b40
        S.pc = 0x39014
        return
end
EsoDoom.AotBlockInsnCounts[0x24b38] = 2

EsoDoom.AotBlocks[0x24b40] = function(S)
        -- 0x00024b40 LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x00024b44 SW
        S.mem[(S.R9 + (76))] = S.R18
        -- 0x00024b48 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00024b4c LUI
        S.R13 = 0x180000
        -- 0x00024b50 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00024b54 SW
        S.mem[(S.R18 + (36))] = S.R15
        -- 0x00024b58 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024b5c LUI
        S.R15 = 0x10000
        -- 0x00024b60 SW
        S.mem[(S.R18 + (8))] = S.R22
        -- 0x00024b64 SW
        S.mem[(S.R18 + (16))] = S.R0
        -- 0x00024b68 SW
        S.mem[(S.R18 + (24))] = S.R13
        -- 0x00024b6c SW
        S.mem[(S.R18 + (20))] = S.R9
        -- 0x00024b70 SW
        S.mem[(S.R18 + (40))] = S.R15
        -- 0x00024b74 SW
        S.mem[(S.R18 + (12))] = S.R14
        -- 0x00024b78 ADDI
        S.R18 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024b7c JAL
        S.pc = 0x243e4
        return
end
EsoDoom.AotBlockInsnCounts[0x24b40] = 16

EsoDoom.AotBlocks[0x24b50] = function(S)
        -- 0x00024b50 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00024b54 SW
        S.mem[(S.R18 + (36))] = S.R15
        -- 0x00024b58 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024b5c LUI
        S.R15 = 0x10000
        -- 0x00024b60 SW
        S.mem[(S.R18 + (8))] = S.R22
        -- 0x00024b64 SW
        S.mem[(S.R18 + (16))] = S.R0
        -- 0x00024b68 SW
        S.mem[(S.R18 + (24))] = S.R13
        -- 0x00024b6c SW
        S.mem[(S.R18 + (20))] = S.R9
        -- 0x00024b70 SW
        S.mem[(S.R18 + (40))] = S.R15
        -- 0x00024b74 SW
        S.mem[(S.R18 + (12))] = S.R14
        -- 0x00024b78 ADDI
        S.R18 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024b7c JAL
        S.pc = 0x243e4
        return
end
EsoDoom.AotBlockInsnCounts[0x24b50] = 12

EsoDoom.AotBlocks[0x24b80] = function(S)
        -- 0x00024b80 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00024b84 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024b88 ADDI
        S.R10 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00024b8c JAL
        S.R1 = 0x24b90
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x24b80] = 4

EsoDoom.AotBlocks[0x24b90] = function(S)
        -- 0x00024b90 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024b94 JAL
        S.R1 = 0x24b98
        S.pc = 0x39014
        return
end
EsoDoom.AotBlockInsnCounts[0x24b90] = 2

EsoDoom.AotBlocks[0x24b98] = function(S)
        -- 0x00024b98 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024b9c SW
        S.mem[(S.R9 + (76))] = S.R18
        -- 0x00024ba0 LW
        S.R11 = S.mem[(S.R9 + (0))] or 0
        -- 0x00024ba4 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00024ba8 SW
        S.mem[(S.R18 + (24))] = S.R14
        -- 0x00024bac SW
        S.mem[(S.R18 + (8))] = S.R22
        -- 0x00024bb0 SW
        S.mem[(S.R18 + (16))] = S.R0
        -- 0x00024bb4 SW
        S.mem[(S.R18 + (20))] = S.R9
        -- 0x00024bb8 LUI
        S.R14 = 0x10000
        -- 0x00024bbc SW
        S.mem[(S.R18 + (40))] = S.R14
        -- 0x00024bc0 SW
        S.mem[(S.R18 + (12))] = S.R15
        -- 0x00024bc4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00024bc8 JAL
        S.R1 = 0x24bcc
        S.pc = 0x359f8
        return
end
EsoDoom.AotBlockInsnCounts[0x24b98] = 13

EsoDoom.AotBlocks[0x24bbc] = function(S)
        -- 0x00024bbc SW
        S.mem[(S.R18 + (40))] = S.R14
        -- 0x00024bc0 SW
        S.mem[(S.R18 + (12))] = S.R15
        -- 0x00024bc4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00024bc8 JAL
        S.R1 = 0x24bcc
        S.pc = 0x359f8
        return
end
EsoDoom.AotBlockInsnCounts[0x24bbc] = 4

EsoDoom.AotBlocks[0x24bcc] = function(S)
        -- 0x00024bcc SW
        S.mem[(S.R18 + (36))] = S.R10
        -- 0x00024bd0 ADDI
        S.R18 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024bd4 JAL
        S.pc = 0x243e4
        return
end
EsoDoom.AotBlockInsnCounts[0x24bcc] = 3

EsoDoom.AotBlocks[0x24bd8] = function(S)
        -- 0x00024bd8 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024bdc ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00024be0 ADDI
        S.R10 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00024be4 JAL
        S.R1 = 0x24be8
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x24bd8] = 4

EsoDoom.AotBlocks[0x24be8] = function(S)
        -- 0x00024be8 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024bec JAL
        S.R1 = 0x24bf0
        S.pc = 0x39014
        return
end
EsoDoom.AotBlockInsnCounts[0x24be8] = 2

EsoDoom.AotBlocks[0x24bf0] = function(S)
        -- 0x00024bf0 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00024bf4 SW
        S.mem[(S.R9 + (76))] = S.R18
        -- 0x00024bf8 SW
        S.mem[(S.R18 + (24))] = S.R14
        -- 0x00024bfc ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024c00 LUI
        S.R14 = 0x10000
        -- 0x00024c04 SW
        S.mem[(S.R18 + (8))] = S.R22
        -- 0x00024c08 SW
        S.mem[(S.R18 + (16))] = S.R0
        -- 0x00024c0c SW
        S.mem[(S.R18 + (20))] = S.R9
        -- 0x00024c10 SW
        S.mem[(S.R18 + (40))] = S.R14
        -- 0x00024c14 SW
        S.mem[(S.R18 + (12))] = S.R15
        -- 0x00024c18 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00024c1c JAL
        S.R1 = 0x24c20
        S.pc = 0x3593c
        return
end
EsoDoom.AotBlockInsnCounts[0x24bf0] = 12

EsoDoom.AotBlocks[0x24c20] = function(S)
        -- 0x00024c20 SW
        S.mem[(S.R18 + (36))] = S.R10
        -- 0x00024c24 ADDI
        S.R18 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024c28 JAL
        S.pc = 0x243e4
        return
end
EsoDoom.AotBlockInsnCounts[0x24c20] = 3

EsoDoom.AotBlocks[0x24c2c] = function(S)
        -- 0x00024c2c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024c30 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00024c34 ADDI
        S.R10 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00024c38 JAL
        S.R1 = 0x24c3c
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x24c2c] = 4

EsoDoom.AotBlocks[0x24c3c] = function(S)
        -- 0x00024c3c ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024c40 JAL
        S.R1 = 0x24c44
        S.pc = 0x39014
        return
end
EsoDoom.AotBlockInsnCounts[0x24c3c] = 2

EsoDoom.AotBlocks[0x24c44] = function(S)
        -- 0x00024c44 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00024c48 SW
        S.mem[(S.R9 + (76))] = S.R18
        -- 0x00024c4c SW
        S.mem[(S.R18 + (24))] = S.R15
        -- 0x00024c50 LUI
        S.R15 = 0x10000
        -- 0x00024c54 SW
        S.mem[(S.R18 + (8))] = S.R22
        -- 0x00024c58 SW
        S.mem[(S.R18 + (12))] = S.R0
        -- 0x00024c5c SW
        S.mem[(S.R18 + (16))] = S.R0
        -- 0x00024c60 SW
        S.mem[(S.R18 + (20))] = S.R9
        -- 0x00024c64 SW
        S.mem[(S.R18 + (40))] = S.R15
        -- 0x00024c68 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00024c6c JAL
        S.R1 = 0x24c70
        S.pc = 0x35994
        return
end
EsoDoom.AotBlockInsnCounts[0x24c44] = 11

EsoDoom.AotBlocks[0x24c70] = function(S)
        -- 0x00024c70 SW
        S.mem[(S.R18 + (36))] = S.R10
        -- 0x00024c74 ADDI
        S.R18 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024c78 JAL
        S.pc = 0x243e4
        return
end
EsoDoom.AotBlockInsnCounts[0x24c70] = 3

EsoDoom.AotBlocks[0x24c7c] = function(S)
        -- 0x00024c7c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024c80 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00024c84 ADDI
        S.R10 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00024c88 JAL
        S.R1 = 0x24c8c
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x24c7c] = 4

EsoDoom.AotBlocks[0x24c8c] = function(S)
        -- 0x00024c8c ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024c90 JAL
        S.R1 = 0x24c94
        S.pc = 0x39014
        return
end
EsoDoom.AotBlockInsnCounts[0x24c8c] = 2

EsoDoom.AotBlocks[0x24c94] = function(S)
        -- 0x00024c94 LW
        S.R14 = S.mem[(S.R20 + (48))] or 0
        -- 0x00024c98 LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x00024c9c SW
        S.mem[(S.R9 + (76))] = S.R18
        -- 0x00024ca0 LH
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
        -- 0x00024ca4 LUI
        S.R12 = 0x180000
        -- 0x00024ca8 LH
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
        -- 0x00024cac ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024cb0 SW
        S.mem[(S.R18 + (24))] = S.R11
        -- 0x00024cb4 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00024cb8 LUI
        S.R11 = 0x10000
        -- 0x00024cbc ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00024cc0 SW
        S.mem[(S.R18 + (8))] = S.R22
        -- 0x00024cc4 SW
        S.mem[(S.R18 + (16))] = S.R0
        -- 0x00024cc8 SW
        S.mem[(S.R18 + (20))] = S.R9
        -- 0x00024ccc SW
        S.mem[(S.R18 + (40))] = S.R11
        -- 0x00024cd0 SW
        S.mem[(S.R18 + (36))] = S.R15
        -- 0x00024cd4 SW
        S.mem[(S.R18 + (12))] = S.R12
        -- 0x00024cd8 SH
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
        -- 0x00024cdc SH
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
        -- 0x00024ce0 ADDI
        S.R18 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024ce4 JAL
        S.pc = 0x243e4
        return
end
EsoDoom.AotBlockInsnCounts[0x24c94] = 21

EsoDoom.AotBlocks[0x24ce8] = function(S)
        -- 0x00024ce8 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024cec ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00024cf0 ADDI
        S.R10 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00024cf4 JAL
        S.R1 = 0x24cf8
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x24ce8] = 4

EsoDoom.AotBlocks[0x24cf8] = function(S)
        -- 0x00024cf8 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024cfc JAL
        S.R1 = 0x24d00
        S.pc = 0x39014
        return
end
EsoDoom.AotBlockInsnCounts[0x24cf8] = 2

EsoDoom.AotBlocks[0x24d00] = function(S)
        -- 0x00024d00 LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x00024d04 SW
        S.mem[(S.R9 + (76))] = S.R18
        -- 0x00024d08 ADDI
        S.R14 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x00024d0c LUI
        S.R13 = 0x2000000
        -- 0x00024d10 JAL
        S.pc = 0x24b50
        return
end
EsoDoom.AotBlockInsnCounts[0x24d00] = 5

EsoDoom.AotBlocks[0x24d14] = function(S)
        -- 0x00024d14 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00024d18 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024d1c ADDI
        S.R10 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00024d20 JAL
        S.R1 = 0x24d24
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x24d14] = 4

EsoDoom.AotBlocks[0x24d24] = function(S)
        -- 0x00024d24 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024d28 JAL
        S.R1 = 0x24d2c
        S.pc = 0x39014
        return
end
EsoDoom.AotBlockInsnCounts[0x24d24] = 2

EsoDoom.AotBlocks[0x24d2c] = function(S)
        -- 0x00024d2c ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024d30 SW
        S.mem[(S.R9 + (76))] = S.R18
        -- 0x00024d34 LW
        S.R11 = S.mem[(S.R9 + (0))] or 0
        -- 0x00024d38 ADDI
        S.R15 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00024d3c SW
        S.mem[(S.R18 + (24))] = S.R14
        -- 0x00024d40 SW
        S.mem[(S.R18 + (8))] = S.R22
        -- 0x00024d44 SW
        S.mem[(S.R18 + (16))] = S.R0
        -- 0x00024d48 SW
        S.mem[(S.R18 + (20))] = S.R9
        -- 0x00024d4c LUI
        S.R14 = 0x40000
        -- 0x00024d50 JAL
        S.pc = 0x24bbc
        return
end
EsoDoom.AotBlockInsnCounts[0x24d2c] = 10

EsoDoom.AotBlocks[0x24d54] = function(S)
        -- 0x00024d54 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024d58 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00024d5c ADDI
        S.R10 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00024d60 JAL
        S.R1 = 0x24d64
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x24d54] = 4

EsoDoom.AotBlocks[0x24d64] = function(S)
        -- 0x00024d64 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00024d68 JAL
        S.R1 = 0x24d6c
        S.pc = 0x39014
        return
end
EsoDoom.AotBlockInsnCounts[0x24d64] = 2

EsoDoom.AotBlocks[0x24d6c] = function(S)
        -- 0x00024d6c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00024d70 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00024d74 ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00024d78 SW
        S.mem[(S.R24 + (76))] = S.R15
        -- 0x00024d7c SW
        S.mem[(S.R15 + (12))] = S.R14
        -- 0x00024d80 SW
        S.mem[(S.R15 + (8))] = S.R22
        -- 0x00024d84 SW
        S.mem[(S.R15 + (16))] = S.R0
        -- 0x00024d88 SW
        S.mem[(S.R15 + (24))] = S.R13
        -- 0x00024d8c SW
        S.mem[(S.R15 + (20))] = S.R24
        -- 0x00024d90 SW
        S.mem[(S.R15 + (40))] = S.R18
        -- 0x00024d94 ADDI
        S.R10 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00024d98 JAL
        S.R1 = 0x24d9c
        S.pc = 0x35994
        return
end
EsoDoom.AotBlockInsnCounts[0x24d6c] = 12

EsoDoom.AotBlocks[0x24d9c] = function(S)
        -- 0x00024d9c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00024da0 LW
        S.R14 = S.mem[(S.R24 + (0))] or 0
        -- 0x00024da4 SW
        S.mem[(S.R15 + (36))] = S.R10
        -- 0x00024da8 BEQ
        if S.R10 == S.R14 then S.pc = 0x243e0 else S.pc = 0x24dac end
        return
end
EsoDoom.AotBlockInsnCounts[0x24d9c] = 4

EsoDoom.AotBlocks[0x24dac] = function(S)
        -- 0x00024dac ADD
        S.R10 = BitAnd((S.R10 + S.R9), 0xFFFFFFFF)
        -- 0x00024db0 SW
        S.mem[(S.R15 + (36))] = S.R10
        -- 0x00024db4 ADDI
        S.R18 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024db8 JAL
        S.pc = 0x243e4
        return
end
EsoDoom.AotBlockInsnCounts[0x24dac] = 4

EsoDoom.AotBlocks[0x24dbc] = function(S)
        -- 0x00024dbc LUI
        S.R15 = 0x80000000
        -- 0x00024dc0 ADDI
        S.R25 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00024dc4 JAL
        S.pc = 0x244e8
        return
end
EsoDoom.AotBlockInsnCounts[0x24dbc] = 3

EsoDoom.AotBlocks[0x24dc8] = function(S)
        -- 0x00024dc8 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x00024dcc SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x00024dd0 LUI
        S.R25 = 0xba2e9000
        -- 0x00024dd4 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x00024dd8 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x00024ddc SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x00024de0 SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x00024de4 SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x00024de8 SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x00024dec SW
        S.mem[(S.R2 + (40))] = S.R24
        -- 0x00024df0 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x00024df4 SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x00024df8 SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x00024dfc SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x00024e00 SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x00024e04 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024e08 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x00024e0c ADDI
        S.R25 = BitAnd((S.R25 + (-1117)), 0xFFFFFFFF)
        -- 0x00024e10 ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024e14 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024e18 ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024e1c ADDI
        S.R24 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00024e20 ADDI
        S.R19 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024e24 ADDI
        S.R18 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x00024e28 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00024e2c ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00024e30 JAL
        S.R1 = 0x24e34
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x24dc8] = 27

EsoDoom.AotBlocks[0x24e00] = function(S)
        -- 0x00024e00 SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x00024e04 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024e08 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x00024e0c ADDI
        S.R25 = BitAnd((S.R25 + (-1117)), 0xFFFFFFFF)
        -- 0x00024e10 ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024e14 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024e18 ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024e1c ADDI
        S.R24 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00024e20 ADDI
        S.R19 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024e24 ADDI
        S.R18 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x00024e28 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00024e2c ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00024e30 JAL
        S.R1 = 0x24e34
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x24e00] = 13

EsoDoom.AotBlocks[0x24e24] = function(S)
        -- 0x00024e24 ADDI
        S.R18 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x00024e28 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00024e2c ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00024e30 JAL
        S.R1 = 0x24e34
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x24e24] = 4

EsoDoom.AotBlocks[0x24e28] = function(S)
        -- 0x00024e28 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00024e2c ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00024e30 JAL
        S.R1 = 0x24e34
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x24e28] = 3

EsoDoom.AotBlocks[0x24e34] = function(S)
        -- 0x00024e34 ADDI
        S.R24 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024e38 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x24f48 else S.pc = 0x24e3c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x24e34] = 2

EsoDoom.AotBlocks[0x24e3c] = function(S)
        -- 0x00024e3c MUL
        do local a = S.R24; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00024e40 LW
        S.R23 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00024e44 ADD
        S.R23 = BitAnd((S.R23 + S.R15), 0xFFFFFFFF)
        -- 0x00024e48 LW
        S.R15 = S.mem[(S.R23 + (76))] or 0
        -- 0x00024e4c BNE
        if S.R15 ~= S.R0 then S.pc = 0x24e28 else S.pc = 0x24e50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24e3c] = 5

EsoDoom.AotBlocks[0x24e4c] = function(S)
        -- 0x00024e4c BNE
        if S.R15 ~= S.R0 then S.pc = 0x24e28 else S.pc = 0x24e50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24e4c] = 1

EsoDoom.AotBlocks[0x24e50] = function(S)
        -- 0x00024e50 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024e54 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00024e58 ADDI
        S.R10 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00024e5c JAL
        S.R1 = 0x24e60
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x24e50] = 4

EsoDoom.AotBlocks[0x24e60] = function(S)
        -- 0x00024e60 ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024e64 JAL
        S.R1 = 0x24e68
        S.pc = 0x39014
        return
end
EsoDoom.AotBlockInsnCounts[0x24e60] = 2

EsoDoom.AotBlocks[0x24e68] = function(S)
        -- 0x00024e68 LUI
        S.R18 = 0x24000
        -- 0x00024e6c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00024e70 SW
        S.mem[(S.R23 + (76))] = S.R22
        -- 0x00024e74 ADDI
        S.R18 = BitAnd((S.R18 + (-300)), 0xFFFFFFFF)
        -- 0x00024e78 SW
        S.mem[(S.R22 + (24))] = S.R19
        -- 0x00024e7c SW
        S.mem[(S.R22 + (20))] = S.R23
        -- 0x00024e80 SW
        S.mem[(S.R22 + (8))] = S.R18
        -- 0x00024e84 BEQ
        if S.R15 == S.R0 then S.pc = 0x24f94 else S.pc = 0x24e88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24e68] = 8

EsoDoom.AotBlocks[0x24e88] = function(S)
        -- 0x00024e88 BEQ
        if S.R15 == S.R19 then S.pc = 0x24f88 else S.pc = 0x24e8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x24e88] = 1

EsoDoom.AotBlocks[0x24e8c] = function(S)
        -- 0x00024e8c LW
        S.R26 = S.mem[(S.R23 + (0))] or 0
        -- 0x00024e90 LH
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
        -- 0x00024e94 SW
        S.mem[(S.R22 + (40))] = S.R20
        -- 0x00024e98 ADD
        S.R26 = BitAnd((S.R9 + S.R26), 0xFFFFFFFF)
        -- 0x00024e9c SW
        S.mem[(S.R22 + (36))] = S.R26
        -- 0x00024ea0 LW
        S.R10 = S.mem[(S.R23 + (80))] or 0
        -- 0x00024ea4 ADDI
        S.R22 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024ea8 BGE
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x24e24 else S.pc = 0x24eac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x24e8c] = 8

EsoDoom.AotBlocks[0x24e9c] = function(S)
        -- 0x00024e9c SW
        S.mem[(S.R22 + (36))] = S.R26
        -- 0x00024ea0 LW
        S.R10 = S.mem[(S.R23 + (80))] or 0
        -- 0x00024ea4 ADDI
        S.R22 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024ea8 BGE
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x24e24 else S.pc = 0x24eac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x24e9c] = 4

EsoDoom.AotBlocks[0x24ea0] = function(S)
        -- 0x00024ea0 LW
        S.R10 = S.mem[(S.R23 + (80))] or 0
        -- 0x00024ea4 ADDI
        S.R22 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024ea8 BGE
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x24e24 else S.pc = 0x24eac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x24ea0] = 3

EsoDoom.AotBlocks[0x24eac] = function(S)
        -- 0x00024eac LW
        S.R14 = S.mem[(S.R23 + (84))] or 0
        -- 0x00024eb0 LW
        S.R11 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00024eb4 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024eb8 LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x00024ebc ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00024ec0 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00024ec4 LHU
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
        -- 0x00024ec8 ADDI
        S.R22 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024ecc ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x00024ed0 BEQ
        if S.R15 == S.R0 then S.pc = 0x24f00 else S.pc = 0x24ed4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24eac] = 10

EsoDoom.AotBlocks[0x24eb8] = function(S)
        -- 0x00024eb8 LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x00024ebc ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00024ec0 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00024ec4 LHU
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
        -- 0x00024ec8 ADDI
        S.R22 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00024ecc ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x00024ed0 BEQ
        if S.R15 == S.R0 then S.pc = 0x24f00 else S.pc = 0x24ed4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24eb8] = 7

EsoDoom.AotBlocks[0x24ed4] = function(S)
        -- 0x00024ed4 LW
        S.R15 = S.mem[(S.R12 + (48))] or 0
        -- 0x00024ed8 SUB
        S.R15 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x00024edc SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x00024ee0 MUL
        do local a = S.R15; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00024ee4 BNE
        if S.R24 ~= S.R15 then S.pc = 0x24f00 else S.pc = 0x24ee8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24ed4] = 5

EsoDoom.AotBlocks[0x24ee8] = function(S)
        -- 0x00024ee8 LW
        S.R23 = S.mem[(S.R12 + (52))] or 0
        -- 0x00024eec LH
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
        -- 0x00024ef0 BNE
        if S.R15 ~= S.R27 then S.pc = 0x24f00 else S.pc = 0x24ef4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24ee8] = 3

EsoDoom.AotBlocks[0x24ef4] = function(S)
        -- 0x00024ef4 LW
        S.R15 = S.mem[(S.R23 + (76))] or 0
        -- 0x00024ef8 ADD
        S.R26 = BitAnd((S.R26 + S.R9), 0xFFFFFFFF)
        -- 0x00024efc BEQ
        if S.R15 == S.R0 then S.pc = 0x24f08 else S.pc = 0x24f00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24ef4] = 3

EsoDoom.AotBlocks[0x24f00] = function(S)
        -- 0x00024f00 BNE
        if S.R10 ~= S.R13 then S.pc = 0x24eb8 else S.pc = 0x24f04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24f00] = 1

EsoDoom.AotBlocks[0x24f04] = function(S)
        -- 0x00024f04 JAL
        S.pc = 0x24e24
        return
end
EsoDoom.AotBlockInsnCounts[0x24f04] = 1

EsoDoom.AotBlocks[0x24f08] = function(S)
        -- 0x00024f08 SUB
        S.R11 = BitAnd((S.R23 - S.R11), 0xFFFFFFFF)
        -- 0x00024f0c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 3), 0xFFFFFFFF)
        -- 0x00024f10 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00024f14 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00024f18 ADDI
        S.R10 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00024f1c MUL
        do local a = S.R15; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R24 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00024f20 JAL
        S.R1 = 0x24f24
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x24f08] = 7

EsoDoom.AotBlocks[0x24f24] = function(S)
        -- 0x00024f24 ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024f28 JAL
        S.R1 = 0x24f2c
        S.pc = 0x39014
        return
end
EsoDoom.AotBlockInsnCounts[0x24f24] = 2

EsoDoom.AotBlocks[0x24f2c] = function(S)
        -- 0x00024f2c SW
        S.mem[(S.R23 + (76))] = S.R22
        -- 0x00024f30 SW
        S.mem[(S.R22 + (8))] = S.R18
        -- 0x00024f34 SW
        S.mem[(S.R22 + (24))] = S.R19
        -- 0x00024f38 SW
        S.mem[(S.R22 + (20))] = S.R23
        -- 0x00024f3c SW
        S.mem[(S.R22 + (40))] = S.R20
        -- 0x00024f40 SW
        S.mem[(S.R22 + (36))] = S.R26
        -- 0x00024f44 JAL
        S.pc = 0x24ea0
        return
end
EsoDoom.AotBlockInsnCounts[0x24f2c] = 7

EsoDoom.AotBlocks[0x24f48] = function(S)
        -- 0x00024f48 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00024f4c LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x00024f50 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x00024f54 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x00024f58 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x00024f5c LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x00024f60 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x00024f64 LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x00024f68 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x00024f6c LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x00024f70 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x00024f74 LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x00024f78 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00024f7c LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x00024f80 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00024f84 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24f48] = 16

EsoDoom.AotBlocks[0x24f88] = function(S)
        -- 0x00024f88 LUI
        S.R20 = 0x40000
        -- 0x00024f8c LUI
        S.R9 = 0x100000
        -- 0x00024f90 JAL
        S.pc = 0x24e8c
        return
end
EsoDoom.AotBlockInsnCounts[0x24f88] = 3

EsoDoom.AotBlocks[0x24f94] = function(S)
        -- 0x00024f94 LUI
        S.R20 = 0x4000
        -- 0x00024f98 LUI
        S.R9 = 0x80000
        -- 0x00024f9c JAL
        S.pc = 0x24e8c
        return
end
EsoDoom.AotBlockInsnCounts[0x24f94] = 3

EsoDoom.AotBlocks[0x24fa0] = function(S)
        -- 0x00024fa0 ADDI
        S.R13 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00024fa4 BEQ
        if S.R11 == S.R13 then S.pc = 0x2502c else S.pc = 0x24fa8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24fa0] = 2

EsoDoom.AotBlocks[0x24fa8] = function(S)
        -- 0x00024fa8 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00024fac ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00024fb0 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00024fb4 BLTU
        if S.R13 < S.R11 then S.pc = 0x25034 else S.pc = 0x24fb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24fa8] = 4

EsoDoom.AotBlocks[0x24fb8] = function(S)
        -- 0x00024fb8 SLLI
        S.R17 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x00024fbc ADD
        S.R11 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x00024fc0 LW
        S.R10 = S.mem[(S.R11 + (164))] or 0
        -- 0x00024fc4 LW
        S.R16 = S.mem[(S.R11 + (180))] or 0
        -- 0x00024fc8 BEQ
        if S.R10 == S.R16 then S.pc = 0x2502c else S.pc = 0x24fcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x24fb8] = 5

EsoDoom.AotBlocks[0x24fcc] = function(S)
        -- 0x00024fcc LUI
        S.R13 = 0x490000
        -- 0x00024fd0 ADDI
        S.R13 = BitAnd((S.R13 + (-588)), 0xFFFFFFFF)
        -- 0x00024fd4 ADD
        S.R13 = BitAnd((S.R13 + S.R17), 0xFFFFFFFF)
        -- 0x00024fd8 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00024fdc BEQ
        if S.R12 == S.R0 then S.pc = 0x250f0 else S.pc = 0x24fe0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24fcc] = 5

EsoDoom.AotBlocks[0x24fe0] = function(S)
        -- 0x00024fe0 MUL
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00024fe4 LW
        S.R13 = S.mem[(S.R3 + (-716))] or 0
        -- 0x00024fe8 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0xfffffffb)
        -- 0x00024fec BNE
        if S.R13 ~= S.R0 then S.pc = 0x24ff4 else S.pc = 0x24ff0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24fe0] = 4

EsoDoom.AotBlocks[0x24fe4] = function(S)
        -- 0x00024fe4 LW
        S.R13 = S.mem[(S.R3 + (-716))] or 0
        -- 0x00024fe8 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0xfffffffb)
        -- 0x00024fec BNE
        if S.R13 ~= S.R0 then S.pc = 0x24ff4 else S.pc = 0x24ff0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24fe4] = 3

EsoDoom.AotBlocks[0x24ff0] = function(S)
        -- 0x00024ff0 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x00024ff4 ADD
        S.R12 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x00024ff8 BGE
        do local a = S.R16; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x25000 else S.pc = 0x24ffc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x24ff0] = 3

EsoDoom.AotBlocks[0x24ff4] = function(S)
        -- 0x00024ff4 ADD
        S.R12 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x00024ff8 BGE
        do local a = S.R16; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x25000 else S.pc = 0x24ffc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x24ff4] = 2

EsoDoom.AotBlocks[0x24ffc] = function(S)
        -- 0x00024ffc ADDI
        S.R12 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00025000 SW
        S.mem[(S.R11 + (164))] = S.R12
        -- 0x00025004 BNE
        if S.R10 ~= S.R0 then S.pc = 0x25024 else S.pc = 0x25008 end
        return
end
EsoDoom.AotBlockInsnCounts[0x24ffc] = 3

EsoDoom.AotBlocks[0x25000] = function(S)
        -- 0x00025000 SW
        S.mem[(S.R11 + (164))] = S.R12
        -- 0x00025004 BNE
        if S.R10 ~= S.R0 then S.pc = 0x25024 else S.pc = 0x25008 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25000] = 2

EsoDoom.AotBlocks[0x25008] = function(S)
        -- 0x00025008 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0002500c BEQ
        if S.R15 == S.R13 then S.pc = 0x25158 else S.pc = 0x25010 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25008] = 2

EsoDoom.AotBlocks[0x25010] = function(S)
        -- 0x00025010 BLTU
        if S.R13 < S.R15 then S.pc = 0x25108 else S.pc = 0x25014 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25010] = 1

EsoDoom.AotBlocks[0x25014] = function(S)
        -- 0x00025014 BEQ
        if S.R15 == S.R0 then S.pc = 0x2513c else S.pc = 0x25018 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25014] = 1

EsoDoom.AotBlocks[0x25018] = function(S)
        -- 0x00025018 LW
        S.R12 = S.mem[(S.R14 + (120))] or 0
        -- 0x0002501c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025020 BGEU
        if S.R15 >= S.R12 then S.pc = 0x25194 else S.pc = 0x25024 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25018] = 3

EsoDoom.AotBlocks[0x25024] = function(S)
        -- 0x00025024 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025028 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25024] = 2

EsoDoom.AotBlocks[0x2502c] = function(S)
        -- 0x0002502c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00025030 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2502c] = 2

EsoDoom.AotBlocks[0x25034] = function(S)
        -- 0x00025034 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00025038 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x0002503c LUI
        S.R10 = 0x69000
        -- 0x00025040 ADDI
        S.R10 = BitAnd((S.R10 + (756)), 0xFFFFFFFF)
        -- 0x00025044 SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x00025048 SW
        S.mem[(S.R2 + (4))] = S.R11
        -- 0x0002504c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00025050 JAL
        S.R1 = 0x25054
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x25034] = 8

EsoDoom.AotBlocks[0x25054] = function(S)
        -- 0x00025054 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x00025058 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002505c LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x00025060 SLLI
        S.R17 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00025064 ADD
        S.R11 = BitAnd((S.R14 + S.R17), 0xFFFFFFFF)
        -- 0x00025068 LW
        S.R10 = S.mem[(S.R11 + (164))] or 0
        -- 0x0002506c LW
        S.R16 = S.mem[(S.R11 + (180))] or 0
        -- 0x00025070 BEQ
        if S.R10 == S.R16 then S.pc = 0x2512c else S.pc = 0x25074 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25054] = 8

EsoDoom.AotBlocks[0x25074] = function(S)
        -- 0x00025074 LUI
        S.R13 = 0x490000
        -- 0x00025078 ADDI
        S.R13 = BitAnd((S.R13 + (-588)), 0xFFFFFFFF)
        -- 0x0002507c ADD
        S.R13 = BitAnd((S.R13 + S.R17), 0xFFFFFFFF)
        -- 0x00025080 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00025084 BNE
        if S.R12 ~= S.R0 then S.pc = 0x25100 else S.pc = 0x25088 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25074] = 5

EsoDoom.AotBlocks[0x25088] = function(S)
        -- 0x00025088 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x0002508c ADD
        S.R12 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x00025090 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 1), 0xFFFFFFFF)
        -- 0x00025094 LW
        S.R13 = S.mem[(S.R3 + (-716))] or 0
        -- 0x00025098 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0xfffffffb)
        -- 0x0002509c BNE
        if S.R13 ~= S.R0 then S.pc = 0x250a4 else S.pc = 0x250a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25088] = 6

EsoDoom.AotBlocks[0x25094] = function(S)
        -- 0x00025094 LW
        S.R13 = S.mem[(S.R3 + (-716))] or 0
        -- 0x00025098 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0xfffffffb)
        -- 0x0002509c BNE
        if S.R13 ~= S.R0 then S.pc = 0x250a4 else S.pc = 0x250a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25094] = 3

EsoDoom.AotBlocks[0x250a0] = function(S)
        -- 0x000250a0 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x000250a4 ADD
        S.R12 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x000250a8 BGE
        do local a = S.R16; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x250b0 else S.pc = 0x250ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x250a0] = 3

EsoDoom.AotBlocks[0x250a4] = function(S)
        -- 0x000250a4 ADD
        S.R12 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x000250a8 BGE
        do local a = S.R16; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x250b0 else S.pc = 0x250ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x250a4] = 2

EsoDoom.AotBlocks[0x250ac] = function(S)
        -- 0x000250ac ADDI
        S.R12 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x000250b0 SW
        S.mem[(S.R11 + (164))] = S.R12
        -- 0x000250b4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x250e0 else S.pc = 0x250b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x250ac] = 3

EsoDoom.AotBlocks[0x250b0] = function(S)
        -- 0x000250b0 SW
        S.mem[(S.R11 + (164))] = S.R12
        -- 0x000250b4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x250e0 else S.pc = 0x250b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x250b0] = 2

EsoDoom.AotBlocks[0x250b8] = function(S)
        -- 0x000250b8 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000250bc BEQ
        if S.R15 == S.R13 then S.pc = 0x251c8 else S.pc = 0x250c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x250b8] = 2

EsoDoom.AotBlocks[0x250c0] = function(S)
        -- 0x000250c0 BLTU
        if S.R13 < S.R15 then S.pc = 0x251a4 else S.pc = 0x250c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x250c0] = 1

EsoDoom.AotBlocks[0x250c4] = function(S)
        -- 0x000250c4 BEQ
        if S.R15 == S.R0 then S.pc = 0x25178 else S.pc = 0x250c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x250c4] = 1

EsoDoom.AotBlocks[0x250c8] = function(S)
        -- 0x000250c8 LW
        S.R12 = S.mem[(S.R14 + (120))] or 0
        -- 0x000250cc ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000250d0 BLTU
        if S.R15 < S.R12 then S.pc = 0x250e0 else S.pc = 0x250d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x250c8] = 3

EsoDoom.AotBlocks[0x250d4] = function(S)
        -- 0x000250d4 LW
        S.R15 = S.mem[(S.R14 + (136))] or 0
        -- 0x000250d8 BEQ
        if S.R15 == S.R0 then S.pc = 0x250e0 else S.pc = 0x250dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x250d4] = 2

EsoDoom.AotBlocks[0x250dc] = function(S)
        -- 0x000250dc SW
        S.mem[(S.R14 + (124))] = S.R13
        -- 0x000250e0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000250e4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000250e8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000250ec JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x250dc] = 5

EsoDoom.AotBlocks[0x250e0] = function(S)
        -- 0x000250e0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000250e4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000250e8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000250ec JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x250e0] = 4

EsoDoom.AotBlocks[0x250f0] = function(S)
        -- 0x000250f0 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x000250f4 ADD
        S.R12 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x000250f8 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 1), 0xFFFFFFFF)
        -- 0x000250fc JAL
        S.pc = 0x24fe4
        return
end
EsoDoom.AotBlockInsnCounts[0x250f0] = 4

EsoDoom.AotBlocks[0x25100] = function(S)
        -- 0x00025100 MUL
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00025104 JAL
        S.pc = 0x25094
        return
end
EsoDoom.AotBlockInsnCounts[0x25100] = 2

EsoDoom.AotBlocks[0x25108] = function(S)
        -- 0x00025108 ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0002510c BNE
        if S.R15 ~= S.R13 then S.pc = 0x25024 else S.pc = 0x25110 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25108] = 2

EsoDoom.AotBlocks[0x25110] = function(S)
        -- 0x00025110 LW
        S.R15 = S.mem[(S.R14 + (120))] or 0
        -- 0x00025114 BNE
        if S.R15 ~= S.R0 then S.pc = 0x25024 else S.pc = 0x25118 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25110] = 2

EsoDoom.AotBlocks[0x25118] = function(S)
        -- 0x00025118 LW
        S.R15 = S.mem[(S.R14 + (144))] or 0
        -- 0x0002511c BEQ
        if S.R15 == S.R0 then S.pc = 0x25024 else S.pc = 0x25120 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25118] = 2

EsoDoom.AotBlocks[0x25120] = function(S)
        -- 0x00025120 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00025124 SW
        S.mem[(S.R14 + (124))] = S.R15
        -- 0x00025128 JAL
        S.pc = 0x25024
        return
end
EsoDoom.AotBlockInsnCounts[0x25120] = 3

EsoDoom.AotBlocks[0x2512c] = function(S)
        -- 0x0002512c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00025130 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00025134 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00025138 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2512c] = 4

EsoDoom.AotBlocks[0x2513c] = function(S)
        -- 0x0002513c LW
        S.R15 = S.mem[(S.R14 + (120))] or 0
        -- 0x00025140 BNE
        if S.R15 ~= S.R0 then S.pc = 0x25024 else S.pc = 0x25144 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2513c] = 2

EsoDoom.AotBlocks[0x25144] = function(S)
        -- 0x00025144 LW
        S.R15 = S.mem[(S.R14 + (140))] or 0
        -- 0x00025148 BEQ
        if S.R15 == S.R0 then S.pc = 0x251e8 else S.pc = 0x2514c end
        return
end
EsoDoom.AotBlockInsnCounts[0x25144] = 2

EsoDoom.AotBlocks[0x2514c] = function(S)
        -- 0x0002514c ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00025150 SW
        S.mem[(S.R14 + (124))] = S.R15
        -- 0x00025154 JAL
        S.pc = 0x25024
        return
end
EsoDoom.AotBlockInsnCounts[0x2514c] = 3

EsoDoom.AotBlocks[0x25158] = function(S)
        -- 0x00025158 LW
        S.R13 = S.mem[(S.R14 + (120))] or 0
        -- 0x0002515c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025160 BLTU
        if S.R15 < S.R13 then S.pc = 0x25024 else S.pc = 0x25164 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25158] = 3

EsoDoom.AotBlocks[0x25164] = function(S)
        -- 0x00025164 LW
        S.R15 = S.mem[(S.R14 + (148))] or 0
        -- 0x00025168 BEQ
        if S.R15 == S.R0 then S.pc = 0x25024 else S.pc = 0x2516c end
        return
end
EsoDoom.AotBlockInsnCounts[0x25164] = 2

EsoDoom.AotBlocks[0x2516c] = function(S)
        -- 0x0002516c ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00025170 SW
        S.mem[(S.R14 + (124))] = S.R15
        -- 0x00025174 JAL
        S.pc = 0x25024
        return
end
EsoDoom.AotBlockInsnCounts[0x2516c] = 3

EsoDoom.AotBlocks[0x25178] = function(S)
        -- 0x00025178 LW
        S.R15 = S.mem[(S.R14 + (120))] or 0
        -- 0x0002517c BNE
        if S.R15 ~= S.R0 then S.pc = 0x250e0 else S.pc = 0x25180 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25178] = 2

EsoDoom.AotBlocks[0x25180] = function(S)
        -- 0x00025180 LW
        S.R15 = S.mem[(S.R14 + (140))] or 0
        -- 0x00025184 BEQ
        if S.R15 == S.R0 then S.pc = 0x251f4 else S.pc = 0x25188 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25180] = 2

EsoDoom.AotBlocks[0x25188] = function(S)
        -- 0x00025188 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0002518c SW
        S.mem[(S.R14 + (124))] = S.R15
        -- 0x00025190 JAL
        S.pc = 0x250e0
        return
end
EsoDoom.AotBlockInsnCounts[0x25188] = 3

EsoDoom.AotBlocks[0x25194] = function(S)
        -- 0x00025194 LW
        S.R15 = S.mem[(S.R14 + (136))] or 0
        -- 0x00025198 BEQ
        if S.R15 == S.R0 then S.pc = 0x25024 else S.pc = 0x2519c end
        return
end
EsoDoom.AotBlockInsnCounts[0x25194] = 2

EsoDoom.AotBlocks[0x2519c] = function(S)
        -- 0x0002519c SW
        S.mem[(S.R14 + (124))] = S.R13
        -- 0x000251a0 JAL
        S.pc = 0x25024
        return
end
EsoDoom.AotBlockInsnCounts[0x2519c] = 2

EsoDoom.AotBlocks[0x251a4] = function(S)
        -- 0x000251a4 ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000251a8 BNE
        if S.R15 ~= S.R13 then S.pc = 0x250e0 else S.pc = 0x251ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x251a4] = 2

EsoDoom.AotBlocks[0x251ac] = function(S)
        -- 0x000251ac LW
        S.R15 = S.mem[(S.R14 + (120))] or 0
        -- 0x000251b0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x250e0 else S.pc = 0x251b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x251ac] = 2

EsoDoom.AotBlocks[0x251b4] = function(S)
        -- 0x000251b4 LW
        S.R15 = S.mem[(S.R14 + (144))] or 0
        -- 0x000251b8 BEQ
        if S.R15 == S.R0 then S.pc = 0x250e0 else S.pc = 0x251bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x251b4] = 2

EsoDoom.AotBlocks[0x251bc] = function(S)
        -- 0x000251bc ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000251c0 SW
        S.mem[(S.R14 + (124))] = S.R15
        -- 0x000251c4 JAL
        S.pc = 0x250e0
        return
end
EsoDoom.AotBlockInsnCounts[0x251bc] = 3

EsoDoom.AotBlocks[0x251c8] = function(S)
        -- 0x000251c8 LW
        S.R13 = S.mem[(S.R14 + (120))] or 0
        -- 0x000251cc ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000251d0 BLTU
        if S.R15 < S.R13 then S.pc = 0x250e0 else S.pc = 0x251d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x251c8] = 3

EsoDoom.AotBlocks[0x251d4] = function(S)
        -- 0x000251d4 LW
        S.R15 = S.mem[(S.R14 + (148))] or 0
        -- 0x000251d8 BEQ
        if S.R15 == S.R0 then S.pc = 0x250e0 else S.pc = 0x251dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x251d4] = 2

EsoDoom.AotBlocks[0x251dc] = function(S)
        -- 0x000251dc ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000251e0 SW
        S.mem[(S.R14 + (124))] = S.R15
        -- 0x000251e4 JAL
        S.pc = 0x250e0
        return
end
EsoDoom.AotBlockInsnCounts[0x251dc] = 3

EsoDoom.AotBlocks[0x251e8] = function(S)
        -- 0x000251e8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000251ec SW
        S.mem[(S.R14 + (124))] = S.R15
        -- 0x000251f0 JAL
        S.pc = 0x25024
        return
end
EsoDoom.AotBlockInsnCounts[0x251e8] = 3

EsoDoom.AotBlocks[0x251f4] = function(S)
        -- 0x000251f4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000251f8 SW
        S.mem[(S.R14 + (124))] = S.R15
        -- 0x000251fc JAL
        S.pc = 0x250e0
        return
end
EsoDoom.AotBlockInsnCounts[0x251f4] = 3

EsoDoom.AotBlocks[0x25200] = function(S)
        -- 0x00025200 LW
        S.R14 = S.mem[(S.R3 + (-772))] or 0
        -- 0x00025204 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00025208 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0002520c ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00025210 ADDI
        S.R16 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00025214 BEQ
        if S.R14 == S.R0 then S.pc = 0x25298 else S.pc = 0x25218 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25200] = 6

EsoDoom.AotBlocks[0x25218] = function(S)
        -- 0x00025218 LW
        S.R14 = S.mem[(S.R3 + (-768))] or 0
        -- 0x0002521c ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00025220 BEQ
        if S.R14 == S.R13 then S.pc = 0x25298 else S.pc = 0x25224 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25218] = 3

EsoDoom.AotBlocks[0x25224] = function(S)
        -- 0x00025224 BNE
        if S.R12 ~= S.R0 then S.pc = 0x2534c else S.pc = 0x25228 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25224] = 1

EsoDoom.AotBlocks[0x25228] = function(S)
        -- 0x00025228 SLLI
        S.R12 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x0002522c ADD
        S.R12 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x00025230 LW
        S.R11 = S.mem[(S.R12 + (128))] or 0
        -- 0x00025234 BNE
        if S.R11 ~= S.R0 then S.pc = 0x25288 else S.pc = 0x25238 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25228] = 4

EsoDoom.AotBlocks[0x25238] = function(S)
        -- 0x00025238 LW
        S.R6 = S.mem[(S.R10 + (232))] or 0
        -- 0x0002523c SLLI
        S.R17 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00025240 ADD
        S.R17 = BitAnd((S.R17 + S.R15), 0xFFFFFFFF)
        -- 0x00025244 ADDI
        S.R6 = BitAnd((S.R6 + (6)), 0xFFFFFFFF)
        -- 0x00025248 LUI
        S.R11 = 0x484000
        -- 0x0002524c SW
        S.mem[(S.R10 + (232))] = S.R6
        -- 0x00025250 SLLI
        S.R17 = BitAnd((S.R17 * 8), 0xFFFFFFFF)
        -- 0x00025254 ADDI
        S.R11 = BitAnd((S.R11 + (588)), 0xFFFFFFFF)
        -- 0x00025258 ADDI
        S.R6 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002525c ADD
        S.R11 = BitAnd((S.R11 + S.R17), 0xFFFFFFFF)
        -- 0x00025260 SW
        S.mem[(S.R12 + (128))] = S.R6
        -- 0x00025264 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00025268 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x0002526c LW
        S.R11 = S.mem[(S.R11 + (0))] or 0
        -- 0x00025270 BEQ
        if S.R14 == S.R0 then S.pc = 0x25378 else S.pc = 0x25274 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25238] = 15

EsoDoom.AotBlocks[0x25274] = function(S)
        -- 0x00025274 ADDI
        S.R12 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00025278 JAL
        S.R1 = 0x2527c
        S.pc = 0x24fa0
        return
end
EsoDoom.AotBlockInsnCounts[0x25274] = 2

EsoDoom.AotBlocks[0x2527c] = function(S)
        -- 0x0002527c LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x00025280 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00025284 SW
        S.mem[(S.R16 + (124))] = S.R15
        -- 0x00025288 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002528c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00025290 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00025294 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2527c] = 7

EsoDoom.AotBlocks[0x25288] = function(S)
        -- 0x00025288 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002528c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00025290 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00025294 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25288] = 4

EsoDoom.AotBlocks[0x2528c] = function(S)
        -- 0x0002528c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00025290 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00025294 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2528c] = 3

EsoDoom.AotBlocks[0x25298] = function(S)
        -- 0x00025298 SLLI
        S.R13 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0002529c ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x000252a0 LUI
        S.R14 = 0x484000
        -- 0x000252a4 SLLI
        S.R13 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x000252a8 ADDI
        S.R14 = BitAnd((S.R14 + (588)), 0xFFFFFFFF)
        -- 0x000252ac ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x000252b0 LW
        S.R11 = S.mem[(S.R14 + (0))] or 0
        -- 0x000252b4 ADDI
        S.R14 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000252b8 BEQ
        if S.R11 == S.R14 then S.pc = 0x25310 else S.pc = 0x252bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x25298] = 9

EsoDoom.AotBlocks[0x252bc] = function(S)
        -- 0x000252bc BNE
        if S.R12 ~= S.R0 then S.pc = 0x2532c else S.pc = 0x252c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x252bc] = 1

EsoDoom.AotBlocks[0x252c0] = function(S)
        -- 0x000252c0 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x000252c4 ADDI
        S.R12 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000252c8 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000252cc SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x000252d0 JAL
        S.R1 = 0x252d4
        S.pc = 0x24fa0
        return
end
EsoDoom.AotBlockInsnCounts[0x252c0] = 5

EsoDoom.AotBlocks[0x252d4] = function(S)
        -- 0x000252d4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000252d8 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x000252dc ADDI
        S.R14 = BitAnd((S.R15 + (32)), 0xFFFFFFFF)
        -- 0x000252e0 SLLI
        S.R13 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000252e4 ADD
        S.R13 = BitAnd((S.R16 + S.R13), 0xFFFFFFFF)
        -- 0x000252e8 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x000252ec BNE
        if S.R13 ~= S.R0 then S.pc = 0x25304 else S.pc = 0x252f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x252d4] = 7

EsoDoom.AotBlocks[0x252dc] = function(S)
        -- 0x000252dc ADDI
        S.R14 = BitAnd((S.R15 + (32)), 0xFFFFFFFF)
        -- 0x000252e0 SLLI
        S.R13 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000252e4 ADD
        S.R13 = BitAnd((S.R16 + S.R13), 0xFFFFFFFF)
        -- 0x000252e8 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x000252ec BNE
        if S.R13 ~= S.R0 then S.pc = 0x25304 else S.pc = 0x252f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x252dc] = 5

EsoDoom.AotBlocks[0x252f0] = function(S)
        -- 0x000252f0 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000252f4 ADD
        S.R14 = BitAnd((S.R16 + S.R14), 0xFFFFFFFF)
        -- 0x000252f8 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000252fc SW
        S.mem[(S.R14 + (0))] = S.R10
        -- 0x00025300 SW
        S.mem[(S.R16 + (124))] = S.R15
        -- 0x00025304 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00025308 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002530c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x252f0] = 8

EsoDoom.AotBlocks[0x25304] = function(S)
        -- 0x00025304 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00025308 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002530c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25304] = 3

EsoDoom.AotBlocks[0x25310] = function(S)
        -- 0x00025310 ADDI
        S.R14 = BitAnd((S.R15 + (32)), 0xFFFFFFFF)
        -- 0x00025314 SLLI
        S.R13 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00025318 ADD
        S.R13 = BitAnd((S.R16 + S.R13), 0xFFFFFFFF)
        -- 0x0002531c LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00025320 BEQ
        if S.R13 == S.R0 then S.pc = 0x252f0 else S.pc = 0x25324 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25310] = 5

EsoDoom.AotBlocks[0x25324] = function(S)
        -- 0x00025324 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00025328 JAL
        S.pc = 0x2528c
        return
end
EsoDoom.AotBlockInsnCounts[0x25324] = 2

EsoDoom.AotBlocks[0x2532c] = function(S)
        -- 0x0002532c ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00025330 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025334 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00025338 SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x0002533c JAL
        S.R1 = 0x25340
        S.pc = 0x24fa0
        return
end
EsoDoom.AotBlockInsnCounts[0x2532c] = 5

EsoDoom.AotBlocks[0x25340] = function(S)
        -- 0x00025340 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x00025344 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00025348 JAL
        S.pc = 0x252dc
        return
end
EsoDoom.AotBlockInsnCounts[0x25340] = 3

EsoDoom.AotBlocks[0x2534c] = function(S)
        -- 0x0002534c SLLI
        S.R13 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00025350 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00025354 LUI
        S.R14 = 0x484000
        -- 0x00025358 SLLI
        S.R13 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0002535c ADDI
        S.R14 = BitAnd((S.R14 + (588)), 0xFFFFFFFF)
        -- 0x00025360 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00025364 LW
        S.R11 = S.mem[(S.R14 + (0))] or 0
        -- 0x00025368 ADDI
        S.R14 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0002536c BNE
        if S.R11 ~= S.R14 then S.pc = 0x2532c else S.pc = 0x25370 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2534c] = 9

EsoDoom.AotBlocks[0x25370] = function(S)
        -- 0x00025370 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00025374 JAL
        S.pc = 0x252dc
        return
end
EsoDoom.AotBlockInsnCounts[0x25370] = 2

EsoDoom.AotBlocks[0x25378] = function(S)
        -- 0x00025378 ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0002537c JAL
        S.R1 = 0x25380
        S.pc = 0x24fa0
        return
end
EsoDoom.AotBlockInsnCounts[0x25378] = 2

EsoDoom.AotBlocks[0x25380] = function(S)
        -- 0x00025380 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00025384 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x00025388 SW
        S.mem[(S.R16 + (124))] = S.R15
        -- 0x0002538c JAL
        S.pc = 0x25288
        return
end
EsoDoom.AotBlockInsnCounts[0x25380] = 4

EsoDoom.AotBlocks[0x25390] = function(S)
        -- 0x00025390 ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00025394 BLTU
        if S.R15 < S.R11 then S.pc = 0x25448 else S.pc = 0x25398 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25390] = 2

EsoDoom.AotBlocks[0x25398] = function(S)
        -- 0x00025398 LUI
        S.R15 = 0x6b000
        -- 0x0002539c SLLI
        S.R11 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x000253a0 ADDI
        S.R15 = BitAnd((S.R15 + (40)), 0xFFFFFFFF)
        -- 0x000253a4 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x000253a8 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000253ac JALR
        do local t = S.R15 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25398] = 6

EsoDoom.AotBlocks[0x253b0] = function(S)
        -- 0x000253b0 LUI
        S.R15 = 0x1000
        -- 0x000253b4 ADDI
        S.R15 = BitAnd((S.R15 + (104)), 0xFFFFFFFF)
        -- 0x000253b8 SW
        S.mem[(S.R10 + (72))] = S.R15
        -- 0x000253bc ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000253c0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x253b0] = 5

EsoDoom.AotBlocks[0x253c4] = function(S)
        -- 0x000253c4 ADDI
        S.R15 = BitAnd((S.R0 + (1050)), 0xFFFFFFFF)
        -- 0x000253c8 SW
        S.mem[(S.R10 + (52))] = S.R15
        -- 0x000253cc ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000253d0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x253c4] = 4

EsoDoom.AotBlocks[0x253d4] = function(S)
        -- 0x000253d4 LW
        S.R15 = S.mem[(S.R10 + (40))] or 0
        -- 0x000253d8 ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x000253dc BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x253fc else S.pc = 0x253e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x253d4] = 3

EsoDoom.AotBlocks[0x253e0] = function(S)
        -- 0x000253e0 ADDI
        S.R15 = BitAnd((S.R15 + (100)), 0xFFFFFFFF)
        -- 0x000253e4 ADDI
        S.R14 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x000253e8 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x253f0 else S.pc = 0x253ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x253e0] = 3

EsoDoom.AotBlocks[0x253ec] = function(S)
        -- 0x000253ec ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000253f0 LW
        S.R14 = S.mem[(S.R10 + (0))] or 0
        -- 0x000253f4 SW
        S.mem[(S.R10 + (40))] = S.R15
        -- 0x000253f8 SW
        S.mem[(S.R14 + (108))] = S.R15
        -- 0x000253fc ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025400 SW
        S.mem[(S.R10 + (56))] = S.R15
        -- 0x00025404 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025408 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x253ec] = 8

EsoDoom.AotBlocks[0x253f0] = function(S)
        -- 0x000253f0 LW
        S.R14 = S.mem[(S.R10 + (0))] or 0
        -- 0x000253f4 SW
        S.mem[(S.R10 + (40))] = S.R15
        -- 0x000253f8 SW
        S.mem[(S.R14 + (108))] = S.R15
        -- 0x000253fc ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025400 SW
        S.mem[(S.R10 + (56))] = S.R15
        -- 0x00025404 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025408 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x253f0] = 7

EsoDoom.AotBlocks[0x253fc] = function(S)
        -- 0x000253fc ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025400 SW
        S.mem[(S.R10 + (56))] = S.R15
        -- 0x00025404 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025408 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x253fc] = 4

EsoDoom.AotBlocks[0x2540c] = function(S)
        -- 0x0002540c LW
        S.R13 = S.mem[(S.R10 + (0))] or 0
        -- 0x00025410 LUI
        S.R14 = 0x1000
        -- 0x00025414 LUI
        S.R12 = 0x40000
        -- 0x00025418 LW
        S.R15 = S.mem[(S.R13 + (104))] or 0
        -- 0x0002541c ADDI
        S.R14 = BitAnd((S.R14 + (-1996)), 0xFFFFFFFF)
        -- 0x00025420 SW
        S.mem[(S.R10 + (60))] = S.R14
        -- 0x00025424 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00025428 SW
        S.mem[(S.R13 + (104))] = S.R15
        -- 0x0002542c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025430 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2540c] = 10

EsoDoom.AotBlocks[0x25434] = function(S)
        -- 0x00025434 LUI
        S.R15 = 0x1000
        -- 0x00025438 ADDI
        S.R15 = BitAnd((S.R15 + (-1996)), 0xFFFFFFFF)
        -- 0x0002543c SW
        S.mem[(S.R10 + (64))] = S.R15
        -- 0x00025440 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025444 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25434] = 5

EsoDoom.AotBlocks[0x25448] = function(S)
        -- 0x00025448 SLLI
        S.R11 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x0002544c ADD
        S.R10 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x00025450 LW
        S.R15 = S.mem[(S.R10 + (52))] or 0
        -- 0x00025454 BNE
        if S.R15 ~= S.R0 then S.pc = 0x25468 else S.pc = 0x25458 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25448] = 4

EsoDoom.AotBlocks[0x2544c] = function(S)
        -- 0x0002544c ADD
        S.R10 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x00025450 LW
        S.R15 = S.mem[(S.R10 + (52))] or 0
        -- 0x00025454 BNE
        if S.R15 ~= S.R0 then S.pc = 0x25468 else S.pc = 0x25458 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2544c] = 3

EsoDoom.AotBlocks[0x25454] = function(S)
        -- 0x00025454 BNE
        if S.R15 ~= S.R0 then S.pc = 0x25468 else S.pc = 0x25458 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25454] = 1

EsoDoom.AotBlocks[0x25458] = function(S)
        -- 0x00025458 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002545c SW
        S.mem[(S.R10 + (52))] = S.R15
        -- 0x00025460 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025464 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25458] = 4

EsoDoom.AotBlocks[0x25468] = function(S)
        -- 0x00025468 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002546c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25468] = 2

EsoDoom.AotBlocks[0x25470] = function(S)
        -- 0x00025470 LW
        S.R15 = S.mem[(S.R10 + (20))] or 0
        -- 0x00025474 LW
        S.R13 = S.mem[(S.R11 + (20))] or 0
        -- 0x00025478 LW
        S.R14 = S.mem[(S.R11 + (68))] or 0
        -- 0x0002547c SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00025480 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x254cc else S.pc = 0x25484 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25470] = 5

EsoDoom.AotBlocks[0x25484] = function(S)
        -- 0x00025484 LUI
        S.R14 = 0xfff80000
        -- 0x00025488 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x254cc else S.pc = 0x2548c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25484] = 2

EsoDoom.AotBlocks[0x2548c] = function(S)
        -- 0x0002548c LW
        S.R15 = S.mem[(S.R11 + (108))] or 0
        -- 0x00025490 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x254cc else S.pc = 0x25494 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2548c] = 2

EsoDoom.AotBlocks[0x25494] = function(S)
        -- 0x00025494 LW
        S.R15 = S.mem[(S.R10 + (36))] or 0
        -- 0x00025498 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0002549c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000254a0 ADDI
        S.R12 = BitAnd((S.R0 + (38)), 0xFFFFFFFF)
        -- 0x000254a4 ADDI
        S.R15 = BitAnd((S.R15 + (-55)), 0xFFFFFFFF)
        -- 0x000254a8 LW
        S.R13 = S.mem[(S.R11 + (132))] or 0
        -- 0x000254ac ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000254b0 BLTU
        if S.R12 < S.R15 then S.pc = 0x254d0 else S.pc = 0x254b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25494] = 8

EsoDoom.AotBlocks[0x254b4] = function(S)
        -- 0x000254b4 LUI
        S.R12 = 0x6b000
        -- 0x000254b8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000254bc ADDI
        S.R12 = BitAnd((S.R12 + (64)), 0xFFFFFFFF)
        -- 0x000254c0 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x000254c4 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000254c8 JALR
        do local t = S.R15 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x254b4] = 6

EsoDoom.AotBlocks[0x254cc] = function(S)
        -- 0x000254cc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x254cc] = 1

EsoDoom.AotBlocks[0x254d0] = function(S)
        -- 0x000254d0 LUI
        S.R10 = 0x69000
        -- 0x000254d4 ADDI
        S.R10 = BitAnd((S.R10 + (1764)), 0xFFFFFFFF)
        -- 0x000254d8 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x000254dc SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x000254e0 JAL
        S.R1 = 0x254e4
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x254d0] = 5

EsoDoom.AotBlocks[0x254e4] = function(S)
        -- 0x000254e4 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x000254e8 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x000254ec LW
        S.R15 = S.mem[(S.R14 + (104))] or 0
        -- 0x000254f0 SLLI
        S.R12 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x000254f4 BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x25504 else S.pc = 0x254f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x254e4] = 5

EsoDoom.AotBlocks[0x254ec] = function(S)
        -- 0x000254ec LW
        S.R15 = S.mem[(S.R14 + (104))] or 0
        -- 0x000254f0 SLLI
        S.R12 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x000254f4 BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x25504 else S.pc = 0x254f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x254ec] = 3

EsoDoom.AotBlocks[0x254f8] = function(S)
        -- 0x000254f8 LW
        S.R15 = S.mem[(S.R13 + (216))] or 0
        -- 0x000254fc ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00025500 SW
        S.mem[(S.R13 + (216))] = S.R15
        -- 0x00025504 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00025508 SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x0002550c JAL
        S.R1 = 0x25510
        S.pc = 0x29bcc
        return
end
EsoDoom.AotBlockInsnCounts[0x254f8] = 6

EsoDoom.AotBlocks[0x25504] = function(S)
        -- 0x00025504 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00025508 SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x0002550c JAL
        S.R1 = 0x25510
        S.pc = 0x29bcc
        return
end
EsoDoom.AotBlockInsnCounts[0x25504] = 3

EsoDoom.AotBlocks[0x25510] = function(S)
        -- 0x00025510 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x00025514 LW
        S.R15 = S.mem[(S.R13 + (232))] or 0
        -- 0x00025518 ADDI
        S.R15 = BitAnd((S.R15 + (6)), 0xFFFFFFFF)
        -- 0x0002551c SW
        S.mem[(S.R13 + (232))] = S.R15
        -- 0x00025520 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00025524 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00025528 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25510] = 7

EsoDoom.AotBlocks[0x25520] = function(S)
        -- 0x00025520 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00025524 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00025528 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25520] = 3

EsoDoom.AotBlocks[0x2552c] = function(S)
        -- 0x0002552c LW
        S.R12 = S.mem[(S.R13 + (44))] or 0
        -- 0x00025530 ADDI
        S.R15 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00025534 BLT
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x25520 else S.pc = 0x25538 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2552c] = 3

EsoDoom.AotBlocks[0x25538] = function(S)
        -- 0x00025538 LUI
        S.R15 = 0x69000
        -- 0x0002553c ADDI
        S.R15 = BitAnd((S.R15 + (780)), 0xFFFFFFFF)
        -- 0x00025540 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025544 ADDI
        S.R12 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00025548 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x0002554c SW
        S.mem[(S.R13 + (48))] = S.R11
        -- 0x00025550 SW
        S.mem[(S.R13 + (44))] = S.R12
        -- 0x00025554 JAL
        S.pc = 0x254ec
        return
end
EsoDoom.AotBlockInsnCounts[0x25538] = 8

EsoDoom.AotBlocks[0x25550] = function(S)
        -- 0x00025550 SW
        S.mem[(S.R13 + (44))] = S.R12
        -- 0x00025554 JAL
        S.pc = 0x254ec
        return
end
EsoDoom.AotBlockInsnCounts[0x25550] = 2

EsoDoom.AotBlocks[0x25558] = function(S)
        -- 0x00025558 LW
        S.R12 = S.mem[(S.R13 + (44))] or 0
        -- 0x0002555c ADDI
        S.R15 = BitAnd((S.R0 + (199)), 0xFFFFFFFF)
        -- 0x00025560 BLT
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x25520 else S.pc = 0x25564 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25558] = 3

EsoDoom.AotBlocks[0x25564] = function(S)
        -- 0x00025564 LUI
        S.R15 = 0x69000
        -- 0x00025568 ADDI
        S.R15 = BitAnd((S.R15 + (804)), 0xFFFFFFFF)
        -- 0x0002556c ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00025570 ADDI
        S.R12 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x00025574 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025578 SW
        S.mem[(S.R13 + (48))] = S.R11
        -- 0x0002557c SW
        S.mem[(S.R13 + (44))] = S.R12
        -- 0x00025580 JAL
        S.pc = 0x254ec
        return
end
EsoDoom.AotBlockInsnCounts[0x25564] = 8

EsoDoom.AotBlocks[0x25584] = function(S)
        -- 0x00025584 LW
        S.R15 = S.mem[(S.R13 + (40))] or 0
        -- 0x00025588 ADDI
        S.R12 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x0002558c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00025590 BGE
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x25598 else S.pc = 0x25594 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25584] = 4

EsoDoom.AotBlocks[0x25594] = function(S)
        -- 0x00025594 ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00025598 LW
        S.R11 = S.mem[(S.R13 + (0))] or 0
        -- 0x0002559c SW
        S.mem[(S.R13 + (40))] = S.R15
        -- 0x000255a0 LUI
        S.R12 = 0x69000
        -- 0x000255a4 SW
        S.mem[(S.R11 + (108))] = S.R15
        -- 0x000255a8 ADDI
        S.R15 = BitAnd((S.R12 + (832)), 0xFFFFFFFF)
        -- 0x000255ac SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x000255b0 JAL
        S.pc = 0x254ec
        return
end
EsoDoom.AotBlockInsnCounts[0x25594] = 8

EsoDoom.AotBlocks[0x25598] = function(S)
        -- 0x00025598 LW
        S.R11 = S.mem[(S.R13 + (0))] or 0
        -- 0x0002559c SW
        S.mem[(S.R13 + (40))] = S.R15
        -- 0x000255a0 LUI
        S.R12 = 0x69000
        -- 0x000255a4 SW
        S.mem[(S.R11 + (108))] = S.R15
        -- 0x000255a8 ADDI
        S.R15 = BitAnd((S.R12 + (832)), 0xFFFFFFFF)
        -- 0x000255ac SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x000255b0 JAL
        S.pc = 0x254ec
        return
end
EsoDoom.AotBlockInsnCounts[0x25598] = 7

EsoDoom.AotBlocks[0x255b4] = function(S)
        -- 0x000255b4 LW
        S.R15 = S.mem[(S.R13 + (44))] or 0
        -- 0x000255b8 ADDI
        S.R12 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x000255bc ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000255c0 BGE
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x255c8 else S.pc = 0x255c4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x255b4] = 4

EsoDoom.AotBlocks[0x255c4] = function(S)
        -- 0x000255c4 ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000255c8 LW
        S.R12 = S.mem[(S.R13 + (48))] or 0
        -- 0x000255cc SW
        S.mem[(S.R13 + (44))] = S.R15
        -- 0x000255d0 BNE
        if S.R12 ~= S.R0 then S.pc = 0x255dc else S.pc = 0x255d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x255c4] = 4

EsoDoom.AotBlocks[0x255c8] = function(S)
        -- 0x000255c8 LW
        S.R12 = S.mem[(S.R13 + (48))] or 0
        -- 0x000255cc SW
        S.mem[(S.R13 + (44))] = S.R15
        -- 0x000255d0 BNE
        if S.R12 ~= S.R0 then S.pc = 0x255dc else S.pc = 0x255d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x255c8] = 3

EsoDoom.AotBlocks[0x255d4] = function(S)
        -- 0x000255d4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000255d8 SW
        S.mem[(S.R13 + (48))] = S.R15
        -- 0x000255dc LUI
        S.R15 = 0x69000
        -- 0x000255e0 ADDI
        S.R15 = BitAnd((S.R15 + (860)), 0xFFFFFFFF)
        -- 0x000255e4 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x000255e8 JAL
        S.pc = 0x254ec
        return
end
EsoDoom.AotBlockInsnCounts[0x255d4] = 6

EsoDoom.AotBlocks[0x255dc] = function(S)
        -- 0x000255dc LUI
        S.R15 = 0x69000
        -- 0x000255e0 ADDI
        S.R15 = BitAnd((S.R15 + (860)), 0xFFFFFFFF)
        -- 0x000255e4 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x000255e8 JAL
        S.pc = 0x254ec
        return
end
EsoDoom.AotBlockInsnCounts[0x255dc] = 4

EsoDoom.AotBlocks[0x255ec] = function(S)
        -- 0x000255ec LW
        S.R15 = S.mem[(S.R13 + (76))] or 0
        -- 0x000255f0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x25610 else S.pc = 0x255f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x255ec] = 2

EsoDoom.AotBlocks[0x255f4] = function(S)
        -- 0x000255f4 LUI
        S.R15 = 0x69000
        -- 0x000255f8 ADDI
        S.R15 = BitAnd((S.R15 + (916)), 0xFFFFFFFF)
        -- 0x000255fc ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00025600 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025604 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025608 SW
        S.mem[(S.R13 + (232))] = S.R11
        -- 0x0002560c SW
        S.mem[(S.R13 + (76))] = S.R12
        -- 0x00025610 LW
        S.R15 = S.mem[(S.R3 + (-772))] or 0
        -- 0x00025614 BEQ
        if S.R15 == S.R0 then S.pc = 0x254ec else S.pc = 0x25618 end
        return
end
EsoDoom.AotBlockInsnCounts[0x255f4] = 9

EsoDoom.AotBlocks[0x25610] = function(S)
        -- 0x00025610 LW
        S.R15 = S.mem[(S.R3 + (-772))] or 0
        -- 0x00025614 BEQ
        if S.R15 == S.R0 then S.pc = 0x254ec else S.pc = 0x25618 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25610] = 2

EsoDoom.AotBlocks[0x25618] = function(S)
        -- 0x00025618 JAL
        S.pc = 0x25520
        return
end
EsoDoom.AotBlockInsnCounts[0x25618] = 1

EsoDoom.AotBlocks[0x2561c] = function(S)
        -- 0x0002561c LW
        S.R15 = S.mem[(S.R13 + (84))] or 0
        -- 0x00025620 BNE
        if S.R15 ~= S.R0 then S.pc = 0x25610 else S.pc = 0x25624 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2561c] = 2

EsoDoom.AotBlocks[0x25624] = function(S)
        -- 0x00025624 LUI
        S.R15 = 0x69000
        -- 0x00025628 ADDI
        S.R15 = BitAnd((S.R15 + (972)), 0xFFFFFFFF)
        -- 0x0002562c ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00025630 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025634 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025638 SW
        S.mem[(S.R13 + (232))] = S.R11
        -- 0x0002563c SW
        S.mem[(S.R13 + (84))] = S.R12
        -- 0x00025640 JAL
        S.pc = 0x25610
        return
end
EsoDoom.AotBlockInsnCounts[0x25624] = 8

EsoDoom.AotBlocks[0x25644] = function(S)
        -- 0x00025644 LW
        S.R15 = S.mem[(S.R13 + (80))] or 0
        -- 0x00025648 BNE
        if S.R15 ~= S.R0 then S.pc = 0x25610 else S.pc = 0x2564c end
        return
end
EsoDoom.AotBlockInsnCounts[0x25644] = 2

EsoDoom.AotBlocks[0x2564c] = function(S)
        -- 0x0002564c LUI
        S.R15 = 0x69000
        -- 0x00025650 ADDI
        S.R15 = BitAnd((S.R15 + (944)), 0xFFFFFFFF)
        -- 0x00025654 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00025658 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002565c SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025660 SW
        S.mem[(S.R13 + (232))] = S.R11
        -- 0x00025664 SW
        S.mem[(S.R13 + (80))] = S.R12
        -- 0x00025668 JAL
        S.pc = 0x25610
        return
end
EsoDoom.AotBlockInsnCounts[0x2564c] = 8

EsoDoom.AotBlocks[0x2566c] = function(S)
        -- 0x0002566c LW
        S.R15 = S.mem[(S.R13 + (88))] or 0
        -- 0x00025670 BNE
        if S.R15 ~= S.R0 then S.pc = 0x25610 else S.pc = 0x25674 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2566c] = 2

EsoDoom.AotBlocks[0x25674] = function(S)
        -- 0x00025674 LUI
        S.R15 = 0x69000
        -- 0x00025678 ADDI
        S.R15 = BitAnd((S.R15 + (1000)), 0xFFFFFFFF)
        -- 0x0002567c ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00025680 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025684 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025688 SW
        S.mem[(S.R13 + (232))] = S.R11
        -- 0x0002568c SW
        S.mem[(S.R13 + (88))] = S.R12
        -- 0x00025690 JAL
        S.pc = 0x25610
        return
end
EsoDoom.AotBlockInsnCounts[0x25674] = 8

EsoDoom.AotBlocks[0x25694] = function(S)
        -- 0x00025694 LW
        S.R15 = S.mem[(S.R13 + (96))] or 0
        -- 0x00025698 BNE
        if S.R15 ~= S.R0 then S.pc = 0x25610 else S.pc = 0x2569c end
        return
end
EsoDoom.AotBlockInsnCounts[0x25694] = 2

EsoDoom.AotBlocks[0x2569c] = function(S)
        -- 0x0002569c LUI
        S.R15 = 0x69000
        -- 0x000256a0 ADDI
        S.R15 = BitAnd((S.R15 + (1060)), 0xFFFFFFFF)
        -- 0x000256a4 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x000256a8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000256ac SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x000256b0 SW
        S.mem[(S.R13 + (232))] = S.R11
        -- 0x000256b4 SW
        S.mem[(S.R13 + (96))] = S.R12
        -- 0x000256b8 JAL
        S.pc = 0x25610
        return
end
EsoDoom.AotBlockInsnCounts[0x2569c] = 8

EsoDoom.AotBlocks[0x256bc] = function(S)
        -- 0x000256bc LW
        S.R15 = S.mem[(S.R13 + (92))] or 0
        -- 0x000256c0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x25610 else S.pc = 0x256c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x256bc] = 2

EsoDoom.AotBlocks[0x256c4] = function(S)
        -- 0x000256c4 LUI
        S.R15 = 0x69000
        -- 0x000256c8 ADDI
        S.R15 = BitAnd((S.R15 + (1028)), 0xFFFFFFFF)
        -- 0x000256cc ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x000256d0 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000256d4 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x000256d8 SW
        S.mem[(S.R13 + (232))] = S.R11
        -- 0x000256dc SW
        S.mem[(S.R13 + (92))] = S.R12
        -- 0x000256e0 JAL
        S.pc = 0x25610
        return
end
EsoDoom.AotBlockInsnCounts[0x256c4] = 8

EsoDoom.AotBlocks[0x256e4] = function(S)
        -- 0x000256e4 LW
        S.R15 = S.mem[(S.R13 + (40))] or 0
        -- 0x000256e8 ADDI
        S.R12 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x000256ec BLT
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x25520 else S.pc = 0x256f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x256e4] = 3

EsoDoom.AotBlocks[0x256f0] = function(S)
        -- 0x000256f0 ADDI
        S.R15 = BitAnd((S.R15 + (10)), 0xFFFFFFFF)
        -- 0x000256f4 ADDI
        S.R12 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x000256f8 BGE
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x25700 else S.pc = 0x256fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x256f0] = 3

EsoDoom.AotBlocks[0x256fc] = function(S)
        -- 0x000256fc ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00025700 LW
        S.R11 = S.mem[(S.R13 + (0))] or 0
        -- 0x00025704 SW
        S.mem[(S.R13 + (40))] = S.R15
        -- 0x00025708 LUI
        S.R12 = 0x69000
        -- 0x0002570c SW
        S.mem[(S.R11 + (108))] = S.R15
        -- 0x00025710 ADDI
        S.R15 = BitAnd((S.R12 + (1088)), 0xFFFFFFFF)
        -- 0x00025714 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025718 JAL
        S.pc = 0x254ec
        return
end
EsoDoom.AotBlockInsnCounts[0x256fc] = 8

EsoDoom.AotBlocks[0x25700] = function(S)
        -- 0x00025700 LW
        S.R11 = S.mem[(S.R13 + (0))] or 0
        -- 0x00025704 SW
        S.mem[(S.R13 + (40))] = S.R15
        -- 0x00025708 LUI
        S.R12 = 0x69000
        -- 0x0002570c SW
        S.mem[(S.R11 + (108))] = S.R15
        -- 0x00025710 ADDI
        S.R15 = BitAnd((S.R12 + (1088)), 0xFFFFFFFF)
        -- 0x00025714 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025718 JAL
        S.pc = 0x254ec
        return
end
EsoDoom.AotBlockInsnCounts[0x25700] = 7

EsoDoom.AotBlocks[0x2571c] = function(S)
        -- 0x0002571c LW
        S.R15 = S.mem[(S.R13 + (40))] or 0
        -- 0x00025720 ADDI
        S.R12 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00025724 BLT
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x25520 else S.pc = 0x25728 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2571c] = 3

EsoDoom.AotBlocks[0x25728] = function(S)
        -- 0x00025728 ADDI
        S.R15 = BitAnd((S.R15 + (25)), 0xFFFFFFFF)
        -- 0x0002572c ADDI
        S.R12 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00025730 LW
        S.R11 = S.mem[(S.R13 + (0))] or 0
        -- 0x00025734 BLT
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x25de0 else S.pc = 0x25738 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25728] = 4

EsoDoom.AotBlocks[0x25738] = function(S)
        -- 0x00025738 SW
        S.mem[(S.R13 + (40))] = S.R15
        -- 0x0002573c SW
        S.mem[(S.R11 + (108))] = S.R15
        -- 0x00025740 ADDI
        S.R12 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x00025744 BLT
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x25de8 else S.pc = 0x25748 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25738] = 4

EsoDoom.AotBlocks[0x25748] = function(S)
        -- 0x00025748 LUI
        S.R15 = 0x69000
        -- 0x0002574c ADDI
        S.R15 = BitAnd((S.R15 + (1112)), 0xFFFFFFFF)
        -- 0x00025750 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025754 JAL
        S.pc = 0x254ec
        return
end
EsoDoom.AotBlockInsnCounts[0x25748] = 4

EsoDoom.AotBlocks[0x25758] = function(S)
        -- 0x00025758 LW
        S.R15 = S.mem[(S.R13 + (40))] or 0
        -- 0x0002575c ADDI
        S.R12 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x00025760 ADDI
        S.R15 = BitAnd((S.R15 + (100)), 0xFFFFFFFF)
        -- 0x00025764 BGE
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2576c else S.pc = 0x25768 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25758] = 4

EsoDoom.AotBlocks[0x25768] = function(S)
        -- 0x00025768 ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002576c LW
        S.R11 = S.mem[(S.R13 + (0))] or 0
        -- 0x00025770 SW
        S.mem[(S.R13 + (40))] = S.R15
        -- 0x00025774 LUI
        S.R12 = 0x69000
        -- 0x00025778 SW
        S.mem[(S.R11 + (108))] = S.R15
        -- 0x0002577c ADDI
        S.R15 = BitAnd((S.R12 + (888)), 0xFFFFFFFF)
        -- 0x00025780 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025784 JAL
        S.pc = 0x254ec
        return
end
EsoDoom.AotBlockInsnCounts[0x25768] = 8

EsoDoom.AotBlocks[0x2576c] = function(S)
        -- 0x0002576c LW
        S.R11 = S.mem[(S.R13 + (0))] or 0
        -- 0x00025770 SW
        S.mem[(S.R13 + (40))] = S.R15
        -- 0x00025774 LUI
        S.R12 = 0x69000
        -- 0x00025778 SW
        S.mem[(S.R11 + (108))] = S.R15
        -- 0x0002577c ADDI
        S.R15 = BitAnd((S.R12 + (888)), 0xFFFFFFFF)
        -- 0x00025780 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025784 JAL
        S.pc = 0x254ec
        return
end
EsoDoom.AotBlockInsnCounts[0x2576c] = 7

EsoDoom.AotBlocks[0x25788] = function(S)
        -- 0x00025788 LUI
        S.R15 = 0x69000
        -- 0x0002578c ADDI
        S.R15 = BitAnd((S.R15 + (1180)), 0xFFFFFFFF)
        -- 0x00025790 ADDI
        S.R12 = BitAnd((S.R0 + (1050)), 0xFFFFFFFF)
        -- 0x00025794 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025798 SW
        S.mem[(S.R13 + (52))] = S.R12
        -- 0x0002579c JAL
        S.pc = 0x254ec
        return
end
EsoDoom.AotBlockInsnCounts[0x25788] = 6

EsoDoom.AotBlocks[0x257a0] = function(S)
        -- 0x000257a0 LW
        S.R15 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x000257a4 ADDI
        S.R12 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000257a8 BNE
        if S.R15 ~= S.R12 then S.pc = 0x25520 else S.pc = 0x257ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x257a0] = 3

EsoDoom.AotBlocks[0x257ac] = function(S)
        -- 0x000257ac LW
        S.R11 = S.mem[(S.R13 + (0))] or 0
        -- 0x000257b0 ADDI
        S.R12 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x000257b4 LW
        S.R10 = S.mem[(S.R13 + (44))] or 0
        -- 0x000257b8 SW
        S.mem[(S.R13 + (40))] = S.R12
        -- 0x000257bc SW
        S.mem[(S.R11 + (108))] = S.R12
        -- 0x000257c0 ADDI
        S.R11 = BitAnd((S.R0 + (199)), 0xFFFFFFFF)
        -- 0x000257c4 BLT
        do local a = S.R11; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x257d0 else S.pc = 0x257c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x257ac] = 7

EsoDoom.AotBlocks[0x257c8] = function(S)
        -- 0x000257c8 SW
        S.mem[(S.R13 + (48))] = S.R15
        -- 0x000257cc SW
        S.mem[(S.R13 + (44))] = S.R12
        -- 0x000257d0 LUI
        S.R15 = 0x69000
        -- 0x000257d4 ADDI
        S.R15 = BitAnd((S.R15 + (904)), 0xFFFFFFFF)
        -- 0x000257d8 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x000257dc JAL
        S.pc = 0x254ec
        return
end
EsoDoom.AotBlockInsnCounts[0x257c8] = 6

EsoDoom.AotBlocks[0x257d0] = function(S)
        -- 0x000257d0 LUI
        S.R15 = 0x69000
        -- 0x000257d4 ADDI
        S.R15 = BitAnd((S.R15 + (904)), 0xFFFFFFFF)
        -- 0x000257d8 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x000257dc JAL
        S.pc = 0x254ec
        return
end
EsoDoom.AotBlockInsnCounts[0x257d0] = 4

EsoDoom.AotBlocks[0x257e0] = function(S)
        -- 0x000257e0 LUI
        S.R15 = 0x69000
        -- 0x000257e4 LUI
        S.R12 = 0x1000
        -- 0x000257e8 ADDI
        S.R12 = BitAnd((S.R12 + (-1996)), 0xFFFFFFFF)
        -- 0x000257ec ADDI
        S.R15 = BitAnd((S.R15 + (1236)), 0xFFFFFFFF)
        -- 0x000257f0 SW
        S.mem[(S.R13 + (64))] = S.R12
        -- 0x000257f4 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x000257f8 JAL
        S.pc = 0x254ec
        return
end
EsoDoom.AotBlockInsnCounts[0x257e0] = 7

EsoDoom.AotBlocks[0x257fc] = function(S)
        -- 0x000257fc LW
        S.R15 = S.mem[(S.R13 + (68))] or 0
        -- 0x00025800 BNE
        if S.R15 ~= S.R0 then S.pc = 0x25520 else S.pc = 0x25804 end
        return
end
EsoDoom.AotBlockInsnCounts[0x257fc] = 2

EsoDoom.AotBlocks[0x25804] = function(S)
        -- 0x00025804 LUI
        S.R15 = 0x69000
        -- 0x00025808 ADDI
        S.R15 = BitAnd((S.R15 + (1264)), 0xFFFFFFFF)
        -- 0x0002580c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025810 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025814 SW
        S.mem[(S.R13 + (68))] = S.R12
        -- 0x00025818 JAL
        S.pc = 0x254ec
        return
end
EsoDoom.AotBlockInsnCounts[0x25804] = 6

EsoDoom.AotBlocks[0x2581c] = function(S)
        -- 0x0002581c LUI
        S.R15 = 0x69000
        -- 0x00025820 LUI
        S.R12 = 0x1000
        -- 0x00025824 ADDI
        S.R12 = BitAnd((S.R12 + (104)), 0xFFFFFFFF)
        -- 0x00025828 ADDI
        S.R15 = BitAnd((S.R15 + (1284)), 0xFFFFFFFF)
        -- 0x0002582c SW
        S.mem[(S.R13 + (72))] = S.R12
        -- 0x00025830 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025834 JAL
        S.pc = 0x254ec
        return
end
EsoDoom.AotBlockInsnCounts[0x2581c] = 7

EsoDoom.AotBlocks[0x25838] = function(S)
        -- 0x00025838 LW
        S.R15 = S.mem[(S.R13 + (40))] or 0
        -- 0x0002583c ADDI
        S.R12 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00025840 BLT
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x25860 else S.pc = 0x25844 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25838] = 3

EsoDoom.AotBlocks[0x25844] = function(S)
        -- 0x00025844 ADDI
        S.R15 = BitAnd((S.R15 + (100)), 0xFFFFFFFF)
        -- 0x00025848 ADDI
        S.R12 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x0002584c BGE
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x25854 else S.pc = 0x25850 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25844] = 3

EsoDoom.AotBlocks[0x25850] = function(S)
        -- 0x00025850 ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00025854 LW
        S.R12 = S.mem[(S.R13 + (0))] or 0
        -- 0x00025858 SW
        S.mem[(S.R13 + (40))] = S.R15
        -- 0x0002585c SW
        S.mem[(S.R12 + (108))] = S.R15
        -- 0x00025860 LUI
        S.R15 = 0x69000
        -- 0x00025864 LW
        S.R12 = S.mem[(S.R13 + (120))] or 0
        -- 0x00025868 ADDI
        S.R15 = BitAnd((S.R15 + (1200)), 0xFFFFFFFF)
        -- 0x0002586c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025870 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025874 SW
        S.mem[(S.R13 + (56))] = S.R11
        -- 0x00025878 BEQ
        if S.R12 == S.R0 then S.pc = 0x254ec else S.pc = 0x2587c end
        return
end
EsoDoom.AotBlockInsnCounts[0x25850] = 11

EsoDoom.AotBlocks[0x25854] = function(S)
        -- 0x00025854 LW
        S.R12 = S.mem[(S.R13 + (0))] or 0
        -- 0x00025858 SW
        S.mem[(S.R13 + (40))] = S.R15
        -- 0x0002585c SW
        S.mem[(S.R12 + (108))] = S.R15
        -- 0x00025860 LUI
        S.R15 = 0x69000
        -- 0x00025864 LW
        S.R12 = S.mem[(S.R13 + (120))] or 0
        -- 0x00025868 ADDI
        S.R15 = BitAnd((S.R15 + (1200)), 0xFFFFFFFF)
        -- 0x0002586c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025870 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025874 SW
        S.mem[(S.R13 + (56))] = S.R11
        -- 0x00025878 BEQ
        if S.R12 == S.R0 then S.pc = 0x254ec else S.pc = 0x2587c end
        return
end
EsoDoom.AotBlockInsnCounts[0x25854] = 10

EsoDoom.AotBlocks[0x25860] = function(S)
        -- 0x00025860 LUI
        S.R15 = 0x69000
        -- 0x00025864 LW
        S.R12 = S.mem[(S.R13 + (120))] or 0
        -- 0x00025868 ADDI
        S.R15 = BitAnd((S.R15 + (1200)), 0xFFFFFFFF)
        -- 0x0002586c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025870 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025874 SW
        S.mem[(S.R13 + (56))] = S.R11
        -- 0x00025878 BEQ
        if S.R12 == S.R0 then S.pc = 0x254ec else S.pc = 0x2587c end
        return
end
EsoDoom.AotBlockInsnCounts[0x25860] = 7

EsoDoom.AotBlocks[0x2587c] = function(S)
        -- 0x0002587c SW
        S.mem[(S.R13 + (124))] = S.R0
        -- 0x00025880 JAL
        S.pc = 0x254ec
        return
end
EsoDoom.AotBlockInsnCounts[0x2587c] = 2

EsoDoom.AotBlocks[0x25884] = function(S)
        -- 0x00025884 LW
        S.R11 = S.mem[(S.R13 + (0))] or 0
        -- 0x00025888 LUI
        S.R15 = 0x1000
        -- 0x0002588c ADDI
        S.R15 = BitAnd((S.R15 + (-1996)), 0xFFFFFFFF)
        -- 0x00025890 LW
        S.R12 = S.mem[(S.R11 + (104))] or 0
        -- 0x00025894 LUI
        S.R10 = 0x40000
        -- 0x00025898 SW
        S.mem[(S.R13 + (60))] = S.R15
        -- 0x0002589c OR
        S.R12 = BitAnd(EsoDoom.BitOr(S.R12, S.R10), 0xFFFFFFFF)
        -- 0x000258a0 LUI
        S.R15 = 0x69000
        -- 0x000258a4 SW
        S.mem[(S.R11 + (104))] = S.R12
        -- 0x000258a8 ADDI
        S.R15 = BitAnd((S.R15 + (1212)), 0xFFFFFFFF)
        -- 0x000258ac SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x000258b0 JAL
        S.pc = 0x254ec
        return
end
EsoDoom.AotBlockInsnCounts[0x25884] = 12

EsoDoom.AotBlocks[0x258b4] = function(S)
        -- 0x000258b4 LW
        S.R15 = S.mem[(S.R10 + (104))] or 0
        -- 0x000258b8 LW
        S.R12 = S.mem[(S.R13 + (164))] or 0
        -- 0x000258bc LW
        S.R11 = S.mem[(S.R13 + (180))] or 0
        -- 0x000258c0 SLLI
        S.R10 = BitAnd((S.R15 * 16384), 0xFFFFFFFF)
        -- 0x000258c4 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x25dc0 else S.pc = 0x258c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x258b4] = 5

EsoDoom.AotBlocks[0x258c8] = function(S)
        -- 0x000258c8 BEQ
        if S.R11 == S.R12 then S.pc = 0x25520 else S.pc = 0x258cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x258c8] = 1

EsoDoom.AotBlocks[0x258cc] = function(S)
        -- 0x000258cc LUI
        S.R15 = 0x490000
        -- 0x000258d0 LW
        S.R16 = S.mem[(S.R15 + (-588))] or 0
        -- 0x000258d4 LW
        S.R10 = S.mem[(S.R3 + (-716))] or 0
        -- 0x000258d8 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R16, 31), 0xFFFFFFFF)
        -- 0x000258dc ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x000258e0 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0xfffffffb)
        -- 0x000258e4 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x000258e8 BEQ
        if S.R10 == S.R0 then S.pc = 0x25dd8 else S.pc = 0x258ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x258cc] = 8

EsoDoom.AotBlocks[0x258ec] = function(S)
        -- 0x000258ec ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x000258f0 BGE
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x258f8 else S.pc = 0x258f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x258ec] = 2

EsoDoom.AotBlocks[0x258f4] = function(S)
        -- 0x000258f4 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000258f8 SW
        S.mem[(S.R13 + (164))] = S.R15
        -- 0x000258fc BNE
        if S.R12 ~= S.R0 then S.pc = 0x25918 else S.pc = 0x25900 end
        return
end
EsoDoom.AotBlockInsnCounts[0x258f4] = 3

EsoDoom.AotBlocks[0x258f8] = function(S)
        -- 0x000258f8 SW
        S.mem[(S.R13 + (164))] = S.R15
        -- 0x000258fc BNE
        if S.R12 ~= S.R0 then S.pc = 0x25918 else S.pc = 0x25900 end
        return
end
EsoDoom.AotBlockInsnCounts[0x258f8] = 2

EsoDoom.AotBlocks[0x25900] = function(S)
        -- 0x00025900 LW
        S.R15 = S.mem[(S.R13 + (120))] or 0
        -- 0x00025904 BNE
        if S.R15 ~= S.R0 then S.pc = 0x25918 else S.pc = 0x25908 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25900] = 2

EsoDoom.AotBlocks[0x25908] = function(S)
        -- 0x00025908 LW
        S.R15 = S.mem[(S.R13 + (140))] or 0
        -- 0x0002590c BEQ
        if S.R15 == S.R0 then S.pc = 0x25e54 else S.pc = 0x25910 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25908] = 2

EsoDoom.AotBlocks[0x25910] = function(S)
        -- 0x00025910 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00025914 SW
        S.mem[(S.R13 + (124))] = S.R15
        -- 0x00025918 LUI
        S.R15 = 0x69000
        -- 0x0002591c ADDI
        S.R15 = BitAnd((S.R15 + (1312)), 0xFFFFFFFF)
        -- 0x00025920 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025924 JAL
        S.pc = 0x254ec
        return
end
EsoDoom.AotBlockInsnCounts[0x25910] = 6

EsoDoom.AotBlocks[0x25918] = function(S)
        -- 0x00025918 LUI
        S.R15 = 0x69000
        -- 0x0002591c ADDI
        S.R15 = BitAnd((S.R15 + (1312)), 0xFFFFFFFF)
        -- 0x00025920 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025924 JAL
        S.pc = 0x254ec
        return
end
EsoDoom.AotBlockInsnCounts[0x25918] = 4

EsoDoom.AotBlocks[0x25928] = function(S)
        -- 0x00025928 LW
        S.R12 = S.mem[(S.R13 + (164))] or 0
        -- 0x0002592c LW
        S.R11 = S.mem[(S.R13 + (180))] or 0
        -- 0x00025930 BEQ
        if S.R12 == S.R11 then S.pc = 0x25520 else S.pc = 0x25934 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25928] = 3

EsoDoom.AotBlocks[0x25934] = function(S)
        -- 0x00025934 LUI
        S.R10 = 0x490000
        -- 0x00025938 LW
        S.R16 = S.mem[(S.R10 + (-588))] or 0
        -- 0x0002593c LW
        S.R10 = S.mem[(S.R3 + (-716))] or 0
        -- 0x00025940 SLLI
        S.R15 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x00025944 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0xfffffffb)
        -- 0x00025948 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x0002594c BNE
        if S.R10 ~= S.R0 then S.pc = 0x25954 else S.pc = 0x25950 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25934] = 7

EsoDoom.AotBlocks[0x25950] = function(S)
        -- 0x00025950 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00025954 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00025958 BGE
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x25960 else S.pc = 0x2595c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25950] = 3

EsoDoom.AotBlocks[0x25954] = function(S)
        -- 0x00025954 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00025958 BGE
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x25960 else S.pc = 0x2595c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25954] = 2

EsoDoom.AotBlocks[0x2595c] = function(S)
        -- 0x0002595c ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00025960 SW
        S.mem[(S.R13 + (164))] = S.R15
        -- 0x00025964 BNE
        if S.R12 ~= S.R0 then S.pc = 0x25980 else S.pc = 0x25968 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2595c] = 3

EsoDoom.AotBlocks[0x25960] = function(S)
        -- 0x00025960 SW
        S.mem[(S.R13 + (164))] = S.R15
        -- 0x00025964 BNE
        if S.R12 ~= S.R0 then S.pc = 0x25980 else S.pc = 0x25968 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25960] = 2

EsoDoom.AotBlocks[0x25968] = function(S)
        -- 0x00025968 LW
        S.R15 = S.mem[(S.R13 + (120))] or 0
        -- 0x0002596c BNE
        if S.R15 ~= S.R0 then S.pc = 0x25980 else S.pc = 0x25970 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25968] = 2

EsoDoom.AotBlocks[0x25970] = function(S)
        -- 0x00025970 LW
        S.R15 = S.mem[(S.R13 + (140))] or 0
        -- 0x00025974 BEQ
        if S.R15 == S.R0 then S.pc = 0x25e48 else S.pc = 0x25978 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25970] = 2

EsoDoom.AotBlocks[0x25978] = function(S)
        -- 0x00025978 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0002597c SW
        S.mem[(S.R13 + (124))] = S.R15
        -- 0x00025980 LUI
        S.R15 = 0x69000
        -- 0x00025984 ADDI
        S.R15 = BitAnd((S.R15 + (1332)), 0xFFFFFFFF)
        -- 0x00025988 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x0002598c JAL
        S.pc = 0x254ec
        return
end
EsoDoom.AotBlockInsnCounts[0x25978] = 6

EsoDoom.AotBlocks[0x25980] = function(S)
        -- 0x00025980 LUI
        S.R15 = 0x69000
        -- 0x00025984 ADDI
        S.R15 = BitAnd((S.R15 + (1332)), 0xFFFFFFFF)
        -- 0x00025988 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x0002598c JAL
        S.pc = 0x254ec
        return
end
EsoDoom.AotBlockInsnCounts[0x25980] = 4

EsoDoom.AotBlocks[0x25990] = function(S)
        -- 0x00025990 LW
        S.R12 = S.mem[(S.R13 + (176))] or 0
        -- 0x00025994 LW
        S.R11 = S.mem[(S.R13 + (192))] or 0
        -- 0x00025998 BEQ
        if S.R12 == S.R11 then S.pc = 0x25520 else S.pc = 0x2599c end
        return
end
EsoDoom.AotBlockInsnCounts[0x25990] = 3

EsoDoom.AotBlocks[0x2599c] = function(S)
        -- 0x0002599c LW
        S.R10 = S.mem[(S.R3 + (-716))] or 0
        -- 0x000259a0 LUI
        S.R15 = 0x490000
        -- 0x000259a4 LW
        S.R15 = S.mem[(S.R15 + (-576))] or 0
        -- 0x000259a8 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0xfffffffb)
        -- 0x000259ac BNE
        if S.R10 ~= S.R0 then S.pc = 0x259b4 else S.pc = 0x259b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2599c] = 5

EsoDoom.AotBlocks[0x259a8] = function(S)
        -- 0x000259a8 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0xfffffffb)
        -- 0x000259ac BNE
        if S.R10 ~= S.R0 then S.pc = 0x259b4 else S.pc = 0x259b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x259a8] = 2

EsoDoom.AotBlocks[0x259b0] = function(S)
        -- 0x000259b0 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x000259b4 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x000259b8 BGE
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x259c0 else S.pc = 0x259bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x259b0] = 3

EsoDoom.AotBlocks[0x259b4] = function(S)
        -- 0x000259b4 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x000259b8 BGE
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x259c0 else S.pc = 0x259bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x259b4] = 2

EsoDoom.AotBlocks[0x259bc] = function(S)
        -- 0x000259bc ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000259c0 SW
        S.mem[(S.R13 + (176))] = S.R15
        -- 0x000259c4 BNE
        if S.R12 ~= S.R0 then S.pc = 0x259e0 else S.pc = 0x259c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x259bc] = 3

EsoDoom.AotBlocks[0x259c0] = function(S)
        -- 0x000259c0 SW
        S.mem[(S.R13 + (176))] = S.R15
        -- 0x000259c4 BNE
        if S.R12 ~= S.R0 then S.pc = 0x259e0 else S.pc = 0x259c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x259c0] = 2

EsoDoom.AotBlocks[0x259c8] = function(S)
        -- 0x000259c8 LW
        S.R15 = S.mem[(S.R13 + (120))] or 0
        -- 0x000259cc BNE
        if S.R15 ~= S.R0 then S.pc = 0x259e0 else S.pc = 0x259d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x259c8] = 2

EsoDoom.AotBlocks[0x259d0] = function(S)
        -- 0x000259d0 LW
        S.R15 = S.mem[(S.R13 + (144))] or 0
        -- 0x000259d4 BEQ
        if S.R15 == S.R0 then S.pc = 0x259e0 else S.pc = 0x259d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x259d0] = 2

EsoDoom.AotBlocks[0x259d8] = function(S)
        -- 0x000259d8 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000259dc SW
        S.mem[(S.R13 + (124))] = S.R15
        -- 0x000259e0 LUI
        S.R15 = 0x69000
        -- 0x000259e4 ADDI
        S.R15 = BitAnd((S.R15 + (1360)), 0xFFFFFFFF)
        -- 0x000259e8 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x000259ec JAL
        S.pc = 0x254ec
        return
end
EsoDoom.AotBlockInsnCounts[0x259d8] = 6

EsoDoom.AotBlocks[0x259e0] = function(S)
        -- 0x000259e0 LUI
        S.R15 = 0x69000
        -- 0x000259e4 ADDI
        S.R15 = BitAnd((S.R15 + (1360)), 0xFFFFFFFF)
        -- 0x000259e8 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x000259ec JAL
        S.pc = 0x254ec
        return
end
EsoDoom.AotBlockInsnCounts[0x259e0] = 4

EsoDoom.AotBlocks[0x259f0] = function(S)
        -- 0x000259f0 LW
        S.R12 = S.mem[(S.R13 + (176))] or 0
        -- 0x000259f4 LW
        S.R11 = S.mem[(S.R13 + (192))] or 0
        -- 0x000259f8 BEQ
        if S.R12 == S.R11 then S.pc = 0x25520 else S.pc = 0x259fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x259f0] = 3

EsoDoom.AotBlocks[0x259fc] = function(S)
        -- 0x000259fc LUI
        S.R10 = 0x490000
        -- 0x00025a00 LW
        S.R16 = S.mem[(S.R10 + (-576))] or 0
        -- 0x00025a04 LW
        S.R10 = S.mem[(S.R3 + (-716))] or 0
        -- 0x00025a08 SLLI
        S.R15 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x00025a0c ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0xfffffffb)
        -- 0x00025a10 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x00025a14 BNE
        if S.R10 ~= S.R0 then S.pc = 0x25a1c else S.pc = 0x25a18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x259fc] = 7

EsoDoom.AotBlocks[0x25a04] = function(S)
        -- 0x00025a04 LW
        S.R10 = S.mem[(S.R3 + (-716))] or 0
        -- 0x00025a08 SLLI
        S.R15 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x00025a0c ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0xfffffffb)
        -- 0x00025a10 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x00025a14 BNE
        if S.R10 ~= S.R0 then S.pc = 0x25a1c else S.pc = 0x25a18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25a04] = 5

EsoDoom.AotBlocks[0x25a18] = function(S)
        -- 0x00025a18 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00025a1c ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00025a20 BGE
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x25a28 else S.pc = 0x25a24 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25a18] = 3

EsoDoom.AotBlocks[0x25a1c] = function(S)
        -- 0x00025a1c ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00025a20 BGE
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x25a28 else S.pc = 0x25a24 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25a1c] = 2

EsoDoom.AotBlocks[0x25a24] = function(S)
        -- 0x00025a24 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00025a28 SW
        S.mem[(S.R13 + (176))] = S.R15
        -- 0x00025a2c BNE
        if S.R12 ~= S.R0 then S.pc = 0x25a48 else S.pc = 0x25a30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25a24] = 3

EsoDoom.AotBlocks[0x25a28] = function(S)
        -- 0x00025a28 SW
        S.mem[(S.R13 + (176))] = S.R15
        -- 0x00025a2c BNE
        if S.R12 ~= S.R0 then S.pc = 0x25a48 else S.pc = 0x25a30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25a28] = 2

EsoDoom.AotBlocks[0x25a30] = function(S)
        -- 0x00025a30 LW
        S.R15 = S.mem[(S.R13 + (120))] or 0
        -- 0x00025a34 BNE
        if S.R15 ~= S.R0 then S.pc = 0x25a48 else S.pc = 0x25a38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25a30] = 2

EsoDoom.AotBlocks[0x25a38] = function(S)
        -- 0x00025a38 LW
        S.R15 = S.mem[(S.R13 + (144))] or 0
        -- 0x00025a3c BEQ
        if S.R15 == S.R0 then S.pc = 0x25a48 else S.pc = 0x25a40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25a38] = 2

EsoDoom.AotBlocks[0x25a40] = function(S)
        -- 0x00025a40 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00025a44 SW
        S.mem[(S.R13 + (124))] = S.R15
        -- 0x00025a48 LUI
        S.R15 = 0x69000
        -- 0x00025a4c ADDI
        S.R15 = BitAnd((S.R15 + (1380)), 0xFFFFFFFF)
        -- 0x00025a50 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025a54 JAL
        S.pc = 0x254ec
        return
end
EsoDoom.AotBlockInsnCounts[0x25a40] = 6

EsoDoom.AotBlocks[0x25a48] = function(S)
        -- 0x00025a48 LUI
        S.R15 = 0x69000
        -- 0x00025a4c ADDI
        S.R15 = BitAnd((S.R15 + (1380)), 0xFFFFFFFF)
        -- 0x00025a50 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025a54 JAL
        S.pc = 0x254ec
        return
end
EsoDoom.AotBlockInsnCounts[0x25a48] = 4

EsoDoom.AotBlocks[0x25a58] = function(S)
        -- 0x00025a58 LW
        S.R12 = S.mem[(S.R13 + (172))] or 0
        -- 0x00025a5c LW
        S.R11 = S.mem[(S.R13 + (188))] or 0
        -- 0x00025a60 BEQ
        if S.R12 == S.R11 then S.pc = 0x25520 else S.pc = 0x25a64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25a58] = 3

EsoDoom.AotBlocks[0x25a64] = function(S)
        -- 0x00025a64 LW
        S.R10 = S.mem[(S.R3 + (-716))] or 0
        -- 0x00025a68 LUI
        S.R15 = 0x490000
        -- 0x00025a6c LW
        S.R15 = S.mem[(S.R15 + (-580))] or 0
        -- 0x00025a70 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0xfffffffb)
        -- 0x00025a74 BNE
        if S.R10 ~= S.R0 then S.pc = 0x25a7c else S.pc = 0x25a78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25a64] = 5

EsoDoom.AotBlocks[0x25a78] = function(S)
        -- 0x00025a78 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00025a7c ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00025a80 BGE
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x25a88 else S.pc = 0x25a84 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25a78] = 3

EsoDoom.AotBlocks[0x25a7c] = function(S)
        -- 0x00025a7c ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00025a80 BGE
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x25a88 else S.pc = 0x25a84 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25a7c] = 2

EsoDoom.AotBlocks[0x25a84] = function(S)
        -- 0x00025a84 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00025a88 SW
        S.mem[(S.R13 + (172))] = S.R15
        -- 0x00025a8c BNE
        if S.R12 ~= S.R0 then S.pc = 0x25a9c else S.pc = 0x25a90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25a84] = 3

EsoDoom.AotBlocks[0x25a88] = function(S)
        -- 0x00025a88 SW
        S.mem[(S.R13 + (172))] = S.R15
        -- 0x00025a8c BNE
        if S.R12 ~= S.R0 then S.pc = 0x25a9c else S.pc = 0x25a90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25a88] = 2

EsoDoom.AotBlocks[0x25a90] = function(S)
        -- 0x00025a90 LW
        S.R12 = S.mem[(S.R13 + (120))] or 0
        -- 0x00025a94 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025a98 BGEU
        if S.R15 >= S.R12 then S.pc = 0x25df8 else S.pc = 0x25a9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x25a90] = 3

EsoDoom.AotBlocks[0x25a9c] = function(S)
        -- 0x00025a9c LUI
        S.R15 = 0x69000
        -- 0x00025aa0 ADDI
        S.R15 = BitAnd((S.R15 + (1408)), 0xFFFFFFFF)
        -- 0x00025aa4 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025aa8 JAL
        S.pc = 0x254ec
        return
end
EsoDoom.AotBlockInsnCounts[0x25a9c] = 4

EsoDoom.AotBlocks[0x25aac] = function(S)
        -- 0x00025aac LW
        S.R12 = S.mem[(S.R13 + (172))] or 0
        -- 0x00025ab0 LW
        S.R11 = S.mem[(S.R13 + (188))] or 0
        -- 0x00025ab4 BEQ
        if S.R12 == S.R11 then S.pc = 0x25520 else S.pc = 0x25ab8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25aac] = 3

EsoDoom.AotBlocks[0x25ab8] = function(S)
        -- 0x00025ab8 LUI
        S.R10 = 0x490000
        -- 0x00025abc LW
        S.R16 = S.mem[(S.R10 + (-580))] or 0
        -- 0x00025ac0 LW
        S.R10 = S.mem[(S.R3 + (-716))] or 0
        -- 0x00025ac4 SLLI
        S.R15 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x00025ac8 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0xfffffffb)
        -- 0x00025acc ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x00025ad0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x25ad8 else S.pc = 0x25ad4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25ab8] = 7

EsoDoom.AotBlocks[0x25ad4] = function(S)
        -- 0x00025ad4 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00025ad8 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00025adc BGE
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x25ae4 else S.pc = 0x25ae0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25ad4] = 3

EsoDoom.AotBlocks[0x25ad8] = function(S)
        -- 0x00025ad8 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00025adc BGE
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x25ae4 else S.pc = 0x25ae0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25ad8] = 2

EsoDoom.AotBlocks[0x25ae0] = function(S)
        -- 0x00025ae0 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00025ae4 SW
        S.mem[(S.R13 + (172))] = S.R15
        -- 0x00025ae8 BNE
        if S.R12 ~= S.R0 then S.pc = 0x25af8 else S.pc = 0x25aec end
        return
end
EsoDoom.AotBlockInsnCounts[0x25ae0] = 3

EsoDoom.AotBlocks[0x25ae4] = function(S)
        -- 0x00025ae4 SW
        S.mem[(S.R13 + (172))] = S.R15
        -- 0x00025ae8 BNE
        if S.R12 ~= S.R0 then S.pc = 0x25af8 else S.pc = 0x25aec end
        return
end
EsoDoom.AotBlockInsnCounts[0x25ae4] = 2

EsoDoom.AotBlocks[0x25aec] = function(S)
        -- 0x00025aec LW
        S.R12 = S.mem[(S.R13 + (120))] or 0
        -- 0x00025af0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025af4 BGEU
        if S.R15 >= S.R12 then S.pc = 0x25e0c else S.pc = 0x25af8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25aec] = 3

EsoDoom.AotBlocks[0x25af0] = function(S)
        -- 0x00025af0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025af4 BGEU
        if S.R15 >= S.R12 then S.pc = 0x25e0c else S.pc = 0x25af8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25af0] = 2

EsoDoom.AotBlocks[0x25af8] = function(S)
        -- 0x00025af8 LUI
        S.R15 = 0x69000
        -- 0x00025afc ADDI
        S.R15 = BitAnd((S.R15 + (1436)), 0xFFFFFFFF)
        -- 0x00025b00 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025b04 JAL
        S.pc = 0x254ec
        return
end
EsoDoom.AotBlockInsnCounts[0x25af8] = 4

EsoDoom.AotBlocks[0x25b08] = function(S)
        -- 0x00025b08 LW
        S.R12 = S.mem[(S.R13 + (168))] or 0
        -- 0x00025b0c LW
        S.R11 = S.mem[(S.R13 + (184))] or 0
        -- 0x00025b10 BEQ
        if S.R12 == S.R11 then S.pc = 0x25520 else S.pc = 0x25b14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25b08] = 3

EsoDoom.AotBlocks[0x25b14] = function(S)
        -- 0x00025b14 LW
        S.R10 = S.mem[(S.R3 + (-716))] or 0
        -- 0x00025b18 LUI
        S.R15 = 0x490000
        -- 0x00025b1c LW
        S.R15 = S.mem[(S.R15 + (-584))] or 0
        -- 0x00025b20 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0xfffffffb)
        -- 0x00025b24 BNE
        if S.R10 ~= S.R0 then S.pc = 0x25b2c else S.pc = 0x25b28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25b14] = 5

EsoDoom.AotBlocks[0x25b28] = function(S)
        -- 0x00025b28 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00025b2c ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00025b30 BGE
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x25b38 else S.pc = 0x25b34 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25b28] = 3

EsoDoom.AotBlocks[0x25b2c] = function(S)
        -- 0x00025b2c ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00025b30 BGE
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x25b38 else S.pc = 0x25b34 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25b2c] = 2

EsoDoom.AotBlocks[0x25b34] = function(S)
        -- 0x00025b34 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00025b38 SW
        S.mem[(S.R13 + (168))] = S.R15
        -- 0x00025b3c BNE
        if S.R12 ~= S.R0 then S.pc = 0x25b4c else S.pc = 0x25b40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25b34] = 3

EsoDoom.AotBlocks[0x25b38] = function(S)
        -- 0x00025b38 SW
        S.mem[(S.R13 + (168))] = S.R15
        -- 0x00025b3c BNE
        if S.R12 ~= S.R0 then S.pc = 0x25b4c else S.pc = 0x25b40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25b38] = 2

EsoDoom.AotBlocks[0x25b40] = function(S)
        -- 0x00025b40 LW
        S.R12 = S.mem[(S.R13 + (120))] or 0
        -- 0x00025b44 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025b48 BGEU
        if S.R15 >= S.R12 then S.pc = 0x25e20 else S.pc = 0x25b4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x25b40] = 3

EsoDoom.AotBlocks[0x25b4c] = function(S)
        -- 0x00025b4c LUI
        S.R15 = 0x69000
        -- 0x00025b50 ADDI
        S.R15 = BitAnd((S.R15 + (1468)), 0xFFFFFFFF)
        -- 0x00025b54 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025b58 JAL
        S.pc = 0x254ec
        return
end
EsoDoom.AotBlockInsnCounts[0x25b4c] = 4

EsoDoom.AotBlocks[0x25b5c] = function(S)
        -- 0x00025b5c LW
        S.R12 = S.mem[(S.R13 + (168))] or 0
        -- 0x00025b60 LW
        S.R11 = S.mem[(S.R13 + (184))] or 0
        -- 0x00025b64 BEQ
        if S.R12 == S.R11 then S.pc = 0x25520 else S.pc = 0x25b68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25b5c] = 3

EsoDoom.AotBlocks[0x25b68] = function(S)
        -- 0x00025b68 LUI
        S.R10 = 0x490000
        -- 0x00025b6c LW
        S.R16 = S.mem[(S.R10 + (-584))] or 0
        -- 0x00025b70 LW
        S.R10 = S.mem[(S.R3 + (-716))] or 0
        -- 0x00025b74 SLLI
        S.R15 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x00025b78 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0xfffffffb)
        -- 0x00025b7c ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x00025b80 BNE
        if S.R10 ~= S.R0 then S.pc = 0x25b88 else S.pc = 0x25b84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25b68] = 7

EsoDoom.AotBlocks[0x25b84] = function(S)
        -- 0x00025b84 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00025b88 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00025b8c BGE
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x25b94 else S.pc = 0x25b90 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25b84] = 3

EsoDoom.AotBlocks[0x25b88] = function(S)
        -- 0x00025b88 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00025b8c BGE
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x25b94 else S.pc = 0x25b90 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25b88] = 2

EsoDoom.AotBlocks[0x25b90] = function(S)
        -- 0x00025b90 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00025b94 SW
        S.mem[(S.R13 + (168))] = S.R15
        -- 0x00025b98 BNE
        if S.R12 ~= S.R0 then S.pc = 0x25ba8 else S.pc = 0x25b9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x25b90] = 3

EsoDoom.AotBlocks[0x25b94] = function(S)
        -- 0x00025b94 SW
        S.mem[(S.R13 + (168))] = S.R15
        -- 0x00025b98 BNE
        if S.R12 ~= S.R0 then S.pc = 0x25ba8 else S.pc = 0x25b9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x25b94] = 2

EsoDoom.AotBlocks[0x25b9c] = function(S)
        -- 0x00025b9c LW
        S.R12 = S.mem[(S.R13 + (120))] or 0
        -- 0x00025ba0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025ba4 BGEU
        if S.R15 >= S.R12 then S.pc = 0x25e34 else S.pc = 0x25ba8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25b9c] = 3

EsoDoom.AotBlocks[0x25ba8] = function(S)
        -- 0x00025ba8 LUI
        S.R15 = 0x69000
        -- 0x00025bac ADDI
        S.R15 = BitAnd((S.R15 + (1496)), 0xFFFFFFFF)
        -- 0x00025bb0 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025bb4 JAL
        S.pc = 0x254ec
        return
end
EsoDoom.AotBlockInsnCounts[0x25ba8] = 4

EsoDoom.AotBlocks[0x25bb8] = function(S)
        -- 0x00025bb8 LW
        S.R15 = S.mem[(S.R13 + (100))] or 0
        -- 0x00025bbc BNE
        if S.R15 ~= S.R0 then S.pc = 0x25bf8 else S.pc = 0x25bc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25bb8] = 2

EsoDoom.AotBlocks[0x25bc0] = function(S)
        -- 0x00025bc0 LW
        S.R10 = S.mem[(S.R13 + (180))] or 0
        -- 0x00025bc4 LW
        S.R11 = S.mem[(S.R13 + (184))] or 0
        -- 0x00025bc8 LW
        S.R12 = S.mem[(S.R13 + (188))] or 0
        -- 0x00025bcc LW
        S.R15 = S.mem[(S.R13 + (192))] or 0
        -- 0x00025bd0 SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x00025bd4 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00025bd8 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x00025bdc SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00025be0 ADDI
        S.R16 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025be4 SW
        S.mem[(S.R13 + (180))] = S.R10
        -- 0x00025be8 SW
        S.mem[(S.R13 + (184))] = S.R11
        -- 0x00025bec SW
        S.mem[(S.R13 + (188))] = S.R12
        -- 0x00025bf0 SW
        S.mem[(S.R13 + (192))] = S.R15
        -- 0x00025bf4 SW
        S.mem[(S.R13 + (100))] = S.R16
        -- 0x00025bf8 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00025bfc ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00025c00 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025c04 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00025c08 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x00025c0c SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x00025c10 JAL
        S.R1 = 0x25c14
        S.pc = 0x24fa0
        return
end
EsoDoom.AotBlockInsnCounts[0x25bc0] = 21

EsoDoom.AotBlocks[0x25bf8] = function(S)
        -- 0x00025bf8 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00025bfc ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00025c00 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025c04 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00025c08 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x00025c0c SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x00025c10 JAL
        S.R1 = 0x25c14
        S.pc = 0x24fa0
        return
end
EsoDoom.AotBlockInsnCounts[0x25bf8] = 7

EsoDoom.AotBlocks[0x25bfc] = function(S)
        -- 0x00025bfc ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00025c00 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025c04 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00025c08 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x00025c0c SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x00025c10 JAL
        S.R1 = 0x25c14
        S.pc = 0x24fa0
        return
end
EsoDoom.AotBlockInsnCounts[0x25bfc] = 6

EsoDoom.AotBlocks[0x25c14] = function(S)
        -- 0x00025c14 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00025c18 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00025c1c LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x00025c20 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00025c24 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x00025c28 BNE
        if S.R11 ~= S.R15 then S.pc = 0x25bfc else S.pc = 0x25c2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x25c14] = 6

EsoDoom.AotBlocks[0x25c2c] = function(S)
        -- 0x00025c2c LUI
        S.R15 = 0x69000
        -- 0x00025c30 ADDI
        S.R15 = BitAnd((S.R15 + (1532)), 0xFFFFFFFF)
        -- 0x00025c34 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025c38 JAL
        S.pc = 0x254ec
        return
end
EsoDoom.AotBlockInsnCounts[0x25c2c] = 4

EsoDoom.AotBlocks[0x25c3c] = function(S)
        -- 0x00025c3c SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00025c40 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00025c44 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00025c48 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00025c4c SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x00025c50 JAL
        S.R1 = 0x25c54
        S.pc = 0x25200
        return
end
EsoDoom.AotBlockInsnCounts[0x25c3c] = 6

EsoDoom.AotBlocks[0x25c54] = function(S)
        -- 0x00025c54 BEQ
        if S.R10 == S.R0 then S.pc = 0x25520 else S.pc = 0x25c58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25c54] = 1

EsoDoom.AotBlocks[0x25c58] = function(S)
        -- 0x00025c58 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x00025c5c LUI
        S.R15 = 0x69000
        -- 0x00025c60 ADDI
        S.R15 = BitAnd((S.R15 + (1568)), 0xFFFFFFFF)
        -- 0x00025c64 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00025c68 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025c6c JAL
        S.pc = 0x254ec
        return
end
EsoDoom.AotBlockInsnCounts[0x25c58] = 6

EsoDoom.AotBlocks[0x25c70] = function(S)
        -- 0x00025c70 LW
        S.R12 = S.mem[(S.R10 + (104))] or 0
        -- 0x00025c74 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00025c78 ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00025c7c SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 17), 0xFFFFFFFF)
        -- 0x00025c80 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00025c84 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x1)
        -- 0x00025c88 SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x00025c8c JAL
        S.R1 = 0x25c90
        S.pc = 0x25200
        return
end
EsoDoom.AotBlockInsnCounts[0x25c70] = 8

EsoDoom.AotBlocks[0x25c90] = function(S)
        -- 0x00025c90 BEQ
        if S.R10 == S.R0 then S.pc = 0x25520 else S.pc = 0x25c94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25c90] = 1

EsoDoom.AotBlocks[0x25c94] = function(S)
        -- 0x00025c94 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x00025c98 LUI
        S.R15 = 0x69000
        -- 0x00025c9c ADDI
        S.R15 = BitAnd((S.R15 + (1600)), 0xFFFFFFFF)
        -- 0x00025ca0 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00025ca4 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025ca8 JAL
        S.pc = 0x254ec
        return
end
EsoDoom.AotBlockInsnCounts[0x25c94] = 6

EsoDoom.AotBlocks[0x25cac] = function(S)
        -- 0x00025cac SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00025cb0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00025cb4 ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00025cb8 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00025cbc SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x00025cc0 JAL
        S.R1 = 0x25cc4
        S.pc = 0x25200
        return
end
EsoDoom.AotBlockInsnCounts[0x25cac] = 6

EsoDoom.AotBlocks[0x25cb4] = function(S)
        -- 0x00025cb4 ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00025cb8 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00025cbc SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x00025cc0 JAL
        S.R1 = 0x25cc4
        S.pc = 0x25200
        return
end
EsoDoom.AotBlockInsnCounts[0x25cb4] = 4

EsoDoom.AotBlocks[0x25cc4] = function(S)
        -- 0x00025cc4 BEQ
        if S.R10 == S.R0 then S.pc = 0x25520 else S.pc = 0x25cc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25cc4] = 1

EsoDoom.AotBlocks[0x25cc8] = function(S)
        -- 0x00025cc8 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x00025ccc LUI
        S.R15 = 0x69000
        -- 0x00025cd0 ADDI
        S.R15 = BitAnd((S.R15 + (1624)), 0xFFFFFFFF)
        -- 0x00025cd4 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00025cd8 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025cdc JAL
        S.pc = 0x254ec
        return
end
EsoDoom.AotBlockInsnCounts[0x25cc8] = 6

EsoDoom.AotBlocks[0x25ce0] = function(S)
        -- 0x00025ce0 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00025ce4 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00025ce8 ADDI
        S.R11 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00025cec ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00025cf0 SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x00025cf4 JAL
        S.R1 = 0x25cf8
        S.pc = 0x25200
        return
end
EsoDoom.AotBlockInsnCounts[0x25ce0] = 6

EsoDoom.AotBlocks[0x25cf8] = function(S)
        -- 0x00025cf8 BEQ
        if S.R10 == S.R0 then S.pc = 0x25520 else S.pc = 0x25cfc end
        return
end
EsoDoom.AotBlockInsnCounts[0x25cf8] = 1

EsoDoom.AotBlocks[0x25cfc] = function(S)
        -- 0x00025cfc LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x00025d00 LUI
        S.R15 = 0x69000
        -- 0x00025d04 ADDI
        S.R15 = BitAnd((S.R15 + (1656)), 0xFFFFFFFF)
        -- 0x00025d08 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00025d0c SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025d10 JAL
        S.pc = 0x254ec
        return
end
EsoDoom.AotBlockInsnCounts[0x25cfc] = 6

EsoDoom.AotBlocks[0x25d04] = function(S)
        -- 0x00025d04 ADDI
        S.R15 = BitAnd((S.R15 + (1656)), 0xFFFFFFFF)
        -- 0x00025d08 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00025d0c SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025d10 JAL
        S.pc = 0x254ec
        return
end
EsoDoom.AotBlockInsnCounts[0x25d04] = 4

EsoDoom.AotBlocks[0x25d14] = function(S)
        -- 0x00025d14 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00025d18 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00025d1c ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00025d20 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00025d24 SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x00025d28 JAL
        S.R1 = 0x25d2c
        S.pc = 0x25200
        return
end
EsoDoom.AotBlockInsnCounts[0x25d14] = 6

EsoDoom.AotBlocks[0x25d2c] = function(S)
        -- 0x00025d2c BEQ
        if S.R10 == S.R0 then S.pc = 0x25520 else S.pc = 0x25d30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25d2c] = 1

EsoDoom.AotBlocks[0x25d30] = function(S)
        -- 0x00025d30 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x00025d34 LUI
        S.R15 = 0x69000
        -- 0x00025d38 ADDI
        S.R15 = BitAnd((S.R15 + (1688)), 0xFFFFFFFF)
        -- 0x00025d3c LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00025d40 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025d44 JAL
        S.pc = 0x254ec
        return
end
EsoDoom.AotBlockInsnCounts[0x25d30] = 6

EsoDoom.AotBlocks[0x25d48] = function(S)
        -- 0x00025d48 LW
        S.R12 = S.mem[(S.R10 + (104))] or 0
        -- 0x00025d4c SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00025d50 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00025d54 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 17), 0xFFFFFFFF)
        -- 0x00025d58 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00025d5c ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x1)
        -- 0x00025d60 SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x00025d64 JAL
        S.R1 = 0x25d68
        S.pc = 0x25200
        return
end
EsoDoom.AotBlockInsnCounts[0x25d48] = 8

EsoDoom.AotBlocks[0x25d68] = function(S)
        -- 0x00025d68 BEQ
        if S.R10 == S.R0 then S.pc = 0x25520 else S.pc = 0x25d6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x25d68] = 1

EsoDoom.AotBlocks[0x25d6c] = function(S)
        -- 0x00025d6c LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x00025d70 LUI
        S.R15 = 0x69000
        -- 0x00025d74 ADDI
        S.R15 = BitAnd((S.R15 + (1712)), 0xFFFFFFFF)
        -- 0x00025d78 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00025d7c SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025d80 JAL
        S.pc = 0x254ec
        return
end
EsoDoom.AotBlockInsnCounts[0x25d6c] = 6

EsoDoom.AotBlocks[0x25d84] = function(S)
        -- 0x00025d84 LW
        S.R12 = S.mem[(S.R10 + (104))] or 0
        -- 0x00025d88 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00025d8c ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00025d90 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 17), 0xFFFFFFFF)
        -- 0x00025d94 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00025d98 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x1)
        -- 0x00025d9c SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x00025da0 JAL
        S.R1 = 0x25da4
        S.pc = 0x25200
        return
end
EsoDoom.AotBlockInsnCounts[0x25d84] = 8

EsoDoom.AotBlocks[0x25da4] = function(S)
        -- 0x00025da4 BEQ
        if S.R10 == S.R0 then S.pc = 0x25520 else S.pc = 0x25da8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25da4] = 1

EsoDoom.AotBlocks[0x25da8] = function(S)
        -- 0x00025da8 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x00025dac LUI
        S.R15 = 0x69000
        -- 0x00025db0 ADDI
        S.R15 = BitAnd((S.R15 + (1736)), 0xFFFFFFFF)
        -- 0x00025db4 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00025db8 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025dbc JAL
        S.pc = 0x254ec
        return
end
EsoDoom.AotBlockInsnCounts[0x25da8] = 6

EsoDoom.AotBlocks[0x25dc0] = function(S)
        -- 0x00025dc0 BEQ
        if S.R11 == S.R12 then S.pc = 0x25520 else S.pc = 0x25dc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25dc0] = 1

EsoDoom.AotBlocks[0x25dc4] = function(S)
        -- 0x00025dc4 LW
        S.R10 = S.mem[(S.R3 + (-716))] or 0
        -- 0x00025dc8 LUI
        S.R15 = 0x490000
        -- 0x00025dcc LW
        S.R15 = S.mem[(S.R15 + (-588))] or 0
        -- 0x00025dd0 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0xfffffffb)
        -- 0x00025dd4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x258ec else S.pc = 0x25dd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25dc4] = 5

EsoDoom.AotBlocks[0x25dd8] = function(S)
        -- 0x00025dd8 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00025ddc JAL
        S.pc = 0x258ec
        return
end
EsoDoom.AotBlockInsnCounts[0x25dd8] = 2

EsoDoom.AotBlocks[0x25de0] = function(S)
        -- 0x00025de0 SW
        S.mem[(S.R13 + (40))] = S.R12
        -- 0x00025de4 SW
        S.mem[(S.R11 + (108))] = S.R12
        -- 0x00025de8 LUI
        S.R15 = 0x69000
        -- 0x00025dec ADDI
        S.R15 = BitAnd((S.R15 + (1156)), 0xFFFFFFFF)
        -- 0x00025df0 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025df4 JAL
        S.pc = 0x254ec
        return
end
EsoDoom.AotBlockInsnCounts[0x25de0] = 6

EsoDoom.AotBlocks[0x25de8] = function(S)
        -- 0x00025de8 LUI
        S.R15 = 0x69000
        -- 0x00025dec ADDI
        S.R15 = BitAnd((S.R15 + (1156)), 0xFFFFFFFF)
        -- 0x00025df0 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00025df4 JAL
        S.pc = 0x254ec
        return
end
EsoDoom.AotBlockInsnCounts[0x25de8] = 4

EsoDoom.AotBlocks[0x25df8] = function(S)
        -- 0x00025df8 LW
        S.R15 = S.mem[(S.R13 + (148))] or 0
        -- 0x00025dfc BEQ
        if S.R15 == S.R0 then S.pc = 0x25a9c else S.pc = 0x25e00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25df8] = 2

EsoDoom.AotBlocks[0x25e00] = function(S)
        -- 0x00025e00 ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00025e04 SW
        S.mem[(S.R13 + (124))] = S.R15
        -- 0x00025e08 JAL
        S.pc = 0x25a9c
        return
end
EsoDoom.AotBlockInsnCounts[0x25e00] = 3

EsoDoom.AotBlocks[0x25e0c] = function(S)
        -- 0x00025e0c LW
        S.R15 = S.mem[(S.R13 + (148))] or 0
        -- 0x00025e10 BEQ
        if S.R15 == S.R0 then S.pc = 0x25af8 else S.pc = 0x25e14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25e0c] = 2

EsoDoom.AotBlocks[0x25e14] = function(S)
        -- 0x00025e14 ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00025e18 SW
        S.mem[(S.R13 + (124))] = S.R15
        -- 0x00025e1c JAL
        S.pc = 0x25af8
        return
end
EsoDoom.AotBlockInsnCounts[0x25e14] = 3

EsoDoom.AotBlocks[0x25e20] = function(S)
        -- 0x00025e20 LW
        S.R15 = S.mem[(S.R13 + (136))] or 0
        -- 0x00025e24 BEQ
        if S.R15 == S.R0 then S.pc = 0x25b4c else S.pc = 0x25e28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25e20] = 2

EsoDoom.AotBlocks[0x25e28] = function(S)
        -- 0x00025e28 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00025e2c SW
        S.mem[(S.R13 + (124))] = S.R15
        -- 0x00025e30 JAL
        S.pc = 0x25b4c
        return
end
EsoDoom.AotBlockInsnCounts[0x25e28] = 3

EsoDoom.AotBlocks[0x25e34] = function(S)
        -- 0x00025e34 LW
        S.R15 = S.mem[(S.R13 + (136))] or 0
        -- 0x00025e38 BEQ
        if S.R15 == S.R0 then S.pc = 0x25ba8 else S.pc = 0x25e3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x25e34] = 2

EsoDoom.AotBlocks[0x25e3c] = function(S)
        -- 0x00025e3c ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00025e40 SW
        S.mem[(S.R13 + (124))] = S.R15
        -- 0x00025e44 JAL
        S.pc = 0x25ba8
        return
end
EsoDoom.AotBlockInsnCounts[0x25e3c] = 3

EsoDoom.AotBlocks[0x25e48] = function(S)
        -- 0x00025e48 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025e4c SW
        S.mem[(S.R13 + (124))] = S.R15
        -- 0x00025e50 JAL
        S.pc = 0x25980
        return
end
EsoDoom.AotBlockInsnCounts[0x25e48] = 3

EsoDoom.AotBlocks[0x25e54] = function(S)
        -- 0x00025e54 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025e58 SW
        S.mem[(S.R13 + (124))] = S.R15
        -- 0x00025e5c JAL
        S.pc = 0x25918
        return
end
EsoDoom.AotBlockInsnCounts[0x25e54] = 3

EsoDoom.AotBlocks[0x25e60] = function(S)
        -- 0x00025e60 LW
        S.R13 = S.mem[(S.R11 + (88))] or 0
        -- 0x00025e64 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00025e68 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00025e6c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00025e70 ADDI
        S.R14 = BitAnd((S.R0 + (18)), 0xFFFFFFFF)
        -- 0x00025e74 LW
        S.R15 = S.mem[(S.R11 + (104))] or 0
        -- 0x00025e78 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00025e7c BEQ
        if S.R13 == S.R14 then S.pc = 0x26004 else S.pc = 0x25e80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25e60] = 8

EsoDoom.AotBlocks[0x25e80] = function(S)
        -- 0x00025e80 LUI
        S.R14 = 0xfeffc000
        -- 0x00025e84 ADDI
        S.R14 = BitAnd((S.R14 + (-517)), 0xFFFFFFFF)
        -- 0x00025e88 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x00025e8c LW
        S.R13 = S.mem[(S.R8 + (68))] or 0
        -- 0x00025e90 LUI
        S.R14 = 0x100000
        -- 0x00025e94 ADDI
        S.R14 = BitAnd((S.R14 + (1024)), 0xFFFFFFFF)
        -- 0x00025e98 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00025e9c SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 2), 0xFFFFFFFF)
        -- 0x00025ea0 SW
        S.mem[(S.R8 + (104))] = S.R14
        -- 0x00025ea4 SW
        S.mem[(S.R8 + (68))] = S.R13
        -- 0x00025ea8 LW
        S.R14 = S.mem[(S.R8 + (132))] or 0
        -- 0x00025eac BEQ
        if S.R10 == S.R0 then S.pc = 0x26014 else S.pc = 0x25eb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25e80] = 12

EsoDoom.AotBlocks[0x25e8c] = function(S)
        -- 0x00025e8c LW
        S.R13 = S.mem[(S.R8 + (68))] or 0
        -- 0x00025e90 LUI
        S.R14 = 0x100000
        -- 0x00025e94 ADDI
        S.R14 = BitAnd((S.R14 + (1024)), 0xFFFFFFFF)
        -- 0x00025e98 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00025e9c SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 2), 0xFFFFFFFF)
        -- 0x00025ea0 SW
        S.mem[(S.R8 + (104))] = S.R14
        -- 0x00025ea4 SW
        S.mem[(S.R8 + (68))] = S.R13
        -- 0x00025ea8 LW
        S.R14 = S.mem[(S.R8 + (132))] or 0
        -- 0x00025eac BEQ
        if S.R10 == S.R0 then S.pc = 0x26014 else S.pc = 0x25eb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25e8c] = 9

EsoDoom.AotBlocks[0x25eb0] = function(S)
        -- 0x00025eb0 LW
        S.R13 = S.mem[(S.R10 + (132))] or 0
        -- 0x00025eb4 BEQ
        if S.R13 == S.R0 then S.pc = 0x25fec else S.pc = 0x25eb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25eb0] = 2

EsoDoom.AotBlocks[0x25eb8] = function(S)
        -- 0x00025eb8 SLLI
        S.R12 = BitAnd((S.R15 * 512), 0xFFFFFFFF)
        -- 0x00025ebc BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x25ecc else S.pc = 0x25ec0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25eb8] = 2

EsoDoom.AotBlocks[0x25ec0] = function(S)
        -- 0x00025ec0 LW
        S.R12 = S.mem[(S.R13 + (212))] or 0
        -- 0x00025ec4 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00025ec8 SW
        S.mem[(S.R13 + (212))] = S.R12
        -- 0x00025ecc BEQ
        if S.R14 == S.R0 then S.pc = 0x25f48 else S.pc = 0x25ed0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25ec0] = 4

EsoDoom.AotBlocks[0x25ecc] = function(S)
        -- 0x00025ecc BEQ
        if S.R14 == S.R0 then S.pc = 0x25f48 else S.pc = 0x25ed0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25ecc] = 1

EsoDoom.AotBlocks[0x25ed0] = function(S)
        -- 0x00025ed0 LUI
        S.R11 = 0x498000
        -- 0x00025ed4 ADDI
        S.R11 = BitAnd((S.R11 + (-172)), 0xFFFFFFFF)
        -- 0x00025ed8 SUB
        S.R12 = BitAnd((S.R14 - S.R11), 0xFFFFFFFF)
        -- 0x00025edc LUI
        S.R10 = 0x38e39000
        -- 0x00025ee0 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 5), 0xFFFFFFFF)
        -- 0x00025ee4 ADDI
        S.R10 = BitAnd((S.R10 + (-455)), 0xFFFFFFFF)
        -- 0x00025ee8 MUL
        do local a = S.R12; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00025eec SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00025ef0 ADD
        S.R13 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x00025ef4 LW
        S.R12 = S.mem[(S.R13 + (104))] or 0
        -- 0x00025ef8 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00025efc SW
        S.mem[(S.R13 + (104))] = S.R12
        -- 0x00025f00 LUI
        S.R13 = 0x100000
        -- 0x00025f04 ADDI
        S.R13 = BitAnd((S.R13 + (1024)), 0xFFFFFFFF)
        -- 0x00025f08 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffd)
        -- 0x00025f0c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00025f10 SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x00025f14 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025f18 SW
        S.mem[(S.R14 + (4))] = S.R15
        -- 0x00025f1c ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00025f20 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x00025f24 JAL
        S.R1 = 0x25f28
        S.pc = 0x2bf84
        return
end
EsoDoom.AotBlockInsnCounts[0x25ed0] = 22

EsoDoom.AotBlocks[0x25f00] = function(S)
        -- 0x00025f00 LUI
        S.R13 = 0x100000
        -- 0x00025f04 ADDI
        S.R13 = BitAnd((S.R13 + (1024)), 0xFFFFFFFF)
        -- 0x00025f08 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffd)
        -- 0x00025f0c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00025f10 SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x00025f14 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025f18 SW
        S.mem[(S.R14 + (4))] = S.R15
        -- 0x00025f1c ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00025f20 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x00025f24 JAL
        S.R1 = 0x25f28
        S.pc = 0x2bf84
        return
end
EsoDoom.AotBlockInsnCounts[0x25f00] = 10

EsoDoom.AotBlocks[0x25f28] = function(S)
        -- 0x00025f28 LW
        S.R14 = S.mem[(S.R3 + (-776))] or 0
        -- 0x00025f2c LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00025f30 LW
        S.R13 = S.mem[(S.R8 + (132))] or 0
        -- 0x00025f34 SLLI
        S.R15 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x00025f38 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00025f3c SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00025f40 ADD
        S.R15 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x00025f44 BEQ
        if S.R13 == S.R15 then S.pc = 0x2607c else S.pc = 0x25f48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25f28] = 8

EsoDoom.AotBlocks[0x25f48] = function(S)
        -- 0x00025f48 LW
        S.R14 = S.mem[(S.R8 + (92))] or 0
        -- 0x00025f4c LW
        S.R13 = S.mem[(S.R8 + (108))] or 0
        -- 0x00025f50 LW
        S.R15 = S.mem[(S.R14 + (8))] or 0
        -- 0x00025f54 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x00025f58 BGE
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x25f64 else S.pc = 0x25f5c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25f48] = 5

EsoDoom.AotBlocks[0x25f5c] = function(S)
        -- 0x00025f5c LW
        S.R11 = S.mem[(S.R14 + (52))] or 0
        -- 0x00025f60 BNE
        if S.R11 ~= S.R0 then S.pc = 0x25f68 else S.pc = 0x25f64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25f5c] = 2

EsoDoom.AotBlocks[0x25f64] = function(S)
        -- 0x00025f64 LW
        S.R11 = S.mem[(S.R14 + (48))] or 0
        -- 0x00025f68 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00025f6c JAL
        S.R1 = 0x25f70
        S.pc = 0x29c90
        return
end
EsoDoom.AotBlockInsnCounts[0x25f64] = 3

EsoDoom.AotBlocks[0x25f68] = function(S)
        -- 0x00025f68 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00025f6c JAL
        S.R1 = 0x25f70
        S.pc = 0x29c90
        return
end
EsoDoom.AotBlockInsnCounts[0x25f68] = 2

EsoDoom.AotBlocks[0x25f70] = function(S)
        -- 0x00025f70 JAL
        S.R1 = 0x25f74
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x25f70] = 1

EsoDoom.AotBlocks[0x25f74] = function(S)
        -- 0x00025f74 LW
        S.R15 = S.mem[(S.R8 + (96))] or 0
        -- 0x00025f78 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0x3)
        -- 0x00025f7c SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00025f80 BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x25f88 else S.pc = 0x25f84 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x25f74] = 4

EsoDoom.AotBlocks[0x25f84] = function(S)
        -- 0x00025f84 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025f88 SW
        S.mem[(S.R8 + (96))] = S.R15
        -- 0x00025f8c LW
        S.R14 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x00025f90 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00025f94 BEQ
        if S.R14 == S.R15 then S.pc = 0x25fdc else S.pc = 0x25f98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25f84] = 5

EsoDoom.AotBlocks[0x25f88] = function(S)
        -- 0x00025f88 SW
        S.mem[(S.R8 + (96))] = S.R15
        -- 0x00025f8c LW
        S.R14 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x00025f90 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00025f94 BEQ
        if S.R14 == S.R15 then S.pc = 0x25fdc else S.pc = 0x25f98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25f88] = 4

EsoDoom.AotBlocks[0x25f98] = function(S)
        -- 0x00025f98 LW
        S.R15 = S.mem[(S.R8 + (88))] or 0
        -- 0x00025f9c ADDI
        S.R14 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00025fa0 BEQ
        if S.R15 == S.R14 then S.pc = 0x26098 else S.pc = 0x25fa4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25f98] = 3

EsoDoom.AotBlocks[0x25fa4] = function(S)
        -- 0x00025fa4 BLTU
        if S.R14 < S.R15 then S.pc = 0x260a0 else S.pc = 0x25fa8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25fa4] = 1

EsoDoom.AotBlocks[0x25fa8] = function(S)
        -- 0x00025fa8 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00025fac BEQ
        if S.R15 == S.R14 then S.pc = 0x260a8 else S.pc = 0x25fb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25fa8] = 2

EsoDoom.AotBlocks[0x25fb0] = function(S)
        -- 0x00025fb0 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00025fb4 BNE
        if S.R15 ~= S.R14 then S.pc = 0x25fdc else S.pc = 0x25fb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25fb0] = 2

EsoDoom.AotBlocks[0x25fb8] = function(S)
        -- 0x00025fb8 ADDI
        S.R13 = BitAnd((S.R0 + (77)), 0xFFFFFFFF)
        -- 0x00025fbc LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x00025fc0 LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x00025fc4 LUI
        S.R12 = 0x80000000
        -- 0x00025fc8 JAL
        S.R1 = 0x25fcc
        S.pc = 0x29a38
        return
end
EsoDoom.AotBlockInsnCounts[0x25fb8] = 5

EsoDoom.AotBlocks[0x25fbc] = function(S)
        -- 0x00025fbc LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x00025fc0 LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x00025fc4 LUI
        S.R12 = 0x80000000
        -- 0x00025fc8 JAL
        S.R1 = 0x25fcc
        S.pc = 0x29a38
        return
end
EsoDoom.AotBlockInsnCounts[0x25fbc] = 4

EsoDoom.AotBlocks[0x25fcc] = function(S)
        -- 0x00025fcc LW
        S.R15 = S.mem[(S.R10 + (104))] or 0
        -- 0x00025fd0 LUI
        S.R14 = 0x20000
        -- 0x00025fd4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00025fd8 SW
        S.mem[(S.R10 + (104))] = S.R15
        -- 0x00025fdc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00025fe0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00025fe4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00025fe8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25fcc] = 8

EsoDoom.AotBlocks[0x25fdc] = function(S)
        -- 0x00025fdc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00025fe0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00025fe4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00025fe8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25fdc] = 4

EsoDoom.AotBlocks[0x25fec] = function(S)
        -- 0x00025fec LW
        S.R13 = S.mem[(S.R3 + (-772))] or 0
        -- 0x00025ff0 BEQ
        if S.R13 == S.R0 then S.pc = 0x2608c else S.pc = 0x25ff4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25fec] = 2

EsoDoom.AotBlocks[0x25ff4] = function(S)
        -- 0x00025ff4 BEQ
        if S.R14 == S.R0 then S.pc = 0x25f48 else S.pc = 0x25ff8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x25ff4] = 1

EsoDoom.AotBlocks[0x25ff8] = function(S)
        -- 0x00025ff8 LUI
        S.R11 = 0x498000
        -- 0x00025ffc ADDI
        S.R11 = BitAnd((S.R11 + (-172)), 0xFFFFFFFF)
        -- 0x00026000 JAL
        S.pc = 0x25f00
        return
end
EsoDoom.AotBlockInsnCounts[0x25ff8] = 3

EsoDoom.AotBlocks[0x26000] = function(S)
        -- 0x00026000 JAL
        S.pc = 0x25f00
        return
end
EsoDoom.AotBlockInsnCounts[0x26000] = 1

EsoDoom.AotBlocks[0x26004] = function(S)
        -- 0x00026004 LUI
        S.R14 = 0xfeffc000
        -- 0x00026008 ADDI
        S.R14 = BitAnd((S.R14 + (-5)), 0xFFFFFFFF)
        -- 0x0002600c AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x00026010 JAL
        S.pc = 0x25e8c
        return
end
EsoDoom.AotBlockInsnCounts[0x26004] = 4

EsoDoom.AotBlocks[0x26014] = function(S)
        -- 0x00026014 LW
        S.R13 = S.mem[(S.R3 + (-772))] or 0
        -- 0x00026018 BNE
        if S.R13 ~= S.R0 then S.pc = 0x26044 else S.pc = 0x2601c end
        return
end
EsoDoom.AotBlockInsnCounts[0x26014] = 2

