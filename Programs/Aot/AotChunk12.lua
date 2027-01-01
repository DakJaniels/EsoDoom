-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x3aa14] = function(S)
        -- 0x0003aa14 ADDI
        S.R15 = BitAnd((S.R0 + (-8)), 0xFFFFFFFF)
        -- 0x0003aa18 BLT
        do local a = S.R18; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3aa74 else S.pc = 0x3aa1c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3aa14] = 2

EsoDoom.AotBlocks[0x3aa1c] = function(S)
        -- 0x0003aa1c ADDI
        S.R9 = BitAnd((S.R18 + (8)), 0xFFFFFFFF)
        -- 0x0003aa20 ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003aa24 ADDI
        S.R10 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0003aa28 ADDI
        S.R20 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x0003aa2c JAL
        S.R1 = 0x3aa30
        S.pc = 0x52f6c
        return
end
EsoDoom.AotBlockInsnCounts[0x3aa1c] = 5

EsoDoom.AotBlocks[0x3aa24] = function(S)
        -- 0x0003aa24 ADDI
        S.R10 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0003aa28 ADDI
        S.R20 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x0003aa2c JAL
        S.R1 = 0x3aa30
        S.pc = 0x52f6c
        return
end
EsoDoom.AotBlockInsnCounts[0x3aa24] = 3

EsoDoom.AotBlocks[0x3aa30] = function(S)
        -- 0x0003aa30 BGE
        do local a = S.R9; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3aa24 else S.pc = 0x3aa34 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3aa30] = 1

EsoDoom.AotBlocks[0x3aa34] = function(S)
        -- 0x0003aa34 ADDI
        S.R10 = BitAnd((S.R0 + (93)), 0xFFFFFFFF)
        -- 0x0003aa38 JAL
        S.R1 = 0x3aa3c
        S.pc = 0x52f6c
        return
end
EsoDoom.AotBlockInsnCounts[0x3aa34] = 2

EsoDoom.AotBlocks[0x3aa3c] = function(S)
        -- 0x0003aa3c ADDI
        S.R9 = BitAnd((S.R18 + (9)), 0xFFFFFFFF)
        -- 0x0003aa40 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003aa44 ADDI
        S.R10 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003aa48 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0003aa4c JAL
        S.R1 = 0x3aa50
        S.pc = 0x52f6c
        return
end
EsoDoom.AotBlockInsnCounts[0x3aa3c] = 5

EsoDoom.AotBlocks[0x3aa44] = function(S)
        -- 0x0003aa44 ADDI
        S.R10 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003aa48 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0003aa4c JAL
        S.R1 = 0x3aa50
        S.pc = 0x52f6c
        return
end
EsoDoom.AotBlockInsnCounts[0x3aa44] = 3

EsoDoom.AotBlocks[0x3aa50] = function(S)
        -- 0x0003aa50 BGE
        do local a = S.R9; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3aa44 else S.pc = 0x3aa54 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3aa50] = 1

EsoDoom.AotBlocks[0x3aa54] = function(S)
        -- 0x0003aa54 JAL
        S.pc = 0x3a610
        return
end
EsoDoom.AotBlockInsnCounts[0x3aa54] = 1

EsoDoom.AotBlocks[0x3aa58] = function(S)
        -- 0x0003aa58 ADDI
        S.R15 = BitAnd((S.R20 + (126)), 0xFFFFFFFF)
        -- 0x0003aa5c JAL
        S.pc = 0x3aa04
        return
end
EsoDoom.AotBlockInsnCounts[0x3aa58] = 2

EsoDoom.AotBlocks[0x3aa60] = function(S)
        -- 0x0003aa60 ADDI
        S.R14 = BitAnd((S.R15 + (126)), 0xFFFFFFFF)
        -- 0x0003aa64 ADDI
        S.R15 = BitAnd((S.R20 + (63)), 0xFFFFFFFF)
        -- 0x0003aa68 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 6), 0xFFFFFFFF)
        -- 0x0003aa6c BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3aa04 else S.pc = 0x3aa70 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3aa60] = 4

EsoDoom.AotBlocks[0x3aa70] = function(S)
        -- 0x0003aa70 JAL
        S.pc = 0x3aa58
        return
end
EsoDoom.AotBlockInsnCounts[0x3aa70] = 1

EsoDoom.AotBlocks[0x3aa74] = function(S)
        -- 0x0003aa74 ADDI
        S.R10 = BitAnd((S.R0 + (93)), 0xFFFFFFFF)
        -- 0x0003aa78 JAL
        S.R1 = 0x3aa7c
        S.pc = 0x52f6c
        return
end
EsoDoom.AotBlockInsnCounts[0x3aa74] = 2

EsoDoom.AotBlocks[0x3aa7c] = function(S)
        -- 0x0003aa7c ADDI
        S.R15 = BitAnd((S.R0 + (-9)), 0xFFFFFFFF)
        -- 0x0003aa80 BNE
        if S.R18 ~= S.R15 then S.pc = 0x3a610 else S.pc = 0x3aa84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3aa7c] = 2

EsoDoom.AotBlocks[0x3aa84] = function(S)
        -- 0x0003aa84 JAL
        S.pc = 0x3aa3c
        return
end
EsoDoom.AotBlockInsnCounts[0x3aa84] = 1

EsoDoom.AotBlocks[0x3aa88] = function(S)
        -- 0x0003aa88 LUI
        S.R10 = 0x6a000
        -- 0x0003aa8c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0003aa90 ADDI
        S.R10 = BitAnd((S.R10 + (-1136)), 0xFFFFFFFF)
        -- 0x0003aa94 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0003aa98 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0003aa9c SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0003aaa0 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0003aaa4 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0003aaa8 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x0003aaac JAL
        S.R1 = 0x3aab0
        S.pc = 0x4a4c0
        return
end
EsoDoom.AotBlockInsnCounts[0x3aa88] = 10

EsoDoom.AotBlocks[0x3aab0] = function(S)
        -- 0x0003aab0 LUI
        S.R14 = 0x6a000
        -- 0x0003aab4 ADDI
        S.R15 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0003aab8 ADDI
        S.R10 = BitAnd((S.R14 + (-1128)), 0xFFFFFFFF)
        -- 0x0003aabc SW
        S.mem[(S.R3 + (4))] = S.R15
        -- 0x0003aac0 JAL
        S.R1 = 0x3aac4
        S.pc = 0x4a4c0
        return
end
EsoDoom.AotBlockInsnCounts[0x3aab0] = 5

EsoDoom.AotBlocks[0x3aac4] = function(S)
        -- 0x0003aac4 LW
        S.R15 = S.mem[(S.R3 + (4))] or 0
        -- 0x0003aac8 ADDI
        S.R10 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x0003aacc SW
        S.mem[(S.R3 + (0))] = S.R10
        -- 0x0003aad0 SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x0003aad4 ADDI
        S.R15 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0003aad8 SLLI
        S.R10 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003aadc ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003aae0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003aae4 SW
        S.mem[(S.R3 + (-4))] = S.R15
        -- 0x0003aae8 JAL
        S.R1 = 0x3aaec
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x3aac4] = 10

EsoDoom.AotBlocks[0x3aaec] = function(S)
        -- 0x0003aaec LW
        S.R15 = S.mem[(S.R3 + (-4))] or 0
        -- 0x0003aaf0 SW
        S.mem[(S.R3 + (-52))] = S.R10
        -- 0x0003aaf4 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003aaf8 SLLI
        S.R10 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003aafc ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003ab00 JAL
        S.R1 = 0x3ab04
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x3aaec] = 6

EsoDoom.AotBlocks[0x3ab04] = function(S)
        -- 0x0003ab04 LW
        S.R15 = S.mem[(S.R3 + (-4))] or 0
        -- 0x0003ab08 SW
        S.mem[(S.R3 + (-56))] = S.R10
        -- 0x0003ab0c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003ab10 SLLI
        S.R10 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003ab14 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003ab18 JAL
        S.R1 = 0x3ab1c
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x3ab04] = 6

EsoDoom.AotBlocks[0x3ab1c] = function(S)
        -- 0x0003ab1c LW
        S.R15 = S.mem[(S.R3 + (-4))] or 0
        -- 0x0003ab20 SW
        S.mem[(S.R3 + (-60))] = S.R10
        -- 0x0003ab24 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3abcc else S.pc = 0x3ab28 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ab1c] = 3

EsoDoom.AotBlocks[0x3ab28] = function(S)
        -- 0x0003ab28 SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x0003ab2c ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003ab30 JAL
        S.pc = 0x3abb4
        return
end
EsoDoom.AotBlockInsnCounts[0x3ab28] = 3

EsoDoom.AotBlocks[0x3ab34] = function(S)
        -- 0x0003ab34 LW
        S.R10 = S.mem[(S.R3 + (4))] or 0
        -- 0x0003ab38 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003ab3c ADD
        S.R10 = BitAnd((S.R21 + S.R10), 0xFFFFFFFF)
        -- 0x0003ab40 JAL
        S.R1 = 0x3ab44
        S.pc = 0x4a608
        return
end
EsoDoom.AotBlockInsnCounts[0x3ab34] = 4

EsoDoom.AotBlocks[0x3ab44] = function(S)
        -- 0x0003ab44 LBU
        do local a = S.R10 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003ab48 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003ab4c LW
        S.R14 = S.mem[(S.R3 + (-52))] or 0
        -- 0x0003ab50 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003ab54 SLLI
        S.R13 = BitAnd((S.R21 * 4), 0xFFFFFFFF)
        -- 0x0003ab58 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x0003ab5c ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003ab60 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0003ab64 SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x0003ab68 LBU
        do local a = S.R10 + (5); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003ab6c LBU
        do local a = S.R10 + (4); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003ab70 LW
        S.R14 = S.mem[(S.R3 + (-56))] or 0
        -- 0x0003ab74 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003ab78 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x0003ab7c SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0003ab80 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003ab84 SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x0003ab88 LBU
        do local a = S.R10 + (7); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003ab8c LBU
        do local a = S.R10 + (6); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003ab90 LW
        S.R14 = S.mem[(S.R3 + (-60))] or 0
        -- 0x0003ab94 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003ab98 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x0003ab9c SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0003aba0 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003aba4 SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x0003aba8 LW
        S.R15 = S.mem[(S.R3 + (-4))] or 0
        -- 0x0003abac ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x0003abb0 BGE
        do local a = S.R21; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3abc8 else S.pc = 0x3abb4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ab44] = 28

EsoDoom.AotBlocks[0x3abb4] = function(S)
        -- 0x0003abb4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R21, 0x3f)
        -- 0x0003abb8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x3ab34 else S.pc = 0x3abbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3abb4] = 2

EsoDoom.AotBlocks[0x3abbc] = function(S)
        -- 0x0003abbc ADDI
        S.R10 = BitAnd((S.R0 + (46)), 0xFFFFFFFF)
        -- 0x0003abc0 JAL
        S.R1 = 0x3abc4
        S.pc = 0x52f6c
        return
end
EsoDoom.AotBlockInsnCounts[0x3abbc] = 2

EsoDoom.AotBlocks[0x3abc4] = function(S)
        -- 0x0003abc4 JAL
        S.pc = 0x3ab34
        return
end
EsoDoom.AotBlockInsnCounts[0x3abc4] = 1

EsoDoom.AotBlocks[0x3abc8] = function(S)
        -- 0x0003abc8 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003abcc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003abd0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003abd4 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003abd8 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003abdc LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003abe0 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003abe4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0003abe8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3abc8] = 9

EsoDoom.AotBlocks[0x3abcc] = function(S)
        -- 0x0003abcc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003abd0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003abd4 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003abd8 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003abdc LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003abe0 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003abe4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0003abe8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3abcc] = 8

EsoDoom.AotBlocks[0x3abec] = function(S)
        -- 0x0003abec ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0003abf0 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0003abf4 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0003abf8 JAL
        S.R1 = 0x3abfc
        S.pc = 0x3a454
        return
end
EsoDoom.AotBlockInsnCounts[0x3abec] = 4

EsoDoom.AotBlocks[0x3abfc] = function(S)
        -- 0x0003abfc ADDI
        S.R10 = BitAnd((S.R0 + (46)), 0xFFFFFFFF)
        -- 0x0003ac00 JAL
        S.R1 = 0x3ac04
        S.pc = 0x52f6c
        return
end
EsoDoom.AotBlockInsnCounts[0x3abfc] = 2

EsoDoom.AotBlocks[0x3ac04] = function(S)
        -- 0x0003ac04 LUI
        S.R10 = 0x6a000
        -- 0x0003ac08 ADDI
        S.R10 = BitAnd((S.R10 + (-1036)), 0xFFFFFFFF)
        -- 0x0003ac0c JAL
        S.R1 = 0x3ac10
        S.pc = 0x4a4c0
        return
end
EsoDoom.AotBlockInsnCounts[0x3ac04] = 3

EsoDoom.AotBlocks[0x3ac10] = function(S)
        -- 0x0003ac10 LUI
        S.R14 = 0x6a000
        -- 0x0003ac14 ADDI
        S.R15 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0003ac18 ADDI
        S.R10 = BitAnd((S.R14 + (-1028)), 0xFFFFFFFF)
        -- 0x0003ac1c SW
        S.mem[(S.R3 + (16))] = S.R15
        -- 0x0003ac20 JAL
        S.R1 = 0x3ac24
        S.pc = 0x4a4c0
        return
end
EsoDoom.AotBlockInsnCounts[0x3ac10] = 5

EsoDoom.AotBlocks[0x3ac24] = function(S)
        -- 0x0003ac24 LW
        S.R14 = S.mem[(S.R3 + (16))] or 0
        -- 0x0003ac28 ADDI
        S.R15 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x0003ac2c SW
        S.mem[(S.R3 + (12))] = S.R15
        -- 0x0003ac30 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0003ac34 ADDI
        S.R10 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x0003ac38 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003ac3c SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003ac40 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003ac44 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003ac48 SW
        S.mem[(S.R3 + (8))] = S.R15
        -- 0x0003ac4c JAL
        S.R1 = 0x3ac50
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x3ac24] = 11

EsoDoom.AotBlocks[0x3ac50] = function(S)
        -- 0x0003ac50 LW
        S.R15 = S.mem[(S.R3 + (8))] or 0
        -- 0x0003ac54 SW
        S.mem[(S.R3 + (-44))] = S.R10
        -- 0x0003ac58 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3ac74 else S.pc = 0x3ac5c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ac50] = 3

EsoDoom.AotBlocks[0x3ac5c] = function(S)
        -- 0x0003ac5c ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003ac60 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x0003ac64 LW
        S.R14 = S.mem[(S.R3 + (8))] or 0
        -- 0x0003ac68 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003ac6c ADDI
        S.R10 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x0003ac70 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3ac60 else S.pc = 0x3ac74 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ac5c] = 6

EsoDoom.AotBlocks[0x3ac60] = function(S)
        -- 0x0003ac60 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x0003ac64 LW
        S.R14 = S.mem[(S.R3 + (8))] or 0
        -- 0x0003ac68 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003ac6c ADDI
        S.R10 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x0003ac70 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3ac60 else S.pc = 0x3ac74 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ac60] = 5

EsoDoom.AotBlocks[0x3ac74] = function(S)
        -- 0x0003ac74 ADDI
        S.R10 = BitAnd((S.R0 + (46)), 0xFFFFFFFF)
        -- 0x0003ac78 JAL
        S.R1 = 0x3ac7c
        S.pc = 0x52f6c
        return
end
EsoDoom.AotBlockInsnCounts[0x3ac74] = 2

EsoDoom.AotBlocks[0x3ac7c] = function(S)
        -- 0x0003ac7c JAL
        S.R1 = 0x3ac80
        S.pc = 0x3aa88
        return
end
EsoDoom.AotBlockInsnCounts[0x3ac7c] = 1

EsoDoom.AotBlocks[0x3ac80] = function(S)
        -- 0x0003ac80 ADDI
        S.R10 = BitAnd((S.R0 + (46)), 0xFFFFFFFF)
        -- 0x0003ac84 JAL
        S.R1 = 0x3ac88
        S.pc = 0x52f6c
        return
end
EsoDoom.AotBlockInsnCounts[0x3ac80] = 2

EsoDoom.AotBlocks[0x3ac88] = function(S)
        -- 0x0003ac88 LUI
        S.R10 = 0x6a000
        -- 0x0003ac8c ADDI
        S.R10 = BitAnd((S.R10 + (-1020)), 0xFFFFFFFF)
        -- 0x0003ac90 JAL
        S.R1 = 0x3ac94
        S.pc = 0x4a4c0
        return
end
EsoDoom.AotBlockInsnCounts[0x3ac88] = 3

EsoDoom.AotBlocks[0x3ac94] = function(S)
        -- 0x0003ac94 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003ac98 JAL
        S.R1 = 0x3ac9c
        S.pc = 0x4a608
        return
end
EsoDoom.AotBlockInsnCounts[0x3ac94] = 2

EsoDoom.AotBlocks[0x3ac9c] = function(S)
        -- 0x0003ac9c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003aca0 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003aca4 SW
        S.mem[(S.R3 + (-64))] = S.R10
        -- 0x0003aca8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003acac JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ac9c] = 5

EsoDoom.AotBlocks[0x3acb0] = function(S)
        -- 0x0003acb0 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0003acb4 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0003acb8 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0003acbc ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003acc0 JAL
        S.R1 = 0x3acc4
        S.pc = 0x4a1fc
        return
end
EsoDoom.AotBlockInsnCounts[0x3acb0] = 5

EsoDoom.AotBlocks[0x3acc4] = function(S)
        -- 0x0003acc4 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003acc8 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003accc BEQ
        if S.R10 == S.R14 then S.pc = 0x3ace8 else S.pc = 0x3acd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3acc4] = 3

EsoDoom.AotBlocks[0x3acd0] = function(S)
        -- 0x0003acd0 LW
        S.R10 = S.mem[(S.R3 + (16))] or 0
        -- 0x0003acd4 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003acd8 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0003acdc SUB
        S.R10 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0003ace0 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0003ace4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3acd0] = 6

EsoDoom.AotBlocks[0x3ace8] = function(S)
        -- 0x0003ace8 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0003acec ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003acf0 ADDI
        S.R10 = BitAnd((S.R2 + (20)), 0xFFFFFFFF)
        -- 0x0003acf4 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003acf8 SB
        do local a = S.R2 + (28)
          local v = S.R0; local m = a % 4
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
        -- 0x0003acfc JAL
        S.R1 = 0x3ad00
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x3ace8] = 6

EsoDoom.AotBlocks[0x3ad00] = function(S)
        -- 0x0003ad00 LUI
        S.R10 = 0x6a000
        -- 0x0003ad04 ADDI
        S.R11 = BitAnd((S.R2 + (20)), 0xFFFFFFFF)
        -- 0x0003ad08 ADDI
        S.R10 = BitAnd((S.R10 + (-1008)), 0xFFFFFFFF)
        -- 0x0003ad0c JAL
        S.R1 = 0x3ad10
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x3ad00] = 4

EsoDoom.AotBlocks[0x3ad10] = function(S)
        -- 0x0003ad10 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003ad14 LW
        S.R10 = S.mem[(S.R3 + (16))] or 0
        -- 0x0003ad18 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003ad1c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0003ad20 SUB
        S.R10 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0003ad24 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0003ad28 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ad10] = 7

EsoDoom.AotBlocks[0x3ad2c] = function(S)
        -- 0x0003ad2c LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003ad30 ADDI
        S.R15 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x0003ad34 BEQ
        if S.R14 == S.R15 then S.pc = 0x3ada4 else S.pc = 0x3ad38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ad2c] = 3

EsoDoom.AotBlocks[0x3ad38] = function(S)
        -- 0x0003ad38 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0003ad3c SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0003ad40 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x0003ad44 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0003ad48 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003ad4c JAL
        S.R1 = 0x3ad50
        S.pc = 0x49dd8
        return
end
EsoDoom.AotBlockInsnCounts[0x3ad38] = 6

EsoDoom.AotBlocks[0x3ad50] = function(S)
        -- 0x0003ad50 LW
        S.R14 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003ad54 LW
        S.R15 = S.mem[(S.R3 + (-16))] or 0
        -- 0x0003ad58 REMU
        do local a = S.R10; local b = S.R14; local r
          if b == 0 then r = a else r = a % b end
          S.R10 = r end
        -- 0x0003ad5c SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003ad60 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003ad64 LW
        S.R8 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003ad68 BNE
        if S.R8 ~= S.R0 then S.pc = 0x3ad78 else S.pc = 0x3ad6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ad50] = 7

EsoDoom.AotBlocks[0x3ad6c] = function(S)
        -- 0x0003ad6c JAL
        S.pc = 0x3adac
        return
end
EsoDoom.AotBlockInsnCounts[0x3ad6c] = 1

EsoDoom.AotBlocks[0x3ad70] = function(S)
        -- 0x0003ad70 LW
        S.R8 = S.mem[(S.R8 + (16))] or 0
        -- 0x0003ad74 BEQ
        if S.R8 == S.R0 then S.pc = 0x3adac else S.pc = 0x3ad78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ad70] = 2

EsoDoom.AotBlocks[0x3ad78] = function(S)
        -- 0x0003ad78 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003ad7c ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003ad80 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003ad84 JAL
        S.R1 = 0x3ad88
        S.pc = 0x540d0
        return
end
EsoDoom.AotBlockInsnCounts[0x3ad78] = 4

EsoDoom.AotBlocks[0x3ad88] = function(S)
        -- 0x0003ad88 BNE
        if S.R10 ~= S.R0 then S.pc = 0x3ad70 else S.pc = 0x3ad8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ad88] = 1

EsoDoom.AotBlocks[0x3ad8c] = function(S)
        -- 0x0003ad8c LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x0003ad90 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003ad94 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003ad98 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003ad9c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003ada0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ad8c] = 6

EsoDoom.AotBlocks[0x3ada4] = function(S)
        -- 0x0003ada4 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003ada8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ada4] = 2

EsoDoom.AotBlocks[0x3adac] = function(S)
        -- 0x0003adac LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003adb0 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003adb4 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003adb8 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003adbc ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003adc0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3adac] = 6

EsoDoom.AotBlocks[0x3adc4] = function(S)
        -- 0x0003adc4 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003adc8 ADDI
        S.R15 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x0003adcc BEQ
        if S.R14 == S.R15 then S.pc = 0x3ae44 else S.pc = 0x3add0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3adc4] = 3

EsoDoom.AotBlocks[0x3add0] = function(S)
        -- 0x0003add0 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0003add4 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0003add8 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x0003addc SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0003ade0 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003ade4 JAL
        S.R1 = 0x3ade8
        S.pc = 0x49dd8
        return
end
EsoDoom.AotBlockInsnCounts[0x3add0] = 6

EsoDoom.AotBlocks[0x3ade8] = function(S)
        -- 0x0003ade8 LW
        S.R14 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003adec LW
        S.R15 = S.mem[(S.R3 + (-16))] or 0
        -- 0x0003adf0 REMU
        do local a = S.R10; local b = S.R14; local r
          if b == 0 then r = a else r = a % b end
          S.R10 = r end
        -- 0x0003adf4 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003adf8 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003adfc LW
        S.R8 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003ae00 BNE
        if S.R8 ~= S.R0 then S.pc = 0x3ae10 else S.pc = 0x3ae04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ade8] = 7

EsoDoom.AotBlocks[0x3ae04] = function(S)
        -- 0x0003ae04 JAL
        S.pc = 0x3ae4c
        return
end
EsoDoom.AotBlockInsnCounts[0x3ae04] = 1

EsoDoom.AotBlocks[0x3ae08] = function(S)
        -- 0x0003ae08 LW
        S.R8 = S.mem[(S.R8 + (16))] or 0
        -- 0x0003ae0c BEQ
        if S.R8 == S.R0 then S.pc = 0x3ae4c else S.pc = 0x3ae10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ae08] = 2

EsoDoom.AotBlocks[0x3ae10] = function(S)
        -- 0x0003ae10 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003ae14 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003ae18 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003ae1c JAL
        S.R1 = 0x3ae20
        S.pc = 0x540d0
        return
end
EsoDoom.AotBlockInsnCounts[0x3ae10] = 4

EsoDoom.AotBlocks[0x3ae20] = function(S)
        -- 0x0003ae20 BNE
        if S.R10 ~= S.R0 then S.pc = 0x3ae08 else S.pc = 0x3ae24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ae20] = 1

EsoDoom.AotBlocks[0x3ae24] = function(S)
        -- 0x0003ae24 LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x0003ae28 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003ae2c BEQ
        if S.R10 == S.R15 then S.pc = 0x3ae4c else S.pc = 0x3ae30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ae24] = 3

EsoDoom.AotBlocks[0x3ae30] = function(S)
        -- 0x0003ae30 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003ae34 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003ae38 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003ae3c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003ae40 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ae30] = 5

EsoDoom.AotBlocks[0x3ae44] = function(S)
        -- 0x0003ae44 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003ae48 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ae44] = 2

EsoDoom.AotBlocks[0x3ae4c] = function(S)
        -- 0x0003ae4c LUI
        S.R10 = 0x6a000
        -- 0x0003ae50 ADDI
        S.R10 = BitAnd((S.R10 + (-976)), 0xFFFFFFFF)
        -- 0x0003ae54 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003ae58 JAL
        S.R1 = 0x3ae5c
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x3ae4c] = 4

EsoDoom.AotBlocks[0x3ae5c] = function(S)
        -- 0x0003ae5c ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003ae60 JAL
        S.pc = 0x3ae30
        return
end
EsoDoom.AotBlockInsnCounts[0x3ae5c] = 2

EsoDoom.AotBlocks[0x3ae64] = function(S)
        -- 0x0003ae64 LW
        S.R15 = S.mem[(S.R3 + (-816))] or 0
        -- 0x0003ae68 BEQ
        if S.R15 == S.R0 then S.pc = 0x3ae70 else S.pc = 0x3ae6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ae64] = 2

EsoDoom.AotBlocks[0x3ae6c] = function(S)
        -- 0x0003ae6c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ae6c] = 1

EsoDoom.AotBlocks[0x3ae70] = function(S)
        -- 0x0003ae70 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x0003ae74 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x0003ae78 LW
        S.R10 = S.mem[(S.R3 + (8))] or 0
        -- 0x0003ae7c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003ae80 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003ae84 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x0003ae88 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x0003ae8c SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x0003ae90 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x0003ae94 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x0003ae98 SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x0003ae9c SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x0003aea0 SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x0003aea4 SW
        S.mem[(S.R2 + (24))] = S.R24
        -- 0x0003aea8 SW
        S.mem[(S.R2 + (20))] = S.R25
        -- 0x0003aeac JAL
        S.R1 = 0x3aeb0
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x3ae70] = 16

EsoDoom.AotBlocks[0x3aeb0] = function(S)
        -- 0x0003aeb0 LW
        S.R12 = S.mem[(S.R3 + (8))] or 0
        -- 0x0003aeb4 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003aeb8 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003aebc JAL
        S.R1 = 0x3aec0
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x3aeb0] = 4

EsoDoom.AotBlocks[0x3aec0] = function(S)
        -- 0x0003aec0 LW
        S.R15 = S.mem[(S.R3 + (-188))] or 0
        -- 0x0003aec4 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3af0c else S.pc = 0x3aec8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3aec0] = 2

EsoDoom.AotBlocks[0x3aec8] = function(S)
        -- 0x0003aec8 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003aecc ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003aed0 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003aed4 LW
        S.R14 = S.mem[(S.R3 + (-192))] or 0
        -- 0x0003aed8 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0003aedc ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003aee0 LH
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
          S.R14 = h end
        -- 0x0003aee4 ADD
        S.R14 = BitAnd((S.R9 + S.R14), 0xFFFFFFFF)
        -- 0x0003aee8 SB
        do local a = S.R14 + (0)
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
        -- 0x0003aeec LW
        S.R14 = S.mem[(S.R3 + (-192))] or 0
        -- 0x0003aef0 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003aef4 LH
        do local a = S.R14 + (10); local m = a % 4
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
        -- 0x0003aef8 ADDI
        S.R15 = BitAnd((S.R15 + (88)), 0xFFFFFFFF)
        -- 0x0003aefc ADD
        S.R14 = BitAnd((S.R9 + S.R14), 0xFFFFFFFF)
        -- 0x0003af00 SB
        do local a = S.R14 + (0)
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
        -- 0x0003af04 LW
        S.R14 = S.mem[(S.R3 + (-188))] or 0
        -- 0x0003af08 BLT
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3aed4 else S.pc = 0x3af0c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3aec8] = 17

EsoDoom.AotBlocks[0x3aed4] = function(S)
        -- 0x0003aed4 LW
        S.R14 = S.mem[(S.R3 + (-192))] or 0
        -- 0x0003aed8 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0003aedc ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003aee0 LH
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
          S.R14 = h end
        -- 0x0003aee4 ADD
        S.R14 = BitAnd((S.R9 + S.R14), 0xFFFFFFFF)
        -- 0x0003aee8 SB
        do local a = S.R14 + (0)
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
        -- 0x0003aeec LW
        S.R14 = S.mem[(S.R3 + (-192))] or 0
        -- 0x0003aef0 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003aef4 LH
        do local a = S.R14 + (10); local m = a % 4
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
        -- 0x0003aef8 ADDI
        S.R15 = BitAnd((S.R15 + (88)), 0xFFFFFFFF)
        -- 0x0003aefc ADD
        S.R14 = BitAnd((S.R9 + S.R14), 0xFFFFFFFF)
        -- 0x0003af00 SB
        do local a = S.R14 + (0)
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
        -- 0x0003af04 LW
        S.R14 = S.mem[(S.R3 + (-188))] or 0
        -- 0x0003af08 BLT
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3aed4 else S.pc = 0x3af0c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3aed4] = 14

EsoDoom.AotBlocks[0x3af0c] = function(S)
        -- 0x0003af0c LW
        S.R14 = S.mem[(S.R3 + (8))] or 0
        -- 0x0003af10 SW
        S.mem[(S.R3 + (-68))] = S.R0
        -- 0x0003af14 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003af18 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3af30 else S.pc = 0x3af1c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3af0c] = 4

EsoDoom.AotBlocks[0x3af1c] = function(S)
        -- 0x0003af1c ADD
        S.R15 = BitAnd((S.R9 + S.R8), 0xFFFFFFFF)
        -- 0x0003af20 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003af24 BNE
        if S.R15 ~= S.R0 then S.pc = 0x3b1b0 else S.pc = 0x3af28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3af1c] = 3

EsoDoom.AotBlocks[0x3af28] = function(S)
        -- 0x0003af28 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0003af2c BLT
        do local a = S.R8; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3af1c else S.pc = 0x3af30 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3af28] = 2

EsoDoom.AotBlocks[0x3af30] = function(S)
        -- 0x0003af30 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003af34 JAL
        S.R1 = 0x3af38
        S.pc = 0x4ae44
        return
end
EsoDoom.AotBlockInsnCounts[0x3af30] = 2

EsoDoom.AotBlocks[0x3af38] = function(S)
        -- 0x0003af38 LW
        S.R10 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003af3c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003af40 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003af44 JAL
        S.R1 = 0x3af48
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x3af38] = 4

EsoDoom.AotBlocks[0x3af48] = function(S)
        -- 0x0003af48 LW
        S.R12 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003af4c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003af50 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003af54 JAL
        S.R1 = 0x3af58
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x3af48] = 4

EsoDoom.AotBlocks[0x3af58] = function(S)
        -- 0x0003af58 LW
        S.R15 = S.mem[(S.R3 + (-220))] or 0
        -- 0x0003af5c BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3afb8 else S.pc = 0x3af60 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3af58] = 2

EsoDoom.AotBlocks[0x3af5c] = function(S)
        -- 0x0003af5c BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3afb8 else S.pc = 0x3af60 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3af5c] = 1

EsoDoom.AotBlocks[0x3af60] = function(S)
        -- 0x0003af60 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003af64 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003af68 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003af6c LW
        S.R14 = S.mem[(S.R3 + (-224))] or 0
        -- 0x0003af70 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0003af74 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003af78 LH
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
          S.R14 = h end
        -- 0x0003af7c ADD
        S.R14 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0003af80 SB
        do local a = S.R14 + (0)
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
        -- 0x0003af84 LW
        S.R14 = S.mem[(S.R3 + (-224))] or 0
        -- 0x0003af88 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003af8c LH
        do local a = S.R14 + (12); local m = a % 4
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
        -- 0x0003af90 ADD
        S.R14 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0003af94 SB
        do local a = S.R14 + (0)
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
        -- 0x0003af98 LW
        S.R14 = S.mem[(S.R3 + (-224))] or 0
        -- 0x0003af9c ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003afa0 LH
        do local a = S.R14 + (10); local m = a % 4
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
        -- 0x0003afa4 ADDI
        S.R15 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x0003afa8 ADD
        S.R14 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0003afac SB
        do local a = S.R14 + (0)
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
        -- 0x0003afb0 LW
        S.R14 = S.mem[(S.R3 + (-220))] or 0
        -- 0x0003afb4 BLT
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3af6c else S.pc = 0x3afb8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3af60] = 22

EsoDoom.AotBlocks[0x3af6c] = function(S)
        -- 0x0003af6c LW
        S.R14 = S.mem[(S.R3 + (-224))] or 0
        -- 0x0003af70 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0003af74 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003af78 LH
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
          S.R14 = h end
        -- 0x0003af7c ADD
        S.R14 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0003af80 SB
        do local a = S.R14 + (0)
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
        -- 0x0003af84 LW
        S.R14 = S.mem[(S.R3 + (-224))] or 0
        -- 0x0003af88 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003af8c LH
        do local a = S.R14 + (12); local m = a % 4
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
        -- 0x0003af90 ADD
        S.R14 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0003af94 SB
        do local a = S.R14 + (0)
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
        -- 0x0003af98 LW
        S.R14 = S.mem[(S.R3 + (-224))] or 0
        -- 0x0003af9c ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003afa0 LH
        do local a = S.R14 + (10); local m = a % 4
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
        -- 0x0003afa4 ADDI
        S.R15 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x0003afa8 ADD
        S.R14 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0003afac SB
        do local a = S.R14 + (0)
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
        -- 0x0003afb0 LW
        S.R14 = S.mem[(S.R3 + (-220))] or 0
        -- 0x0003afb4 BLT
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3af6c else S.pc = 0x3afb8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3af6c] = 19

EsoDoom.AotBlocks[0x3afb8] = function(S)
        -- 0x0003afb8 LW
        S.R15 = S.mem[(S.R3 + (396))] or 0
        -- 0x0003afbc ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003afc0 ADD
        S.R15 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0003afc4 SB
        do local a = S.R15 + (0)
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
        -- 0x0003afc8 LW
        S.R14 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003afcc SW
        S.mem[(S.R3 + (-72))] = S.R0
        -- 0x0003afd0 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003afd4 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3b05c else S.pc = 0x3afd8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3afb8] = 8

EsoDoom.AotBlocks[0x3afd8] = function(S)
        -- 0x0003afd8 JAL
        S.pc = 0x3afe4
        return
end
EsoDoom.AotBlockInsnCounts[0x3afd8] = 1

EsoDoom.AotBlocks[0x3afdc] = function(S)
        -- 0x0003afdc ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0003afe0 BGE
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3b05c else S.pc = 0x3afe4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3afdc] = 2

EsoDoom.AotBlocks[0x3afe4] = function(S)
        -- 0x0003afe4 ADD
        S.R15 = BitAnd((S.R18 + S.R9), 0xFFFFFFFF)
        -- 0x0003afe8 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003afec BEQ
        if S.R15 == S.R0 then S.pc = 0x3afdc else S.pc = 0x3aff0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3afe4] = 3

EsoDoom.AotBlocks[0x3aff0] = function(S)
        -- 0x0003aff0 LW
        S.R15 = S.mem[(S.R3 + (-12))] or 0
        -- 0x0003aff4 SLLI
        S.R13 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x0003aff8 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0003affc LW
        S.R8 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003b000 LH
        do local a = S.R8 + (20); local m = a % 4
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
        -- 0x0003b004 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3afdc else S.pc = 0x3b008 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3aff0] = 6

EsoDoom.AotBlocks[0x3b008] = function(S)
        -- 0x0003b008 ADDI
        S.R22 = BitAnd((S.R8 + (28)), 0xFFFFFFFF)
        -- 0x0003b00c ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003b010 LW
        S.R10 = S.mem[(S.R22 + (0))] or 0
        -- 0x0003b014 LW
        S.R14 = S.mem[(S.R3 + (724))] or 0
        -- 0x0003b018 LW
        S.R13 = S.mem[(S.R3 + (-72))] or 0
        -- 0x0003b01c SLLI
        S.R15 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0003b020 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0003b024 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003b028 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003b02c LW
        S.R15 = S.mem[(S.R15 + (16))] or 0
        -- 0x0003b030 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003b034 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x0003b038 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0003b03c SW
        S.mem[(S.R3 + (-72))] = S.R15
        -- 0x0003b040 JAL
        S.R1 = 0x3b044
        S.pc = 0x4a608
        return
end
EsoDoom.AotBlockInsnCounts[0x3b008] = 15

EsoDoom.AotBlocks[0x3b010] = function(S)
        -- 0x0003b010 LW
        S.R10 = S.mem[(S.R22 + (0))] or 0
        -- 0x0003b014 LW
        S.R14 = S.mem[(S.R3 + (724))] or 0
        -- 0x0003b018 LW
        S.R13 = S.mem[(S.R3 + (-72))] or 0
        -- 0x0003b01c SLLI
        S.R15 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0003b020 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0003b024 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003b028 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003b02c LW
        S.R15 = S.mem[(S.R15 + (16))] or 0
        -- 0x0003b030 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003b034 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x0003b038 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0003b03c SW
        S.mem[(S.R3 + (-72))] = S.R15
        -- 0x0003b040 JAL
        S.R1 = 0x3b044
        S.pc = 0x4a608
        return
end
EsoDoom.AotBlockInsnCounts[0x3b010] = 13

EsoDoom.AotBlocks[0x3b044] = function(S)
        -- 0x0003b044 LH
        do local a = S.R8 + (20); local m = a % 4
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
        -- 0x0003b048 ADDI
        S.R22 = BitAnd((S.R22 + (8)), 0xFFFFFFFF)
        -- 0x0003b04c BLT
        do local a = S.R21; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3b010 else S.pc = 0x3b050 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b044] = 3

EsoDoom.AotBlocks[0x3b050] = function(S)
        -- 0x0003b050 LW
        S.R14 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003b054 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0003b058 BLT
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3afe4 else S.pc = 0x3b05c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b050] = 3

EsoDoom.AotBlocks[0x3b05c] = function(S)
        -- 0x0003b05c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0003b060 JAL
        S.R1 = 0x3b064
        S.pc = 0x4ae44
        return
end
EsoDoom.AotBlockInsnCounts[0x3b05c] = 2

EsoDoom.AotBlocks[0x3b064] = function(S)
        -- 0x0003b064 LW
        S.R10 = S.mem[(S.R3 + (432))] or 0
        -- 0x0003b068 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003b06c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003b070 JAL
        S.R1 = 0x3b074
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x3b064] = 4

EsoDoom.AotBlocks[0x3b074] = function(S)
        -- 0x0003b074 LW
        S.R12 = S.mem[(S.R3 + (432))] or 0
        -- 0x0003b078 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003b07c ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003b080 JAL
        S.R1 = 0x3b084
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x3b074] = 4

EsoDoom.AotBlocks[0x3b084] = function(S)
        -- 0x0003b084 LUI
        S.R13 = 0x49a000
        -- 0x0003b088 ADDI
        S.R13 = BitAnd((S.R13 + (1528)), 0xFFFFFFFF)
        -- 0x0003b08c LW
        S.R15 = S.mem[(S.R13 + (4))] or 0
        -- 0x0003b090 BEQ
        if S.R15 == S.R13 then S.pc = 0x3b0b0 else S.pc = 0x3b094 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b084] = 4

EsoDoom.AotBlocks[0x3b094] = function(S)
        -- 0x0003b094 LUI
        S.R12 = 0x2a000
        -- 0x0003b098 ADDI
        S.R12 = BitAnd((S.R12 + (1948)), 0xFFFFFFFF)
        -- 0x0003b09c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003b0a0 LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x0003b0a4 BEQ
        if S.R14 == S.R12 then S.pc = 0x3b1f4 else S.pc = 0x3b0a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b094] = 5

EsoDoom.AotBlocks[0x3b0a0] = function(S)
        -- 0x0003b0a0 LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x0003b0a4 BEQ
        if S.R14 == S.R12 then S.pc = 0x3b1f4 else S.pc = 0x3b0a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b0a0] = 2

EsoDoom.AotBlocks[0x3b0a8] = function(S)
        -- 0x0003b0a8 LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x0003b0ac BNE
        if S.R15 ~= S.R13 then S.pc = 0x3b0a0 else S.pc = 0x3b0b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b0a8] = 2

EsoDoom.AotBlocks[0x3b0b0] = function(S)
        -- 0x0003b0b0 LW
        S.R14 = S.mem[(S.R3 + (432))] or 0
        -- 0x0003b0b4 SW
        S.mem[(S.R3 + (-76))] = S.R0
        -- 0x0003b0b8 ADDI
        S.R19 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003b0bc BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3b178 else S.pc = 0x3b0c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b0b0] = 4

EsoDoom.AotBlocks[0x3b0c0] = function(S)
        -- 0x0003b0c0 SW
        S.mem[(S.R2 + (16))] = S.R26
        -- 0x0003b0c4 SW
        S.mem[(S.R2 + (12))] = S.R27
        -- 0x0003b0c8 JAL
        S.pc = 0x3b0d4
        return
end
EsoDoom.AotBlockInsnCounts[0x3b0c0] = 3

EsoDoom.AotBlocks[0x3b0cc] = function(S)
        -- 0x0003b0cc ADDI
        S.R19 = BitAnd((S.R19 + (1)), 0xFFFFFFFF)
        -- 0x0003b0d0 BGE
        do local a = S.R19; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3b170 else S.pc = 0x3b0d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b0cc] = 2

EsoDoom.AotBlocks[0x3b0d4] = function(S)
        -- 0x0003b0d4 ADD
        S.R15 = BitAnd((S.R22 + S.R19), 0xFFFFFFFF)
        -- 0x0003b0d8 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b0dc BEQ
        if S.R15 == S.R0 then S.pc = 0x3b0cc else S.pc = 0x3b0e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b0d4] = 3

EsoDoom.AotBlocks[0x3b0e0] = function(S)
        -- 0x0003b0e0 LW
        S.R15 = S.mem[(S.R3 + (436))] or 0
        -- 0x0003b0e4 SLLI
        S.R20 = BitAnd((S.R19 * 8), 0xFFFFFFFF)
        -- 0x0003b0e8 ADD
        S.R15 = BitAnd((S.R15 + S.R20), 0xFFFFFFFF)
        -- 0x0003b0ec LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003b0f0 BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3b0cc else S.pc = 0x3b0f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b0e0] = 5

EsoDoom.AotBlocks[0x3b0f4] = function(S)
        -- 0x0003b0f4 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003b0f8 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003b0fc LW
        S.R8 = S.mem[(S.R15 + (4))] or 0
        -- 0x0003b100 ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x0003b104 ADDI
        S.R24 = BitAnd((S.R8 + (4)), 0xFFFFFFFF)
        -- 0x0003b108 ADDI
        S.R8 = BitAnd((S.R8 + (20)), 0xFFFFFFFF)
        -- 0x0003b10c LH
        do local a = S.R24 + (0); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R10 = h end
        -- 0x0003b110 LW
        S.R15 = S.mem[(S.R3 + (4))] or 0
        -- 0x0003b114 LW
        S.R14 = S.mem[(S.R3 + (724))] or 0
        -- 0x0003b118 LW
        S.R13 = S.mem[(S.R3 + (-76))] or 0
        -- 0x0003b11c ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0003b120 SLLI
        S.R15 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0003b124 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0003b128 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003b12c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003b130 LW
        S.R15 = S.mem[(S.R15 + (16))] or 0
        -- 0x0003b134 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003b138 ADDI
        S.R24 = BitAnd((S.R24 + (2)), 0xFFFFFFFF)
        -- 0x0003b13c ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0003b140 SW
        S.mem[(S.R3 + (-76))] = S.R15
        -- 0x0003b144 JAL
        S.R1 = 0x3b148
        S.pc = 0x4a608
        return
end
EsoDoom.AotBlockInsnCounts[0x3b0f4] = 21

EsoDoom.AotBlocks[0x3b0fc] = function(S)
        -- 0x0003b0fc LW
        S.R8 = S.mem[(S.R15 + (4))] or 0
        -- 0x0003b100 ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x0003b104 ADDI
        S.R24 = BitAnd((S.R8 + (4)), 0xFFFFFFFF)
        -- 0x0003b108 ADDI
        S.R8 = BitAnd((S.R8 + (20)), 0xFFFFFFFF)
        -- 0x0003b10c LH
        do local a = S.R24 + (0); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R10 = h end
        -- 0x0003b110 LW
        S.R15 = S.mem[(S.R3 + (4))] or 0
        -- 0x0003b114 LW
        S.R14 = S.mem[(S.R3 + (724))] or 0
        -- 0x0003b118 LW
        S.R13 = S.mem[(S.R3 + (-76))] or 0
        -- 0x0003b11c ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0003b120 SLLI
        S.R15 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0003b124 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0003b128 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003b12c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003b130 LW
        S.R15 = S.mem[(S.R15 + (16))] or 0
        -- 0x0003b134 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003b138 ADDI
        S.R24 = BitAnd((S.R24 + (2)), 0xFFFFFFFF)
        -- 0x0003b13c ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0003b140 SW
        S.mem[(S.R3 + (-76))] = S.R15
        -- 0x0003b144 JAL
        S.R1 = 0x3b148
        S.pc = 0x4a608
        return
end
EsoDoom.AotBlockInsnCounts[0x3b0fc] = 19

EsoDoom.AotBlocks[0x3b10c] = function(S)
        -- 0x0003b10c LH
        do local a = S.R24 + (0); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R10 = h end
        -- 0x0003b110 LW
        S.R15 = S.mem[(S.R3 + (4))] or 0
        -- 0x0003b114 LW
        S.R14 = S.mem[(S.R3 + (724))] or 0
        -- 0x0003b118 LW
        S.R13 = S.mem[(S.R3 + (-76))] or 0
        -- 0x0003b11c ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0003b120 SLLI
        S.R15 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0003b124 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0003b128 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003b12c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003b130 LW
        S.R15 = S.mem[(S.R15 + (16))] or 0
        -- 0x0003b134 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003b138 ADDI
        S.R24 = BitAnd((S.R24 + (2)), 0xFFFFFFFF)
        -- 0x0003b13c ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0003b140 SW
        S.mem[(S.R3 + (-76))] = S.R15
        -- 0x0003b144 JAL
        S.R1 = 0x3b148
        S.pc = 0x4a608
        return
end
EsoDoom.AotBlockInsnCounts[0x3b10c] = 15

EsoDoom.AotBlocks[0x3b148] = function(S)
        -- 0x0003b148 BNE
        if S.R8 ~= S.R24 then S.pc = 0x3b10c else S.pc = 0x3b14c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b148] = 1

EsoDoom.AotBlocks[0x3b14c] = function(S)
        -- 0x0003b14c LW
        S.R15 = S.mem[(S.R3 + (436))] or 0
        -- 0x0003b150 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0003b154 ADDI
        S.R18 = BitAnd((S.R18 + (28)), 0xFFFFFFFF)
        -- 0x0003b158 ADD
        S.R15 = BitAnd((S.R15 + S.R20), 0xFFFFFFFF)
        -- 0x0003b15c LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003b160 BLT
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3b0fc else S.pc = 0x3b164 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b14c] = 6

EsoDoom.AotBlocks[0x3b164] = function(S)
        -- 0x0003b164 LW
        S.R14 = S.mem[(S.R3 + (432))] or 0
        -- 0x0003b168 ADDI
        S.R19 = BitAnd((S.R19 + (1)), 0xFFFFFFFF)
        -- 0x0003b16c BLT
        do local a = S.R19; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3b0d4 else S.pc = 0x3b170 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b164] = 3

EsoDoom.AotBlocks[0x3b170] = function(S)
        -- 0x0003b170 LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003b174 LW
        S.R27 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003b178 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0003b17c LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0003b180 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x0003b184 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x0003b188 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003b18c LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x0003b190 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x0003b194 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003b198 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003b19c LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003b1a0 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0003b1a4 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x0003b1a8 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0003b1ac JAL
        S.pc = 0x4ae44
        return
end
EsoDoom.AotBlockInsnCounts[0x3b170] = 16

EsoDoom.AotBlocks[0x3b178] = function(S)
        -- 0x0003b178 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0003b17c LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0003b180 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x0003b184 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x0003b188 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003b18c LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x0003b190 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x0003b194 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003b198 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003b19c LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003b1a0 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0003b1a4 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x0003b1a8 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0003b1ac JAL
        S.pc = 0x4ae44
        return
end
EsoDoom.AotBlockInsnCounts[0x3b178] = 14

EsoDoom.AotBlocks[0x3b1b0] = function(S)
        -- 0x0003b1b0 LW
        S.R10 = S.mem[(S.R3 + (16))] or 0
        -- 0x0003b1b4 LW
        S.R14 = S.mem[(S.R3 + (724))] or 0
        -- 0x0003b1b8 LW
        S.R13 = S.mem[(S.R3 + (-68))] or 0
        -- 0x0003b1bc ADD
        S.R10 = BitAnd((S.R8 + S.R10), 0xFFFFFFFF)
        -- 0x0003b1c0 SLLI
        S.R15 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0003b1c4 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0003b1c8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003b1cc ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003b1d0 LW
        S.R15 = S.mem[(S.R15 + (16))] or 0
        -- 0x0003b1d4 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003b1d8 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0003b1dc ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0003b1e0 SW
        S.mem[(S.R3 + (-68))] = S.R15
        -- 0x0003b1e4 JAL
        S.R1 = 0x3b1e8
        S.pc = 0x4a608
        return
end
EsoDoom.AotBlockInsnCounts[0x3b1b0] = 14

EsoDoom.AotBlocks[0x3b1e8] = function(S)
        -- 0x0003b1e8 LW
        S.R14 = S.mem[(S.R3 + (8))] or 0
        -- 0x0003b1ec BLT
        do local a = S.R8; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3af1c else S.pc = 0x3b1f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b1e8] = 2

EsoDoom.AotBlocks[0x3b1f0] = function(S)
        -- 0x0003b1f0 JAL
        S.pc = 0x3af30
        return
end
EsoDoom.AotBlockInsnCounts[0x3b1f0] = 1

EsoDoom.AotBlocks[0x3b1f4] = function(S)
        -- 0x0003b1f4 LW
        S.R14 = S.mem[(S.R15 + (36))] or 0
        -- 0x0003b1f8 ADD
        S.R14 = BitAnd((S.R22 + S.R14), 0xFFFFFFFF)
        -- 0x0003b1fc SB
        do local a = S.R14 + (0)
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
        -- 0x0003b200 LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x0003b204 BNE
        if S.R15 ~= S.R13 then S.pc = 0x3b0a0 else S.pc = 0x3b208 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b1f4] = 5

EsoDoom.AotBlocks[0x3b208] = function(S)
        -- 0x0003b208 JAL
        S.pc = 0x3b0b0
        return
end
EsoDoom.AotBlockInsnCounts[0x3b208] = 1

EsoDoom.AotBlocks[0x3b20c] = function(S)
        -- 0x0003b20c LW
        S.R12 = S.mem[(S.R3 + (84))] or 0
        -- 0x0003b210 LW
        S.R15 = S.mem[(S.R3 + (80))] or 0
        -- 0x0003b214 SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x0003b218 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3b270 else S.pc = 0x3b21c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b20c] = 4

EsoDoom.AotBlocks[0x3b21c] = function(S)
        -- 0x0003b21c LW
        S.R13 = S.mem[(S.R3 + (212))] or 0
        -- 0x0003b220 LW
        S.R14 = S.mem[(S.R3 + (76))] or 0
        -- 0x0003b224 SUB
        S.R13 = BitAnd((S.R12 - S.R13), 0xFFFFFFFF)
        -- 0x0003b228 MUL
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0003b22c LW
        S.R16 = S.mem[(S.R3 + (88))] or 0
        -- 0x0003b230 LUI
        S.R10 = 0x49d000
        -- 0x0003b234 LUI
        S.R11 = 0x49f000
        -- 0x0003b238 SLLI
        S.R16 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x0003b23c ADDI
        S.R11 = BitAnd((S.R11 + (-1916)), 0xFFFFFFFF)
        -- 0x0003b240 ADDI
        S.R10 = BitAnd((S.R10 + (1796)), 0xFFFFFFFF)
        -- 0x0003b244 SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x0003b248 ADD
        S.R12 = BitAnd((S.R11 + S.R12), 0xFFFFFFFF)
        -- 0x0003b24c ADD
        S.R10 = BitAnd((S.R10 + S.R16), 0xFFFFFFFF)
        -- 0x0003b250 LW
        S.R17 = S.mem[(S.R12 + (0))] or 0
        -- 0x0003b254 LW
        S.R16 = S.mem[(S.R3 + (72))] or 0
        -- 0x0003b258 LW
        S.R10 = S.mem[(S.R10 + (0))] or 0
        -- 0x0003b25c LW
        S.R12 = S.mem[(S.R3 + (68))] or 0
        -- 0x0003b260 LW
        S.R11 = S.mem[(S.R3 + (92))] or 0
        -- 0x0003b264 ADD
        S.R10 = BitAnd((S.R17 + S.R10), 0xFFFFFFFF)
        -- 0x0003b268 ADD
        S.R13 = BitAnd((S.R13 + S.R16), 0xFFFFFFFF)
        -- 0x0003b26c JAL
        S.pc = 0x4b874
        return
end
EsoDoom.AotBlockInsnCounts[0x3b21c] = 21

EsoDoom.AotBlocks[0x3b234] = function(S)
        -- 0x0003b234 LUI
        S.R11 = 0x49f000
        -- 0x0003b238 SLLI
        S.R16 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x0003b23c ADDI
        S.R11 = BitAnd((S.R11 + (-1916)), 0xFFFFFFFF)
        -- 0x0003b240 ADDI
        S.R10 = BitAnd((S.R10 + (1796)), 0xFFFFFFFF)
        -- 0x0003b244 SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x0003b248 ADD
        S.R12 = BitAnd((S.R11 + S.R12), 0xFFFFFFFF)
        -- 0x0003b24c ADD
        S.R10 = BitAnd((S.R10 + S.R16), 0xFFFFFFFF)
        -- 0x0003b250 LW
        S.R17 = S.mem[(S.R12 + (0))] or 0
        -- 0x0003b254 LW
        S.R16 = S.mem[(S.R3 + (72))] or 0
        -- 0x0003b258 LW
        S.R10 = S.mem[(S.R10 + (0))] or 0
        -- 0x0003b25c LW
        S.R12 = S.mem[(S.R3 + (68))] or 0
        -- 0x0003b260 LW
        S.R11 = S.mem[(S.R3 + (92))] or 0
        -- 0x0003b264 ADD
        S.R10 = BitAnd((S.R17 + S.R10), 0xFFFFFFFF)
        -- 0x0003b268 ADD
        S.R13 = BitAnd((S.R13 + S.R16), 0xFFFFFFFF)
        -- 0x0003b26c JAL
        S.pc = 0x4b874
        return
end
EsoDoom.AotBlockInsnCounts[0x3b234] = 15

EsoDoom.AotBlocks[0x3b270] = function(S)
        -- 0x0003b270 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b270] = 1

EsoDoom.AotBlocks[0x3b274] = function(S)
        -- 0x0003b274 LW
        S.R14 = S.mem[(S.R3 + (84))] or 0
        -- 0x0003b278 LW
        S.R12 = S.mem[(S.R3 + (80))] or 0
        -- 0x0003b27c SUB
        S.R12 = BitAnd((S.R12 - S.R14), 0xFFFFFFFF)
        -- 0x0003b280 BLT
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3b314 else S.pc = 0x3b284 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b274] = 4

EsoDoom.AotBlocks[0x3b284] = function(S)
        -- 0x0003b284 LW
        S.R13 = S.mem[(S.R3 + (212))] or 0
        -- 0x0003b288 LW
        S.R16 = S.mem[(S.R3 + (76))] or 0
        -- 0x0003b28c SUB
        S.R13 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0003b290 MUL
        do local a = S.R13; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0003b294 LW
        S.R10 = S.mem[(S.R3 + (88))] or 0
        -- 0x0003b298 LUI
        S.R11 = 0x49f000
        -- 0x0003b29c LUI
        S.R15 = 0x49d000
        -- 0x0003b2a0 SLLI
        S.R17 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0003b2a4 ADDI
        S.R15 = BitAnd((S.R15 + (1796)), 0xFFFFFFFF)
        -- 0x0003b2a8 ADDI
        S.R11 = BitAnd((S.R11 + (-1916)), 0xFFFFFFFF)
        -- 0x0003b2ac SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0003b2b0 ADD
        S.R17 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x0003b2b4 ADD
        S.R14 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x0003b2b8 LW
        S.R10 = S.mem[(S.R17 + (0))] or 0
        -- 0x0003b2bc LW
        S.R11 = S.mem[(S.R14 + (0))] or 0
        -- 0x0003b2c0 LW
        S.R17 = S.mem[(S.R17 + (4))] or 0
        -- 0x0003b2c4 LW
        S.R15 = S.mem[(S.R3 + (72))] or 0
        -- 0x0003b2c8 ADD
        S.R10 = BitAnd((S.R11 + S.R10), 0xFFFFFFFF)
        -- 0x0003b2cc ADD
        S.R11 = BitAnd((S.R11 + S.R17), 0xFFFFFFFF)
        -- 0x0003b2d0 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0003b2d4 ADDI
        S.R17 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003b2d8 LW
        S.R15 = S.mem[(S.R3 + (68))] or 0
        -- 0x0003b2dc SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x0003b2e0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x7f)
        -- 0x0003b2e4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0003b2e8 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b2ec LW
        S.R15 = S.mem[(S.R3 + (92))] or 0
        -- 0x0003b2f0 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0003b2f4 ADD
        S.R13 = BitAnd((S.R13 + S.R16), 0xFFFFFFFF)
        -- 0x0003b2f8 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0003b2fc LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b300 ADDI
        S.R10 = BitAnd((S.R10 + (320)), 0xFFFFFFFF)
        -- 0x0003b304 ADDI
        S.R11 = BitAnd((S.R11 + (320)), 0xFFFFFFFF)
        -- 0x0003b308 SB
        do local a = S.R10 + (-320)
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
        -- 0x0003b30c SB
        do local a = S.R11 + (-320)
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
        -- 0x0003b310 BNE
        if S.R12 ~= S.R17 then S.pc = 0x3b2d8 else S.pc = 0x3b314 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b284] = 36

EsoDoom.AotBlocks[0x3b2d8] = function(S)
        -- 0x0003b2d8 LW
        S.R15 = S.mem[(S.R3 + (68))] or 0
        -- 0x0003b2dc SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x0003b2e0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x7f)
        -- 0x0003b2e4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0003b2e8 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b2ec LW
        S.R15 = S.mem[(S.R3 + (92))] or 0
        -- 0x0003b2f0 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0003b2f4 ADD
        S.R13 = BitAnd((S.R13 + S.R16), 0xFFFFFFFF)
        -- 0x0003b2f8 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0003b2fc LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b300 ADDI
        S.R10 = BitAnd((S.R10 + (320)), 0xFFFFFFFF)
        -- 0x0003b304 ADDI
        S.R11 = BitAnd((S.R11 + (320)), 0xFFFFFFFF)
        -- 0x0003b308 SB
        do local a = S.R10 + (-320)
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
        -- 0x0003b30c SB
        do local a = S.R11 + (-320)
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
        -- 0x0003b310 BNE
        if S.R12 ~= S.R17 then S.pc = 0x3b2d8 else S.pc = 0x3b314 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b2d8] = 15

EsoDoom.AotBlocks[0x3b314] = function(S)
        -- 0x0003b314 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b314] = 1

EsoDoom.AotBlocks[0x3b318] = function(S)
        -- 0x0003b318 LW
        S.R15 = S.mem[(S.R3 + (84))] or 0
        -- 0x0003b31c BNE
        if S.R15 ~= S.R0 then S.pc = 0x3b328 else S.pc = 0x3b320 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b318] = 2

EsoDoom.AotBlocks[0x3b320] = function(S)
        -- 0x0003b320 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003b324 SW
        S.mem[(S.R3 + (84))] = S.R15
        -- 0x0003b328 LW
        S.R13 = S.mem[(S.R3 + (108))] or 0
        -- 0x0003b32c LW
        S.R12 = S.mem[(S.R3 + (80))] or 0
        -- 0x0003b330 ADDI
        S.R11 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0003b334 BNE
        if S.R11 ~= S.R12 then S.pc = 0x3b340 else S.pc = 0x3b338 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b320] = 6

EsoDoom.AotBlocks[0x3b328] = function(S)
        -- 0x0003b328 LW
        S.R13 = S.mem[(S.R3 + (108))] or 0
        -- 0x0003b32c LW
        S.R12 = S.mem[(S.R3 + (80))] or 0
        -- 0x0003b330 ADDI
        S.R11 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0003b334 BNE
        if S.R11 ~= S.R12 then S.pc = 0x3b340 else S.pc = 0x3b338 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b328] = 4

EsoDoom.AotBlocks[0x3b338] = function(S)
        -- 0x0003b338 ADDI
        S.R12 = BitAnd((S.R13 + (-2)), 0xFFFFFFFF)
        -- 0x0003b33c SW
        S.mem[(S.R3 + (80))] = S.R12
        -- 0x0003b340 SUB
        S.R12 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x0003b344 BLT
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3b3e8 else S.pc = 0x3b348 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b338] = 4

EsoDoom.AotBlocks[0x3b340] = function(S)
        -- 0x0003b340 SUB
        S.R12 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x0003b344 BLT
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3b3e8 else S.pc = 0x3b348 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b340] = 2

EsoDoom.AotBlocks[0x3b348] = function(S)
        -- 0x0003b348 LW
        S.R11 = S.mem[(S.R3 + (88))] or 0
        -- 0x0003b34c LUI
        S.R13 = 0x49f000
        -- 0x0003b350 LUI
        S.R14 = 0x49d000
        -- 0x0003b354 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003b358 ADDI
        S.R13 = BitAnd((S.R13 + (-1916)), 0xFFFFFFFF)
        -- 0x0003b35c ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0003b360 SLLI
        S.R11 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x0003b364 ADDI
        S.R15 = BitAnd((S.R14 + (1796)), 0xFFFFFFFF)
        -- 0x0003b368 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x0003b36c LW
        S.R14 = S.mem[(S.R13 + (0))] or 0
        -- 0x0003b370 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003b374 LW
        S.R15 = S.mem[(S.R3 + (64))] or 0
        -- 0x0003b378 LUI
        S.R10 = 0x490000
        -- 0x0003b37c ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003b380 ADDI
        S.R10 = BitAnd((S.R10 + (1100)), 0xFFFFFFFF)
        -- 0x0003b384 ADDI
        S.R17 = BitAnd((S.R0 + (50)), 0xFFFFFFFF)
        -- 0x0003b388 ADDI
        S.R16 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003b38c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003b390 ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0003b394 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003b398 LW
        S.R15 = S.mem[(S.R3 + (-64))] or 0
        -- 0x0003b39c ADD
        S.R13 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003b3a0 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b3a4 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0003b3a8 LBU
        do local a = S.R15 + (1536); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b3ac SB
        do local a = S.R14 + (0)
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
        -- 0x0003b3b0 LW
        S.R15 = S.mem[(S.R3 + (64))] or 0
        -- 0x0003b3b4 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003b3b8 BEQ
        if S.R15 == S.R17 then S.pc = 0x3b3d0 else S.pc = 0x3b3bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b348] = 29

EsoDoom.AotBlocks[0x3b38c] = function(S)
        -- 0x0003b38c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003b390 ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0003b394 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003b398 LW
        S.R15 = S.mem[(S.R3 + (-64))] or 0
        -- 0x0003b39c ADD
        S.R13 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003b3a0 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b3a4 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0003b3a8 LBU
        do local a = S.R15 + (1536); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b3ac SB
        do local a = S.R14 + (0)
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
        -- 0x0003b3b0 LW
        S.R15 = S.mem[(S.R3 + (64))] or 0
        -- 0x0003b3b4 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003b3b8 BEQ
        if S.R15 == S.R17 then S.pc = 0x3b3d0 else S.pc = 0x3b3bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b38c] = 12

EsoDoom.AotBlocks[0x3b3bc] = function(S)
        -- 0x0003b3bc SW
        S.mem[(S.R3 + (64))] = S.R15
        -- 0x0003b3c0 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0003b3c4 BEQ
        if S.R12 == S.R16 then S.pc = 0x3b3e8 else S.pc = 0x3b3c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b3bc] = 3

EsoDoom.AotBlocks[0x3b3c8] = function(S)
        -- 0x0003b3c8 ADDI
        S.R14 = BitAnd((S.R14 + (320)), 0xFFFFFFFF)
        -- 0x0003b3cc JAL
        S.pc = 0x3b38c
        return
end
EsoDoom.AotBlockInsnCounts[0x3b3c8] = 2

EsoDoom.AotBlocks[0x3b3d0] = function(S)
        -- 0x0003b3d0 SW
        S.mem[(S.R3 + (64))] = S.R0
        -- 0x0003b3d4 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0003b3d8 BEQ
        if S.R12 == S.R16 then S.pc = 0x3b3e8 else S.pc = 0x3b3dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b3d0] = 3

EsoDoom.AotBlocks[0x3b3dc] = function(S)
        -- 0x0003b3dc ADDI
        S.R14 = BitAnd((S.R14 + (320)), 0xFFFFFFFF)
        -- 0x0003b3e0 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003b3e4 JAL
        S.pc = 0x3b38c
        return
end
EsoDoom.AotBlockInsnCounts[0x3b3dc] = 3

EsoDoom.AotBlocks[0x3b3e8] = function(S)
        -- 0x0003b3e8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b3e8] = 1

EsoDoom.AotBlocks[0x3b3ec] = function(S)
        -- 0x0003b3ec LW
        S.R15 = S.mem[(S.R3 + (84))] or 0
        -- 0x0003b3f0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x3b3fc else S.pc = 0x3b3f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b3ec] = 2

EsoDoom.AotBlocks[0x3b3f4] = function(S)
        -- 0x0003b3f4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003b3f8 SW
        S.mem[(S.R3 + (84))] = S.R15
        -- 0x0003b3fc LW
        S.R13 = S.mem[(S.R3 + (108))] or 0
        -- 0x0003b400 LW
        S.R11 = S.mem[(S.R3 + (80))] or 0
        -- 0x0003b404 ADDI
        S.R12 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0003b408 BNE
        if S.R12 ~= S.R11 then S.pc = 0x3b414 else S.pc = 0x3b40c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b3f4] = 6

EsoDoom.AotBlocks[0x3b3fc] = function(S)
        -- 0x0003b3fc LW
        S.R13 = S.mem[(S.R3 + (108))] or 0
        -- 0x0003b400 LW
        S.R11 = S.mem[(S.R3 + (80))] or 0
        -- 0x0003b404 ADDI
        S.R12 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0003b408 BNE
        if S.R12 ~= S.R11 then S.pc = 0x3b414 else S.pc = 0x3b40c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b3fc] = 4

EsoDoom.AotBlocks[0x3b40c] = function(S)
        -- 0x0003b40c ADDI
        S.R11 = BitAnd((S.R13 + (-2)), 0xFFFFFFFF)
        -- 0x0003b410 SW
        S.mem[(S.R3 + (80))] = S.R11
        -- 0x0003b414 SUB
        S.R11 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x0003b418 BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3b4f4 else S.pc = 0x3b41c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b40c] = 4

EsoDoom.AotBlocks[0x3b414] = function(S)
        -- 0x0003b414 SUB
        S.R11 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x0003b418 BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3b4f4 else S.pc = 0x3b41c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b414] = 2

EsoDoom.AotBlocks[0x3b41c] = function(S)
        -- 0x0003b41c LW
        S.R12 = S.mem[(S.R3 + (88))] or 0
        -- 0x0003b420 LUI
        S.R13 = 0x49f000
        -- 0x0003b424 LUI
        S.R14 = 0x49d000
        -- 0x0003b428 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003b42c ADDI
        S.R13 = BitAnd((S.R13 + (-1916)), 0xFFFFFFFF)
        -- 0x0003b430 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0003b434 SLLI
        S.R10 = BitAnd((S.R12 * 8), 0xFFFFFFFF)
        -- 0x0003b438 ADDI
        S.R15 = BitAnd((S.R14 + (1796)), 0xFFFFFFFF)
        -- 0x0003b43c ADD
        S.R10 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003b440 LW
        S.R14 = S.mem[(S.R13 + (0))] or 0
        -- 0x0003b444 LW
        S.R12 = S.mem[(S.R10 + (4))] or 0
        -- 0x0003b448 LW
        S.R13 = S.mem[(S.R10 + (0))] or 0
        -- 0x0003b44c LW
        S.R15 = S.mem[(S.R3 + (64))] or 0
        -- 0x0003b450 LUI
        S.R16 = 0x490000
        -- 0x0003b454 ADD
        S.R13 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003b458 ADDI
        S.R16 = BitAnd((S.R16 + (1100)), 0xFFFFFFFF)
        -- 0x0003b45c ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0003b460 ADDI
        S.R28 = BitAnd((S.R0 + (50)), 0xFFFFFFFF)
        -- 0x0003b464 ADDI
        S.R6 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003b468 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003b46c ADD
        S.R15 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x0003b470 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003b474 LW
        S.R15 = S.mem[(S.R3 + (-64))] or 0
        -- 0x0003b478 ADD
        S.R12 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x0003b47c LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b480 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0003b484 LBU
        do local a = S.R15 + (1536); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b488 SB
        do local a = S.R13 + (0)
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
        -- 0x0003b48c LW
        S.R15 = S.mem[(S.R3 + (64))] or 0
        -- 0x0003b490 LW
        S.R12 = S.mem[(S.R3 + (-64))] or 0
        -- 0x0003b494 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003b498 ADD
        S.R15 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x0003b49c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003b4a0 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003b4a4 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b4a8 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0003b4ac LBU
        do local a = S.R15 + (1536); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b4b0 SB
        do local a = S.R14 + (0)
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
        -- 0x0003b4b4 LW
        S.R15 = S.mem[(S.R3 + (64))] or 0
        -- 0x0003b4b8 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003b4bc BEQ
        if S.R15 == S.R28 then S.pc = 0x3b4d8 else S.pc = 0x3b4c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b41c] = 41

EsoDoom.AotBlocks[0x3b468] = function(S)
        -- 0x0003b468 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003b46c ADD
        S.R15 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x0003b470 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003b474 LW
        S.R15 = S.mem[(S.R3 + (-64))] or 0
        -- 0x0003b478 ADD
        S.R12 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x0003b47c LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b480 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0003b484 LBU
        do local a = S.R15 + (1536); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b488 SB
        do local a = S.R13 + (0)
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
        -- 0x0003b48c LW
        S.R15 = S.mem[(S.R3 + (64))] or 0
        -- 0x0003b490 LW
        S.R12 = S.mem[(S.R3 + (-64))] or 0
        -- 0x0003b494 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003b498 ADD
        S.R15 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x0003b49c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003b4a0 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003b4a4 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b4a8 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0003b4ac LBU
        do local a = S.R15 + (1536); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b4b0 SB
        do local a = S.R14 + (0)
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
        -- 0x0003b4b4 LW
        S.R15 = S.mem[(S.R3 + (64))] or 0
        -- 0x0003b4b8 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003b4bc BEQ
        if S.R15 == S.R28 then S.pc = 0x3b4d8 else S.pc = 0x3b4c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b468] = 22

EsoDoom.AotBlocks[0x3b4c0] = function(S)
        -- 0x0003b4c0 SW
        S.mem[(S.R3 + (64))] = S.R15
        -- 0x0003b4c4 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x0003b4c8 BEQ
        if S.R11 == S.R6 then S.pc = 0x3b4f4 else S.pc = 0x3b4cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b4c0] = 3

EsoDoom.AotBlocks[0x3b4cc] = function(S)
        -- 0x0003b4cc ADDI
        S.R13 = BitAnd((S.R13 + (320)), 0xFFFFFFFF)
        -- 0x0003b4d0 ADDI
        S.R14 = BitAnd((S.R14 + (320)), 0xFFFFFFFF)
        -- 0x0003b4d4 JAL
        S.pc = 0x3b468
        return
end
EsoDoom.AotBlockInsnCounts[0x3b4cc] = 3

EsoDoom.AotBlocks[0x3b4d8] = function(S)
        -- 0x0003b4d8 SW
        S.mem[(S.R3 + (64))] = S.R0
        -- 0x0003b4dc ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x0003b4e0 BEQ
        if S.R11 == S.R6 then S.pc = 0x3b4f4 else S.pc = 0x3b4e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b4d8] = 3

EsoDoom.AotBlocks[0x3b4e4] = function(S)
        -- 0x0003b4e4 ADDI
        S.R13 = BitAnd((S.R13 + (320)), 0xFFFFFFFF)
        -- 0x0003b4e8 ADDI
        S.R14 = BitAnd((S.R14 + (320)), 0xFFFFFFFF)
        -- 0x0003b4ec ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003b4f0 JAL
        S.pc = 0x3b468
        return
end
EsoDoom.AotBlockInsnCounts[0x3b4e4] = 4

EsoDoom.AotBlocks[0x3b4f4] = function(S)
        -- 0x0003b4f4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b4f4] = 1

EsoDoom.AotBlocks[0x3b4f8] = function(S)
        -- 0x0003b4f8 LW
        S.R15 = S.mem[(S.R3 + (84))] or 0
        -- 0x0003b4fc LW
        S.R12 = S.mem[(S.R3 + (80))] or 0
        -- 0x0003b500 SUB
        S.R12 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x0003b504 BLT
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3b590 else S.pc = 0x3b508 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b4f8] = 4

EsoDoom.AotBlocks[0x3b508] = function(S)
        -- 0x0003b508 LW
        S.R13 = S.mem[(S.R3 + (212))] or 0
        -- 0x0003b50c LW
        S.R16 = S.mem[(S.R3 + (76))] or 0
        -- 0x0003b510 SUB
        S.R13 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x0003b514 MUL
        do local a = S.R13; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0003b518 LW
        S.R10 = S.mem[(S.R3 + (88))] or 0
        -- 0x0003b51c LUI
        S.R11 = 0x49d000
        -- 0x0003b520 LUI
        S.R14 = 0x49f000
        -- 0x0003b524 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003b528 ADDI
        S.R14 = BitAnd((S.R14 + (-1916)), 0xFFFFFFFF)
        -- 0x0003b52c ADDI
        S.R11 = BitAnd((S.R11 + (1796)), 0xFFFFFFFF)
        -- 0x0003b530 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003b534 ADD
        S.R11 = BitAnd((S.R11 + S.R10), 0xFFFFFFFF)
        -- 0x0003b538 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003b53c LW
        S.R14 = S.mem[(S.R11 + (0))] or 0
        -- 0x0003b540 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003b544 LW
        S.R15 = S.mem[(S.R3 + (72))] or 0
        -- 0x0003b548 ADD
        S.R11 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x0003b54c ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0003b550 ADDI
        S.R17 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003b554 LW
        S.R15 = S.mem[(S.R3 + (68))] or 0
        -- 0x0003b558 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x0003b55c LW
        S.R14 = S.mem[(S.R3 + (60))] or 0
        -- 0x0003b560 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003b564 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b568 LW
        S.R15 = S.mem[(S.R3 + (92))] or 0
        -- 0x0003b56c ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0003b570 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0003b574 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b578 ADD
        S.R13 = BitAnd((S.R13 + S.R16), 0xFFFFFFFF)
        -- 0x0003b57c ADDI
        S.R11 = BitAnd((S.R11 + (320)), 0xFFFFFFFF)
        -- 0x0003b580 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0003b584 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b588 SB
        do local a = S.R11 + (-320)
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
        -- 0x0003b58c BNE
        if S.R12 ~= S.R17 then S.pc = 0x3b554 else S.pc = 0x3b590 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b508] = 34

EsoDoom.AotBlocks[0x3b554] = function(S)
        -- 0x0003b554 LW
        S.R15 = S.mem[(S.R3 + (68))] or 0
        -- 0x0003b558 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x0003b55c LW
        S.R14 = S.mem[(S.R3 + (60))] or 0
        -- 0x0003b560 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003b564 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b568 LW
        S.R15 = S.mem[(S.R3 + (92))] or 0
        -- 0x0003b56c ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0003b570 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0003b574 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b578 ADD
        S.R13 = BitAnd((S.R13 + S.R16), 0xFFFFFFFF)
        -- 0x0003b57c ADDI
        S.R11 = BitAnd((S.R11 + (320)), 0xFFFFFFFF)
        -- 0x0003b580 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0003b584 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b588 SB
        do local a = S.R11 + (-320)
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
        -- 0x0003b58c BNE
        if S.R12 ~= S.R17 then S.pc = 0x3b554 else S.pc = 0x3b590 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b554] = 15

EsoDoom.AotBlocks[0x3b590] = function(S)
        -- 0x0003b590 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b590] = 1

EsoDoom.AotBlocks[0x3b594] = function(S)
        -- 0x0003b594 LW
        S.R14 = S.mem[(S.R3 + (84))] or 0
        -- 0x0003b598 LW
        S.R11 = S.mem[(S.R3 + (80))] or 0
        -- 0x0003b59c SUB
        S.R11 = BitAnd((S.R11 - S.R14), 0xFFFFFFFF)
        -- 0x0003b5a0 BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3b660 else S.pc = 0x3b5a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b594] = 4

EsoDoom.AotBlocks[0x3b5a4] = function(S)
        -- 0x0003b5a4 LW
        S.R12 = S.mem[(S.R3 + (212))] or 0
        -- 0x0003b5a8 LW
        S.R30 = S.mem[(S.R3 + (76))] or 0
        -- 0x0003b5ac SUB
        S.R12 = BitAnd((S.R14 - S.R12), 0xFFFFFFFF)
        -- 0x0003b5b0 MUL
        do local a = S.R12; local b = S.R30
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0003b5b4 LW
        S.R10 = S.mem[(S.R3 + (88))] or 0
        -- 0x0003b5b8 LUI
        S.R13 = 0x49f000
        -- 0x0003b5bc LUI
        S.R15 = 0x49d000
        -- 0x0003b5c0 SLLI
        S.R16 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0003b5c4 ADDI
        S.R15 = BitAnd((S.R15 + (1796)), 0xFFFFFFFF)
        -- 0x0003b5c8 ADDI
        S.R13 = BitAnd((S.R13 + (-1916)), 0xFFFFFFFF)
        -- 0x0003b5cc SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0003b5d0 ADD
        S.R14 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0003b5d4 ADD
        S.R13 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x0003b5d8 LW
        S.R16 = S.mem[(S.R13 + (0))] or 0
        -- 0x0003b5dc LW
        S.R10 = S.mem[(S.R14 + (0))] or 0
        -- 0x0003b5e0 LW
        S.R13 = S.mem[(S.R13 + (4))] or 0
        -- 0x0003b5e4 LW
        S.R15 = S.mem[(S.R3 + (72))] or 0
        -- 0x0003b5e8 ADD
        S.R16 = BitAnd((S.R10 + S.R16), 0xFFFFFFFF)
        -- 0x0003b5ec ADD
        S.R10 = BitAnd((S.R10 + S.R13), 0xFFFFFFFF)
        -- 0x0003b5f0 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0003b5f4 ADDI
        S.R31 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003b5f8 LW
        S.R15 = S.mem[(S.R3 + (68))] or 0
        -- 0x0003b5fc SRAI
        S.R17 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x0003b600 LW
        S.R14 = S.mem[(S.R3 + (60))] or 0
        -- 0x0003b604 ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x0003b608 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b60c LW
        S.R15 = S.mem[(S.R3 + (92))] or 0
        -- 0x0003b610 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x0003b614 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003b618 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b61c ADD
        S.R12 = BitAnd((S.R12 + S.R30), 0xFFFFFFFF)
        -- 0x0003b620 ADDI
        S.R16 = BitAnd((S.R16 + (320)), 0xFFFFFFFF)
        -- 0x0003b624 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0003b628 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b62c ADDI
        S.R10 = BitAnd((S.R10 + (320)), 0xFFFFFFFF)
        -- 0x0003b630 SB
        do local a = S.R16 + (-320)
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
        -- 0x0003b634 LW
        S.R13 = S.mem[(S.R3 + (68))] or 0
        -- 0x0003b638 LW
        S.R14 = S.mem[(S.R3 + (60))] or 0
        -- 0x0003b63c LW
        S.R15 = S.mem[(S.R3 + (92))] or 0
        -- 0x0003b640 ADD
        S.R13 = BitAnd((S.R13 + S.R17), 0xFFFFFFFF)
        -- 0x0003b644 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b648 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003b64c LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b650 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0003b654 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b658 SB
        do local a = S.R10 + (-320)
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
        -- 0x0003b65c BNE
        if S.R11 ~= S.R31 then S.pc = 0x3b5f8 else S.pc = 0x3b660 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b5a4] = 47

EsoDoom.AotBlocks[0x3b5f8] = function(S)
        -- 0x0003b5f8 LW
        S.R15 = S.mem[(S.R3 + (68))] or 0
        -- 0x0003b5fc SRAI
        S.R17 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x0003b600 LW
        S.R14 = S.mem[(S.R3 + (60))] or 0
        -- 0x0003b604 ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x0003b608 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b60c LW
        S.R15 = S.mem[(S.R3 + (92))] or 0
        -- 0x0003b610 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x0003b614 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003b618 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b61c ADD
        S.R12 = BitAnd((S.R12 + S.R30), 0xFFFFFFFF)
        -- 0x0003b620 ADDI
        S.R16 = BitAnd((S.R16 + (320)), 0xFFFFFFFF)
        -- 0x0003b624 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0003b628 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b62c ADDI
        S.R10 = BitAnd((S.R10 + (320)), 0xFFFFFFFF)
        -- 0x0003b630 SB
        do local a = S.R16 + (-320)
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
        -- 0x0003b634 LW
        S.R13 = S.mem[(S.R3 + (68))] or 0
        -- 0x0003b638 LW
        S.R14 = S.mem[(S.R3 + (60))] or 0
        -- 0x0003b63c LW
        S.R15 = S.mem[(S.R3 + (92))] or 0
        -- 0x0003b640 ADD
        S.R13 = BitAnd((S.R13 + S.R17), 0xFFFFFFFF)
        -- 0x0003b644 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b648 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003b64c LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b650 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0003b654 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b658 SB
        do local a = S.R10 + (-320)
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
        -- 0x0003b65c BNE
        if S.R11 ~= S.R31 then S.pc = 0x3b5f8 else S.pc = 0x3b660 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b5f8] = 26

EsoDoom.AotBlocks[0x3b660] = function(S)
        -- 0x0003b660 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b660] = 1

EsoDoom.AotBlocks[0x3b664] = function(S)
        -- 0x0003b664 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0003b668 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003b66c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003b670 ADDI
        S.R10 = BitAnd((S.R0 + (768)), 0xFFFFFFFF)
        -- 0x0003b674 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0003b678 JAL
        S.R1 = 0x3b67c
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x3b664] = 6

EsoDoom.AotBlocks[0x3b67c] = function(S)
        -- 0x0003b67c SW
        S.mem[(S.R3 + (56))] = S.R10
        -- 0x0003b680 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003b684 ADDI
        S.R6 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0003b688 ADDI
        S.R17 = BitAnd((S.R0 + (256)), 0xFFFFFFFF)
        -- 0x0003b68c JAL
        S.pc = 0x3b694
        return
end
EsoDoom.AotBlockInsnCounts[0x3b67c] = 5

EsoDoom.AotBlocks[0x3b690] = function(S)
        -- 0x0003b690 LW
        S.R10 = S.mem[(S.R3 + (56))] or 0
        -- 0x0003b694 ADDI
        S.R11 = BitAnd((S.R15 + (512)), 0xFFFFFFFF)
        -- 0x0003b698 ADDI
        S.R14 = BitAnd((S.R15 + (-112)), 0xFFFFFFFF)
        -- 0x0003b69c ADD
        S.R16 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x0003b6a0 ADDI
        S.R12 = BitAnd((S.R15 + (256)), 0xFFFFFFFF)
        -- 0x0003b6a4 BGEU
        if S.R6 >= S.R14 then S.pc = 0x3b6d8 else S.pc = 0x3b6a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b690] = 6

EsoDoom.AotBlocks[0x3b694] = function(S)
        -- 0x0003b694 ADDI
        S.R11 = BitAnd((S.R15 + (512)), 0xFFFFFFFF)
        -- 0x0003b698 ADDI
        S.R14 = BitAnd((S.R15 + (-112)), 0xFFFFFFFF)
        -- 0x0003b69c ADD
        S.R16 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x0003b6a0 ADDI
        S.R12 = BitAnd((S.R15 + (256)), 0xFFFFFFFF)
        -- 0x0003b6a4 BGEU
        if S.R6 >= S.R14 then S.pc = 0x3b6d8 else S.pc = 0x3b6a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b694] = 5

EsoDoom.AotBlocks[0x3b6a8] = function(S)
        -- 0x0003b6a8 SB
        do local a = S.R16 + (0)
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
        -- 0x0003b6ac LW
        S.R14 = S.mem[(S.R3 + (56))] or 0
        -- 0x0003b6b0 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0003b6b4 SB
        do local a = S.R14 + (0)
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
        -- 0x0003b6b8 LW
        S.R14 = S.mem[(S.R3 + (56))] or 0
        -- 0x0003b6bc ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003b6c0 SB
        do local a = S.R14 + (0)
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
        -- 0x0003b6c4 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003b6c8 BNE
        if S.R15 ~= S.R17 then S.pc = 0x3b690 else S.pc = 0x3b6cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b6a8] = 9

EsoDoom.AotBlocks[0x3b6cc] = function(S)
        -- 0x0003b6cc LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003b6d0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003b6d4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b6cc] = 3

EsoDoom.AotBlocks[0x3b6d8] = function(S)
        -- 0x0003b6d8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x0003b6dc ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0003b6e0 ADDI
        S.R16 = BitAnd((S.R14 + (96)), 0xFFFFFFFF)
        -- 0x0003b6e4 SB
        do local a = S.R10 + (0)
          local v = S.R16; local m = a % 4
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
        -- 0x0003b6e8 LW
        S.R10 = S.mem[(S.R3 + (56))] or 0
        -- 0x0003b6ec ADDI
        S.R16 = BitAnd((S.R14 + (64)), 0xFFFFFFFF)
        -- 0x0003b6f0 ADDI
        S.R14 = BitAnd((S.R14 + (32)), 0xFFFFFFFF)
        -- 0x0003b6f4 ADD
        S.R12 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x0003b6f8 SB
        do local a = S.R12 + (0)
          local v = S.R16; local m = a % 4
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
        -- 0x0003b6fc LW
        S.R12 = S.mem[(S.R3 + (56))] or 0
        -- 0x0003b700 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003b704 ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x0003b708 SB
        do local a = S.R12 + (0)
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
        -- 0x0003b70c JAL
        S.pc = 0x3b690
        return
end
EsoDoom.AotBlockInsnCounts[0x3b6d8] = 14

EsoDoom.AotBlocks[0x3b710] = function(S)
        -- 0x0003b710 LW
        S.R14 = S.mem[(S.R3 + (52))] or 0
        -- 0x0003b714 LW
        S.R15 = S.mem[(S.R3 + (48))] or 0
        -- 0x0003b718 LUI
        S.R12 = 0x49f000
        -- 0x0003b71c LW
        S.R17 = S.mem[(S.R3 + (28))] or 0
        -- 0x0003b720 LW
        S.R16 = S.mem[(S.R3 + (36))] or 0
        -- 0x0003b724 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0003b728 LUI
        S.R11 = 0x49d000
        -- 0x0003b72c ADDI
        S.R12 = BitAnd((S.R12 + (-1916)), 0xFFFFFFFF)
        -- 0x0003b730 SLLI
        S.R6 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003b734 ADD
        S.R12 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x0003b738 LW
        S.R13 = S.mem[(S.R3 + (32))] or 0
        -- 0x0003b73c LW
        S.R14 = S.mem[(S.R3 + (24))] or 0
        -- 0x0003b740 ADDI
        S.R11 = BitAnd((S.R11 + (1796)), 0xFFFFFFFF)
        -- 0x0003b744 ADD
        S.R11 = BitAnd((S.R11 + S.R6), 0xFFFFFFFF)
        -- 0x0003b748 LW
        S.R10 = S.mem[(S.R11 + (0))] or 0
        -- 0x0003b74c LW
        S.R29 = S.mem[(S.R12 + (0))] or 0
        -- 0x0003b750 LW
        S.R28 = S.mem[(S.R3 + (44))] or 0
        -- 0x0003b754 LUI
        S.R6 = 0xffff0000
        -- 0x0003b758 SLLI
        S.R17 = BitAnd((S.R17 * 1024), 0xFFFFFFFF)
        -- 0x0003b75c SLLI
        S.R16 = BitAnd((S.R16 * 1024), 0xFFFFFFFF)
        -- 0x0003b760 AND
        S.R17 = EsoDoom.BitAnd(S.R17, S.R6)
        -- 0x0003b764 AND
        S.R16 = EsoDoom.BitAnd(S.R16, S.R6)
        -- 0x0003b768 SLLI
        S.R30 = BitAnd((S.R14 * 1024), 0xFFFFFFFF)
        -- 0x0003b76c SLLI
        S.R6 = BitAnd((S.R13 * 1024), 0xFFFFFFFF)
        -- 0x0003b770 LW
        S.R12 = S.mem[(S.R3 + (20))] or 0
        -- 0x0003b774 LW
        S.R11 = S.mem[(S.R3 + (40))] or 0
        -- 0x0003b778 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R30, 16), 0xFFFFFFFF)
        -- 0x0003b77c SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R6, 16), 0xFFFFFFFF)
        -- 0x0003b780 ADD
        S.R10 = BitAnd((S.R29 + S.R10), 0xFFFFFFFF)
        -- 0x0003b784 SUB
        S.R15 = BitAnd((S.R28 - S.R15), 0xFFFFFFFF)
        -- 0x0003b788 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R17, S.R14), 0xFFFFFFFF)
        -- 0x0003b78c OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R16, S.R13), 0xFFFFFFFF)
        -- 0x0003b790 JAL
        S.pc = 0x4b8b8
        return
end
EsoDoom.AotBlockInsnCounts[0x3b710] = 33

EsoDoom.AotBlocks[0x3b794] = function(S)
        -- 0x0003b794 LW
        S.R15 = S.mem[(S.R3 + (48))] or 0
        -- 0x0003b798 LW
        S.R13 = S.mem[(S.R3 + (52))] or 0
        -- 0x0003b79c LUI
        S.R12 = 0x49d000
        -- 0x0003b7a0 LUI
        S.R14 = 0x49f000
        -- 0x0003b7a4 SLLI
        S.R6 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0003b7a8 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0003b7ac ADDI
        S.R12 = BitAnd((S.R12 + (1796)), 0xFFFFFFFF)
        -- 0x0003b7b0 ADDI
        S.R14 = BitAnd((S.R14 + (-1916)), 0xFFFFFFFF)
        -- 0x0003b7b4 LW
        S.R11 = S.mem[(S.R3 + (44))] or 0
        -- 0x0003b7b8 ADD
        S.R12 = BitAnd((S.R12 + S.R6), 0xFFFFFFFF)
        -- 0x0003b7bc ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003b7c0 LW
        S.R13 = S.mem[(S.R3 + (36))] or 0
        -- 0x0003b7c4 LW
        S.R17 = S.mem[(S.R3 + (28))] or 0
        -- 0x0003b7c8 LW
        S.R30 = S.mem[(S.R12 + (0))] or 0
        -- 0x0003b7cc LW
        S.R10 = S.mem[(S.R3 + (32))] or 0
        -- 0x0003b7d0 LW
        S.R12 = S.mem[(S.R3 + (24))] or 0
        -- 0x0003b7d4 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x0003b7d8 SUB
        S.R6 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x0003b7dc LUI
        S.R28 = 0xffff0000
        -- 0x0003b7e0 SLLI
        S.R13 = BitAnd((S.R13 * 1024), 0xFFFFFFFF)
        -- 0x0003b7e4 SLLI
        S.R17 = BitAnd((S.R17 * 1024), 0xFFFFFFFF)
        -- 0x0003b7e8 ADD
        S.R14 = BitAnd((S.R14 + S.R30), 0xFFFFFFFF)
        -- 0x0003b7ec AND
        S.R13 = EsoDoom.BitAnd(S.R13, S.R28)
        -- 0x0003b7f0 AND
        S.R17 = EsoDoom.BitAnd(S.R17, S.R28)
        -- 0x0003b7f4 ADDI
        S.R6 = BitAnd((S.R6 + (1)), 0xFFFFFFFF)
        -- 0x0003b7f8 SLLI
        S.R28 = BitAnd((S.R12 * 1024), 0xFFFFFFFF)
        -- 0x0003b7fc SLLI
        S.R30 = BitAnd((S.R10 * 1024), 0xFFFFFFFF)
        -- 0x0003b800 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R30, 16), 0xFFFFFFFF)
        -- 0x0003b804 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R28, 16), 0xFFFFFFFF)
        -- 0x0003b808 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003b80c SLLI
        S.R6 = BitAnd((S.R6 * 2), 0xFFFFFFFF)
        -- 0x0003b810 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x0003b814 LUI
        S.R28 = 0x1000
        -- 0x0003b818 SW
        S.mem[(S.R3 + (44))] = S.R11
        -- 0x0003b81c OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R10), 0xFFFFFFFF)
        -- 0x0003b820 SW
        S.mem[(S.R3 + (48))] = S.R15
        -- 0x0003b824 ADD
        S.R6 = BitAnd((S.R14 + S.R6), 0xFFFFFFFF)
        -- 0x0003b828 OR
        S.R17 = BitAnd(EsoDoom.BitOr(S.R17, S.R12), 0xFFFFFFFF)
        -- 0x0003b82c ADDI
        S.R28 = BitAnd((S.R28 + (-64)), 0xFFFFFFFF)
        -- 0x0003b830 LW
        S.R12 = S.mem[(S.R3 + (20))] or 0
        -- 0x0003b834 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R13, 4), 0xFFFFFFFF)
        -- 0x0003b838 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R13, 26), 0xFFFFFFFF)
        -- 0x0003b83c AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R28)
        -- 0x0003b840 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0003b844 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0003b848 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b84c LW
        S.R12 = S.mem[(S.R3 + (40))] or 0
        -- 0x0003b850 ADDI
        S.R14 = BitAnd((S.R14 + (2)), 0xFFFFFFFF)
        -- 0x0003b854 ADD
        S.R13 = BitAnd((S.R13 + S.R17), 0xFFFFFFFF)
        -- 0x0003b858 ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x0003b85c LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b860 SB
        do local a = S.R14 + (-2)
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
        -- 0x0003b864 LW
        S.R11 = S.mem[(S.R3 + (20))] or 0
        -- 0x0003b868 LW
        S.R12 = S.mem[(S.R3 + (40))] or 0
        -- 0x0003b86c ADD
        S.R15 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0003b870 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b874 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0003b878 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b87c SB
        do local a = S.R14 + (-1)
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
        -- 0x0003b880 BNE
        if S.R14 ~= S.R6 then S.pc = 0x3b830 else S.pc = 0x3b884 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b794] = 60

EsoDoom.AotBlocks[0x3b830] = function(S)
        -- 0x0003b830 LW
        S.R12 = S.mem[(S.R3 + (20))] or 0
        -- 0x0003b834 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R13, 4), 0xFFFFFFFF)
        -- 0x0003b838 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R13, 26), 0xFFFFFFFF)
        -- 0x0003b83c AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R28)
        -- 0x0003b840 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0003b844 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0003b848 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b84c LW
        S.R12 = S.mem[(S.R3 + (40))] or 0
        -- 0x0003b850 ADDI
        S.R14 = BitAnd((S.R14 + (2)), 0xFFFFFFFF)
        -- 0x0003b854 ADD
        S.R13 = BitAnd((S.R13 + S.R17), 0xFFFFFFFF)
        -- 0x0003b858 ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x0003b85c LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b860 SB
        do local a = S.R14 + (-2)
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
        -- 0x0003b864 LW
        S.R11 = S.mem[(S.R3 + (20))] or 0
        -- 0x0003b868 LW
        S.R12 = S.mem[(S.R3 + (40))] or 0
        -- 0x0003b86c ADD
        S.R15 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0003b870 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b874 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0003b878 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b87c SB
        do local a = S.R14 + (-1)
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
        -- 0x0003b880 BNE
        if S.R14 ~= S.R6 then S.pc = 0x3b830 else S.pc = 0x3b884 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b830] = 21

EsoDoom.AotBlocks[0x3b884] = function(S)
        -- 0x0003b884 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b884] = 1

EsoDoom.AotBlocks[0x3b888] = function(S)
        -- 0x0003b888 ADDI
        S.R15 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x0003b88c SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0003b890 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x0003b894 SW
        S.mem[(S.R3 + (104))] = S.R15
        -- 0x0003b898 BGE
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3b8c0 else S.pc = 0x3b89c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b888] = 5

EsoDoom.AotBlocks[0x3b89c] = function(S)
        -- 0x0003b89c LUI
        S.R14 = 0x49d000
        -- 0x0003b8a0 ADD
        S.R13 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0003b8a4 ADDI
        S.R14 = BitAnd((S.R14 + (1796)), 0xFFFFFFFF)
        -- 0x0003b8a8 SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x0003b8ac ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003b8b0 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x0003b8b4 BNE
        if S.R15 ~= S.R13 then S.pc = 0x3b8a8 else S.pc = 0x3b8b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b89c] = 7

EsoDoom.AotBlocks[0x3b8a8] = function(S)
        -- 0x0003b8a8 SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x0003b8ac ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003b8b0 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x0003b8b4 BNE
        if S.R15 ~= S.R13 then S.pc = 0x3b8a8 else S.pc = 0x3b8b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b8a8] = 4

EsoDoom.AotBlocks[0x3b8b8] = function(S)
        -- 0x0003b8b8 ADDI
        S.R15 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x0003b8bc BEQ
        if S.R10 == S.R15 then S.pc = 0x3b90c else S.pc = 0x3b8c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b8b8] = 2

EsoDoom.AotBlocks[0x3b8c0] = function(S)
        -- 0x0003b8c0 ADDI
        S.R15 = BitAnd((S.R0 + (168)), 0xFFFFFFFF)
        -- 0x0003b8c4 SUB
        S.R15 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x0003b8c8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x0003b8cc SW
        S.mem[(S.R3 + (100))] = S.R15
        -- 0x0003b8d0 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3b908 else S.pc = 0x3b8d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b8c0] = 5

EsoDoom.AotBlocks[0x3b8cc] = function(S)
        -- 0x0003b8cc SW
        S.mem[(S.R3 + (100))] = S.R15
        -- 0x0003b8d0 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3b908 else S.pc = 0x3b8d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b8cc] = 2

EsoDoom.AotBlocks[0x3b8d4] = function(S)
        -- 0x0003b8d4 SLLI
        S.R13 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003b8d8 LW
        S.R14 = S.mem[(S.R3 + (752))] or 0
        -- 0x0003b8dc ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0003b8e0 LUI
        S.R15 = 0x49f000
        -- 0x0003b8e4 SLLI
        S.R11 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x0003b8e8 SLLI
        S.R13 = BitAnd((S.R13 * 64), 0xFFFFFFFF)
        -- 0x0003b8ec ADDI
        S.R15 = BitAnd((S.R15 + (-1916)), 0xFFFFFFFF)
        -- 0x0003b8f0 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003b8f4 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0003b8f8 SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x0003b8fc ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003b900 ADDI
        S.R14 = BitAnd((S.R14 + (320)), 0xFFFFFFFF)
        -- 0x0003b904 BNE
        if S.R15 ~= S.R11 then S.pc = 0x3b8f8 else S.pc = 0x3b908 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b8d4] = 13

EsoDoom.AotBlocks[0x3b8f8] = function(S)
        -- 0x0003b8f8 SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x0003b8fc ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003b900 ADDI
        S.R14 = BitAnd((S.R14 + (320)), 0xFFFFFFFF)
        -- 0x0003b904 BNE
        if S.R15 ~= S.R11 then S.pc = 0x3b8f8 else S.pc = 0x3b908 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b8f8] = 4

EsoDoom.AotBlocks[0x3b908] = function(S)
        -- 0x0003b908 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b908] = 1

EsoDoom.AotBlocks[0x3b90c] = function(S)
        -- 0x0003b90c ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003b910 JAL
        S.pc = 0x3b8cc
        return
end
EsoDoom.AotBlockInsnCounts[0x3b90c] = 2

EsoDoom.AotBlocks[0x3b914] = function(S)
        -- 0x0003b914 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0003b918 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x0003b91c LW
        S.R14 = S.mem[(S.R3 + (112))] or 0
        -- 0x0003b920 SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x0003b924 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0003b928 ADDI
        S.R15 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x0003b92c LW
        S.R10 = S.mem[(S.R3 + (96))] or 0
        -- 0x0003b930 BEQ
        if S.R14 == S.R15 then S.pc = 0x3bbdc else S.pc = 0x3b934 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b914] = 8

EsoDoom.AotBlocks[0x3b934] = function(S)
        -- 0x0003b934 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0003b938 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0003b93c SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0003b940 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0003b944 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0003b948 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x0003b94c SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x0003b950 BEQ
        if S.R10 == S.R0 then S.pc = 0x3bbfc else S.pc = 0x3b954 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b934] = 8

EsoDoom.AotBlocks[0x3b954] = function(S)
        -- 0x0003b954 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x0003b958 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0003b95c BEQ
        if S.R14 == S.R15 then S.pc = 0x3bbd0 else S.pc = 0x3b960 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b954] = 3

EsoDoom.AotBlocks[0x3b960] = function(S)
        -- 0x0003b960 LUI
        S.R10 = 0x6a000
        -- 0x0003b964 ADDI
        S.R10 = BitAnd((S.R10 + (-932)), 0xFFFFFFFF)
        -- 0x0003b968 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003b96c JAL
        S.R1 = 0x3b970
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x3b960] = 4

EsoDoom.AotBlocks[0x3b968] = function(S)
        -- 0x0003b968 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003b96c JAL
        S.R1 = 0x3b970
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x3b968] = 2

EsoDoom.AotBlocks[0x3b970] = function(S)
        -- 0x0003b970 LW
        S.R18 = S.mem[(S.R3 + (96))] or 0
        -- 0x0003b974 LUI
        S.R21 = 0x1000
        -- 0x0003b978 LUI
        S.R20 = 0x3000
        -- 0x0003b97c ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003b980 ADDI
        S.R18 = BitAnd((S.R18 + (320)), 0xFFFFFFFF)
        -- 0x0003b984 ADDI
        S.R21 = BitAnd((S.R21 + (-64)), 0xFFFFFFFF)
        -- 0x0003b988 ADDI
        S.R20 = BitAnd((S.R20 + (-1536)), 0xFFFFFFFF)
        -- 0x0003b98c ADDI
        S.R19 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003b990 AND
        S.R9 = EsoDoom.BitAnd(S.R19, S.R21)
        -- 0x0003b994 ADD
        S.R9 = BitAnd((S.R22 + S.R9), 0xFFFFFFFF)
        -- 0x0003b998 ADDI
        S.R8 = BitAnd((S.R18 + (-320)), 0xFFFFFFFF)
        -- 0x0003b99c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003b9a0 ADDI
        S.R12 = BitAnd((S.R0 + (64)), 0xFFFFFFFF)
        -- 0x0003b9a4 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003b9a8 ADDI
        S.R8 = BitAnd((S.R8 + (64)), 0xFFFFFFFF)
        -- 0x0003b9ac JAL
        S.R1 = 0x3b9b0
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x3b970] = 16

EsoDoom.AotBlocks[0x3b990] = function(S)
        -- 0x0003b990 AND
        S.R9 = EsoDoom.BitAnd(S.R19, S.R21)
        -- 0x0003b994 ADD
        S.R9 = BitAnd((S.R22 + S.R9), 0xFFFFFFFF)
        -- 0x0003b998 ADDI
        S.R8 = BitAnd((S.R18 + (-320)), 0xFFFFFFFF)
        -- 0x0003b99c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003b9a0 ADDI
        S.R12 = BitAnd((S.R0 + (64)), 0xFFFFFFFF)
        -- 0x0003b9a4 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003b9a8 ADDI
        S.R8 = BitAnd((S.R8 + (64)), 0xFFFFFFFF)
        -- 0x0003b9ac JAL
        S.R1 = 0x3b9b0
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x3b990] = 8

EsoDoom.AotBlocks[0x3b99c] = function(S)
        -- 0x0003b99c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003b9a0 ADDI
        S.R12 = BitAnd((S.R0 + (64)), 0xFFFFFFFF)
        -- 0x0003b9a4 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003b9a8 ADDI
        S.R8 = BitAnd((S.R8 + (64)), 0xFFFFFFFF)
        -- 0x0003b9ac JAL
        S.R1 = 0x3b9b0
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x3b99c] = 5

EsoDoom.AotBlocks[0x3b9b0] = function(S)
        -- 0x0003b9b0 BNE
        if S.R8 ~= S.R18 then S.pc = 0x3b99c else S.pc = 0x3b9b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b9b0] = 1

EsoDoom.AotBlocks[0x3b9b4] = function(S)
        -- 0x0003b9b4 ADDI
        S.R19 = BitAnd((S.R19 + (64)), 0xFFFFFFFF)
        -- 0x0003b9b8 ADDI
        S.R18 = BitAnd((S.R8 + (320)), 0xFFFFFFFF)
        -- 0x0003b9bc BNE
        if S.R19 ~= S.R20 then S.pc = 0x3b990 else S.pc = 0x3b9c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b9b4] = 3

EsoDoom.AotBlocks[0x3b9c0] = function(S)
        -- 0x0003b9c0 LW
        S.R10 = S.mem[(S.R3 + (96))] or 0
        -- 0x0003b9c4 JAL
        S.R1 = 0x3b9c8
        S.pc = 0x441d4
        return
end
EsoDoom.AotBlockInsnCounts[0x3b9c0] = 2

EsoDoom.AotBlocks[0x3b9c8] = function(S)
        -- 0x0003b9c8 LUI
        S.R10 = 0x6a000
        -- 0x0003b9cc ADDI
        S.R10 = BitAnd((S.R10 + (-920)), 0xFFFFFFFF)
        -- 0x0003b9d0 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003b9d4 JAL
        S.R1 = 0x3b9d8
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x3b9c8] = 4

EsoDoom.AotBlocks[0x3b9d8] = function(S)
        -- 0x0003b9d8 LW
        S.R15 = S.mem[(S.R3 + (112))] or 0
        -- 0x0003b9dc ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003b9e0 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3bc18 else S.pc = 0x3b9e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b9d8] = 3

EsoDoom.AotBlocks[0x3b9e4] = function(S)
        -- 0x0003b9e4 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003b9e8 LW
        S.R11 = S.mem[(S.R3 + (100))] or 0
        -- 0x0003b9ec LW
        S.R10 = S.mem[(S.R3 + (104))] or 0
        -- 0x0003b9f0 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0003b9f4 ADDI
        S.R11 = BitAnd((S.R11 + (-8)), 0xFFFFFFFF)
        -- 0x0003b9f8 ADD
        S.R10 = BitAnd((S.R18 + S.R10), 0xFFFFFFFF)
        -- 0x0003b9fc JAL
        S.R1 = 0x3ba00
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x3b9e4] = 7

EsoDoom.AotBlocks[0x3b9e8] = function(S)
        -- 0x0003b9e8 LW
        S.R11 = S.mem[(S.R3 + (100))] or 0
        -- 0x0003b9ec LW
        S.R10 = S.mem[(S.R3 + (104))] or 0
        -- 0x0003b9f0 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0003b9f4 ADDI
        S.R11 = BitAnd((S.R11 + (-8)), 0xFFFFFFFF)
        -- 0x0003b9f8 ADD
        S.R10 = BitAnd((S.R18 + S.R10), 0xFFFFFFFF)
        -- 0x0003b9fc JAL
        S.R1 = 0x3ba00
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x3b9e8] = 6

EsoDoom.AotBlocks[0x3ba00] = function(S)
        -- 0x0003ba00 LW
        S.R15 = S.mem[(S.R3 + (112))] or 0
        -- 0x0003ba04 ADDI
        S.R18 = BitAnd((S.R18 + (8)), 0xFFFFFFFF)
        -- 0x0003ba08 BLT
        do local a = S.R18; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3b9e8 else S.pc = 0x3ba0c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ba00] = 3

EsoDoom.AotBlocks[0x3ba0c] = function(S)
        -- 0x0003ba0c LUI
        S.R10 = 0x6a000
        -- 0x0003ba10 ADDI
        S.R10 = BitAnd((S.R10 + (-912)), 0xFFFFFFFF)
        -- 0x0003ba14 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003ba18 JAL
        S.R1 = 0x3ba1c
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x3ba0c] = 4

EsoDoom.AotBlocks[0x3ba1c] = function(S)
        -- 0x0003ba1c LW
        S.R15 = S.mem[(S.R3 + (112))] or 0
        -- 0x0003ba20 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003ba24 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3bc1c else S.pc = 0x3ba28 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ba1c] = 3

EsoDoom.AotBlocks[0x3ba28] = function(S)
        -- 0x0003ba28 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003ba2c LW
        S.R15 = S.mem[(S.R3 + (108))] or 0
        -- 0x0003ba30 LW
        S.R11 = S.mem[(S.R3 + (100))] or 0
        -- 0x0003ba34 LW
        S.R10 = S.mem[(S.R3 + (104))] or 0
        -- 0x0003ba38 ADDI
        S.R12 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0003ba3c ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0003ba40 ADD
        S.R10 = BitAnd((S.R18 + S.R10), 0xFFFFFFFF)
        -- 0x0003ba44 JAL
        S.R1 = 0x3ba48
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x3ba28] = 8

EsoDoom.AotBlocks[0x3ba2c] = function(S)
        -- 0x0003ba2c LW
        S.R15 = S.mem[(S.R3 + (108))] or 0
        -- 0x0003ba30 LW
        S.R11 = S.mem[(S.R3 + (100))] or 0
        -- 0x0003ba34 LW
        S.R10 = S.mem[(S.R3 + (104))] or 0
        -- 0x0003ba38 ADDI
        S.R12 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0003ba3c ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0003ba40 ADD
        S.R10 = BitAnd((S.R18 + S.R10), 0xFFFFFFFF)
        -- 0x0003ba44 JAL
        S.R1 = 0x3ba48
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x3ba2c] = 7

EsoDoom.AotBlocks[0x3ba48] = function(S)
        -- 0x0003ba48 LW
        S.R15 = S.mem[(S.R3 + (112))] or 0
        -- 0x0003ba4c ADDI
        S.R18 = BitAnd((S.R18 + (8)), 0xFFFFFFFF)
        -- 0x0003ba50 BLT
        do local a = S.R18; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3ba2c else S.pc = 0x3ba54 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ba48] = 3

EsoDoom.AotBlocks[0x3ba54] = function(S)
        -- 0x0003ba54 LUI
        S.R10 = 0x6a000
        -- 0x0003ba58 ADDI
        S.R10 = BitAnd((S.R10 + (-904)), 0xFFFFFFFF)
        -- 0x0003ba5c ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003ba60 JAL
        S.R1 = 0x3ba64
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x3ba54] = 4

EsoDoom.AotBlocks[0x3ba64] = function(S)
        -- 0x0003ba64 LW
        S.R15 = S.mem[(S.R3 + (108))] or 0
        -- 0x0003ba68 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003ba6c ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003ba70 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3ba98 else S.pc = 0x3ba74 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ba64] = 4

EsoDoom.AotBlocks[0x3ba74] = function(S)
        -- 0x0003ba74 LW
        S.R11 = S.mem[(S.R3 + (100))] or 0
        -- 0x0003ba78 LW
        S.R10 = S.mem[(S.R3 + (104))] or 0
        -- 0x0003ba7c ADDI
        S.R12 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0003ba80 ADD
        S.R11 = BitAnd((S.R18 + S.R11), 0xFFFFFFFF)
        -- 0x0003ba84 ADDI
        S.R10 = BitAnd((S.R10 + (-8)), 0xFFFFFFFF)
        -- 0x0003ba88 JAL
        S.R1 = 0x3ba8c
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x3ba74] = 6

EsoDoom.AotBlocks[0x3ba8c] = function(S)
        -- 0x0003ba8c LW
        S.R15 = S.mem[(S.R3 + (108))] or 0
        -- 0x0003ba90 ADDI
        S.R18 = BitAnd((S.R18 + (8)), 0xFFFFFFFF)
        -- 0x0003ba94 BLT
        do local a = S.R18; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3ba74 else S.pc = 0x3ba98 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ba8c] = 3

EsoDoom.AotBlocks[0x3ba98] = function(S)
        -- 0x0003ba98 LUI
        S.R10 = 0x6a000
        -- 0x0003ba9c ADDI
        S.R10 = BitAnd((S.R10 + (-896)), 0xFFFFFFFF)
        -- 0x0003baa0 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003baa4 JAL
        S.R1 = 0x3baa8
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x3ba98] = 4

EsoDoom.AotBlocks[0x3baa8] = function(S)
        -- 0x0003baa8 LW
        S.R15 = S.mem[(S.R3 + (108))] or 0
        -- 0x0003baac ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003bab0 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003bab4 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3bae0 else S.pc = 0x3bab8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3baa8] = 4

EsoDoom.AotBlocks[0x3bab8] = function(S)
        -- 0x0003bab8 LW
        S.R15 = S.mem[(S.R3 + (112))] or 0
        -- 0x0003babc LW
        S.R11 = S.mem[(S.R3 + (100))] or 0
        -- 0x0003bac0 LW
        S.R10 = S.mem[(S.R3 + (104))] or 0
        -- 0x0003bac4 ADDI
        S.R12 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0003bac8 ADD
        S.R11 = BitAnd((S.R18 + S.R11), 0xFFFFFFFF)
        -- 0x0003bacc ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0003bad0 JAL
        S.R1 = 0x3bad4
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x3bab8] = 7

EsoDoom.AotBlocks[0x3bad4] = function(S)
        -- 0x0003bad4 LW
        S.R15 = S.mem[(S.R3 + (108))] or 0
        -- 0x0003bad8 ADDI
        S.R18 = BitAnd((S.R18 + (8)), 0xFFFFFFFF)
        -- 0x0003badc BLT
        do local a = S.R18; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3bab8 else S.pc = 0x3bae0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bad4] = 3

EsoDoom.AotBlocks[0x3bae0] = function(S)
        -- 0x0003bae0 LW
        S.R18 = S.mem[(S.R3 + (104))] or 0
        -- 0x0003bae4 LW
        S.R20 = S.mem[(S.R3 + (100))] or 0
        -- 0x0003bae8 LUI
        S.R10 = 0x6a000
        -- 0x0003baec ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003baf0 ADDI
        S.R10 = BitAnd((S.R10 + (-888)), 0xFFFFFFFF)
        -- 0x0003baf4 JAL
        S.R1 = 0x3baf8
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x3bae0] = 6

EsoDoom.AotBlocks[0x3baf8] = function(S)
        -- 0x0003baf8 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003bafc ADDI
        S.R11 = BitAnd((S.R20 + (-8)), 0xFFFFFFFF)
        -- 0x0003bb00 ADDI
        S.R10 = BitAnd((S.R18 + (-8)), 0xFFFFFFFF)
        -- 0x0003bb04 JAL
        S.R1 = 0x3bb08
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x3baf8] = 4

EsoDoom.AotBlocks[0x3bb08] = function(S)
        -- 0x0003bb08 LW
        S.R15 = S.mem[(S.R3 + (112))] or 0
        -- 0x0003bb0c LW
        S.R18 = S.mem[(S.R3 + (104))] or 0
        -- 0x0003bb10 LW
        S.R20 = S.mem[(S.R3 + (100))] or 0
        -- 0x0003bb14 LUI
        S.R10 = 0x6a000
        -- 0x0003bb18 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003bb1c ADDI
        S.R10 = BitAnd((S.R10 + (-880)), 0xFFFFFFFF)
        -- 0x0003bb20 ADD
        S.R18 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0003bb24 JAL
        S.R1 = 0x3bb28
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x3bb08] = 8

EsoDoom.AotBlocks[0x3bb28] = function(S)
        -- 0x0003bb28 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003bb2c ADDI
        S.R11 = BitAnd((S.R20 + (-8)), 0xFFFFFFFF)
        -- 0x0003bb30 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0003bb34 JAL
        S.R1 = 0x3bb38
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x3bb28] = 4

EsoDoom.AotBlocks[0x3bb38] = function(S)
        -- 0x0003bb38 LW
        S.R15 = S.mem[(S.R3 + (108))] or 0
        -- 0x0003bb3c LW
        S.R20 = S.mem[(S.R3 + (100))] or 0
        -- 0x0003bb40 LW
        S.R18 = S.mem[(S.R3 + (104))] or 0
        -- 0x0003bb44 LUI
        S.R10 = 0x6a000
        -- 0x0003bb48 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003bb4c ADDI
        S.R10 = BitAnd((S.R10 + (-872)), 0xFFFFFFFF)
        -- 0x0003bb50 ADD
        S.R20 = BitAnd((S.R20 + S.R15), 0xFFFFFFFF)
        -- 0x0003bb54 JAL
        S.R1 = 0x3bb58
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x3bb38] = 8

EsoDoom.AotBlocks[0x3bb58] = function(S)
        -- 0x0003bb58 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003bb5c ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0003bb60 ADDI
        S.R10 = BitAnd((S.R18 + (-8)), 0xFFFFFFFF)
        -- 0x0003bb64 JAL
        S.R1 = 0x3bb68
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x3bb58] = 4

EsoDoom.AotBlocks[0x3bb68] = function(S)
        -- 0x0003bb68 LW
        S.R14 = S.mem[(S.R3 + (112))] or 0
        -- 0x0003bb6c LW
        S.R15 = S.mem[(S.R3 + (108))] or 0
        -- 0x0003bb70 LW
        S.R8 = S.mem[(S.R3 + (104))] or 0
        -- 0x0003bb74 LW
        S.R9 = S.mem[(S.R3 + (100))] or 0
        -- 0x0003bb78 LUI
        S.R10 = 0x6a000
        -- 0x0003bb7c ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003bb80 ADDI
        S.R10 = BitAnd((S.R10 + (-864)), 0xFFFFFFFF)
        -- 0x0003bb84 ADD
        S.R8 = BitAnd((S.R8 + S.R14), 0xFFFFFFFF)
        -- 0x0003bb88 ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x0003bb8c JAL
        S.R1 = 0x3bb90
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x3bb68] = 10

EsoDoom.AotBlocks[0x3bb90] = function(S)
        -- 0x0003bb90 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003bb94 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003bb98 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003bb9c JAL
        S.R1 = 0x3bba0
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x3bb90] = 4

EsoDoom.AotBlocks[0x3bba0] = function(S)
        -- 0x0003bba0 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0003bba4 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0003bba8 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0003bbac LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003bbb0 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003bbb4 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003bbb8 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003bbbc LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003bbc0 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003bbc4 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003bbc8 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0003bbcc JAL
        S.pc = 0x441dc
        return
end
EsoDoom.AotBlockInsnCounts[0x3bba0] = 12

EsoDoom.AotBlocks[0x3bbd0] = function(S)
        -- 0x0003bbd0 LUI
        S.R10 = 0x6a000
        -- 0x0003bbd4 ADDI
        S.R10 = BitAnd((S.R10 + (-940)), 0xFFFFFFFF)
        -- 0x0003bbd8 JAL
        S.pc = 0x3b968
        return
end
EsoDoom.AotBlockInsnCounts[0x3bbd0] = 3

EsoDoom.AotBlocks[0x3bbdc] = function(S)
        -- 0x0003bbdc BEQ
        if S.R10 == S.R0 then S.pc = 0x3bbe8 else S.pc = 0x3bbe0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bbdc] = 1

EsoDoom.AotBlocks[0x3bbe0] = function(S)
        -- 0x0003bbe0 JAL
        S.R1 = 0x3bbe4
        S.pc = 0x4ae44
        return
end
EsoDoom.AotBlockInsnCounts[0x3bbe0] = 1

EsoDoom.AotBlocks[0x3bbe4] = function(S)
        -- 0x0003bbe4 SW
        S.mem[(S.R3 + (96))] = S.R0
        -- 0x0003bbe8 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003bbec LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003bbf0 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003bbf4 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0003bbf8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bbe4] = 6

EsoDoom.AotBlocks[0x3bbe8] = function(S)
        -- 0x0003bbe8 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003bbec LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003bbf0 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003bbf4 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0003bbf8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bbe8] = 5

EsoDoom.AotBlocks[0x3bbfc] = function(S)
        -- 0x0003bbfc LUI
        S.R10 = 0xd000
        -- 0x0003bc00 ADDI
        S.R10 = BitAnd((S.R10 + (512)), 0xFFFFFFFF)
        -- 0x0003bc04 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003bc08 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003bc0c JAL
        S.R1 = 0x3bc10
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x3bbfc] = 5

EsoDoom.AotBlocks[0x3bc10] = function(S)
        -- 0x0003bc10 SW
        S.mem[(S.R3 + (96))] = S.R10
        -- 0x0003bc14 JAL
        S.pc = 0x3b954
        return
end
EsoDoom.AotBlockInsnCounts[0x3bc10] = 2

EsoDoom.AotBlocks[0x3bc18] = function(S)
        -- 0x0003bc18 JAL
        S.pc = 0x3ba0c
        return
end
EsoDoom.AotBlockInsnCounts[0x3bc18] = 1

EsoDoom.AotBlocks[0x3bc1c] = function(S)
        -- 0x0003bc1c JAL
        S.pc = 0x3ba54
        return
end
EsoDoom.AotBlockInsnCounts[0x3bc1c] = 1

EsoDoom.AotBlocks[0x3bc20] = function(S)
        -- 0x0003bc20 LW
        S.R15 = S.mem[(S.R3 + (96))] or 0
        -- 0x0003bc24 BEQ
        if S.R15 == S.R0 then S.pc = 0x3bc3c else S.pc = 0x3bc28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bc20] = 2

EsoDoom.AotBlocks[0x3bc28] = function(S)
        -- 0x0003bc28 LW
        S.R14 = S.mem[(S.R3 + (752))] or 0
        -- 0x0003bc2c ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0003bc30 ADD
        S.R11 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003bc34 ADD
        S.R10 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0003bc38 JAL
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x3bc28] = 5

EsoDoom.AotBlocks[0x3bc3c] = function(S)
        -- 0x0003bc3c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bc3c] = 1

EsoDoom.AotBlocks[0x3bc40] = function(S)
        -- 0x0003bc40 LW
        S.R14 = S.mem[(S.R3 + (112))] or 0
        -- 0x0003bc44 ADDI
        S.R15 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x0003bc48 BEQ
        if S.R14 == S.R15 then S.pc = 0x3bd70 else S.pc = 0x3bc4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bc40] = 3

EsoDoom.AotBlocks[0x3bc4c] = function(S)
        -- 0x0003bc4c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0003bc50 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0003bc54 LW
        S.R13 = S.mem[(S.R3 + (108))] or 0
        -- 0x0003bc58 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0003bc5c SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x0003bc60 ADDI
        S.R14 = BitAnd((S.R0 + (168)), 0xFFFFFFFF)
        -- 0x0003bc64 SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0003bc68 LW
        S.R11 = S.mem[(S.R3 + (96))] or 0
        -- 0x0003bc6c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0003bc70 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0003bc74 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x0003bc78 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x0003bc7c ADD
        S.R8 = BitAnd((S.R8 + S.R14), 0xFFFFFFFF)
        -- 0x0003bc80 ADD
        S.R18 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0003bc84 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0003bc88 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0003bc8c SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x0003bc90 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 1), 0xFFFFFFFF)
        -- 0x0003bc94 SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 1), 0xFFFFFFFF)
        -- 0x0003bc98 BEQ
        if S.R11 == S.R0 then S.pc = 0x3bcec else S.pc = 0x3bc9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bc4c] = 20

EsoDoom.AotBlocks[0x3bc9c] = function(S)
        -- 0x0003bc9c SLLI
        S.R9 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x0003bca0 LW
        S.R10 = S.mem[(S.R3 + (752))] or 0
        -- 0x0003bca4 ADD
        S.R9 = BitAnd((S.R9 + S.R8), 0xFFFFFFFF)
        -- 0x0003bca8 SLLI
        S.R9 = BitAnd((S.R9 * 64), 0xFFFFFFFF)
        -- 0x0003bcac ADD
        S.R12 = BitAnd((S.R9 + S.R18), 0xFFFFFFFF)
        -- 0x0003bcb0 JAL
        S.R1 = 0x3bcb4
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x3bc9c] = 6

EsoDoom.AotBlocks[0x3bcb4] = function(S)
        -- 0x0003bcb4 LW
        S.R13 = S.mem[(S.R3 + (108))] or 0
        -- 0x0003bcb8 LW
        S.R11 = S.mem[(S.R3 + (96))] or 0
        -- 0x0003bcbc ADD
        S.R14 = BitAnd((S.R13 + S.R8), 0xFFFFFFFF)
        -- 0x0003bcc0 SLLI
        S.R15 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0003bcc4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0003bcc8 SLLI
        S.R15 = BitAnd((S.R15 * 64), 0xFFFFFFFF)
        -- 0x0003bccc SUB
        S.R15 = BitAnd((S.R15 - S.R18), 0xFFFFFFFF)
        -- 0x0003bcd0 BEQ
        if S.R11 == S.R0 then S.pc = 0x3bcec else S.pc = 0x3bcd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bcb4] = 8

EsoDoom.AotBlocks[0x3bcd4] = function(S)
        -- 0x0003bcd4 LW
        S.R10 = S.mem[(S.R3 + (752))] or 0
        -- 0x0003bcd8 ADD
        S.R12 = BitAnd((S.R9 + S.R18), 0xFFFFFFFF)
        -- 0x0003bcdc ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0003bce0 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0003bce4 JAL
        S.R1 = 0x3bce8
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x3bcd4] = 5

EsoDoom.AotBlocks[0x3bce8] = function(S)
        -- 0x0003bce8 LW
        S.R13 = S.mem[(S.R3 + (108))] or 0
        -- 0x0003bcec ADDI
        S.R9 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003bcf0 BGE
        do local a = S.R9; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3bd3c else S.pc = 0x3bcf4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bce8] = 3

EsoDoom.AotBlocks[0x3bcec] = function(S)
        -- 0x0003bcec ADDI
        S.R9 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003bcf0 BGE
        do local a = S.R9; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3bd3c else S.pc = 0x3bcf4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bcec] = 2

EsoDoom.AotBlocks[0x3bcf4] = function(S)
        -- 0x0003bcf4 ADDI
        S.R15 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0003bcf8 SLLI
        S.R8 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003bcfc ADD
        S.R8 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x0003bd00 SLLI
        S.R8 = BitAnd((S.R8 * 64), 0xFFFFFFFF)
        -- 0x0003bd04 SUB
        S.R8 = BitAnd((S.R8 - S.R18), 0xFFFFFFFF)
        -- 0x0003bd08 SLLI
        S.R18 = BitAnd((S.R18 * 2), 0xFFFFFFFF)
        -- 0x0003bd0c JAL
        S.pc = 0x3bd2c
        return
end
EsoDoom.AotBlockInsnCounts[0x3bcf4] = 7

EsoDoom.AotBlocks[0x3bd10] = function(S)
        -- 0x0003bd10 LW
        S.R10 = S.mem[(S.R3 + (752))] or 0
        -- 0x0003bd14 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0003bd18 ADD
        S.R10 = BitAnd((S.R10 + S.R8), 0xFFFFFFFF)
        -- 0x0003bd1c JAL
        S.R1 = 0x3bd20
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x3bd10] = 4

EsoDoom.AotBlocks[0x3bd20] = function(S)
        -- 0x0003bd20 LW
        S.R15 = S.mem[(S.R3 + (108))] or 0
        -- 0x0003bd24 ADDI
        S.R8 = BitAnd((S.R8 + (320)), 0xFFFFFFFF)
        -- 0x0003bd28 BGE
        do local a = S.R9; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3bd3c else S.pc = 0x3bd2c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bd20] = 3

EsoDoom.AotBlocks[0x3bd2c] = function(S)
        -- 0x0003bd2c LW
        S.R15 = S.mem[(S.R3 + (96))] or 0
        -- 0x0003bd30 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0003bd34 ADD
        S.R11 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0003bd38 BNE
        if S.R15 ~= S.R0 then S.pc = 0x3bd10 else S.pc = 0x3bd3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bd2c] = 4

EsoDoom.AotBlocks[0x3bd3c] = function(S)
        -- 0x0003bd3c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003bd40 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003bd44 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003bd48 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003bd4c LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003bd50 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003bd54 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003bd58 ADDI
        S.R13 = BitAnd((S.R0 + (168)), 0xFFFFFFFF)
        -- 0x0003bd5c ADDI
        S.R12 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x0003bd60 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003bd64 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003bd68 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0003bd6c JAL
        S.pc = 0x438b4
        return
end
EsoDoom.AotBlockInsnCounts[0x3bd3c] = 13

EsoDoom.AotBlocks[0x3bd70] = function(S)
        -- 0x0003bd70 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bd70] = 1

EsoDoom.AotBlocks[0x3bd74] = function(S)
        -- 0x0003bd74 LW
        S.R14 = S.mem[(S.R12 + (8))] or 0
        -- 0x0003bd78 LW
        S.R15 = S.mem[(S.R12 + (12))] or 0
        -- 0x0003bd7c BNE
        if S.R14 ~= S.R0 then S.pc = 0x3bd90 else S.pc = 0x3bd80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bd74] = 3

EsoDoom.AotBlocks[0x3bd80] = function(S)
        -- 0x0003bd80 LW
        S.R14 = S.mem[(S.R12 + (0))] or 0
        -- 0x0003bd84 BLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3bdcc else S.pc = 0x3bd88 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bd80] = 2

EsoDoom.AotBlocks[0x3bd88] = function(S)
        -- 0x0003bd88 SLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = (a < b) and 1 or 0 end
        -- 0x0003bd8c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bd88] = 2

EsoDoom.AotBlocks[0x3bd90] = function(S)
        -- 0x0003bd90 LW
        S.R13 = S.mem[(S.R12 + (4))] or 0
        -- 0x0003bd94 BNE
        if S.R15 ~= S.R0 then S.pc = 0x3bda4 else S.pc = 0x3bd98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bd90] = 2

EsoDoom.AotBlocks[0x3bd98] = function(S)
        -- 0x0003bd98 BLT
        do local a = S.R13; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3bdd4 else S.pc = 0x3bd9c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bd98] = 1

EsoDoom.AotBlocks[0x3bd9c] = function(S)
        -- 0x0003bd9c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x0003bda0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bd9c] = 2

EsoDoom.AotBlocks[0x3bda4] = function(S)
        -- 0x0003bda4 LW
        S.R16 = S.mem[(S.R12 + (0))] or 0
        -- 0x0003bda8 SUB
        S.R13 = BitAnd((S.R11 - S.R13), 0xFFFFFFFF)
        -- 0x0003bdac XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x0003bdb0 SUB
        S.R11 = BitAnd((S.R10 - S.R16), 0xFFFFFFFF)
        -- 0x0003bdb4 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R11), 0xFFFFFFFF)
        -- 0x0003bdb8 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x0003bdbc BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3bddc else S.pc = 0x3bdc0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bda4] = 7

EsoDoom.AotBlocks[0x3bdc0] = function(S)
        -- 0x0003bdc0 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R11, S.R15), 0xFFFFFFFF)
        -- 0x0003bdc4 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x0003bdc8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bdc0] = 3

EsoDoom.AotBlocks[0x3bdcc] = function(S)
        -- 0x0003bdcc SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x0003bdd0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bdcc] = 2

EsoDoom.AotBlocks[0x3bdd4] = function(S)
        -- 0x0003bdd4 SLT
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = (a < b) and 1 or 0 end
        -- 0x0003bdd8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bdd4] = 2

EsoDoom.AotBlocks[0x3bddc] = function(S)
        -- 0x0003bddc ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0003bde0 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0003bde4 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0003bde8 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0003bdec SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x0003bdf0 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x0003bdf4 JAL
        S.R1 = 0x3bdf8
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3bddc] = 7

EsoDoom.AotBlocks[0x3bdf8] = function(S)
        -- 0x0003bdf8 LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003bdfc ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003be00 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003be04 LH
        do local a = S.R12 + (10); local m = a % 4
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
        -- 0x0003be08 JAL
        S.R1 = 0x3be0c
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3bdf8] = 5

EsoDoom.AotBlocks[0x3be0c] = function(S)
        -- 0x0003be0c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003be10 SLT
        do local a = S.R10; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = (a < b) and 1 or 0 end
        -- 0x0003be14 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003be18 SLTIU
        S.R10 = (S.R10 < 0x1) and 1 or 0
        -- 0x0003be1c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0003be20 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3be0c] = 6

EsoDoom.AotBlocks[0x3be24] = function(S)
        -- 0x0003be24 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x0003be28 LW
        S.R15 = S.mem[(S.R12 + (4))] or 0
        -- 0x0003be2c LW
        S.R14 = S.mem[(S.R13 + (0))] or 0
        -- 0x0003be30 LW
        S.R12 = S.mem[(S.R13 + (4))] or 0
        -- 0x0003be34 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003be38 LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x0003be3c SUB
        S.R16 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x0003be40 SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x0003be44 BNE
        if S.R13 ~= S.R14 then S.pc = 0x3be54 else S.pc = 0x3be48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3be24] = 9

EsoDoom.AotBlocks[0x3be48] = function(S)
        -- 0x0003be48 BLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3be80 else S.pc = 0x3be4c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3be48] = 1

EsoDoom.AotBlocks[0x3be4c] = function(S)
        -- 0x0003be4c SLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = (a < b) and 1 or 0 end
        -- 0x0003be50 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3be4c] = 2

EsoDoom.AotBlocks[0x3be54] = function(S)
        -- 0x0003be54 BNE
        if S.R15 ~= S.R0 then S.pc = 0x3be64 else S.pc = 0x3be58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3be54] = 1

EsoDoom.AotBlocks[0x3be58] = function(S)
        -- 0x0003be58 BLT
        do local a = S.R12; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3be88 else S.pc = 0x3be5c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3be58] = 1

EsoDoom.AotBlocks[0x3be5c] = function(S)
        -- 0x0003be5c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R16, 31), 0xFFFFFFFF)
        -- 0x0003be60 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3be5c] = 2

EsoDoom.AotBlocks[0x3be64] = function(S)
        -- 0x0003be64 SUB
        S.R10 = BitAnd((S.R10 - S.R14), 0xFFFFFFFF)
        -- 0x0003be68 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R16, S.R15), 0xFFFFFFFF)
        -- 0x0003be6c SUB
        S.R12 = BitAnd((S.R11 - S.R12), 0xFFFFFFFF)
        -- 0x0003be70 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R10), 0xFFFFFFFF)
        -- 0x0003be74 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x0003be78 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3be90 else S.pc = 0x3be7c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3be64] = 6

EsoDoom.AotBlocks[0x3be7c] = function(S)
        -- 0x0003be7c XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x0003be80 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x0003be84 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3be7c] = 3

EsoDoom.AotBlocks[0x3be80] = function(S)
        -- 0x0003be80 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x0003be84 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3be80] = 2

EsoDoom.AotBlocks[0x3be88] = function(S)
        -- 0x0003be88 SLT
        do local a = S.R0; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = (a < b) and 1 or 0 end
        -- 0x0003be8c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3be88] = 2

EsoDoom.AotBlocks[0x3be90] = function(S)
        -- 0x0003be90 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0003be94 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003be98 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0003be9c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0003bea0 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0003bea4 SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x0003bea8 SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x0003beac JAL
        S.R1 = 0x3beb0
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3be90] = 8

EsoDoom.AotBlocks[0x3beb0] = function(S)
        -- 0x0003beb0 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003beb4 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003beb8 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003bebc SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R16, 16), 0xFFFFFFFF)
        -- 0x0003bec0 JAL
        S.R1 = 0x3bec4
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3beb0] = 5

EsoDoom.AotBlocks[0x3bec4] = function(S)
        -- 0x0003bec4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003bec8 SLT
        do local a = S.R10; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = (a < b) and 1 or 0 end
        -- 0x0003becc LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003bed0 SLTIU
        S.R10 = (S.R10 < 0x1) and 1 or 0
        -- 0x0003bed4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0003bed8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bec4] = 6

EsoDoom.AotBlocks[0x3bedc] = function(S)
        -- 0x0003bedc LW
        S.R15 = S.mem[(S.R3 + (188))] or 0
        -- 0x0003bee0 LW
        S.R14 = S.mem[(S.R3 + (184))] or 0
        -- 0x0003bee4 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0003bee8 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0003beec SUB
        S.R12 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x0003bef0 SUB
        S.R13 = BitAnd((S.R11 - S.R14), 0xFFFFFFFF)
        -- 0x0003bef4 BNE
        if S.R10 ~= S.R15 then S.pc = 0x3bf38 else S.pc = 0x3bef8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bedc] = 7

EsoDoom.AotBlocks[0x3bef8] = function(S)
        -- 0x0003bef8 BEQ
        if S.R13 == S.R0 then S.pc = 0x3bfb4 else S.pc = 0x3befc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bef8] = 1

EsoDoom.AotBlocks[0x3befc] = function(S)
        -- 0x0003befc BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3bf80 else S.pc = 0x3bf00 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3befc] = 1

EsoDoom.AotBlocks[0x3bf00] = function(S)
        -- 0x0003bf00 ADDI
        S.R11 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0003bf04 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003bf08 JAL
        S.R1 = 0x3bf0c
        S.pc = 0x4387c
        return
end
EsoDoom.AotBlockInsnCounts[0x3bf00] = 3

EsoDoom.AotBlocks[0x3bf0c] = function(S)
        -- 0x0003bf0c LUI
        S.R15 = 0x6c000
        -- 0x0003bf10 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003bf14 ADDI
        S.R15 = BitAnd((S.R15 + (-1296)), 0xFFFFFFFF)
        -- 0x0003bf18 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003bf1c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003bf20 LUI
        S.R10 = 0x40000000
        -- 0x0003bf24 ADDI
        S.R10 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x0003bf28 SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x0003bf2c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003bf30 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003bf34 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bf0c] = 11

EsoDoom.AotBlocks[0x3bf2c] = function(S)
        -- 0x0003bf2c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003bf30 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003bf34 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bf2c] = 3

EsoDoom.AotBlocks[0x3bf38] = function(S)
        -- 0x0003bf38 BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3bfc4 else S.pc = 0x3bf3c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bf38] = 1

EsoDoom.AotBlocks[0x3bf3c] = function(S)
        -- 0x0003bf3c SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0003bf40 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3c060 else S.pc = 0x3bf44 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bf3c] = 2

EsoDoom.AotBlocks[0x3bf44] = function(S)
        -- 0x0003bf44 BGE
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3bff8 else S.pc = 0x3bf48 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bf44] = 1

EsoDoom.AotBlocks[0x3bf48] = function(S)
        -- 0x0003bf48 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003bf4c ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0003bf50 JAL
        S.R1 = 0x3bf54
        S.pc = 0x4387c
        return
end
EsoDoom.AotBlockInsnCounts[0x3bf48] = 3

EsoDoom.AotBlocks[0x3bf54] = function(S)
        -- 0x0003bf54 LUI
        S.R15 = 0x6c000
        -- 0x0003bf58 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003bf5c ADDI
        S.R15 = BitAnd((S.R15 + (-1296)), 0xFFFFFFFF)
        -- 0x0003bf60 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003bf64 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003bf68 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003bf6c LUI
        S.R10 = 0x80000000
        -- 0x0003bf70 ADDI
        S.R10 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x0003bf74 SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x0003bf78 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003bf7c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bf54] = 11

EsoDoom.AotBlocks[0x3bf80] = function(S)
        -- 0x0003bf80 SUB
        S.R10 = BitAnd((S.R14 - S.R11), 0xFFFFFFFF)
        -- 0x0003bf84 BGE
        do local a = S.R10; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c02c else S.pc = 0x3bf88 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bf80] = 2

EsoDoom.AotBlocks[0x3bf88] = function(S)
        -- 0x0003bf88 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003bf8c JAL
        S.R1 = 0x3bf90
        S.pc = 0x4387c
        return
end
EsoDoom.AotBlockInsnCounts[0x3bf88] = 2

EsoDoom.AotBlocks[0x3bf90] = function(S)
        -- 0x0003bf90 LUI
        S.R15 = 0x6c000
        -- 0x0003bf94 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003bf98 ADDI
        S.R15 = BitAnd((S.R15 + (-1296)), 0xFFFFFFFF)
        -- 0x0003bf9c ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003bfa0 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003bfa4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003bfa8 SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x0003bfac ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003bfb0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bf90] = 9

EsoDoom.AotBlocks[0x3bfb4] = function(S)
        -- 0x0003bfb4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003bfb8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003bfbc ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003bfc0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bfb4] = 4

EsoDoom.AotBlocks[0x3bfc4] = function(S)
        -- 0x0003bfc4 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3bf80 else S.pc = 0x3bfc8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bfc4] = 1

EsoDoom.AotBlocks[0x3bfc8] = function(S)
        -- 0x0003bfc8 BGE
        do local a = S.R13; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3bf00 else S.pc = 0x3bfcc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bfc8] = 1

EsoDoom.AotBlocks[0x3bfcc] = function(S)
        -- 0x0003bfcc ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003bfd0 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0003bfd4 JAL
        S.R1 = 0x3bfd8
        S.pc = 0x4387c
        return
end
EsoDoom.AotBlockInsnCounts[0x3bfcc] = 3

EsoDoom.AotBlocks[0x3bfd8] = function(S)
        -- 0x0003bfd8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003bfdc LUI
        S.R15 = 0x6c000
        -- 0x0003bfe0 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003bfe4 ADDI
        S.R15 = BitAnd((S.R15 + (-1296)), 0xFFFFFFFF)
        -- 0x0003bfe8 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003bfec LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003bff0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003bff4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bfd8] = 8

EsoDoom.AotBlocks[0x3bff8] = function(S)
        -- 0x0003bff8 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003bffc ADDI
        S.R11 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0003c000 JAL
        S.R1 = 0x3c004
        S.pc = 0x4387c
        return
end
EsoDoom.AotBlockInsnCounts[0x3bff8] = 3

EsoDoom.AotBlocks[0x3c004] = function(S)
        -- 0x0003c004 LUI
        S.R15 = 0x6c000
        -- 0x0003c008 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003c00c ADDI
        S.R15 = BitAnd((S.R15 + (-1296)), 0xFFFFFFFF)
        -- 0x0003c010 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003c014 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c018 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003c01c LUI
        S.R15 = 0x40000000
        -- 0x0003c020 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0003c024 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003c028 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c004] = 10

EsoDoom.AotBlocks[0x3c02c] = function(S)
        -- 0x0003c02c ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003c030 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003c034 JAL
        S.R1 = 0x3c038
        S.pc = 0x4387c
        return
end
EsoDoom.AotBlockInsnCounts[0x3c02c] = 3

EsoDoom.AotBlocks[0x3c038] = function(S)
        -- 0x0003c038 LUI
        S.R15 = 0x6c000
        -- 0x0003c03c SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003c040 ADDI
        S.R15 = BitAnd((S.R15 + (-1296)), 0xFFFFFFFF)
        -- 0x0003c044 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003c048 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c04c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003c050 LUI
        S.R15 = 0xc0000000
        -- 0x0003c054 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0003c058 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003c05c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c038] = 10

EsoDoom.AotBlocks[0x3c060] = function(S)
        -- 0x0003c060 SUB
        S.R10 = BitAnd((S.R14 - S.R11), 0xFFFFFFFF)
        -- 0x0003c064 BGE
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c090 else S.pc = 0x3c068 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c060] = 2

EsoDoom.AotBlocks[0x3c068] = function(S)
        -- 0x0003c068 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003c06c JAL
        S.R1 = 0x3c070
        S.pc = 0x4387c
        return
end
EsoDoom.AotBlockInsnCounts[0x3c068] = 2

EsoDoom.AotBlocks[0x3c070] = function(S)
        -- 0x0003c070 LUI
        S.R15 = 0x6c000
        -- 0x0003c074 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003c078 ADDI
        S.R15 = BitAnd((S.R15 + (-1296)), 0xFFFFFFFF)
        -- 0x0003c07c ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003c080 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c084 LUI
        S.R15 = 0x80000000
        -- 0x0003c088 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0003c08c JAL
        S.pc = 0x3bf2c
        return
end
EsoDoom.AotBlockInsnCounts[0x3c070] = 8

EsoDoom.AotBlocks[0x3c090] = function(S)
        -- 0x0003c090 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003c094 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003c098 JAL
        S.R1 = 0x3c09c
        S.pc = 0x4387c
        return
end
EsoDoom.AotBlockInsnCounts[0x3c090] = 3

EsoDoom.AotBlocks[0x3c09c] = function(S)
        -- 0x0003c09c LUI
        S.R15 = 0x6c000
        -- 0x0003c0a0 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003c0a4 ADDI
        S.R15 = BitAnd((S.R15 + (-1296)), 0xFFFFFFFF)
        -- 0x0003c0a8 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003c0ac LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c0b0 LUI
        S.R10 = 0xc0000000
        -- 0x0003c0b4 ADDI
        S.R10 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x0003c0b8 SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x0003c0bc JAL
        S.pc = 0x3bf2c
        return
end
EsoDoom.AotBlockInsnCounts[0x3c09c] = 9

EsoDoom.AotBlocks[0x3c0c0] = function(S)
        -- 0x0003c0c0 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0003c0c4 SW
        S.mem[(S.R3 + (188))] = S.R10
        -- 0x0003c0c8 SW
        S.mem[(S.R3 + (184))] = S.R11
        -- 0x0003c0cc SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0003c0d0 SUB
        S.R14 = BitAnd((S.R12 - S.R10), 0xFFFFFFFF)
        -- 0x0003c0d4 SUB
        S.R15 = BitAnd((S.R13 - S.R11), 0xFFFFFFFF)
        -- 0x0003c0d8 BNE
        if S.R12 ~= S.R10 then S.pc = 0x3c11c else S.pc = 0x3c0dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c0c0] = 7

EsoDoom.AotBlocks[0x3c0dc] = function(S)
        -- 0x0003c0dc BEQ
        if S.R15 == S.R0 then S.pc = 0x3c198 else S.pc = 0x3c0e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c0dc] = 1

EsoDoom.AotBlocks[0x3c0e0] = function(S)
        -- 0x0003c0e0 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3c164 else S.pc = 0x3c0e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c0e0] = 1

EsoDoom.AotBlocks[0x3c0e4] = function(S)
        -- 0x0003c0e4 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003c0e8 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0003c0ec JAL
        S.R1 = 0x3c0f0
        S.pc = 0x4387c
        return
end
EsoDoom.AotBlockInsnCounts[0x3c0e4] = 3

EsoDoom.AotBlocks[0x3c0f0] = function(S)
        -- 0x0003c0f0 LUI
        S.R15 = 0x6c000
        -- 0x0003c0f4 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003c0f8 ADDI
        S.R15 = BitAnd((S.R15 + (-1296)), 0xFFFFFFFF)
        -- 0x0003c0fc ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003c100 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c104 LUI
        S.R10 = 0x40000000
        -- 0x0003c108 ADDI
        S.R10 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x0003c10c SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x0003c110 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003c114 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003c118 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c0f0] = 11

EsoDoom.AotBlocks[0x3c110] = function(S)
        -- 0x0003c110 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003c114 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003c118 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c110] = 3

EsoDoom.AotBlocks[0x3c11c] = function(S)
        -- 0x0003c11c BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c1a8 else S.pc = 0x3c120 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c11c] = 1

EsoDoom.AotBlocks[0x3c120] = function(S)
        -- 0x0003c120 SUB
        S.R12 = BitAnd((S.R10 - S.R12), 0xFFFFFFFF)
        -- 0x0003c124 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3c244 else S.pc = 0x3c128 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c120] = 2

EsoDoom.AotBlocks[0x3c128] = function(S)
        -- 0x0003c128 BGE
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c1dc else S.pc = 0x3c12c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c128] = 1

EsoDoom.AotBlocks[0x3c12c] = function(S)
        -- 0x0003c12c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003c130 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003c134 JAL
        S.R1 = 0x3c138
        S.pc = 0x4387c
        return
end
EsoDoom.AotBlockInsnCounts[0x3c12c] = 3

EsoDoom.AotBlocks[0x3c138] = function(S)
        -- 0x0003c138 LUI
        S.R15 = 0x6c000
        -- 0x0003c13c SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003c140 ADDI
        S.R15 = BitAnd((S.R15 + (-1296)), 0xFFFFFFFF)
        -- 0x0003c144 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003c148 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c14c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003c150 LUI
        S.R10 = 0x80000000
        -- 0x0003c154 ADDI
        S.R10 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x0003c158 SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x0003c15c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003c160 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c138] = 11

EsoDoom.AotBlocks[0x3c164] = function(S)
        -- 0x0003c164 SUB
        S.R10 = BitAnd((S.R11 - S.R13), 0xFFFFFFFF)
        -- 0x0003c168 BGE
        do local a = S.R10; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c210 else S.pc = 0x3c16c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c164] = 2

EsoDoom.AotBlocks[0x3c16c] = function(S)
        -- 0x0003c16c ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0003c170 JAL
        S.R1 = 0x3c174
        S.pc = 0x4387c
        return
end
EsoDoom.AotBlockInsnCounts[0x3c16c] = 2

EsoDoom.AotBlocks[0x3c174] = function(S)
        -- 0x0003c174 LUI
        S.R15 = 0x6c000
        -- 0x0003c178 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003c17c ADDI
        S.R15 = BitAnd((S.R15 + (-1296)), 0xFFFFFFFF)
        -- 0x0003c180 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003c184 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c188 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003c18c SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x0003c190 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003c194 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c174] = 9

EsoDoom.AotBlocks[0x3c198] = function(S)
        -- 0x0003c198 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003c19c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003c1a0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003c1a4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c198] = 4

EsoDoom.AotBlocks[0x3c1a8] = function(S)
        -- 0x0003c1a8 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3c164 else S.pc = 0x3c1ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c1a8] = 1

EsoDoom.AotBlocks[0x3c1ac] = function(S)
        -- 0x0003c1ac BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c0e4 else S.pc = 0x3c1b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c1ac] = 1

EsoDoom.AotBlocks[0x3c1b0] = function(S)
        -- 0x0003c1b0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003c1b4 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0003c1b8 JAL
        S.R1 = 0x3c1bc
        S.pc = 0x4387c
        return
end
EsoDoom.AotBlockInsnCounts[0x3c1b0] = 3

EsoDoom.AotBlocks[0x3c1bc] = function(S)
        -- 0x0003c1bc LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003c1c0 LUI
        S.R15 = 0x6c000
        -- 0x0003c1c4 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003c1c8 ADDI
        S.R15 = BitAnd((S.R15 + (-1296)), 0xFFFFFFFF)
        -- 0x0003c1cc ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003c1d0 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c1d4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003c1d8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c1bc] = 8

EsoDoom.AotBlocks[0x3c1dc] = function(S)
        -- 0x0003c1dc ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003c1e0 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003c1e4 JAL
        S.R1 = 0x3c1e8
        S.pc = 0x4387c
        return
end
EsoDoom.AotBlockInsnCounts[0x3c1dc] = 3

EsoDoom.AotBlocks[0x3c1e8] = function(S)
        -- 0x0003c1e8 LUI
        S.R15 = 0x6c000
        -- 0x0003c1ec SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003c1f0 ADDI
        S.R15 = BitAnd((S.R15 + (-1296)), 0xFFFFFFFF)
        -- 0x0003c1f4 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003c1f8 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c1fc LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003c200 LUI
        S.R15 = 0x40000000
        -- 0x0003c204 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0003c208 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003c20c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c1e8] = 10

EsoDoom.AotBlocks[0x3c210] = function(S)
        -- 0x0003c210 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003c214 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0003c218 JAL
        S.R1 = 0x3c21c
        S.pc = 0x4387c
        return
end
EsoDoom.AotBlockInsnCounts[0x3c210] = 3

EsoDoom.AotBlocks[0x3c21c] = function(S)
        -- 0x0003c21c LUI
        S.R15 = 0x6c000
        -- 0x0003c220 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003c224 ADDI
        S.R15 = BitAnd((S.R15 + (-1296)), 0xFFFFFFFF)
        -- 0x0003c228 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003c22c LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c230 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003c234 LUI
        S.R15 = 0xc0000000
        -- 0x0003c238 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0003c23c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003c240 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c21c] = 10

EsoDoom.AotBlocks[0x3c244] = function(S)
        -- 0x0003c244 SUB
        S.R10 = BitAnd((S.R11 - S.R13), 0xFFFFFFFF)
        -- 0x0003c248 BGE
        do local a = S.R10; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c274 else S.pc = 0x3c24c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c244] = 2

EsoDoom.AotBlocks[0x3c24c] = function(S)
        -- 0x0003c24c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003c250 JAL
        S.R1 = 0x3c254
        S.pc = 0x4387c
        return
end
EsoDoom.AotBlockInsnCounts[0x3c24c] = 2

EsoDoom.AotBlocks[0x3c254] = function(S)
        -- 0x0003c254 LUI
        S.R15 = 0x6c000
        -- 0x0003c258 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003c25c ADDI
        S.R15 = BitAnd((S.R15 + (-1296)), 0xFFFFFFFF)
        -- 0x0003c260 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003c264 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c268 LUI
        S.R15 = 0x80000000
        -- 0x0003c26c ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0003c270 JAL
        S.pc = 0x3c110
        return
end
EsoDoom.AotBlockInsnCounts[0x3c254] = 8

EsoDoom.AotBlocks[0x3c274] = function(S)
        -- 0x0003c274 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003c278 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003c27c JAL
        S.R1 = 0x3c280
        S.pc = 0x4387c
        return
end
EsoDoom.AotBlockInsnCounts[0x3c274] = 3

EsoDoom.AotBlocks[0x3c280] = function(S)
        -- 0x0003c280 LUI
        S.R15 = 0x6c000
        -- 0x0003c284 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003c288 ADDI
        S.R15 = BitAnd((S.R15 + (-1296)), 0xFFFFFFFF)
        -- 0x0003c28c ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003c290 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c294 LUI
        S.R10 = 0xc0000000
        -- 0x0003c298 ADDI
        S.R10 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x0003c29c SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x0003c2a0 JAL
        S.pc = 0x3c110
        return
end
EsoDoom.AotBlockInsnCounts[0x3c280] = 9

EsoDoom.AotBlocks[0x3c2a4] = function(S)
        -- 0x0003c2a4 LW
        S.R14 = S.mem[(S.R3 + (188))] or 0
        -- 0x0003c2a8 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0003c2ac SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0003c2b0 SUB
        S.R15 = BitAnd((S.R10 - S.R14), 0xFFFFFFFF)
        -- 0x0003c2b4 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c2bc else S.pc = 0x3c2b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c2a4] = 5

EsoDoom.AotBlocks[0x3c2b8] = function(S)
        -- 0x0003c2b8 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x0003c2bc LW
        S.R12 = S.mem[(S.R3 + (184))] or 0
        -- 0x0003c2c0 ADDI
        S.R13 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003c2c4 SUB
        S.R11 = BitAnd((S.R11 - S.R12), 0xFFFFFFFF)
        -- 0x0003c2c8 BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3c330 else S.pc = 0x3c2cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c2b8] = 5

EsoDoom.AotBlocks[0x3c2bc] = function(S)
        -- 0x0003c2bc LW
        S.R12 = S.mem[(S.R3 + (184))] or 0
        -- 0x0003c2c0 ADDI
        S.R13 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003c2c4 SUB
        S.R11 = BitAnd((S.R11 - S.R12), 0xFFFFFFFF)
        -- 0x0003c2c8 BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3c330 else S.pc = 0x3c2cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c2bc] = 4

EsoDoom.AotBlocks[0x3c2cc] = function(S)
        -- 0x0003c2cc BLT
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3c338 else S.pc = 0x3c2d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c2cc] = 1

EsoDoom.AotBlocks[0x3c2d0] = function(S)
        -- 0x0003c2d0 BEQ
        if S.R14 == S.R10 then S.pc = 0x3c344 else S.pc = 0x3c2d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c2d0] = 1

EsoDoom.AotBlocks[0x3c2d4] = function(S)
        -- 0x0003c2d4 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0003c2d8 ADDI
        S.R11 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0003c2dc SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x0003c2e0 JAL
        S.R1 = 0x3c2e4
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x3c2d4] = 4

EsoDoom.AotBlocks[0x3c2e4] = function(S)
        -- 0x0003c2e4 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003c2e8 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 5), 0xFFFFFFFF)
        -- 0x0003c2ec LUI
        S.R15 = 0x6c000
        -- 0x0003c2f0 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003c2f4 ADDI
        S.R15 = BitAnd((S.R15 + (-1296)), 0xFFFFFFFF)
        -- 0x0003c2f8 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003c2fc LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c300 LUI
        S.R12 = 0x40000000
        -- 0x0003c304 LUI
        S.R14 = 0x6e000
        -- 0x0003c308 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0003c30c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 19), 0xFFFFFFFF)
        -- 0x0003c310 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003c314 ADDI
        S.R14 = BitAnd((S.R14 + (-1292)), 0xFFFFFFFF)
        -- 0x0003c318 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003c31c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003c320 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c324 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0003c328 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0003c32c JAL
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x3c2e4] = 19

EsoDoom.AotBlocks[0x3c2ec] = function(S)
        -- 0x0003c2ec LUI
        S.R15 = 0x6c000
        -- 0x0003c2f0 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003c2f4 ADDI
        S.R15 = BitAnd((S.R15 + (-1296)), 0xFFFFFFFF)
        -- 0x0003c2f8 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003c2fc LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c300 LUI
        S.R12 = 0x40000000
        -- 0x0003c304 LUI
        S.R14 = 0x6e000
        -- 0x0003c308 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0003c30c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 19), 0xFFFFFFFF)
        -- 0x0003c310 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003c314 ADDI
        S.R14 = BitAnd((S.R14 + (-1292)), 0xFFFFFFFF)
        -- 0x0003c318 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003c31c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003c320 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c324 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0003c328 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0003c32c JAL
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x3c2ec] = 17

EsoDoom.AotBlocks[0x3c300] = function(S)
        -- 0x0003c300 LUI
        S.R12 = 0x40000000
        -- 0x0003c304 LUI
        S.R14 = 0x6e000
        -- 0x0003c308 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0003c30c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 19), 0xFFFFFFFF)
        -- 0x0003c310 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003c314 ADDI
        S.R14 = BitAnd((S.R14 + (-1292)), 0xFFFFFFFF)
        -- 0x0003c318 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003c31c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003c320 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c324 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0003c328 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0003c32c JAL
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x3c300] = 12

EsoDoom.AotBlocks[0x3c330] = function(S)
        -- 0x0003c330 SUB
        S.R11 = BitAnd((S.R0 - S.R11), 0xFFFFFFFF)
        -- 0x0003c334 BGE
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c2d0 else S.pc = 0x3c338 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c330] = 2

EsoDoom.AotBlocks[0x3c338] = function(S)
        -- 0x0003c338 ADDI
        S.R13 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0003c33c ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003c340 JAL
        S.pc = 0x3c2d4
        return
end
EsoDoom.AotBlockInsnCounts[0x3c338] = 3

EsoDoom.AotBlocks[0x3c344] = function(S)
        -- 0x0003c344 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003c348 JAL
        S.pc = 0x3c2ec
        return
end
EsoDoom.AotBlockInsnCounts[0x3c344] = 2

EsoDoom.AotBlocks[0x3c34c] = function(S)
        -- 0x0003c34c LW
        S.R15 = S.mem[(S.R3 + (360))] or 0
        -- 0x0003c350 LUI
        S.R14 = 0x40000000
        -- 0x0003c354 LW
        S.R12 = S.mem[(S.R3 + (176))] or 0
        -- 0x0003c358 SUB
        S.R15 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x0003c35c ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003c360 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 19), 0xFFFFFFFF)
        -- 0x0003c364 LUI
        S.R13 = 0x6e000
        -- 0x0003c368 SUB
        S.R14 = BitAnd((S.R14 - S.R12), 0xFFFFFFFF)
        -- 0x0003c36c ADDI
        S.R13 = BitAnd((S.R13 + (-1292)), 0xFFFFFFFF)
        -- 0x0003c370 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003c374 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0003c378 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0003c37c LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c380 LW
        S.R10 = S.mem[(S.R3 + (200))] or 0
        -- 0x0003c384 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 19), 0xFFFFFFFF)
        -- 0x0003c388 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0003c38c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0003c390 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0003c394 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0003c398 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0003c39c SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x0003c3a0 LW
        S.R9 = S.mem[(S.R13 + (0))] or 0
        -- 0x0003c3a4 JAL
        S.R1 = 0x3c3a8
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3c34c] = 23

EsoDoom.AotBlocks[0x3c3a8] = function(S)
        -- 0x0003c3a8 LW
        S.R15 = S.mem[(S.R3 + (160))] or 0
        -- 0x0003c3ac ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003c3b0 LW
        S.R10 = S.mem[(S.R3 + (336))] or 0
        -- 0x0003c3b4 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003c3b8 SLL
        S.R8 = BitAnd((S.R8 * 2^(S.R15 % 0x20)), 0xFFFFFFFF)
        -- 0x0003c3bc JAL
        S.R1 = 0x3c3c0
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3c3a8] = 6

EsoDoom.AotBlocks[0x3c3c0] = function(S)
        -- 0x0003c3c0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x0003c3c4 BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3c3e0 else S.pc = 0x3c3c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c3c0] = 2

EsoDoom.AotBlocks[0x3c3c8] = function(S)
        -- 0x0003c3c8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003c3cc LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003c3d0 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003c3d4 LUI
        S.R10 = 0x400000
        -- 0x0003c3d8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003c3dc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c3c8] = 6

EsoDoom.AotBlocks[0x3c3e0] = function(S)
        -- 0x0003c3e0 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003c3e4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003c3e8 JAL
        S.R1 = 0x3c3ec
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x3c3e0] = 3

EsoDoom.AotBlocks[0x3c3ec] = function(S)
        -- 0x0003c3ec ADDI
        S.R15 = BitAnd((S.R0 + (256)), 0xFFFFFFFF)
        -- 0x0003c3f0 BGE
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c3f8 else S.pc = 0x3c3f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c3ec] = 2

EsoDoom.AotBlocks[0x3c3f4] = function(S)
        -- 0x0003c3f4 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003c3f8 LUI
        S.R15 = 0x400000
        -- 0x0003c3fc BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3c3c8 else S.pc = 0x3c400 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c3f4] = 3

EsoDoom.AotBlocks[0x3c3f8] = function(S)
        -- 0x0003c3f8 LUI
        S.R15 = 0x400000
        -- 0x0003c3fc BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3c3c8 else S.pc = 0x3c400 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c3f8] = 2

EsoDoom.AotBlocks[0x3c400] = function(S)
        -- 0x0003c400 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003c404 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003c408 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003c40c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003c410 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c400] = 5

EsoDoom.AotBlocks[0x3c414] = function(S)
        -- 0x0003c414 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x0003c418 SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x0003c41c LUI
        S.R18 = 0x78000
        -- 0x0003c420 ADDI
        S.R18 = BitAnd((S.R18 + (-1292)), 0xFFFFFFFF)
        -- 0x0003c424 LUI
        S.R15 = 0x3000
        -- 0x0003c428 ADD
        S.R15 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0003c42c SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x0003c430 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c434 LW
        S.R10 = S.mem[(S.R3 + (208))] or 0
        -- 0x0003c438 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x0003c43c SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x0003c440 SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x0003c444 SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x0003c448 SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x0003c44c SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x0003c450 SW
        S.mem[(S.R2 + (40))] = S.R24
        -- 0x0003c454 SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x0003c458 SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x0003c45c SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x0003c460 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x0003c464 JAL
        S.R1 = 0x3c468
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x3c414] = 21

EsoDoom.AotBlocks[0x3c468] = function(S)
        -- 0x0003c468 LUI
        S.R15 = 0x4a2000
        -- 0x0003c46c ADDI
        S.R19 = BitAnd((S.R15 + (1864)), 0xFFFFFFFF)
        -- 0x0003c470 LUI
        S.R25 = 0x4000
        -- 0x0003c474 LUI
        S.R23 = 0x10000
        -- 0x0003c478 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003c47c SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0003c480 ADD
        S.R25 = BitAnd((S.R18 + S.R25), 0xFFFFFFFF)
        -- 0x0003c484 ADDI
        S.R9 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0003c488 ADDI
        S.R8 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0003c48c ADDI
        S.R23 = BitAnd((S.R23 + (-1)), 0xFFFFFFFF)
        -- 0x0003c490 LUI
        S.R26 = 0x20000
        -- 0x0003c494 LUI
        S.R27 = 0xfffe0000
        -- 0x0003c498 ADDI
        S.R24 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003c49c JAL
        S.pc = 0x3c4bc
        return
end
EsoDoom.AotBlockInsnCounts[0x3c468] = 14

EsoDoom.AotBlocks[0x3c4a0] = function(S)
        -- 0x0003c4a0 BGE
        do local a = S.R10; local b = S.R27
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c5f4 else S.pc = 0x3c4a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c4a0] = 1

EsoDoom.AotBlocks[0x3c4a4] = function(S)
        -- 0x0003c4a4 LW
        S.R15 = S.mem[(S.R3 + (116))] or 0
        -- 0x0003c4a8 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003c4ac SW
        S.mem[(S.R19 + (0))] = S.R15
        -- 0x0003c4b0 ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x0003c4b4 ADDI
        S.R19 = BitAnd((S.R19 + (4)), 0xFFFFFFFF)
        -- 0x0003c4b8 BEQ
        if S.R9 == S.R25 then S.pc = 0x3c4d8 else S.pc = 0x3c4bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c4a4] = 6

EsoDoom.AotBlocks[0x3c4ac] = function(S)
        -- 0x0003c4ac SW
        S.mem[(S.R19 + (0))] = S.R15
        -- 0x0003c4b0 ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x0003c4b4 ADDI
        S.R19 = BitAnd((S.R19 + (4)), 0xFFFFFFFF)
        -- 0x0003c4b8 BEQ
        if S.R9 == S.R25 then S.pc = 0x3c4d8 else S.pc = 0x3c4bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c4ac] = 4

EsoDoom.AotBlocks[0x3c4bc] = function(S)
        -- 0x0003c4bc LW
        S.R10 = S.mem[(S.R9 + (0))] or 0
        -- 0x0003c4c0 BGE
        do local a = S.R26; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c4a0 else S.pc = 0x3c4c4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c4bc] = 2

EsoDoom.AotBlocks[0x3c4c4] = function(S)
        -- 0x0003c4c4 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003c4c8 SW
        S.mem[(S.R19 + (0))] = S.R15
        -- 0x0003c4cc ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x0003c4d0 ADDI
        S.R19 = BitAnd((S.R19 + (4)), 0xFFFFFFFF)
        -- 0x0003c4d4 BNE
        if S.R9 ~= S.R25 then S.pc = 0x3c4bc else S.pc = 0x3c4d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c4c4] = 5

EsoDoom.AotBlocks[0x3c4d8] = function(S)
        -- 0x0003c4d8 LW
        S.R6 = S.mem[(S.R3 + (116))] or 0
        -- 0x0003c4dc BLT
        do local a = S.R6; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3c62c else S.pc = 0x3c4e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c4d8] = 2

EsoDoom.AotBlocks[0x3c4e0] = function(S)
        -- 0x0003c4e0 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003c4e4 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c4e8 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c638 else S.pc = 0x3c4ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c4e0] = 3

EsoDoom.AotBlocks[0x3c4ec] = function(S)
        -- 0x0003c4ec ADDI
        S.R10 = BitAnd((S.R6 + (1)), 0xFFFFFFFF)
        -- 0x0003c4f0 BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3c624 else S.pc = 0x3c4f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c4ec] = 2

EsoDoom.AotBlocks[0x3c4f4] = function(S)
        -- 0x0003c4f4 LUI
        S.R9 = 0x4a2000
        -- 0x0003c4f8 ADDI
        S.R9 = BitAnd((S.R9 + (580)), 0xFFFFFFFF)
        -- 0x0003c4fc ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003c500 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003c504 LUI
        S.R17 = 0x4a2000
        -- 0x0003c508 LUI
        S.R16 = 0xc0000000
        -- 0x0003c50c ADDI
        S.R15 = BitAnd((S.R17 + (1868)), 0xFFFFFFFF)
        -- 0x0003c510 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003c514 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c518 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003c51c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0003c520 BLT
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3c514 else S.pc = 0x3c524 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c4f4] = 12

EsoDoom.AotBlocks[0x3c50c] = function(S)
        -- 0x0003c50c ADDI
        S.R15 = BitAnd((S.R17 + (1868)), 0xFFFFFFFF)
        -- 0x0003c510 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003c514 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c518 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003c51c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0003c520 BLT
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3c514 else S.pc = 0x3c524 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c50c] = 6

EsoDoom.AotBlocks[0x3c514] = function(S)
        -- 0x0003c514 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c518 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003c51c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0003c520 BLT
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3c514 else S.pc = 0x3c524 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c514] = 4

EsoDoom.AotBlocks[0x3c524] = function(S)
        -- 0x0003c524 SLLI
        S.R14 = BitAnd((S.R14 * 524288), 0xFFFFFFFF)
        -- 0x0003c528 ADD
        S.R14 = BitAnd((S.R14 + S.R16), 0xFFFFFFFF)
        -- 0x0003c52c SW
        S.mem[(S.R11 + (0))] = S.R14
        -- 0x0003c530 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0003c534 ADDI
        S.R11 = BitAnd((S.R11 + (4)), 0xFFFFFFFF)
        -- 0x0003c538 BLT
        do local a = S.R12; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3c50c else S.pc = 0x3c53c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c524] = 6

EsoDoom.AotBlocks[0x3c53c] = function(S)
        -- 0x0003c53c BLT
        do local a = S.R6; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3c55c else S.pc = 0x3c540 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c53c] = 1

EsoDoom.AotBlocks[0x3c540] = function(S)
        -- 0x0003c540 SLLI
        S.R15 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003c544 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x0003c548 LUI
        S.R14 = 0xc0000000
        -- 0x0003c54c SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x0003c550 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0003c554 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003c558 BGE
        do local a = S.R6; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c54c else S.pc = 0x3c55c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c540] = 7

EsoDoom.AotBlocks[0x3c54c] = function(S)
        -- 0x0003c54c SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x0003c550 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0003c554 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003c558 BGE
        do local a = S.R6; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c54c else S.pc = 0x3c55c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c54c] = 4

EsoDoom.AotBlocks[0x3c55c] = function(S)
        -- 0x0003c55c LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003c560 LUI
        S.R15 = 0x4000
        -- 0x0003c564 ADDI
        S.R19 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003c568 ADD
        S.R22 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003c56c JAL
        S.pc = 0x3c58c
        return
end
EsoDoom.AotBlockInsnCounts[0x3c55c] = 5

EsoDoom.AotBlocks[0x3c570] = function(S)
        -- 0x0003c570 LW
        S.R14 = S.mem[(S.R3 + (116))] or 0
        -- 0x0003c574 ADDI
        S.R13 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0003c578 BNE
        if S.R15 ~= S.R13 then S.pc = 0x3c580 else S.pc = 0x3c57c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c570] = 3

EsoDoom.AotBlocks[0x3c57c] = function(S)
        -- 0x0003c57c SW
        S.mem[(S.R8 + (0))] = S.R14
        -- 0x0003c580 ADDI
        S.R8 = BitAnd((S.R8 + (4)), 0xFFFFFFFF)
        -- 0x0003c584 ADDI
        S.R18 = BitAnd((S.R18 + (4)), 0xFFFFFFFF)
        -- 0x0003c588 BEQ
        if S.R8 == S.R22 then S.pc = 0x3c5b0 else S.pc = 0x3c58c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c57c] = 4

EsoDoom.AotBlocks[0x3c580] = function(S)
        -- 0x0003c580 ADDI
        S.R8 = BitAnd((S.R8 + (4)), 0xFFFFFFFF)
        -- 0x0003c584 ADDI
        S.R18 = BitAnd((S.R18 + (4)), 0xFFFFFFFF)
        -- 0x0003c588 BEQ
        if S.R8 == S.R22 then S.pc = 0x3c5b0 else S.pc = 0x3c58c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c580] = 3

EsoDoom.AotBlocks[0x3c58c] = function(S)
        -- 0x0003c58c LW
        S.R10 = S.mem[(S.R18 + (0))] or 0
        -- 0x0003c590 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0003c594 JAL
        S.R1 = 0x3c598
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3c58c] = 3

EsoDoom.AotBlocks[0x3c598] = function(S)
        -- 0x0003c598 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x0003c59c BNE
        if S.R15 ~= S.R19 then S.pc = 0x3c570 else S.pc = 0x3c5a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c598] = 2

EsoDoom.AotBlocks[0x3c5a0] = function(S)
        -- 0x0003c5a0 SW
        S.mem[(S.R8 + (0))] = S.R0
        -- 0x0003c5a4 ADDI
        S.R8 = BitAnd((S.R8 + (4)), 0xFFFFFFFF)
        -- 0x0003c5a8 ADDI
        S.R18 = BitAnd((S.R18 + (4)), 0xFFFFFFFF)
        -- 0x0003c5ac BNE
        if S.R8 ~= S.R22 then S.pc = 0x3c58c else S.pc = 0x3c5b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c5a0] = 4

EsoDoom.AotBlocks[0x3c5b0] = function(S)
        -- 0x0003c5b0 LW
        S.R14 = S.mem[(S.R9 + (0))] or 0
        -- 0x0003c5b4 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0003c5b8 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x0003c5bc SW
        S.mem[(S.R3 + (156))] = S.R14
        -- 0x0003c5c0 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x0003c5c4 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x0003c5c8 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x0003c5cc LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x0003c5d0 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x0003c5d4 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x0003c5d8 LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003c5dc LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x0003c5e0 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x0003c5e4 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x0003c5e8 LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003c5ec ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0003c5f0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c5b0] = 17

EsoDoom.AotBlocks[0x3c5f4] = function(S)
        -- 0x0003c5f4 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0003c5f8 JAL
        S.R1 = 0x3c5fc
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3c5f4] = 2

EsoDoom.AotBlocks[0x3c5fc] = function(S)
        -- 0x0003c5fc LW
        S.R14 = S.mem[(S.R3 + (208))] or 0
        -- 0x0003c600 SUB
        S.R14 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x0003c604 ADD
        S.R14 = BitAnd((S.R14 + S.R23), 0xFFFFFFFF)
        -- 0x0003c608 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x0003c60c BLT
        do local a = S.R14; local b = S.R24
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3c4c4 else S.pc = 0x3c610 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c5fc] = 5

EsoDoom.AotBlocks[0x3c610] = function(S)
        -- 0x0003c610 LW
        S.R15 = S.mem[(S.R3 + (116))] or 0
        -- 0x0003c614 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003c618 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c4ac else S.pc = 0x3c61c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c610] = 3

EsoDoom.AotBlocks[0x3c61c] = function(S)
        -- 0x0003c61c ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0003c620 JAL
        S.pc = 0x3c4ac
        return
end
EsoDoom.AotBlockInsnCounts[0x3c61c] = 2

EsoDoom.AotBlocks[0x3c624] = function(S)
        -- 0x0003c624 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003c628 JAL
        S.pc = 0x3c4f4
        return
end
EsoDoom.AotBlockInsnCounts[0x3c624] = 2

EsoDoom.AotBlocks[0x3c62c] = function(S)
        -- 0x0003c62c LUI
        S.R9 = 0x4a2000
        -- 0x0003c630 ADDI
        S.R9 = BitAnd((S.R9 + (580)), 0xFFFFFFFF)
        -- 0x0003c634 JAL
        S.pc = 0x3c55c
        return
end
EsoDoom.AotBlockInsnCounts[0x3c62c] = 3

EsoDoom.AotBlocks[0x3c638] = function(S)
        -- 0x0003c638 LUI
        S.R9 = 0x4a2000
        -- 0x0003c63c ADDI
        S.R9 = BitAnd((S.R9 + (580)), 0xFFFFFFFF)
        -- 0x0003c640 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003c644 JAL
        S.pc = 0x3c540
        return
end
EsoDoom.AotBlockInsnCounts[0x3c638] = 4

EsoDoom.AotBlocks[0x3c648] = function(S)
        -- 0x0003c648 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003c64c SW
        S.mem[(S.R3 + (124))] = S.R10
        -- 0x0003c650 SW
        S.mem[(S.R3 + (120))] = S.R11
        -- 0x0003c654 SW
        S.mem[(S.R3 + (128))] = S.R14
        -- 0x0003c658 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c648] = 5

EsoDoom.AotBlocks[0x3c65c] = function(S)
        -- 0x0003c65c LW
        S.R10 = S.mem[(S.R3 + (124))] or 0
        -- 0x0003c660 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0003c664 SW
        S.mem[(S.R3 + (128))] = S.R0
        -- 0x0003c668 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0003c66c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0003c670 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0003c674 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0003c678 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0003c67c SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x0003c680 SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x0003c684 ADDI
        S.R15 = BitAnd((S.R0 + (11)), 0xFFFFFFFF)
        -- 0x0003c688 BEQ
        if S.R10 == S.R15 then S.pc = 0x3c9f0 else S.pc = 0x3c68c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c65c] = 12

EsoDoom.AotBlocks[0x3c68c] = function(S)
        -- 0x0003c68c ADDI
        S.R15 = BitAnd((S.R0 + (168)), 0xFFFFFFFF)
        -- 0x0003c690 MUL
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0003c694 LUI
        S.R11 = 0x66666000
        -- 0x0003c698 ADDI
        S.R11 = BitAnd((S.R11 + (1639)), 0xFFFFFFFF)
        -- 0x0003c69c SLLI
        S.R10 = BitAnd((S.R10 * 32), 0xFFFFFFFF)
        -- 0x0003c6a0 MULH
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R11 = math.floor(p / 0x100000000) end
        -- 0x0003c6a4 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x0003c6a8 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 2), 0xFFFFFFFF)
        -- 0x0003c6ac SUB
        S.R11 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x0003c6b0 ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0xfffffff8)
        -- 0x0003c6b4 SRAI
        S.R29 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 1), 0xFFFFFFFF)
        -- 0x0003c6b8 SLLI
        S.R28 = BitAnd((S.R11 * 32768), 0xFFFFFFFF)
        -- 0x0003c6bc LW
        S.R13 = S.mem[(S.R3 + (120))] or 0
        -- 0x0003c6c0 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x0003c6c4 SRA
        S.R30 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, S.R13 % 0x20), 0xFFFFFFFF)
        -- 0x0003c6c8 ADD
        S.R15 = BitAnd((S.R15 + S.R30), 0xFFFFFFFF)
        -- 0x0003c6cc SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x0003c6d0 SW
        S.mem[(S.R3 + (108))] = S.R11
        -- 0x0003c6d4 SW
        S.mem[(S.R3 + (112))] = S.R10
        -- 0x0003c6d8 SLLI
        S.R6 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0003c6dc BEQ
        if S.R13 == S.R0 then S.pc = 0x3c9cc else S.pc = 0x3c6e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c68c] = 21

EsoDoom.AotBlocks[0x3c6bc] = function(S)
        -- 0x0003c6bc LW
        S.R13 = S.mem[(S.R3 + (120))] or 0
        -- 0x0003c6c0 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x0003c6c4 SRA
        S.R30 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, S.R13 % 0x20), 0xFFFFFFFF)
        -- 0x0003c6c8 ADD
        S.R15 = BitAnd((S.R15 + S.R30), 0xFFFFFFFF)
        -- 0x0003c6cc SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x0003c6d0 SW
        S.mem[(S.R3 + (108))] = S.R11
        -- 0x0003c6d4 SW
        S.mem[(S.R3 + (112))] = S.R10
        -- 0x0003c6d8 SLLI
        S.R6 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0003c6dc BEQ
        if S.R13 == S.R0 then S.pc = 0x3c9cc else S.pc = 0x3c6e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c6bc] = 9

EsoDoom.AotBlocks[0x3c6c4] = function(S)
        -- 0x0003c6c4 SRA
        S.R30 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, S.R13 % 0x20), 0xFFFFFFFF)
        -- 0x0003c6c8 ADD
        S.R15 = BitAnd((S.R15 + S.R30), 0xFFFFFFFF)
        -- 0x0003c6cc SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x0003c6d0 SW
        S.mem[(S.R3 + (108))] = S.R11
        -- 0x0003c6d4 SW
        S.mem[(S.R3 + (112))] = S.R10
        -- 0x0003c6d8 SLLI
        S.R6 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0003c6dc BEQ
        if S.R13 == S.R0 then S.pc = 0x3c9cc else S.pc = 0x3c6e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c6c4] = 7

EsoDoom.AotBlocks[0x3c6e0] = function(S)
        -- 0x0003c6e0 LUI
        S.R12 = 0x3b000
        -- 0x0003c6e4 LUI
        S.R17 = 0x3b000
        -- 0x0003c6e8 LUI
        S.R16 = 0x3b000
        -- 0x0003c6ec LUI
        S.R14 = 0x3b000
        -- 0x0003c6f0 ADDI
        S.R12 = BitAnd((S.R12 + (628)), 0xFFFFFFFF)
        -- 0x0003c6f4 ADDI
        S.R17 = BitAnd((S.R17 + (1004)), 0xFFFFFFFF)
        -- 0x0003c6f8 ADDI
        S.R16 = BitAnd((S.R16 + (1428)), 0xFFFFFFFF)
        -- 0x0003c6fc ADDI
        S.R14 = BitAnd((S.R14 + (1940)), 0xFFFFFFFF)
        -- 0x0003c700 SW
        S.mem[(S.R3 + (160))] = S.R13
        -- 0x0003c704 SW
        S.mem[(S.R3 + (212))] = S.R29
        -- 0x0003c708 SW
        S.mem[(S.R3 + (216))] = S.R15
        -- 0x0003c70c SW
        S.mem[(S.R3 + (208))] = S.R6
        -- 0x0003c710 SW
        S.mem[(S.R3 + (204))] = S.R28
        -- 0x0003c714 SW
        S.mem[(S.R3 + (200))] = S.R6
        -- 0x0003c718 SW
        S.mem[(S.R3 + (116))] = S.R30
        -- 0x0003c71c SW
        S.mem[(S.R3 + (136))] = S.R16
        -- 0x0003c720 SW
        S.mem[(S.R3 + (132))] = S.R14
        -- 0x0003c724 SW
        S.mem[(S.R3 + (144))] = S.R12
        -- 0x0003c728 SW
        S.mem[(S.R3 + (148))] = S.R12
        -- 0x0003c72c SW
        S.mem[(S.R3 + (140))] = S.R17
        -- 0x0003c730 JAL
        S.R1 = 0x3c734
        S.pc = 0x3b888
        return
end
EsoDoom.AotBlockInsnCounts[0x3c6e0] = 21

EsoDoom.AotBlocks[0x3c700] = function(S)
        -- 0x0003c700 SW
        S.mem[(S.R3 + (160))] = S.R13
        -- 0x0003c704 SW
        S.mem[(S.R3 + (212))] = S.R29
        -- 0x0003c708 SW
        S.mem[(S.R3 + (216))] = S.R15
        -- 0x0003c70c SW
        S.mem[(S.R3 + (208))] = S.R6
        -- 0x0003c710 SW
        S.mem[(S.R3 + (204))] = S.R28
        -- 0x0003c714 SW
        S.mem[(S.R3 + (200))] = S.R6
        -- 0x0003c718 SW
        S.mem[(S.R3 + (116))] = S.R30
        -- 0x0003c71c SW
        S.mem[(S.R3 + (136))] = S.R16
        -- 0x0003c720 SW
        S.mem[(S.R3 + (132))] = S.R14
        -- 0x0003c724 SW
        S.mem[(S.R3 + (144))] = S.R12
        -- 0x0003c728 SW
        S.mem[(S.R3 + (148))] = S.R12
        -- 0x0003c72c SW
        S.mem[(S.R3 + (140))] = S.R17
        -- 0x0003c730 JAL
        S.R1 = 0x3c734
        S.pc = 0x3b888
        return
end
EsoDoom.AotBlockInsnCounts[0x3c700] = 13

EsoDoom.AotBlocks[0x3c734] = function(S)
        -- 0x0003c734 JAL
        S.R1 = 0x3c738
        S.pc = 0x3c414
        return
end
EsoDoom.AotBlockInsnCounts[0x3c734] = 1

EsoDoom.AotBlocks[0x3c738] = function(S)
        -- 0x0003c738 LW
        S.R11 = S.mem[(S.R3 + (116))] or 0
        -- 0x0003c73c LUI
        S.R14 = 0x1400000
        -- 0x0003c740 LUI
        S.R12 = 0x66666000
        -- 0x0003c744 DIV
        do local a = S.R14; local b = S.R11; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R14 = r end
        -- 0x0003c748 SLLI
        S.R15 = BitAnd((S.R11 * 65536), 0xFFFFFFFF)
        -- 0x0003c74c ADDI
        S.R12 = BitAnd((S.R12 + (1639)), 0xFFFFFFFF)
        -- 0x0003c750 SRAI
        S.R16 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x0003c754 LW
        S.R13 = S.mem[(S.R3 + (108))] or 0
        -- 0x0003c758 MULH
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x0003c75c SW
        S.mem[(S.R3 + (444))] = S.R14
        -- 0x0003c760 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 7), 0xFFFFFFFF)
        -- 0x0003c764 SUB
        S.R15 = BitAnd((S.R15 - S.R16), 0xFFFFFFFF)
        -- 0x0003c768 SW
        S.mem[(S.R3 + (448))] = S.R15
        -- 0x0003c76c BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3ca0c else S.pc = 0x3c770 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c738] = 14

EsoDoom.AotBlocks[0x3c770] = function(S)
        -- 0x0003c770 LUI
        S.R12 = 0x4c9000
        -- 0x0003c774 ADDI
        S.R15 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x0003c778 ADDI
        S.R14 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0003c77c ADDI
        S.R17 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0003c780 ADDI
        S.R12 = BitAnd((S.R12 + (1708)), 0xFFFFFFFF)
        -- 0x0003c784 BGEU
        if S.R14 >= S.R15 then S.pc = 0x3ca14 else S.pc = 0x3c788 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c770] = 6

EsoDoom.AotBlocks[0x3c788] = function(S)
        -- 0x0003c788 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R12, 1), 0xFFFFFFFF)
        -- 0x0003c78c ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x0003c790 BEQ
        if S.R14 == S.R0 then S.pc = 0x3ca04 else S.pc = 0x3c794 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c788] = 3

EsoDoom.AotBlocks[0x3c794] = function(S)
        -- 0x0003c794 SH
        do local a = S.R12 + (0)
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
        -- 0x0003c798 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003c79c SUB
        S.R14 = BitAnd((S.R11 - S.R14), 0xFFFFFFFF)
        -- 0x0003c7a0 SLLI
        S.R10 = BitAnd((S.R17 * 65536), 0xFFFFFFFF)
        -- 0x0003c7a4 SRLI
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R14, 1), 0xFFFFFFFF)
        -- 0x0003c7a8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R12, 0x2)
        -- 0x0003c7ac SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x0003c7b0 SLLI
        S.R16 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x0003c7b4 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0003c7b8 SLLI
        S.R6 = BitAnd((S.R17 * 65536), 0xFFFFFFFF)
        -- 0x0003c7bc ADD
        S.R16 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x0003c7c0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R6), 0xFFFFFFFF)
        -- 0x0003c7c4 SW
        S.mem[(S.R15 + (0))] = S.R10
        -- 0x0003c7c8 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003c7cc BNE
        if S.R16 ~= S.R15 then S.pc = 0x3c7c4 else S.pc = 0x3c7d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c794] = 15

EsoDoom.AotBlocks[0x3c79c] = function(S)
        -- 0x0003c79c SUB
        S.R14 = BitAnd((S.R11 - S.R14), 0xFFFFFFFF)
        -- 0x0003c7a0 SLLI
        S.R10 = BitAnd((S.R17 * 65536), 0xFFFFFFFF)
        -- 0x0003c7a4 SRLI
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R14, 1), 0xFFFFFFFF)
        -- 0x0003c7a8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R12, 0x2)
        -- 0x0003c7ac SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x0003c7b0 SLLI
        S.R16 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x0003c7b4 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0003c7b8 SLLI
        S.R6 = BitAnd((S.R17 * 65536), 0xFFFFFFFF)
        -- 0x0003c7bc ADD
        S.R16 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x0003c7c0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R6), 0xFFFFFFFF)
        -- 0x0003c7c4 SW
        S.mem[(S.R15 + (0))] = S.R10
        -- 0x0003c7c8 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003c7cc BNE
        if S.R16 ~= S.R15 then S.pc = 0x3c7c4 else S.pc = 0x3c7d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c79c] = 13

EsoDoom.AotBlocks[0x3c7c4] = function(S)
        -- 0x0003c7c4 SW
        S.mem[(S.R15 + (0))] = S.R10
        -- 0x0003c7c8 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003c7cc BNE
        if S.R16 ~= S.R15 then S.pc = 0x3c7c4 else S.pc = 0x3c7d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c7c4] = 3

EsoDoom.AotBlocks[0x3c7d0] = function(S)
        -- 0x0003c7d0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x0003c7d4 BEQ
        if S.R15 == S.R0 then S.pc = 0x3c850 else S.pc = 0x3c7d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c7d0] = 2

EsoDoom.AotBlocks[0x3c7d8] = function(S)
        -- 0x0003c7d8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xfffffffe)
        -- 0x0003c7dc ADD
        S.R15 = BitAnd((S.R15 + S.R28), 0xFFFFFFFF)
        -- 0x0003c7e0 SLLI
        S.R14 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003c7e4 ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x0003c7e8 SH
        do local a = S.R14 + (0)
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
        -- 0x0003c7ec ADDI
        S.R14 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003c7f0 BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c850 else S.pc = 0x3c7f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c7d8] = 7

EsoDoom.AotBlocks[0x3c7f4] = function(S)
        -- 0x0003c7f4 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0003c7f8 ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x0003c7fc SH
        do local a = S.R14 + (0)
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
        -- 0x0003c800 ADDI
        S.R14 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x0003c804 BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c850 else S.pc = 0x3c808 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c7f4] = 5

EsoDoom.AotBlocks[0x3c808] = function(S)
        -- 0x0003c808 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0003c80c ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x0003c810 SH
        do local a = S.R14 + (0)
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
        -- 0x0003c814 ADDI
        S.R14 = BitAnd((S.R15 + (3)), 0xFFFFFFFF)
        -- 0x0003c818 BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c850 else S.pc = 0x3c81c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c808] = 5

EsoDoom.AotBlocks[0x3c81c] = function(S)
        -- 0x0003c81c SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0003c820 ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x0003c824 SH
        do local a = S.R14 + (0)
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
        -- 0x0003c828 ADDI
        S.R14 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003c82c BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c850 else S.pc = 0x3c830 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c81c] = 5

EsoDoom.AotBlocks[0x3c830] = function(S)
        -- 0x0003c830 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0003c834 ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x0003c838 SH
        do local a = S.R14 + (0)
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
        -- 0x0003c83c ADDI
        S.R15 = BitAnd((S.R15 + (5)), 0xFFFFFFFF)
        -- 0x0003c840 BGE
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c850 else S.pc = 0x3c844 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c830] = 5

EsoDoom.AotBlocks[0x3c844] = function(S)
        -- 0x0003c844 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003c848 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0003c84c SH
        do local a = S.R12 + (0)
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
        -- 0x0003c850 BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c8bc else S.pc = 0x3c854 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c844] = 4

EsoDoom.AotBlocks[0x3c850] = function(S)
        -- 0x0003c850 BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c8bc else S.pc = 0x3c854 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c850] = 1

EsoDoom.AotBlocks[0x3c854] = function(S)
        -- 0x0003c854 LUI
        S.R21 = 0x4a8000
        -- 0x0003c858 ADDI
        S.R21 = BitAnd((S.R21 + (-1848)), 0xFFFFFFFF)
        -- 0x0003c85c ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003c860 LUI
        S.R19 = 0x8000
        -- 0x0003c864 LW
        S.R14 = S.mem[(S.R3 + (160))] or 0
        -- 0x0003c868 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x0003c86c ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0003c870 SLL
        S.R14 = BitAnd((S.R11 * 2^(S.R14 % 0x20)), 0xFFFFFFFF)
        -- 0x0003c874 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x0003c878 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x0003c87c SUB
        S.R11 = BitAnd((S.R20 - S.R11), 0xFFFFFFFF)
        -- 0x0003c880 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0003c884 SLLI
        S.R11 = BitAnd((S.R11 * 65536), 0xFFFFFFFF)
        -- 0x0003c888 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 1), 0xFFFFFFFF)
        -- 0x0003c88c ADD
        S.R11 = BitAnd((S.R11 + S.R19), 0xFFFFFFFF)
        -- 0x0003c890 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x0003c894 BGE
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c89c else S.pc = 0x3c898 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c854] = 17

EsoDoom.AotBlocks[0x3c864] = function(S)
        -- 0x0003c864 LW
        S.R14 = S.mem[(S.R3 + (160))] or 0
        -- 0x0003c868 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x0003c86c ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0003c870 SLL
        S.R14 = BitAnd((S.R11 * 2^(S.R14 % 0x20)), 0xFFFFFFFF)
        -- 0x0003c874 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x0003c878 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x0003c87c SUB
        S.R11 = BitAnd((S.R20 - S.R11), 0xFFFFFFFF)
        -- 0x0003c880 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0003c884 SLLI
        S.R11 = BitAnd((S.R11 * 65536), 0xFFFFFFFF)
        -- 0x0003c888 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 1), 0xFFFFFFFF)
        -- 0x0003c88c ADD
        S.R11 = BitAnd((S.R11 + S.R19), 0xFFFFFFFF)
        -- 0x0003c890 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x0003c894 BGE
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c89c else S.pc = 0x3c898 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c864] = 13

EsoDoom.AotBlocks[0x3c898] = function(S)
        -- 0x0003c898 SUB
        S.R11 = BitAnd((S.R0 - S.R11), 0xFFFFFFFF)
        -- 0x0003c89c JAL
        S.R1 = 0x3c8a0
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x3c898] = 2

EsoDoom.AotBlocks[0x3c89c] = function(S)
        -- 0x0003c89c JAL
        S.R1 = 0x3c8a0
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x3c89c] = 1

EsoDoom.AotBlocks[0x3c8a0] = function(S)
        -- 0x0003c8a0 LW
        S.R13 = S.mem[(S.R3 + (108))] or 0
        -- 0x0003c8a4 SW
        S.mem[(S.R21 + (0))] = S.R10
        -- 0x0003c8a8 ADDI
        S.R20 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x0003c8ac LW
        S.R11 = S.mem[(S.R3 + (116))] or 0
        -- 0x0003c8b0 ADDI
        S.R21 = BitAnd((S.R21 + (4)), 0xFFFFFFFF)
        -- 0x0003c8b4 BLT
        do local a = S.R20; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3c864 else S.pc = 0x3c8b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c8a0] = 6

EsoDoom.AotBlocks[0x3c8b8] = function(S)
        -- 0x0003c8b8 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c910 else S.pc = 0x3c8bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c8b8] = 1

EsoDoom.AotBlocks[0x3c8bc] = function(S)
        -- 0x0003c8bc LUI
        S.R19 = 0x4a2000
        -- 0x0003c8c0 LUI
        S.R18 = 0x4a7000
        -- 0x0003c8c4 ADDI
        S.R19 = BitAnd((S.R19 + (580)), 0xFFFFFFFF)
        -- 0x0003c8c8 ADDI
        S.R18 = BitAnd((S.R18 + (968)), 0xFFFFFFFF)
        -- 0x0003c8cc ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003c8d0 LW
        S.R15 = S.mem[(S.R19 + (0))] or 0
        -- 0x0003c8d4 LW
        S.R14 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x0003c8d8 LUI
        S.R10 = 0x10000
        -- 0x0003c8dc SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 19), 0xFFFFFFFF)
        -- 0x0003c8e0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003c8e4 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003c8e8 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c8ec BGE
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c8f4 else S.pc = 0x3c8f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c8bc] = 13

EsoDoom.AotBlocks[0x3c8d0] = function(S)
        -- 0x0003c8d0 LW
        S.R15 = S.mem[(S.R19 + (0))] or 0
        -- 0x0003c8d4 LW
        S.R14 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x0003c8d8 LUI
        S.R10 = 0x10000
        -- 0x0003c8dc SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 19), 0xFFFFFFFF)
        -- 0x0003c8e0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003c8e4 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003c8e8 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c8ec BGE
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c8f4 else S.pc = 0x3c8f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c8d0] = 8

EsoDoom.AotBlocks[0x3c8f0] = function(S)
        -- 0x0003c8f0 SUB
        S.R11 = BitAnd((S.R0 - S.R11), 0xFFFFFFFF)
        -- 0x0003c8f4 JAL
        S.R1 = 0x3c8f8
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x3c8f0] = 2

EsoDoom.AotBlocks[0x3c8f4] = function(S)
        -- 0x0003c8f4 JAL
        S.R1 = 0x3c8f8
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x3c8f4] = 1

EsoDoom.AotBlocks[0x3c8f8] = function(S)
        -- 0x0003c8f8 LW
        S.R11 = S.mem[(S.R3 + (116))] or 0
        -- 0x0003c8fc SW
        S.mem[(S.R18 + (0))] = S.R10
        -- 0x0003c900 ADDI
        S.R20 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x0003c904 ADDI
        S.R19 = BitAnd((S.R19 + (4)), 0xFFFFFFFF)
        -- 0x0003c908 ADDI
        S.R18 = BitAnd((S.R18 + (4)), 0xFFFFFFFF)
        -- 0x0003c90c BLT
        do local a = S.R20; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3c8d0 else S.pc = 0x3c910 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c8f8] = 6

EsoDoom.AotBlocks[0x3c910] = function(S)
        -- 0x0003c910 LW
        S.R14 = S.mem[(S.R3 + (160))] or 0
        -- 0x0003c914 LUI
        S.R28 = 0x4a1000
        -- 0x0003c918 ADDI
        S.R28 = BitAnd((S.R28 + (1604)), 0xFFFFFFFF)
        -- 0x0003c91c LW
        S.R6 = S.mem[(S.R3 + (-64))] or 0
        -- 0x0003c920 ADDI
        S.R29 = BitAnd((S.R28 + (2047)), 0xFFFFFFFF)
        -- 0x0003c924 LUI
        S.R16 = 0x4000
        -- 0x0003c928 SLL
        S.R11 = BitAnd((S.R11 * 2^(S.R14 % 0x20)), 0xFFFFFFFF)
        -- 0x0003c92c ADDI
        S.R29 = BitAnd((S.R29 + (1025)), 0xFFFFFFFF)
        -- 0x0003c930 ADDI
        S.R16 = BitAnd((S.R16 + (-1024)), 0xFFFFFFFF)
        -- 0x0003c934 ADDI
        S.R10 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0003c938 ADDI
        S.R17 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x0003c93c ADDI
        S.R13 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0003c940 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003c944 JAL
        S.pc = 0x3c964
        return
end
EsoDoom.AotBlockInsnCounts[0x3c910] = 14

EsoDoom.AotBlocks[0x3c93c] = function(S)
        -- 0x0003c93c ADDI
        S.R13 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0003c940 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003c944 JAL
        S.pc = 0x3c964
        return
end
EsoDoom.AotBlockInsnCounts[0x3c93c] = 3

EsoDoom.AotBlocks[0x3c948] = function(S)
        -- 0x0003c948 ADDI
        S.R15 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x0003c94c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003c950 ADD
        S.R15 = BitAnd((S.R6 + S.R15), 0xFFFFFFFF)
        -- 0x0003c954 SW
        S.mem[(S.R13 + (0))] = S.R15
        -- 0x0003c958 ADDI
        S.R14 = BitAnd((S.R14 + (320)), 0xFFFFFFFF)
        -- 0x0003c95c ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x0003c960 BEQ
        if S.R14 == S.R16 then S.pc = 0x3c99c else S.pc = 0x3c964 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c948] = 7

EsoDoom.AotBlocks[0x3c94c] = function(S)
        -- 0x0003c94c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003c950 ADD
        S.R15 = BitAnd((S.R6 + S.R15), 0xFFFFFFFF)
        -- 0x0003c954 SW
        S.mem[(S.R13 + (0))] = S.R15
        -- 0x0003c958 ADDI
        S.R14 = BitAnd((S.R14 + (320)), 0xFFFFFFFF)
        -- 0x0003c95c ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x0003c960 BEQ
        if S.R14 == S.R16 then S.pc = 0x3c99c else S.pc = 0x3c964 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c94c] = 6

EsoDoom.AotBlocks[0x3c964] = function(S)
        -- 0x0003c964 DIV
        do local a = S.R14; local b = S.R11; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R12 = r end
        -- 0x0003c968 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x0003c96c ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0003c970 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x0003c974 SUB
        S.R15 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x0003c978 BLT
        do local a = S.R17; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3c948 else S.pc = 0x3c97c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c964] = 6

EsoDoom.AotBlocks[0x3c97c] = function(S)
        -- 0x0003c97c BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c94c else S.pc = 0x3c980 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c97c] = 1

EsoDoom.AotBlocks[0x3c980] = function(S)
        -- 0x0003c980 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003c984 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003c988 ADD
        S.R15 = BitAnd((S.R6 + S.R15), 0xFFFFFFFF)
        -- 0x0003c98c SW
        S.mem[(S.R13 + (0))] = S.R15
        -- 0x0003c990 ADDI
        S.R14 = BitAnd((S.R14 + (320)), 0xFFFFFFFF)
        -- 0x0003c994 ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x0003c998 BNE
        if S.R14 ~= S.R16 then S.pc = 0x3c964 else S.pc = 0x3c99c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c980] = 7

EsoDoom.AotBlocks[0x3c99c] = function(S)
        -- 0x0003c99c ADDI
        S.R28 = BitAnd((S.R28 + (192)), 0xFFFFFFFF)
        -- 0x0003c9a0 ADDI
        S.R10 = BitAnd((S.R10 + (-4)), 0xFFFFFFFF)
        -- 0x0003c9a4 BNE
        if S.R28 ~= S.R29 then S.pc = 0x3c93c else S.pc = 0x3c9a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c99c] = 3

EsoDoom.AotBlocks[0x3c9a8] = function(S)
        -- 0x0003c9a8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003c9ac LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003c9b0 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003c9b4 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003c9b8 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003c9bc LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003c9c0 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003c9c4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0003c9c8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c9a8] = 9

EsoDoom.AotBlocks[0x3c9cc] = function(S)
        -- 0x0003c9cc LUI
        S.R12 = 0x3b000
        -- 0x0003c9d0 LUI
        S.R17 = 0x3b000
        -- 0x0003c9d4 LUI
        S.R16 = 0x3b000
        -- 0x0003c9d8 LUI
        S.R14 = 0x3b000
        -- 0x0003c9dc ADDI
        S.R12 = BitAnd((S.R12 + (524)), 0xFFFFFFFF)
        -- 0x0003c9e0 ADDI
        S.R17 = BitAnd((S.R17 + (792)), 0xFFFFFFFF)
        -- 0x0003c9e4 ADDI
        S.R16 = BitAnd((S.R16 + (1272)), 0xFFFFFFFF)
        -- 0x0003c9e8 ADDI
        S.R14 = BitAnd((S.R14 + (1808)), 0xFFFFFFFF)
        -- 0x0003c9ec JAL
        S.pc = 0x3c700
        return
end
EsoDoom.AotBlockInsnCounts[0x3c9cc] = 9

EsoDoom.AotBlocks[0x3c9f0] = function(S)
        -- 0x0003c9f0 LUI
        S.R28 = 0x640000
        -- 0x0003c9f4 ADDI
        S.R29 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x0003c9f8 ADDI
        S.R11 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x0003c9fc ADDI
        S.R10 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x0003ca00 JAL
        S.pc = 0x3c6bc
        return
end
EsoDoom.AotBlockInsnCounts[0x3c9f0] = 5

EsoDoom.AotBlocks[0x3ca04] = function(S)
        -- 0x0003ca04 ADDI
        S.R28 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003ca08 JAL
        S.pc = 0x3c79c
        return
end
EsoDoom.AotBlockInsnCounts[0x3ca04] = 2

EsoDoom.AotBlocks[0x3ca0c] = function(S)
        -- 0x0003ca0c BLT
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3c854 else S.pc = 0x3ca10 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ca0c] = 1

EsoDoom.AotBlocks[0x3ca10] = function(S)
        -- 0x0003ca10 JAL
        S.pc = 0x3c910
        return
end
EsoDoom.AotBlockInsnCounts[0x3ca10] = 1

EsoDoom.AotBlocks[0x3ca14] = function(S)
        -- 0x0003ca14 SH
        do local a = S.R12 + (0)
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
        -- 0x0003ca18 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003ca1c BEQ
        if S.R11 == S.R14 then S.pc = 0x3c850 else S.pc = 0x3ca20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ca14] = 3

EsoDoom.AotBlocks[0x3ca20] = function(S)
        -- 0x0003ca20 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003ca24 JAL
        S.pc = 0x3c7f4
        return
end
EsoDoom.AotBlockInsnCounts[0x3ca20] = 2

EsoDoom.AotBlocks[0x3ca28] = function(S)
        -- 0x0003ca28 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0003ca2c SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0003ca30 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0003ca34 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0003ca38 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0003ca3c SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0003ca40 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x0003ca44 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x0003ca48 SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x0003ca4c SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0003ca50 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x0003ca54 JAL
        S.R1 = 0x3ca58
        S.pc = 0x3abec
        return
end
EsoDoom.AotBlockInsnCounts[0x3ca28] = 12

EsoDoom.AotBlocks[0x3ca58] = function(S)
        -- 0x0003ca58 ADDI
        S.R10 = BitAnd((S.R0 + (46)), 0xFFFFFFFF)
        -- 0x0003ca5c JAL
        S.R1 = 0x3ca60
        S.pc = 0x52f6c
        return
end
EsoDoom.AotBlockInsnCounts[0x3ca58] = 2

EsoDoom.AotBlocks[0x3ca60] = function(S)
        -- 0x0003ca60 ADDI
        S.R10 = BitAnd((S.R0 + (46)), 0xFFFFFFFF)
        -- 0x0003ca64 JAL
        S.R1 = 0x3ca68
        S.pc = 0x52f6c
        return
end
EsoDoom.AotBlockInsnCounts[0x3ca60] = 2

EsoDoom.AotBlocks[0x3ca68] = function(S)
        -- 0x0003ca68 ADDI
        S.R10 = BitAnd((S.R0 + (46)), 0xFFFFFFFF)
        -- 0x0003ca6c JAL
        S.R1 = 0x3ca70
        S.pc = 0x52f6c
        return
end
EsoDoom.AotBlockInsnCounts[0x3ca68] = 2

EsoDoom.AotBlocks[0x3ca70] = function(S)
        -- 0x0003ca70 LW
        S.R13 = S.mem[(S.R3 + (-1404))] or 0
        -- 0x0003ca74 LW
        S.R14 = S.mem[(S.R3 + (-488))] or 0
        -- 0x0003ca78 SW
        S.mem[(S.R3 + (124))] = S.R13
        -- 0x0003ca7c SW
        S.mem[(S.R3 + (120))] = S.R14
        -- 0x0003ca80 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003ca84 SW
        S.mem[(S.R3 + (128))] = S.R14
        -- 0x0003ca88 JAL
        S.R1 = 0x3ca8c
        S.pc = 0x3cddc
        return
end
EsoDoom.AotBlockInsnCounts[0x3ca70] = 7

EsoDoom.AotBlocks[0x3ca8c] = function(S)
        -- 0x0003ca8c ADDI
        S.R10 = BitAnd((S.R0 + (46)), 0xFFFFFFFF)
        -- 0x0003ca90 LUI
        S.R9 = 0x49f000
        -- 0x0003ca94 JAL
        S.R1 = 0x3ca98
        S.pc = 0x52f6c
        return
end
EsoDoom.AotBlockInsnCounts[0x3ca8c] = 3

EsoDoom.AotBlocks[0x3ca98] = function(S)
        -- 0x0003ca98 ADDI
        S.R9 = BitAnd((S.R9 + (1412)), 0xFFFFFFFF)
        -- 0x0003ca9c ADDI
        S.R23 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0003caa0 ADDI
        S.R20 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x0003caa4 LUI
        S.R19 = 0x100000
        -- 0x0003caa8 LUI
        S.R18 = 0x8100000
        -- 0x0003caac ADDI
        S.R21 = BitAnd((S.R0 + (-4)), 0xFFFFFFFF)
        -- 0x0003cab0 ADDI
        S.R22 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003cab4 LUI
        S.R8 = 0x100000
        -- 0x0003cab8 JAL
        S.pc = 0x3cadc
        return
end
EsoDoom.AotBlockInsnCounts[0x3ca98] = 9

EsoDoom.AotBlocks[0x3cab0] = function(S)
        -- 0x0003cab0 ADDI
        S.R22 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003cab4 LUI
        S.R8 = 0x100000
        -- 0x0003cab8 JAL
        S.pc = 0x3cadc
        return
end
EsoDoom.AotBlockInsnCounts[0x3cab0] = 3

EsoDoom.AotBlocks[0x3cabc] = function(S)
        -- 0x0003cabc ADDI
        S.R15 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x0003cac0 LW
        S.R14 = S.mem[(S.R3 + (-64))] or 0
        -- 0x0003cac4 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003cac8 ADD
        S.R8 = BitAnd((S.R8 + S.R19), 0xFFFFFFFF)
        -- 0x0003cacc ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003cad0 SW
        S.mem[(S.R22 + (0))] = S.R15
        -- 0x0003cad4 ADDI
        S.R22 = BitAnd((S.R22 + (4)), 0xFFFFFFFF)
        -- 0x0003cad8 BEQ
        if S.R8 == S.R18 then S.pc = 0x3cb24 else S.pc = 0x3cadc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3cabc] = 8

EsoDoom.AotBlocks[0x3cac0] = function(S)
        -- 0x0003cac0 LW
        S.R14 = S.mem[(S.R3 + (-64))] or 0
        -- 0x0003cac4 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003cac8 ADD
        S.R8 = BitAnd((S.R8 + S.R19), 0xFFFFFFFF)
        -- 0x0003cacc ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003cad0 SW
        S.mem[(S.R22 + (0))] = S.R15
        -- 0x0003cad4 ADDI
        S.R22 = BitAnd((S.R22 + (4)), 0xFFFFFFFF)
        -- 0x0003cad8 BEQ
        if S.R8 == S.R18 then S.pc = 0x3cb24 else S.pc = 0x3cadc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3cac0] = 7

EsoDoom.AotBlocks[0x3cadc] = function(S)
        -- 0x0003cadc ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003cae0 LUI
        S.R10 = 0xa00000
        -- 0x0003cae4 JAL
        S.R1 = 0x3cae8
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x3cadc] = 3

EsoDoom.AotBlocks[0x3cae8] = function(S)
        -- 0x0003cae8 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 12), 0xFFFFFFFF)
        -- 0x0003caec SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x0003caf0 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0003caf4 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x0003caf8 SUB
        S.R15 = BitAnd((S.R23 - S.R15), 0xFFFFFFFF)
        -- 0x0003cafc BLT
        do local a = S.R20; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3cabc else S.pc = 0x3cb00 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3cae8] = 6

EsoDoom.AotBlocks[0x3cb00] = function(S)
        -- 0x0003cb00 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3cac0 else S.pc = 0x3cb04 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3cb00] = 1

EsoDoom.AotBlocks[0x3cb04] = function(S)
        -- 0x0003cb04 LW
        S.R14 = S.mem[(S.R3 + (-64))] or 0
        -- 0x0003cb08 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003cb0c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003cb10 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003cb14 SW
        S.mem[(S.R22 + (0))] = S.R15
        -- 0x0003cb18 ADD
        S.R8 = BitAnd((S.R8 + S.R19), 0xFFFFFFFF)
        -- 0x0003cb1c ADDI
        S.R22 = BitAnd((S.R22 + (4)), 0xFFFFFFFF)
        -- 0x0003cb20 BNE
        if S.R8 ~= S.R18 then S.pc = 0x3cadc else S.pc = 0x3cb24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3cb04] = 8

EsoDoom.AotBlocks[0x3cb24] = function(S)
        -- 0x0003cb24 ADDI
        S.R23 = BitAnd((S.R23 + (-4)), 0xFFFFFFFF)
        -- 0x0003cb28 ADDI
        S.R9 = BitAnd((S.R9 + (512)), 0xFFFFFFFF)
        -- 0x0003cb2c BNE
        if S.R23 ~= S.R21 then S.pc = 0x3cab0 else S.pc = 0x3cb30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3cb24] = 3

EsoDoom.AotBlocks[0x3cb30] = function(S)
        -- 0x0003cb30 ADDI
        S.R10 = BitAnd((S.R0 + (46)), 0xFFFFFFFF)
        -- 0x0003cb34 JAL
        S.R1 = 0x3cb38
        S.pc = 0x52f6c
        return
end
EsoDoom.AotBlockInsnCounts[0x3cb30] = 2

EsoDoom.AotBlocks[0x3cb38] = function(S)
        -- 0x0003cb38 JAL
        S.R1 = 0x3cb3c
        S.pc = 0x3e57c
        return
end
EsoDoom.AotBlockInsnCounts[0x3cb38] = 1

EsoDoom.AotBlocks[0x3cb3c] = function(S)
        -- 0x0003cb3c JAL
        S.R1 = 0x3cb40
        S.pc = 0x3b664
        return
end
EsoDoom.AotBlockInsnCounts[0x3cb3c] = 1

EsoDoom.AotBlocks[0x3cb40] = function(S)
        -- 0x0003cb40 ADDI
        S.R10 = BitAnd((S.R0 + (46)), 0xFFFFFFFF)
        -- 0x0003cb44 JAL
        S.R1 = 0x3cb48
        S.pc = 0x52f6c
        return
end
EsoDoom.AotBlockInsnCounts[0x3cb40] = 2

EsoDoom.AotBlocks[0x3cb48] = function(S)
        -- 0x0003cb48 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003cb4c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0003cb50 SW
        S.mem[(S.R3 + (196))] = S.R0
        -- 0x0003cb54 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0003cb58 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0003cb5c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003cb60 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003cb64 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003cb68 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003cb6c LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003cb70 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003cb74 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0003cb78 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3cb48] = 13

EsoDoom.AotBlocks[0x3cb7c] = function(S)
        -- 0x0003cb7c LW
        S.R15 = S.mem[(S.R3 + (-204))] or 0
        -- 0x0003cb80 BEQ
        if S.R15 == S.R0 then S.pc = 0x3ccac else S.pc = 0x3cb84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3cb7c] = 2

EsoDoom.AotBlocks[0x3cb84] = function(S)
        -- 0x0003cb84 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0003cb88 SLLI
        S.R14 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0003cb8c BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3ccb4 else S.pc = 0x3cb90 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3cb84] = 3

EsoDoom.AotBlocks[0x3cb90] = function(S)
        -- 0x0003cb90 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0003cb94 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0003cb98 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0003cb9c ADDI
        S.R6 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0003cba0 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003cba4 ADDI
        S.R16 = BitAnd((S.R0 + (52)), 0xFFFFFFFF)
        -- 0x0003cba8 JAL
        S.pc = 0x3cbd0
        return
end
EsoDoom.AotBlockInsnCounts[0x3cb90] = 7

EsoDoom.AotBlocks[0x3cbac] = function(S)
        -- 0x0003cbac LW
        S.R14 = S.mem[(S.R8 + (0))] or 0
        -- 0x0003cbb0 BLT
        do local a = S.R14; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3cc58 else S.pc = 0x3cbb4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3cbac] = 2

EsoDoom.AotBlocks[0x3cbb4] = function(S)
        -- 0x0003cbb4 SLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = (a < b) and 1 or 0 end
        -- 0x0003cbb8 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003cbbc ADD
        S.R8 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x0003cbc0 LHU
        do local a = S.R8 + (48); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x0003cbc4 SLLI
        S.R14 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0003cbc8 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x0003cbcc BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3cc10 else S.pc = 0x3cbd0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3cbb4] = 7

EsoDoom.AotBlocks[0x3cbb8] = function(S)
        -- 0x0003cbb8 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003cbbc ADD
        S.R8 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x0003cbc0 LHU
        do local a = S.R8 + (48); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x0003cbc4 SLLI
        S.R14 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0003cbc8 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x0003cbcc BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3cc10 else S.pc = 0x3cbd0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3cbb8] = 6

EsoDoom.AotBlocks[0x3cbd0] = function(S)
        -- 0x0003cbd0 MUL
        do local a = S.R15; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0003cbd4 LW
        S.R8 = S.mem[(S.R3 + (-208))] or 0
        -- 0x0003cbd8 ADD
        S.R8 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x0003cbdc LW
        S.R14 = S.mem[(S.R8 + (8))] or 0
        -- 0x0003cbe0 LW
        S.R15 = S.mem[(S.R8 + (12))] or 0
        -- 0x0003cbe4 BEQ
        if S.R14 == S.R0 then S.pc = 0x3cbac else S.pc = 0x3cbe8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3cbd0] = 6

EsoDoom.AotBlocks[0x3cbe8] = function(S)
        -- 0x0003cbe8 LW
        S.R13 = S.mem[(S.R8 + (4))] or 0
        -- 0x0003cbec BNE
        if S.R15 ~= S.R0 then S.pc = 0x3cc38 else S.pc = 0x3cbf0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3cbe8] = 2

EsoDoom.AotBlocks[0x3cbf0] = function(S)
        -- 0x0003cbf0 BLT
        do local a = S.R13; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3cc60 else S.pc = 0x3cbf4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3cbf0] = 1

EsoDoom.AotBlocks[0x3cbf4] = function(S)
        -- 0x0003cbf4 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x0003cbf8 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003cbfc ADD
        S.R8 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x0003cc00 LHU
        do local a = S.R8 + (48); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x0003cc04 SLLI
        S.R14 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0003cc08 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x0003cc0c BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3cbd0 else S.pc = 0x3cc10 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3cbf4] = 7

EsoDoom.AotBlocks[0x3cc10] = function(S)
        -- 0x0003cc10 LUI
        S.R14 = 0xffff8000
        -- 0x0003cc14 LW
        S.R10 = S.mem[(S.R3 + (-200))] or 0
        -- 0x0003cc18 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003cc1c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003cc20 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0003cc24 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x0003cc28 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0003cc2c ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0003cc30 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0003cc34 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3cc10] = 10

EsoDoom.AotBlocks[0x3cc38] = function(S)
        -- 0x0003cc38 LW
        S.R11 = S.mem[(S.R8 + (0))] or 0
        -- 0x0003cc3c SUB
        S.R13 = BitAnd((S.R6 - S.R13), 0xFFFFFFFF)
        -- 0x0003cc40 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x0003cc44 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x0003cc48 SUB
        S.R11 = BitAnd((S.R12 - S.R11), 0xFFFFFFFF)
        -- 0x0003cc4c XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R11), 0xFFFFFFFF)
        -- 0x0003cc50 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3cc68 else S.pc = 0x3cc54 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3cc38] = 7

EsoDoom.AotBlocks[0x3cc54] = function(S)
        -- 0x0003cc54 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R11, S.R15), 0xFFFFFFFF)
        -- 0x0003cc58 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x0003cc5c JAL
        S.pc = 0x3cbb8
        return
end
EsoDoom.AotBlockInsnCounts[0x3cc54] = 3

EsoDoom.AotBlocks[0x3cc58] = function(S)
        -- 0x0003cc58 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x0003cc5c JAL
        S.pc = 0x3cbb8
        return
end
EsoDoom.AotBlockInsnCounts[0x3cc58] = 2

EsoDoom.AotBlocks[0x3cc60] = function(S)
        -- 0x0003cc60 SLT
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = (a < b) and 1 or 0 end
        -- 0x0003cc64 JAL
        S.pc = 0x3cbb8
        return
end
EsoDoom.AotBlockInsnCounts[0x3cc60] = 2

EsoDoom.AotBlocks[0x3cc68] = function(S)
        -- 0x0003cc68 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0003cc6c SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0003cc70 SW
        S.mem[(S.R2 + (12))] = S.R6
        -- 0x0003cc74 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x0003cc78 SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x0003cc7c JAL
        S.R1 = 0x3cc80
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3cc68] = 6

EsoDoom.AotBlocks[0x3cc80] = function(S)
        -- 0x0003cc80 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003cc84 LH
        do local a = S.R8 + (10); local m = a % 4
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
        -- 0x0003cc88 LW
        S.R10 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003cc8c JAL
        S.R1 = 0x3cc90
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3cc80] = 4

EsoDoom.AotBlocks[0x3cc90] = function(S)
        -- 0x0003cc90 SLT
        do local a = S.R10; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = (a < b) and 1 or 0 end
        -- 0x0003cc94 LW
        S.R6 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003cc98 LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003cc9c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003cca0 SLTIU
        S.R15 = (S.R15 < 0x1) and 1 or 0
        -- 0x0003cca4 ADDI
        S.R16 = BitAnd((S.R0 + (52)), 0xFFFFFFFF)
        -- 0x0003cca8 JAL
        S.pc = 0x3cbb8
        return
end
EsoDoom.AotBlockInsnCounts[0x3cc90] = 7

EsoDoom.AotBlocks[0x3ccac] = function(S)
        -- 0x0003ccac LW
        S.R10 = S.mem[(S.R3 + (-200))] or 0
        -- 0x0003ccb0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ccac] = 2

EsoDoom.AotBlocks[0x3ccb4] = function(S)
        -- 0x0003ccb4 LUI
        S.R14 = 0xffff8000
        -- 0x0003ccb8 LW
        S.R10 = S.mem[(S.R3 + (-200))] or 0
        -- 0x0003ccbc ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0003ccc0 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x0003ccc4 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0003ccc8 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0003cccc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ccb4] = 7

EsoDoom.AotBlocks[0x3ccd0] = function(S)
        -- 0x0003ccd0 LW
        S.R12 = S.mem[(S.R10 + (0))] or 0
        -- 0x0003ccd4 LW
        S.R14 = S.mem[(S.R3 + (224))] or 0
        -- 0x0003ccd8 LW
        S.R13 = S.mem[(S.R12 + (32))] or 0
        -- 0x0003ccdc LUI
        S.R15 = 0x6e000
        -- 0x0003cce0 ADDI
        S.R15 = BitAnd((S.R15 + (-1292)), 0xFFFFFFFF)
        -- 0x0003cce4 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0003cce8 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R13, 19), 0xFFFFFFFF)
        -- 0x0003ccec SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0003ccf0 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0003ccf4 LW
        S.R31 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003ccf8 LW
        S.R29 = S.mem[(S.R12 + (12))] or 0
        -- 0x0003ccfc LW
        S.R15 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x0003cd00 LW
        S.R6 = S.mem[(S.R12 + (16))] or 0
        -- 0x0003cd04 LW
        S.R16 = S.mem[(S.R10 + (240))] or 0
        -- 0x0003cd08 LW
        S.R12 = S.mem[(S.R10 + (24))] or 0
        -- 0x0003cd0c SW
        S.mem[(S.R3 + (176))] = S.R13
        -- 0x0003cd10 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0003cd14 SW
        S.mem[(S.R3 + (152))] = S.R16
        -- 0x0003cd18 SW
        S.mem[(S.R3 + (180))] = S.R12
        -- 0x0003cd1c SW
        S.mem[(S.R3 + (168))] = S.R31
        -- 0x0003cd20 SW
        S.mem[(S.R3 + (188))] = S.R29
        -- 0x0003cd24 SW
        S.mem[(S.R3 + (184))] = S.R6
        -- 0x0003cd28 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003cd2c LW
        S.R15 = S.mem[(S.R10 + (244))] or 0
        -- 0x0003cd30 SW
        S.mem[(S.R3 + (164))] = S.R10
        -- 0x0003cd34 SW
        S.mem[(S.R3 + (172))] = S.R12
        -- 0x0003cd38 SW
        S.mem[(S.R3 + (192))] = S.R0
        -- 0x0003cd3c BEQ
        if S.R15 == S.R0 then S.pc = 0x3cd8c else S.pc = 0x3cd40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ccd0] = 28

EsoDoom.AotBlocks[0x3cd40] = function(S)
        -- 0x0003cd40 LW
        S.R14 = S.mem[(S.R3 + (-64))] or 0
        -- 0x0003cd44 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003cd48 LUI
        S.R13 = 0x4a1000
        -- 0x0003cd4c ADDI
        S.R13 = BitAnd((S.R13 + (1412)), 0xFFFFFFFF)
        -- 0x0003cd50 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003cd54 ADDI
        S.R15 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0003cd58 SW
        S.mem[(S.R3 + (264))] = S.R13
        -- 0x0003cd5c SW
        S.mem[(S.R3 + (220))] = S.R14
        -- 0x0003cd60 ADDI
        S.R13 = BitAnd((S.R13 + (192)), 0xFFFFFFFF)
        -- 0x0003cd64 SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x0003cd68 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003cd6c BNE
        if S.R15 ~= S.R13 then S.pc = 0x3cd64 else S.pc = 0x3cd70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3cd40] = 12

EsoDoom.AotBlocks[0x3cd64] = function(S)
        -- 0x0003cd64 SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x0003cd68 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003cd6c BNE
        if S.R15 ~= S.R13 then S.pc = 0x3cd64 else S.pc = 0x3cd70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3cd64] = 3

EsoDoom.AotBlocks[0x3cd70] = function(S)
        -- 0x0003cd70 LW
        S.R14 = S.mem[(S.R3 + (196))] or 0
        -- 0x0003cd74 LW
        S.R15 = S.mem[(S.R3 + (-1384))] or 0
        -- 0x0003cd78 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0003cd7c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003cd80 SW
        S.mem[(S.R3 + (196))] = S.R14
        -- 0x0003cd84 SW
        S.mem[(S.R3 + (-1384))] = S.R15
        -- 0x0003cd88 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3cd70] = 7

EsoDoom.AotBlocks[0x3cd8c] = function(S)
        -- 0x0003cd8c SW
        S.mem[(S.R3 + (220))] = S.R0
        -- 0x0003cd90 JAL
        S.pc = 0x3cd70
        return
end
EsoDoom.AotBlockInsnCounts[0x3cd8c] = 2

EsoDoom.AotBlocks[0x3cd94] = function(S)
        -- 0x0003cd94 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0003cd98 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0003cd9c JAL
        S.R1 = 0x3cda0
        S.pc = 0x3ccd0
        return
end
EsoDoom.AotBlockInsnCounts[0x3cd94] = 3

EsoDoom.AotBlocks[0x3cda0] = function(S)
        -- 0x0003cda0 JAL
        S.R1 = 0x3cda4
        S.pc = 0x39994
        return
end
EsoDoom.AotBlockInsnCounts[0x3cda0] = 1

EsoDoom.AotBlocks[0x3cda4] = function(S)
        -- 0x0003cda4 JAL
        S.R1 = 0x3cda8
        S.pc = 0x397a4
        return
end
EsoDoom.AotBlockInsnCounts[0x3cda4] = 1

EsoDoom.AotBlocks[0x3cda8] = function(S)
        -- 0x0003cda8 JAL
        S.R1 = 0x3cdac
        S.pc = 0x3cfc8
        return
end
EsoDoom.AotBlockInsnCounts[0x3cda8] = 1

EsoDoom.AotBlocks[0x3cdac] = function(S)
        -- 0x0003cdac JAL
        S.R1 = 0x3cdb0
        S.pc = 0x3ec0c
        return
end
EsoDoom.AotBlockInsnCounts[0x3cdac] = 1

EsoDoom.AotBlocks[0x3cdb0] = function(S)
        -- 0x0003cdb0 JAL
        S.R1 = 0x3cdb4
        S.pc = 0x12a84
        return
end
EsoDoom.AotBlockInsnCounts[0x3cdb0] = 1

EsoDoom.AotBlocks[0x3cdb4] = function(S)
        -- 0x0003cdb4 LW
        S.R10 = S.mem[(S.R3 + (-204))] or 0
        -- 0x0003cdb8 ADDI
        S.R10 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x0003cdbc JAL
        S.R1 = 0x3cdc0
        S.pc = 0x39e18
        return
end
EsoDoom.AotBlockInsnCounts[0x3cdb4] = 3

EsoDoom.AotBlocks[0x3cdc0] = function(S)
        -- 0x0003cdc0 JAL
        S.R1 = 0x3cdc4
        S.pc = 0x12a84
        return
end
EsoDoom.AotBlockInsnCounts[0x3cdc0] = 1

EsoDoom.AotBlocks[0x3cdc4] = function(S)
        -- 0x0003cdc4 JAL
        S.R1 = 0x3cdc8
        S.pc = 0x3d3cc
        return
end
EsoDoom.AotBlockInsnCounts[0x3cdc4] = 1

EsoDoom.AotBlocks[0x3cdc8] = function(S)
        -- 0x0003cdc8 JAL
        S.R1 = 0x3cdcc
        S.pc = 0x12a84
        return
end
EsoDoom.AotBlockInsnCounts[0x3cdc8] = 1

EsoDoom.AotBlocks[0x3cdcc] = function(S)
        -- 0x0003cdcc JAL
        S.R1 = 0x3cdd0
        S.pc = 0x3f8c0
        return
end
EsoDoom.AotBlockInsnCounts[0x3cdcc] = 1

EsoDoom.AotBlocks[0x3cdd0] = function(S)
        -- 0x0003cdd0 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003cdd4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003cdd8 JAL
        S.pc = 0x12a84
        return
end
EsoDoom.AotBlockInsnCounts[0x3cdd0] = 3

EsoDoom.AotBlocks[0x3cddc] = function(S)
        -- 0x0003cddc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3cddc] = 1

EsoDoom.AotBlocks[0x3cde0] = function(S)
        -- 0x0003cde0 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0003cde4 LUI
        S.R15 = 0x4a7000
        -- 0x0003cde8 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0003cdec ADDI
        S.R15 = BitAnd((S.R15 + (168)), 0xFFFFFFFF)
        -- 0x0003cdf0 SLLI
        S.R8 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003cdf4 ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0003cdf8 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0003cdfc LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003ce00 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003ce04 LW
        S.R10 = S.mem[(S.R3 + (236))] or 0
        -- 0x0003ce08 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0003ce0c SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0003ce10 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0003ce14 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0003ce18 ADDI
        S.R18 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0003ce1c ADDI
        S.R20 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003ce20 BNE
        if S.R14 ~= S.R10 then S.pc = 0x3cf20 else S.pc = 0x3ce24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3cde0] = 17

EsoDoom.AotBlocks[0x3ce24] = function(S)
        -- 0x0003ce24 LUI
        S.R13 = 0x4a7000
        -- 0x0003ce28 ADDI
        S.R13 = BitAnd((S.R13 + (-1432)), 0xFFFFFFFF)
        -- 0x0003ce2c LUI
        S.R14 = 0x4a7000
        -- 0x0003ce30 LUI
        S.R15 = 0x4a6000
        -- 0x0003ce34 ADD
        S.R13 = BitAnd((S.R13 + S.R8), 0xFFFFFFFF)
        -- 0x0003ce38 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x0003ce3c ADDI
        S.R14 = BitAnd((S.R14 + (-632)), 0xFFFFFFFF)
        -- 0x0003ce40 ADDI
        S.R15 = BitAnd((S.R15 + (1864)), 0xFFFFFFFF)
        -- 0x0003ce44 ADD
        S.R14 = BitAnd((S.R14 + S.R8), 0xFFFFFFFF)
        -- 0x0003ce48 ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0003ce4c LW
        S.R19 = S.mem[(S.R14 + (0))] or 0
        -- 0x0003ce50 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003ce54 SW
        S.mem[(S.R3 + (28))] = S.R13
        -- 0x0003ce58 LUI
        S.R15 = 0x4a7000
        -- 0x0003ce5c SLLI
        S.R8 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x0003ce60 ADDI
        S.R15 = BitAnd((S.R15 + (968)), 0xFFFFFFFF)
        -- 0x0003ce64 ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0003ce68 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003ce6c ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0003ce70 SW
        S.mem[(S.R3 + (24))] = S.R14
        -- 0x0003ce74 JAL
        S.R1 = 0x3ce78
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3ce24] = 21

EsoDoom.AotBlocks[0x3ce58] = function(S)
        -- 0x0003ce58 LUI
        S.R15 = 0x4a7000
        -- 0x0003ce5c SLLI
        S.R8 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x0003ce60 ADDI
        S.R15 = BitAnd((S.R15 + (968)), 0xFFFFFFFF)
        -- 0x0003ce64 ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0003ce68 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003ce6c ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0003ce70 SW
        S.mem[(S.R3 + (24))] = S.R14
        -- 0x0003ce74 JAL
        S.R1 = 0x3ce78
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3ce58] = 8

EsoDoom.AotBlocks[0x3ce78] = function(S)
        -- 0x0003ce78 LUI
        S.R15 = 0x4a2000
        -- 0x0003ce7c ADDI
        S.R15 = BitAnd((S.R15 + (580)), 0xFFFFFFFF)
        -- 0x0003ce80 ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0003ce84 LW
        S.R8 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003ce88 LW
        S.R14 = S.mem[(S.R3 + (176))] or 0
        -- 0x0003ce8c LW
        S.R15 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x0003ce90 ADD
        S.R8 = BitAnd((S.R8 + S.R14), 0xFFFFFFFF)
        -- 0x0003ce94 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R8, 19), 0xFFFFFFFF)
        -- 0x0003ce98 SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x0003ce9c ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0003cea0 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003cea4 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003cea8 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0003ceac JAL
        S.R1 = 0x3ceb0
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3ce78] = 14

EsoDoom.AotBlocks[0x3ceb0] = function(S)
        -- 0x0003ceb0 LW
        S.R14 = S.mem[(S.R3 + (188))] or 0
        -- 0x0003ceb4 LUI
        S.R15 = 0x6e000
        -- 0x0003ceb8 ADDI
        S.R15 = BitAnd((S.R15 + (-1292)), 0xFFFFFFFF)
        -- 0x0003cebc ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0003cec0 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0003cec4 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003cec8 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003cecc LW
        S.R15 = S.mem[(S.R3 + (184))] or 0
        -- 0x0003ced0 SW
        S.mem[(S.R3 + (36))] = S.R14
        -- 0x0003ced4 SUB
        S.R8 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x0003ced8 JAL
        S.R1 = 0x3cedc
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3ceb0] = 11

EsoDoom.AotBlocks[0x3cedc] = function(S)
        -- 0x0003cedc LW
        S.R14 = S.mem[(S.R3 + (220))] or 0
        -- 0x0003cee0 SUB
        S.R15 = BitAnd((S.R8 - S.R10), 0xFFFFFFFF)
        -- 0x0003cee4 SW
        S.mem[(S.R3 + (32))] = S.R15
        -- 0x0003cee8 BEQ
        if S.R14 == S.R0 then S.pc = 0x3cf90 else S.pc = 0x3ceec end
        return
end
EsoDoom.AotBlockInsnCounts[0x3cedc] = 4

EsoDoom.AotBlocks[0x3ceec] = function(S)
        -- 0x0003ceec LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0003cef0 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003cef4 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003cef8 SW
        S.mem[(S.R3 + (52))] = S.R9
        -- 0x0003cefc SW
        S.mem[(S.R3 + (48))] = S.R18
        -- 0x0003cf00 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0003cf04 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0003cf08 SW
        S.mem[(S.R3 + (44))] = S.R20
        -- 0x0003cf0c LW
        S.R15 = S.mem[(S.R3 + (132))] or 0
        -- 0x0003cf10 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003cf14 SW
        S.mem[(S.R3 + (40))] = S.R14
        -- 0x0003cf18 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0003cf1c JALR
        do local t = S.R15 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ceec] = 13

EsoDoom.AotBlocks[0x3cf20] = function(S)
        -- 0x0003cf20 SW
        S.mem[(S.R15 + (0))] = S.R10
        -- 0x0003cf24 LUI
        S.R15 = 0x4a8000
        -- 0x0003cf28 ADDI
        S.R15 = BitAnd((S.R15 + (-1848)), 0xFFFFFFFF)
        -- 0x0003cf2c ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0003cf30 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003cf34 JAL
        S.R1 = 0x3cf38
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3cf20] = 6

EsoDoom.AotBlocks[0x3cf38] = function(S)
        -- 0x0003cf38 LW
        S.R11 = S.mem[(S.R3 + (232))] or 0
        -- 0x0003cf3c LUI
        S.R15 = 0x4a7000
        -- 0x0003cf40 ADDI
        S.R15 = BitAnd((S.R15 + (-632)), 0xFFFFFFFF)
        -- 0x0003cf44 ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0003cf48 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003cf4c SW
        S.mem[(S.R15 + (0))] = S.R10
        -- 0x0003cf50 JAL
        S.R1 = 0x3cf54
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3cf38] = 7

EsoDoom.AotBlocks[0x3cf54] = function(S)
        -- 0x0003cf54 LW
        S.R11 = S.mem[(S.R3 + (228))] or 0
        -- 0x0003cf58 LUI
        S.R15 = 0x4a7000
        -- 0x0003cf5c ADDI
        S.R15 = BitAnd((S.R15 + (-1432)), 0xFFFFFFFF)
        -- 0x0003cf60 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003cf64 ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0003cf68 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0003cf6c SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x0003cf70 SW
        S.mem[(S.R3 + (28))] = S.R14
        -- 0x0003cf74 JAL
        S.R1 = 0x3cf78
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3cf54] = 9

EsoDoom.AotBlocks[0x3cf78] = function(S)
        -- 0x0003cf78 LUI
        S.R15 = 0x4a6000
        -- 0x0003cf7c ADDI
        S.R15 = BitAnd((S.R15 + (1864)), 0xFFFFFFFF)
        -- 0x0003cf80 ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0003cf84 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003cf88 SW
        S.mem[(S.R15 + (0))] = S.R10
        -- 0x0003cf8c JAL
        S.pc = 0x3ce58
        return
end
EsoDoom.AotBlockInsnCounts[0x3cf78] = 6

EsoDoom.AotBlocks[0x3cf90] = function(S)
        -- 0x0003cf90 SRAI
        S.R19 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 20), 0xFFFFFFFF)
        -- 0x0003cf94 ADDI
        S.R15 = BitAnd((S.R0 + (127)), 0xFFFFFFFF)
        -- 0x0003cf98 BLTU
        if S.R15 < S.R19 then S.pc = 0x3cfb0 else S.pc = 0x3cf9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3cf90] = 3

EsoDoom.AotBlocks[0x3cf9c] = function(S)
        -- 0x0003cf9c LW
        S.R15 = S.mem[(S.R3 + (240))] or 0
        -- 0x0003cfa0 SLLI
        S.R19 = BitAnd((S.R19 * 4), 0xFFFFFFFF)
        -- 0x0003cfa4 ADD
        S.R15 = BitAnd((S.R15 + S.R19), 0xFFFFFFFF)
        -- 0x0003cfa8 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003cfac JAL
        S.pc = 0x3ceec
        return
end
EsoDoom.AotBlockInsnCounts[0x3cf9c] = 5

EsoDoom.AotBlocks[0x3cfb0] = function(S)
        -- 0x0003cfb0 ADDI
        S.R19 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003cfb4 LW
        S.R15 = S.mem[(S.R3 + (240))] or 0
        -- 0x0003cfb8 SLLI
        S.R19 = BitAnd((S.R19 * 4), 0xFFFFFFFF)
        -- 0x0003cfbc ADD
        S.R15 = BitAnd((S.R15 + S.R19), 0xFFFFFFFF)
        -- 0x0003cfc0 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003cfc4 JAL
        S.pc = 0x3ceec
        return
end
EsoDoom.AotBlockInsnCounts[0x3cfb0] = 6

EsoDoom.AotBlocks[0x3cfc8] = function(S)
        -- 0x0003cfc8 LW
        S.R12 = S.mem[(S.R3 + (116))] or 0
        -- 0x0003cfcc ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0003cfd0 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0003cfd4 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0003cfd8 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x0003cfdc BGE
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3d048 else S.pc = 0x3cfe0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3cfc8] = 6

EsoDoom.AotBlocks[0x3cfe0] = function(S)
        -- 0x0003cfe0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003cfe4 LW
        S.R16 = S.mem[(S.R3 + (108))] or 0
        -- 0x0003cfe8 BEQ
        if S.R12 == S.R15 then S.pc = 0x3d0d8 else S.pc = 0x3cfec end
        return
end
EsoDoom.AotBlockInsnCounts[0x3cfe0] = 3

EsoDoom.AotBlocks[0x3cfec] = function(S)
        -- 0x0003cfec SLLI
        S.R13 = BitAnd((S.R16 * 65536), 0xFFFFFFFF)
        -- 0x0003cff0 LUI
        S.R11 = 0x4a8000
        -- 0x0003cff4 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R12, 1), 0xFFFFFFFF)
        -- 0x0003cff8 ADDI
        S.R11 = BitAnd((S.R11 + (392)), 0xFFFFFFFF)
        -- 0x0003cffc SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x0003d000 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0003d004 SLLI
        S.R10 = BitAnd((S.R16 * 65536), 0xFFFFFFFF)
        -- 0x0003d008 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0003d00c ADD
        S.R14 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x0003d010 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R10), 0xFFFFFFFF)
        -- 0x0003d014 SW
        S.mem[(S.R15 + (0))] = S.R13
        -- 0x0003d018 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003d01c BNE
        if S.R14 ~= S.R15 then S.pc = 0x3d014 else S.pc = 0x3d020 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3cfec] = 13

EsoDoom.AotBlocks[0x3d014] = function(S)
        -- 0x0003d014 SW
        S.mem[(S.R15 + (0))] = S.R13
        -- 0x0003d018 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003d01c BNE
        if S.R14 ~= S.R15 then S.pc = 0x3d014 else S.pc = 0x3d020 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d014] = 3

EsoDoom.AotBlocks[0x3d020] = function(S)
        -- 0x0003d020 ANDI
        S.R15 = EsoDoom.BitAnd(S.R12, 0xfffffffe)
        -- 0x0003d024 BEQ
        if S.R12 == S.R15 then S.pc = 0x3d034 else S.pc = 0x3d028 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d020] = 2

EsoDoom.AotBlocks[0x3d028] = function(S)
        -- 0x0003d028 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003d02c ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0003d030 SH
        do local a = S.R11 + (0)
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
        -- 0x0003d034 LUI
        S.R10 = 0x4a8000
        -- 0x0003d038 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x0003d03c ADDI
        S.R10 = BitAnd((S.R10 + (-248)), 0xFFFFFFFF)
        -- 0x0003d040 ADDI
        S.R11 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x0003d044 JAL
        S.R1 = 0x3d048
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x3d028] = 8

EsoDoom.AotBlocks[0x3d034] = function(S)
        -- 0x0003d034 LUI
        S.R10 = 0x4a8000
        -- 0x0003d038 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x0003d03c ADDI
        S.R10 = BitAnd((S.R10 + (-248)), 0xFFFFFFFF)
        -- 0x0003d040 ADDI
        S.R11 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x0003d044 JAL
        S.R1 = 0x3d048
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x3d034] = 5

EsoDoom.AotBlocks[0x3d048] = function(S)
        -- 0x0003d048 LUI
        S.R14 = 0x4b2000
        -- 0x0003d04c LUI
        S.R15 = 0x4a8000
        -- 0x0003d050 LUI
        S.R10 = 0x4a7000
        -- 0x0003d054 ADDI
        S.R14 = BitAnd((S.R14 + (1032)), 0xFFFFFFFF)
        -- 0x0003d058 ADDI
        S.R15 = BitAnd((S.R15 + (1032)), 0xFFFFFFFF)
        -- 0x0003d05c ADDI
        S.R12 = BitAnd((S.R0 + (800)), 0xFFFFFFFF)
        -- 0x0003d060 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003d064 ADDI
        S.R10 = BitAnd((S.R10 + (168)), 0xFFFFFFFF)
        -- 0x0003d068 SW
        S.mem[(S.R3 + (256))] = S.R14
        -- 0x0003d06c SW
        S.mem[(S.R3 + (244))] = S.R15
        -- 0x0003d070 JAL
        S.R1 = 0x3d074
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x3d048] = 11

EsoDoom.AotBlocks[0x3d074] = function(S)
        -- 0x0003d074 LW
        S.R8 = S.mem[(S.R3 + (176))] or 0
        -- 0x0003d078 LUI
        S.R14 = 0xc0000000
        -- 0x0003d07c ADD
        S.R8 = BitAnd((S.R8 + S.R14), 0xFFFFFFFF)
        -- 0x0003d080 LW
        S.R15 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x0003d084 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R8, 19), 0xFFFFFFFF)
        -- 0x0003d088 SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x0003d08c ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0003d090 LW
        S.R11 = S.mem[(S.R3 + (208))] or 0
        -- 0x0003d094 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003d098 JAL
        S.R1 = 0x3d09c
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x3d074] = 10

EsoDoom.AotBlocks[0x3d09c] = function(S)
        -- 0x0003d09c LUI
        S.R15 = 0x6e000
        -- 0x0003d0a0 ADDI
        S.R15 = BitAnd((S.R15 + (-1292)), 0xFFFFFFFF)
        -- 0x0003d0a4 ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0003d0a8 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003d0ac LW
        S.R11 = S.mem[(S.R3 + (208))] or 0
        -- 0x0003d0b0 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003d0b4 SW
        S.mem[(S.R3 + (232))] = S.R14
        -- 0x0003d0b8 JAL
        S.R1 = 0x3d0bc
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x3d09c] = 8

EsoDoom.AotBlocks[0x3d0bc] = function(S)
        -- 0x0003d0bc LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003d0c0 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003d0c4 SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x0003d0c8 SW
        S.mem[(S.R3 + (228))] = S.R10
        -- 0x0003d0cc LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003d0d0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003d0d4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d0bc] = 7

EsoDoom.AotBlocks[0x3d0d8] = function(S)
        -- 0x0003d0d8 LUI
        S.R11 = 0x4a8000
        -- 0x0003d0dc ADDI
        S.R11 = BitAnd((S.R11 + (392)), 0xFFFFFFFF)
        -- 0x0003d0e0 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003d0e4 JAL
        S.pc = 0x3d028
        return
end
EsoDoom.AotBlockInsnCounts[0x3d0d8] = 4

EsoDoom.AotBlocks[0x3d0e8] = function(S)
        -- 0x0003d0e8 LW
        S.R15 = S.mem[(S.R3 + (400))] or 0
        -- 0x0003d0ec BEQ
        if S.R15 == S.R11 then S.pc = 0x3d1a0 else S.pc = 0x3d0f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d0e8] = 2

EsoDoom.AotBlocks[0x3d0f0] = function(S)
        -- 0x0003d0f0 ADDI
        S.R16 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003d0f4 ADDI
        S.R17 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003d0f8 LW
        S.R13 = S.mem[(S.R3 + (256))] or 0
        -- 0x0003d0fc LUI
        S.R10 = 0x4b2000
        -- 0x0003d100 ADDI
        S.R10 = BitAnd((S.R10 + (1032)), 0xFFFFFFFF)
        -- 0x0003d104 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003d108 BLTU
        if S.R10 < S.R13 then S.pc = 0x3d118 else S.pc = 0x3d10c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d0f0] = 7

EsoDoom.AotBlocks[0x3d0f8] = function(S)
        -- 0x0003d0f8 LW
        S.R13 = S.mem[(S.R3 + (256))] or 0
        -- 0x0003d0fc LUI
        S.R10 = 0x4b2000
        -- 0x0003d100 ADDI
        S.R10 = BitAnd((S.R10 + (1032)), 0xFFFFFFFF)
        -- 0x0003d104 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003d108 BLTU
        if S.R10 < S.R13 then S.pc = 0x3d118 else S.pc = 0x3d10c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d0f8] = 5

EsoDoom.AotBlocks[0x3d10c] = function(S)
        -- 0x0003d10c JAL
        S.pc = 0x3d13c
        return
end
EsoDoom.AotBlockInsnCounts[0x3d10c] = 1

EsoDoom.AotBlocks[0x3d110] = function(S)
        -- 0x0003d110 ADDI
        S.R15 = BitAnd((S.R15 + (664)), 0xFFFFFFFF)
        -- 0x0003d114 BGEU
        if S.R15 >= S.R13 then S.pc = 0x3d13c else S.pc = 0x3d118 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d110] = 2

EsoDoom.AotBlocks[0x3d118] = function(S)
        -- 0x0003d118 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003d11c BNE
        if S.R14 ~= S.R16 then S.pc = 0x3d110 else S.pc = 0x3d120 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d118] = 2

EsoDoom.AotBlocks[0x3d120] = function(S)
        -- 0x0003d120 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x0003d124 BNE
        if S.R14 ~= S.R11 then S.pc = 0x3d110 else S.pc = 0x3d128 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d120] = 2

EsoDoom.AotBlocks[0x3d128] = function(S)
        -- 0x0003d128 LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x0003d12c BNE
        if S.R14 ~= S.R17 then S.pc = 0x3d110 else S.pc = 0x3d130 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d128] = 2

EsoDoom.AotBlocks[0x3d130] = function(S)
        -- 0x0003d130 BGEU
        if S.R15 >= S.R13 then S.pc = 0x3d13c else S.pc = 0x3d134 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d130] = 1

EsoDoom.AotBlocks[0x3d134] = function(S)
        -- 0x0003d134 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003d138 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d134] = 2

EsoDoom.AotBlocks[0x3d13c] = function(S)
        -- 0x0003d13c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0003d140 LUI
        S.R12 = 0x15000
        -- 0x0003d144 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0003d148 SUB
        S.R10 = BitAnd((S.R13 - S.R10), 0xFFFFFFFF)
        -- 0x0003d14c ADDI
        S.R12 = BitAnd((S.R12 + (-1024)), 0xFFFFFFFF)
        -- 0x0003d150 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0003d154 BEQ
        if S.R10 == S.R12 then S.pc = 0x3d1ac else S.pc = 0x3d158 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d13c] = 7

EsoDoom.AotBlocks[0x3d158] = function(S)
        -- 0x0003d158 ADDI
        S.R13 = BitAnd((S.R13 + (664)), 0xFFFFFFFF)
        -- 0x0003d15c ADDI
        S.R12 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x0003d160 ADDI
        S.R28 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003d164 SW
        S.mem[(S.R3 + (256))] = S.R13
        -- 0x0003d168 ADDI
        S.R10 = BitAnd((S.R15 + (21)), 0xFFFFFFFF)
        -- 0x0003d16c SW
        S.mem[(S.R15 + (0))] = S.R16
        -- 0x0003d170 SW
        S.mem[(S.R15 + (4))] = S.R14
        -- 0x0003d174 SW
        S.mem[(S.R15 + (8))] = S.R17
        -- 0x0003d178 SW
        S.mem[(S.R15 + (12))] = S.R12
        -- 0x0003d17c SW
        S.mem[(S.R15 + (16))] = S.R28
        -- 0x0003d180 ADDI
        S.R11 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x0003d184 SW
        S.mem[(S.R2 + (0))] = S.R15
        -- 0x0003d188 JAL
        S.R1 = 0x3d18c
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x3d158] = 13

EsoDoom.AotBlocks[0x3d18c] = function(S)
        -- 0x0003d18c LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x0003d190 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003d194 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003d198 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0003d19c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d18c] = 5

EsoDoom.AotBlocks[0x3d1a0] = function(S)
        -- 0x0003d1a0 ADDI
        S.R17 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003d1a4 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003d1a8 JAL
        S.pc = 0x3d0f8
        return
end
EsoDoom.AotBlockInsnCounts[0x3d1a0] = 3

EsoDoom.AotBlocks[0x3d1ac] = function(S)
        -- 0x0003d1ac LUI
        S.R10 = 0x6a000
        -- 0x0003d1b0 ADDI
        S.R10 = BitAnd((S.R10 + (-856)), 0xFFFFFFFF)
        -- 0x0003d1b4 SW
        S.mem[(S.R2 + (8))] = S.R17
        -- 0x0003d1b8 SW
        S.mem[(S.R2 + (4))] = S.R16
        -- 0x0003d1bc SW
        S.mem[(S.R2 + (0))] = S.R15
        -- 0x0003d1c0 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0003d1c4 JAL
        S.R1 = 0x3d1c8
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x3d1ac] = 7

EsoDoom.AotBlocks[0x3d1c8] = function(S)
        -- 0x0003d1c8 LW
        S.R13 = S.mem[(S.R3 + (256))] or 0
        -- 0x0003d1cc LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003d1d0 LW
        S.R17 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003d1d4 LW
        S.R16 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003d1d8 LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x0003d1dc JAL
        S.pc = 0x3d158
        return
end
EsoDoom.AotBlockInsnCounts[0x3d1c8] = 6

EsoDoom.AotBlocks[0x3d1e0] = function(S)
        -- 0x0003d1e0 LW
        S.R6 = S.mem[(S.R10 + (12))] or 0
        -- 0x0003d1e4 BGE
        do local a = S.R11; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3d294 else S.pc = 0x3d1e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d1e0] = 2

EsoDoom.AotBlocks[0x3d1e8] = function(S)
        -- 0x0003d1e8 ADDI
        S.R15 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x0003d1ec ADDI
        S.R6 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0003d1f0 LW
        S.R17 = S.mem[(S.R10 + (16))] or 0
        -- 0x0003d1f4 BGE
        do local a = S.R17; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3d28c else S.pc = 0x3d1f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d1e8] = 4

EsoDoom.AotBlocks[0x3d1f0] = function(S)
        -- 0x0003d1f0 LW
        S.R17 = S.mem[(S.R10 + (16))] or 0
        -- 0x0003d1f4 BGE
        do local a = S.R17; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3d28c else S.pc = 0x3d1f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d1f0] = 2

EsoDoom.AotBlocks[0x3d1f8] = function(S)
        -- 0x0003d1f8 ADDI
        S.R13 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0003d1fc ADDI
        S.R17 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003d200 BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d280 else S.pc = 0x3d204 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d1f8] = 3

EsoDoom.AotBlocks[0x3d200] = function(S)
        -- 0x0003d200 BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d280 else S.pc = 0x3d204 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d200] = 1

EsoDoom.AotBlocks[0x3d204] = function(S)
        -- 0x0003d204 ADDI
        S.R16 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x0003d208 JAL
        S.pc = 0x3d214
        return
end
EsoDoom.AotBlockInsnCounts[0x3d204] = 2

EsoDoom.AotBlocks[0x3d20c] = function(S)
        -- 0x0003d20c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003d210 BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d280 else S.pc = 0x3d214 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d20c] = 2

EsoDoom.AotBlocks[0x3d214] = function(S)
        -- 0x0003d214 ADD
        S.R14 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0003d218 LBU
        do local a = S.R14 + (21); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003d21c BEQ
        if S.R14 == S.R16 then S.pc = 0x3d20c else S.pc = 0x3d220 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d214] = 3

EsoDoom.AotBlocks[0x3d220] = function(S)
        -- 0x0003d220 BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d280 else S.pc = 0x3d224 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d220] = 1

EsoDoom.AotBlocks[0x3d224] = function(S)
        -- 0x0003d224 LW
        S.R15 = S.mem[(S.R3 + (256))] or 0
        -- 0x0003d228 LW
        S.R17 = S.mem[(S.R10 + (0))] or 0
        -- 0x0003d22c LW
        S.R16 = S.mem[(S.R10 + (4))] or 0
        -- 0x0003d230 LW
        S.R10 = S.mem[(S.R10 + (8))] or 0
        -- 0x0003d234 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0003d238 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0003d23c ADDI
        S.R14 = BitAnd((S.R15 + (664)), 0xFFFFFFFF)
        -- 0x0003d240 SW
        S.mem[(S.R15 + (0))] = S.R17
        -- 0x0003d244 SW
        S.mem[(S.R15 + (8))] = S.R10
        -- 0x0003d248 SW
        S.mem[(S.R15 + (12))] = S.R11
        -- 0x0003d24c SW
        S.mem[(S.R15 + (16))] = S.R12
        -- 0x0003d250 SW
        S.mem[(S.R15 + (4))] = S.R16
        -- 0x0003d254 ADDI
        S.R10 = BitAnd((S.R15 + (21)), 0xFFFFFFFF)
        -- 0x0003d258 ADDI
        S.R12 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x0003d25c ADDI
        S.R11 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x0003d260 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0003d264 SW
        S.mem[(S.R3 + (256))] = S.R14
        -- 0x0003d268 JAL
        S.R1 = 0x3d26c
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x3d224] = 18

EsoDoom.AotBlocks[0x3d26c] = function(S)
        -- 0x0003d26c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003d270 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003d274 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003d278 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0003d27c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d26c] = 5

EsoDoom.AotBlocks[0x3d280] = function(S)
        -- 0x0003d280 SW
        S.mem[(S.R10 + (12))] = S.R6
        -- 0x0003d284 SW
        S.mem[(S.R10 + (16))] = S.R17
        -- 0x0003d288 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d280] = 3

EsoDoom.AotBlocks[0x3d28c] = function(S)
        -- 0x0003d28c ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003d290 JAL
        S.pc = 0x3d200
        return
end
EsoDoom.AotBlockInsnCounts[0x3d28c] = 2

EsoDoom.AotBlocks[0x3d294] = function(S)
        -- 0x0003d294 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0003d298 JAL
        S.pc = 0x3d1f0
        return
end
EsoDoom.AotBlockInsnCounts[0x3d294] = 2

EsoDoom.AotBlocks[0x3d29c] = function(S)
        -- 0x0003d29c ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0003d2a0 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0003d2a4 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0003d2a8 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0003d2ac SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0003d2b0 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x0003d2b4 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0003d2b8 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0003d2bc SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x0003d2c0 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0003d2c4 ADDI
        S.R18 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0003d2c8 ADDI
        S.R9 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003d2cc ADDI
        S.R19 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0003d2d0 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003d2d4 BGE
        do local a = S.R11; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3d30c else S.pc = 0x3d2d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d29c] = 15

EsoDoom.AotBlocks[0x3d2d8] = function(S)
        -- 0x0003d2d8 LUI
        S.R23 = 0x4a8000
        -- 0x0003d2dc ADDI
        S.R23 = BitAnd((S.R23 + (-1048)), 0xFFFFFFFF)
        -- 0x0003d2e0 SLLI
        S.R20 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x0003d2e4 ADD
        S.R20 = BitAnd((S.R23 + S.R20), 0xFFFFFFFF)
        -- 0x0003d2e8 JAL
        S.pc = 0x3d300
        return
end
EsoDoom.AotBlockInsnCounts[0x3d2d8] = 5

EsoDoom.AotBlocks[0x3d2e4] = function(S)
        -- 0x0003d2e4 ADD
        S.R20 = BitAnd((S.R23 + S.R20), 0xFFFFFFFF)
        -- 0x0003d2e8 JAL
        S.pc = 0x3d300
        return
end
EsoDoom.AotBlockInsnCounts[0x3d2e4] = 2

EsoDoom.AotBlocks[0x3d2ec] = function(S)
        -- 0x0003d2ec LW
        S.R11 = S.mem[(S.R20 + (0))] or 0
        -- 0x0003d2f0 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0003d2f4 ADDI
        S.R20 = BitAnd((S.R20 + (4)), 0xFFFFFFFF)
        -- 0x0003d2f8 JAL
        S.R1 = 0x3d2fc
        S.pc = 0x3cde0
        return
end
EsoDoom.AotBlockInsnCounts[0x3d2ec] = 4

EsoDoom.AotBlocks[0x3d2fc] = function(S)
        -- 0x0003d2fc BEQ
        if S.R18 == S.R8 then S.pc = 0x3d3bc else S.pc = 0x3d300 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d2fc] = 1

EsoDoom.AotBlocks[0x3d300] = function(S)
        -- 0x0003d300 ADDI
        S.R12 = BitAnd((S.R21 + (-1)), 0xFFFFFFFF)
        -- 0x0003d304 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003d308 BGE
        do local a = S.R9; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3d2ec else S.pc = 0x3d30c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d300] = 3

EsoDoom.AotBlocks[0x3d30c] = function(S)
        -- 0x0003d30c BGE
        do local a = S.R19; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3d344 else S.pc = 0x3d310 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d30c] = 1

EsoDoom.AotBlocks[0x3d310] = function(S)
        -- 0x0003d310 LUI
        S.R23 = 0x4a8000
        -- 0x0003d314 ADDI
        S.R23 = BitAnd((S.R23 + (-1048)), 0xFFFFFFFF)
        -- 0x0003d318 SLLI
        S.R20 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x0003d31c ADD
        S.R20 = BitAnd((S.R23 + S.R20), 0xFFFFFFFF)
        -- 0x0003d320 JAL
        S.pc = 0x3d338
        return
end
EsoDoom.AotBlockInsnCounts[0x3d310] = 5

EsoDoom.AotBlocks[0x3d318] = function(S)
        -- 0x0003d318 SLLI
        S.R20 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x0003d31c ADD
        S.R20 = BitAnd((S.R23 + S.R20), 0xFFFFFFFF)
        -- 0x0003d320 JAL
        S.pc = 0x3d338
        return
end
EsoDoom.AotBlockInsnCounts[0x3d318] = 3

EsoDoom.AotBlocks[0x3d324] = function(S)
        -- 0x0003d324 LW
        S.R11 = S.mem[(S.R20 + (0))] or 0
        -- 0x0003d328 ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0003d32c ADDI
        S.R20 = BitAnd((S.R20 + (-4)), 0xFFFFFFFF)
        -- 0x0003d330 JAL
        S.R1 = 0x3d334
        S.pc = 0x3cde0
        return
end
EsoDoom.AotBlockInsnCounts[0x3d324] = 4

EsoDoom.AotBlocks[0x3d334] = function(S)
        -- 0x0003d334 BEQ
        if S.R19 == S.R9 then S.pc = 0x3d3c4 else S.pc = 0x3d338 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d334] = 1

EsoDoom.AotBlocks[0x3d338] = function(S)
        -- 0x0003d338 ADDI
        S.R12 = BitAnd((S.R21 + (-1)), 0xFFFFFFFF)
        -- 0x0003d33c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003d340 BGE
        do local a = S.R9; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3d324 else S.pc = 0x3d344 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d338] = 3

EsoDoom.AotBlocks[0x3d344] = function(S)
        -- 0x0003d344 BGE
        do local a = S.R18; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3d36c else S.pc = 0x3d348 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d344] = 1

EsoDoom.AotBlocks[0x3d348] = function(S)
        -- 0x0003d348 LUI
        S.R23 = 0x4a8000
        -- 0x0003d34c ADDI
        S.R23 = BitAnd((S.R23 + (-1048)), 0xFFFFFFFF)
        -- 0x0003d350 SLLI
        S.R15 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x0003d354 ADD
        S.R15 = BitAnd((S.R23 + S.R15), 0xFFFFFFFF)
        -- 0x0003d358 BLT
        do local a = S.R19; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d36c else S.pc = 0x3d35c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d348] = 5

EsoDoom.AotBlocks[0x3d350] = function(S)
        -- 0x0003d350 SLLI
        S.R15 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x0003d354 ADD
        S.R15 = BitAnd((S.R23 + S.R15), 0xFFFFFFFF)
        -- 0x0003d358 BLT
        do local a = S.R19; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d36c else S.pc = 0x3d35c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d350] = 3

EsoDoom.AotBlocks[0x3d358] = function(S)
        -- 0x0003d358 BLT
        do local a = S.R19; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d36c else S.pc = 0x3d35c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d358] = 1

EsoDoom.AotBlocks[0x3d35c] = function(S)
        -- 0x0003d35c SW
        S.mem[(S.R15 + (0))] = S.R21
        -- 0x0003d360 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0003d364 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003d368 BNE
        if S.R18 ~= S.R8 then S.pc = 0x3d358 else S.pc = 0x3d36c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d35c] = 4

EsoDoom.AotBlocks[0x3d36c] = function(S)
        -- 0x0003d36c BGE
        do local a = S.R9; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3d394 else S.pc = 0x3d370 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d36c] = 1

EsoDoom.AotBlocks[0x3d370] = function(S)
        -- 0x0003d370 LUI
        S.R14 = 0x4a8000
        -- 0x0003d374 ADDI
        S.R14 = BitAnd((S.R14 + (-1048)), 0xFFFFFFFF)
        -- 0x0003d378 SLLI
        S.R15 = BitAnd((S.R19 * 4), 0xFFFFFFFF)
        -- 0x0003d37c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0003d380 BLT
        do local a = S.R19; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d394 else S.pc = 0x3d384 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d370] = 5

EsoDoom.AotBlocks[0x3d380] = function(S)
        -- 0x0003d380 BLT
        do local a = S.R19; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d394 else S.pc = 0x3d384 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d380] = 1

EsoDoom.AotBlocks[0x3d384] = function(S)
        -- 0x0003d384 SW
        S.mem[(S.R15 + (0))] = S.R21
        -- 0x0003d388 ADDI
        S.R19 = BitAnd((S.R19 + (-1)), 0xFFFFFFFF)
        -- 0x0003d38c ADDI
        S.R15 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x0003d390 BNE
        if S.R19 ~= S.R9 then S.pc = 0x3d380 else S.pc = 0x3d394 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d384] = 4

EsoDoom.AotBlocks[0x3d394] = function(S)
        -- 0x0003d394 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003d398 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0003d39c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0003d3a0 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0003d3a4 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003d3a8 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003d3ac LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003d3b0 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003d3b4 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0003d3b8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d394] = 10

EsoDoom.AotBlocks[0x3d3bc] = function(S)
        -- 0x0003d3bc BLT
        do local a = S.R19; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d318 else S.pc = 0x3d3c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d3bc] = 1

EsoDoom.AotBlocks[0x3d3c0] = function(S)
        -- 0x0003d3c0 JAL
        S.pc = 0x3d36c
        return
end
EsoDoom.AotBlockInsnCounts[0x3d3c0] = 1

EsoDoom.AotBlocks[0x3d3c4] = function(S)
        -- 0x0003d3c4 BLT
        do local a = S.R18; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d350 else S.pc = 0x3d3c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d3c4] = 1

EsoDoom.AotBlocks[0x3d3c8] = function(S)
        -- 0x0003d3c8 JAL
        S.pc = 0x3d394
        return
end
EsoDoom.AotBlockInsnCounts[0x3d3c8] = 1

EsoDoom.AotBlocks[0x3d3cc] = function(S)
        -- 0x0003d3cc ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x0003d3d0 SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x0003d3d4 LW
        S.R15 = S.mem[(S.R3 + (256))] or 0
        -- 0x0003d3d8 SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x0003d3dc LUI
        S.R18 = 0x4b2000
        -- 0x0003d3e0 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x0003d3e4 ADDI
        S.R18 = BitAnd((S.R18 + (1032)), 0xFFFFFFFF)
        -- 0x0003d3e8 BGEU
        if S.R18 >= S.R15 then S.pc = 0x3d544 else S.pc = 0x3d3ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d3cc] = 8

EsoDoom.AotBlocks[0x3d3ec] = function(S)
        -- 0x0003d3ec SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x0003d3f0 LUI
        S.R21 = 0x49f000
        -- 0x0003d3f4 ADDI
        S.R14 = BitAnd((S.R21 + (1412)), 0xFFFFFFFF)
        -- 0x0003d3f8 SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x0003d3fc LUI
        S.R23 = 0x4a2000
        -- 0x0003d400 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0003d404 ADDI
        S.R14 = BitAnd((S.R23 + (580)), 0xFFFFFFFF)
        -- 0x0003d408 SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x0003d40c SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x0003d410 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x0003d414 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x0003d418 SW
        S.mem[(S.R2 + (40))] = S.R24
        -- 0x0003d41c SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x0003d420 SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x0003d424 SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x0003d428 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0003d42c LW
        S.R8 = S.mem[(S.R18 + (12))] or 0
        -- 0x0003d430 LW
        S.R12 = S.mem[(S.R18 + (16))] or 0
        -- 0x0003d434 BLT
        do local a = S.R12; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d514 else S.pc = 0x3d438 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d3ec] = 19

EsoDoom.AotBlocks[0x3d42c] = function(S)
        -- 0x0003d42c LW
        S.R8 = S.mem[(S.R18 + (12))] or 0
        -- 0x0003d430 LW
        S.R12 = S.mem[(S.R18 + (16))] or 0
        -- 0x0003d434 BLT
        do local a = S.R12; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d514 else S.pc = 0x3d438 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d42c] = 3

EsoDoom.AotBlocks[0x3d438] = function(S)
        -- 0x0003d438 LW
        S.R15 = S.mem[(S.R18 + (4))] or 0
        -- 0x0003d43c LW
        S.R14 = S.mem[(S.R3 + (400))] or 0
        -- 0x0003d440 BEQ
        if S.R15 == S.R14 then S.pc = 0x3d558 else S.pc = 0x3d444 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d438] = 3

EsoDoom.AotBlocks[0x3d444] = function(S)
        -- 0x0003d444 LW
        S.R14 = S.mem[(S.R3 + (-44))] or 0
        -- 0x0003d448 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003d44c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003d450 LW
        S.R25 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003d454 LW
        S.R15 = S.mem[(S.R3 + (16))] or 0
        -- 0x0003d458 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003d45c ADD
        S.R25 = BitAnd((S.R25 + S.R15), 0xFFFFFFFF)
        -- 0x0003d460 ADDI
        S.R10 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0003d464 JAL
        S.R1 = 0x3d468
        S.pc = 0x4a608
        return
end
EsoDoom.AotBlockInsnCounts[0x3d444] = 9

EsoDoom.AotBlocks[0x3d468] = function(S)
        -- 0x0003d468 LW
        S.R14 = S.mem[(S.R18 + (0))] or 0
        -- 0x0003d46c LW
        S.R15 = S.mem[(S.R3 + (180))] or 0
        -- 0x0003d470 SW
        S.mem[(S.R3 + (20))] = S.R10
        -- 0x0003d474 SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x0003d478 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3d480 else S.pc = 0x3d47c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d468] = 5

EsoDoom.AotBlocks[0x3d47c] = function(S)
        -- 0x0003d47c SUB
        S.R14 = BitAnd((S.R0 - S.R14), 0xFFFFFFFF)
        -- 0x0003d480 LW
        S.R15 = S.mem[(S.R18 + (8))] or 0
        -- 0x0003d484 LW
        S.R13 = S.mem[(S.R3 + (152))] or 0
        -- 0x0003d488 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 4), 0xFFFFFFFF)
        -- 0x0003d48c SW
        S.mem[(S.R3 + (236))] = S.R14
        -- 0x0003d490 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0003d494 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3d49c else S.pc = 0x3d498 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d47c] = 7

EsoDoom.AotBlocks[0x3d480] = function(S)
        -- 0x0003d480 LW
        S.R15 = S.mem[(S.R18 + (8))] or 0
        -- 0x0003d484 LW
        S.R13 = S.mem[(S.R3 + (152))] or 0
        -- 0x0003d488 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 4), 0xFFFFFFFF)
        -- 0x0003d48c SW
        S.mem[(S.R3 + (236))] = S.R14
        -- 0x0003d490 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0003d494 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3d49c else S.pc = 0x3d498 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d480] = 6

EsoDoom.AotBlocks[0x3d498] = function(S)
        -- 0x0003d498 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003d49c ADDI
        S.R14 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0003d4a0 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3d4a8 else S.pc = 0x3d4a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d498] = 3

EsoDoom.AotBlocks[0x3d49c] = function(S)
        -- 0x0003d49c ADDI
        S.R14 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0003d4a0 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3d4a8 else S.pc = 0x3d4a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d49c] = 2

EsoDoom.AotBlocks[0x3d4a4] = function(S)
        -- 0x0003d4a4 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0003d4a8 LW
        S.R24 = S.mem[(S.R18 + (16))] or 0
        -- 0x0003d4ac ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003d4b0 SLLI
        S.R15 = BitAnd((S.R15 * 512), 0xFFFFFFFF)
        -- 0x0003d4b4 ADDI
        S.R14 = BitAnd((S.R24 + (1)), 0xFFFFFFFF)
        -- 0x0003d4b8 ADD
        S.R11 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0003d4bc SB
        do local a = S.R11 + (21)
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
        -- 0x0003d4c0 LW
        S.R9 = S.mem[(S.R18 + (12))] or 0
        -- 0x0003d4c4 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003d4c8 ADD
        S.R8 = BitAnd((S.R18 + S.R9), 0xFFFFFFFF)
        -- 0x0003d4cc ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x0003d4d0 SW
        S.mem[(S.R3 + (240))] = S.R15
        -- 0x0003d4d4 SB
        do local a = S.R8 + (20)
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
        -- 0x0003d4d8 BLT
        do local a = S.R14; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d508 else S.pc = 0x3d4dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d4a4] = 14

EsoDoom.AotBlocks[0x3d4a8] = function(S)
        -- 0x0003d4a8 LW
        S.R24 = S.mem[(S.R18 + (16))] or 0
        -- 0x0003d4ac ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003d4b0 SLLI
        S.R15 = BitAnd((S.R15 * 512), 0xFFFFFFFF)
        -- 0x0003d4b4 ADDI
        S.R14 = BitAnd((S.R24 + (1)), 0xFFFFFFFF)
        -- 0x0003d4b8 ADD
        S.R11 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0003d4bc SB
        do local a = S.R11 + (21)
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
        -- 0x0003d4c0 LW
        S.R9 = S.mem[(S.R18 + (12))] or 0
        -- 0x0003d4c4 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003d4c8 ADD
        S.R8 = BitAnd((S.R18 + S.R9), 0xFFFFFFFF)
        -- 0x0003d4cc ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x0003d4d0 SW
        S.mem[(S.R3 + (240))] = S.R15
        -- 0x0003d4d4 SB
        do local a = S.R8 + (20)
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
        -- 0x0003d4d8 BLT
        do local a = S.R14; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d508 else S.pc = 0x3d4dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d4a8] = 13

EsoDoom.AotBlocks[0x3d4dc] = function(S)
        -- 0x0003d4dc ADDI
        S.R8 = BitAnd((S.R8 + (20)), 0xFFFFFFFF)
        -- 0x0003d4e0 LBU
        do local a = S.R8 + (323); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003d4e4 LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003d4e8 LBU
        do local a = S.R8 + (322); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003d4ec LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003d4f0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003d4f4 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0003d4f8 JAL
        S.R1 = 0x3d4fc
        S.pc = 0x3d29c
        return
end
EsoDoom.AotBlockInsnCounts[0x3d4dc] = 8

EsoDoom.AotBlocks[0x3d4e0] = function(S)
        -- 0x0003d4e0 LBU
        do local a = S.R8 + (323); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003d4e4 LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003d4e8 LBU
        do local a = S.R8 + (322); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003d4ec LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003d4f0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003d4f4 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0003d4f8 JAL
        S.R1 = 0x3d4fc
        S.pc = 0x3d29c
        return
end
EsoDoom.AotBlockInsnCounts[0x3d4e0] = 7

EsoDoom.AotBlocks[0x3d4fc] = function(S)
        -- 0x0003d4fc ADDI
        S.R15 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003d500 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0003d504 BGE
        do local a = S.R24; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3d4e0 else S.pc = 0x3d508 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d4fc] = 3

EsoDoom.AotBlocks[0x3d508] = function(S)
        -- 0x0003d508 ADDI
        S.R10 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0003d50c JAL
        S.R1 = 0x3d510
        S.pc = 0x4a908
        return
end
EsoDoom.AotBlockInsnCounts[0x3d508] = 2

EsoDoom.AotBlocks[0x3d510] = function(S)
        -- 0x0003d510 LW
        S.R15 = S.mem[(S.R3 + (256))] or 0
        -- 0x0003d514 ADDI
        S.R18 = BitAnd((S.R18 + (664)), 0xFFFFFFFF)
        -- 0x0003d518 BLTU
        if S.R18 < S.R15 then S.pc = 0x3d42c else S.pc = 0x3d51c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d510] = 3

EsoDoom.AotBlocks[0x3d514] = function(S)
        -- 0x0003d514 ADDI
        S.R18 = BitAnd((S.R18 + (664)), 0xFFFFFFFF)
        -- 0x0003d518 BLTU
        if S.R18 < S.R15 then S.pc = 0x3d42c else S.pc = 0x3d51c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d514] = 2

EsoDoom.AotBlocks[0x3d51c] = function(S)
        -- 0x0003d51c LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x0003d520 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x0003d524 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x0003d528 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x0003d52c LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x0003d530 LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003d534 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x0003d538 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x0003d53c LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x0003d540 LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003d544 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0003d548 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x0003d54c LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x0003d550 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0003d554 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d51c] = 15

EsoDoom.AotBlocks[0x3d544] = function(S)
        -- 0x0003d544 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0003d548 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x0003d54c LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x0003d550 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0003d554 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d544] = 5

EsoDoom.AotBlocks[0x3d558] = function(S)
        -- 0x0003d558 LW
        S.R11 = S.mem[(S.R3 + (160))] or 0
        -- 0x0003d55c LW
        S.R15 = S.mem[(S.R3 + (444))] or 0
        -- 0x0003d560 LW
        S.R13 = S.mem[(S.R3 + (-64))] or 0
        -- 0x0003d564 SRA
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x0003d568 LW
        S.R14 = S.mem[(S.R3 + (392))] or 0
        -- 0x0003d56c SW
        S.mem[(S.R3 + (76))] = S.R15
        -- 0x0003d570 SW
        S.mem[(S.R3 + (92))] = S.R13
        -- 0x0003d574 SW
        S.mem[(S.R3 + (72))] = S.R14
        -- 0x0003d578 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003d57c ADD
        S.R9 = BitAnd((S.R18 + S.R8), 0xFFFFFFFF)
        -- 0x0003d580 SLLI
        S.R13 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x0003d584 ADDI
        S.R9 = BitAnd((S.R9 + (21)), 0xFFFFFFFF)
        -- 0x0003d588 ADD
        S.R25 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0003d58c LBU
        do local a = S.R9 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003d590 LBU
        do local a = S.R9 + (322); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003d594 SW
        S.mem[(S.R3 + (84))] = S.R14
        -- 0x0003d598 SW
        S.mem[(S.R3 + (80))] = S.R15
        -- 0x0003d59c BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3d5c4 else S.pc = 0x3d5a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d558] = 18

EsoDoom.AotBlocks[0x3d58c] = function(S)
        -- 0x0003d58c LBU
        do local a = S.R9 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003d590 LBU
        do local a = S.R9 + (322); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003d594 SW
        S.mem[(S.R3 + (84))] = S.R14
        -- 0x0003d598 SW
        S.mem[(S.R3 + (80))] = S.R15
        -- 0x0003d59c BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3d5c4 else S.pc = 0x3d5a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d58c] = 5

EsoDoom.AotBlocks[0x3d5a0] = function(S)
        -- 0x0003d5a0 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0003d5a4 BLT
        do local a = S.R12; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d510 else S.pc = 0x3d5a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d5a0] = 2

EsoDoom.AotBlocks[0x3d5a8] = function(S)
        -- 0x0003d5a8 LBU
        do local a = S.R9 + (1); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003d5ac LBU
        do local a = S.R9 + (323); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003d5b0 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0003d5b4 SW
        S.mem[(S.R3 + (84))] = S.R14
        -- 0x0003d5b8 SW
        S.mem[(S.R3 + (80))] = S.R15
        -- 0x0003d5bc ADDI
        S.R25 = BitAnd((S.R25 + (4)), 0xFFFFFFFF)
        -- 0x0003d5c0 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d5a0 else S.pc = 0x3d5c4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d5a8] = 7

EsoDoom.AotBlocks[0x3d5c4] = function(S)
        -- 0x0003d5c4 LW
        S.R15 = S.mem[(S.R3 + (176))] or 0
        -- 0x0003d5c8 LW
        S.R11 = S.mem[(S.R25 + (0))] or 0
        -- 0x0003d5cc LW
        S.R10 = S.mem[(S.R3 + (396))] or 0
        -- 0x0003d5d0 SW
        S.mem[(S.R3 + (88))] = S.R8
        -- 0x0003d5d4 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0003d5d8 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 22), 0xFFFFFFFF)
        -- 0x0003d5dc JAL
        S.R1 = 0x3d5e0
        S.pc = 0x3a3a0
        return
end
EsoDoom.AotBlockInsnCounts[0x3d5c4] = 7

EsoDoom.AotBlocks[0x3d5e0] = function(S)
        -- 0x0003d5e0 LW
        S.R15 = S.mem[(S.R3 + (148))] or 0
        -- 0x0003d5e4 SW
        S.mem[(S.R3 + (68))] = S.R10
        -- 0x0003d5e8 JALR
        do local t = S.R15 + (0); S.R1 = 0x3d5ec; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d5e0] = 3

EsoDoom.AotBlocks[0x3d5f8] = function(S)
        -- 0x0003d5f8 BLT
        do local a = S.R12; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d510 else S.pc = 0x3d5fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d5f8] = 1

EsoDoom.AotBlocks[0x3d5fc] = function(S)
        -- 0x0003d5fc ADDI
        S.R25 = BitAnd((S.R25 + (4)), 0xFFFFFFFF)
        -- 0x0003d600 JAL
        S.pc = 0x3d58c
        return
end
EsoDoom.AotBlockInsnCounts[0x3d5fc] = 2

EsoDoom.AotBlocks[0x3d604] = function(S)
        -- 0x0003d604 LW
        S.R13 = S.mem[(S.R10 + (0))] or 0
        -- 0x0003d608 LW
        S.R17 = S.mem[(S.R3 + (-48))] or 0
        -- 0x0003d60c LW
        S.R28 = S.mem[(S.R13 + (16))] or 0
        -- 0x0003d610 LW
        S.R16 = S.mem[(S.R13 + (24))] or 0
        -- 0x0003d614 LH
        do local a = S.R28 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R6 = h end
        -- 0x0003d618 LW
        S.R7 = S.mem[(S.R3 + (152))] or 0
        -- 0x0003d61c SLLI
        S.R6 = BitAnd((S.R6 * 4), 0xFFFFFFFF)
        -- 0x0003d620 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x0003d624 LW
        S.R31 = S.mem[(S.R13 + (0))] or 0
        -- 0x0003d628 ADD
        S.R17 = BitAnd((S.R17 + S.R6), 0xFFFFFFFF)
        -- 0x0003d62c LW
        S.R30 = S.mem[(S.R13 + (4))] or 0
        -- 0x0003d630 SW
        S.mem[(S.R3 + (-80))] = S.R13
        -- 0x0003d634 SW
        S.mem[(S.R3 + (-92))] = S.R16
        -- 0x0003d638 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0003d63c LW
        S.R11 = S.mem[(S.R17 + (0))] or 0
        -- 0x0003d640 LH
        do local a = S.R16 + (12); local m = a % 4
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
        -- 0x0003d644 LW
        S.R29 = S.mem[(S.R13 + (28))] or 0
        -- 0x0003d648 LW
        S.R5 = S.mem[(S.R31 + (4))] or 0
        -- 0x0003d64c LW
        S.R6 = S.mem[(S.R30 + (4))] or 0
        -- 0x0003d650 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0003d654 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 4), 0xFFFFFFFF)
        -- 0x0003d658 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x0003d65c SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x0003d660 SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x0003d664 SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x0003d668 SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x0003d66c SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x0003d670 SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x0003d674 SW
        S.mem[(S.R3 + (-96))] = S.R29
        -- 0x0003d678 ADD
        S.R14 = BitAnd((S.R14 + S.R7), 0xFFFFFFFF)
        -- 0x0003d67c BEQ
        if S.R5 == S.R6 then S.pc = 0x3d8a8 else S.pc = 0x3d680 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d604] = 31

EsoDoom.AotBlocks[0x3d680] = function(S)
        -- 0x0003d680 LW
        S.R17 = S.mem[(S.R31 + (0))] or 0
        -- 0x0003d684 LW
        S.R11 = S.mem[(S.R30 + (0))] or 0
        -- 0x0003d688 BEQ
        if S.R17 == S.R11 then S.pc = 0x3d840 else S.pc = 0x3d68c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d680] = 3

EsoDoom.AotBlocks[0x3d68c] = function(S)
        -- 0x0003d68c BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d848 else S.pc = 0x3d690 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d68c] = 1

EsoDoom.AotBlocks[0x3d690] = function(S)
        -- 0x0003d690 ADDI
        S.R11 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0003d694 BLT
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d834 else S.pc = 0x3d698 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d690] = 2

EsoDoom.AotBlocks[0x3d698] = function(S)
        -- 0x0003d698 SLLI
        S.R11 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0003d69c ADD
        S.R11 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x0003d6a0 LUI
        S.R14 = 0x4a1000
        -- 0x0003d6a4 SLLI
        S.R11 = BitAnd((S.R11 * 64), 0xFFFFFFFF)
        -- 0x0003d6a8 ADDI
        S.R14 = BitAnd((S.R14 + (1604)), 0xFFFFFFFF)
        -- 0x0003d6ac ADD
        S.R11 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x0003d6b0 LW
        S.R14 = S.mem[(S.R10 + (4))] or 0
        -- 0x0003d6b4 LW
        S.R6 = S.mem[(S.R10 + (20))] or 0
        -- 0x0003d6b8 LW
        S.R13 = S.mem[(S.R13 + (20))] or 0
        -- 0x0003d6bc SUB
        S.R14 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0003d6c0 MUL
        do local a = S.R14; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0003d6c4 LW
        S.R31 = S.mem[(S.R10 + (40))] or 0
        -- 0x0003d6c8 LW
        S.R5 = S.mem[(S.R10 + (12))] or 0
        -- 0x0003d6cc LW
        S.R30 = S.mem[(S.R10 + (36))] or 0
        -- 0x0003d6d0 LW
        S.R17 = S.mem[(S.R10 + (44))] or 0
        -- 0x0003d6d4 LHU
        do local a = S.R13 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R13 = h end
        -- 0x0003d6d8 SW
        S.mem[(S.R3 + (416))] = S.R31
        -- 0x0003d6dc ADD
        S.R14 = BitAnd((S.R14 + S.R5), 0xFFFFFFFF)
        -- 0x0003d6e0 SW
        S.mem[(S.R3 + (412))] = S.R30
        -- 0x0003d6e4 SW
        S.mem[(S.R3 + (264))] = S.R11
        -- 0x0003d6e8 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x10)
        -- 0x0003d6ec SW
        S.mem[(S.R3 + (408))] = S.R14
        -- 0x0003d6f0 SW
        S.mem[(S.R3 + (328))] = S.R6
        -- 0x0003d6f4 SW
        S.mem[(S.R3 + (260))] = S.R17
        -- 0x0003d6f8 LW
        S.R11 = S.mem[(S.R3 + (180))] or 0
        -- 0x0003d6fc BEQ
        if S.R13 == S.R0 then S.pc = 0x3d890 else S.pc = 0x3d700 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d698] = 26

EsoDoom.AotBlocks[0x3d6b0] = function(S)
        -- 0x0003d6b0 LW
        S.R14 = S.mem[(S.R10 + (4))] or 0
        -- 0x0003d6b4 LW
        S.R6 = S.mem[(S.R10 + (20))] or 0
        -- 0x0003d6b8 LW
        S.R13 = S.mem[(S.R13 + (20))] or 0
        -- 0x0003d6bc SUB
        S.R14 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0003d6c0 MUL
        do local a = S.R14; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0003d6c4 LW
        S.R31 = S.mem[(S.R10 + (40))] or 0
        -- 0x0003d6c8 LW
        S.R5 = S.mem[(S.R10 + (12))] or 0
        -- 0x0003d6cc LW
        S.R30 = S.mem[(S.R10 + (36))] or 0
        -- 0x0003d6d0 LW
        S.R17 = S.mem[(S.R10 + (44))] or 0
        -- 0x0003d6d4 LHU
        do local a = S.R13 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R13 = h end
        -- 0x0003d6d8 SW
        S.mem[(S.R3 + (416))] = S.R31
        -- 0x0003d6dc ADD
        S.R14 = BitAnd((S.R14 + S.R5), 0xFFFFFFFF)
        -- 0x0003d6e0 SW
        S.mem[(S.R3 + (412))] = S.R30
        -- 0x0003d6e4 SW
        S.mem[(S.R3 + (264))] = S.R11
        -- 0x0003d6e8 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x10)
        -- 0x0003d6ec SW
        S.mem[(S.R3 + (408))] = S.R14
        -- 0x0003d6f0 SW
        S.mem[(S.R3 + (328))] = S.R6
        -- 0x0003d6f4 SW
        S.mem[(S.R3 + (260))] = S.R17
        -- 0x0003d6f8 LW
        S.R11 = S.mem[(S.R3 + (180))] or 0
        -- 0x0003d6fc BEQ
        if S.R13 == S.R0 then S.pc = 0x3d890 else S.pc = 0x3d700 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d6b0] = 20

EsoDoom.AotBlocks[0x3d700] = function(S)
        -- 0x0003d700 LW
        S.R10 = S.mem[(S.R16 + (0))] or 0
        -- 0x0003d704 LW
        S.R13 = S.mem[(S.R29 + (0))] or 0
        -- 0x0003d708 BGE
        do local a = S.R13; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3d710 else S.pc = 0x3d70c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d700] = 3

EsoDoom.AotBlocks[0x3d70c] = function(S)
        -- 0x0003d70c ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003d710 LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003d714 LW
        S.R10 = S.mem[(S.R3 + (-24))] or 0
        -- 0x0003d718 SLLI
        S.R16 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x0003d71c SW
        S.mem[(S.R3 + (72))] = S.R13
        -- 0x0003d720 ADD
        S.R10 = BitAnd((S.R10 + S.R16), 0xFFFFFFFF)
        -- 0x0003d724 LW
        S.R10 = S.mem[(S.R10 + (0))] or 0
        -- 0x0003d728 ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0003d72c SUB
        S.R11 = BitAnd((S.R13 - S.R11), 0xFFFFFFFF)
        -- 0x0003d730 LW
        S.R13 = S.mem[(S.R28 + (4))] or 0
        -- 0x0003d734 LW
        S.R10 = S.mem[(S.R3 + (220))] or 0
        -- 0x0003d738 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x0003d73c SW
        S.mem[(S.R3 + (72))] = S.R13
        -- 0x0003d740 BEQ
        if S.R10 == S.R0 then S.pc = 0x3d748 else S.pc = 0x3d744 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d70c] = 14

EsoDoom.AotBlocks[0x3d710] = function(S)
        -- 0x0003d710 LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003d714 LW
        S.R10 = S.mem[(S.R3 + (-24))] or 0
        -- 0x0003d718 SLLI
        S.R16 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x0003d71c SW
        S.mem[(S.R3 + (72))] = S.R13
        -- 0x0003d720 ADD
        S.R10 = BitAnd((S.R10 + S.R16), 0xFFFFFFFF)
        -- 0x0003d724 LW
        S.R10 = S.mem[(S.R10 + (0))] or 0
        -- 0x0003d728 ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0003d72c SUB
        S.R11 = BitAnd((S.R13 - S.R11), 0xFFFFFFFF)
        -- 0x0003d730 LW
        S.R13 = S.mem[(S.R28 + (4))] or 0
        -- 0x0003d734 LW
        S.R10 = S.mem[(S.R3 + (220))] or 0
        -- 0x0003d738 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x0003d73c SW
        S.mem[(S.R3 + (72))] = S.R13
        -- 0x0003d740 BEQ
        if S.R10 == S.R0 then S.pc = 0x3d748 else S.pc = 0x3d744 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d710] = 13

EsoDoom.AotBlocks[0x3d730] = function(S)
        -- 0x0003d730 LW
        S.R13 = S.mem[(S.R28 + (4))] or 0
        -- 0x0003d734 LW
        S.R10 = S.mem[(S.R3 + (220))] or 0
        -- 0x0003d738 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x0003d73c SW
        S.mem[(S.R3 + (72))] = S.R13
        -- 0x0003d740 BEQ
        if S.R10 == S.R0 then S.pc = 0x3d748 else S.pc = 0x3d744 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d730] = 5

EsoDoom.AotBlocks[0x3d744] = function(S)
        -- 0x0003d744 SW
        S.mem[(S.R3 + (92))] = S.R10
        -- 0x0003d748 SW
        S.mem[(S.R3 + (88))] = S.R15
        -- 0x0003d74c BLT
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d86c else S.pc = 0x3d750 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d744] = 3

EsoDoom.AotBlocks[0x3d748] = function(S)
        -- 0x0003d748 SW
        S.mem[(S.R3 + (88))] = S.R15
        -- 0x0003d74c BLT
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d86c else S.pc = 0x3d750 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d748] = 2

EsoDoom.AotBlocks[0x3d750] = function(S)
        -- 0x0003d750 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x0003d754 ADDI
        S.R9 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003d758 LUI
        S.R12 = 0x8000
        -- 0x0003d75c SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x0003d760 SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x0003d764 SW
        S.mem[(S.R2 + (40))] = S.R24
        -- 0x0003d768 SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x0003d76c SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x0003d770 ADDI
        S.R25 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0003d774 JAL
        S.pc = 0x3d7e8
        return
end
EsoDoom.AotBlockInsnCounts[0x3d750] = 10

EsoDoom.AotBlocks[0x3d778] = function(S)
        -- 0x0003d778 JAL
        S.R1 = 0x3d77c
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3d778] = 1

EsoDoom.AotBlocks[0x3d77c] = function(S)
        -- 0x0003d77c SUB
        S.R15 = BitAnd((S.R21 - S.R10), 0xFFFFFFFF)
        -- 0x0003d780 SW
        S.mem[(S.R3 + (404))] = S.R15
        -- 0x0003d784 LW
        S.R15 = S.mem[(S.R3 + (408))] or 0
        -- 0x0003d788 ADDI
        S.R12 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003d78c LW
        S.R13 = S.mem[(S.R3 + (88))] or 0
        -- 0x0003d790 DIVU
        do local a = S.R12; local b = S.R15; local r
          if b == 0 then r = 0xFFFFFFFF
          else r = math.floor(a / b) end
          S.R15 = r end
        -- 0x0003d794 LW
        S.R14 = S.mem[(S.R3 + (260))] or 0
        -- 0x0003d798 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0003d79c LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003d7a0 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003d7a4 LH
        do local a = S.R14 + (0); local m = a % 4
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
        -- 0x0003d7a8 SW
        S.mem[(S.R3 + (76))] = S.R15
        -- 0x0003d7ac JAL
        S.R1 = 0x3d7b0
        S.pc = 0x3a3a0
        return
end
EsoDoom.AotBlockInsnCounts[0x3d77c] = 13

EsoDoom.AotBlocks[0x3d7b0] = function(S)
        -- 0x0003d7b0 ADDI
        S.R10 = BitAnd((S.R10 + (-3)), 0xFFFFFFFF)
        -- 0x0003d7b4 JAL
        S.R1 = 0x3d7b8
        S.pc = 0x3ec1c
        return
end
EsoDoom.AotBlockInsnCounts[0x3d7b0] = 2

EsoDoom.AotBlocks[0x3d7b8] = function(S)
        -- 0x0003d7b8 LW
        S.R15 = S.mem[(S.R3 + (88))] or 0
        -- 0x0003d7bc LW
        S.R17 = S.mem[(S.R3 + (260))] or 0
        -- 0x0003d7c0 LW
        S.R14 = S.mem[(S.R3 + (408))] or 0
        -- 0x0003d7c4 SLLI
        S.R13 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003d7c8 ADD
        S.R13 = BitAnd((S.R17 + S.R13), 0xFFFFFFFF)
        -- 0x0003d7cc LW
        S.R6 = S.mem[(S.R3 + (328))] or 0
        -- 0x0003d7d0 SH
        do local a = S.R13 + (0)
          local v = S.R25; local m = a % 4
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
        -- 0x0003d7d4 ADD
        S.R14 = BitAnd((S.R14 + S.R6), 0xFFFFFFFF)
        -- 0x0003d7d8 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003d7dc SW
        S.mem[(S.R3 + (408))] = S.R14
        -- 0x0003d7e0 SW
        S.mem[(S.R3 + (88))] = S.R15
        -- 0x0003d7e4 BLT
        do local a = S.R9; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d854 else S.pc = 0x3d7e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d7b8] = 12

EsoDoom.AotBlocks[0x3d7d4] = function(S)
        -- 0x0003d7d4 ADD
        S.R14 = BitAnd((S.R14 + S.R6), 0xFFFFFFFF)
        -- 0x0003d7d8 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003d7dc SW
        S.mem[(S.R3 + (408))] = S.R14
        -- 0x0003d7e0 SW
        S.mem[(S.R3 + (88))] = S.R15
        -- 0x0003d7e4 BLT
        do local a = S.R9; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d854 else S.pc = 0x3d7e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d7d4] = 5

EsoDoom.AotBlocks[0x3d7e8] = function(S)
        -- 0x0003d7e8 SLLI
        S.R13 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003d7ec ADD
        S.R13 = BitAnd((S.R17 + S.R13), 0xFFFFFFFF)
        -- 0x0003d7f0 LH
        do local a = S.R13 + (0); local m = a % 4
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
        -- 0x0003d7f4 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0003d7f8 BEQ
        if S.R13 == S.R25 then S.pc = 0x3d7d4 else S.pc = 0x3d7fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d7e8] = 5

EsoDoom.AotBlocks[0x3d7fc] = function(S)
        -- 0x0003d7fc LW
        S.R13 = S.mem[(S.R3 + (220))] or 0
        -- 0x0003d800 LW
        S.R10 = S.mem[(S.R3 + (72))] or 0
        -- 0x0003d804 LW
        S.R21 = S.mem[(S.R3 + (204))] or 0
        -- 0x0003d808 BNE
        if S.R13 ~= S.R0 then S.pc = 0x3d778 else S.pc = 0x3d80c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d7fc] = 4

EsoDoom.AotBlocks[0x3d80c] = function(S)
        -- 0x0003d80c SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 12), 0xFFFFFFFF)
        -- 0x0003d810 ADDI
        S.R17 = BitAnd((S.R0 + (47)), 0xFFFFFFFF)
        -- 0x0003d814 LW
        S.R13 = S.mem[(S.R3 + (264))] or 0
        -- 0x0003d818 BGEU
        if S.R17 >= S.R14 then S.pc = 0x3d820 else S.pc = 0x3d81c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d80c] = 4

EsoDoom.AotBlocks[0x3d81c] = function(S)
        -- 0x0003d81c ADDI
        S.R14 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0003d820 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0003d824 ADD
        S.R14 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0003d828 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x0003d82c SW
        S.mem[(S.R3 + (92))] = S.R14
        -- 0x0003d830 JAL
        S.pc = 0x3d778
        return
end
EsoDoom.AotBlockInsnCounts[0x3d81c] = 6

EsoDoom.AotBlocks[0x3d820] = function(S)
        -- 0x0003d820 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0003d824 ADD
        S.R14 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0003d828 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x0003d82c SW
        S.mem[(S.R3 + (92))] = S.R14
        -- 0x0003d830 JAL
        S.pc = 0x3d778
        return
end
EsoDoom.AotBlockInsnCounts[0x3d820] = 5

EsoDoom.AotBlocks[0x3d834] = function(S)
        -- 0x0003d834 LUI
        S.R11 = 0x4a2000
        -- 0x0003d838 ADDI
        S.R11 = BitAnd((S.R11 + (388)), 0xFFFFFFFF)
        -- 0x0003d83c JAL
        S.pc = 0x3d6b0
        return
end
EsoDoom.AotBlockInsnCounts[0x3d834] = 3

EsoDoom.AotBlocks[0x3d840] = function(S)
        -- 0x0003d840 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0003d844 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3d690 else S.pc = 0x3d848 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d840] = 2

EsoDoom.AotBlocks[0x3d848] = function(S)
        -- 0x0003d848 LUI
        S.R11 = 0x4a1000
        -- 0x0003d84c ADDI
        S.R11 = BitAnd((S.R11 + (1604)), 0xFFFFFFFF)
        -- 0x0003d850 JAL
        S.pc = 0x3d6b0
        return
end
EsoDoom.AotBlockInsnCounts[0x3d848] = 3

EsoDoom.AotBlocks[0x3d854] = function(S)
        -- 0x0003d854 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x0003d858 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x0003d85c LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x0003d860 LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003d864 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x0003d868 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x0003d86c LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0003d870 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x0003d874 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x0003d878 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x0003d87c LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x0003d880 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x0003d884 LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003d888 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0003d88c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d854] = 15

EsoDoom.AotBlocks[0x3d86c] = function(S)
        -- 0x0003d86c LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0003d870 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x0003d874 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x0003d878 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x0003d87c LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x0003d880 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x0003d884 LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003d888 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0003d88c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d86c] = 9

EsoDoom.AotBlocks[0x3d890] = function(S)
        -- 0x0003d890 LW
        S.R10 = S.mem[(S.R16 + (4))] or 0
        -- 0x0003d894 LW
        S.R13 = S.mem[(S.R29 + (4))] or 0
        -- 0x0003d898 BGE
        do local a = S.R10; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3d8a0 else S.pc = 0x3d89c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d890] = 3

EsoDoom.AotBlocks[0x3d89c] = function(S)
        -- 0x0003d89c ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003d8a0 SUB
        S.R11 = BitAnd((S.R13 - S.R11), 0xFFFFFFFF)
        -- 0x0003d8a4 JAL
        S.pc = 0x3d730
        return
end
EsoDoom.AotBlockInsnCounts[0x3d89c] = 3

EsoDoom.AotBlocks[0x3d8a0] = function(S)
        -- 0x0003d8a0 SUB
        S.R11 = BitAnd((S.R13 - S.R11), 0xFFFFFFFF)
        -- 0x0003d8a4 JAL
        S.pc = 0x3d730
        return
end
EsoDoom.AotBlockInsnCounts[0x3d8a0] = 2

EsoDoom.AotBlocks[0x3d8a8] = function(S)
        -- 0x0003d8a8 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0003d8ac JAL
        S.pc = 0x3d68c
        return
end
EsoDoom.AotBlockInsnCounts[0x3d8a8] = 2

EsoDoom.AotBlocks[0x3d8b0] = function(S)
        -- 0x0003d8b0 LW
        S.R15 = S.mem[(S.R3 + (352))] or 0
        -- 0x0003d8b4 LW
        S.R14 = S.mem[(S.R3 + (348))] or 0
        -- 0x0003d8b8 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3dc70 else S.pc = 0x3d8bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d8b0] = 3

EsoDoom.AotBlocks[0x3d8bc] = function(S)
        -- 0x0003d8bc ADDI
        S.R2 = BitAnd((S.R2 + (-96)), 0xFFFFFFFF)
        -- 0x0003d8c0 SW
        S.mem[(S.R2 + (72))] = S.R20
        -- 0x0003d8c4 SW
        S.mem[(S.R2 + (48))] = S.R26
        -- 0x0003d8c8 LUI
        S.R20 = 0x1000
        -- 0x0003d8cc SW
        S.mem[(S.R2 + (44))] = S.R27
        -- 0x0003d8d0 ADDI
        S.R13 = BitAnd((S.R20 + (-1)), 0xFFFFFFFF)
        -- 0x0003d8d4 SW
        S.mem[(S.R2 + (88))] = S.R8
        -- 0x0003d8d8 SW
        S.mem[(S.R2 + (84))] = S.R9
        -- 0x0003d8dc SW
        S.mem[(S.R2 + (64))] = S.R22
        -- 0x0003d8e0 LUI
        S.R14 = 0x4a2000
        -- 0x0003d8e4 LUI
        S.R22 = 0x78000
        -- 0x0003d8e8 LW
        S.R8 = S.mem[(S.R3 + (280))] or 0
        -- 0x0003d8ec LW
        S.R9 = S.mem[(S.R3 + (272))] or 0
        -- 0x0003d8f0 SW
        S.mem[(S.R2 + (80))] = S.R18
        -- 0x0003d8f4 SW
        S.mem[(S.R2 + (76))] = S.R19
        -- 0x0003d8f8 LUI
        S.R18 = 0x4a8000
        -- 0x0003d8fc LUI
        S.R19 = 0x4a8000
        -- 0x0003d900 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x0003d904 ADDI
        S.R14 = BitAnd((S.R14 + (580)), 0xFFFFFFFF)
        -- 0x0003d908 ADDI
        S.R13 = BitAnd((S.R22 + (-1292)), 0xFFFFFFFF)
        -- 0x0003d90c SW
        S.mem[(S.R2 + (68))] = S.R21
        -- 0x0003d910 SW
        S.mem[(S.R2 + (60))] = S.R23
        -- 0x0003d914 SW
        S.mem[(S.R2 + (56))] = S.R24
        -- 0x0003d918 SW
        S.mem[(S.R2 + (52))] = S.R25
        -- 0x0003d91c SW
        S.mem[(S.R2 + (92))] = S.R1
        -- 0x0003d920 ADDI
        S.R19 = BitAnd((S.R19 + (-248)), 0xFFFFFFFF)
        -- 0x0003d924 ADDI
        S.R18 = BitAnd((S.R18 + (392)), 0xFFFFFFFF)
        -- 0x0003d928 SW
        S.mem[(S.R2 + (20))] = S.R13
        -- 0x0003d92c SW
        S.mem[(S.R2 + (24))] = S.R14
        -- 0x0003d930 SLLI
        S.R14 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003d934 ADD
        S.R13 = BitAnd((S.R19 + S.R14), 0xFFFFFFFF)
        -- 0x0003d938 LH
        do local a = S.R13 + (0); local m = a % 4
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
        -- 0x0003d93c LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003d940 ADD
        S.R8 = BitAnd((S.R8 + S.R13), 0xFFFFFFFF)
        -- 0x0003d944 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 12), 0xFFFFFFFF)
        -- 0x0003d948 BLT
        do local a = S.R11; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d950 else S.pc = 0x3d94c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d8bc] = 36

EsoDoom.AotBlocks[0x3d910] = function(S)
        -- 0x0003d910 SW
        S.mem[(S.R2 + (60))] = S.R23
        -- 0x0003d914 SW
        S.mem[(S.R2 + (56))] = S.R24
        -- 0x0003d918 SW
        S.mem[(S.R2 + (52))] = S.R25
        -- 0x0003d91c SW
        S.mem[(S.R2 + (92))] = S.R1
        -- 0x0003d920 ADDI
        S.R19 = BitAnd((S.R19 + (-248)), 0xFFFFFFFF)
        -- 0x0003d924 ADDI
        S.R18 = BitAnd((S.R18 + (392)), 0xFFFFFFFF)
        -- 0x0003d928 SW
        S.mem[(S.R2 + (20))] = S.R13
        -- 0x0003d92c SW
        S.mem[(S.R2 + (24))] = S.R14
        -- 0x0003d930 SLLI
        S.R14 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003d934 ADD
        S.R13 = BitAnd((S.R19 + S.R14), 0xFFFFFFFF)
        -- 0x0003d938 LH
        do local a = S.R13 + (0); local m = a % 4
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
        -- 0x0003d93c LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003d940 ADD
        S.R8 = BitAnd((S.R8 + S.R13), 0xFFFFFFFF)
        -- 0x0003d944 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 12), 0xFFFFFFFF)
        -- 0x0003d948 BLT
        do local a = S.R11; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d950 else S.pc = 0x3d94c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d910] = 15

EsoDoom.AotBlocks[0x3d930] = function(S)
        -- 0x0003d930 SLLI
        S.R14 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003d934 ADD
        S.R13 = BitAnd((S.R19 + S.R14), 0xFFFFFFFF)
        -- 0x0003d938 LH
        do local a = S.R13 + (0); local m = a % 4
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
        -- 0x0003d93c LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003d940 ADD
        S.R8 = BitAnd((S.R8 + S.R13), 0xFFFFFFFF)
        -- 0x0003d944 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 12), 0xFFFFFFFF)
        -- 0x0003d948 BLT
        do local a = S.R11; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d950 else S.pc = 0x3d94c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d930] = 7

EsoDoom.AotBlocks[0x3d94c] = function(S)
        -- 0x0003d94c ADDI
        S.R8 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0003d950 LW
        S.R13 = S.mem[(S.R3 + (380))] or 0
        -- 0x0003d954 ADD
        S.R14 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0003d958 LH
        do local a = S.R14 + (0); local m = a % 4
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
        -- 0x0003d95c BEQ
        if S.R13 == S.R0 then S.pc = 0x3d984 else S.pc = 0x3d960 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d94c] = 5

EsoDoom.AotBlocks[0x3d950] = function(S)
        -- 0x0003d950 LW
        S.R13 = S.mem[(S.R3 + (380))] or 0
        -- 0x0003d954 ADD
        S.R14 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0003d958 LH
        do local a = S.R14 + (0); local m = a % 4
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
        -- 0x0003d95c BEQ
        if S.R13 == S.R0 then S.pc = 0x3d984 else S.pc = 0x3d960 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d950] = 4

EsoDoom.AotBlocks[0x3d960] = function(S)
        -- 0x0003d960 ADDI
        S.R13 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x0003d964 ADDI
        S.R10 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0003d968 BLT
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d970 else S.pc = 0x3d96c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d960] = 3

EsoDoom.AotBlocks[0x3d96c] = function(S)
        -- 0x0003d96c ADDI
        S.R13 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0003d970 BLT
        do local a = S.R13; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d984 else S.pc = 0x3d974 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d96c] = 2

EsoDoom.AotBlocks[0x3d970] = function(S)
        -- 0x0003d970 BLT
        do local a = S.R13; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d984 else S.pc = 0x3d974 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d970] = 1

EsoDoom.AotBlocks[0x3d974] = function(S)
        -- 0x0003d974 LW
        S.R16 = S.mem[(S.R3 + (248))] or 0
        -- 0x0003d978 ADD
        S.R16 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x0003d97c SB
        do local a = S.R16 + (21)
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
        -- 0x0003d980 SB
        do local a = S.R16 + (343)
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
        -- 0x0003d984 SRAI
        S.R9 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 12), 0xFFFFFFFF)
        -- 0x0003d988 BLT
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d990 else S.pc = 0x3d98c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d974] = 6

EsoDoom.AotBlocks[0x3d984] = function(S)
        -- 0x0003d984 SRAI
        S.R9 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 12), 0xFFFFFFFF)
        -- 0x0003d988 BLT
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d990 else S.pc = 0x3d98c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d984] = 2

EsoDoom.AotBlocks[0x3d98c] = function(S)
        -- 0x0003d98c ADDI
        S.R9 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0003d990 LW
        S.R13 = S.mem[(S.R3 + (384))] or 0
        -- 0x0003d994 BEQ
        if S.R13 == S.R0 then S.pc = 0x3d9bc else S.pc = 0x3d998 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d98c] = 3

EsoDoom.AotBlocks[0x3d990] = function(S)
        -- 0x0003d990 LW
        S.R13 = S.mem[(S.R3 + (384))] or 0
        -- 0x0003d994 BEQ
        if S.R13 == S.R0 then S.pc = 0x3d9bc else S.pc = 0x3d998 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d990] = 2

EsoDoom.AotBlocks[0x3d998] = function(S)
        -- 0x0003d998 ADDI
        S.R13 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0003d99c ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0003d9a0 BLT
        do local a = S.R11; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d9a8 else S.pc = 0x3d9a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d998] = 3

EsoDoom.AotBlocks[0x3d9a4] = function(S)
        -- 0x0003d9a4 ADDI
        S.R13 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0003d9a8 BLT
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d9bc else S.pc = 0x3d9ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d9a4] = 2

EsoDoom.AotBlocks[0x3d9a8] = function(S)
        -- 0x0003d9a8 BLT
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d9bc else S.pc = 0x3d9ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d9a8] = 1

EsoDoom.AotBlocks[0x3d9ac] = function(S)
        -- 0x0003d9ac LW
        S.R11 = S.mem[(S.R3 + (252))] or 0
        -- 0x0003d9b0 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0003d9b4 SB
        do local a = S.R11 + (21)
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
        -- 0x0003d9b8 SB
        do local a = S.R11 + (343)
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
        -- 0x0003d9bc LW
        S.R14 = S.mem[(S.R3 + (388))] or 0
        -- 0x0003d9c0 BNE
        if S.R14 ~= S.R0 then S.pc = 0x3db68 else S.pc = 0x3d9c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d9ac] = 6

EsoDoom.AotBlocks[0x3d9bc] = function(S)
        -- 0x0003d9bc LW
        S.R14 = S.mem[(S.R3 + (388))] or 0
        -- 0x0003d9c0 BNE
        if S.R14 ~= S.R0 then S.pc = 0x3db68 else S.pc = 0x3d9c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d9bc] = 2

EsoDoom.AotBlocks[0x3d9c4] = function(S)
        -- 0x0003d9c4 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003d9c8 LW
        S.R10 = S.mem[(S.R3 + (364))] or 0
        -- 0x0003d9cc BNE
        if S.R10 ~= S.R0 then S.pc = 0x3db24 else S.pc = 0x3d9d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d9c4] = 3

EsoDoom.AotBlocks[0x3d9c8] = function(S)
        -- 0x0003d9c8 LW
        S.R10 = S.mem[(S.R3 + (364))] or 0
        -- 0x0003d9cc BNE
        if S.R10 ~= S.R0 then S.pc = 0x3db24 else S.pc = 0x3d9d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d9c8] = 2

EsoDoom.AotBlocks[0x3d9d0] = function(S)
        -- 0x0003d9d0 LW
        S.R10 = S.mem[(S.R3 + (372))] or 0
        -- 0x0003d9d4 BEQ
        if S.R10 == S.R0 then S.pc = 0x3db08 else S.pc = 0x3d9d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d9d0] = 2

EsoDoom.AotBlocks[0x3d9d8] = function(S)
        -- 0x0003d9d8 LW
        S.R13 = S.mem[(S.R3 + (296))] or 0
        -- 0x0003d9dc LW
        S.R16 = S.mem[(S.R3 + (288))] or 0
        -- 0x0003d9e0 SLLI
        S.R14 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003d9e4 ADD
        S.R16 = BitAnd((S.R16 + S.R13), 0xFFFFFFFF)
        -- 0x0003d9e8 SW
        S.mem[(S.R3 + (296))] = S.R16
        -- 0x0003d9ec ADD
        S.R16 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0003d9f0 LH
        do local a = S.R16 + (0); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R16 = h end
        -- 0x0003d9f4 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 12), 0xFFFFFFFF)
        -- 0x0003d9f8 BLT
        do local a = S.R13; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3da00 else S.pc = 0x3d9fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d9d8] = 9

EsoDoom.AotBlocks[0x3d9fc] = function(S)
        -- 0x0003d9fc ADDI
        S.R13 = BitAnd((S.R16 + (-1)), 0xFFFFFFFF)
        -- 0x0003da00 BGE
        do local a = S.R13; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3dc2c else S.pc = 0x3da04 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d9fc] = 2

EsoDoom.AotBlocks[0x3da00] = function(S)
        -- 0x0003da00 BGE
        do local a = S.R13; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3dc2c else S.pc = 0x3da04 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3da00] = 1

EsoDoom.AotBlocks[0x3da04] = function(S)
        -- 0x0003da04 ADD
        S.R14 = BitAnd((S.R19 + S.R14), 0xFFFFFFFF)
        -- 0x0003da08 ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x0003da0c SH
        do local a = S.R14 + (0)
          local v = S.R8; local m = a % 4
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
        -- 0x0003da10 LW
        S.R10 = S.mem[(S.R3 + (368))] or 0
        -- 0x0003da14 BEQ
        if S.R10 == S.R0 then S.pc = 0x3daec else S.pc = 0x3da18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3da04] = 5

EsoDoom.AotBlocks[0x3da10] = function(S)
        -- 0x0003da10 LW
        S.R10 = S.mem[(S.R3 + (368))] or 0
        -- 0x0003da14 BEQ
        if S.R10 == S.R0 then S.pc = 0x3daec else S.pc = 0x3da18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3da10] = 2

EsoDoom.AotBlocks[0x3da18] = function(S)
        -- 0x0003da18 LW
        S.R8 = S.mem[(S.R3 + (292))] or 0
        -- 0x0003da1c LW
        S.R13 = S.mem[(S.R3 + (284))] or 0
        -- 0x0003da20 SLLI
        S.R14 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003da24 ADD
        S.R13 = BitAnd((S.R13 + S.R8), 0xFFFFFFFF)
        -- 0x0003da28 SW
        S.mem[(S.R3 + (292))] = S.R13
        -- 0x0003da2c LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003da30 ADD
        S.R13 = BitAnd((S.R19 + S.R14), 0xFFFFFFFF)
        -- 0x0003da34 LH
        do local a = S.R13 + (0); local m = a % 4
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
        -- 0x0003da38 ADD
        S.R8 = BitAnd((S.R8 + S.R16), 0xFFFFFFFF)
        -- 0x0003da3c SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 12), 0xFFFFFFFF)
        -- 0x0003da40 BLT
        do local a = S.R13; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3da48 else S.pc = 0x3da44 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3da18] = 11

EsoDoom.AotBlocks[0x3da44] = function(S)
        -- 0x0003da44 ADDI
        S.R8 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0003da48 BGE
        do local a = S.R9; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3dbf0 else S.pc = 0x3da4c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3da44] = 2

EsoDoom.AotBlocks[0x3da48] = function(S)
        -- 0x0003da48 BGE
        do local a = S.R9; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3dbf0 else S.pc = 0x3da4c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3da48] = 1

EsoDoom.AotBlocks[0x3da4c] = function(S)
        -- 0x0003da4c ADD
        S.R14 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0003da50 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0003da54 SH
        do local a = S.R14 + (0)
          local v = S.R9; local m = a % 4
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
        -- 0x0003da58 LW
        S.R14 = S.mem[(S.R3 + (376))] or 0
        -- 0x0003da5c BEQ
        if S.R14 == S.R0 then S.pc = 0x3da70 else S.pc = 0x3da60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3da4c] = 5

EsoDoom.AotBlocks[0x3da58] = function(S)
        -- 0x0003da58 LW
        S.R14 = S.mem[(S.R3 + (376))] or 0
        -- 0x0003da5c BEQ
        if S.R14 == S.R0 then S.pc = 0x3da70 else S.pc = 0x3da60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3da58] = 2

EsoDoom.AotBlocks[0x3da60] = function(S)
        -- 0x0003da60 LW
        S.R14 = S.mem[(S.R3 + (260))] or 0
        -- 0x0003da64 SLLI
        S.R13 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003da68 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003da6c SH
        do local a = S.R14 + (0)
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
        -- 0x0003da70 LW
        S.R14 = S.mem[(S.R3 + (332))] or 0
        -- 0x0003da74 LW
        S.R11 = S.mem[(S.R3 + (328))] or 0
        -- 0x0003da78 LW
        S.R8 = S.mem[(S.R3 + (280))] or 0
        -- 0x0003da7c LW
        S.R13 = S.mem[(S.R3 + (276))] or 0
        -- 0x0003da80 LW
        S.R9 = S.mem[(S.R3 + (272))] or 0
        -- 0x0003da84 ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x0003da88 LW
        S.R11 = S.mem[(S.R3 + (268))] or 0
        -- 0x0003da8c ADD
        S.R8 = BitAnd((S.R8 + S.R13), 0xFFFFFFFF)
        -- 0x0003da90 LW
        S.R13 = S.mem[(S.R3 + (348))] or 0
        -- 0x0003da94 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003da98 ADD
        S.R9 = BitAnd((S.R9 + S.R11), 0xFFFFFFFF)
        -- 0x0003da9c SW
        S.mem[(S.R3 + (352))] = S.R15
        -- 0x0003daa0 SW
        S.mem[(S.R3 + (332))] = S.R14
        -- 0x0003daa4 SW
        S.mem[(S.R3 + (280))] = S.R8
        -- 0x0003daa8 SW
        S.mem[(S.R3 + (272))] = S.R9
        -- 0x0003daac BLT
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d930 else S.pc = 0x3dab0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3da60] = 20

EsoDoom.AotBlocks[0x3da70] = function(S)
        -- 0x0003da70 LW
        S.R14 = S.mem[(S.R3 + (332))] or 0
        -- 0x0003da74 LW
        S.R11 = S.mem[(S.R3 + (328))] or 0
        -- 0x0003da78 LW
        S.R8 = S.mem[(S.R3 + (280))] or 0
        -- 0x0003da7c LW
        S.R13 = S.mem[(S.R3 + (276))] or 0
        -- 0x0003da80 LW
        S.R9 = S.mem[(S.R3 + (272))] or 0
        -- 0x0003da84 ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x0003da88 LW
        S.R11 = S.mem[(S.R3 + (268))] or 0
        -- 0x0003da8c ADD
        S.R8 = BitAnd((S.R8 + S.R13), 0xFFFFFFFF)
        -- 0x0003da90 LW
        S.R13 = S.mem[(S.R3 + (348))] or 0
        -- 0x0003da94 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003da98 ADD
        S.R9 = BitAnd((S.R9 + S.R11), 0xFFFFFFFF)
        -- 0x0003da9c SW
        S.mem[(S.R3 + (352))] = S.R15
        -- 0x0003daa0 SW
        S.mem[(S.R3 + (332))] = S.R14
        -- 0x0003daa4 SW
        S.mem[(S.R3 + (280))] = S.R8
        -- 0x0003daa8 SW
        S.mem[(S.R3 + (272))] = S.R9
        -- 0x0003daac BLT
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d930 else S.pc = 0x3dab0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3da70] = 16

EsoDoom.AotBlocks[0x3dab0] = function(S)
        -- 0x0003dab0 LW
        S.R1 = S.mem[(S.R2 + (92))] or 0
        -- 0x0003dab4 LW
        S.R8 = S.mem[(S.R2 + (88))] or 0
        -- 0x0003dab8 LW
        S.R9 = S.mem[(S.R2 + (84))] or 0
        -- 0x0003dabc LW
        S.R18 = S.mem[(S.R2 + (80))] or 0
        -- 0x0003dac0 LW
        S.R19 = S.mem[(S.R2 + (76))] or 0
        -- 0x0003dac4 LW
        S.R20 = S.mem[(S.R2 + (72))] or 0
        -- 0x0003dac8 LW
        S.R21 = S.mem[(S.R2 + (68))] or 0
        -- 0x0003dacc LW
        S.R22 = S.mem[(S.R2 + (64))] or 0
        -- 0x0003dad0 LW
        S.R23 = S.mem[(S.R2 + (60))] or 0
        -- 0x0003dad4 LW
        S.R24 = S.mem[(S.R2 + (56))] or 0
        -- 0x0003dad8 LW
        S.R25 = S.mem[(S.R2 + (52))] or 0
        -- 0x0003dadc LW
        S.R26 = S.mem[(S.R2 + (48))] or 0
        -- 0x0003dae0 LW
        S.R27 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003dae4 ADDI
        S.R2 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x0003dae8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3dab0] = 15

EsoDoom.AotBlocks[0x3daec] = function(S)
        -- 0x0003daec LW
        S.R14 = S.mem[(S.R3 + (384))] or 0
        -- 0x0003daf0 BEQ
        if S.R14 == S.R0 then S.pc = 0x3da58 else S.pc = 0x3daf4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3daec] = 2

EsoDoom.AotBlocks[0x3daf4] = function(S)
        -- 0x0003daf4 SLLI
        S.R14 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003daf8 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0003dafc ADD
        S.R14 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0003db00 SH
        do local a = S.R14 + (0)
          local v = S.R9; local m = a % 4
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
        -- 0x0003db04 JAL
        S.pc = 0x3da58
        return
end
EsoDoom.AotBlockInsnCounts[0x3daf4] = 5

EsoDoom.AotBlocks[0x3db08] = function(S)
        -- 0x0003db08 LW
        S.R14 = S.mem[(S.R3 + (380))] or 0
        -- 0x0003db0c BEQ
        if S.R14 == S.R0 then S.pc = 0x3da10 else S.pc = 0x3db10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3db08] = 2

EsoDoom.AotBlocks[0x3db10] = function(S)
        -- 0x0003db10 SLLI
        S.R14 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003db14 ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x0003db18 ADD
        S.R14 = BitAnd((S.R19 + S.R14), 0xFFFFFFFF)
        -- 0x0003db1c SH
        do local a = S.R14 + (0)
          local v = S.R8; local m = a % 4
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
        -- 0x0003db20 JAL
        S.pc = 0x3da10
        return
end
EsoDoom.AotBlockInsnCounts[0x3db10] = 5

EsoDoom.AotBlocks[0x3db24] = function(S)
        -- 0x0003db24 LW
        S.R14 = S.mem[(S.R3 + (324))] or 0
        -- 0x0003db28 SW
        S.mem[(S.R3 + (72))] = S.R14
        -- 0x0003db2c SW
        S.mem[(S.R3 + (84))] = S.R8
        -- 0x0003db30 SW
        S.mem[(S.R3 + (80))] = S.R9
        -- 0x0003db34 JAL
        S.R1 = 0x3db38
        S.pc = 0x3a3a0
        return
end
EsoDoom.AotBlockInsnCounts[0x3db24] = 5

EsoDoom.AotBlocks[0x3db38] = function(S)
        -- 0x0003db38 LW
        S.R15 = S.mem[(S.R3 + (148))] or 0
        -- 0x0003db3c SW
        S.mem[(S.R3 + (68))] = S.R10
        -- 0x0003db40 JALR
        do local t = S.R15 + (0); S.R1 = 0x3db44; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3db38] = 3

EsoDoom.AotBlocks[0x3db68] = function(S)
        -- 0x0003db68 LW
        S.R14 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003db6c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003db70 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003db74 LW
        S.R14 = S.mem[(S.R3 + (344))] or 0
        -- 0x0003db78 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003db7c LW
        S.R11 = S.mem[(S.R3 + (336))] or 0
        -- 0x0003db80 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0003db84 LW
        S.R14 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003db88 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 19), 0xFFFFFFFF)
        -- 0x0003db8c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003db90 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003db94 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003db98 LW
        S.R15 = S.mem[(S.R3 + (340))] or 0
        -- 0x0003db9c SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x0003dba0 JAL
        S.R1 = 0x3dba4
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3db68] = 15

EsoDoom.AotBlocks[0x3dba4] = function(S)
        -- 0x0003dba4 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003dba8 ADDI
        S.R14 = BitAnd((S.R0 + (47)), 0xFFFFFFFF)
        -- 0x0003dbac SUB
        S.R11 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0003dbb0 LW
        S.R10 = S.mem[(S.R3 + (332))] or 0
        -- 0x0003dbb4 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x0003dbb8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 12), 0xFFFFFFFF)
        -- 0x0003dbbc BGEU
        if S.R14 >= S.R15 then S.pc = 0x3dbc4 else S.pc = 0x3dbc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3dba4] = 7

EsoDoom.AotBlocks[0x3dbc0] = function(S)
        -- 0x0003dbc0 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0003dbc4 LW
        S.R13 = S.mem[(S.R3 + (264))] or 0
        -- 0x0003dbc8 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003dbcc DIVU
        do local a = S.R14; local b = S.R10; local r
          if b == 0 then r = 0xFFFFFFFF
          else r = math.floor(a / b) end
          S.R14 = r end
        -- 0x0003dbd0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003dbd4 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0003dbd8 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003dbdc LW
        S.R15 = S.mem[(S.R3 + (352))] or 0
        -- 0x0003dbe0 SW
        S.mem[(S.R3 + (92))] = S.R10
        -- 0x0003dbe4 SW
        S.mem[(S.R3 + (88))] = S.R15
        -- 0x0003dbe8 SW
        S.mem[(S.R3 + (76))] = S.R14
        -- 0x0003dbec JAL
        S.pc = 0x3d9c8
        return
end
EsoDoom.AotBlockInsnCounts[0x3dbc0] = 12

EsoDoom.AotBlocks[0x3dbc4] = function(S)
        -- 0x0003dbc4 LW
        S.R13 = S.mem[(S.R3 + (264))] or 0
        -- 0x0003dbc8 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003dbcc DIVU
        do local a = S.R14; local b = S.R10; local r
          if b == 0 then r = 0xFFFFFFFF
          else r = math.floor(a / b) end
          S.R14 = r end
        -- 0x0003dbd0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003dbd4 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0003dbd8 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003dbdc LW
        S.R15 = S.mem[(S.R3 + (352))] or 0
        -- 0x0003dbe0 SW
        S.mem[(S.R3 + (92))] = S.R10
        -- 0x0003dbe4 SW
        S.mem[(S.R3 + (88))] = S.R15
        -- 0x0003dbe8 SW
        S.mem[(S.R3 + (76))] = S.R14
        -- 0x0003dbec JAL
        S.pc = 0x3d9c8
        return
end
EsoDoom.AotBlockInsnCounts[0x3dbc4] = 11

EsoDoom.AotBlocks[0x3dbf0] = function(S)
        -- 0x0003dbf0 LW
        S.R14 = S.mem[(S.R3 + (316))] or 0
        -- 0x0003dbf4 SW
        S.mem[(S.R2 + (16))] = S.R11
        -- 0x0003dbf8 SW
        S.mem[(S.R3 + (72))] = S.R14
        -- 0x0003dbfc SW
        S.mem[(S.R3 + (84))] = S.R8
        -- 0x0003dc00 SW
        S.mem[(S.R3 + (80))] = S.R9
        -- 0x0003dc04 JAL
        S.R1 = 0x3dc08
        S.pc = 0x3a3a0
        return
end
EsoDoom.AotBlockInsnCounts[0x3dbf0] = 6

EsoDoom.AotBlocks[0x3dc08] = function(S)
        -- 0x0003dc08 LW
        S.R15 = S.mem[(S.R3 + (148))] or 0
        -- 0x0003dc0c SW
        S.mem[(S.R3 + (68))] = S.R10
        -- 0x0003dc10 JALR
        do local t = S.R15 + (0); S.R1 = 0x3dc14; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3dc08] = 3

EsoDoom.AotBlocks[0x3dc2c] = function(S)
        -- 0x0003dc2c LW
        S.R14 = S.mem[(S.R3 + (320))] or 0
        -- 0x0003dc30 SW
        S.mem[(S.R2 + (28))] = S.R11
        -- 0x0003dc34 SW
        S.mem[(S.R3 + (72))] = S.R14
        -- 0x0003dc38 SW
        S.mem[(S.R3 + (80))] = S.R13
        -- 0x0003dc3c SW
        S.mem[(S.R2 + (16))] = S.R13
        -- 0x0003dc40 SW
        S.mem[(S.R3 + (84))] = S.R8
        -- 0x0003dc44 JAL
        S.R1 = 0x3dc48
        S.pc = 0x3a3a0
        return
end
EsoDoom.AotBlockInsnCounts[0x3dc2c] = 7

EsoDoom.AotBlocks[0x3dc48] = function(S)
        -- 0x0003dc48 LW
        S.R15 = S.mem[(S.R3 + (148))] or 0
        -- 0x0003dc4c SW
        S.mem[(S.R3 + (68))] = S.R10
        -- 0x0003dc50 JALR
        do local t = S.R15 + (0); S.R1 = 0x3dc54; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3dc48] = 3

EsoDoom.AotBlocks[0x3dc70] = function(S)
        -- 0x0003dc70 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3dc70] = 1

EsoDoom.AotBlocks[0x3dc74] = function(S)
        -- 0x0003dc74 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x0003dc78 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x0003dc7c LW
        S.R14 = S.mem[(S.R3 + (-100))] or 0
        -- 0x0003dc80 LUI
        S.R15 = 0x49d000
        -- 0x0003dc84 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x0003dc88 ADDI
        S.R15 = BitAnd((S.R15 + (1796)), 0xFFFFFFFF)
        -- 0x0003dc8c BEQ
        if S.R14 == S.R15 then S.pc = 0x3e010 else S.pc = 0x3dc90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3dc74] = 7

EsoDoom.AotBlocks[0x3dc90] = function(S)
        -- 0x0003dc90 SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x0003dc94 LW
        S.R14 = S.mem[(S.R3 + (-80))] or 0
        -- 0x0003dc98 SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x0003dc9c LW
        S.R13 = S.mem[(S.R14 + (20))] or 0
        -- 0x0003dca0 LW
        S.R15 = S.mem[(S.R14 + (12))] or 0
        -- 0x0003dca4 LW
        S.R17 = S.mem[(S.R14 + (16))] or 0
        -- 0x0003dca8 LHU
        do local a = S.R13 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R12 = h end
        -- 0x0003dcac LW
        S.R16 = S.mem[(S.R3 + (356))] or 0
        -- 0x0003dcb0 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x0003dcb4 ORI
        S.R12 = BitAnd(EsoDoom.BitOr(S.R12, 0x100), 0xFFFFFFFF)
        -- 0x0003dcb8 SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x0003dcbc SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x0003dcc0 SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x0003dcc4 SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x0003dcc8 SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x0003dccc SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x0003dcd0 SW
        S.mem[(S.R2 + (40))] = S.R24
        -- 0x0003dcd4 SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x0003dcd8 LUI
        S.R6 = 0x40000000
        -- 0x0003dcdc ADD
        S.R15 = BitAnd((S.R15 + S.R6), 0xFFFFFFFF)
        -- 0x0003dce0 SH
        do local a = S.R13 + (16)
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
        -- 0x0003dce4 SW
        S.mem[(S.R3 + (-88))] = S.R13
        -- 0x0003dce8 SW
        S.mem[(S.R3 + (360))] = S.R15
        -- 0x0003dcec SW
        S.mem[(S.R3 + (-84))] = S.R17
        -- 0x0003dcf0 SUB
        S.R15 = BitAnd((S.R15 - S.R16), 0xFFFFFFFF)
        -- 0x0003dcf4 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3e028 else S.pc = 0x3dcf8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3dc90] = 26

EsoDoom.AotBlocks[0x3dcf8] = function(S)
        -- 0x0003dcf8 LUI
        S.R13 = 0x40000000
        -- 0x0003dcfc BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3e020 else S.pc = 0x3dd00 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3dcf8] = 2

EsoDoom.AotBlocks[0x3dd00] = function(S)
        -- 0x0003dd00 SUB
        S.R15 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x0003dd04 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R15, 19), 0xFFFFFFFF)
        -- 0x0003dd08 LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x0003dd0c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003dd10 ADDI
        S.R20 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0003dd14 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003dd18 LW
        S.R11 = S.mem[(S.R15 + (4))] or 0
        -- 0x0003dd1c JAL
        S.R1 = 0x3dd20
        S.pc = 0x3c2a4
        return
end
EsoDoom.AotBlockInsnCounts[0x3dd00] = 8

EsoDoom.AotBlocks[0x3dd08] = function(S)
        -- 0x0003dd08 LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x0003dd0c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003dd10 ADDI
        S.R20 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0003dd14 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003dd18 LW
        S.R11 = S.mem[(S.R15 + (4))] or 0
        -- 0x0003dd1c JAL
        S.R1 = 0x3dd20
        S.pc = 0x3c2a4
        return
end
EsoDoom.AotBlockInsnCounts[0x3dd08] = 6

EsoDoom.AotBlocks[0x3dd20] = function(S)
        -- 0x0003dd20 LUI
        S.R14 = 0x6e000
        -- 0x0003dd24 ADDI
        S.R14 = BitAnd((S.R14 + (-1292)), 0xFFFFFFFF)
        -- 0x0003dd28 SLLI
        S.R15 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x0003dd2c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003dd30 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003dd34 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0003dd38 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0003dd3c JAL
        S.R1 = 0x3dd40
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3dd20] = 8

EsoDoom.AotBlocks[0x3dd40] = function(S)
        -- 0x0003dd40 LW
        S.R15 = S.mem[(S.R3 + (-100))] or 0
        -- 0x0003dd44 LUI
        S.R18 = 0x4a2000
        -- 0x0003dd48 SLLI
        S.R14 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x0003dd4c ADDI
        S.R18 = BitAnd((S.R18 + (580)), 0xFFFFFFFF)
        -- 0x0003dd50 SW
        S.mem[(S.R15 + (4))] = S.R8
        -- 0x0003dd54 SW
        S.mem[(S.R15 + (8))] = S.R20
        -- 0x0003dd58 ADD
        S.R14 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0003dd5c LW
        S.R13 = S.mem[(S.R14 + (0))] or 0
        -- 0x0003dd60 SW
        S.mem[(S.R3 + (336))] = S.R10
        -- 0x0003dd64 LW
        S.R10 = S.mem[(S.R3 + (176))] or 0
        -- 0x0003dd68 LW
        S.R12 = S.mem[(S.R3 + (-80))] or 0
        -- 0x0003dd6c SW
        S.mem[(S.R3 + (352))] = S.R8
        -- 0x0003dd70 SW
        S.mem[(S.R15 + (0))] = S.R12
        -- 0x0003dd74 ADD
        S.R10 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0003dd78 ADDI
        S.R15 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x0003dd7c SW
        S.mem[(S.R3 + (348))] = S.R15
        -- 0x0003dd80 JAL
        S.R1 = 0x3dd84
        S.pc = 0x3c34c
        return
end
EsoDoom.AotBlockInsnCounts[0x3dd40] = 17

EsoDoom.AotBlocks[0x3dd84] = function(S)
        -- 0x0003dd84 LW
        S.R15 = S.mem[(S.R3 + (-100))] or 0
        -- 0x0003dd88 SW
        S.mem[(S.R3 + (332))] = S.R10
        -- 0x0003dd8c SW
        S.mem[(S.R15 + (12))] = S.R10
        -- 0x0003dd90 BLT
        do local a = S.R8; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3e054 else S.pc = 0x3dd94 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3dd84] = 4

EsoDoom.AotBlocks[0x3dd94] = function(S)
        -- 0x0003dd94 SW
        S.mem[(S.R15 + (16))] = S.R10
        -- 0x0003dd98 LW
        S.R12 = S.mem[(S.R3 + (-92))] or 0
        -- 0x0003dd9c LW
        S.R14 = S.mem[(S.R3 + (180))] or 0
        -- 0x0003dda0 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x0003dda4 LW
        S.R17 = S.mem[(S.R3 + (-96))] or 0
        -- 0x0003dda8 LW
        S.R28 = S.mem[(S.R3 + (-84))] or 0
        -- 0x0003ddac SUB
        S.R16 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x0003ddb0 LW
        S.R10 = S.mem[(S.R12 + (4))] or 0
        -- 0x0003ddb4 SW
        S.mem[(S.R2 + (0))] = S.R16
        -- 0x0003ddb8 SW
        S.mem[(S.R3 + (308))] = S.R16
        -- 0x0003ddbc SW
        S.mem[(S.R3 + (368))] = S.R0
        -- 0x0003ddc0 LH
        do local a = S.R28 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R16 = h end
        -- 0x0003ddc4 SUB
        S.R11 = BitAnd((S.R10 - S.R14), 0xFFFFFFFF)
        -- 0x0003ddc8 SW
        S.mem[(S.R3 + (312))] = S.R11
        -- 0x0003ddcc SW
        S.mem[(S.R15 + (44))] = S.R0
        -- 0x0003ddd0 SW
        S.mem[(S.R3 + (376))] = S.R0
        -- 0x0003ddd4 SW
        S.mem[(S.R3 + (372))] = S.R0
        -- 0x0003ddd8 SW
        S.mem[(S.R3 + (364))] = S.R0
        -- 0x0003dddc SW
        S.mem[(S.R2 + (4))] = S.R16
        -- 0x0003dde0 BEQ
        if S.R17 == S.R0 then S.pc = 0x3e09c else S.pc = 0x3dde4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3dd94] = 20

EsoDoom.AotBlocks[0x3dd98] = function(S)
        -- 0x0003dd98 LW
        S.R12 = S.mem[(S.R3 + (-92))] or 0
        -- 0x0003dd9c LW
        S.R14 = S.mem[(S.R3 + (180))] or 0
        -- 0x0003dda0 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x0003dda4 LW
        S.R17 = S.mem[(S.R3 + (-96))] or 0
        -- 0x0003dda8 LW
        S.R28 = S.mem[(S.R3 + (-84))] or 0
        -- 0x0003ddac SUB
        S.R16 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x0003ddb0 LW
        S.R10 = S.mem[(S.R12 + (4))] or 0
        -- 0x0003ddb4 SW
        S.mem[(S.R2 + (0))] = S.R16
        -- 0x0003ddb8 SW
        S.mem[(S.R3 + (308))] = S.R16
        -- 0x0003ddbc SW
        S.mem[(S.R3 + (368))] = S.R0
        -- 0x0003ddc0 LH
        do local a = S.R28 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R16 = h end
        -- 0x0003ddc4 SUB
        S.R11 = BitAnd((S.R10 - S.R14), 0xFFFFFFFF)
        -- 0x0003ddc8 SW
        S.mem[(S.R3 + (312))] = S.R11
        -- 0x0003ddcc SW
        S.mem[(S.R15 + (44))] = S.R0
        -- 0x0003ddd0 SW
        S.mem[(S.R3 + (376))] = S.R0
        -- 0x0003ddd4 SW
        S.mem[(S.R3 + (372))] = S.R0
        -- 0x0003ddd8 SW
        S.mem[(S.R3 + (364))] = S.R0
        -- 0x0003dddc SW
        S.mem[(S.R2 + (4))] = S.R16
        -- 0x0003dde0 BEQ
        if S.R17 == S.R0 then S.pc = 0x3e09c else S.pc = 0x3dde4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3dd98] = 19

EsoDoom.AotBlocks[0x3dde4] = function(S)
        -- 0x0003dde4 LW
        S.R16 = S.mem[(S.R17 + (0))] or 0
        -- 0x0003dde8 SW
        S.mem[(S.R15 + (40))] = S.R0
        -- 0x0003ddec SW
        S.mem[(S.R15 + (36))] = S.R0
        -- 0x0003ddf0 SW
        S.mem[(S.R15 + (24))] = S.R0
        -- 0x0003ddf4 BGE
        do local a = S.R16; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3e038 else S.pc = 0x3ddf8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3dde4] = 5

EsoDoom.AotBlocks[0x3ddf8] = function(S)
        -- 0x0003ddf8 ADDI
        S.R6 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003ddfc SW
        S.mem[(S.R15 + (28))] = S.R13
        -- 0x0003de00 SW
        S.mem[(S.R15 + (24))] = S.R6
        -- 0x0003de04 LW
        S.R6 = S.mem[(S.R17 + (4))] or 0
        -- 0x0003de08 ADDI
        S.R30 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0003de0c BGE
        do local a = S.R10; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3e224 else S.pc = 0x3de10 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ddf8] = 6

EsoDoom.AotBlocks[0x3de04] = function(S)
        -- 0x0003de04 LW
        S.R6 = S.mem[(S.R17 + (4))] or 0
        -- 0x0003de08 ADDI
        S.R30 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0003de0c BGE
        do local a = S.R10; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3e224 else S.pc = 0x3de10 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3de04] = 3

EsoDoom.AotBlocks[0x3de10] = function(S)
        -- 0x0003de10 SW
        S.mem[(S.R15 + (24))] = S.R30
        -- 0x0003de14 SW
        S.mem[(S.R15 + (32))] = S.R10
        -- 0x0003de18 ADDI
        S.R31 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0003de1c BLT
        do local a = S.R13; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3de40 else S.pc = 0x3de20 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3de10] = 4

EsoDoom.AotBlocks[0x3de1c] = function(S)
        -- 0x0003de1c BLT
        do local a = S.R13; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3de40 else S.pc = 0x3de20 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3de1c] = 1

EsoDoom.AotBlocks[0x3de20] = function(S)
        -- 0x0003de20 LUI
        S.R30 = 0x4ca000
        -- 0x0003de24 ADDI
        S.R30 = BitAnd((S.R30 + (-1748)), 0xFFFFFFFF)
        -- 0x0003de28 SW
        S.mem[(S.R15 + (40))] = S.R30
        -- 0x0003de2c LUI
        S.R30 = 0x80000000
        -- 0x0003de30 ADDI
        S.R30 = BitAnd((S.R30 + (-1)), 0xFFFFFFFF)
        -- 0x0003de34 SW
        S.mem[(S.R15 + (28))] = S.R30
        -- 0x0003de38 SW
        S.mem[(S.R15 + (24))] = S.R31
        -- 0x0003de3c ADDI
        S.R30 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0003de40 BLT
        do local a = S.R16; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3de5c else S.pc = 0x3de44 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3de20] = 9

EsoDoom.AotBlocks[0x3de40] = function(S)
        -- 0x0003de40 BLT
        do local a = S.R16; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3de5c else S.pc = 0x3de44 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3de40] = 1

EsoDoom.AotBlocks[0x3de44] = function(S)
        -- 0x0003de44 SW
        S.mem[(S.R15 + (24))] = S.R30
        -- 0x0003de48 LUI
        S.R30 = 0x4c9000
        -- 0x0003de4c ADDI
        S.R30 = BitAnd((S.R30 + (1708)), 0xFFFFFFFF)
        -- 0x0003de50 SW
        S.mem[(S.R15 + (36))] = S.R30
        -- 0x0003de54 LUI
        S.R30 = 0x80000000
        -- 0x0003de58 SW
        S.mem[(S.R15 + (32))] = S.R30
        -- 0x0003de5c LW
        S.R20 = S.mem[(S.R3 + (400))] or 0
        -- 0x0003de60 SUB
        S.R30 = BitAnd((S.R6 - S.R14), 0xFFFFFFFF)
        -- 0x0003de64 SW
        S.mem[(S.R3 + (304))] = S.R30
        -- 0x0003de68 SUB
        S.R31 = BitAnd((S.R16 - S.R14), 0xFFFFFFFF)
        -- 0x0003de6c SW
        S.mem[(S.R3 + (300))] = S.R31
        -- 0x0003de70 LH
        do local a = S.R12 + (10); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R7 = h end
        -- 0x0003de74 BEQ
        if S.R7 == S.R20 then S.pc = 0x3e1c4 else S.pc = 0x3de78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3de44] = 13

EsoDoom.AotBlocks[0x3de5c] = function(S)
        -- 0x0003de5c LW
        S.R20 = S.mem[(S.R3 + (400))] or 0
        -- 0x0003de60 SUB
        S.R30 = BitAnd((S.R6 - S.R14), 0xFFFFFFFF)
        -- 0x0003de64 SW
        S.mem[(S.R3 + (304))] = S.R30
        -- 0x0003de68 SUB
        S.R31 = BitAnd((S.R16 - S.R14), 0xFFFFFFFF)
        -- 0x0003de6c SW
        S.mem[(S.R3 + (300))] = S.R31
        -- 0x0003de70 LH
        do local a = S.R12 + (10); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R7 = h end
        -- 0x0003de74 BEQ
        if S.R7 == S.R20 then S.pc = 0x3e1c4 else S.pc = 0x3de78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3de5c] = 7

EsoDoom.AotBlocks[0x3de78] = function(S)
        -- 0x0003de78 BEQ
        if S.R13 == S.R16 then S.pc = 0x3e1f8 else S.pc = 0x3de7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3de78] = 1

EsoDoom.AotBlocks[0x3de7c] = function(S)
        -- 0x0003de7c ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003de80 SW
        S.mem[(S.R3 + (384))] = S.R21
        -- 0x0003de84 BEQ
        if S.R30 == S.R11 then S.pc = 0x3e23c else S.pc = 0x3de88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3de7c] = 3

EsoDoom.AotBlocks[0x3de80] = function(S)
        -- 0x0003de80 SW
        S.mem[(S.R3 + (384))] = S.R21
        -- 0x0003de84 BEQ
        if S.R30 == S.R11 then S.pc = 0x3e23c else S.pc = 0x3de88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3de80] = 2

EsoDoom.AotBlocks[0x3de88] = function(S)
        -- 0x0003de88 ADDI
        S.R17 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003de8c SW
        S.mem[(S.R3 + (380))] = S.R17
        -- 0x0003de90 BGE
        do local a = S.R13; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3de98 else S.pc = 0x3de94 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3de88] = 3

EsoDoom.AotBlocks[0x3de8c] = function(S)
        -- 0x0003de8c SW
        S.mem[(S.R3 + (380))] = S.R17
        -- 0x0003de90 BGE
        do local a = S.R13; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3de98 else S.pc = 0x3de94 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3de8c] = 2

EsoDoom.AotBlocks[0x3de94] = function(S)
        -- 0x0003de94 BLT
        do local a = S.R16; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3dea4 else S.pc = 0x3de98 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3de94] = 1

EsoDoom.AotBlocks[0x3de98] = function(S)
        -- 0x0003de98 ADDI
        S.R17 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003de9c SW
        S.mem[(S.R3 + (384))] = S.R17
        -- 0x0003dea0 SW
        S.mem[(S.R3 + (380))] = S.R17
        -- 0x0003dea4 BLT
        do local a = S.R30; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3e37c else S.pc = 0x3dea8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3de98] = 4

EsoDoom.AotBlocks[0x3dea4] = function(S)
        -- 0x0003dea4 BLT
        do local a = S.R30; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3e37c else S.pc = 0x3dea8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3dea4] = 1

EsoDoom.AotBlocks[0x3dea8] = function(S)
        -- 0x0003dea8 LW
        S.R6 = S.mem[(S.R3 + (320))] or 0
        -- 0x0003deac ADDI
        S.R17 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003deb0 BLT
        do local a = S.R13; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3e34c else S.pc = 0x3deb4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3dea8] = 3

EsoDoom.AotBlocks[0x3deb0] = function(S)
        -- 0x0003deb0 BLT
        do local a = S.R13; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3e34c else S.pc = 0x3deb4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3deb0] = 1

EsoDoom.AotBlocks[0x3deb4] = function(S)
        -- 0x0003deb4 LW
        S.R31 = S.mem[(S.R3 + (316))] or 0
        -- 0x0003deb8 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003debc LW
        S.R28 = S.mem[(S.R28 + (4))] or 0
        -- 0x0003dec0 ADD
        S.R6 = BitAnd((S.R28 + S.R6), 0xFFFFFFFF)
        -- 0x0003dec4 SW
        S.mem[(S.R3 + (320))] = S.R6
        -- 0x0003dec8 LW
        S.R6 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003decc ADD
        S.R28 = BitAnd((S.R28 + S.R31), 0xFFFFFFFF)
        -- 0x0003ded0 SW
        S.mem[(S.R3 + (316))] = S.R28
        -- 0x0003ded4 BNE
        if S.R6 ~= S.R0 then S.pc = 0x3e308 else S.pc = 0x3ded8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3deb4] = 9

EsoDoom.AotBlocks[0x3debc] = function(S)
        -- 0x0003debc LW
        S.R28 = S.mem[(S.R28 + (4))] or 0
        -- 0x0003dec0 ADD
        S.R6 = BitAnd((S.R28 + S.R6), 0xFFFFFFFF)
        -- 0x0003dec4 SW
        S.mem[(S.R3 + (320))] = S.R6
        -- 0x0003dec8 LW
        S.R6 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003decc ADD
        S.R28 = BitAnd((S.R28 + S.R31), 0xFFFFFFFF)
        -- 0x0003ded0 SW
        S.mem[(S.R3 + (316))] = S.R28
        -- 0x0003ded4 BNE
        if S.R6 ~= S.R0 then S.pc = 0x3e308 else S.pc = 0x3ded8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3debc] = 7

EsoDoom.AotBlocks[0x3ded8] = function(S)
        -- 0x0003ded8 OR
        S.R16 = BitAnd(EsoDoom.BitOr(S.R17, S.R16), 0xFFFFFFFF)
        -- 0x0003dedc SW
        S.mem[(S.R3 + (388))] = S.R16
        -- 0x0003dee0 BNE
        if S.R16 ~= S.R0 then S.pc = 0x3e118 else S.pc = 0x3dee4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ded8] = 3

EsoDoom.AotBlocks[0x3dee4] = function(S)
        -- 0x0003dee4 BLT
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3deec else S.pc = 0x3dee8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3dee4] = 1

EsoDoom.AotBlocks[0x3dee8] = function(S)
        -- 0x0003dee8 SW
        S.mem[(S.R3 + (384))] = S.R0
        -- 0x0003deec BLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3df00 else S.pc = 0x3def0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3dee8] = 2

EsoDoom.AotBlocks[0x3deec] = function(S)
        -- 0x0003deec BLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3df00 else S.pc = 0x3def0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3deec] = 1

EsoDoom.AotBlocks[0x3def0] = function(S)
        -- 0x0003def0 LH
        do local a = S.R12 + (10); local m = a % 4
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
        -- 0x0003def4 LW
        S.R15 = S.mem[(S.R3 + (400))] or 0
        -- 0x0003def8 BEQ
        if S.R14 == S.R15 then S.pc = 0x3df00 else S.pc = 0x3defc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3def0] = 3

EsoDoom.AotBlocks[0x3defc] = function(S)
        -- 0x0003defc SW
        S.mem[(S.R3 + (380))] = S.R0
        -- 0x0003df00 LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x0003df04 LW
        S.R10 = S.mem[(S.R3 + (328))] or 0
        -- 0x0003df08 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 4), 0xFFFFFFFF)
        -- 0x0003df0c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 4), 0xFFFFFFFF)
        -- 0x0003df10 SW
        S.mem[(S.R3 + (312))] = S.R11
        -- 0x0003df14 SW
        S.mem[(S.R3 + (308))] = S.R15
        -- 0x0003df18 JAL
        S.R1 = 0x3df1c
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3defc] = 8

EsoDoom.AotBlocks[0x3df00] = function(S)
        -- 0x0003df00 LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x0003df04 LW
        S.R10 = S.mem[(S.R3 + (328))] or 0
        -- 0x0003df08 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 4), 0xFFFFFFFF)
        -- 0x0003df0c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 4), 0xFFFFFFFF)
        -- 0x0003df10 SW
        S.mem[(S.R3 + (312))] = S.R11
        -- 0x0003df14 SW
        S.mem[(S.R3 + (308))] = S.R15
        -- 0x0003df18 JAL
        S.R1 = 0x3df1c
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3df00] = 7

EsoDoom.AotBlocks[0x3df1c] = function(S)
        -- 0x0003df1c SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x0003df20 SW
        S.mem[(S.R3 + (276))] = S.R10
        -- 0x0003df24 LW
        S.R11 = S.mem[(S.R3 + (332))] or 0
        -- 0x0003df28 LW
        S.R25 = S.mem[(S.R3 + (204))] or 0
        -- 0x0003df2c LW
        S.R10 = S.mem[(S.R3 + (312))] or 0
        -- 0x0003df30 SRAI
        S.R25 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R25, 4), 0xFFFFFFFF)
        -- 0x0003df34 JAL
        S.R1 = 0x3df38
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3df1c] = 7

EsoDoom.AotBlocks[0x3df38] = function(S)
        -- 0x0003df38 SUB
        S.R25 = BitAnd((S.R25 - S.R10), 0xFFFFFFFF)
        -- 0x0003df3c LW
        S.R11 = S.mem[(S.R3 + (308))] or 0
        -- 0x0003df40 LW
        S.R10 = S.mem[(S.R3 + (328))] or 0
        -- 0x0003df44 SW
        S.mem[(S.R3 + (280))] = S.R25
        -- 0x0003df48 JAL
        S.R1 = 0x3df4c
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3df38] = 5

EsoDoom.AotBlocks[0x3df4c] = function(S)
        -- 0x0003df4c SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x0003df50 SW
        S.mem[(S.R3 + (268))] = S.R10
        -- 0x0003df54 LW
        S.R11 = S.mem[(S.R3 + (332))] or 0
        -- 0x0003df58 LW
        S.R10 = S.mem[(S.R3 + (308))] or 0
        -- 0x0003df5c LW
        S.R25 = S.mem[(S.R3 + (204))] or 0
        -- 0x0003df60 JAL
        S.R1 = 0x3df64
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3df4c] = 6

EsoDoom.AotBlocks[0x3df64] = function(S)
        -- 0x0003df64 SRAI
        S.R25 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R25, 4), 0xFFFFFFFF)
        -- 0x0003df68 LW
        S.R15 = S.mem[(S.R3 + (-96))] or 0
        -- 0x0003df6c SUB
        S.R25 = BitAnd((S.R25 - S.R10), 0xFFFFFFFF)
        -- 0x0003df70 SW
        S.mem[(S.R3 + (272))] = S.R25
        -- 0x0003df74 BEQ
        if S.R15 == S.R0 then S.pc = 0x3dfa0 else S.pc = 0x3df78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3df64] = 5

EsoDoom.AotBlocks[0x3df78] = function(S)
        -- 0x0003df78 LW
        S.R10 = S.mem[(S.R3 + (304))] or 0
        -- 0x0003df7c LW
        S.R15 = S.mem[(S.R3 + (300))] or 0
        -- 0x0003df80 LW
        S.R13 = S.mem[(S.R3 + (312))] or 0
        -- 0x0003df84 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 4), 0xFFFFFFFF)
        -- 0x0003df88 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 4), 0xFFFFFFFF)
        -- 0x0003df8c SW
        S.mem[(S.R3 + (304))] = S.R10
        -- 0x0003df90 SW
        S.mem[(S.R3 + (300))] = S.R15
        -- 0x0003df94 BLT
        do local a = S.R10; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3e41c else S.pc = 0x3df98 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3df78] = 8

EsoDoom.AotBlocks[0x3df98] = function(S)
        -- 0x0003df98 LW
        S.R13 = S.mem[(S.R3 + (308))] or 0
        -- 0x0003df9c BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3e3e8 else S.pc = 0x3dfa0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3df98] = 2

EsoDoom.AotBlocks[0x3dfa0] = function(S)
        -- 0x0003dfa0 LW
        S.R15 = S.mem[(S.R3 + (380))] or 0
        -- 0x0003dfa4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x3e3cc else S.pc = 0x3dfa8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3dfa0] = 2

EsoDoom.AotBlocks[0x3dfa8] = function(S)
        -- 0x0003dfa8 LW
        S.R15 = S.mem[(S.R3 + (384))] or 0
        -- 0x0003dfac BNE
        if S.R15 ~= S.R0 then S.pc = 0x3e3b0 else S.pc = 0x3dfb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3dfa8] = 2

EsoDoom.AotBlocks[0x3dfb0] = function(S)
        -- 0x0003dfb0 JAL
        S.R1 = 0x3dfb4
        S.pc = 0x3d8b0
        return
end
EsoDoom.AotBlockInsnCounts[0x3dfb0] = 1

EsoDoom.AotBlocks[0x3dfb4] = function(S)
        -- 0x0003dfb4 LW
        S.R15 = S.mem[(S.R3 + (-100))] or 0
        -- 0x0003dfb8 LW
        S.R12 = S.mem[(S.R3 + (376))] or 0
        -- 0x0003dfbc LW
        S.R14 = S.mem[(S.R15 + (24))] or 0
        -- 0x0003dfc0 ANDI
        S.R13 = EsoDoom.BitAnd(S.R14, 0x2)
        -- 0x0003dfc4 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x0003dfc8 BNE
        if S.R13 ~= S.R0 then S.pc = 0x3e25c else S.pc = 0x3dfcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3dfb4] = 6

EsoDoom.AotBlocks[0x3dfcc] = function(S)
        -- 0x0003dfcc ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x0003dfd0 BEQ
        if S.R14 == S.R0 then S.pc = 0x3dfdc else S.pc = 0x3dfd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3dfcc] = 2

EsoDoom.AotBlocks[0x3dfd4] = function(S)
        -- 0x0003dfd4 LW
        S.R14 = S.mem[(S.R15 + (40))] or 0
        -- 0x0003dfd8 BEQ
        if S.R14 == S.R0 then S.pc = 0x3e2b8 else S.pc = 0x3dfdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3dfd4] = 2

EsoDoom.AotBlocks[0x3dfdc] = function(S)
        -- 0x0003dfdc LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x0003dfe0 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x0003dfe4 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x0003dfe8 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x0003dfec LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x0003dff0 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x0003dff4 LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003dff8 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x0003dffc LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x0003e000 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x0003e004 LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003e008 ADDI
        S.R15 = BitAnd((S.R15 + (48)), 0xFFFFFFFF)
        -- 0x0003e00c SW
        S.mem[(S.R3 + (-100))] = S.R15
        -- 0x0003e010 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0003e014 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x0003e018 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0003e01c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3dfdc] = 17

EsoDoom.AotBlocks[0x3e000] = function(S)
        -- 0x0003e000 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x0003e004 LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003e008 ADDI
        S.R15 = BitAnd((S.R15 + (48)), 0xFFFFFFFF)
        -- 0x0003e00c SW
        S.mem[(S.R3 + (-100))] = S.R15
        -- 0x0003e010 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0003e014 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x0003e018 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0003e01c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e000] = 8

EsoDoom.AotBlocks[0x3e010] = function(S)
        -- 0x0003e010 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0003e014 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x0003e018 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0003e01c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e010] = 4

EsoDoom.AotBlocks[0x3e020] = function(S)
        -- 0x0003e020 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003e024 JAL
        S.pc = 0x3dd08
        return
end
EsoDoom.AotBlockInsnCounts[0x3e020] = 2

EsoDoom.AotBlocks[0x3e028] = function(S)
        -- 0x0003e028 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x0003e02c LUI
        S.R13 = 0x40000000
        -- 0x0003e030 BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3e020 else S.pc = 0x3e034 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e028] = 3

EsoDoom.AotBlocks[0x3e034] = function(S)
        -- 0x0003e034 JAL
        S.pc = 0x3dd00
        return
end
EsoDoom.AotBlockInsnCounts[0x3e034] = 1

EsoDoom.AotBlocks[0x3e038] = function(S)
        -- 0x0003e038 BGE
        do local a = S.R14; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3e218 else S.pc = 0x3e03c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e038] = 1

EsoDoom.AotBlocks[0x3e03c] = function(S)
        -- 0x0003e03c LUI
        S.R6 = 0x80000000
        -- 0x0003e040 ADDI
        S.R6 = BitAnd((S.R6 + (-1)), 0xFFFFFFFF)
        -- 0x0003e044 SW
        S.mem[(S.R15 + (28))] = S.R6
        -- 0x0003e048 ADDI
        S.R6 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003e04c SW
        S.mem[(S.R15 + (24))] = S.R6
        -- 0x0003e050 JAL
        S.pc = 0x3de04
        return
end
EsoDoom.AotBlockInsnCounts[0x3e03c] = 6

EsoDoom.AotBlocks[0x3e054] = function(S)
        -- 0x0003e054 SLLI
        S.R14 = BitAnd((S.R20 * 4), 0xFFFFFFFF)
        -- 0x0003e058 SW
        S.mem[(S.R2 + (0))] = S.R15
        -- 0x0003e05c ADD
        S.R18 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0003e060 LW
        S.R14 = S.mem[(S.R3 + (176))] or 0
        -- 0x0003e064 LW
        S.R10 = S.mem[(S.R18 + (0))] or 0
        -- 0x0003e068 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0003e06c JAL
        S.R1 = 0x3e070
        S.pc = 0x3c34c
        return
end
EsoDoom.AotBlockInsnCounts[0x3e054] = 7

EsoDoom.AotBlocks[0x3e070] = function(S)
        -- 0x0003e070 LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x0003e074 LW
        S.R13 = S.mem[(S.R3 + (332))] or 0
        -- 0x0003e078 SUB
        S.R11 = BitAnd((S.R20 - S.R8), 0xFFFFFFFF)
        -- 0x0003e07c SW
        S.mem[(S.R15 + (16))] = S.R10
        -- 0x0003e080 LW
        S.R15 = S.mem[(S.R3 + (-100))] or 0
        -- 0x0003e084 LW
        S.R14 = S.mem[(S.R15 + (16))] or 0
        -- 0x0003e088 SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0003e08c DIV
        do local a = S.R14; local b = S.R11; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R14 = r end
        -- 0x0003e090 SW
        S.mem[(S.R15 + (20))] = S.R14
        -- 0x0003e094 SW
        S.mem[(S.R3 + (328))] = S.R14
        -- 0x0003e098 JAL
        S.pc = 0x3dd98
        return
end
EsoDoom.AotBlockInsnCounts[0x3e070] = 11

EsoDoom.AotBlocks[0x3e09c] = function(S)
        -- 0x0003e09c LW
        S.R17 = S.mem[(S.R3 + (-88))] or 0
        -- 0x0003e0a0 LW
        S.R29 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003e0a4 LW
        S.R16 = S.mem[(S.R3 + (-48))] or 0
        -- 0x0003e0a8 LHU
        do local a = S.R17 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R17 = h end
        -- 0x0003e0ac SLLI
        S.R30 = BitAnd((S.R29 * 4), 0xFFFFFFFF)
        -- 0x0003e0b0 ADD
        S.R16 = BitAnd((S.R16 + S.R30), 0xFFFFFFFF)
        -- 0x0003e0b4 LW
        S.R16 = S.mem[(S.R16 + (0))] or 0
        -- 0x0003e0b8 ADDI
        S.R29 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003e0bc ANDI
        S.R17 = EsoDoom.BitAnd(S.R17, 0x10)
        -- 0x0003e0c0 SW
        S.mem[(S.R3 + (364))] = S.R16
        -- 0x0003e0c4 SW
        S.mem[(S.R3 + (380))] = S.R29
        -- 0x0003e0c8 SW
        S.mem[(S.R3 + (384))] = S.R29
        -- 0x0003e0cc BNE
        if S.R17 ~= S.R0 then S.pc = 0x3e244 else S.pc = 0x3e0d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e09c] = 13

EsoDoom.AotBlocks[0x3e0d0] = function(S)
        -- 0x0003e0d0 ADDI
        S.R29 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0003e0d4 LW
        S.R6 = S.mem[(S.R28 + (4))] or 0
        -- 0x0003e0d8 LUI
        S.R17 = 0x4c9000
        -- 0x0003e0dc ADD
        S.R6 = BitAnd((S.R6 + S.R29), 0xFFFFFFFF)
        -- 0x0003e0e0 ADDI
        S.R17 = BitAnd((S.R17 + (1708)), 0xFFFFFFFF)
        -- 0x0003e0e4 SW
        S.mem[(S.R3 + (324))] = S.R6
        -- 0x0003e0e8 LUI
        S.R6 = 0x4ca000
        -- 0x0003e0ec ADDI
        S.R6 = BitAnd((S.R6 + (-1748)), 0xFFFFFFFF)
        -- 0x0003e0f0 SW
        S.mem[(S.R15 + (36))] = S.R17
        -- 0x0003e0f4 LUI
        S.R17 = 0x80000000
        -- 0x0003e0f8 SW
        S.mem[(S.R15 + (40))] = S.R6
        -- 0x0003e0fc SW
        S.mem[(S.R15 + (32))] = S.R17
        -- 0x0003e100 ADDI
        S.R6 = BitAnd((S.R17 + (-1)), 0xFFFFFFFF)
        -- 0x0003e104 ADDI
        S.R17 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0003e108 SW
        S.mem[(S.R15 + (28))] = S.R6
        -- 0x0003e10c SW
        S.mem[(S.R15 + (24))] = S.R17
        -- 0x0003e110 SW
        S.mem[(S.R3 + (388))] = S.R16
        -- 0x0003e114 BEQ
        if S.R16 == S.R0 then S.pc = 0x3dee4 else S.pc = 0x3e118 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e0d0] = 18

