-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x1a64c] = function(S)
        -- 0x0001a64c LW
        S.R13 = S.mem[(S.R27 + (440))] or 0
        -- 0x0001a650 LW
        S.R15 = S.mem[(S.R13 + (0))] or 0
        -- 0x0001a654 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0001a658 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0001a65c LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x0001a660 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x0001a664 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001a668 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x0001a66c LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x0001a670 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x0001a674 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001a678 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001a67c LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001a680 LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001a684 SW
        S.mem[(S.R27 + (444))] = S.R15
        -- 0x0001a688 LW
        S.R27 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001a68c ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0001a690 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a64c] = 18

EsoDoom.AotBlocks[0x1a650] = function(S)
        -- 0x0001a650 LW
        S.R15 = S.mem[(S.R13 + (0))] or 0
        -- 0x0001a654 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0001a658 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0001a65c LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x0001a660 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x0001a664 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001a668 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x0001a66c LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x0001a670 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x0001a674 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001a678 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001a67c LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001a680 LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001a684 SW
        S.mem[(S.R27 + (444))] = S.R15
        -- 0x0001a688 LW
        S.R27 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001a68c ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0001a690 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a650] = 17

EsoDoom.AotBlocks[0x1a694] = function(S)
        -- 0x0001a694 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0001a698 SW
        S.mem[(S.R26 + (100))] = S.R15
        -- 0x0001a69c LW
        S.R14 = S.mem[(S.R27 + (432))] or 0
        -- 0x0001a6a0 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0001a6a4 BLT
        do local a = S.R18; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1a4f4 else S.pc = 0x1a6a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a694] = 5

EsoDoom.AotBlocks[0x1a6a8] = function(S)
        -- 0x0001a6a8 JAL
        S.pc = 0x1a650
        return
end
EsoDoom.AotBlockInsnCounts[0x1a6a8] = 1

EsoDoom.AotBlocks[0x1a6ac] = function(S)
        -- 0x0001a6ac LW
        S.R13 = S.mem[(S.R10 + (440))] or 0
        -- 0x0001a6b0 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0001a6b4 LW
        S.R15 = S.mem[(S.R13 + (0))] or 0
        -- 0x0001a6b8 SW
        S.mem[(S.R27 + (444))] = S.R15
        -- 0x0001a6bc LW
        S.R27 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001a6c0 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0001a6c4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a6ac] = 7

EsoDoom.AotBlocks[0x1a6c8] = function(S)
        -- 0x0001a6c8 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0001a6cc SW
        S.mem[(S.R26 + (100))] = S.R15
        -- 0x0001a6d0 LW
        S.R14 = S.mem[(S.R27 + (432))] or 0
        -- 0x0001a6d4 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0001a6d8 BGE
        do local a = S.R18; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a650 else S.pc = 0x1a6dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a6c8] = 5

EsoDoom.AotBlocks[0x1a6dc] = function(S)
        -- 0x0001a6dc ADDI
        S.R26 = BitAnd((S.R26 + (108)), 0xFFFFFFFF)
        -- 0x0001a6e0 JAL
        S.pc = 0x1a4c4
        return
end
EsoDoom.AotBlockInsnCounts[0x1a6dc] = 2

EsoDoom.AotBlocks[0x1a6e4] = function(S)
        -- 0x0001a6e4 ADDI
        S.R12 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x0001a6e8 MUL
        do local a = S.R18; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001a6ec ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0001a6f0 ADDI
        S.R15 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0001a6f4 ADD
        S.R12 = BitAnd((S.R27 + S.R12), 0xFFFFFFFF)
        -- 0x0001a6f8 SW
        S.mem[(S.R12 + (104))] = S.R11
        -- 0x0001a6fc BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1a520 else S.pc = 0x1a700 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a6e4] = 7

EsoDoom.AotBlocks[0x1a700] = function(S)
        -- 0x0001a700 JAL
        S.pc = 0x1a650
        return
end
EsoDoom.AotBlockInsnCounts[0x1a700] = 1

EsoDoom.AotBlocks[0x1a704] = function(S)
        -- 0x0001a704 ADDI
        S.R12 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x0001a708 MUL
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001a70c ADD
        S.R15 = BitAnd((S.R27 + S.R15), 0xFFFFFFFF)
        -- 0x0001a710 LW
        S.R12 = S.mem[(S.R15 + (104))] or 0
        -- 0x0001a714 BNE
        if S.R12 ~= S.R0 then S.pc = 0x1a764 else S.pc = 0x1a718 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a704] = 5

EsoDoom.AotBlocks[0x1a718] = function(S)
        -- 0x0001a718 ADDI
        S.R12 = BitAnd((S.R18 + (2)), 0xFFFFFFFF)
        -- 0x0001a71c BLT
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1a544 else S.pc = 0x1a720 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a718] = 2

EsoDoom.AotBlocks[0x1a720] = function(S)
        -- 0x0001a720 JAL
        S.pc = 0x1a650
        return
end
EsoDoom.AotBlockInsnCounts[0x1a720] = 1

EsoDoom.AotBlocks[0x1a724] = function(S)
        -- 0x0001a724 ADDI
        S.R15 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x0001a728 MUL
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001a72c ADD
        S.R15 = BitAnd((S.R27 + S.R15), 0xFFFFFFFF)
        -- 0x0001a730 LW
        S.R12 = S.mem[(S.R15 + (104))] or 0
        -- 0x0001a734 BNE
        if S.R12 ~= S.R0 then S.pc = 0x1a744 else S.pc = 0x1a738 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a724] = 5

EsoDoom.AotBlocks[0x1a738] = function(S)
        -- 0x0001a738 ADDI
        S.R18 = BitAnd((S.R18 + (3)), 0xFFFFFFFF)
        -- 0x0001a73c BLT
        do local a = S.R18; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1a568 else S.pc = 0x1a740 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a738] = 2

EsoDoom.AotBlocks[0x1a740] = function(S)
        -- 0x0001a740 JAL
        S.pc = 0x1a650
        return
end
EsoDoom.AotBlockInsnCounts[0x1a740] = 1

EsoDoom.AotBlocks[0x1a744] = function(S)
        -- 0x0001a744 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0001a748 SW
        S.mem[(S.R15 + (104))] = S.R12
        -- 0x0001a74c JAL
        S.pc = 0x1a738
        return
end
EsoDoom.AotBlockInsnCounts[0x1a744] = 3

EsoDoom.AotBlocks[0x1a750] = function(S)
        -- 0x0001a750 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0001a754 SW
        S.mem[(S.R15 + (104))] = S.R12
        -- 0x0001a758 ADDI
        S.R15 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0001a75c BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1a520 else S.pc = 0x1a760 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a750] = 4

EsoDoom.AotBlocks[0x1a760] = function(S)
        -- 0x0001a760 JAL
        S.pc = 0x1a650
        return
end
EsoDoom.AotBlockInsnCounts[0x1a760] = 1

EsoDoom.AotBlocks[0x1a764] = function(S)
        -- 0x0001a764 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0001a768 SW
        S.mem[(S.R15 + (104))] = S.R12
        -- 0x0001a76c ADDI
        S.R12 = BitAnd((S.R18 + (2)), 0xFFFFFFFF)
        -- 0x0001a770 BLT
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1a544 else S.pc = 0x1a774 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a764] = 4

EsoDoom.AotBlocks[0x1a774] = function(S)
        -- 0x0001a774 JAL
        S.pc = 0x1a650
        return
end
EsoDoom.AotBlockInsnCounts[0x1a774] = 1

EsoDoom.AotBlocks[0x1a778] = function(S)
        -- 0x0001a778 ADDI
        S.R16 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001a77c SW
        S.mem[(S.R10 + (108))] = S.R0
        -- 0x0001a780 SW
        S.mem[(S.R10 + (100))] = S.R0
        -- 0x0001a784 SB
        do local a = S.R10 + (16)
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
        -- 0x0001a788 SW
        S.mem[(S.R10 + (0))] = S.R11
        -- 0x0001a78c SW
        S.mem[(S.R10 + (4))] = S.R12
        -- 0x0001a790 SW
        S.mem[(S.R10 + (8))] = S.R13
        -- 0x0001a794 SW
        S.mem[(S.R10 + (12))] = S.R14
        -- 0x0001a798 SW
        S.mem[(S.R10 + (112))] = S.R15
        -- 0x0001a79c SW
        S.mem[(S.R10 + (116))] = S.R16
        -- 0x0001a7a0 SW
        S.mem[(S.R10 + (104))] = S.R16
        -- 0x0001a7a4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a778] = 12

EsoDoom.AotBlocks[0x1a7a8] = function(S)
        -- 0x0001a7a8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001a7ac SW
        S.mem[(S.R10 + (108))] = S.R0
        -- 0x0001a7b0 SW
        S.mem[(S.R10 + (100))] = S.R0
        -- 0x0001a7b4 SB
        do local a = S.R10 + (16)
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
        -- 0x0001a7b8 SW
        S.mem[(S.R10 + (104))] = S.R15
        -- 0x0001a7bc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a7a8] = 6

EsoDoom.AotBlocks[0x1a7c0] = function(S)
        -- 0x0001a7c0 LUI
        S.R15 = 0x47c000
        -- 0x0001a7c4 ADDI
        S.R15 = BitAnd((S.R15 + (1657)), 0xFFFFFFFF)
        -- 0x0001a7c8 ADD
        S.R15 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0001a7cc LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001a7d0 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001a7d4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x3)
        -- 0x0001a7d8 BNE
        if S.R15 ~= S.R14 then S.pc = 0x1a7e4 else S.pc = 0x1a7dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a7c0] = 7

EsoDoom.AotBlocks[0x1a7dc] = function(S)
        -- 0x0001a7dc ADDI
        S.R11 = BitAnd((S.R11 + (-32)), 0xFFFFFFFF)
        -- 0x0001a7e0 ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0xff)
        -- 0x0001a7e4 ADDI
        S.R15 = BitAnd((S.R11 + (-32)), 0xFFFFFFFF)
        -- 0x0001a7e8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x0001a7ec ADDI
        S.R14 = BitAnd((S.R0 + (63)), 0xFFFFFFFF)
        -- 0x0001a7f0 BLTU
        if S.R14 < S.R15 then S.pc = 0x1a828 else S.pc = 0x1a7f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a7dc] = 6

EsoDoom.AotBlocks[0x1a7e4] = function(S)
        -- 0x0001a7e4 ADDI
        S.R15 = BitAnd((S.R11 + (-32)), 0xFFFFFFFF)
        -- 0x0001a7e8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x0001a7ec ADDI
        S.R14 = BitAnd((S.R0 + (63)), 0xFFFFFFFF)
        -- 0x0001a7f0 BLTU
        if S.R14 < S.R15 then S.pc = 0x1a828 else S.pc = 0x1a7f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a7e4] = 4

EsoDoom.AotBlocks[0x1a7f4] = function(S)
        -- 0x0001a7f4 LW
        S.R15 = S.mem[(S.R10 + (100))] or 0
        -- 0x0001a7f8 ADDI
        S.R14 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x0001a7fc BEQ
        if S.R15 == S.R14 then S.pc = 0x1a820 else S.pc = 0x1a800 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a7f4] = 3

EsoDoom.AotBlocks[0x1a800] = function(S)
        -- 0x0001a800 ADDI
        S.R14 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001a804 SW
        S.mem[(S.R10 + (100))] = S.R14
        -- 0x0001a808 ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0001a80c SB
        do local a = S.R15 + (16)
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
        -- 0x0001a810 ADD
        S.R14 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0001a814 SB
        do local a = S.R14 + (16)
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
        -- 0x0001a818 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0001a81c SW
        S.mem[(S.R10 + (104))] = S.R15
        -- 0x0001a820 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001a824 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a800] = 10

EsoDoom.AotBlocks[0x1a820] = function(S)
        -- 0x0001a820 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001a824 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a820] = 2

EsoDoom.AotBlocks[0x1a828] = function(S)
        -- 0x0001a828 ADDI
        S.R15 = BitAnd((S.R0 + (127)), 0xFFFFFFFF)
        -- 0x0001a82c BEQ
        if S.R11 == S.R15 then S.pc = 0x1a83c else S.pc = 0x1a830 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a828] = 2

EsoDoom.AotBlocks[0x1a830] = function(S)
        -- 0x0001a830 ADDI
        S.R11 = BitAnd((S.R11 + (-13)), 0xFFFFFFFF)
        -- 0x0001a834 SLTIU
        S.R10 = (S.R11 < 0x1) and 1 or 0
        -- 0x0001a838 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a830] = 3

EsoDoom.AotBlocks[0x1a83c] = function(S)
        -- 0x0001a83c LW
        S.R15 = S.mem[(S.R10 + (100))] or 0
        -- 0x0001a840 LW
        S.R14 = S.mem[(S.R10 + (108))] or 0
        -- 0x0001a844 BEQ
        if S.R15 == S.R14 then S.pc = 0x1a820 else S.pc = 0x1a848 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a83c] = 3

EsoDoom.AotBlocks[0x1a848] = function(S)
        -- 0x0001a848 BEQ
        if S.R15 == S.R0 then S.pc = 0x1a820 else S.pc = 0x1a84c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a848] = 1

EsoDoom.AotBlocks[0x1a84c] = function(S)
        -- 0x0001a84c ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001a850 SW
        S.mem[(S.R10 + (100))] = S.R15
        -- 0x0001a854 ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0001a858 SB
        do local a = S.R15 + (16)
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
        -- 0x0001a85c ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0001a860 SW
        S.mem[(S.R10 + (104))] = S.R15
        -- 0x0001a864 JAL
        S.pc = 0x1a820
        return
end
EsoDoom.AotBlockInsnCounts[0x1a84c] = 7

EsoDoom.AotBlocks[0x1a868] = function(S)
        -- 0x0001a868 LW
        S.R15 = S.mem[(S.R10 + (112))] or 0
        -- 0x0001a86c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001a870 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1a878 else S.pc = 0x1a874 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a868] = 3

EsoDoom.AotBlocks[0x1a874] = function(S)
        -- 0x0001a874 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a874] = 1

EsoDoom.AotBlocks[0x1a878] = function(S)
        -- 0x0001a878 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001a87c JAL
        S.pc = 0x19df0
        return
end
EsoDoom.AotBlockInsnCounts[0x1a878] = 2

EsoDoom.AotBlocks[0x1a880] = function(S)
        -- 0x0001a880 LW
        S.R15 = S.mem[(S.R10 + (116))] or 0
        -- 0x0001a884 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0001a888 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0001a88c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0001a890 LW
        S.R13 = S.mem[(S.R3 + (-1176))] or 0
        -- 0x0001a894 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001a898 BEQ
        if S.R15 == S.R0 then S.pc = 0x1a8e4 else S.pc = 0x1a89c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a880] = 7

EsoDoom.AotBlocks[0x1a89c] = function(S)
        -- 0x0001a89c LW
        S.R14 = S.mem[(S.R10 + (112))] or 0
        -- 0x0001a8a0 LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001a8a4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1a8e4 else S.pc = 0x1a8a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a89c] = 3

EsoDoom.AotBlocks[0x1a8a8] = function(S)
        -- 0x0001a8a8 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0001a8ac SW
        S.mem[(S.R10 + (104))] = S.R15
        -- 0x0001a8b0 BNE
        if S.R13 ~= S.R0 then S.pc = 0x1a940 else S.pc = 0x1a8b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a8a8] = 3

EsoDoom.AotBlocks[0x1a8b4] = function(S)
        -- 0x0001a8b4 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0001a8b8 LW
        S.R13 = S.mem[(S.R3 + (104))] or 0
        -- 0x0001a8bc BNE
        if S.R13 ~= S.R0 then S.pc = 0x1a94c else S.pc = 0x1a8c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a8b4] = 3

EsoDoom.AotBlocks[0x1a8c0] = function(S)
        -- 0x0001a8c0 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001a8c4 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001a8c8 SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x0001a8cc LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001a8d0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001a8d4 SW
        S.mem[(S.R8 + (116))] = S.R15
        -- 0x0001a8d8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001a8dc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001a8e0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a8c0] = 9

EsoDoom.AotBlocks[0x1a8c4] = function(S)
        -- 0x0001a8c4 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001a8c8 SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x0001a8cc LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001a8d0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001a8d4 SW
        S.mem[(S.R8 + (116))] = S.R15
        -- 0x0001a8d8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001a8dc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001a8e0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a8c4] = 8

EsoDoom.AotBlocks[0x1a8cc] = function(S)
        -- 0x0001a8cc LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001a8d0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001a8d4 SW
        S.mem[(S.R8 + (116))] = S.R15
        -- 0x0001a8d8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001a8dc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001a8e0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a8cc] = 6

EsoDoom.AotBlocks[0x1a8e4] = function(S)
        -- 0x0001a8e4 LW
        S.R15 = S.mem[(S.R8 + (104))] or 0
        -- 0x0001a8e8 BNE
        if S.R13 ~= S.R0 then S.pc = 0x1a920 else S.pc = 0x1a8ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a8e4] = 2

EsoDoom.AotBlocks[0x1a8ec] = function(S)
        -- 0x0001a8ec SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0001a8f0 LW
        S.R14 = S.mem[(S.R3 + (104))] or 0
        -- 0x0001a8f4 BEQ
        if S.R14 == S.R0 then S.pc = 0x1a91c else S.pc = 0x1a8f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a8ec] = 3

EsoDoom.AotBlocks[0x1a8f8] = function(S)
        -- 0x0001a8f8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1a94c else S.pc = 0x1a8fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a8f8] = 1

EsoDoom.AotBlocks[0x1a8fc] = function(S)
        -- 0x0001a8fc LW
        S.R14 = S.mem[(S.R8 + (112))] or 0
        -- 0x0001a900 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001a904 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001a908 LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001a90c SW
        S.mem[(S.R8 + (116))] = S.R15
        -- 0x0001a910 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001a914 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001a918 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a8fc] = 8

EsoDoom.AotBlocks[0x1a91c] = function(S)
        -- 0x0001a91c LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001a920 LW
        S.R14 = S.mem[(S.R8 + (112))] or 0
        -- 0x0001a924 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1a8c4 else S.pc = 0x1a928 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a91c] = 3

EsoDoom.AotBlocks[0x1a920] = function(S)
        -- 0x0001a920 LW
        S.R14 = S.mem[(S.R8 + (112))] or 0
        -- 0x0001a924 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1a8c4 else S.pc = 0x1a928 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a920] = 2

EsoDoom.AotBlocks[0x1a928] = function(S)
        -- 0x0001a928 LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001a92c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001a930 SW
        S.mem[(S.R8 + (116))] = S.R15
        -- 0x0001a934 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001a938 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001a93c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a928] = 6

EsoDoom.AotBlocks[0x1a940] = function(S)
        -- 0x0001a940 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0001a944 SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x0001a948 JAL
        S.pc = 0x1a8cc
        return
end
EsoDoom.AotBlockInsnCounts[0x1a940] = 3

EsoDoom.AotBlocks[0x1a94c] = function(S)
        -- 0x0001a94c LW
        S.R14 = S.mem[(S.R8 + (8))] or 0
        -- 0x0001a950 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x0001a954 LW
        S.R13 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001a958 LBU
        do local a = S.R13 + (3); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001a95c LBU
        do local a = S.R13 + (2); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001a960 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x0001a964 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x0001a968 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x0001a96c SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x0001a970 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0001a974 ADDI
        S.R20 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0001a978 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1aa1c else S.pc = 0x1a97c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a94c] = 12

EsoDoom.AotBlocks[0x1a97c] = function(S)
        -- 0x0001a97c SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0001a980 LW
        S.R9 = S.mem[(S.R8 + (4))] or 0
        -- 0x0001a984 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0001a988 SLLI
        S.R18 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x0001a98c ADD
        S.R18 = BitAnd((S.R18 + S.R9), 0xFFFFFFFF)
        -- 0x0001a990 SLLI
        S.R18 = BitAnd((S.R18 * 64), 0xFFFFFFFF)
        -- 0x0001a994 JAL
        S.pc = 0x1a9b0
        return
end
EsoDoom.AotBlockInsnCounts[0x1a97c] = 7

EsoDoom.AotBlocks[0x1a998] = function(S)
        -- 0x0001a998 JAL
        S.R1 = 0x1a99c
        S.pc = 0x3bd04
        return
end
EsoDoom.AotBlockInsnCounts[0x1a998] = 1

EsoDoom.AotBlocks[0x1a99c] = function(S)
        -- 0x0001a99c LW
        S.R15 = S.mem[(S.R8 + (4))] or 0
        -- 0x0001a9a0 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0001a9a4 ADDI
        S.R18 = BitAnd((S.R18 + (320)), 0xFFFFFFFF)
        -- 0x0001a9a8 ADD
        S.R15 = BitAnd((S.R20 + S.R15), 0xFFFFFFFF)
        -- 0x0001a9ac BGE
        do local a = S.R9; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a9fc else S.pc = 0x1a9b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a99c] = 5

EsoDoom.AotBlocks[0x1a9b0] = function(S)
        -- 0x0001a9b0 LW
        S.R15 = S.mem[(S.R3 + (100))] or 0
        -- 0x0001a9b4 ADDI
        S.R11 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x0001a9b8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001a9bc BLT
        do local a = S.R9; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1a998 else S.pc = 0x1a9c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a9b0] = 4

EsoDoom.AotBlocks[0x1a9c0] = function(S)
        -- 0x0001a9c0 LW
        S.R14 = S.mem[(S.R3 + (108))] or 0
        -- 0x0001a9c4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001a9c8 BGE
        do local a = S.R9; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a998 else S.pc = 0x1a9cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a9c0] = 3

EsoDoom.AotBlocks[0x1a9cc] = function(S)
        -- 0x0001a9cc LW
        S.R11 = S.mem[(S.R3 + (104))] or 0
        -- 0x0001a9d0 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0001a9d4 JAL
        S.R1 = 0x1a9d8
        S.pc = 0x3bd04
        return
end
EsoDoom.AotBlockInsnCounts[0x1a9cc] = 3

EsoDoom.AotBlocks[0x1a9d8] = function(S)
        -- 0x0001a9d8 LW
        S.R11 = S.mem[(S.R3 + (104))] or 0
        -- 0x0001a9dc LW
        S.R15 = S.mem[(S.R3 + (116))] or 0
        -- 0x0001a9e0 ADD
        S.R10 = BitAnd((S.R11 + S.R18), 0xFFFFFFFF)
        -- 0x0001a9e4 ADDI
        S.R18 = BitAnd((S.R18 + (320)), 0xFFFFFFFF)
        -- 0x0001a9e8 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0001a9ec JAL
        S.R1 = 0x1a9f0
        S.pc = 0x3bd04
        return
end
EsoDoom.AotBlockInsnCounts[0x1a9d8] = 6

EsoDoom.AotBlocks[0x1a9f0] = function(S)
        -- 0x0001a9f0 LW
        S.R15 = S.mem[(S.R8 + (4))] or 0
        -- 0x0001a9f4 ADD
        S.R15 = BitAnd((S.R20 + S.R15), 0xFFFFFFFF)
        -- 0x0001a9f8 BLT
        do local a = S.R9; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1a9b0 else S.pc = 0x1a9fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a9f0] = 3

EsoDoom.AotBlocks[0x1a9fc] = function(S)
        -- 0x0001a9fc LW
        S.R15 = S.mem[(S.R8 + (104))] or 0
        -- 0x0001aa00 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001aa04 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001aa08 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001aa0c LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001aa10 LW
        S.R14 = S.mem[(S.R8 + (112))] or 0
        -- 0x0001aa14 BEQ
        if S.R15 == S.R0 then S.pc = 0x1a928 else S.pc = 0x1aa18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a9fc] = 7

EsoDoom.AotBlocks[0x1aa18] = function(S)
        -- 0x0001aa18 JAL
        S.pc = 0x1a8c4
        return
end
EsoDoom.AotBlockInsnCounts[0x1aa18] = 1

EsoDoom.AotBlocks[0x1aa1c] = function(S)
        -- 0x0001aa1c ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001aa20 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001aa24 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001aa28 LW
        S.R14 = S.mem[(S.R8 + (112))] or 0
        -- 0x0001aa2c SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x0001aa30 JAL
        S.pc = 0x1a8cc
        return
end
EsoDoom.AotBlockInsnCounts[0x1aa1c] = 6

EsoDoom.AotBlocks[0x1aa34] = function(S)
        -- 0x0001aa34 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0001aa38 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0001aa3c SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0001aa40 LUI
        S.R9 = 0x499000
        -- 0x0001aa44 LUI
        S.R18 = 0x67000
        -- 0x0001aa48 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0001aa4c SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0001aa50 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0001aa54 ADDI
        S.R9 = BitAnd((S.R9 + (-1732)), 0xFFFFFFFF)
        -- 0x0001aa58 ADDI
        S.R18 = BitAnd((S.R18 + (-800)), 0xFFFFFFFF)
        -- 0x0001aa5c ADDI
        S.R8 = BitAnd((S.R0 + (33)), 0xFFFFFFFF)
        -- 0x0001aa60 ADDI
        S.R19 = BitAnd((S.R0 + (96)), 0xFFFFFFFF)
        -- 0x0001aa64 ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001aa68 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001aa6c ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0001aa70 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x0001aa74 JAL
        S.R1 = 0x1aa78
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x1aa34] = 17

EsoDoom.AotBlocks[0x1aa64] = function(S)
        -- 0x0001aa64 ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001aa68 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001aa6c ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0001aa70 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x0001aa74 JAL
        S.R1 = 0x1aa78
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x1aa64] = 5

EsoDoom.AotBlocks[0x1aa78] = function(S)
        -- 0x0001aa78 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x0001aa7c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001aa80 JAL
        S.R1 = 0x1aa84
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x1aa78] = 3

EsoDoom.AotBlocks[0x1aa84] = function(S)
        -- 0x0001aa84 SW
        S.mem[(S.R9 + (0))] = S.R10
        -- 0x0001aa88 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0001aa8c ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x0001aa90 BNE
        if S.R8 ~= S.R19 then S.pc = 0x1aa64 else S.pc = 0x1aa94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1aa84] = 4

EsoDoom.AotBlocks[0x1aa94] = function(S)
        -- 0x0001aa94 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001aa98 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0001aa9c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0001aaa0 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0001aaa4 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001aaa8 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0001aaac JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1aa94] = 7

EsoDoom.AotBlocks[0x1aab0] = function(S)
        -- 0x0001aab0 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0001aab4 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0001aab8 LW
        S.R15 = S.mem[(S.R3 + (-684))] or 0
        -- 0x0001aabc SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0001aac0 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0001aac4 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0001aac8 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0001aacc SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x0001aad0 BEQ
        if S.R15 == S.R0 then S.pc = 0x1aad8 else S.pc = 0x1aad4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1aab0] = 9

EsoDoom.AotBlocks[0x1aad4] = function(S)
        -- 0x0001aad4 SW
        S.mem[(S.R3 + (-684))] = S.R0
        -- 0x0001aad8 LW
        S.R13 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0001aadc LUI
        S.R14 = 0x498000
        -- 0x0001aae0 ADDI
        S.R14 = BitAnd((S.R14 + (-172)), 0xFFFFFFFF)
        -- 0x0001aae4 SLLI
        S.R15 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0001aae8 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0001aaec SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x0001aaf0 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001aaf4 SW
        S.mem[(S.R3 + (-652))] = S.R15
        -- 0x0001aaf8 LUI
        S.R18 = 0x499000
        -- 0x0001aafc SW
        S.mem[(S.R3 + (-672))] = S.R0
        -- 0x0001ab00 LUI
        S.R10 = 0x498000
        -- 0x0001ab04 ADDI
        S.R16 = BitAnd((S.R3 + (-668)), 0xFFFFFFFF)
        -- 0x0001ab08 SW
        S.mem[(S.R3 + (-668))] = S.R0
        -- 0x0001ab0c ADDI
        S.R10 = BitAnd((S.R10 + (1208)), 0xFFFFFFFF)
        -- 0x0001ab10 ADDI
        S.R14 = BitAnd((S.R18 + (-1732)), 0xFFFFFFFF)
        -- 0x0001ab14 SW
        S.mem[(S.R3 + (-676))] = S.R0
        -- 0x0001ab18 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001ab1c ADDI
        S.R15 = BitAnd((S.R0 + (33)), 0xFFFFFFFF)
        -- 0x0001ab20 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001ab24 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001ab28 ADDI
        S.R18 = BitAnd((S.R18 + (-1732)), 0xFFFFFFFF)
        -- 0x0001ab2c SW
        S.mem[(S.R3 + (-656))] = S.R0
        -- 0x0001ab30 JAL
        S.R1 = 0x1ab34
        S.pc = 0x1a0b8
        return
end
EsoDoom.AotBlockInsnCounts[0x1aad4] = 24

EsoDoom.AotBlocks[0x1aad8] = function(S)
        -- 0x0001aad8 LW
        S.R13 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0001aadc LUI
        S.R14 = 0x498000
        -- 0x0001aae0 ADDI
        S.R14 = BitAnd((S.R14 + (-172)), 0xFFFFFFFF)
        -- 0x0001aae4 SLLI
        S.R15 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0001aae8 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0001aaec SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x0001aaf0 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001aaf4 SW
        S.mem[(S.R3 + (-652))] = S.R15
        -- 0x0001aaf8 LUI
        S.R18 = 0x499000
        -- 0x0001aafc SW
        S.mem[(S.R3 + (-672))] = S.R0
        -- 0x0001ab00 LUI
        S.R10 = 0x498000
        -- 0x0001ab04 ADDI
        S.R16 = BitAnd((S.R3 + (-668)), 0xFFFFFFFF)
        -- 0x0001ab08 SW
        S.mem[(S.R3 + (-668))] = S.R0
        -- 0x0001ab0c ADDI
        S.R10 = BitAnd((S.R10 + (1208)), 0xFFFFFFFF)
        -- 0x0001ab10 ADDI
        S.R14 = BitAnd((S.R18 + (-1732)), 0xFFFFFFFF)
        -- 0x0001ab14 SW
        S.mem[(S.R3 + (-676))] = S.R0
        -- 0x0001ab18 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001ab1c ADDI
        S.R15 = BitAnd((S.R0 + (33)), 0xFFFFFFFF)
        -- 0x0001ab20 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001ab24 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001ab28 ADDI
        S.R18 = BitAnd((S.R18 + (-1732)), 0xFFFFFFFF)
        -- 0x0001ab2c SW
        S.mem[(S.R3 + (-656))] = S.R0
        -- 0x0001ab30 JAL
        S.R1 = 0x1ab34
        S.pc = 0x1a0b8
        return
end
EsoDoom.AotBlockInsnCounts[0x1aad8] = 23

EsoDoom.AotBlocks[0x1ab34] = function(S)
        -- 0x0001ab34 LW
        S.R14 = S.mem[(S.R18 + (0))] or 0
        -- 0x0001ab38 ADDI
        S.R12 = BitAnd((S.R0 + (167)), 0xFFFFFFFF)
        -- 0x0001ab3c LUI
        S.R9 = 0x499000
        -- 0x0001ab40 LBU
        do local a = S.R14 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001ab44 LBU
        do local a = S.R14 + (2); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001ab48 ADDI
        S.R13 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001ab4c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0001ab50 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x0001ab54 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0001ab58 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0001ab5c ADDI
        S.R14 = BitAnd((S.R0 + (33)), 0xFFFFFFFF)
        -- 0x0001ab60 SUB
        S.R12 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x0001ab64 ADDI
        S.R10 = BitAnd((S.R9 + (-1840)), 0xFFFFFFFF)
        -- 0x0001ab68 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001ab6c JAL
        S.R1 = 0x1ab70
        S.pc = 0x19d90
        return
end
EsoDoom.AotBlockInsnCounts[0x1ab34] = 15

EsoDoom.AotBlocks[0x1ab70] = function(S)
        -- 0x0001ab70 LW
        S.R15 = S.mem[(S.R3 + (-1156))] or 0
        -- 0x0001ab74 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0001ab78 BEQ
        if S.R15 == S.R14 then S.pc = 0x1ac6c else S.pc = 0x1ab7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ab70] = 3

EsoDoom.AotBlocks[0x1ab7c] = function(S)
        -- 0x0001ab7c ADDI
        S.R14 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0001ab80 BEQ
        if S.R15 == S.R14 then S.pc = 0x1ab94 else S.pc = 0x1ab84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ab7c] = 2

EsoDoom.AotBlocks[0x1ab84] = function(S)
        -- 0x0001ab84 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001ab88 BEQ
        if S.R15 == S.R14 then S.pc = 0x1ace4 else S.pc = 0x1ab8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ab84] = 2

EsoDoom.AotBlocks[0x1ab8c] = function(S)
        -- 0x0001ab8c BLTU
        if S.R14 < S.R15 then S.pc = 0x1acc0 else S.pc = 0x1ab90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ab8c] = 1

EsoDoom.AotBlocks[0x1ab90] = function(S)
        -- 0x0001ab90 BEQ
        if S.R15 == S.R0 then S.pc = 0x1ac6c else S.pc = 0x1ab94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ab90] = 1

EsoDoom.AotBlocks[0x1ab94] = function(S)
        -- 0x0001ab94 LW
        S.R14 = S.mem[(S.R3 + (-728))] or 0
        -- 0x0001ab98 LUI
        S.R15 = 0x484000
        -- 0x0001ab9c ADDI
        S.R15 = BitAnd((S.R15 + (1704)), 0xFFFFFFFF)
        -- 0x0001aba0 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0001aba4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001aba8 LW
        S.R8 = S.mem[(S.R15 + (-4))] or 0
        -- 0x0001abac LW
        S.R14 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x0001abb0 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0001abb4 BEQ
        if S.R14 == S.R15 then S.pc = 0x1aca4 else S.pc = 0x1abb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ab94] = 9

EsoDoom.AotBlocks[0x1abac] = function(S)
        -- 0x0001abac LW
        S.R14 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x0001abb0 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0001abb4 BEQ
        if S.R14 == S.R15 then S.pc = 0x1aca4 else S.pc = 0x1abb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1abac] = 3

EsoDoom.AotBlocks[0x1abb8] = function(S)
        -- 0x0001abb8 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001abbc BEQ
        if S.R11 == S.R0 then S.pc = 0x1abd8 else S.pc = 0x1abc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1abb8] = 2

EsoDoom.AotBlocks[0x1abc0] = function(S)
        -- 0x0001abc0 ADDI
        S.R9 = BitAnd((S.R9 + (-1840)), 0xFFFFFFFF)
        -- 0x0001abc4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001abc8 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0001abcc JAL
        S.R1 = 0x1abd0
        S.pc = 0x19db4
        return
end
EsoDoom.AotBlockInsnCounts[0x1abc0] = 4

EsoDoom.AotBlocks[0x1abc4] = function(S)
        -- 0x0001abc4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001abc8 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0001abcc JAL
        S.R1 = 0x1abd0
        S.pc = 0x19db4
        return
end
EsoDoom.AotBlockInsnCounts[0x1abc4] = 3

EsoDoom.AotBlocks[0x1abd0] = function(S)
        -- 0x0001abd0 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001abd4 BNE
        if S.R11 ~= S.R0 then S.pc = 0x1abc4 else S.pc = 0x1abd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1abd0] = 2

EsoDoom.AotBlocks[0x1abd8] = function(S)
        -- 0x0001abd8 LW
        S.R14 = S.mem[(S.R18 + (0))] or 0
        -- 0x0001abdc LUI
        S.R10 = 0x499000
        -- 0x0001abe0 LUI
        S.R8 = 0x498000
        -- 0x0001abe4 LBU
        do local a = S.R14 + (3); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001abe8 LBU
        do local a = S.R14 + (2); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001abec ADDI
        S.R13 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001abf0 SLLI
        S.R12 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x0001abf4 OR
        S.R12 = BitAnd(EsoDoom.BitOr(S.R12, S.R14), 0xFFFFFFFF)
        -- 0x0001abf8 SLLI
        S.R12 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x0001abfc SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x0001ac00 ADDI
        S.R15 = BitAnd((S.R3 + (-656)), 0xFFFFFFFF)
        -- 0x0001ac04 ADDI
        S.R10 = BitAnd((S.R10 + (-1960)), 0xFFFFFFFF)
        -- 0x0001ac08 ADDI
        S.R14 = BitAnd((S.R0 + (33)), 0xFFFFFFFF)
        -- 0x0001ac0c ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0001ac10 ADDI
        S.R8 = BitAnd((S.R8 + (1656)), 0xFFFFFFFF)
        -- 0x0001ac14 JAL
        S.R1 = 0x1ac18
        S.pc = 0x1a778
        return
end
EsoDoom.AotBlockInsnCounts[0x1abd8] = 16

EsoDoom.AotBlocks[0x1ac18] = function(S)
        -- 0x0001ac18 ADDI
        S.R18 = BitAnd((S.R8 + (480)), 0xFFFFFFFF)
        -- 0x0001ac1c ADDI
        S.R9 = BitAnd((S.R3 + (-660)), 0xFFFFFFFF)
        -- 0x0001ac20 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001ac24 ADDI
        S.R15 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001ac28 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001ac2c ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001ac30 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001ac34 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001ac38 ADDI
        S.R8 = BitAnd((S.R8 + (120)), 0xFFFFFFFF)
        -- 0x0001ac3c JAL
        S.R1 = 0x1ac40
        S.pc = 0x1a778
        return
end
EsoDoom.AotBlockInsnCounts[0x1ac18] = 10

EsoDoom.AotBlocks[0x1ac20] = function(S)
        -- 0x0001ac20 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001ac24 ADDI
        S.R15 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001ac28 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001ac2c ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001ac30 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001ac34 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001ac38 ADDI
        S.R8 = BitAnd((S.R8 + (120)), 0xFFFFFFFF)
        -- 0x0001ac3c JAL
        S.R1 = 0x1ac40
        S.pc = 0x1a778
        return
end
EsoDoom.AotBlockInsnCounts[0x1ac20] = 8

EsoDoom.AotBlocks[0x1ac40] = function(S)
        -- 0x0001ac40 BNE
        if S.R18 ~= S.R8 then S.pc = 0x1ac20 else S.pc = 0x1ac44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ac40] = 1

EsoDoom.AotBlocks[0x1ac44] = function(S)
        -- 0x0001ac44 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001ac48 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001ac4c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001ac50 SW
        S.mem[(S.R3 + (-684))] = S.R15
        -- 0x0001ac54 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001ac58 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001ac5c LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001ac60 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001ac64 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001ac68 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ac44] = 10

EsoDoom.AotBlocks[0x1ac6c] = function(S)
        -- 0x0001ac6c LW
        S.R14 = S.mem[(S.R3 + (-724))] or 0
        -- 0x0001ac70 LW
        S.R12 = S.mem[(S.R3 + (-728))] or 0
        -- 0x0001ac74 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0001ac78 SLLI
        S.R15 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x0001ac7c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001ac80 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0001ac84 LUI
        S.R14 = 0x485000
        -- 0x0001ac88 ADDI
        S.R14 = BitAnd((S.R14 + (-2008)), 0xFFFFFFFF)
        -- 0x0001ac8c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001ac90 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0001ac94 LW
        S.R8 = S.mem[(S.R15 + (-4))] or 0
        -- 0x0001ac98 LW
        S.R14 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x0001ac9c ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0001aca0 BNE
        if S.R14 ~= S.R15 then S.pc = 0x1abb8 else S.pc = 0x1aca4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ac6c] = 14

EsoDoom.AotBlocks[0x1aca4] = function(S)
        -- 0x0001aca4 LW
        S.R14 = S.mem[(S.R3 + (-728))] or 0
        -- 0x0001aca8 LUI
        S.R15 = 0x485000
        -- 0x0001acac ADDI
        S.R15 = BitAnd((S.R15 + (-2008)), 0xFFFFFFFF)
        -- 0x0001acb0 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0001acb4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001acb8 LW
        S.R8 = S.mem[(S.R15 + (-4))] or 0
        -- 0x0001acbc JAL
        S.pc = 0x1abb8
        return
end
EsoDoom.AotBlockInsnCounts[0x1aca4] = 7

EsoDoom.AotBlocks[0x1acc0] = function(S)
        -- 0x0001acc0 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0001acc4 BNE
        if S.R15 ~= S.R14 then S.pc = 0x1ad00 else S.pc = 0x1acc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1acc0] = 2

EsoDoom.AotBlocks[0x1acc8] = function(S)
        -- 0x0001acc8 LW
        S.R14 = S.mem[(S.R3 + (-728))] or 0
        -- 0x0001accc LUI
        S.R15 = 0x484000
        -- 0x0001acd0 ADDI
        S.R15 = BitAnd((S.R15 + (1704)), 0xFFFFFFFF)
        -- 0x0001acd4 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0001acd8 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001acdc LW
        S.R8 = S.mem[(S.R15 + (124))] or 0
        -- 0x0001ace0 JAL
        S.pc = 0x1abac
        return
end
EsoDoom.AotBlockInsnCounts[0x1acc8] = 7

EsoDoom.AotBlocks[0x1ace4] = function(S)
        -- 0x0001ace4 LW
        S.R14 = S.mem[(S.R3 + (-728))] or 0
        -- 0x0001ace8 LUI
        S.R15 = 0x484000
        -- 0x0001acec ADDI
        S.R15 = BitAnd((S.R15 + (1704)), 0xFFFFFFFF)
        -- 0x0001acf0 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0001acf4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001acf8 LW
        S.R8 = S.mem[(S.R15 + (252))] or 0
        -- 0x0001acfc JAL
        S.pc = 0x1abac
        return
end
EsoDoom.AotBlockInsnCounts[0x1ace4] = 7

EsoDoom.AotBlocks[0x1ad00] = function(S)
        -- 0x0001ad00 LW
        S.R14 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x0001ad04 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0001ad08 BEQ
        if S.R14 == S.R15 then S.pc = 0x1ad1c else S.pc = 0x1ad0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ad00] = 3

EsoDoom.AotBlocks[0x1ad0c] = function(S)
        -- 0x0001ad0c LUI
        S.R8 = 0x67000
        -- 0x0001ad10 ADDI
        S.R8 = BitAnd((S.R8 + (-788)), 0xFFFFFFFF)
        -- 0x0001ad14 ADDI
        S.R11 = BitAnd((S.R0 + (85)), 0xFFFFFFFF)
        -- 0x0001ad18 JAL
        S.pc = 0x1abc0
        return
end
EsoDoom.AotBlockInsnCounts[0x1ad0c] = 4

EsoDoom.AotBlocks[0x1ad1c] = function(S)
        -- 0x0001ad1c JAL
        S.pc = 0x1aca4
        return
end
EsoDoom.AotBlockInsnCounts[0x1ad1c] = 1

EsoDoom.AotBlocks[0x1ad20] = function(S)
        -- 0x0001ad20 LUI
        S.R10 = 0x498000
        -- 0x0001ad24 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001ad28 ADDI
        S.R10 = BitAnd((S.R10 + (1208)), 0xFFFFFFFF)
        -- 0x0001ad2c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001ad30 JAL
        S.R1 = 0x1ad34
        S.pc = 0x1a318
        return
end
EsoDoom.AotBlockInsnCounts[0x1ad20] = 5

EsoDoom.AotBlocks[0x1ad34] = function(S)
        -- 0x0001ad34 LUI
        S.R10 = 0x499000
        -- 0x0001ad38 ADDI
        S.R10 = BitAnd((S.R10 + (-1960)), 0xFFFFFFFF)
        -- 0x0001ad3c JAL
        S.R1 = 0x1ad40
        S.pc = 0x1a868
        return
end
EsoDoom.AotBlockInsnCounts[0x1ad34] = 3

EsoDoom.AotBlocks[0x1ad40] = function(S)
        -- 0x0001ad40 LW
        S.R15 = S.mem[(S.R3 + (-1176))] or 0
        -- 0x0001ad44 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1ad54 else S.pc = 0x1ad48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ad40] = 2

EsoDoom.AotBlocks[0x1ad48] = function(S)
        -- 0x0001ad48 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001ad4c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001ad50 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ad48] = 3

EsoDoom.AotBlocks[0x1ad54] = function(S)
        -- 0x0001ad54 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001ad58 LUI
        S.R10 = 0x499000
        -- 0x0001ad5c ADDI
        S.R10 = BitAnd((S.R10 + (-1840)), 0xFFFFFFFF)
        -- 0x0001ad60 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001ad64 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001ad68 JAL
        S.pc = 0x19df0
        return
end
EsoDoom.AotBlockInsnCounts[0x1ad54] = 6

EsoDoom.AotBlocks[0x1ad6c] = function(S)
        -- 0x0001ad6c LUI
        S.R10 = 0x498000
        -- 0x0001ad70 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001ad74 ADDI
        S.R10 = BitAnd((S.R10 + (1208)), 0xFFFFFFFF)
        -- 0x0001ad78 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001ad7c JAL
        S.R1 = 0x1ad80
        S.pc = 0x1a394
        return
end
EsoDoom.AotBlockInsnCounts[0x1ad6c] = 5

EsoDoom.AotBlocks[0x1ad80] = function(S)
        -- 0x0001ad80 LUI
        S.R10 = 0x499000
        -- 0x0001ad84 ADDI
        S.R10 = BitAnd((S.R10 + (-1960)), 0xFFFFFFFF)
        -- 0x0001ad88 JAL
        S.R1 = 0x1ad8c
        S.pc = 0x1a880
        return
end
EsoDoom.AotBlockInsnCounts[0x1ad80] = 3

EsoDoom.AotBlocks[0x1ad8c] = function(S)
        -- 0x0001ad8c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001ad90 LUI
        S.R10 = 0x499000
        -- 0x0001ad94 ADDI
        S.R10 = BitAnd((S.R10 + (-1840)), 0xFFFFFFFF)
        -- 0x0001ad98 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001ad9c JAL
        S.pc = 0x19f7c
        return
end
EsoDoom.AotBlockInsnCounts[0x1ad8c] = 5

EsoDoom.AotBlocks[0x1ada0] = function(S)
        -- 0x0001ada0 LW
        S.R15 = S.mem[(S.R3 + (-680))] or 0
        -- 0x0001ada4 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0001ada8 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0001adac BEQ
        if S.R15 == S.R0 then S.pc = 0x1adbc else S.pc = 0x1adb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ada0] = 4

EsoDoom.AotBlocks[0x1adb0] = function(S)
        -- 0x0001adb0 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001adb4 SW
        S.mem[(S.R3 + (-680))] = S.R15
        -- 0x0001adb8 BEQ
        if S.R15 == S.R0 then S.pc = 0x1aecc else S.pc = 0x1adbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1adb0] = 3

EsoDoom.AotBlocks[0x1adb8] = function(S)
        -- 0x0001adb8 BEQ
        if S.R15 == S.R0 then S.pc = 0x1aecc else S.pc = 0x1adbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1adb8] = 1

EsoDoom.AotBlocks[0x1adbc] = function(S)
        -- 0x0001adbc LW
        S.R13 = S.mem[(S.R3 + (-672))] or 0
        -- 0x0001adc0 LW
        S.R15 = S.mem[(S.R3 + (-1400))] or 0
        -- 0x0001adc4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R13, S.R15), 0xFFFFFFFF)
        -- 0x0001adc8 BEQ
        if S.R15 == S.R0 then S.pc = 0x1ade4 else S.pc = 0x1adcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1adbc] = 4

EsoDoom.AotBlocks[0x1adcc] = function(S)
        -- 0x0001adcc LW
        S.R12 = S.mem[(S.R3 + (-652))] or 0
        -- 0x0001add0 LW
        S.R12 = S.mem[(S.R12 + (224))] or 0
        -- 0x0001add4 BEQ
        if S.R12 == S.R0 then S.pc = 0x1ade4 else S.pc = 0x1add8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1adcc] = 3

EsoDoom.AotBlocks[0x1add8] = function(S)
        -- 0x0001add8 LW
        S.R11 = S.mem[(S.R3 + (-676))] or 0
        -- 0x0001addc BEQ
        if S.R11 == S.R0 then S.pc = 0x1aed8 else S.pc = 0x1ade0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1add8] = 2

EsoDoom.AotBlocks[0x1ade0] = function(S)
        -- 0x0001ade0 BNE
        if S.R13 ~= S.R0 then S.pc = 0x1aed8 else S.pc = 0x1ade4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ade0] = 1

EsoDoom.AotBlocks[0x1ade4] = function(S)
        -- 0x0001ade4 LW
        S.R15 = S.mem[(S.R3 + (-772))] or 0
        -- 0x0001ade8 BEQ
        if S.R15 == S.R0 then S.pc = 0x1aec0 else S.pc = 0x1adec end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ade4] = 2

EsoDoom.AotBlocks[0x1adec] = function(S)
        -- 0x0001adec LUI
        S.R14 = 0x498000
        -- 0x0001adf0 ADDI
        S.R14 = BitAnd((S.R14 + (980)), 0xFFFFFFFF)
        -- 0x0001adf4 LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001adf8 BEQ
        if S.R15 == S.R0 then S.pc = 0x1ae24 else S.pc = 0x1adfc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1adec] = 4

EsoDoom.AotBlocks[0x1adfc] = function(S)
        -- 0x0001adfc LW
        S.R15 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0001ae00 BEQ
        if S.R15 == S.R0 then S.pc = 0x1af28 else S.pc = 0x1ae04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1adfc] = 2

EsoDoom.AotBlocks[0x1ae04] = function(S)
        -- 0x0001ae04 LUI
        S.R15 = 0x498000
        -- 0x0001ae08 ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x0001ae0c LBU
        do local a = S.R15 + (12); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001ae10 BEQ
        if S.R11 == S.R0 then S.pc = 0x1ae24 else S.pc = 0x1ae14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ae04] = 4

EsoDoom.AotBlocks[0x1ae14] = function(S)
        -- 0x0001ae14 ADDI
        S.R12 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0001ae18 BLTU
        if S.R12 < S.R11 then S.pc = 0x1b0a4 else S.pc = 0x1ae1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ae14] = 2

EsoDoom.AotBlocks[0x1ae1c] = function(S)
        -- 0x0001ae1c SB
        do local a = S.R3 + (-664)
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
        -- 0x0001ae20 SB
        do local a = S.R15 + (12)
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
        -- 0x0001ae24 LW
        S.R15 = S.mem[(S.R14 + (4))] or 0
        -- 0x0001ae28 BEQ
        if S.R15 == S.R0 then S.pc = 0x1ae58 else S.pc = 0x1ae2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ae1c] = 4

EsoDoom.AotBlocks[0x1ae20] = function(S)
        -- 0x0001ae20 SB
        do local a = S.R15 + (12)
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
        -- 0x0001ae24 LW
        S.R15 = S.mem[(S.R14 + (4))] or 0
        -- 0x0001ae28 BEQ
        if S.R15 == S.R0 then S.pc = 0x1ae58 else S.pc = 0x1ae2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ae20] = 3

EsoDoom.AotBlocks[0x1ae24] = function(S)
        -- 0x0001ae24 LW
        S.R15 = S.mem[(S.R14 + (4))] or 0
        -- 0x0001ae28 BEQ
        if S.R15 == S.R0 then S.pc = 0x1ae58 else S.pc = 0x1ae2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ae24] = 2

EsoDoom.AotBlocks[0x1ae2c] = function(S)
        -- 0x0001ae2c LW
        S.R12 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0001ae30 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001ae34 BEQ
        if S.R12 == S.R15 then S.pc = 0x1af1c else S.pc = 0x1ae38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ae2c] = 3

EsoDoom.AotBlocks[0x1ae38] = function(S)
        -- 0x0001ae38 LUI
        S.R15 = 0x498000
        -- 0x0001ae3c ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x0001ae40 LBU
        do local a = S.R15 + (300); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001ae44 BEQ
        if S.R11 == S.R0 then S.pc = 0x1ae58 else S.pc = 0x1ae48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ae38] = 4

EsoDoom.AotBlocks[0x1ae48] = function(S)
        -- 0x0001ae48 ADDI
        S.R12 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0001ae4c BLTU
        if S.R12 < S.R11 then S.pc = 0x1af34 else S.pc = 0x1ae50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ae48] = 2

EsoDoom.AotBlocks[0x1ae50] = function(S)
        -- 0x0001ae50 SB
        do local a = S.R3 + (-663)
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
        -- 0x0001ae54 SB
        do local a = S.R15 + (300)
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
        -- 0x0001ae58 LW
        S.R15 = S.mem[(S.R14 + (8))] or 0
        -- 0x0001ae5c BEQ
        if S.R15 == S.R0 then S.pc = 0x1ae8c else S.pc = 0x1ae60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ae50] = 4

EsoDoom.AotBlocks[0x1ae54] = function(S)
        -- 0x0001ae54 SB
        do local a = S.R15 + (300)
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
        -- 0x0001ae58 LW
        S.R15 = S.mem[(S.R14 + (8))] or 0
        -- 0x0001ae5c BEQ
        if S.R15 == S.R0 then S.pc = 0x1ae8c else S.pc = 0x1ae60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ae54] = 3

EsoDoom.AotBlocks[0x1ae58] = function(S)
        -- 0x0001ae58 LW
        S.R15 = S.mem[(S.R14 + (8))] or 0
        -- 0x0001ae5c BEQ
        if S.R15 == S.R0 then S.pc = 0x1ae8c else S.pc = 0x1ae60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ae58] = 2

EsoDoom.AotBlocks[0x1ae60] = function(S)
        -- 0x0001ae60 LW
        S.R12 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0001ae64 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001ae68 BEQ
        if S.R12 == S.R15 then S.pc = 0x1af10 else S.pc = 0x1ae6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ae60] = 3

EsoDoom.AotBlocks[0x1ae6c] = function(S)
        -- 0x0001ae6c LUI
        S.R15 = 0x498000
        -- 0x0001ae70 ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x0001ae74 LBU
        do local a = S.R15 + (588); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001ae78 BEQ
        if S.R11 == S.R0 then S.pc = 0x1ae8c else S.pc = 0x1ae7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ae6c] = 4

EsoDoom.AotBlocks[0x1ae78] = function(S)
        -- 0x0001ae78 BEQ
        if S.R11 == S.R0 then S.pc = 0x1ae8c else S.pc = 0x1ae7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ae78] = 1

EsoDoom.AotBlocks[0x1ae7c] = function(S)
        -- 0x0001ae7c ADDI
        S.R12 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0001ae80 BLTU
        if S.R12 < S.R11 then S.pc = 0x1b024 else S.pc = 0x1ae84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ae7c] = 2

EsoDoom.AotBlocks[0x1ae84] = function(S)
        -- 0x0001ae84 SB
        do local a = S.R3 + (-662)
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
        -- 0x0001ae88 SB
        do local a = S.R15 + (588)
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
        -- 0x0001ae8c LW
        S.R15 = S.mem[(S.R14 + (12))] or 0
        -- 0x0001ae90 BEQ
        if S.R15 == S.R0 then S.pc = 0x1aec0 else S.pc = 0x1ae94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ae84] = 4

EsoDoom.AotBlocks[0x1ae88] = function(S)
        -- 0x0001ae88 SB
        do local a = S.R15 + (588)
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
        -- 0x0001ae8c LW
        S.R15 = S.mem[(S.R14 + (12))] or 0
        -- 0x0001ae90 BEQ
        if S.R15 == S.R0 then S.pc = 0x1aec0 else S.pc = 0x1ae94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ae88] = 3

EsoDoom.AotBlocks[0x1ae8c] = function(S)
        -- 0x0001ae8c LW
        S.R15 = S.mem[(S.R14 + (12))] or 0
        -- 0x0001ae90 BEQ
        if S.R15 == S.R0 then S.pc = 0x1aec0 else S.pc = 0x1ae94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ae8c] = 2

EsoDoom.AotBlocks[0x1ae94] = function(S)
        -- 0x0001ae94 LW
        S.R14 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0001ae98 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0001ae9c BEQ
        if S.R14 == S.R15 then S.pc = 0x1aec0 else S.pc = 0x1aea0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ae94] = 3

EsoDoom.AotBlocks[0x1aea0] = function(S)
        -- 0x0001aea0 LUI
        S.R15 = 0x498000
        -- 0x0001aea4 ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x0001aea8 LBU
        do local a = S.R15 + (876); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001aeac BEQ
        if S.R11 == S.R0 then S.pc = 0x1aec0 else S.pc = 0x1aeb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1aea0] = 4

EsoDoom.AotBlocks[0x1aeb0] = function(S)
        -- 0x0001aeb0 ADDI
        S.R14 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0001aeb4 BLTU
        if S.R14 < S.R11 then S.pc = 0x1afb4 else S.pc = 0x1aeb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1aeb0] = 2

EsoDoom.AotBlocks[0x1aeb8] = function(S)
        -- 0x0001aeb8 SB
        do local a = S.R3 + (-661)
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
        -- 0x0001aebc SB
        do local a = S.R15 + (876)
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
        -- 0x0001aec0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001aec4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001aec8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1aeb8] = 5

EsoDoom.AotBlocks[0x1aebc] = function(S)
        -- 0x0001aebc SB
        do local a = S.R15 + (876)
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
        -- 0x0001aec0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001aec4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001aec8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1aebc] = 4

EsoDoom.AotBlocks[0x1aec0] = function(S)
        -- 0x0001aec0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001aec4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001aec8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1aec0] = 3

EsoDoom.AotBlocks[0x1aecc] = function(S)
        -- 0x0001aecc SW
        S.mem[(S.R3 + (-668))] = S.R0
        -- 0x0001aed0 SW
        S.mem[(S.R3 + (-676))] = S.R0
        -- 0x0001aed4 JAL
        S.pc = 0x1adbc
        return
end
EsoDoom.AotBlockInsnCounts[0x1aecc] = 3

EsoDoom.AotBlocks[0x1aed8] = function(S)
        -- 0x0001aed8 LUI
        S.R10 = 0x498000
        -- 0x0001aedc ADDI
        S.R10 = BitAnd((S.R10 + (1208)), 0xFFFFFFFF)
        -- 0x0001aee0 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001aee4 JAL
        S.R1 = 0x1aee8
        S.pc = 0x1a1d0
        return
end
EsoDoom.AotBlockInsnCounts[0x1aed8] = 4

EsoDoom.AotBlocks[0x1aee8] = function(S)
        -- 0x0001aee8 LW
        S.R10 = S.mem[(S.R3 + (-652))] or 0
        -- 0x0001aeec LW
        S.R12 = S.mem[(S.R3 + (-672))] or 0
        -- 0x0001aef0 ADDI
        S.R11 = BitAnd((S.R0 + (140)), 0xFFFFFFFF)
        -- 0x0001aef4 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001aef8 SW
        S.mem[(S.R10 + (224))] = S.R0
        -- 0x0001aefc SW
        S.mem[(S.R3 + (-680))] = S.R11
        -- 0x0001af00 SW
        S.mem[(S.R3 + (-676))] = S.R12
        -- 0x0001af04 SW
        S.mem[(S.R3 + (-672))] = S.R0
        -- 0x0001af08 SW
        S.mem[(S.R3 + (-668))] = S.R13
        -- 0x0001af0c JAL
        S.pc = 0x1ade4
        return
end
EsoDoom.AotBlockInsnCounts[0x1aee8] = 10

EsoDoom.AotBlocks[0x1af10] = function(S)
        -- 0x0001af10 LW
        S.R15 = S.mem[(S.R14 + (12))] or 0
        -- 0x0001af14 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1aea0 else S.pc = 0x1af18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1af10] = 2

EsoDoom.AotBlocks[0x1af18] = function(S)
        -- 0x0001af18 JAL
        S.pc = 0x1aec0
        return
end
EsoDoom.AotBlockInsnCounts[0x1af18] = 1

EsoDoom.AotBlocks[0x1af1c] = function(S)
        -- 0x0001af1c LW
        S.R15 = S.mem[(S.R14 + (8))] or 0
        -- 0x0001af20 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1ae6c else S.pc = 0x1af24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1af1c] = 2

EsoDoom.AotBlocks[0x1af24] = function(S)
        -- 0x0001af24 JAL
        S.pc = 0x1ae8c
        return
end
EsoDoom.AotBlockInsnCounts[0x1af24] = 1

EsoDoom.AotBlocks[0x1af28] = function(S)
        -- 0x0001af28 LW
        S.R15 = S.mem[(S.R14 + (4))] or 0
        -- 0x0001af2c BNE
        if S.R15 ~= S.R0 then S.pc = 0x1ae38 else S.pc = 0x1af30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1af28] = 2

EsoDoom.AotBlocks[0x1af30] = function(S)
        -- 0x0001af30 JAL
        S.pc = 0x1ae58
        return
end
EsoDoom.AotBlockInsnCounts[0x1af30] = 1

EsoDoom.AotBlocks[0x1af34] = function(S)
        -- 0x0001af34 LUI
        S.R16 = 0x498000
        -- 0x0001af38 ADDI
        S.R10 = BitAnd((S.R16 + (1776)), 0xFFFFFFFF)
        -- 0x0001af3c SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x0001af40 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x0001af44 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x0001af48 JAL
        S.R1 = 0x1af4c
        S.pc = 0x1a7c0
        return
end
EsoDoom.AotBlockInsnCounts[0x1af34] = 6

EsoDoom.AotBlocks[0x1af4c] = function(S)
        -- 0x0001af4c LUI
        S.R14 = 0x498000
        -- 0x0001af50 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001af54 ADDI
        S.R14 = BitAnd((S.R14 + (980)), 0xFFFFFFFF)
        -- 0x0001af58 BEQ
        if S.R10 == S.R0 then S.pc = 0x1ae54 else S.pc = 0x1af5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1af4c] = 4

EsoDoom.AotBlocks[0x1af5c] = function(S)
        -- 0x0001af5c LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001af60 ADDI
        S.R10 = BitAnd((S.R0 + (13)), 0xFFFFFFFF)
        -- 0x0001af64 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001af68 LUI
        S.R16 = 0x498000
        -- 0x0001af6c ADDI
        S.R12 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0001af70 BNE
        if S.R11 ~= S.R10 then S.pc = 0x1ae54 else S.pc = 0x1af74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1af5c] = 6

EsoDoom.AotBlocks[0x1af74] = function(S)
        -- 0x0001af74 LUI
        S.R11 = 0x498000
        -- 0x0001af78 LW
        S.R11 = S.mem[(S.R11 + (1876))] or 0
        -- 0x0001af7c BEQ
        if S.R11 == S.R0 then S.pc = 0x1af94 else S.pc = 0x1af80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1af74] = 3

EsoDoom.AotBlocks[0x1af80] = function(S)
        -- 0x0001af80 LW
        S.R13 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0001af84 LBU
        do local a = S.R3 + (-663); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001af88 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0001af8c BEQ
        if S.R11 == S.R13 then S.pc = 0x1b124 else S.pc = 0x1af90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1af80] = 4

EsoDoom.AotBlocks[0x1af90] = function(S)
        -- 0x0001af90 BEQ
        if S.R11 == S.R12 then S.pc = 0x1b124 else S.pc = 0x1af94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1af90] = 1

EsoDoom.AotBlocks[0x1af94] = function(S)
        -- 0x0001af94 ADDI
        S.R10 = BitAnd((S.R16 + (1776)), 0xFFFFFFFF)
        -- 0x0001af98 SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x0001af9c JAL
        S.R1 = 0x1afa0
        S.pc = 0x1a7a8
        return
end
EsoDoom.AotBlockInsnCounts[0x1af94] = 3

EsoDoom.AotBlocks[0x1afa0] = function(S)
        -- 0x0001afa0 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001afa4 LUI
        S.R14 = 0x498000
        -- 0x0001afa8 ADDI
        S.R14 = BitAnd((S.R14 + (980)), 0xFFFFFFFF)
        -- 0x0001afac SB
        do local a = S.R15 + (300)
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
        -- 0x0001afb0 JAL
        S.pc = 0x1ae58
        return
end
EsoDoom.AotBlockInsnCounts[0x1afa0] = 5

EsoDoom.AotBlocks[0x1afb4] = function(S)
        -- 0x0001afb4 LUI
        S.R16 = 0x498000
        -- 0x0001afb8 ADDI
        S.R10 = BitAnd((S.R16 + (2016)), 0xFFFFFFFF)
        -- 0x0001afbc SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x0001afc0 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x0001afc4 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x0001afc8 JAL
        S.R1 = 0x1afcc
        S.pc = 0x1a7c0
        return
end
EsoDoom.AotBlockInsnCounts[0x1afb4] = 6

EsoDoom.AotBlocks[0x1afcc] = function(S)
        -- 0x0001afcc LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001afd0 BEQ
        if S.R10 == S.R0 then S.pc = 0x1aebc else S.pc = 0x1afd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1afcc] = 2

EsoDoom.AotBlocks[0x1afd4] = function(S)
        -- 0x0001afd4 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001afd8 ADDI
        S.R12 = BitAnd((S.R0 + (13)), 0xFFFFFFFF)
        -- 0x0001afdc LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001afe0 LUI
        S.R16 = 0x498000
        -- 0x0001afe4 ADDI
        S.R14 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0001afe8 BNE
        if S.R11 ~= S.R12 then S.pc = 0x1aebc else S.pc = 0x1afec end
        return
end
EsoDoom.AotBlockInsnCounts[0x1afd4] = 6

EsoDoom.AotBlocks[0x1afec] = function(S)
        -- 0x0001afec LUI
        S.R12 = 0x499000
        -- 0x0001aff0 LW
        S.R12 = S.mem[(S.R12 + (-1980))] or 0
        -- 0x0001aff4 BEQ
        if S.R12 == S.R0 then S.pc = 0x1b00c else S.pc = 0x1aff8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1afec] = 3

EsoDoom.AotBlocks[0x1aff8] = function(S)
        -- 0x0001aff8 LW
        S.R13 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0001affc LBU
        do local a = S.R3 + (-661); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001b000 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0001b004 BEQ
        if S.R12 == S.R13 then S.pc = 0x1b1a4 else S.pc = 0x1b008 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1aff8] = 4

EsoDoom.AotBlocks[0x1b008] = function(S)
        -- 0x0001b008 BEQ
        if S.R12 == S.R14 then S.pc = 0x1b1a4 else S.pc = 0x1b00c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b008] = 1

EsoDoom.AotBlocks[0x1b00c] = function(S)
        -- 0x0001b00c ADDI
        S.R10 = BitAnd((S.R16 + (2016)), 0xFFFFFFFF)
        -- 0x0001b010 SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x0001b014 JAL
        S.R1 = 0x1b018
        S.pc = 0x1a7a8
        return
end
EsoDoom.AotBlockInsnCounts[0x1b00c] = 3

EsoDoom.AotBlocks[0x1b018] = function(S)
        -- 0x0001b018 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001b01c SB
        do local a = S.R15 + (876)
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
        -- 0x0001b020 JAL
        S.pc = 0x1aec0
        return
end
EsoDoom.AotBlockInsnCounts[0x1b018] = 3

EsoDoom.AotBlocks[0x1b024] = function(S)
        -- 0x0001b024 LUI
        S.R16 = 0x498000
        -- 0x0001b028 ADDI
        S.R10 = BitAnd((S.R16 + (1896)), 0xFFFFFFFF)
        -- 0x0001b02c SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x0001b030 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x0001b034 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x0001b038 JAL
        S.R1 = 0x1b03c
        S.pc = 0x1a7c0
        return
end
EsoDoom.AotBlockInsnCounts[0x1b024] = 6

EsoDoom.AotBlocks[0x1b03c] = function(S)
        -- 0x0001b03c LUI
        S.R14 = 0x498000
        -- 0x0001b040 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001b044 ADDI
        S.R14 = BitAnd((S.R14 + (980)), 0xFFFFFFFF)
        -- 0x0001b048 BEQ
        if S.R10 == S.R0 then S.pc = 0x1ae88 else S.pc = 0x1b04c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b03c] = 4

EsoDoom.AotBlocks[0x1b04c] = function(S)
        -- 0x0001b04c LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001b050 ADDI
        S.R10 = BitAnd((S.R0 + (13)), 0xFFFFFFFF)
        -- 0x0001b054 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001b058 LUI
        S.R16 = 0x498000
        -- 0x0001b05c ADDI
        S.R12 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0001b060 BNE
        if S.R11 ~= S.R10 then S.pc = 0x1ae88 else S.pc = 0x1b064 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b04c] = 6

EsoDoom.AotBlocks[0x1b064] = function(S)
        -- 0x0001b064 LUI
        S.R11 = 0x498000
        -- 0x0001b068 LW
        S.R11 = S.mem[(S.R11 + (1996))] or 0
        -- 0x0001b06c BEQ
        if S.R11 == S.R0 then S.pc = 0x1b084 else S.pc = 0x1b070 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b064] = 3

EsoDoom.AotBlocks[0x1b070] = function(S)
        -- 0x0001b070 LW
        S.R13 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0001b074 LBU
        do local a = S.R3 + (-662); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001b078 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0001b07c BEQ
        if S.R11 == S.R13 then S.pc = 0x1b164 else S.pc = 0x1b080 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b070] = 4

EsoDoom.AotBlocks[0x1b080] = function(S)
        -- 0x0001b080 BEQ
        if S.R11 == S.R12 then S.pc = 0x1b164 else S.pc = 0x1b084 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b080] = 1

EsoDoom.AotBlocks[0x1b084] = function(S)
        -- 0x0001b084 ADDI
        S.R10 = BitAnd((S.R16 + (1896)), 0xFFFFFFFF)
        -- 0x0001b088 SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x0001b08c JAL
        S.R1 = 0x1b090
        S.pc = 0x1a7a8
        return
end
EsoDoom.AotBlockInsnCounts[0x1b084] = 3

EsoDoom.AotBlocks[0x1b090] = function(S)
        -- 0x0001b090 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001b094 LUI
        S.R14 = 0x498000
        -- 0x0001b098 ADDI
        S.R14 = BitAnd((S.R14 + (980)), 0xFFFFFFFF)
        -- 0x0001b09c SB
        do local a = S.R15 + (588)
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
        -- 0x0001b0a0 JAL
        S.pc = 0x1ae8c
        return
end
EsoDoom.AotBlockInsnCounts[0x1b090] = 5

EsoDoom.AotBlocks[0x1b0a4] = function(S)
        -- 0x0001b0a4 LUI
        S.R16 = 0x498000
        -- 0x0001b0a8 ADDI
        S.R10 = BitAnd((S.R16 + (1656)), 0xFFFFFFFF)
        -- 0x0001b0ac SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x0001b0b0 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x0001b0b4 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x0001b0b8 JAL
        S.R1 = 0x1b0bc
        S.pc = 0x1a7c0
        return
end
EsoDoom.AotBlockInsnCounts[0x1b0a4] = 6

EsoDoom.AotBlocks[0x1b0bc] = function(S)
        -- 0x0001b0bc LUI
        S.R14 = 0x498000
        -- 0x0001b0c0 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001b0c4 ADDI
        S.R14 = BitAnd((S.R14 + (980)), 0xFFFFFFFF)
        -- 0x0001b0c8 BEQ
        if S.R10 == S.R0 then S.pc = 0x1ae20 else S.pc = 0x1b0cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b0bc] = 4

EsoDoom.AotBlocks[0x1b0cc] = function(S)
        -- 0x0001b0cc LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001b0d0 ADDI
        S.R10 = BitAnd((S.R0 + (13)), 0xFFFFFFFF)
        -- 0x0001b0d4 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001b0d8 LUI
        S.R16 = 0x498000
        -- 0x0001b0dc ADDI
        S.R12 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0001b0e0 BNE
        if S.R11 ~= S.R10 then S.pc = 0x1ae20 else S.pc = 0x1b0e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b0cc] = 6

EsoDoom.AotBlocks[0x1b0e4] = function(S)
        -- 0x0001b0e4 ADDI
        S.R11 = BitAnd((S.R16 + (1656)), 0xFFFFFFFF)
        -- 0x0001b0e8 LW
        S.R11 = S.mem[(S.R11 + (100))] or 0
        -- 0x0001b0ec BEQ
        if S.R11 == S.R0 then S.pc = 0x1b104 else S.pc = 0x1b0f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b0e4] = 3

EsoDoom.AotBlocks[0x1b0f0] = function(S)
        -- 0x0001b0f0 LW
        S.R13 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0001b0f4 LBU
        do local a = S.R3 + (-664); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001b0f8 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0001b0fc BEQ
        if S.R11 == S.R13 then S.pc = 0x1b1e4 else S.pc = 0x1b100 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b0f0] = 4

EsoDoom.AotBlocks[0x1b100] = function(S)
        -- 0x0001b100 BEQ
        if S.R11 == S.R12 then S.pc = 0x1b1e4 else S.pc = 0x1b104 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b100] = 1

EsoDoom.AotBlocks[0x1b104] = function(S)
        -- 0x0001b104 ADDI
        S.R10 = BitAnd((S.R16 + (1656)), 0xFFFFFFFF)
        -- 0x0001b108 SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x0001b10c JAL
        S.R1 = 0x1b110
        S.pc = 0x1a7a8
        return
end
EsoDoom.AotBlockInsnCounts[0x1b104] = 3

EsoDoom.AotBlocks[0x1b110] = function(S)
        -- 0x0001b110 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001b114 LUI
        S.R14 = 0x498000
        -- 0x0001b118 ADDI
        S.R14 = BitAnd((S.R14 + (980)), 0xFFFFFFFF)
        -- 0x0001b11c SB
        do local a = S.R15 + (12)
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
        -- 0x0001b120 JAL
        S.pc = 0x1ae24
        return
end
EsoDoom.AotBlockInsnCounts[0x1b110] = 5

EsoDoom.AotBlocks[0x1b124] = function(S)
        -- 0x0001b124 LUI
        S.R13 = 0x485000
        -- 0x0001b128 LW
        S.R11 = S.mem[(S.R13 + (-1824))] or 0
        -- 0x0001b12c LUI
        S.R12 = 0x498000
        -- 0x0001b130 LUI
        S.R10 = 0x498000
        -- 0x0001b134 ADDI
        S.R12 = BitAnd((S.R12 + (1792)), 0xFFFFFFFF)
        -- 0x0001b138 ADDI
        S.R10 = BitAnd((S.R10 + (1208)), 0xFFFFFFFF)
        -- 0x0001b13c SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x0001b140 JAL
        S.R1 = 0x1b144
        S.pc = 0x1a1d0
        return
end
EsoDoom.AotBlockInsnCounts[0x1b124] = 8

EsoDoom.AotBlocks[0x1b144] = function(S)
        -- 0x0001b144 ADDI
        S.R13 = BitAnd((S.R0 + (140)), 0xFFFFFFFF)
        -- 0x0001b148 SW
        S.mem[(S.R3 + (-680))] = S.R13
        -- 0x0001b14c ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001b150 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001b154 SW
        S.mem[(S.R3 + (-676))] = S.R13
        -- 0x0001b158 SW
        S.mem[(S.R3 + (-668))] = S.R13
        -- 0x0001b15c LUI
        S.R16 = 0x498000
        -- 0x0001b160 JAL
        S.pc = 0x1af94
        return
end
EsoDoom.AotBlockInsnCounts[0x1b144] = 8

EsoDoom.AotBlocks[0x1b164] = function(S)
        -- 0x0001b164 LUI
        S.R13 = 0x485000
        -- 0x0001b168 LW
        S.R11 = S.mem[(S.R13 + (-1820))] or 0
        -- 0x0001b16c LUI
        S.R12 = 0x498000
        -- 0x0001b170 LUI
        S.R10 = 0x498000
        -- 0x0001b174 ADDI
        S.R12 = BitAnd((S.R12 + (1912)), 0xFFFFFFFF)
        -- 0x0001b178 ADDI
        S.R10 = BitAnd((S.R10 + (1208)), 0xFFFFFFFF)
        -- 0x0001b17c SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x0001b180 JAL
        S.R1 = 0x1b184
        S.pc = 0x1a1d0
        return
end
EsoDoom.AotBlockInsnCounts[0x1b164] = 8

EsoDoom.AotBlocks[0x1b184] = function(S)
        -- 0x0001b184 ADDI
        S.R13 = BitAnd((S.R0 + (140)), 0xFFFFFFFF)
        -- 0x0001b188 SW
        S.mem[(S.R3 + (-680))] = S.R13
        -- 0x0001b18c ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001b190 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001b194 SW
        S.mem[(S.R3 + (-676))] = S.R13
        -- 0x0001b198 SW
        S.mem[(S.R3 + (-668))] = S.R13
        -- 0x0001b19c LUI
        S.R16 = 0x498000
        -- 0x0001b1a0 JAL
        S.pc = 0x1b084
        return
end
EsoDoom.AotBlockInsnCounts[0x1b184] = 8

EsoDoom.AotBlocks[0x1b1a4] = function(S)
        -- 0x0001b1a4 LUI
        S.R14 = 0x485000
        -- 0x0001b1a8 LW
        S.R11 = S.mem[(S.R14 + (-1816))] or 0
        -- 0x0001b1ac LUI
        S.R12 = 0x498000
        -- 0x0001b1b0 LUI
        S.R10 = 0x498000
        -- 0x0001b1b4 ADDI
        S.R12 = BitAnd((S.R12 + (2032)), 0xFFFFFFFF)
        -- 0x0001b1b8 ADDI
        S.R10 = BitAnd((S.R10 + (1208)), 0xFFFFFFFF)
        -- 0x0001b1bc SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x0001b1c0 JAL
        S.R1 = 0x1b1c4
        S.pc = 0x1a1d0
        return
end
EsoDoom.AotBlockInsnCounts[0x1b1a4] = 8

EsoDoom.AotBlocks[0x1b1c4] = function(S)
        -- 0x0001b1c4 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001b1c8 ADDI
        S.R11 = BitAnd((S.R0 + (140)), 0xFFFFFFFF)
        -- 0x0001b1cc LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001b1d0 SW
        S.mem[(S.R3 + (-680))] = S.R11
        -- 0x0001b1d4 SW
        S.mem[(S.R3 + (-676))] = S.R14
        -- 0x0001b1d8 SW
        S.mem[(S.R3 + (-668))] = S.R14
        -- 0x0001b1dc LUI
        S.R16 = 0x498000
        -- 0x0001b1e0 JAL
        S.pc = 0x1b00c
        return
end
EsoDoom.AotBlockInsnCounts[0x1b1c4] = 8

EsoDoom.AotBlocks[0x1b1e4] = function(S)
        -- 0x0001b1e4 LUI
        S.R13 = 0x485000
        -- 0x0001b1e8 LW
        S.R11 = S.mem[(S.R13 + (-1828))] or 0
        -- 0x0001b1ec LUI
        S.R12 = 0x498000
        -- 0x0001b1f0 LUI
        S.R10 = 0x498000
        -- 0x0001b1f4 ADDI
        S.R12 = BitAnd((S.R12 + (1672)), 0xFFFFFFFF)
        -- 0x0001b1f8 ADDI
        S.R10 = BitAnd((S.R10 + (1208)), 0xFFFFFFFF)
        -- 0x0001b1fc SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x0001b200 JAL
        S.R1 = 0x1b204
        S.pc = 0x1a1d0
        return
end
EsoDoom.AotBlockInsnCounts[0x1b1e4] = 8

EsoDoom.AotBlocks[0x1b204] = function(S)
        -- 0x0001b204 ADDI
        S.R13 = BitAnd((S.R0 + (140)), 0xFFFFFFFF)
        -- 0x0001b208 SW
        S.mem[(S.R3 + (-680))] = S.R13
        -- 0x0001b20c ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001b210 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001b214 SW
        S.mem[(S.R3 + (-676))] = S.R13
        -- 0x0001b218 SW
        S.mem[(S.R3 + (-668))] = S.R13
        -- 0x0001b21c LUI
        S.R16 = 0x498000
        -- 0x0001b220 JAL
        S.pc = 0x1b104
        return
end
EsoDoom.AotBlockInsnCounts[0x1b204] = 8

EsoDoom.AotBlocks[0x1b224] = function(S)
        -- 0x0001b224 LW
        S.R14 = S.mem[(S.R3 + (-692))] or 0
        -- 0x0001b228 LW
        S.R15 = S.mem[(S.R3 + (-688))] or 0
        -- 0x0001b22c BEQ
        if S.R15 == S.R14 then S.pc = 0x1b250 else S.pc = 0x1b230 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b224] = 3

EsoDoom.AotBlocks[0x1b230] = function(S)
        -- 0x0001b230 LUI
        S.R15 = 0x498000
        -- 0x0001b234 ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0001b238 ADDI
        S.R15 = BitAnd((S.R15 + (1080)), 0xFFFFFFFF)
        -- 0x0001b23c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001b240 ANDI
        S.R14 = EsoDoom.BitAnd(S.R12, 0x7f)
        -- 0x0001b244 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001b248 SW
        S.mem[(S.R3 + (-692))] = S.R14
        -- 0x0001b24c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b230] = 8

EsoDoom.AotBlocks[0x1b250] = function(S)
        -- 0x0001b250 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001b254 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b250] = 2

EsoDoom.AotBlocks[0x1b258] = function(S)
        -- 0x0001b258 LW
        S.R15 = S.mem[(S.R10 + (4))] or 0
        -- 0x0001b25c ADDI
        S.R14 = BitAnd((S.R0 + (182)), 0xFFFFFFFF)
        -- 0x0001b260 BEQ
        if S.R15 == S.R14 then S.pc = 0x1b344 else S.pc = 0x1b264 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b258] = 3

EsoDoom.AotBlocks[0x1b264] = function(S)
        -- 0x0001b264 ADDI
        S.R13 = BitAnd((S.R0 + (184)), 0xFFFFFFFF)
        -- 0x0001b268 LW
        S.R14 = S.mem[(S.R10 + (0))] or 0
        -- 0x0001b26c BEQ
        if S.R15 == S.R13 then S.pc = 0x1b33c else S.pc = 0x1b270 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b264] = 3

EsoDoom.AotBlocks[0x1b270] = function(S)
        -- 0x0001b270 BNE
        if S.R14 ~= S.R0 then S.pc = 0x1b344 else S.pc = 0x1b274 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b270] = 1

EsoDoom.AotBlocks[0x1b274] = function(S)
        -- 0x0001b274 LW
        S.R14 = S.mem[(S.R3 + (-656))] or 0
        -- 0x0001b278 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0001b27c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0001b280 BNE
        if S.R14 ~= S.R0 then S.pc = 0x1b350 else S.pc = 0x1b284 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b274] = 4

EsoDoom.AotBlocks[0x1b284] = function(S)
        -- 0x0001b284 LW
        S.R14 = S.mem[(S.R3 + (-1488))] or 0
        -- 0x0001b288 BEQ
        if S.R15 == S.R14 then S.pc = 0x1b464 else S.pc = 0x1b28c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b284] = 2

EsoDoom.AotBlocks[0x1b28c] = function(S)
        -- 0x0001b28c LW
        S.R15 = S.mem[(S.R3 + (-772))] or 0
        -- 0x0001b290 BEQ
        if S.R15 == S.R0 then S.pc = 0x1b328 else S.pc = 0x1b294 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b28c] = 2

EsoDoom.AotBlocks[0x1b294] = function(S)
        -- 0x0001b294 LW
        S.R14 = S.mem[(S.R10 + (8))] or 0
        -- 0x0001b298 LW
        S.R15 = S.mem[(S.R3 + (-1504))] or 0
        -- 0x0001b29c BEQ
        if S.R14 == S.R15 then S.pc = 0x1b58c else S.pc = 0x1b2a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b294] = 3

EsoDoom.AotBlocks[0x1b2a0] = function(S)
        -- 0x0001b2a0 LUI
        S.R15 = 0x498000
        -- 0x0001b2a4 ADDI
        S.R15 = BitAnd((S.R15 + (980)), 0xFFFFFFFF)
        -- 0x0001b2a8 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001b2ac LW
        S.R12 = S.mem[(S.R15 + (4))] or 0
        -- 0x0001b2b0 LW
        S.R13 = S.mem[(S.R15 + (8))] or 0
        -- 0x0001b2b4 LW
        S.R17 = S.mem[(S.R15 + (12))] or 0
        -- 0x0001b2b8 ADD
        S.R15 = BitAnd((S.R11 + S.R12), 0xFFFFFFFF)
        -- 0x0001b2bc ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0001b2c0 ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x0001b2c4 ADDI
        S.R10 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001b2c8 BGE
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1b328 else S.pc = 0x1b2cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b2a0] = 11

EsoDoom.AotBlocks[0x1b2cc] = function(S)
        -- 0x0001b2cc LUI
        S.R15 = 0x499000
        -- 0x0001b2d0 ADDI
        S.R15 = BitAnd((S.R15 + (-1468)), 0xFFFFFFFF)
        -- 0x0001b2d4 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001b2d8 BEQ
        if S.R10 == S.R14 then S.pc = 0x1b620 else S.pc = 0x1b2dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b2cc] = 4

EsoDoom.AotBlocks[0x1b2dc] = function(S)
        -- 0x0001b2dc LW
        S.R11 = S.mem[(S.R15 + (4))] or 0
        -- 0x0001b2e0 BEQ
        if S.R14 == S.R11 then S.pc = 0x1b5d0 else S.pc = 0x1b2e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b2dc] = 2

EsoDoom.AotBlocks[0x1b2e4] = function(S)
        -- 0x0001b2e4 LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x0001b2e8 BEQ
        if S.R14 == S.R12 then S.pc = 0x1b66c else S.pc = 0x1b2ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b2e4] = 2

EsoDoom.AotBlocks[0x1b2ec] = function(S)
        -- 0x0001b2ec LW
        S.R15 = S.mem[(S.R15 + (12))] or 0
        -- 0x0001b2f0 BNE
        if S.R14 ~= S.R15 then S.pc = 0x1b328 else S.pc = 0x1b2f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b2ec] = 2

EsoDoom.AotBlocks[0x1b2f4] = function(S)
        -- 0x0001b2f4 LW
        S.R14 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0001b2f8 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0001b2fc BEQ
        if S.R17 == S.R0 then S.pc = 0x1b6d0 else S.pc = 0x1b300 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b2f4] = 3

EsoDoom.AotBlocks[0x1b300] = function(S)
        -- 0x0001b300 BNE
        if S.R14 ~= S.R15 then S.pc = 0x1b78c else S.pc = 0x1b304 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b300] = 1

EsoDoom.AotBlocks[0x1b304] = function(S)
        -- 0x0001b304 LW
        S.R15 = S.mem[(S.R3 + (-700))] or 0
        -- 0x0001b308 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001b30c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001b310 SW
        S.mem[(S.R3 + (-700))] = S.R15
        -- 0x0001b314 LW
        S.R14 = S.mem[(S.R3 + (-652))] or 0
        -- 0x0001b318 BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1b73c else S.pc = 0x1b31c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b304] = 6

EsoDoom.AotBlocks[0x1b31c] = function(S)
        -- 0x0001b31c LUI
        S.R15 = 0x67000
        -- 0x0001b320 ADDI
        S.R15 = BitAnd((S.R15 + (-676)), 0xFFFFFFFF)
        -- 0x0001b324 SW
        S.mem[(S.R14 + (224))] = S.R15
        -- 0x0001b328 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001b32c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001b330 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001b334 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001b338 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b31c] = 8

EsoDoom.AotBlocks[0x1b328] = function(S)
        -- 0x0001b328 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001b32c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001b330 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001b334 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001b338 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b328] = 5

EsoDoom.AotBlocks[0x1b32c] = function(S)
        -- 0x0001b32c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001b330 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001b334 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001b338 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b32c] = 4

EsoDoom.AotBlocks[0x1b33c] = function(S)
        -- 0x0001b33c SLTIU
        S.R14 = (S.R14 < 0x1) and 1 or 0
        -- 0x0001b340 SW
        S.mem[(S.R3 + (-696))] = S.R14
        -- 0x0001b344 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001b348 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001b34c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b33c] = 5

EsoDoom.AotBlocks[0x1b344] = function(S)
        -- 0x0001b344 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001b348 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001b34c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b344] = 3

EsoDoom.AotBlocks[0x1b350] = function(S)
        -- 0x0001b350 LW
        S.R14 = S.mem[(S.R3 + (-696))] or 0
        -- 0x0001b354 BEQ
        if S.R14 == S.R0 then S.pc = 0x1b478 else S.pc = 0x1b358 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b350] = 2

EsoDoom.AotBlocks[0x1b358] = function(S)
        -- 0x0001b358 ADDI
        S.R15 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0001b35c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x0001b360 ADDI
        S.R14 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0001b364 BLTU
        if S.R14 < S.R15 then S.pc = 0x1b328 else S.pc = 0x1b368 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b358] = 4

EsoDoom.AotBlocks[0x1b368] = function(S)
        -- 0x0001b368 LW
        S.R31 = S.mem[(S.R3 + (-688))] or 0
        -- 0x0001b36c LUI
        S.R14 = 0x485000
        -- 0x0001b370 LW
        S.R6 = S.mem[(S.R3 + (-692))] or 0
        -- 0x0001b374 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001b378 ADDI
        S.R14 = BitAnd((S.R14 + (-1812)), 0xFFFFFFFF)
        -- 0x0001b37c ADDI
        S.R10 = BitAnd((S.R31 + (1)), 0xFFFFFFFF)
        -- 0x0001b380 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0001b384 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0x7f)
        -- 0x0001b388 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001b38c BEQ
        if S.R10 == S.R6 then S.pc = 0x1b4b4 else S.pc = 0x1b390 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b368] = 10

EsoDoom.AotBlocks[0x1b390] = function(S)
        -- 0x0001b390 LUI
        S.R15 = 0x498000
        -- 0x0001b394 ADDI
        S.R15 = BitAnd((S.R15 + (1080)), 0xFFFFFFFF)
        -- 0x0001b398 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001b39c ADDI
        S.R14 = BitAnd((S.R0 + (13)), 0xFFFFFFFF)
        -- 0x0001b3a0 ADD
        S.R15 = BitAnd((S.R15 + S.R31), 0xFFFFFFFF)
        -- 0x0001b3a4 SB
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
        -- 0x0001b3a8 SW
        S.mem[(S.R3 + (-688))] = S.R10
        -- 0x0001b3ac ADDI
        S.R14 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0001b3b0 BEQ
        if S.R13 == S.R0 then S.pc = 0x1b6fc else S.pc = 0x1b3b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b390] = 9

EsoDoom.AotBlocks[0x1b3b4] = function(S)
        -- 0x0001b3b4 LW
        S.R30 = S.mem[(S.R3 + (-652))] or 0
        -- 0x0001b3b8 ADDI
        S.R31 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001b3bc ANDI
        S.R10 = EsoDoom.BitAnd(S.R14, 0x7f)
        -- 0x0001b3c0 LUI
        S.R28 = 0x498000
        -- 0x0001b3c4 ADDI
        S.R28 = BitAnd((S.R28 + (1080)), 0xFFFFFFFF)
        -- 0x0001b3c8 ADDI
        S.R15 = BitAnd((S.R31 + (0)), 0xFFFFFFFF)
        -- 0x0001b3cc ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0001b3d0 ADDI
        S.R29 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001b3d4 ADDI
        S.R12 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001b3d8 ADD
        S.R17 = BitAnd((S.R28 + S.R15), 0xFFFFFFFF)
        -- 0x0001b3dc ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001b3e0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x7f)
        -- 0x0001b3e4 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0001b3e8 BEQ
        if S.R6 == S.R15 then S.pc = 0x1b544 else S.pc = 0x1b3ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b3b4] = 14

EsoDoom.AotBlocks[0x1b3c0] = function(S)
        -- 0x0001b3c0 LUI
        S.R28 = 0x498000
        -- 0x0001b3c4 ADDI
        S.R28 = BitAnd((S.R28 + (1080)), 0xFFFFFFFF)
        -- 0x0001b3c8 ADDI
        S.R15 = BitAnd((S.R31 + (0)), 0xFFFFFFFF)
        -- 0x0001b3cc ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0001b3d0 ADDI
        S.R29 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001b3d4 ADDI
        S.R12 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001b3d8 ADD
        S.R17 = BitAnd((S.R28 + S.R15), 0xFFFFFFFF)
        -- 0x0001b3dc ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001b3e0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x7f)
        -- 0x0001b3e4 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0001b3e8 BEQ
        if S.R6 == S.R15 then S.pc = 0x1b544 else S.pc = 0x1b3ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b3c0] = 11

EsoDoom.AotBlocks[0x1b3c8] = function(S)
        -- 0x0001b3c8 ADDI
        S.R15 = BitAnd((S.R31 + (0)), 0xFFFFFFFF)
        -- 0x0001b3cc ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0001b3d0 ADDI
        S.R29 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001b3d4 ADDI
        S.R12 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001b3d8 ADD
        S.R17 = BitAnd((S.R28 + S.R15), 0xFFFFFFFF)
        -- 0x0001b3dc ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001b3e0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x7f)
        -- 0x0001b3e4 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0001b3e8 BEQ
        if S.R6 == S.R15 then S.pc = 0x1b544 else S.pc = 0x1b3ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b3c8] = 9

EsoDoom.AotBlocks[0x1b3d4] = function(S)
        -- 0x0001b3d4 ADDI
        S.R12 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001b3d8 ADD
        S.R17 = BitAnd((S.R28 + S.R15), 0xFFFFFFFF)
        -- 0x0001b3dc ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001b3e0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x7f)
        -- 0x0001b3e4 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0001b3e8 BEQ
        if S.R6 == S.R15 then S.pc = 0x1b544 else S.pc = 0x1b3ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b3d4] = 6

EsoDoom.AotBlocks[0x1b3ec] = function(S)
        -- 0x0001b3ec SB
        do local a = S.R17 + (0)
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
        -- 0x0001b3f0 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001b3f4 ADDI
        S.R29 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001b3f8 BNE
        if S.R13 ~= S.R0 then S.pc = 0x1b3d4 else S.pc = 0x1b3fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b3ec] = 4

EsoDoom.AotBlocks[0x1b3fc] = function(S)
        -- 0x0001b3fc ADDI
        S.R10 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001b400 SW
        S.mem[(S.R3 + (-688))] = S.R15
        -- 0x0001b404 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0x7f)
        -- 0x0001b408 BEQ
        if S.R6 == S.R10 then S.pc = 0x1b578 else S.pc = 0x1b40c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b3fc] = 4

EsoDoom.AotBlocks[0x1b408] = function(S)
        -- 0x0001b408 BEQ
        if S.R6 == S.R10 then S.pc = 0x1b578 else S.pc = 0x1b40c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b408] = 1

EsoDoom.AotBlocks[0x1b40c] = function(S)
        -- 0x0001b40c LUI
        S.R14 = 0x498000
        -- 0x0001b410 ADDI
        S.R14 = BitAnd((S.R14 + (1080)), 0xFFFFFFFF)
        -- 0x0001b414 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0001b418 ADDI
        S.R14 = BitAnd((S.R0 + (13)), 0xFFFFFFFF)
        -- 0x0001b41c SW
        S.mem[(S.R3 + (-688))] = S.R10
        -- 0x0001b420 SB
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
        -- 0x0001b424 LUI
        S.R15 = 0x498000
        -- 0x0001b428 ADDI
        S.R10 = BitAnd((S.R15 + (996)), 0xFFFFFFFF)
        -- 0x0001b42c ADDI
        S.R12 = BitAnd((S.R0 + (81)), 0xFFFFFFFF)
        -- 0x0001b430 SW
        S.mem[(S.R2 + (12))] = S.R7
        -- 0x0001b434 SW
        S.mem[(S.R3 + (-656))] = S.R0
        -- 0x0001b438 JAL
        S.R1 = 0x1b43c
        S.pc = 0x1f388
        return
end
EsoDoom.AotBlockInsnCounts[0x1b40c] = 12

EsoDoom.AotBlocks[0x1b424] = function(S)
        -- 0x0001b424 LUI
        S.R15 = 0x498000
        -- 0x0001b428 ADDI
        S.R10 = BitAnd((S.R15 + (996)), 0xFFFFFFFF)
        -- 0x0001b42c ADDI
        S.R12 = BitAnd((S.R0 + (81)), 0xFFFFFFFF)
        -- 0x0001b430 SW
        S.mem[(S.R2 + (12))] = S.R7
        -- 0x0001b434 SW
        S.mem[(S.R3 + (-656))] = S.R0
        -- 0x0001b438 JAL
        S.R1 = 0x1b43c
        S.pc = 0x1f388
        return
end
EsoDoom.AotBlockInsnCounts[0x1b424] = 6

EsoDoom.AotBlocks[0x1b43c] = function(S)
        -- 0x0001b43c LW
        S.R7 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001b440 LUI
        S.R15 = 0x498000
        -- 0x0001b444 ADDI
        S.R15 = BitAnd((S.R15 + (996)), 0xFFFFFFFF)
        -- 0x0001b448 LW
        S.R14 = S.mem[(S.R3 + (-652))] or 0
        -- 0x0001b44c SW
        S.mem[(S.R14 + (224))] = S.R15
        -- 0x0001b450 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001b454 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001b458 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001b45c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001b460 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b43c] = 10

EsoDoom.AotBlocks[0x1b450] = function(S)
        -- 0x0001b450 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001b454 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001b458 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001b45c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001b460 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b450] = 5

EsoDoom.AotBlocks[0x1b454] = function(S)
        -- 0x0001b454 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001b458 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001b45c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001b460 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b454] = 4

EsoDoom.AotBlocks[0x1b464] = function(S)
        -- 0x0001b464 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001b468 ADDI
        S.R14 = BitAnd((S.R0 + (140)), 0xFFFFFFFF)
        -- 0x0001b46c SW
        S.mem[(S.R3 + (-668))] = S.R12
        -- 0x0001b470 SW
        S.mem[(S.R3 + (-680))] = S.R14
        -- 0x0001b474 JAL
        S.pc = 0x1b450
        return
end
EsoDoom.AotBlockInsnCounts[0x1b464] = 5

EsoDoom.AotBlocks[0x1b478] = function(S)
        -- 0x0001b478 LBU
        do local a = S.R10 + (8); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001b47c LUI
        S.R14 = 0x499000
        -- 0x0001b480 ADDI
        S.R10 = BitAnd((S.R14 + (-1960)), 0xFFFFFFFF)
        -- 0x0001b484 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0001b488 JAL
        S.R1 = 0x1b48c
        S.pc = 0x1a7c0
        return
end
EsoDoom.AotBlockInsnCounts[0x1b478] = 5

EsoDoom.AotBlocks[0x1b48c] = function(S)
        -- 0x0001b48c LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001b490 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001b494 LUI
        S.R14 = 0x499000
        -- 0x0001b498 BNE
        if S.R10 ~= S.R0 then S.pc = 0x1b518 else S.pc = 0x1b49c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b48c] = 4

EsoDoom.AotBlocks[0x1b49c] = function(S)
        -- 0x0001b49c ADDI
        S.R13 = BitAnd((S.R0 + (13)), 0xFFFFFFFF)
        -- 0x0001b4a0 BEQ
        if S.R11 == S.R13 then S.pc = 0x1b4d4 else S.pc = 0x1b4a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b49c] = 2

EsoDoom.AotBlocks[0x1b4a4] = function(S)
        -- 0x0001b4a4 ADDI
        S.R14 = BitAnd((S.R0 + (27)), 0xFFFFFFFF)
        -- 0x0001b4a8 BNE
        if S.R11 ~= S.R14 then S.pc = 0x1b454 else S.pc = 0x1b4ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b4a4] = 2

EsoDoom.AotBlocks[0x1b4ac] = function(S)
        -- 0x0001b4ac SW
        S.mem[(S.R3 + (-656))] = S.R0
        -- 0x0001b4b0 JAL
        S.pc = 0x1b454
        return
end
EsoDoom.AotBlockInsnCounts[0x1b4ac] = 2

EsoDoom.AotBlocks[0x1b4b4] = function(S)
        -- 0x0001b4b4 LW
        S.R30 = S.mem[(S.R3 + (-652))] or 0
        -- 0x0001b4b8 LUI
        S.R15 = 0x67000
        -- 0x0001b4bc ADDI
        S.R15 = BitAnd((S.R15 + (-772)), 0xFFFFFFFF)
        -- 0x0001b4c0 SW
        S.mem[(S.R30 + (224))] = S.R15
        -- 0x0001b4c4 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001b4c8 BNE
        if S.R13 ~= S.R0 then S.pc = 0x1b3c0 else S.pc = 0x1b4cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b4b4] = 6

EsoDoom.AotBlocks[0x1b4cc] = function(S)
        -- 0x0001b4cc SW
        S.mem[(S.R30 + (224))] = S.R15
        -- 0x0001b4d0 JAL
        S.pc = 0x1b424
        return
end
EsoDoom.AotBlockInsnCounts[0x1b4cc] = 2

EsoDoom.AotBlocks[0x1b4d4] = function(S)
        -- 0x0001b4d4 ADDI
        S.R14 = BitAnd((S.R14 + (-1960)), 0xFFFFFFFF)
        -- 0x0001b4d8 LW
        S.R14 = S.mem[(S.R14 + (100))] or 0
        -- 0x0001b4dc SW
        S.mem[(S.R3 + (-656))] = S.R0
        -- 0x0001b4e0 BEQ
        if S.R14 == S.R0 then S.pc = 0x1b454 else S.pc = 0x1b4e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b4d4] = 4

EsoDoom.AotBlocks[0x1b4e4] = function(S)
        -- 0x0001b4e4 LUI
        S.R14 = 0x498000
        -- 0x0001b4e8 LUI
        S.R11 = 0x499000
        -- 0x0001b4ec ADDI
        S.R10 = BitAnd((S.R14 + (996)), 0xFFFFFFFF)
        -- 0x0001b4f0 ADDI
        S.R11 = BitAnd((S.R11 + (-1944)), 0xFFFFFFFF)
        -- 0x0001b4f4 ADDI
        S.R12 = BitAnd((S.R0 + (81)), 0xFFFFFFFF)
        -- 0x0001b4f8 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0001b4fc JAL
        S.R1 = 0x1b500
        S.pc = 0x1f388
        return
end
EsoDoom.AotBlockInsnCounts[0x1b4e4] = 7

EsoDoom.AotBlocks[0x1b500] = function(S)
        -- 0x0001b500 LW
        S.R13 = S.mem[(S.R3 + (-652))] or 0
        -- 0x0001b504 LUI
        S.R14 = 0x498000
        -- 0x0001b508 ADDI
        S.R14 = BitAnd((S.R14 + (996)), 0xFFFFFFFF)
        -- 0x0001b50c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001b510 SW
        S.mem[(S.R13 + (224))] = S.R14
        -- 0x0001b514 JAL
        S.pc = 0x1b454
        return
end
EsoDoom.AotBlockInsnCounts[0x1b500] = 6

EsoDoom.AotBlocks[0x1b518] = function(S)
        -- 0x0001b518 LW
        S.R17 = S.mem[(S.R3 + (-688))] or 0
        -- 0x0001b51c LW
        S.R12 = S.mem[(S.R3 + (-692))] or 0
        -- 0x0001b520 ADDI
        S.R13 = BitAnd((S.R17 + (1)), 0xFFFFFFFF)
        -- 0x0001b524 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x7f)
        -- 0x0001b528 BEQ
        if S.R13 == S.R12 then S.pc = 0x1b6bc else S.pc = 0x1b52c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b518] = 5

EsoDoom.AotBlocks[0x1b52c] = function(S)
        -- 0x0001b52c LUI
        S.R12 = 0x498000
        -- 0x0001b530 ADDI
        S.R12 = BitAnd((S.R12 + (1080)), 0xFFFFFFFF)
        -- 0x0001b534 ADD
        S.R12 = BitAnd((S.R12 + S.R17), 0xFFFFFFFF)
        -- 0x0001b538 SW
        S.mem[(S.R3 + (-688))] = S.R13
        -- 0x0001b53c SB
        do local a = S.R12 + (0)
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
        -- 0x0001b540 JAL
        S.pc = 0x1b49c
        return
end
EsoDoom.AotBlockInsnCounts[0x1b52c] = 6

EsoDoom.AotBlocks[0x1b544] = function(S)
        -- 0x0001b544 LUI
        S.R15 = 0x67000
        -- 0x0001b548 ADDI
        S.R15 = BitAnd((S.R15 + (-772)), 0xFFFFFFFF)
        -- 0x0001b54c SW
        S.mem[(S.R30 + (224))] = S.R15
        -- 0x0001b550 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001b554 BEQ
        if S.R13 == S.R0 then S.pc = 0x1b568 else S.pc = 0x1b558 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b544] = 5

EsoDoom.AotBlocks[0x1b550] = function(S)
        -- 0x0001b550 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001b554 BEQ
        if S.R13 == S.R0 then S.pc = 0x1b568 else S.pc = 0x1b558 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b550] = 2

EsoDoom.AotBlocks[0x1b558] = function(S)
        -- 0x0001b558 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0001b55c SW
        S.mem[(S.R30 + (224))] = S.R15
        -- 0x0001b560 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001b564 BNE
        if S.R13 ~= S.R0 then S.pc = 0x1b558 else S.pc = 0x1b568 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b558] = 4

EsoDoom.AotBlocks[0x1b568] = function(S)
        -- 0x0001b568 ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0001b56c BNE
        if S.R29 ~= S.R0 then S.pc = 0x1b3fc else S.pc = 0x1b570 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b568] = 2

EsoDoom.AotBlocks[0x1b570] = function(S)
        -- 0x0001b570 ADDI
        S.R15 = BitAnd((S.R31 + (0)), 0xFFFFFFFF)
        -- 0x0001b574 JAL
        S.pc = 0x1b408
        return
end
EsoDoom.AotBlockInsnCounts[0x1b570] = 2

EsoDoom.AotBlocks[0x1b578] = function(S)
        -- 0x0001b578 LW
        S.R30 = S.mem[(S.R3 + (-652))] or 0
        -- 0x0001b57c LUI
        S.R15 = 0x67000
        -- 0x0001b580 ADDI
        S.R15 = BitAnd((S.R15 + (-772)), 0xFFFFFFFF)
        -- 0x0001b584 SW
        S.mem[(S.R30 + (224))] = S.R15
        -- 0x0001b588 JAL
        S.pc = 0x1b424
        return
end
EsoDoom.AotBlockInsnCounts[0x1b578] = 5

EsoDoom.AotBlocks[0x1b58c] = function(S)
        -- 0x0001b58c LUI
        S.R10 = 0x499000
        -- 0x0001b590 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001b594 ADDI
        S.R10 = BitAnd((S.R10 + (-1960)), 0xFFFFFFFF)
        -- 0x0001b598 SW
        S.mem[(S.R3 + (-656))] = S.R15
        -- 0x0001b59c JAL
        S.R1 = 0x1b5a0
        S.pc = 0x1a7a8
        return
end
EsoDoom.AotBlockInsnCounts[0x1b58c] = 5

EsoDoom.AotBlocks[0x1b5a0] = function(S)
        -- 0x0001b5a0 LW
        S.R12 = S.mem[(S.R3 + (-688))] or 0
        -- 0x0001b5a4 LW
        S.R14 = S.mem[(S.R3 + (-692))] or 0
        -- 0x0001b5a8 ADDI
        S.R15 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0001b5ac ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x7f)
        -- 0x0001b5b0 BEQ
        if S.R15 == S.R14 then S.pc = 0x1b708 else S.pc = 0x1b5b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b5a0] = 5

EsoDoom.AotBlocks[0x1b5b4] = function(S)
        -- 0x0001b5b4 LUI
        S.R14 = 0x498000
        -- 0x0001b5b8 ADDI
        S.R14 = BitAnd((S.R14 + (1080)), 0xFFFFFFFF)
        -- 0x0001b5bc ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0001b5c0 ADDI
        S.R12 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0001b5c4 SW
        S.mem[(S.R3 + (-688))] = S.R15
        -- 0x0001b5c8 SB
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
        -- 0x0001b5cc JAL
        S.pc = 0x1b450
        return
end
EsoDoom.AotBlockInsnCounts[0x1b5b4] = 7

EsoDoom.AotBlocks[0x1b5d0] = function(S)
        -- 0x0001b5d0 LW
        S.R11 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0001b5d4 BEQ
        if S.R12 == S.R0 then S.pc = 0x1b6dc else S.pc = 0x1b5d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b5d0] = 2

EsoDoom.AotBlocks[0x1b5d8] = function(S)
        -- 0x0001b5d8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001b5dc BNE
        if S.R11 ~= S.R12 then S.pc = 0x1b858 else S.pc = 0x1b5e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b5d8] = 2

EsoDoom.AotBlocks[0x1b5e0] = function(S)
        -- 0x0001b5e0 LW
        S.R12 = S.mem[(S.R3 + (-700))] or 0
        -- 0x0001b5e4 ADDI
        S.R10 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001b5e8 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0001b5ec SW
        S.mem[(S.R3 + (-700))] = S.R12
        -- 0x0001b5f0 LW
        S.R11 = S.mem[(S.R3 + (-652))] or 0
        -- 0x0001b5f4 BGE
        do local a = S.R10; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1b72c else S.pc = 0x1b5f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b5e0] = 6

EsoDoom.AotBlocks[0x1b5f8] = function(S)
        -- 0x0001b5f8 ADDI
        S.R10 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0001b5fc BGE
        do local a = S.R10; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1b778 else S.pc = 0x1b600 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b5f8] = 2

EsoDoom.AotBlocks[0x1b600] = function(S)
        -- 0x0001b600 ADDI
        S.R10 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001b604 BGE
        do local a = S.R10; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1b838 else S.pc = 0x1b608 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b600] = 2

EsoDoom.AotBlocks[0x1b608] = function(S)
        -- 0x0001b608 ADDI
        S.R10 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x0001b60c BGE
        do local a = S.R10; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1b860 else S.pc = 0x1b610 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b608] = 2

EsoDoom.AotBlocks[0x1b610] = function(S)
        -- 0x0001b610 LUI
        S.R12 = 0x67000
        -- 0x0001b614 ADDI
        S.R12 = BitAnd((S.R12 + (-752)), 0xFFFFFFFF)
        -- 0x0001b618 SW
        S.mem[(S.R11 + (224))] = S.R12
        -- 0x0001b61c JAL
        S.pc = 0x1b2e4
        return
end
EsoDoom.AotBlockInsnCounts[0x1b610] = 4

EsoDoom.AotBlocks[0x1b620] = function(S)
        -- 0x0001b620 LW
        S.R10 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0001b624 BEQ
        if S.R11 == S.R0 then S.pc = 0x1b6e8 else S.pc = 0x1b628 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b620] = 2

EsoDoom.AotBlocks[0x1b628] = function(S)
        -- 0x0001b628 BNE
        if S.R10 ~= S.R0 then S.pc = 0x1b788 else S.pc = 0x1b62c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b628] = 1

EsoDoom.AotBlocks[0x1b62c] = function(S)
        -- 0x0001b62c LW
        S.R11 = S.mem[(S.R3 + (-700))] or 0
        -- 0x0001b630 ADDI
        S.R6 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001b634 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0001b638 SW
        S.mem[(S.R3 + (-700))] = S.R11
        -- 0x0001b63c LW
        S.R10 = S.mem[(S.R3 + (-652))] or 0
        -- 0x0001b640 BGE
        do local a = S.R6; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1b758 else S.pc = 0x1b644 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b62c] = 6

EsoDoom.AotBlocks[0x1b644] = function(S)
        -- 0x0001b644 ADDI
        S.R6 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0001b648 BGE
        do local a = S.R6; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1b7d8 else S.pc = 0x1b64c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b644] = 2

EsoDoom.AotBlocks[0x1b64c] = function(S)
        -- 0x0001b64c ADDI
        S.R6 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001b650 BGE
        do local a = S.R6; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1b848 else S.pc = 0x1b654 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b64c] = 2

EsoDoom.AotBlocks[0x1b654] = function(S)
        -- 0x0001b654 ADDI
        S.R6 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x0001b658 BGE
        do local a = S.R6; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1b870 else S.pc = 0x1b65c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b654] = 2

EsoDoom.AotBlocks[0x1b65c] = function(S)
        -- 0x0001b65c LUI
        S.R11 = 0x67000
        -- 0x0001b660 ADDI
        S.R11 = BitAnd((S.R11 + (-752)), 0xFFFFFFFF)
        -- 0x0001b664 SW
        S.mem[(S.R10 + (224))] = S.R11
        -- 0x0001b668 JAL
        S.pc = 0x1b2dc
        return
end
EsoDoom.AotBlockInsnCounts[0x1b65c] = 4

EsoDoom.AotBlocks[0x1b66c] = function(S)
        -- 0x0001b66c LW
        S.R12 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0001b670 BEQ
        if S.R13 == S.R0 then S.pc = 0x1b6f0 else S.pc = 0x1b674 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b66c] = 2

EsoDoom.AotBlocks[0x1b674] = function(S)
        -- 0x0001b674 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001b678 BNE
        if S.R12 ~= S.R13 then S.pc = 0x1b804 else S.pc = 0x1b67c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b674] = 2

EsoDoom.AotBlocks[0x1b67c] = function(S)
        -- 0x0001b67c LW
        S.R13 = S.mem[(S.R3 + (-700))] or 0
        -- 0x0001b680 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001b684 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0001b688 SW
        S.mem[(S.R3 + (-700))] = S.R13
        -- 0x0001b68c LW
        S.R12 = S.mem[(S.R3 + (-652))] or 0
        -- 0x0001b690 BGE
        do local a = S.R11; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1b71c else S.pc = 0x1b694 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b67c] = 6

EsoDoom.AotBlocks[0x1b694] = function(S)
        -- 0x0001b694 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0001b698 BGE
        do local a = S.R11; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1b768 else S.pc = 0x1b69c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b694] = 2

EsoDoom.AotBlocks[0x1b69c] = function(S)
        -- 0x0001b69c ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001b6a0 BGE
        do local a = S.R11; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1b828 else S.pc = 0x1b6a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b69c] = 2

EsoDoom.AotBlocks[0x1b6a4] = function(S)
        -- 0x0001b6a4 ADDI
        S.R11 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x0001b6a8 BGE
        do local a = S.R11; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1b880 else S.pc = 0x1b6ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b6a4] = 2

EsoDoom.AotBlocks[0x1b6ac] = function(S)
        -- 0x0001b6ac LUI
        S.R13 = 0x67000
        -- 0x0001b6b0 ADDI
        S.R13 = BitAnd((S.R13 + (-752)), 0xFFFFFFFF)
        -- 0x0001b6b4 SW
        S.mem[(S.R12 + (224))] = S.R13
        -- 0x0001b6b8 JAL
        S.pc = 0x1b2ec
        return
end
EsoDoom.AotBlockInsnCounts[0x1b6ac] = 4

EsoDoom.AotBlocks[0x1b6bc] = function(S)
        -- 0x0001b6bc LW
        S.R12 = S.mem[(S.R3 + (-652))] or 0
        -- 0x0001b6c0 LUI
        S.R13 = 0x67000
        -- 0x0001b6c4 ADDI
        S.R13 = BitAnd((S.R13 + (-772)), 0xFFFFFFFF)
        -- 0x0001b6c8 SW
        S.mem[(S.R12 + (224))] = S.R13
        -- 0x0001b6cc JAL
        S.pc = 0x1b49c
        return
end
EsoDoom.AotBlockInsnCounts[0x1b6bc] = 5

EsoDoom.AotBlocks[0x1b6d0] = function(S)
        -- 0x0001b6d0 BEQ
        if S.R14 == S.R15 then S.pc = 0x1b304 else S.pc = 0x1b6d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b6d0] = 1

EsoDoom.AotBlocks[0x1b6d4] = function(S)
        -- 0x0001b6d4 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001b6d8 JAL
        S.pc = 0x1b32c
        return
end
EsoDoom.AotBlockInsnCounts[0x1b6d4] = 2

EsoDoom.AotBlocks[0x1b6dc] = function(S)
        -- 0x0001b6dc ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001b6e0 BNE
        if S.R11 ~= S.R12 then S.pc = 0x1b2e4 else S.pc = 0x1b6e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b6dc] = 2

EsoDoom.AotBlocks[0x1b6e4] = function(S)
        -- 0x0001b6e4 JAL
        S.pc = 0x1b5e0
        return
end
EsoDoom.AotBlockInsnCounts[0x1b6e4] = 1

EsoDoom.AotBlocks[0x1b6e8] = function(S)
        -- 0x0001b6e8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x1b2dc else S.pc = 0x1b6ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b6e8] = 1

EsoDoom.AotBlocks[0x1b6ec] = function(S)
        -- 0x0001b6ec JAL
        S.pc = 0x1b62c
        return
end
EsoDoom.AotBlockInsnCounts[0x1b6ec] = 1

EsoDoom.AotBlocks[0x1b6f0] = function(S)
        -- 0x0001b6f0 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001b6f4 BNE
        if S.R12 ~= S.R13 then S.pc = 0x1b2ec else S.pc = 0x1b6f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b6f0] = 2

EsoDoom.AotBlocks[0x1b6f8] = function(S)
        -- 0x0001b6f8 JAL
        S.pc = 0x1b67c
        return
end
EsoDoom.AotBlockInsnCounts[0x1b6f8] = 1

EsoDoom.AotBlocks[0x1b6fc] = function(S)
        -- 0x0001b6fc ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001b700 ANDI
        S.R10 = EsoDoom.BitAnd(S.R14, 0x7f)
        -- 0x0001b704 JAL
        S.pc = 0x1b408
        return
end
EsoDoom.AotBlockInsnCounts[0x1b6fc] = 3

EsoDoom.AotBlocks[0x1b708] = function(S)
        -- 0x0001b708 LW
        S.R14 = S.mem[(S.R3 + (-652))] or 0
        -- 0x0001b70c LUI
        S.R15 = 0x67000
        -- 0x0001b710 ADDI
        S.R15 = BitAnd((S.R15 + (-772)), 0xFFFFFFFF)
        -- 0x0001b714 SW
        S.mem[(S.R14 + (224))] = S.R15
        -- 0x0001b718 JAL
        S.pc = 0x1b450
        return
end
EsoDoom.AotBlockInsnCounts[0x1b708] = 5

EsoDoom.AotBlocks[0x1b71c] = function(S)
        -- 0x0001b71c LUI
        S.R13 = 0x67000
        -- 0x0001b720 ADDI
        S.R13 = BitAnd((S.R13 + (-676)), 0xFFFFFFFF)
        -- 0x0001b724 SW
        S.mem[(S.R12 + (224))] = S.R13
        -- 0x0001b728 JAL
        S.pc = 0x1b2ec
        return
end
EsoDoom.AotBlockInsnCounts[0x1b71c] = 4

EsoDoom.AotBlocks[0x1b72c] = function(S)
        -- 0x0001b72c LUI
        S.R12 = 0x67000
        -- 0x0001b730 ADDI
        S.R12 = BitAnd((S.R12 + (-676)), 0xFFFFFFFF)
        -- 0x0001b734 SW
        S.mem[(S.R11 + (224))] = S.R12
        -- 0x0001b738 JAL
        S.pc = 0x1b2e4
        return
end
EsoDoom.AotBlockInsnCounts[0x1b72c] = 4

EsoDoom.AotBlocks[0x1b73c] = function(S)
        -- 0x0001b73c ADDI
        S.R13 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0001b740 BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1b7e8 else S.pc = 0x1b744 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b73c] = 2

EsoDoom.AotBlocks[0x1b744] = function(S)
        -- 0x0001b744 LUI
        S.R15 = 0x67000
        -- 0x0001b748 ADDI
        S.R15 = BitAnd((S.R15 + (-692)), 0xFFFFFFFF)
        -- 0x0001b74c SW
        S.mem[(S.R14 + (224))] = S.R15
        -- 0x0001b750 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001b754 JAL
        S.pc = 0x1b32c
        return
end
EsoDoom.AotBlockInsnCounts[0x1b744] = 5

EsoDoom.AotBlocks[0x1b758] = function(S)
        -- 0x0001b758 LUI
        S.R11 = 0x67000
        -- 0x0001b75c ADDI
        S.R11 = BitAnd((S.R11 + (-676)), 0xFFFFFFFF)
        -- 0x0001b760 SW
        S.mem[(S.R10 + (224))] = S.R11
        -- 0x0001b764 JAL
        S.pc = 0x1b2dc
        return
end
EsoDoom.AotBlockInsnCounts[0x1b758] = 4

EsoDoom.AotBlocks[0x1b768] = function(S)
        -- 0x0001b768 LUI
        S.R13 = 0x67000
        -- 0x0001b76c ADDI
        S.R13 = BitAnd((S.R13 + (-692)), 0xFFFFFFFF)
        -- 0x0001b770 SW
        S.mem[(S.R12 + (224))] = S.R13
        -- 0x0001b774 JAL
        S.pc = 0x1b2ec
        return
end
EsoDoom.AotBlockInsnCounts[0x1b768] = 4

EsoDoom.AotBlocks[0x1b778] = function(S)
        -- 0x0001b778 LUI
        S.R12 = 0x67000
        -- 0x0001b77c ADDI
        S.R12 = BitAnd((S.R12 + (-692)), 0xFFFFFFFF)
        -- 0x0001b780 SW
        S.mem[(S.R11 + (224))] = S.R12
        -- 0x0001b784 JAL
        S.pc = 0x1b2e4
        return
end
EsoDoom.AotBlockInsnCounts[0x1b778] = 4

EsoDoom.AotBlocks[0x1b788] = function(S)
        -- 0x0001b788 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001b78c LUI
        S.R10 = 0x499000
        -- 0x0001b790 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001b794 ADDI
        S.R10 = BitAnd((S.R10 + (-1960)), 0xFFFFFFFF)
        -- 0x0001b798 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0001b79c SW
        S.mem[(S.R3 + (-656))] = S.R14
        -- 0x0001b7a0 JAL
        S.R1 = 0x1b7a4
        S.pc = 0x1a7a8
        return
end
EsoDoom.AotBlockInsnCounts[0x1b788] = 7

EsoDoom.AotBlocks[0x1b78c] = function(S)
        -- 0x0001b78c LUI
        S.R10 = 0x499000
        -- 0x0001b790 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001b794 ADDI
        S.R10 = BitAnd((S.R10 + (-1960)), 0xFFFFFFFF)
        -- 0x0001b798 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0001b79c SW
        S.mem[(S.R3 + (-656))] = S.R14
        -- 0x0001b7a0 JAL
        S.R1 = 0x1b7a4
        S.pc = 0x1a7a8
        return
end
EsoDoom.AotBlockInsnCounts[0x1b78c] = 6

EsoDoom.AotBlocks[0x1b7a4] = function(S)
        -- 0x0001b7a4 LW
        S.R11 = S.mem[(S.R3 + (-688))] or 0
        -- 0x0001b7a8 LW
        S.R14 = S.mem[(S.R3 + (-692))] or 0
        -- 0x0001b7ac ADDI
        S.R13 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0001b7b0 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x7f)
        -- 0x0001b7b4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001b7b8 BEQ
        if S.R13 == S.R14 then S.pc = 0x1b708 else S.pc = 0x1b7bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b7a4] = 6

EsoDoom.AotBlocks[0x1b7bc] = function(S)
        -- 0x0001b7bc LUI
        S.R14 = 0x498000
        -- 0x0001b7c0 ADDI
        S.R14 = BitAnd((S.R14 + (1080)), 0xFFFFFFFF)
        -- 0x0001b7c4 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001b7c8 ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x0001b7cc SW
        S.mem[(S.R3 + (-688))] = S.R13
        -- 0x0001b7d0 SB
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
        -- 0x0001b7d4 JAL
        S.pc = 0x1b450
        return
end
EsoDoom.AotBlockInsnCounts[0x1b7bc] = 7

EsoDoom.AotBlocks[0x1b7d8] = function(S)
        -- 0x0001b7d8 LUI
        S.R11 = 0x67000
        -- 0x0001b7dc ADDI
        S.R11 = BitAnd((S.R11 + (-692)), 0xFFFFFFFF)
        -- 0x0001b7e0 SW
        S.mem[(S.R10 + (224))] = S.R11
        -- 0x0001b7e4 JAL
        S.pc = 0x1b2dc
        return
end
EsoDoom.AotBlockInsnCounts[0x1b7d8] = 4

EsoDoom.AotBlocks[0x1b7e8] = function(S)
        -- 0x0001b7e8 ADDI
        S.R13 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001b7ec BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1b80c else S.pc = 0x1b7f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b7e8] = 2

EsoDoom.AotBlocks[0x1b7f0] = function(S)
        -- 0x0001b7f0 LUI
        S.R15 = 0x67000
        -- 0x0001b7f4 ADDI
        S.R15 = BitAnd((S.R15 + (-712)), 0xFFFFFFFF)
        -- 0x0001b7f8 SW
        S.mem[(S.R14 + (224))] = S.R15
        -- 0x0001b7fc ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001b800 JAL
        S.pc = 0x1b32c
        return
end
EsoDoom.AotBlockInsnCounts[0x1b7f0] = 5

EsoDoom.AotBlocks[0x1b804] = function(S)
        -- 0x0001b804 ADDI
        S.R15 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0001b808 JAL
        S.pc = 0x1b78c
        return
end
EsoDoom.AotBlockInsnCounts[0x1b804] = 2

EsoDoom.AotBlocks[0x1b80c] = function(S)
        -- 0x0001b80c ADDI
        S.R13 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x0001b810 BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1b890 else S.pc = 0x1b814 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b80c] = 2

EsoDoom.AotBlocks[0x1b814] = function(S)
        -- 0x0001b814 LUI
        S.R15 = 0x67000
        -- 0x0001b818 ADDI
        S.R15 = BitAnd((S.R15 + (-732)), 0xFFFFFFFF)
        -- 0x0001b81c SW
        S.mem[(S.R14 + (224))] = S.R15
        -- 0x0001b820 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001b824 JAL
        S.pc = 0x1b32c
        return
end
EsoDoom.AotBlockInsnCounts[0x1b814] = 5

EsoDoom.AotBlocks[0x1b828] = function(S)
        -- 0x0001b828 LUI
        S.R13 = 0x67000
        -- 0x0001b82c ADDI
        S.R13 = BitAnd((S.R13 + (-712)), 0xFFFFFFFF)
        -- 0x0001b830 SW
        S.mem[(S.R12 + (224))] = S.R13
        -- 0x0001b834 JAL
        S.pc = 0x1b2ec
        return
end
EsoDoom.AotBlockInsnCounts[0x1b828] = 4

EsoDoom.AotBlocks[0x1b838] = function(S)
        -- 0x0001b838 LUI
        S.R12 = 0x67000
        -- 0x0001b83c ADDI
        S.R12 = BitAnd((S.R12 + (-712)), 0xFFFFFFFF)
        -- 0x0001b840 SW
        S.mem[(S.R11 + (224))] = S.R12
        -- 0x0001b844 JAL
        S.pc = 0x1b2e4
        return
end
EsoDoom.AotBlockInsnCounts[0x1b838] = 4

EsoDoom.AotBlocks[0x1b848] = function(S)
        -- 0x0001b848 LUI
        S.R11 = 0x67000
        -- 0x0001b84c ADDI
        S.R11 = BitAnd((S.R11 + (-712)), 0xFFFFFFFF)
        -- 0x0001b850 SW
        S.mem[(S.R10 + (224))] = S.R11
        -- 0x0001b854 JAL
        S.pc = 0x1b2dc
        return
end
EsoDoom.AotBlockInsnCounts[0x1b848] = 4

EsoDoom.AotBlocks[0x1b858] = function(S)
        -- 0x0001b858 ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0001b85c JAL
        S.pc = 0x1b78c
        return
end
EsoDoom.AotBlockInsnCounts[0x1b858] = 2

EsoDoom.AotBlocks[0x1b860] = function(S)
        -- 0x0001b860 LUI
        S.R12 = 0x67000
        -- 0x0001b864 ADDI
        S.R12 = BitAnd((S.R12 + (-732)), 0xFFFFFFFF)
        -- 0x0001b868 SW
        S.mem[(S.R11 + (224))] = S.R12
        -- 0x0001b86c JAL
        S.pc = 0x1b2e4
        return
end
EsoDoom.AotBlockInsnCounts[0x1b860] = 4

EsoDoom.AotBlocks[0x1b868] = function(S)
        -- 0x0001b868 SW
        S.mem[(S.R11 + (224))] = S.R12
        -- 0x0001b86c JAL
        S.pc = 0x1b2e4
        return
end
EsoDoom.AotBlockInsnCounts[0x1b868] = 2

EsoDoom.AotBlocks[0x1b870] = function(S)
        -- 0x0001b870 LUI
        S.R11 = 0x67000
        -- 0x0001b874 ADDI
        S.R11 = BitAnd((S.R11 + (-732)), 0xFFFFFFFF)
        -- 0x0001b878 SW
        S.mem[(S.R10 + (224))] = S.R11
        -- 0x0001b87c JAL
        S.pc = 0x1b2dc
        return
end
EsoDoom.AotBlockInsnCounts[0x1b870] = 4

EsoDoom.AotBlocks[0x1b880] = function(S)
        -- 0x0001b880 LUI
        S.R13 = 0x67000
        -- 0x0001b884 ADDI
        S.R13 = BitAnd((S.R13 + (-732)), 0xFFFFFFFF)
        -- 0x0001b888 SW
        S.mem[(S.R12 + (224))] = S.R13
        -- 0x0001b88c JAL
        S.pc = 0x1b2ec
        return
end
EsoDoom.AotBlockInsnCounts[0x1b880] = 4

EsoDoom.AotBlocks[0x1b890] = function(S)
        -- 0x0001b890 LUI
        S.R15 = 0x67000
        -- 0x0001b894 ADDI
        S.R15 = BitAnd((S.R15 + (-752)), 0xFFFFFFFF)
        -- 0x0001b898 SW
        S.mem[(S.R14 + (224))] = S.R15
        -- 0x0001b89c ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001b8a0 JAL
        S.pc = 0x1b32c
        return
end
EsoDoom.AotBlockInsnCounts[0x1b890] = 5

EsoDoom.AotBlocks[0x1b8a4] = function(S)
        -- 0x0001b8a4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b8a4] = 1

EsoDoom.AotBlocks[0x1b8a8] = function(S)
        -- 0x0001b8a8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b8a8] = 1

EsoDoom.AotBlocks[0x1b8ac] = function(S)
        -- 0x0001b8ac LUI
        S.R10 = 0x68000
        -- 0x0001b8b0 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x0001b8b4 ADDI
        S.R11 = BitAnd((S.R3 + (-632)), 0xFFFFFFFF)
        -- 0x0001b8b8 ADDI
        S.R10 = BitAnd((S.R10 + (-464)), 0xFFFFFFFF)
        -- 0x0001b8bc SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x0001b8c0 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x0001b8c4 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x0001b8c8 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x0001b8cc SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x0001b8d0 JAL
        S.R1 = 0x1b8d4
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1b8ac] = 10

EsoDoom.AotBlocks[0x1b8d4] = function(S)
        -- 0x0001b8d4 LUI
        S.R10 = 0x68000
        -- 0x0001b8d8 ADDI
        S.R11 = BitAnd((S.R3 + (-1720)), 0xFFFFFFFF)
        -- 0x0001b8dc ADDI
        S.R10 = BitAnd((S.R10 + (-448)), 0xFFFFFFFF)
        -- 0x0001b8e0 JAL
        S.R1 = 0x1b8e4
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1b8d4] = 4

EsoDoom.AotBlocks[0x1b8e4] = function(S)
        -- 0x0001b8e4 LUI
        S.R10 = 0x68000
        -- 0x0001b8e8 ADDI
        S.R11 = BitAnd((S.R3 + (-636)), 0xFFFFFFFF)
        -- 0x0001b8ec ADDI
        S.R10 = BitAnd((S.R10 + (-432)), 0xFFFFFFFF)
        -- 0x0001b8f0 JAL
        S.R1 = 0x1b8f4
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1b8e4] = 4

EsoDoom.AotBlocks[0x1b8f4] = function(S)
        -- 0x0001b8f4 LUI
        S.R10 = 0x68000
        -- 0x0001b8f8 ADDI
        S.R11 = BitAnd((S.R3 + (-1724)), 0xFFFFFFFF)
        -- 0x0001b8fc ADDI
        S.R10 = BitAnd((S.R10 + (-416)), 0xFFFFFFFF)
        -- 0x0001b900 JAL
        S.R1 = 0x1b904
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1b8f4] = 4

EsoDoom.AotBlocks[0x1b904] = function(S)
        -- 0x0001b904 LUI
        S.R10 = 0x68000
        -- 0x0001b908 ADDI
        S.R11 = BitAnd((S.R3 + (-1728)), 0xFFFFFFFF)
        -- 0x0001b90c ADDI
        S.R10 = BitAnd((S.R10 + (-400)), 0xFFFFFFFF)
        -- 0x0001b910 JAL
        S.R1 = 0x1b914
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1b904] = 4

EsoDoom.AotBlocks[0x1b914] = function(S)
        -- 0x0001b914 LUI
        S.R10 = 0x68000
        -- 0x0001b918 ADDI
        S.R11 = BitAnd((S.R3 + (-640)), 0xFFFFFFFF)
        -- 0x0001b91c ADDI
        S.R10 = BitAnd((S.R10 + (-376)), 0xFFFFFFFF)
        -- 0x0001b920 JAL
        S.R1 = 0x1b924
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1b914] = 4

EsoDoom.AotBlocks[0x1b924] = function(S)
        -- 0x0001b924 LUI
        S.R10 = 0x68000
        -- 0x0001b928 ADDI
        S.R11 = BitAnd((S.R3 + (-644)), 0xFFFFFFFF)
        -- 0x0001b92c ADDI
        S.R10 = BitAnd((S.R10 + (-356)), 0xFFFFFFFF)
        -- 0x0001b930 JAL
        S.R1 = 0x1b934
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1b924] = 4

EsoDoom.AotBlocks[0x1b930] = function(S)
        -- 0x0001b930 JAL
        S.R1 = 0x1b934
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1b930] = 1

EsoDoom.AotBlocks[0x1b934] = function(S)
        -- 0x0001b934 LUI
        S.R10 = 0x68000
        -- 0x0001b938 ADDI
        S.R11 = BitAnd((S.R3 + (-648)), 0xFFFFFFFF)
        -- 0x0001b93c ADDI
        S.R10 = BitAnd((S.R10 + (-336)), 0xFFFFFFFF)
        -- 0x0001b940 LUI
        S.R9 = 0x48e000
        -- 0x0001b944 LUI
        S.R18 = 0x68000
        -- 0x0001b948 JAL
        S.R1 = 0x1b94c
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1b934] = 6

EsoDoom.AotBlocks[0x1b94c] = function(S)
        -- 0x0001b94c ADDI
        S.R9 = BitAnd((S.R9 + (1600)), 0xFFFFFFFF)
        -- 0x0001b950 ADDI
        S.R18 = BitAnd((S.R18 + (-312)), 0xFFFFFFFF)
        -- 0x0001b954 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001b958 ADDI
        S.R19 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0001b95c ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001b960 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001b964 ADDI
        S.R11 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0001b968 ADDI
        S.R10 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x0001b96c JAL
        S.R1 = 0x1b970
        S.pc = 0x1f584
        return
end
EsoDoom.AotBlockInsnCounts[0x1b94c] = 9

EsoDoom.AotBlocks[0x1b95c] = function(S)
        -- 0x0001b95c ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001b960 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001b964 ADDI
        S.R11 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0001b968 ADDI
        S.R10 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x0001b96c JAL
        S.R1 = 0x1b970
        S.pc = 0x1f584
        return
end
EsoDoom.AotBlockInsnCounts[0x1b95c] = 5

EsoDoom.AotBlocks[0x1b970] = function(S)
        -- 0x0001b970 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001b974 ADDI
        S.R10 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x0001b978 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0001b97c JAL
        S.R1 = 0x1b980
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1b970] = 4

EsoDoom.AotBlocks[0x1b980] = function(S)
        -- 0x0001b980 ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x0001b984 BNE
        if S.R8 ~= S.R19 then S.pc = 0x1b95c else S.pc = 0x1b988 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b980] = 2

EsoDoom.AotBlocks[0x1b988] = function(S)
        -- 0x0001b988 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0001b98c LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0001b990 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x0001b994 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x0001b998 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001b99c ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0001b9a0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b988] = 7

EsoDoom.AotBlocks[0x1b9a4] = function(S)
        -- 0x0001b9a4 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0001b9a8 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0001b9ac ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001b9b0 ADDI
        S.R10 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x0001b9b4 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0001b9b8 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0001b9bc JAL
        S.R1 = 0x1b9c0
        S.pc = 0x4bce8
        return
end
EsoDoom.AotBlockInsnCounts[0x1b9a4] = 7

EsoDoom.AotBlocks[0x1b9c0] = function(S)
        -- 0x0001b9c0 LW
        S.R14 = S.mem[(S.R3 + (-624))] or 0
        -- 0x0001b9c4 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001b9c8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001b9cc SW
        S.mem[(S.R10 + (0))] = S.R8
        -- 0x0001b9d0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001b9d4 SW
        S.mem[(S.R10 + (4))] = S.R11
        -- 0x0001b9d8 SW
        S.mem[(S.R10 + (8))] = S.R14
        -- 0x0001b9dc SW
        S.mem[(S.R3 + (-624))] = S.R10
        -- 0x0001b9e0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001b9e4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b9c0] = 10

EsoDoom.AotBlocks[0x1b9e8] = function(S)
        -- 0x0001b9e8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b9e8] = 1

EsoDoom.AotBlocks[0x1b9ec] = function(S)
        -- 0x0001b9ec ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001b9f0 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x0001b9f4 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0001b9f8 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001b9fc ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001ba00 JAL
        S.R1 = 0x1ba04
        S.pc = 0x54acc
        return
end
EsoDoom.AotBlockInsnCounts[0x1b9ec] = 6

EsoDoom.AotBlocks[0x1ba04] = function(S)
        -- 0x0001ba04 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 1), 0xFFFFFFFF)
        -- 0x0001ba08 ADDI
        S.R9 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x0001ba0c SUB
        S.R9 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x0001ba10 BGE
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1ba30 else S.pc = 0x1ba14 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ba04] = 4

EsoDoom.AotBlocks[0x1ba14] = function(S)
        -- 0x0001ba14 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0001ba18 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001ba1c ADDI
        S.R10 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0001ba20 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0001ba24 JAL
        S.R1 = 0x1ba28
        S.pc = 0x5303c
        return
end
EsoDoom.AotBlockInsnCounts[0x1ba14] = 5

EsoDoom.AotBlocks[0x1ba1c] = function(S)
        -- 0x0001ba1c ADDI
        S.R10 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0001ba20 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0001ba24 JAL
        S.R1 = 0x1ba28
        S.pc = 0x5303c
        return
end
EsoDoom.AotBlockInsnCounts[0x1ba1c] = 3

EsoDoom.AotBlocks[0x1ba28] = function(S)
        -- 0x0001ba28 BNE
        if S.R9 ~= S.R8 then S.pc = 0x1ba1c else S.pc = 0x1ba2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ba28] = 1

EsoDoom.AotBlocks[0x1ba2c] = function(S)
        -- 0x0001ba2c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001ba30 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001ba34 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001ba38 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001ba3c LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0001ba40 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001ba44 JAL
        S.pc = 0x531b8
        return
end
EsoDoom.AotBlockInsnCounts[0x1ba2c] = 7

EsoDoom.AotBlocks[0x1ba30] = function(S)
        -- 0x0001ba30 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001ba34 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001ba38 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001ba3c LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0001ba40 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001ba44 JAL
        S.pc = 0x531b8
        return
end
EsoDoom.AotBlockInsnCounts[0x1ba30] = 6

EsoDoom.AotBlocks[0x1ba48] = function(S)
        -- 0x0001ba48 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001ba4c SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0001ba50 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001ba54 ADDI
        S.R8 = BitAnd((S.R0 + (75)), 0xFFFFFFFF)
        -- 0x0001ba58 ADDI
        S.R10 = BitAnd((S.R0 + (61)), 0xFFFFFFFF)
        -- 0x0001ba5c ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x0001ba60 JAL
        S.R1 = 0x1ba64
        S.pc = 0x5303c
        return
end
EsoDoom.AotBlockInsnCounts[0x1ba48] = 7

EsoDoom.AotBlocks[0x1ba58] = function(S)
        -- 0x0001ba58 ADDI
        S.R10 = BitAnd((S.R0 + (61)), 0xFFFFFFFF)
        -- 0x0001ba5c ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x0001ba60 JAL
        S.R1 = 0x1ba64
        S.pc = 0x5303c
        return
end
EsoDoom.AotBlockInsnCounts[0x1ba58] = 3

EsoDoom.AotBlocks[0x1ba64] = function(S)
        -- 0x0001ba64 BNE
        if S.R8 ~= S.R0 then S.pc = 0x1ba58 else S.pc = 0x1ba68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ba64] = 1

EsoDoom.AotBlocks[0x1ba68] = function(S)
        -- 0x0001ba68 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001ba6c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001ba70 ADDI
        S.R10 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0001ba74 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001ba78 JAL
        S.pc = 0x5303c
        return
end
EsoDoom.AotBlockInsnCounts[0x1ba68] = 5

EsoDoom.AotBlocks[0x1ba7c] = function(S)
        -- 0x0001ba7c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001ba80 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0001ba84 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0001ba88 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001ba8c SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x0001ba90 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001ba94 ADDI
        S.R8 = BitAnd((S.R0 + (75)), 0xFFFFFFFF)
        -- 0x0001ba98 ADDI
        S.R10 = BitAnd((S.R0 + (61)), 0xFFFFFFFF)
        -- 0x0001ba9c ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x0001baa0 JAL
        S.R1 = 0x1baa4
        S.pc = 0x5303c
        return
end
EsoDoom.AotBlockInsnCounts[0x1ba7c] = 10

EsoDoom.AotBlocks[0x1ba98] = function(S)
        -- 0x0001ba98 ADDI
        S.R10 = BitAnd((S.R0 + (61)), 0xFFFFFFFF)
        -- 0x0001ba9c ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x0001baa0 JAL
        S.R1 = 0x1baa4
        S.pc = 0x5303c
        return
end
EsoDoom.AotBlockInsnCounts[0x1ba98] = 3

EsoDoom.AotBlocks[0x1baa4] = function(S)
        -- 0x0001baa4 BNE
        if S.R8 ~= S.R0 then S.pc = 0x1ba98 else S.pc = 0x1baa8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1baa4] = 1

EsoDoom.AotBlocks[0x1baa8] = function(S)
        -- 0x0001baa8 ADDI
        S.R10 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0001baac JAL
        S.R1 = 0x1bab0
        S.pc = 0x5303c
        return
end
EsoDoom.AotBlockInsnCounts[0x1baa8] = 2

EsoDoom.AotBlocks[0x1bab0] = function(S)
        -- 0x0001bab0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001bab4 JAL
        S.R1 = 0x1bab8
        S.pc = 0x54acc
        return
end
EsoDoom.AotBlockInsnCounts[0x1bab0] = 2

EsoDoom.AotBlocks[0x1bab8] = function(S)
        -- 0x0001bab8 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R10, 1), 0xFFFFFFFF)
        -- 0x0001babc ADDI
        S.R9 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x0001bac0 SUB
        S.R9 = BitAnd((S.R9 - S.R15), 0xFFFFFFFF)
        -- 0x0001bac4 BGE
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1bad8 else S.pc = 0x1bac8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bab8] = 4

EsoDoom.AotBlocks[0x1bac0] = function(S)
        -- 0x0001bac0 SUB
        S.R9 = BitAnd((S.R9 - S.R15), 0xFFFFFFFF)
        -- 0x0001bac4 BGE
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1bad8 else S.pc = 0x1bac8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bac0] = 2

EsoDoom.AotBlocks[0x1bac8] = function(S)
        -- 0x0001bac8 ADDI
        S.R10 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0001bacc ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0001bad0 JAL
        S.R1 = 0x1bad4
        S.pc = 0x5303c
        return
end
EsoDoom.AotBlockInsnCounts[0x1bac8] = 3

EsoDoom.AotBlocks[0x1bad4] = function(S)
        -- 0x0001bad4 BNE
        if S.R9 ~= S.R8 then S.pc = 0x1bac8 else S.pc = 0x1bad8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bad4] = 1

EsoDoom.AotBlocks[0x1bad8] = function(S)
        -- 0x0001bad8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001badc JAL
        S.R1 = 0x1bae0
        S.pc = 0x531b8
        return
end
EsoDoom.AotBlockInsnCounts[0x1bad8] = 2

EsoDoom.AotBlocks[0x1bae0] = function(S)
        -- 0x0001bae0 ADDI
        S.R8 = BitAnd((S.R0 + (75)), 0xFFFFFFFF)
        -- 0x0001bae4 ADDI
        S.R10 = BitAnd((S.R0 + (61)), 0xFFFFFFFF)
        -- 0x0001bae8 ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x0001baec JAL
        S.R1 = 0x1baf0
        S.pc = 0x5303c
        return
end
EsoDoom.AotBlockInsnCounts[0x1bae0] = 4

EsoDoom.AotBlocks[0x1bae4] = function(S)
        -- 0x0001bae4 ADDI
        S.R10 = BitAnd((S.R0 + (61)), 0xFFFFFFFF)
        -- 0x0001bae8 ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x0001baec JAL
        S.R1 = 0x1baf0
        S.pc = 0x5303c
        return
end
EsoDoom.AotBlockInsnCounts[0x1bae4] = 3

EsoDoom.AotBlocks[0x1baf0] = function(S)
        -- 0x0001baf0 BNE
        if S.R8 ~= S.R0 then S.pc = 0x1bae4 else S.pc = 0x1baf4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1baf0] = 1

EsoDoom.AotBlocks[0x1baf4] = function(S)
        -- 0x0001baf4 ADDI
        S.R10 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0001baf8 JAL
        S.R1 = 0x1bafc
        S.pc = 0x5303c
        return
end
EsoDoom.AotBlockInsnCounts[0x1baf4] = 2

EsoDoom.AotBlocks[0x1bafc] = function(S)
        -- 0x0001bafc LUI
        S.R10 = 0x68000
        -- 0x0001bb00 ADDI
        S.R10 = BitAnd((S.R10 + (-284)), 0xFFFFFFFF)
        -- 0x0001bb04 JAL
        S.R1 = 0x1bb08
        S.pc = 0x531b8
        return
end
EsoDoom.AotBlockInsnCounts[0x1bafc] = 3

EsoDoom.AotBlocks[0x1bb08] = function(S)
        -- 0x0001bb08 ADDI
        S.R8 = BitAnd((S.R0 + (75)), 0xFFFFFFFF)
        -- 0x0001bb0c ADDI
        S.R10 = BitAnd((S.R0 + (61)), 0xFFFFFFFF)
        -- 0x0001bb10 ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x0001bb14 JAL
        S.R1 = 0x1bb18
        S.pc = 0x5303c
        return
end
EsoDoom.AotBlockInsnCounts[0x1bb08] = 4

EsoDoom.AotBlocks[0x1bb0c] = function(S)
        -- 0x0001bb0c ADDI
        S.R10 = BitAnd((S.R0 + (61)), 0xFFFFFFFF)
        -- 0x0001bb10 ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x0001bb14 JAL
        S.R1 = 0x1bb18
        S.pc = 0x5303c
        return
end
EsoDoom.AotBlockInsnCounts[0x1bb0c] = 3

EsoDoom.AotBlocks[0x1bb18] = function(S)
        -- 0x0001bb18 BNE
        if S.R8 ~= S.R0 then S.pc = 0x1bb0c else S.pc = 0x1bb1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bb18] = 1

EsoDoom.AotBlocks[0x1bb1c] = function(S)
        -- 0x0001bb1c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001bb20 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001bb24 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001bb28 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0001bb2c ADDI
        S.R10 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0001bb30 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001bb34 JAL
        S.pc = 0x5303c
        return
end
EsoDoom.AotBlockInsnCounts[0x1bb1c] = 7

EsoDoom.AotBlocks[0x1bb38] = function(S)
        -- 0x0001bb38 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001bb3c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bb38] = 2

EsoDoom.AotBlocks[0x1bb40] = function(S)
        -- 0x0001bb40 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001bb44 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0001bb48 LW
        S.R8 = S.mem[(S.R3 + (-624))] or 0
        -- 0x0001bb4c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001bb50 BEQ
        if S.R8 == S.R0 then S.pc = 0x1bb64 else S.pc = 0x1bb54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bb40] = 5

EsoDoom.AotBlocks[0x1bb54] = function(S)
        -- 0x0001bb54 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x0001bb58 JALR
        do local t = S.R15 + (0); S.R1 = 0x1bb5c; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bb54] = 2

EsoDoom.AotBlocks[0x1bb64] = function(S)
        -- 0x0001bb64 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001bb68 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001bb6c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001bb70 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bb64] = 4

EsoDoom.AotBlocks[0x1bb74] = function(S)
        -- 0x0001bb74 LW
        S.R28 = S.mem[(S.R3 + (-628))] or 0
        -- 0x0001bb78 ADDI
        S.R2 = BitAnd((S.R2 + (-592)), 0xFFFFFFFF)
        -- 0x0001bb7c SW
        S.mem[(S.R2 + (544))] = S.R18
        -- 0x0001bb80 SW
        S.mem[(S.R2 + (556))] = S.R1
        -- 0x0001bb84 SW
        S.mem[(S.R2 + (552))] = S.R8
        -- 0x0001bb88 SW
        S.mem[(S.R2 + (548))] = S.R9
        -- 0x0001bb8c SW
        S.mem[(S.R2 + (564))] = S.R11
        -- 0x0001bb90 SW
        S.mem[(S.R2 + (568))] = S.R12
        -- 0x0001bb94 SW
        S.mem[(S.R2 + (572))] = S.R13
        -- 0x0001bb98 SW
        S.mem[(S.R2 + (576))] = S.R14
        -- 0x0001bb9c SW
        S.mem[(S.R2 + (580))] = S.R15
        -- 0x0001bba0 SW
        S.mem[(S.R2 + (584))] = S.R16
        -- 0x0001bba4 SW
        S.mem[(S.R2 + (588))] = S.R17
        -- 0x0001bba8 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001bbac BNE
        if S.R28 ~= S.R0 then S.pc = 0x1bc64 else S.pc = 0x1bbb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bb74] = 15

EsoDoom.AotBlocks[0x1bbb0] = function(S)
        -- 0x0001bbb0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001bbb4 SW
        S.mem[(S.R3 + (-628))] = S.R15
        -- 0x0001bbb8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0001bbbc ADDI
        S.R8 = BitAnd((S.R2 + (564)), 0xFFFFFFFF)
        -- 0x0001bbc0 ADDI
        S.R12 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001bbc4 LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x0001bbc8 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001bbcc SW
        S.mem[(S.R2 + (12))] = S.R8
        -- 0x0001bbd0 JAL
        S.R1 = 0x1bbd4
        S.pc = 0x51884
        return
end
EsoDoom.AotBlockInsnCounts[0x1bbb0] = 9

EsoDoom.AotBlocks[0x1bbb8] = function(S)
        -- 0x0001bbb8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0001bbbc ADDI
        S.R8 = BitAnd((S.R2 + (564)), 0xFFFFFFFF)
        -- 0x0001bbc0 ADDI
        S.R12 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001bbc4 LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x0001bbc8 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001bbcc SW
        S.mem[(S.R2 + (12))] = S.R8
        -- 0x0001bbd0 JAL
        S.R1 = 0x1bbd4
        S.pc = 0x51884
        return
end
EsoDoom.AotBlockInsnCounts[0x1bbb8] = 7

EsoDoom.AotBlocks[0x1bbd4] = function(S)
        -- 0x0001bbd4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0001bbd8 LUI
        S.R10 = 0x68000
        -- 0x0001bbdc ADDI
        S.R12 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001bbe0 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0001bbe4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001bbe8 ADDI
        S.R10 = BitAnd((S.R10 + (44)), 0xFFFFFFFF)
        -- 0x0001bbec JAL
        S.R1 = 0x1bbf0
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x1bbd4] = 7

EsoDoom.AotBlocks[0x1bbf0] = function(S)
        -- 0x0001bbf0 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0001bbf4 LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x0001bbf8 JAL
        S.R1 = 0x1bbfc
        S.pc = 0x51e58
        return
end
EsoDoom.AotBlockInsnCounts[0x1bbf0] = 3

EsoDoom.AotBlocks[0x1bbfc] = function(S)
        -- 0x0001bbfc ADDI
        S.R12 = BitAnd((S.R0 + (512)), 0xFFFFFFFF)
        -- 0x0001bc00 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001bc04 ADDI
        S.R10 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001bc08 SW
        S.mem[(S.R2 + (12))] = S.R8
        -- 0x0001bc0c JAL
        S.R1 = 0x1bc10
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x1bbfc] = 5

EsoDoom.AotBlocks[0x1bc10] = function(S)
        -- 0x0001bc10 ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001bc14 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001bc18 ADDI
        S.R10 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001bc1c ADDI
        S.R11 = BitAnd((S.R0 + (512)), 0xFFFFFFFF)
        -- 0x0001bc20 JAL
        S.R1 = 0x1bc24
        S.pc = 0x1f538
        return
end
EsoDoom.AotBlockInsnCounts[0x1bc10] = 5

EsoDoom.AotBlocks[0x1bc24] = function(S)
        -- 0x0001bc24 LW
        S.R8 = S.mem[(S.R3 + (-624))] or 0
        -- 0x0001bc28 BEQ
        if S.R8 == S.R0 then S.pc = 0x1bc44 else S.pc = 0x1bc2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bc24] = 2

EsoDoom.AotBlocks[0x1bc2c] = function(S)
        -- 0x0001bc2c LW
        S.R15 = S.mem[(S.R8 + (4))] or 0
        -- 0x0001bc30 BEQ
        if S.R15 == S.R0 then S.pc = 0x1bc58 else S.pc = 0x1bc34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bc2c] = 2

EsoDoom.AotBlocks[0x1bc34] = function(S)
        -- 0x0001bc34 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x0001bc38 JALR
        do local t = S.R15 + (0); S.R1 = 0x1bc3c; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bc34] = 2

EsoDoom.AotBlocks[0x1bc44] = function(S)
        -- 0x0001bc44 LUI
        S.R10 = 0x68000
        -- 0x0001bc48 ADDI
        S.R10 = BitAnd((S.R10 + (48)), 0xFFFFFFFF)
        -- 0x0001bc4c JAL
        S.R1 = 0x1bc50
        S.pc = 0x1c1ac
        return
end
EsoDoom.AotBlockInsnCounts[0x1bc44] = 3

EsoDoom.AotBlocks[0x1bc50] = function(S)
        -- 0x0001bc50 BEQ
        if S.R10 == S.R0 then S.pc = 0x1bc84 else S.pc = 0x1bc54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bc50] = 1

EsoDoom.AotBlocks[0x1bc54] = function(S)
        -- 0x0001bc54 JAL
        S.pc = 0x1bc54
        return
end
EsoDoom.AotBlockInsnCounts[0x1bc54] = 1

EsoDoom.AotBlocks[0x1bc58] = function(S)
        -- 0x0001bc58 LW
        S.R8 = S.mem[(S.R8 + (8))] or 0
        -- 0x0001bc5c BNE
        if S.R8 ~= S.R0 then S.pc = 0x1bc2c else S.pc = 0x1bc60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bc58] = 2

EsoDoom.AotBlocks[0x1bc60] = function(S)
        -- 0x0001bc60 JAL
        S.pc = 0x1bc44
        return
end
EsoDoom.AotBlockInsnCounts[0x1bc60] = 1

EsoDoom.AotBlocks[0x1bc64] = function(S)
        -- 0x0001bc64 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0001bc68 LUI
        S.R10 = 0x68000
        -- 0x0001bc6c ADDI
        S.R12 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x0001bc70 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0001bc74 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001bc78 ADDI
        S.R10 = BitAnd((S.R10 + (-4)), 0xFFFFFFFF)
        -- 0x0001bc7c JAL
        S.R1 = 0x1bc80
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x1bc64] = 7

EsoDoom.AotBlocks[0x1bc80] = function(S)
        -- 0x0001bc80 JAL
        S.pc = 0x1bbb8
        return
end
EsoDoom.AotBlockInsnCounts[0x1bc80] = 1

EsoDoom.AotBlocks[0x1bc84] = function(S)
        -- 0x0001bc84 LUI
        S.R10 = 0x68000
        -- 0x0001bc88 ADDI
        S.R10 = BitAnd((S.R10 + (56)), 0xFFFFFFFF)
        -- 0x0001bc8c JAL
        S.R1 = 0x1bc90
        S.pc = 0x4e5d4
        return
end
EsoDoom.AotBlockInsnCounts[0x1bc84] = 3

EsoDoom.AotBlocks[0x1bc90] = function(S)
        -- 0x0001bc90 BNE
        if S.R10 ~= S.R0 then S.pc = 0x1bc54 else S.pc = 0x1bc94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bc90] = 1

EsoDoom.AotBlocks[0x1bc94] = function(S)
        -- 0x0001bc94 ADDI
        S.R10 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001bc98 SW
        S.mem[(S.R2 + (532))] = S.R21
        -- 0x0001bc9c JAL
        S.R1 = 0x1bca0
        S.pc = 0x54acc
        return
end
EsoDoom.AotBlockInsnCounts[0x1bc94] = 3

EsoDoom.AotBlocks[0x1bca0] = function(S)
        -- 0x0001bca0 SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x0001bca4 ADDI
        S.R10 = BitAnd((S.R10 + (3)), 0xFFFFFFFF)
        -- 0x0001bca8 JAL
        S.R1 = 0x1bcac
        S.pc = 0x4bce8
        return
end
EsoDoom.AotBlockInsnCounts[0x1bca0] = 3

EsoDoom.AotBlocks[0x1bcac] = function(S)
        -- 0x0001bcac LBU
        do local a = S.R2 + (16); local m = a % 4
          S.R9 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001bcb0 ADDI
        S.R15 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x0001bcb4 SB
        do local a = S.R10 + (0)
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
        -- 0x0001bcb8 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001bcbc ADDI
        S.R18 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0001bcc0 BEQ
        if S.R9 == S.R0 then S.pc = 0x1bd0c else S.pc = 0x1bcc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bcac] = 6

EsoDoom.AotBlocks[0x1bcc4] = function(S)
        -- 0x0001bcc4 SW
        S.mem[(S.R2 + (540))] = S.R19
        -- 0x0001bcc8 LUI
        S.R19 = 0x68000
        -- 0x0001bccc SW
        S.mem[(S.R2 + (536))] = S.R20
        -- 0x0001bcd0 ADDI
        S.R8 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001bcd4 ADDI
        S.R19 = BitAnd((S.R19 + (96)), 0xFFFFFFFF)
        -- 0x0001bcd8 ADDI
        S.R20 = BitAnd((S.R0 + (92)), 0xFFFFFFFF)
        -- 0x0001bcdc ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001bce0 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001bce4 JAL
        S.R1 = 0x1bce8
        S.pc = 0x54060
        return
end
EsoDoom.AotBlockInsnCounts[0x1bcc4] = 9

EsoDoom.AotBlocks[0x1bcdc] = function(S)
        -- 0x0001bcdc ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001bce0 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001bce4 JAL
        S.R1 = 0x1bce8
        S.pc = 0x54060
        return
end
EsoDoom.AotBlockInsnCounts[0x1bcdc] = 3

EsoDoom.AotBlocks[0x1bce8] = function(S)
        -- 0x0001bce8 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0001bcec BEQ
        if S.R10 == S.R0 then S.pc = 0x1bd6c else S.pc = 0x1bcf0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bce8] = 2

EsoDoom.AotBlocks[0x1bcf0] = function(S)
        -- 0x0001bcf0 SB
        do local a = S.R18 + (1)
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
        -- 0x0001bcf4 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R9 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001bcf8 SB
        do local a = S.R18 + (0)
          local v = S.R20; local m = a % 4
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
        -- 0x0001bcfc ADDI
        S.R18 = BitAnd((S.R18 + (2)), 0xFFFFFFFF)
        -- 0x0001bd00 BNE
        if S.R9 ~= S.R0 then S.pc = 0x1bcdc else S.pc = 0x1bd04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bcf0] = 5

EsoDoom.AotBlocks[0x1bd04] = function(S)
        -- 0x0001bd04 LW
        S.R19 = S.mem[(S.R2 + (540))] or 0
        -- 0x0001bd08 LW
        S.R20 = S.mem[(S.R2 + (536))] or 0
        -- 0x0001bd0c ADDI
        S.R15 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x0001bd10 SB
        do local a = S.R18 + (0)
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
        -- 0x0001bd14 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0001bd18 SB
        do local a = S.R18 + (1)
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
        -- 0x0001bd1c JAL
        S.R1 = 0x1bd20
        S.pc = 0x54acc
        return
end
EsoDoom.AotBlockInsnCounts[0x1bd04] = 7

EsoDoom.AotBlocks[0x1bd0c] = function(S)
        -- 0x0001bd0c ADDI
        S.R15 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x0001bd10 SB
        do local a = S.R18 + (0)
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
        -- 0x0001bd14 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0001bd18 SB
        do local a = S.R18 + (1)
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
        -- 0x0001bd1c JAL
        S.R1 = 0x1bd20
        S.pc = 0x54acc
        return
end
EsoDoom.AotBlockInsnCounts[0x1bd0c] = 5

EsoDoom.AotBlocks[0x1bd1c] = function(S)
        -- 0x0001bd1c JAL
        S.R1 = 0x1bd20
        S.pc = 0x54acc
        return
end
EsoDoom.AotBlockInsnCounts[0x1bd1c] = 1

EsoDoom.AotBlocks[0x1bd20] = function(S)
        -- 0x0001bd20 ADDI
        S.R8 = BitAnd((S.R10 + (34)), 0xFFFFFFFF)
        -- 0x0001bd24 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001bd28 JAL
        S.R1 = 0x1bd2c
        S.pc = 0x4bce8
        return
end
EsoDoom.AotBlockInsnCounts[0x1bd20] = 3

EsoDoom.AotBlocks[0x1bd2c] = function(S)
        -- 0x0001bd2c LUI
        S.R13 = 0x68000
        -- 0x0001bd30 LUI
        S.R12 = 0x68000
        -- 0x0001bd34 ADDI
        S.R14 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0001bd38 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001bd3c ADDI
        S.R13 = BitAnd((S.R13 + (104)), 0xFFFFFFFF)
        -- 0x0001bd40 ADDI
        S.R12 = BitAnd((S.R12 + (120)), 0xFFFFFFFF)
        -- 0x0001bd44 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001bd48 JAL
        S.R1 = 0x1bd4c
        S.pc = 0x1f584
        return
end
EsoDoom.AotBlockInsnCounts[0x1bd2c] = 8

EsoDoom.AotBlocks[0x1bd4c] = function(S)
        -- 0x0001bd4c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001bd50 JAL
        S.R1 = 0x1bd54
        S.pc = 0x4e5d4
        return
end
EsoDoom.AotBlockInsnCounts[0x1bd4c] = 2

EsoDoom.AotBlocks[0x1bd54] = function(S)
        -- 0x0001bd54 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001bd58 JAL
        S.R1 = 0x1bd5c
        S.pc = 0x4bcf4
        return
end
EsoDoom.AotBlockInsnCounts[0x1bd54] = 2

EsoDoom.AotBlocks[0x1bd5c] = function(S)
        -- 0x0001bd5c ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0001bd60 JAL
        S.R1 = 0x1bd64
        S.pc = 0x4bcf4
        return
end
EsoDoom.AotBlockInsnCounts[0x1bd5c] = 2

EsoDoom.AotBlocks[0x1bd64] = function(S)
        -- 0x0001bd64 LW
        S.R21 = S.mem[(S.R2 + (532))] or 0
        -- 0x0001bd68 JAL
        S.pc = 0x1bc54
        return
end
EsoDoom.AotBlockInsnCounts[0x1bd64] = 2

EsoDoom.AotBlocks[0x1bd6c] = function(S)
        -- 0x0001bd6c SB
        do local a = S.R18 + (0)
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
        -- 0x0001bd70 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R9 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001bd74 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0001bd78 BNE
        if S.R9 ~= S.R0 then S.pc = 0x1bcdc else S.pc = 0x1bd7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bd6c] = 4

EsoDoom.AotBlocks[0x1bd7c] = function(S)
        -- 0x0001bd7c JAL
        S.pc = 0x1bd04
        return
end
EsoDoom.AotBlockInsnCounts[0x1bd7c] = 1

EsoDoom.AotBlocks[0x1bd80] = function(S)
        -- 0x0001bd80 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0001bd84 LUI
        S.R15 = 0x68000
        -- 0x0001bd88 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0001bd8c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001bd90 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001bd94 ADDI
        S.R10 = BitAnd((S.R15 + (144)), 0xFFFFFFFF)
        -- 0x0001bd98 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0001bd9c SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0001bda0 JAL
        S.R1 = 0x1bda4
        S.pc = 0x1c10c
        return
end
EsoDoom.AotBlockInsnCounts[0x1bd80] = 9

EsoDoom.AotBlocks[0x1bda4] = function(S)
        -- 0x0001bda4 BLT
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1bdf0 else S.pc = 0x1bda8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bda4] = 1

EsoDoom.AotBlocks[0x1bda8] = function(S)
        -- 0x0001bda8 LUI
        S.R10 = 0x600000
        -- 0x0001bdac ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001bdb0 ADDI
        S.R9 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0001bdb4 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x0001bdb8 JAL
        S.R1 = 0x1bdbc
        S.pc = 0x4bce8
        return
end
EsoDoom.AotBlockInsnCounts[0x1bda8] = 5

EsoDoom.AotBlocks[0x1bdb4] = function(S)
        -- 0x0001bdb4 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x0001bdb8 JAL
        S.R1 = 0x1bdbc
        S.pc = 0x4bce8
        return
end
EsoDoom.AotBlockInsnCounts[0x1bdb4] = 2

EsoDoom.AotBlocks[0x1bdbc] = function(S)
        -- 0x0001bdbc ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001bdc0 BEQ
        if S.R10 == S.R0 then S.pc = 0x1be14 else S.pc = 0x1bdc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bdbc] = 2

EsoDoom.AotBlocks[0x1bdc4] = function(S)
        -- 0x0001bdc4 LW
        S.R12 = S.mem[(S.R8 + (0))] or 0
        -- 0x0001bdc8 LUI
        S.R10 = 0x68000
        -- 0x0001bdcc ADDI
        S.R10 = BitAnd((S.R10 + (148)), 0xFFFFFFFF)
        -- 0x0001bdd0 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0001bdd4 JAL
        S.R1 = 0x1bdd8
        S.pc = 0x52ff0
        return
end
EsoDoom.AotBlockInsnCounts[0x1bdc4] = 5

EsoDoom.AotBlocks[0x1bdd8] = function(S)
        -- 0x0001bdd8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001bddc LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001bde0 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001bde4 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001bde8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001bdec JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bdd8] = 6

EsoDoom.AotBlocks[0x1bdf0] = function(S)
        -- 0x0001bdf0 LW
        S.R15 = S.mem[(S.R3 + (-616))] or 0
        -- 0x0001bdf4 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0001bdf8 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0001bdfc LW
        S.R10 = S.mem[(S.R15 + (4))] or 0
        -- 0x0001be00 JAL
        S.R1 = 0x1be04
        S.pc = 0x4bb34
        return
end
EsoDoom.AotBlockInsnCounts[0x1bdf0] = 5

EsoDoom.AotBlocks[0x1be04] = function(S)
        -- 0x0001be04 SLLI
        S.R15 = BitAnd((S.R10 * 1048576), 0xFFFFFFFF)
        -- 0x0001be08 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001be0c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001be10 JAL
        S.pc = 0x1bdb4
        return
end
EsoDoom.AotBlockInsnCounts[0x1be04] = 4

EsoDoom.AotBlocks[0x1be14] = function(S)
        -- 0x0001be14 LUI
        S.R10 = 0x68000
        -- 0x0001be18 ADDI
        S.R11 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0001be1c ADDI
        S.R10 = BitAnd((S.R10 + (188)), 0xFFFFFFFF)
        -- 0x0001be20 JAL
        S.R1 = 0x1be24
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x1be14] = 4

EsoDoom.AotBlocks[0x1be24] = function(S)
        -- 0x0001be24 LW
        S.R14 = S.mem[(S.R3 + (-1716))] or 0
        -- 0x0001be28 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x0001be2c SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x0001be30 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x0001be34 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x0001be38 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001be3c ADDI
        S.R18 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0001be40 BNE
        if S.R14 ~= S.R0 then S.pc = 0x1bebc else S.pc = 0x1be44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1be24] = 8

EsoDoom.AotBlocks[0x1be44] = function(S)
        -- 0x0001be44 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001be48 BEQ
        if S.R12 == S.R15 then S.pc = 0x1bf64 else S.pc = 0x1be4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1be44] = 2

EsoDoom.AotBlocks[0x1be4c] = function(S)
        -- 0x0001be4c ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0001be50 BEQ
        if S.R12 == S.R15 then S.pc = 0x1be84 else S.pc = 0x1be54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1be4c] = 2

EsoDoom.AotBlocks[0x1be54] = function(S)
        -- 0x0001be54 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001be58 BNE
        if S.R12 ~= S.R15 then S.pc = 0x1bf84 else S.pc = 0x1be5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1be54] = 2

EsoDoom.AotBlocks[0x1be5c] = function(S)
        -- 0x0001be5c LW
        S.R15 = S.mem[(S.R3 + (-1712))] or 0
        -- 0x0001be60 ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x0001be64 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001be68 SB
        do local a = S.R18 + (0)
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
        -- 0x0001be6c LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0001be70 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x0001be74 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x0001be78 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001be7c ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0001be80 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1be5c] = 10

EsoDoom.AotBlocks[0x1be6c] = function(S)
        -- 0x0001be6c LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0001be70 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x0001be74 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x0001be78 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001be7c ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0001be80 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1be6c] = 6

EsoDoom.AotBlocks[0x1be84] = function(S)
        -- 0x0001be84 LW
        S.R10 = S.mem[(S.R3 + (-1712))] or 0
        -- 0x0001be88 ADD
        S.R10 = BitAnd((S.R10 + S.R9), 0xFFFFFFFF)
        -- 0x0001be8c LBU
        do local a = S.R10 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001be90 LBU
        do local a = S.R10 + (2); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001be94 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001be98 LBU
        do local a = S.R10 + (3); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001be9c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0001bea0 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0001bea4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0001bea8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x0001beac SLLI
        S.R14 = BitAnd((S.R14 * 16777216), 0xFFFFFFFF)
        -- 0x0001beb0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x0001beb4 SW
        S.mem[(S.R18 + (0))] = S.R15
        -- 0x0001beb8 JAL
        S.pc = 0x1be6c
        return
end
EsoDoom.AotBlockInsnCounts[0x1be84] = 14

EsoDoom.AotBlocks[0x1bebc] = function(S)
        -- 0x0001bebc LUI
        S.R10 = 0x68000
        -- 0x0001bec0 ADDI
        S.R10 = BitAnd((S.R10 + (232)), 0xFFFFFFFF)
        -- 0x0001bec4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001bec8 SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x0001becc SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x0001bed0 SW
        S.mem[(S.R3 + (-1716))] = S.R0
        -- 0x0001bed4 JAL
        S.R1 = 0x1bed8
        S.pc = 0x1c10c
        return
end
EsoDoom.AotBlockInsnCounts[0x1bebc] = 7

EsoDoom.AotBlocks[0x1bed8] = function(S)
        -- 0x0001bed8 LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001bedc ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001bee0 BGE
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1bf9c else S.pc = 0x1bee4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bed8] = 3

EsoDoom.AotBlocks[0x1bee4] = function(S)
        -- 0x0001bee4 LW
        S.R15 = S.mem[(S.R3 + (-616))] or 0
        -- 0x0001bee8 ADDI
        S.R14 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0001beec SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x0001bef0 ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0001bef4 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0001bef8 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001befc LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001bf00 LUI
        S.R11 = 0x68000
        -- 0x0001bf04 ADDI
        S.R11 = BitAnd((S.R11 + (240)), 0xFFFFFFFF)
        -- 0x0001bf08 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001bf0c SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x0001bf10 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x0001bf14 ADDI
        S.R19 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001bf18 JAL
        S.R1 = 0x1bf1c
        S.pc = 0x53ff4
        return
end
EsoDoom.AotBlockInsnCounts[0x1bee4] = 14

EsoDoom.AotBlocks[0x1bf1c] = function(S)
        -- 0x0001bf1c LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001bf20 BEQ
        if S.R10 == S.R0 then S.pc = 0x1c050 else S.pc = 0x1bf24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bf1c] = 2

EsoDoom.AotBlocks[0x1bf24] = function(S)
        -- 0x0001bf24 LUI
        S.R11 = 0x68000
        -- 0x0001bf28 ADDI
        S.R11 = BitAnd((S.R11 + (248)), 0xFFFFFFFF)
        -- 0x0001bf2c ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001bf30 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x0001bf34 JAL
        S.R1 = 0x1bf38
        S.pc = 0x53ff4
        return
end
EsoDoom.AotBlockInsnCounts[0x1bf24] = 5

EsoDoom.AotBlocks[0x1bf38] = function(S)
        -- 0x0001bf38 LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001bf3c BNE
        if S.R10 ~= S.R0 then S.pc = 0x1bfa4 else S.pc = 0x1bf40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bf38] = 2

EsoDoom.AotBlocks[0x1bf40] = function(S)
        -- 0x0001bf40 LUI
        S.R15 = 0x6b000
        -- 0x0001bf44 ADDI
        S.R15 = BitAnd((S.R15 + (-372)), 0xFFFFFFFF)
        -- 0x0001bf48 SW
        S.mem[(S.R3 + (-1712))] = S.R15
        -- 0x0001bf4c ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001bf50 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0001bf54 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001bf58 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x0001bf5c LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x0001bf60 BNE
        if S.R12 ~= S.R15 then S.pc = 0x1be4c else S.pc = 0x1bf64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bf40] = 9

EsoDoom.AotBlocks[0x1bf48] = function(S)
        -- 0x0001bf48 SW
        S.mem[(S.R3 + (-1712))] = S.R15
        -- 0x0001bf4c ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001bf50 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0001bf54 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001bf58 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x0001bf5c LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x0001bf60 BNE
        if S.R12 ~= S.R15 then S.pc = 0x1be4c else S.pc = 0x1bf64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bf48] = 7

EsoDoom.AotBlocks[0x1bf64] = function(S)
        -- 0x0001bf64 LW
        S.R14 = S.mem[(S.R3 + (-1712))] or 0
        -- 0x0001bf68 ADD
        S.R14 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x0001bf6c LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001bf70 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001bf74 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0001bf78 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x0001bf7c SH
        do local a = S.R18 + (0)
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
        -- 0x0001bf80 JAL
        S.pc = 0x1be6c
        return
end
EsoDoom.AotBlockInsnCounts[0x1bf64] = 8

EsoDoom.AotBlocks[0x1bf84] = function(S)
        -- 0x0001bf84 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0001bf88 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x0001bf8c LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x0001bf90 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001bf94 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0001bf98 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bf84] = 6

EsoDoom.AotBlocks[0x1bf9c] = function(S)
        -- 0x0001bf9c LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x0001bfa0 JAL
        S.pc = 0x1be44
        return
end
EsoDoom.AotBlockInsnCounts[0x1bf9c] = 2

EsoDoom.AotBlocks[0x1bfa4] = function(S)
        -- 0x0001bfa4 LUI
        S.R11 = 0x68000
        -- 0x0001bfa8 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001bfac ADDI
        S.R11 = BitAnd((S.R11 + (256)), 0xFFFFFFFF)
        -- 0x0001bfb0 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x0001bfb4 JAL
        S.R1 = 0x1bfb8
        S.pc = 0x53ff4
        return
end
EsoDoom.AotBlockInsnCounts[0x1bfa4] = 5

EsoDoom.AotBlocks[0x1bfb8] = function(S)
        -- 0x0001bfb8 LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001bfbc BEQ
        if S.R10 == S.R0 then S.pc = 0x1c064 else S.pc = 0x1bfc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bfb8] = 2

EsoDoom.AotBlocks[0x1bfc0] = function(S)
        -- 0x0001bfc0 LUI
        S.R15 = 0x499000
        -- 0x0001bfc4 ADDI
        S.R14 = BitAnd((S.R15 + (-1480)), 0xFFFFFFFF)
        -- 0x0001bfc8 LW
        S.R15 = S.mem[(S.R3 + (-612))] or 0
        -- 0x0001bfcc SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x0001bfd0 SLLI
        S.R13 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x0001bfd4 ADDI
        S.R22 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0001bfd8 ADDI
        S.R11 = BitAnd((S.R2 + (28)), 0xFFFFFFFF)
        -- 0x0001bfdc BGE
        do local a = S.R8; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1c034 else S.pc = 0x1bfe0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bfc0] = 8

EsoDoom.AotBlocks[0x1bfe0] = function(S)
        -- 0x0001bfe0 LW
        S.R15 = S.mem[(S.R3 + (-616))] or 0
        -- 0x0001bfe4 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0001bfe8 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001bfec ADDI
        S.R13 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x0001bff0 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001bff4 BEQ
        if S.R15 == S.R13 then S.pc = 0x1c034 else S.pc = 0x1bff8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bfe0] = 6

EsoDoom.AotBlocks[0x1bff8] = function(S)
        -- 0x0001bff8 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x0001bffc SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0001c000 JAL
        S.R1 = 0x1c004
        S.pc = 0x1f2d8
        return
end
EsoDoom.AotBlockInsnCounts[0x1bff8] = 3

EsoDoom.AotBlocks[0x1c000] = function(S)
        -- 0x0001c000 JAL
        S.R1 = 0x1c004
        S.pc = 0x1f2d8
        return
end
EsoDoom.AotBlockInsnCounts[0x1c000] = 1

EsoDoom.AotBlocks[0x1c004] = function(S)
        -- 0x0001c004 LW
        S.R15 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001c008 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001c00c LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001c010 SB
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
        -- 0x0001c014 ADDI
        S.R15 = BitAnd((S.R21 + (5)), 0xFFFFFFFF)
        -- 0x0001c018 ADDI
        S.R14 = BitAnd((S.R14 + (2)), 0xFFFFFFFF)
        -- 0x0001c01c BEQ
        if S.R8 == S.R15 then S.pc = 0x1c034 else S.pc = 0x1c020 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c004] = 7

EsoDoom.AotBlocks[0x1c020] = function(S)
        -- 0x0001c020 LW
        S.R15 = S.mem[(S.R3 + (-612))] or 0
        -- 0x0001c024 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0001c028 SLLI
        S.R13 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x0001c02c ADDI
        S.R11 = BitAnd((S.R2 + (28)), 0xFFFFFFFF)
        -- 0x0001c030 BLT
        do local a = S.R8; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1bfe0 else S.pc = 0x1c034 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c020] = 5

EsoDoom.AotBlocks[0x1c034] = function(S)
        -- 0x0001c034 SW
        S.mem[(S.R3 + (-1712))] = S.R22
        -- 0x0001c038 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0001c03c LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001c040 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x0001c044 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x0001c048 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x0001c04c JAL
        S.pc = 0x1be44
        return
end
EsoDoom.AotBlockInsnCounts[0x1c034] = 7

EsoDoom.AotBlocks[0x1c050] = function(S)
        -- 0x0001c050 LUI
        S.R15 = 0x6b000
        -- 0x0001c054 ADDI
        S.R15 = BitAnd((S.R15 + (-360)), 0xFFFFFFFF)
        -- 0x0001c058 ADDI
        S.R20 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0001c05c SW
        S.mem[(S.R3 + (-1712))] = S.R15
        -- 0x0001c060 JAL
        S.pc = 0x1bf24
        return
end
EsoDoom.AotBlockInsnCounts[0x1c050] = 5

EsoDoom.AotBlocks[0x1c064] = function(S)
        -- 0x0001c064 LUI
        S.R15 = 0x6b000
        -- 0x0001c068 ADDI
        S.R15 = BitAnd((S.R15 + (-384)), 0xFFFFFFFF)
        -- 0x0001c06c JAL
        S.pc = 0x1bf48
        return
end
EsoDoom.AotBlockInsnCounts[0x1c064] = 3

EsoDoom.AotBlocks[0x1c070] = function(S)
        -- 0x0001c070 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001c074 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001c078 JAL
        S.R1 = 0x1c07c
        S.pc = 0x4b8a4
        return
end
EsoDoom.AotBlockInsnCounts[0x1c070] = 3

EsoDoom.AotBlocks[0x1c07c] = function(S)
        -- 0x0001c07c LW
        S.R14 = S.mem[(S.R3 + (-620))] or 0
        -- 0x0001c080 BEQ
        if S.R14 == S.R0 then S.pc = 0x1c0b4 else S.pc = 0x1c084 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c07c] = 2

EsoDoom.AotBlocks[0x1c084] = function(S)
        -- 0x0001c084 SUB
        S.R15 = BitAnd((S.R10 - S.R14), 0xFFFFFFFF)
        -- 0x0001c088 SLLI
        S.R10 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0001c08c ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0001c090 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0001c094 SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x0001c098 LUI
        S.R15 = 0x10625000
        -- 0x0001c09c ADDI
        S.R15 = BitAnd((S.R15 + (-557)), 0xFFFFFFFF)
        -- 0x0001c0a0 MULHU
        S.R10 = math.floor((S.R10 * S.R15) / 0x100000000)
        -- 0x0001c0a4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001c0a8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001c0ac SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 6), 0xFFFFFFFF)
        -- 0x0001c0b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c084] = 12

EsoDoom.AotBlocks[0x1c0b4] = function(S)
        -- 0x0001c0b4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001c0b8 SW
        S.mem[(S.R3 + (-620))] = S.R10
        -- 0x0001c0bc ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001c0c0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001c0c4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c0b4] = 5

EsoDoom.AotBlocks[0x1c0c8] = function(S)
        -- 0x0001c0c8 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001c0cc SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001c0d0 JAL
        S.R1 = 0x1c0d4
        S.pc = 0x4b8a4
        return
end
EsoDoom.AotBlockInsnCounts[0x1c0c8] = 3

EsoDoom.AotBlocks[0x1c0d4] = function(S)
        -- 0x0001c0d4 LW
        S.R14 = S.mem[(S.R3 + (-620))] or 0
        -- 0x0001c0d8 BEQ
        if S.R14 == S.R0 then S.pc = 0x1c0ec else S.pc = 0x1c0dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c0d4] = 2

EsoDoom.AotBlocks[0x1c0dc] = function(S)
        -- 0x0001c0dc LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001c0e0 SUB
        S.R10 = BitAnd((S.R10 - S.R14), 0xFFFFFFFF)
        -- 0x0001c0e4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001c0e8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c0dc] = 4

EsoDoom.AotBlocks[0x1c0ec] = function(S)
        -- 0x0001c0ec LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001c0f0 SW
        S.mem[(S.R3 + (-620))] = S.R10
        -- 0x0001c0f4 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001c0f8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001c0fc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c0ec] = 5

EsoDoom.AotBlocks[0x1c100] = function(S)
        -- 0x0001c100 JAL
        S.pc = 0x4b890
        return
end
EsoDoom.AotBlockInsnCounts[0x1c100] = 1

EsoDoom.AotBlocks[0x1c104] = function(S)
        -- 0x0001c104 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c104] = 1

EsoDoom.AotBlocks[0x1c108] = function(S)
        -- 0x0001c108 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c108] = 1

EsoDoom.AotBlocks[0x1c10c] = function(S)
        -- 0x0001c10c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0001c110 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0001c114 LW
        S.R18 = S.mem[(S.R3 + (-612))] or 0
        -- 0x0001c118 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0001c11c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0001c120 ADDI
        S.R8 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001c124 SUB
        S.R18 = BitAnd((S.R18 - S.R11), 0xFFFFFFFF)
        -- 0x0001c128 BGE
        do local a = S.R8; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1c1a4 else S.pc = 0x1c12c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c10c] = 8

EsoDoom.AotBlocks[0x1c12c] = function(S)
        -- 0x0001c12c SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0001c130 LW
        S.R9 = S.mem[(S.R3 + (-616))] or 0
        -- 0x0001c134 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0001c138 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001c13c ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x0001c140 JAL
        S.pc = 0x1c150
        return
end
EsoDoom.AotBlockInsnCounts[0x1c12c] = 6

EsoDoom.AotBlocks[0x1c144] = function(S)
        -- 0x0001c144 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0001c148 ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x0001c14c BEQ
        if S.R8 == S.R18 then S.pc = 0x1c180 else S.pc = 0x1c150 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c144] = 3

EsoDoom.AotBlocks[0x1c150] = function(S)
        -- 0x0001c150 LW
        S.R11 = S.mem[(S.R9 + (0))] or 0
        -- 0x0001c154 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001c158 JAL
        S.R1 = 0x1c15c
        S.pc = 0x53ff4
        return
end
EsoDoom.AotBlockInsnCounts[0x1c150] = 3

EsoDoom.AotBlocks[0x1c15c] = function(S)
        -- 0x0001c15c BNE
        if S.R10 ~= S.R0 then S.pc = 0x1c144 else S.pc = 0x1c160 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c15c] = 1

EsoDoom.AotBlocks[0x1c160] = function(S)
        -- 0x0001c160 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001c164 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001c168 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001c16c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001c170 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001c174 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001c178 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001c17c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c160] = 8

EsoDoom.AotBlocks[0x1c168] = function(S)
        -- 0x0001c168 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001c16c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001c170 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001c174 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001c178 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001c17c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c168] = 6

EsoDoom.AotBlocks[0x1c180] = function(S)
        -- 0x0001c180 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001c184 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001c188 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001c18c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001c190 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001c194 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001c198 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001c19c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001c1a0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c180] = 9

EsoDoom.AotBlocks[0x1c1a4] = function(S)
        -- 0x0001c1a4 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001c1a8 JAL
        S.pc = 0x1c168
        return
end
EsoDoom.AotBlockInsnCounts[0x1c1a4] = 2

EsoDoom.AotBlocks[0x1c1ac] = function(S)
        -- 0x0001c1ac ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0001c1b0 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0001c1b4 LW
        S.R19 = S.mem[(S.R3 + (-612))] or 0
        -- 0x0001c1b8 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0001c1bc SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0001c1c0 ADDI
        S.R8 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001c1c4 BGE
        do local a = S.R8; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1c23c else S.pc = 0x1c1c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c1ac] = 7

EsoDoom.AotBlocks[0x1c1c8] = function(S)
        -- 0x0001c1c8 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0001c1cc LW
        S.R9 = S.mem[(S.R3 + (-616))] or 0
        -- 0x0001c1d0 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0001c1d4 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001c1d8 ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x0001c1dc JAL
        S.pc = 0x1c1e8
        return
end
EsoDoom.AotBlockInsnCounts[0x1c1c8] = 6

EsoDoom.AotBlocks[0x1c1e0] = function(S)
        -- 0x0001c1e0 ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x0001c1e4 BEQ
        if S.R19 == S.R8 then S.pc = 0x1c21c else S.pc = 0x1c1e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c1e0] = 2

EsoDoom.AotBlocks[0x1c1e8] = function(S)
        -- 0x0001c1e8 LW
        S.R11 = S.mem[(S.R9 + (0))] or 0
        -- 0x0001c1ec ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001c1f0 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0001c1f4 JAL
        S.R1 = 0x1c1f8
        S.pc = 0x53ff4
        return
end
EsoDoom.AotBlockInsnCounts[0x1c1e8] = 4

EsoDoom.AotBlocks[0x1c1f8] = function(S)
        -- 0x0001c1f8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x1c1e0 else S.pc = 0x1c1fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c1f8] = 1

EsoDoom.AotBlocks[0x1c1fc] = function(S)
        -- 0x0001c1fc LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001c200 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001c204 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001c208 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001c20c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001c210 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001c214 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001c218 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c1fc] = 8

EsoDoom.AotBlocks[0x1c208] = function(S)
        -- 0x0001c208 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001c20c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001c210 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001c214 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001c218 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c208] = 5

EsoDoom.AotBlocks[0x1c21c] = function(S)
        -- 0x0001c21c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001c220 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001c224 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001c228 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001c22c LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001c230 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001c234 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001c238 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c21c] = 8

EsoDoom.AotBlocks[0x1c23c] = function(S)
        -- 0x0001c23c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001c240 JAL
        S.pc = 0x1c208
        return
end
EsoDoom.AotBlockInsnCounts[0x1c23c] = 2

EsoDoom.AotBlocks[0x1c244] = function(S)
        -- 0x0001c244 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0001c248 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0001c24c LW
        S.R19 = S.mem[(S.R3 + (-612))] or 0
        -- 0x0001c250 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0001c254 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0001c258 ADDI
        S.R8 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001c25c BGE
        do local a = S.R8; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1c2d8 else S.pc = 0x1c260 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c244] = 7

EsoDoom.AotBlocks[0x1c260] = function(S)
        -- 0x0001c260 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0001c264 LW
        S.R9 = S.mem[(S.R3 + (-616))] or 0
        -- 0x0001c268 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0001c26c ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001c270 ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x0001c274 JAL
        S.pc = 0x1c284
        return
end
EsoDoom.AotBlockInsnCounts[0x1c260] = 6

EsoDoom.AotBlocks[0x1c278] = function(S)
        -- 0x0001c278 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0001c27c ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x0001c280 BEQ
        if S.R19 == S.R8 then S.pc = 0x1c2b4 else S.pc = 0x1c284 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c278] = 3

EsoDoom.AotBlocks[0x1c284] = function(S)
        -- 0x0001c284 LW
        S.R11 = S.mem[(S.R9 + (0))] or 0
        -- 0x0001c288 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001c28c JAL
        S.R1 = 0x1c290
        S.pc = 0x53ff4
        return
end
EsoDoom.AotBlockInsnCounts[0x1c284] = 3

EsoDoom.AotBlocks[0x1c290] = function(S)
        -- 0x0001c290 BNE
        if S.R10 ~= S.R0 then S.pc = 0x1c278 else S.pc = 0x1c294 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c290] = 1

EsoDoom.AotBlocks[0x1c294] = function(S)
        -- 0x0001c294 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001c298 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001c29c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001c2a0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001c2a4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001c2a8 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001c2ac ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001c2b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c294] = 8

EsoDoom.AotBlocks[0x1c29c] = function(S)
        -- 0x0001c29c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001c2a0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001c2a4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001c2a8 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001c2ac ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001c2b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c29c] = 6

EsoDoom.AotBlocks[0x1c2b4] = function(S)
        -- 0x0001c2b4 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001c2b8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001c2bc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001c2c0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001c2c4 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001c2c8 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001c2cc LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001c2d0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001c2d4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c2b4] = 9

EsoDoom.AotBlocks[0x1c2c0] = function(S)
        -- 0x0001c2c0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001c2c4 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001c2c8 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001c2cc LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001c2d0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001c2d4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c2c0] = 6

EsoDoom.AotBlocks[0x1c2d8] = function(S)
        -- 0x0001c2d8 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001c2dc JAL
        S.pc = 0x1c29c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c2d8] = 2

EsoDoom.AotBlocks[0x1c2e0] = function(S)
        -- 0x0001c2e0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c2e0] = 1

EsoDoom.AotBlocks[0x1c2e4] = function(S)
        -- 0x0001c2e4 LUI
        S.R15 = 0x80000000
        -- 0x0001c2e8 ADDI
        S.R14 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001c2ec SW
        S.mem[(S.R10 + (12))] = S.R15
        -- 0x0001c2f0 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x0001c2f4 SW
        S.mem[(S.R10 + (8))] = S.R14
        -- 0x0001c2f8 SW
        S.mem[(S.R10 + (4))] = S.R14
        -- 0x0001c2fc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c2e4] = 7

EsoDoom.AotBlocks[0x1c300] = function(S)
        -- 0x0001c300 LW
        S.R15 = S.mem[(S.R10 + (8))] or 0
        -- 0x0001c304 BGE
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1c31c else S.pc = 0x1c308 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c300] = 2

EsoDoom.AotBlocks[0x1c308] = function(S)
        -- 0x0001c308 SW
        S.mem[(S.R10 + (8))] = S.R11
        -- 0x0001c30c LW
        S.R15 = S.mem[(S.R10 + (4))] or 0
        -- 0x0001c310 BGE
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1c330 else S.pc = 0x1c314 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c308] = 3

EsoDoom.AotBlocks[0x1c30c] = function(S)
        -- 0x0001c30c LW
        S.R15 = S.mem[(S.R10 + (4))] or 0
        -- 0x0001c310 BGE
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1c330 else S.pc = 0x1c314 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c30c] = 2

EsoDoom.AotBlocks[0x1c314] = function(S)
        -- 0x0001c314 SW
        S.mem[(S.R10 + (4))] = S.R12
        -- 0x0001c318 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c314] = 2

EsoDoom.AotBlocks[0x1c31c] = function(S)
        -- 0x0001c31c LW
        S.R15 = S.mem[(S.R10 + (12))] or 0
        -- 0x0001c320 BGE
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1c30c else S.pc = 0x1c324 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c31c] = 2

EsoDoom.AotBlocks[0x1c324] = function(S)
        -- 0x0001c324 LW
        S.R15 = S.mem[(S.R10 + (4))] or 0
        -- 0x0001c328 SW
        S.mem[(S.R10 + (12))] = S.R11
        -- 0x0001c32c BLT
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1c314 else S.pc = 0x1c330 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c324] = 3

EsoDoom.AotBlocks[0x1c330] = function(S)
        -- 0x0001c330 LW
        S.R15 = S.mem[(S.R10 + (0))] or 0
        -- 0x0001c334 BGE
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1c33c else S.pc = 0x1c338 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c330] = 2

EsoDoom.AotBlocks[0x1c338] = function(S)
        -- 0x0001c338 SW
        S.mem[(S.R10 + (0))] = S.R12
        -- 0x0001c33c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c338] = 2

EsoDoom.AotBlocks[0x1c33c] = function(S)
        -- 0x0001c33c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c33c] = 1

EsoDoom.AotBlocks[0x1c340] = function(S)
        -- 0x0001c340 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0001c344 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0001c348 LW
        S.R18 = S.mem[(S.R10 + (32))] or 0
        -- 0x0001c34c SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0001c350 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0001c354 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0001c358 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001c35c ADDI
        S.R19 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0001c360 BGE
        do local a = S.R0; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1c370 else S.pc = 0x1c364 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c340] = 9

EsoDoom.AotBlocks[0x1c364] = function(S)
        -- 0x0001c364 JAL
        S.R1 = 0x1c368
        S.pc = 0x54acc
        return
end
EsoDoom.AotBlockInsnCounts[0x1c364] = 1

EsoDoom.AotBlocks[0x1c368] = function(S)
        -- 0x0001c368 LW
        S.R15 = S.mem[(S.R8 + (28))] or 0
        -- 0x0001c36c BLTU
        if S.R10 < S.R15 then S.pc = 0x1c3b8 else S.pc = 0x1c370 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c368] = 2

EsoDoom.AotBlocks[0x1c370] = function(S)
        -- 0x0001c370 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0001c374 LW
        S.R9 = S.mem[(S.R8 + (36))] or 0
        -- 0x0001c378 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001c37c JAL
        S.R1 = 0x1c380
        S.pc = 0x54acc
        return
end
EsoDoom.AotBlockInsnCounts[0x1c370] = 4

EsoDoom.AotBlocks[0x1c380] = function(S)
        -- 0x0001c380 BGEU
        if S.R9 >= S.R10 then S.pc = 0x1c3d4 else S.pc = 0x1c384 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c380] = 1

EsoDoom.AotBlocks[0x1c384] = function(S)
        -- 0x0001c384 ADD
        S.R15 = BitAnd((S.R8 + S.R9), 0xFFFFFFFF)
        -- 0x0001c388 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001c38c BEQ
        if S.R15 == S.R19 then S.pc = 0x1c42c else S.pc = 0x1c390 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c384] = 3

EsoDoom.AotBlocks[0x1c390] = function(S)
        -- 0x0001c390 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001c394 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001c398 SW
        S.mem[(S.R8 + (40))] = S.R15
        -- 0x0001c39c SW
        S.mem[(S.R8 + (36))] = S.R9
        -- 0x0001c3a0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001c3a4 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0001c3a8 JAL
        S.R1 = 0x1c3ac
        S.pc = 0x54acc
        return
end
EsoDoom.AotBlockInsnCounts[0x1c390] = 7

EsoDoom.AotBlocks[0x1c394] = function(S)
        -- 0x0001c394 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001c398 SW
        S.mem[(S.R8 + (40))] = S.R15
        -- 0x0001c39c SW
        S.mem[(S.R8 + (36))] = S.R9
        -- 0x0001c3a0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001c3a4 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0001c3a8 JAL
        S.R1 = 0x1c3ac
        S.pc = 0x54acc
        return
end
EsoDoom.AotBlockInsnCounts[0x1c394] = 6

EsoDoom.AotBlocks[0x1c3ac] = function(S)
        -- 0x0001c3ac LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001c3b0 BGEU
        if S.R9 >= S.R10 then S.pc = 0x1c400 else S.pc = 0x1c3b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c3ac] = 2

EsoDoom.AotBlocks[0x1c3b4] = function(S)
        -- 0x0001c3b4 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0001c3b8 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001c3bc LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0001c3c0 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0001c3c4 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001c3c8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001c3cc ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0001c3d0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c3b4] = 8

EsoDoom.AotBlocks[0x1c3b8] = function(S)
        -- 0x0001c3b8 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001c3bc LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0001c3c0 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0001c3c4 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001c3c8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001c3cc ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0001c3d0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c3b8] = 7

EsoDoom.AotBlocks[0x1c3d4] = function(S)
        -- 0x0001c3d4 LW
        S.R15 = S.mem[(S.R8 + (40))] or 0
        -- 0x0001c3d8 BGE
        do local a = S.R15; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1c404 else S.pc = 0x1c3dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c3d4] = 2

EsoDoom.AotBlocks[0x1c3dc] = function(S)
        -- 0x0001c3dc ADD
        S.R14 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x0001c3e0 SB
        do local a = S.R14 + (44)
          local v = S.R19; local m = a % 4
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
        -- 0x0001c3e4 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001c3e8 SW
        S.mem[(S.R8 + (40))] = S.R15
        -- 0x0001c3ec ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001c3f0 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0001c3f4 JAL
        S.R1 = 0x1c3f8
        S.pc = 0x54acc
        return
end
EsoDoom.AotBlockInsnCounts[0x1c3dc] = 7

EsoDoom.AotBlocks[0x1c3f8] = function(S)
        -- 0x0001c3f8 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001c3fc BLTU
        if S.R9 < S.R10 then S.pc = 0x1c3b4 else S.pc = 0x1c400 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c3f8] = 2

EsoDoom.AotBlocks[0x1c400] = function(S)
        -- 0x0001c400 BLT
        do local a = S.R15; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1c3b4 else S.pc = 0x1c404 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c400] = 1

EsoDoom.AotBlocks[0x1c404] = function(S)
        -- 0x0001c404 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001c408 SW
        S.mem[(S.R8 + (40))] = S.R0
        -- 0x0001c40c SW
        S.mem[(S.R8 + (36))] = S.R0
        -- 0x0001c410 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0001c414 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0001c418 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0001c41c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001c420 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001c424 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0001c428 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c404] = 10

EsoDoom.AotBlocks[0x1c42c] = function(S)
        -- 0x0001c42c ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0001c430 JAL
        S.pc = 0x1c394
        return
end
EsoDoom.AotBlockInsnCounts[0x1c42c] = 2

EsoDoom.AotBlocks[0x1c434] = function(S)
        -- 0x0001c434 LW
        S.R12 = S.mem[(S.R10 + (32))] or 0
        -- 0x0001c438 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001c43c ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0001c440 ADDI
        S.R11 = BitAnd((S.R15 + (44)), 0xFFFFFFFF)
        -- 0x0001c444 JAL
        S.pc = 0x4baf8
        return
end
EsoDoom.AotBlockInsnCounts[0x1c434] = 5

EsoDoom.AotBlocks[0x1c448] = function(S)
        -- 0x0001c448 SW
        S.mem[(S.R3 + (-604))] = S.R10
        -- 0x0001c44c SW
        S.mem[(S.R3 + (-608))] = S.R11
        -- 0x0001c450 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c448] = 3

EsoDoom.AotBlocks[0x1c454] = function(S)
        -- 0x0001c454 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c454] = 1

EsoDoom.AotBlocks[0x1c458] = function(S)
        -- 0x0001c458 LUI
        S.R10 = 0x68000
        -- 0x0001c45c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001c460 ADDI
        S.R10 = BitAnd((S.R10 + (304)), 0xFFFFFFFF)
        -- 0x0001c464 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001c468 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001c46c JAL
        S.R1 = 0x1c470
        S.pc = 0x1c10c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c458] = 6

EsoDoom.AotBlocks[0x1c470] = function(S)
        -- 0x0001c470 BEQ
        if S.R10 == S.R0 then S.pc = 0x1c4f4 else S.pc = 0x1c474 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c470] = 1

EsoDoom.AotBlocks[0x1c474] = function(S)
        -- 0x0001c474 LW
        S.R15 = S.mem[(S.R3 + (-616))] or 0
        -- 0x0001c478 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0001c47c ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0001c480 LW
        S.R11 = S.mem[(S.R15 + (4))] or 0
        -- 0x0001c484 LUI
        S.R10 = 0x68000
        -- 0x0001c488 LUI
        S.R15 = 0x48f000
        -- 0x0001c48c ADDI
        S.R15 = BitAnd((S.R15 + (412)), 0xFFFFFFFF)
        -- 0x0001c490 ADDI
        S.R10 = BitAnd((S.R10 + (312)), 0xFFFFFFFF)
        -- 0x0001c494 SW
        S.mem[(S.R15 + (8))] = S.R11
        -- 0x0001c498 JAL
        S.R1 = 0x1c49c
        S.pc = 0x52ff0
        return
end
EsoDoom.AotBlockInsnCounts[0x1c474] = 10

EsoDoom.AotBlocks[0x1c49c] = function(S)
        -- 0x0001c49c LUI
        S.R15 = 0x48f000
        -- 0x0001c4a0 ADDI
        S.R15 = BitAnd((S.R15 + (412)), 0xFFFFFFFF)
        -- 0x0001c4a4 LW
        S.R11 = S.mem[(S.R15 + (8))] or 0
        -- 0x0001c4a8 LUI
        S.R10 = 0x68000
        -- 0x0001c4ac ADDI
        S.R10 = BitAnd((S.R10 + (332)), 0xFFFFFFFF)
        -- 0x0001c4b0 JAL
        S.R1 = 0x1c4b4
        S.pc = 0x52ff0
        return
end
EsoDoom.AotBlockInsnCounts[0x1c49c] = 6

EsoDoom.AotBlocks[0x1c4a8] = function(S)
        -- 0x0001c4a8 LUI
        S.R10 = 0x68000
        -- 0x0001c4ac ADDI
        S.R10 = BitAnd((S.R10 + (332)), 0xFFFFFFFF)
        -- 0x0001c4b0 JAL
        S.R1 = 0x1c4b4
        S.pc = 0x52ff0
        return
end
EsoDoom.AotBlockInsnCounts[0x1c4a8] = 3

EsoDoom.AotBlocks[0x1c4b4] = function(S)
        -- 0x0001c4b4 LUI
        S.R10 = 0x68000
        -- 0x0001c4b8 ADDI
        S.R10 = BitAnd((S.R10 + (356)), 0xFFFFFFFF)
        -- 0x0001c4bc ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001c4c0 JAL
        S.R1 = 0x1c4c4
        S.pc = 0x1c10c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c4b4] = 4

EsoDoom.AotBlocks[0x1c4c4] = function(S)
        -- 0x0001c4c4 BEQ
        if S.R10 == S.R0 then S.pc = 0x1c518 else S.pc = 0x1c4c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c4c4] = 1

EsoDoom.AotBlocks[0x1c4c8] = function(S)
        -- 0x0001c4c8 LW
        S.R15 = S.mem[(S.R3 + (-616))] or 0
        -- 0x0001c4cc SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0001c4d0 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001c4d4 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0001c4d8 LW
        S.R11 = S.mem[(S.R15 + (4))] or 0
        -- 0x0001c4dc LUI
        S.R15 = 0x48e000
        -- 0x0001c4e0 LUI
        S.R10 = 0x68000
        -- 0x0001c4e4 SW
        S.mem[(S.R15 + (1648))] = S.R11
        -- 0x0001c4e8 ADDI
        S.R10 = BitAnd((S.R10 + (372)), 0xFFFFFFFF)
        -- 0x0001c4ec ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001c4f0 JAL
        S.pc = 0x52ff0
        return
end
EsoDoom.AotBlockInsnCounts[0x1c4c8] = 11

EsoDoom.AotBlocks[0x1c4f4] = function(S)
        -- 0x0001c4f4 LW
        S.R11 = S.mem[(S.R3 + (-604))] or 0
        -- 0x0001c4f8 LUI
        S.R10 = 0x66000
        -- 0x0001c4fc ADDI
        S.R10 = BitAnd((S.R10 + (-1252)), 0xFFFFFFFF)
        -- 0x0001c500 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001c504 JAL
        S.R1 = 0x1c508
        S.pc = 0x1f3dc
        return
end
EsoDoom.AotBlockInsnCounts[0x1c4f4] = 5

EsoDoom.AotBlocks[0x1c508] = function(S)
        -- 0x0001c508 LUI
        S.R15 = 0x48f000
        -- 0x0001c50c ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001c510 SW
        S.mem[(S.R15 + (420))] = S.R10
        -- 0x0001c514 JAL
        S.pc = 0x1c4a8
        return
end
EsoDoom.AotBlockInsnCounts[0x1c508] = 4

EsoDoom.AotBlocks[0x1c518] = function(S)
        -- 0x0001c518 LW
        S.R11 = S.mem[(S.R3 + (-608))] or 0
        -- 0x0001c51c LUI
        S.R10 = 0x66000
        -- 0x0001c520 ADDI
        S.R10 = BitAnd((S.R10 + (-1252)), 0xFFFFFFFF)
        -- 0x0001c524 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001c528 JAL
        S.R1 = 0x1c52c
        S.pc = 0x1f3dc
        return
end
EsoDoom.AotBlockInsnCounts[0x1c518] = 5

EsoDoom.AotBlocks[0x1c52c] = function(S)
        -- 0x0001c52c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001c530 LUI
        S.R15 = 0x48e000
        -- 0x0001c534 SW
        S.mem[(S.R15 + (1648))] = S.R10
        -- 0x0001c538 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001c53c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c52c] = 5

EsoDoom.AotBlocks[0x1c540] = function(S)
        -- 0x0001c540 LUI
        S.R15 = 0x48f000
        -- 0x0001c544 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0001c548 ADDI
        S.R14 = BitAnd((S.R15 + (412)), 0xFFFFFFFF)
        -- 0x0001c54c SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x0001c550 LW
        S.R20 = S.mem[(S.R14 + (4))] or 0
        -- 0x0001c554 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0001c558 SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x0001c55c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0001c560 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0001c564 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0001c568 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0001c56c ADDI
        S.R21 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0001c570 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001c574 BGE
        do local a = S.R0; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1c5d4 else S.pc = 0x1c578 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c540] = 14

EsoDoom.AotBlocks[0x1c578] = function(S)
        -- 0x0001c578 LW
        S.R8 = S.mem[(S.R15 + (412))] or 0
        -- 0x0001c57c ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001c580 JAL
        S.pc = 0x1c590
        return
end
EsoDoom.AotBlockInsnCounts[0x1c578] = 3

EsoDoom.AotBlocks[0x1c584] = function(S)
        -- 0x0001c584 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0001c588 ADDI
        S.R8 = BitAnd((S.R8 + (24)), 0xFFFFFFFF)
        -- 0x0001c58c BEQ
        if S.R20 == S.R9 then S.pc = 0x1c5d4 else S.pc = 0x1c590 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c584] = 3

EsoDoom.AotBlocks[0x1c590] = function(S)
        -- 0x0001c590 LW
        S.R11 = S.mem[(S.R8 + (0))] or 0
        -- 0x0001c594 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001c598 ADDI
        S.R18 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001c59c JAL
        S.R1 = 0x1c5a0
        S.pc = 0x54b58
        return
end
EsoDoom.AotBlockInsnCounts[0x1c590] = 4

EsoDoom.AotBlocks[0x1c5a0] = function(S)
        -- 0x0001c5a0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x1c584 else S.pc = 0x1c5a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c5a0] = 1

EsoDoom.AotBlocks[0x1c5a4] = function(S)
        -- 0x0001c5a4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001c5a8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001c5ac ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001c5b0 SW
        S.mem[(S.R18 + (4))] = S.R21
        -- 0x0001c5b4 SW
        S.mem[(S.R18 + (20))] = S.R15
        -- 0x0001c5b8 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001c5bc LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001c5c0 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001c5c4 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001c5c8 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001c5cc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001c5d0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c5a4] = 12

EsoDoom.AotBlocks[0x1c5d4] = function(S)
        -- 0x0001c5d4 LUI
        S.R15 = 0x48e000
        -- 0x0001c5d8 ADDI
        S.R14 = BitAnd((S.R15 + (1640)), 0xFFFFFFFF)
        -- 0x0001c5dc LW
        S.R20 = S.mem[(S.R14 + (4))] or 0
        -- 0x0001c5e0 BGE
        do local a = S.R0; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1c614 else S.pc = 0x1c5e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c5d4] = 4

EsoDoom.AotBlocks[0x1c5e4] = function(S)
        -- 0x0001c5e4 LW
        S.R8 = S.mem[(S.R15 + (1640))] or 0
        -- 0x0001c5e8 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001c5ec JAL
        S.pc = 0x1c5fc
        return
end
EsoDoom.AotBlockInsnCounts[0x1c5e4] = 3

EsoDoom.AotBlocks[0x1c5f0] = function(S)
        -- 0x0001c5f0 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0001c5f4 ADDI
        S.R8 = BitAnd((S.R8 + (24)), 0xFFFFFFFF)
        -- 0x0001c5f8 BEQ
        if S.R20 == S.R9 then S.pc = 0x1c614 else S.pc = 0x1c5fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c5f0] = 3

EsoDoom.AotBlocks[0x1c5fc] = function(S)
        -- 0x0001c5fc LW
        S.R11 = S.mem[(S.R8 + (0))] or 0
        -- 0x0001c600 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001c604 ADDI
        S.R18 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001c608 JAL
        S.R1 = 0x1c60c
        S.pc = 0x54b58
        return
end
EsoDoom.AotBlockInsnCounts[0x1c5fc] = 4

EsoDoom.AotBlocks[0x1c60c] = function(S)
        -- 0x0001c60c BNE
        if S.R10 ~= S.R0 then S.pc = 0x1c5f0 else S.pc = 0x1c610 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c60c] = 1

EsoDoom.AotBlocks[0x1c610] = function(S)
        -- 0x0001c610 JAL
        S.pc = 0x1c5a4
        return
end
EsoDoom.AotBlockInsnCounts[0x1c610] = 1

EsoDoom.AotBlocks[0x1c614] = function(S)
        -- 0x0001c614 LUI
        S.R10 = 0x68000
        -- 0x0001c618 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001c61c ADDI
        S.R10 = BitAnd((S.R10 + (264)), 0xFFFFFFFF)
        -- 0x0001c620 JAL
        S.R1 = 0x1c624
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x1c614] = 4

EsoDoom.AotBlocks[0x1c624] = function(S)
        -- 0x0001c624 SW
        S.mem[(S.R0 + (4))] = S.R21
        -- 0x0001c628 EBREAK
        S.bootState.is_running = 0
        S.pc = 0x1c62c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c624] = 2

EsoDoom.AotBlocks[0x1c62c] = function(S)
        -- 0x0001c62c LUI
        S.R10 = 0x69000
        -- 0x0001c630 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001c634 ADDI
        S.R11 = BitAnd((S.R3 + (-1416)), 0xFFFFFFFF)
        -- 0x0001c638 ADDI
        S.R10 = BitAnd((S.R10 + (-1636)), 0xFFFFFFFF)
        -- 0x0001c63c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001c640 JAL
        S.R1 = 0x1c644
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c62c] = 6

EsoDoom.AotBlocks[0x1c644] = function(S)
        -- 0x0001c644 LUI
        S.R10 = 0x69000
        -- 0x0001c648 ADDI
        S.R11 = BitAnd((S.R3 + (-1420)), 0xFFFFFFFF)
        -- 0x0001c64c ADDI
        S.R10 = BitAnd((S.R10 + (-1624)), 0xFFFFFFFF)
        -- 0x0001c650 JAL
        S.R1 = 0x1c654
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c644] = 4

EsoDoom.AotBlocks[0x1c648] = function(S)
        -- 0x0001c648 ADDI
        S.R11 = BitAnd((S.R3 + (-1420)), 0xFFFFFFFF)
        -- 0x0001c64c ADDI
        S.R10 = BitAnd((S.R10 + (-1624)), 0xFFFFFFFF)
        -- 0x0001c650 JAL
        S.R1 = 0x1c654
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c648] = 3

EsoDoom.AotBlocks[0x1c654] = function(S)
        -- 0x0001c654 LUI
        S.R10 = 0x69000
        -- 0x0001c658 ADDI
        S.R11 = BitAnd((S.R3 + (-1424)), 0xFFFFFFFF)
        -- 0x0001c65c ADDI
        S.R10 = BitAnd((S.R10 + (-1612)), 0xFFFFFFFF)
        -- 0x0001c660 JAL
        S.R1 = 0x1c664
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c654] = 4

EsoDoom.AotBlocks[0x1c664] = function(S)
        -- 0x0001c664 LUI
        S.R10 = 0x69000
        -- 0x0001c668 ADDI
        S.R11 = BitAnd((S.R3 + (-1428)), 0xFFFFFFFF)
        -- 0x0001c66c ADDI
        S.R10 = BitAnd((S.R10 + (-1604)), 0xFFFFFFFF)
        -- 0x0001c670 JAL
        S.R1 = 0x1c674
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c664] = 4

EsoDoom.AotBlocks[0x1c674] = function(S)
        -- 0x0001c674 LUI
        S.R10 = 0x69000
        -- 0x0001c678 ADDI
        S.R11 = BitAnd((S.R3 + (-1432)), 0xFFFFFFFF)
        -- 0x0001c67c ADDI
        S.R10 = BitAnd((S.R10 + (-1592)), 0xFFFFFFFF)
        -- 0x0001c680 JAL
        S.R1 = 0x1c684
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c674] = 4

EsoDoom.AotBlocks[0x1c684] = function(S)
        -- 0x0001c684 LUI
        S.R10 = 0x69000
        -- 0x0001c688 ADDI
        S.R11 = BitAnd((S.R3 + (-1436)), 0xFFFFFFFF)
        -- 0x0001c68c ADDI
        S.R10 = BitAnd((S.R10 + (-1576)), 0xFFFFFFFF)
        -- 0x0001c690 JAL
        S.R1 = 0x1c694
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c684] = 4

EsoDoom.AotBlocks[0x1c694] = function(S)
        -- 0x0001c694 LUI
        S.R10 = 0x69000
        -- 0x0001c698 ADDI
        S.R11 = BitAnd((S.R3 + (-1440)), 0xFFFFFFFF)
        -- 0x0001c69c ADDI
        S.R10 = BitAnd((S.R10 + (-1248)), 0xFFFFFFFF)
        -- 0x0001c6a0 JAL
        S.R1 = 0x1c6a4
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c694] = 4

EsoDoom.AotBlocks[0x1c6a4] = function(S)
        -- 0x0001c6a4 LUI
        S.R10 = 0x69000
        -- 0x0001c6a8 ADDI
        S.R11 = BitAnd((S.R3 + (-1444)), 0xFFFFFFFF)
        -- 0x0001c6ac ADDI
        S.R10 = BitAnd((S.R10 + (-1236)), 0xFFFFFFFF)
        -- 0x0001c6b0 JAL
        S.R1 = 0x1c6b4
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c6a4] = 4

EsoDoom.AotBlocks[0x1c6b4] = function(S)
        -- 0x0001c6b4 LUI
        S.R10 = 0x69000
        -- 0x0001c6b8 ADDI
        S.R11 = BitAnd((S.R3 + (-1448)), 0xFFFFFFFF)
        -- 0x0001c6bc ADDI
        S.R10 = BitAnd((S.R10 + (-1228)), 0xFFFFFFFF)
        -- 0x0001c6c0 JAL
        S.R1 = 0x1c6c4
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c6b4] = 4

EsoDoom.AotBlocks[0x1c6c4] = function(S)
        -- 0x0001c6c4 LUI
        S.R10 = 0x69000
        -- 0x0001c6c8 ADDI
        S.R11 = BitAnd((S.R3 + (-1452)), 0xFFFFFFFF)
        -- 0x0001c6cc ADDI
        S.R10 = BitAnd((S.R10 + (-1216)), 0xFFFFFFFF)
        -- 0x0001c6d0 JAL
        S.R1 = 0x1c6d4
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c6c4] = 4

EsoDoom.AotBlocks[0x1c6d4] = function(S)
        -- 0x0001c6d4 LUI
        S.R10 = 0x69000
        -- 0x0001c6d8 ADDI
        S.R11 = BitAnd((S.R3 + (-584)), 0xFFFFFFFF)
        -- 0x0001c6dc ADDI
        S.R10 = BitAnd((S.R10 + (-1192)), 0xFFFFFFFF)
        -- 0x0001c6e0 JAL
        S.R1 = 0x1c6e4
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c6d4] = 4

EsoDoom.AotBlocks[0x1c6e4] = function(S)
        -- 0x0001c6e4 LUI
        S.R10 = 0x69000
        -- 0x0001c6e8 ADDI
        S.R11 = BitAnd((S.R3 + (-1456)), 0xFFFFFFFF)
        -- 0x0001c6ec ADDI
        S.R10 = BitAnd((S.R10 + (-1180)), 0xFFFFFFFF)
        -- 0x0001c6f0 JAL
        S.R1 = 0x1c6f4
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c6e4] = 4

EsoDoom.AotBlocks[0x1c6f4] = function(S)
        -- 0x0001c6f4 LUI
        S.R10 = 0x69000
        -- 0x0001c6f8 ADDI
        S.R11 = BitAnd((S.R3 + (-1460)), 0xFFFFFFFF)
        -- 0x0001c6fc ADDI
        S.R10 = BitAnd((S.R10 + (-1164)), 0xFFFFFFFF)
        -- 0x0001c700 JAL
        S.R1 = 0x1c704
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c6f4] = 4

EsoDoom.AotBlocks[0x1c704] = function(S)
        -- 0x0001c704 LUI
        S.R10 = 0x69000
        -- 0x0001c708 ADDI
        S.R11 = BitAnd((S.R3 + (-600)), 0xFFFFFFFF)
        -- 0x0001c70c ADDI
        S.R10 = BitAnd((S.R10 + (-1136)), 0xFFFFFFFF)
        -- 0x0001c710 JAL
        S.R1 = 0x1c714
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c704] = 4

EsoDoom.AotBlocks[0x1c714] = function(S)
        -- 0x0001c714 LUI
        S.R10 = 0x69000
        -- 0x0001c718 ADDI
        S.R11 = BitAnd((S.R3 + (-1676)), 0xFFFFFFFF)
        -- 0x0001c71c ADDI
        S.R10 = BitAnd((S.R10 + (-1124)), 0xFFFFFFFF)
        -- 0x0001c720 JAL
        S.R1 = 0x1c724
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c714] = 4

EsoDoom.AotBlocks[0x1c724] = function(S)
        -- 0x0001c724 LUI
        S.R10 = 0x69000
        -- 0x0001c728 ADDI
        S.R11 = BitAnd((S.R3 + (-1680)), 0xFFFFFFFF)
        -- 0x0001c72c ADDI
        S.R10 = BitAnd((S.R10 + (-1112)), 0xFFFFFFFF)
        -- 0x0001c730 JAL
        S.R1 = 0x1c734
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c724] = 4

EsoDoom.AotBlocks[0x1c734] = function(S)
        -- 0x0001c734 LUI
        S.R10 = 0x69000
        -- 0x0001c738 ADDI
        S.R11 = BitAnd((S.R3 + (-1684)), 0xFFFFFFFF)
        -- 0x0001c73c ADDI
        S.R10 = BitAnd((S.R10 + (-1100)), 0xFFFFFFFF)
        -- 0x0001c740 JAL
        S.R1 = 0x1c744
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c734] = 4

EsoDoom.AotBlocks[0x1c744] = function(S)
        -- 0x0001c744 LUI
        S.R10 = 0x68000
        -- 0x0001c748 ADDI
        S.R11 = BitAnd((S.R3 + (-1704)), 0xFFFFFFFF)
        -- 0x0001c74c ADDI
        S.R10 = BitAnd((S.R10 + (1084)), 0xFFFFFFFF)
        -- 0x0001c750 JAL
        S.R1 = 0x1c754
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c744] = 4

EsoDoom.AotBlocks[0x1c754] = function(S)
        -- 0x0001c754 LUI
        S.R10 = 0x68000
        -- 0x0001c758 ADDI
        S.R11 = BitAnd((S.R3 + (-1688)), 0xFFFFFFFF)
        -- 0x0001c75c ADDI
        S.R10 = BitAnd((S.R10 + (1048)), 0xFFFFFFFF)
        -- 0x0001c760 JAL
        S.R1 = 0x1c764
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c754] = 4

EsoDoom.AotBlocks[0x1c764] = function(S)
        -- 0x0001c764 LUI
        S.R10 = 0x68000
        -- 0x0001c768 ADDI
        S.R11 = BitAnd((S.R3 + (-1692)), 0xFFFFFFFF)
        -- 0x0001c76c ADDI
        S.R10 = BitAnd((S.R10 + (1064)), 0xFFFFFFFF)
        -- 0x0001c770 JAL
        S.R1 = 0x1c774
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c764] = 4

EsoDoom.AotBlocks[0x1c774] = function(S)
        -- 0x0001c774 LUI
        S.R10 = 0x68000
        -- 0x0001c778 ADDI
        S.R11 = BitAnd((S.R3 + (-1464)), 0xFFFFFFFF)
        -- 0x0001c77c ADDI
        S.R10 = BitAnd((S.R10 + (1136)), 0xFFFFFFFF)
        -- 0x0001c780 JAL
        S.R1 = 0x1c784
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c774] = 4

EsoDoom.AotBlocks[0x1c784] = function(S)
        -- 0x0001c784 LUI
        S.R10 = 0x68000
        -- 0x0001c788 ADDI
        S.R11 = BitAnd((S.R3 + (-1468)), 0xFFFFFFFF)
        -- 0x0001c78c ADDI
        S.R10 = BitAnd((S.R10 + (1156)), 0xFFFFFFFF)
        -- 0x0001c790 JAL
        S.R1 = 0x1c794
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c784] = 4

EsoDoom.AotBlocks[0x1c794] = function(S)
        -- 0x0001c794 LUI
        S.R10 = 0x68000
        -- 0x0001c798 ADDI
        S.R11 = BitAnd((S.R3 + (-1476)), 0xFFFFFFFF)
        -- 0x0001c79c ADDI
        S.R10 = BitAnd((S.R10 + (1176)), 0xFFFFFFFF)
        -- 0x0001c7a0 JAL
        S.R1 = 0x1c7a4
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c794] = 4

EsoDoom.AotBlocks[0x1c7a4] = function(S)
        -- 0x0001c7a4 LUI
        S.R10 = 0x68000
        -- 0x0001c7a8 ADDI
        S.R11 = BitAnd((S.R3 + (-1472)), 0xFFFFFFFF)
        -- 0x0001c7ac ADDI
        S.R10 = BitAnd((S.R10 + (1188)), 0xFFFFFFFF)
        -- 0x0001c7b0 JAL
        S.R1 = 0x1c7b4
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c7a4] = 4

EsoDoom.AotBlocks[0x1c7b4] = function(S)
        -- 0x0001c7b4 LUI
        S.R10 = 0x68000
        -- 0x0001c7b8 ADDI
        S.R11 = BitAnd((S.R3 + (-1708)), 0xFFFFFFFF)
        -- 0x0001c7bc ADDI
        S.R10 = BitAnd((S.R10 + (1244)), 0xFFFFFFFF)
        -- 0x0001c7c0 JAL
        S.R1 = 0x1c7c4
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c7b4] = 4

EsoDoom.AotBlocks[0x1c7c4] = function(S)
        -- 0x0001c7c4 LUI
        S.R10 = 0x68000
        -- 0x0001c7c8 ADDI
        S.R11 = BitAnd((S.R3 + (-1492)), 0xFFFFFFFF)
        -- 0x0001c7cc ADDI
        S.R10 = BitAnd((S.R10 + (1256)), 0xFFFFFFFF)
        -- 0x0001c7d0 JAL
        S.R1 = 0x1c7d4
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c7c4] = 4

EsoDoom.AotBlocks[0x1c7d4] = function(S)
        -- 0x0001c7d4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001c7d8 LUI
        S.R10 = 0x69000
        -- 0x0001c7dc ADDI
        S.R11 = BitAnd((S.R3 + (-1488)), 0xFFFFFFFF)
        -- 0x0001c7e0 ADDI
        S.R10 = BitAnd((S.R10 + (-1936)), 0xFFFFFFFF)
        -- 0x0001c7e4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001c7e8 JAL
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c7d4] = 6

EsoDoom.AotBlocks[0x1c7ec] = function(S)
        -- 0x0001c7ec LUI
        S.R10 = 0x68000
        -- 0x0001c7f0 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001c7f4 ADDI
        S.R11 = BitAnd((S.R3 + (-1508)), 0xFFFFFFFF)
        -- 0x0001c7f8 ADDI
        S.R10 = BitAnd((S.R10 + (1868)), 0xFFFFFFFF)
        -- 0x0001c7fc SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001c800 JAL
        S.R1 = 0x1c804
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c7ec] = 6

EsoDoom.AotBlocks[0x1c804] = function(S)
        -- 0x0001c804 LUI
        S.R10 = 0x68000
        -- 0x0001c808 ADDI
        S.R11 = BitAnd((S.R3 + (-1512)), 0xFFFFFFFF)
        -- 0x0001c80c ADDI
        S.R10 = BitAnd((S.R10 + (1880)), 0xFFFFFFFF)
        -- 0x0001c810 JAL
        S.R1 = 0x1c814
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c804] = 4

EsoDoom.AotBlocks[0x1c814] = function(S)
        -- 0x0001c814 LUI
        S.R10 = 0x68000
        -- 0x0001c818 ADDI
        S.R11 = BitAnd((S.R3 + (-1516)), 0xFFFFFFFF)
        -- 0x0001c81c ADDI
        S.R10 = BitAnd((S.R10 + (1892)), 0xFFFFFFFF)
        -- 0x0001c820 JAL
        S.R1 = 0x1c824
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c814] = 4

EsoDoom.AotBlocks[0x1c824] = function(S)
        -- 0x0001c824 LUI
        S.R10 = 0x68000
        -- 0x0001c828 ADDI
        S.R11 = BitAnd((S.R3 + (-1520)), 0xFFFFFFFF)
        -- 0x0001c82c ADDI
        S.R10 = BitAnd((S.R10 + (1904)), 0xFFFFFFFF)
        -- 0x0001c830 JAL
        S.R1 = 0x1c834
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c824] = 4

EsoDoom.AotBlocks[0x1c834] = function(S)
        -- 0x0001c834 LUI
        S.R10 = 0x68000
        -- 0x0001c838 ADDI
        S.R11 = BitAnd((S.R3 + (-1524)), 0xFFFFFFFF)
        -- 0x0001c83c ADDI
        S.R10 = BitAnd((S.R10 + (1916)), 0xFFFFFFFF)
        -- 0x0001c840 JAL
        S.R1 = 0x1c844
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c834] = 4

EsoDoom.AotBlocks[0x1c844] = function(S)
        -- 0x0001c844 LUI
        S.R10 = 0x68000
        -- 0x0001c848 ADDI
        S.R11 = BitAnd((S.R3 + (-1528)), 0xFFFFFFFF)
        -- 0x0001c84c ADDI
        S.R10 = BitAnd((S.R10 + (1928)), 0xFFFFFFFF)
        -- 0x0001c850 JAL
        S.R1 = 0x1c854
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c844] = 4

EsoDoom.AotBlocks[0x1c854] = function(S)
        -- 0x0001c854 LUI
        S.R10 = 0x68000
        -- 0x0001c858 ADDI
        S.R11 = BitAnd((S.R3 + (-1532)), 0xFFFFFFFF)
        -- 0x0001c85c ADDI
        S.R10 = BitAnd((S.R10 + (1940)), 0xFFFFFFFF)
        -- 0x0001c860 JAL
        S.R1 = 0x1c864
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c854] = 4

EsoDoom.AotBlocks[0x1c864] = function(S)
        -- 0x0001c864 LUI
        S.R10 = 0x68000
        -- 0x0001c868 ADDI
        S.R11 = BitAnd((S.R3 + (-1536)), 0xFFFFFFFF)
        -- 0x0001c86c ADDI
        S.R10 = BitAnd((S.R10 + (1952)), 0xFFFFFFFF)
        -- 0x0001c870 JAL
        S.R1 = 0x1c874
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c864] = 4

EsoDoom.AotBlocks[0x1c874] = function(S)
        -- 0x0001c874 LUI
        S.R10 = 0x68000
        -- 0x0001c878 ADDI
        S.R11 = BitAnd((S.R3 + (-588)), 0xFFFFFFFF)
        -- 0x0001c87c ADDI
        S.R10 = BitAnd((S.R10 + (1964)), 0xFFFFFFFF)
        -- 0x0001c880 JAL
        S.R1 = 0x1c884
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c874] = 4

EsoDoom.AotBlocks[0x1c884] = function(S)
        -- 0x0001c884 LUI
        S.R10 = 0x68000
        -- 0x0001c888 ADDI
        S.R11 = BitAnd((S.R3 + (-592)), 0xFFFFFFFF)
        -- 0x0001c88c ADDI
        S.R10 = BitAnd((S.R10 + (1980)), 0xFFFFFFFF)
        -- 0x0001c890 JAL
        S.R1 = 0x1c894
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c884] = 4

EsoDoom.AotBlocks[0x1c894] = function(S)
        -- 0x0001c894 LUI
        S.R10 = 0x68000
        -- 0x0001c898 ADDI
        S.R11 = BitAnd((S.R3 + (-1696)), 0xFFFFFFFF)
        -- 0x0001c89c ADDI
        S.R10 = BitAnd((S.R10 + (1104)), 0xFFFFFFFF)
        -- 0x0001c8a0 JAL
        S.R1 = 0x1c8a4
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c894] = 4

EsoDoom.AotBlocks[0x1c8a4] = function(S)
        -- 0x0001c8a4 LUI
        S.R10 = 0x68000
        -- 0x0001c8a8 ADDI
        S.R11 = BitAnd((S.R3 + (-1700)), 0xFFFFFFFF)
        -- 0x0001c8ac ADDI
        S.R10 = BitAnd((S.R10 + (1120)), 0xFFFFFFFF)
        -- 0x0001c8b0 JAL
        S.R1 = 0x1c8b4
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c8a4] = 4

EsoDoom.AotBlocks[0x1c8b4] = function(S)
        -- 0x0001c8b4 LUI
        S.R10 = 0x68000
        -- 0x0001c8b8 ADDI
        S.R11 = BitAnd((S.R3 + (-1480)), 0xFFFFFFFF)
        -- 0x0001c8bc ADDI
        S.R10 = BitAnd((S.R10 + (1204)), 0xFFFFFFFF)
        -- 0x0001c8c0 JAL
        S.R1 = 0x1c8c4
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c8b4] = 4

EsoDoom.AotBlocks[0x1c8c4] = function(S)
        -- 0x0001c8c4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001c8c8 LUI
        S.R10 = 0x68000
        -- 0x0001c8cc ADDI
        S.R11 = BitAnd((S.R3 + (-1484)), 0xFFFFFFFF)
        -- 0x0001c8d0 ADDI
        S.R10 = BitAnd((S.R10 + (1224)), 0xFFFFFFFF)
        -- 0x0001c8d4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001c8d8 JAL
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c8c4] = 6

EsoDoom.AotBlocks[0x1c8dc] = function(S)
        -- 0x0001c8dc LUI
        S.R10 = 0x68000
        -- 0x0001c8e0 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001c8e4 ADDI
        S.R11 = BitAnd((S.R3 + (-1540)), 0xFFFFFFFF)
        -- 0x0001c8e8 ADDI
        S.R10 = BitAnd((S.R10 + (1688)), 0xFFFFFFFF)
        -- 0x0001c8ec SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001c8f0 JAL
        S.R1 = 0x1c8f4
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c8dc] = 6

EsoDoom.AotBlocks[0x1c8f4] = function(S)
        -- 0x0001c8f4 LUI
        S.R10 = 0x68000
        -- 0x0001c8f8 ADDI
        S.R11 = BitAnd((S.R3 + (-1544)), 0xFFFFFFFF)
        -- 0x0001c8fc ADDI
        S.R10 = BitAnd((S.R10 + (1704)), 0xFFFFFFFF)
        -- 0x0001c900 JAL
        S.R1 = 0x1c904
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c8f4] = 4

EsoDoom.AotBlocks[0x1c904] = function(S)
        -- 0x0001c904 LUI
        S.R10 = 0x68000
        -- 0x0001c908 ADDI
        S.R11 = BitAnd((S.R3 + (-1548)), 0xFFFFFFFF)
        -- 0x0001c90c ADDI
        S.R10 = BitAnd((S.R10 + (1720)), 0xFFFFFFFF)
        -- 0x0001c910 JAL
        S.R1 = 0x1c914
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c904] = 4

EsoDoom.AotBlocks[0x1c914] = function(S)
        -- 0x0001c914 LUI
        S.R10 = 0x68000
        -- 0x0001c918 ADDI
        S.R11 = BitAnd((S.R3 + (-1552)), 0xFFFFFFFF)
        -- 0x0001c91c ADDI
        S.R10 = BitAnd((S.R10 + (1736)), 0xFFFFFFFF)
        -- 0x0001c920 JAL
        S.R1 = 0x1c924
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c914] = 4

EsoDoom.AotBlocks[0x1c924] = function(S)
        -- 0x0001c924 LUI
        S.R10 = 0x68000
        -- 0x0001c928 ADDI
        S.R11 = BitAnd((S.R3 + (-1556)), 0xFFFFFFFF)
        -- 0x0001c92c ADDI
        S.R10 = BitAnd((S.R10 + (1752)), 0xFFFFFFFF)
        -- 0x0001c930 JAL
        S.R1 = 0x1c934
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c924] = 4

EsoDoom.AotBlocks[0x1c934] = function(S)
        -- 0x0001c934 LUI
        S.R10 = 0x68000
        -- 0x0001c938 ADDI
        S.R11 = BitAnd((S.R3 + (-1560)), 0xFFFFFFFF)
        -- 0x0001c93c ADDI
        S.R10 = BitAnd((S.R10 + (1768)), 0xFFFFFFFF)
        -- 0x0001c940 JAL
        S.R1 = 0x1c944
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c934] = 4

EsoDoom.AotBlocks[0x1c944] = function(S)
        -- 0x0001c944 LUI
        S.R10 = 0x68000
        -- 0x0001c948 ADDI
        S.R11 = BitAnd((S.R3 + (-1564)), 0xFFFFFFFF)
        -- 0x0001c94c ADDI
        S.R10 = BitAnd((S.R10 + (1672)), 0xFFFFFFFF)
        -- 0x0001c950 JAL
        S.R1 = 0x1c954
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c944] = 4

EsoDoom.AotBlocks[0x1c954] = function(S)
        -- 0x0001c954 LUI
        S.R10 = 0x68000
        -- 0x0001c958 ADDI
        S.R11 = BitAnd((S.R3 + (-1568)), 0xFFFFFFFF)
        -- 0x0001c95c ADDI
        S.R10 = BitAnd((S.R10 + (1784)), 0xFFFFFFFF)
        -- 0x0001c960 JAL
        S.R1 = 0x1c964
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c954] = 4

EsoDoom.AotBlocks[0x1c964] = function(S)
        -- 0x0001c964 LUI
        S.R10 = 0x68000
        -- 0x0001c968 ADDI
        S.R11 = BitAnd((S.R3 + (-1572)), 0xFFFFFFFF)
        -- 0x0001c96c ADDI
        S.R10 = BitAnd((S.R10 + (1800)), 0xFFFFFFFF)
        -- 0x0001c970 JAL
        S.R1 = 0x1c974
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c964] = 4

EsoDoom.AotBlocks[0x1c974] = function(S)
        -- 0x0001c974 LUI
        S.R10 = 0x68000
        -- 0x0001c978 ADDI
        S.R11 = BitAnd((S.R3 + (-1576)), 0xFFFFFFFF)
        -- 0x0001c97c ADDI
        S.R10 = BitAnd((S.R10 + (1816)), 0xFFFFFFFF)
        -- 0x0001c980 JAL
        S.R1 = 0x1c984
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c974] = 4

EsoDoom.AotBlocks[0x1c984] = function(S)
        -- 0x0001c984 LUI
        S.R10 = 0x68000
        -- 0x0001c988 ADDI
        S.R11 = BitAnd((S.R3 + (-1580)), 0xFFFFFFFF)
        -- 0x0001c98c ADDI
        S.R10 = BitAnd((S.R10 + (1832)), 0xFFFFFFFF)
        -- 0x0001c990 JAL
        S.R1 = 0x1c994
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c984] = 4

EsoDoom.AotBlocks[0x1c994] = function(S)
        -- 0x0001c994 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001c998 LUI
        S.R10 = 0x68000
        -- 0x0001c99c ADDI
        S.R11 = BitAnd((S.R3 + (-1584)), 0xFFFFFFFF)
        -- 0x0001c9a0 ADDI
        S.R10 = BitAnd((S.R10 + (1848)), 0xFFFFFFFF)
        -- 0x0001c9a4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001c9a8 JAL
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c994] = 6

EsoDoom.AotBlocks[0x1c9ac] = function(S)
        -- 0x0001c9ac LUI
        S.R10 = 0x68000
        -- 0x0001c9b0 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001c9b4 ADDI
        S.R11 = BitAnd((S.R3 + (-1588)), 0xFFFFFFFF)
        -- 0x0001c9b8 ADDI
        S.R10 = BitAnd((S.R10 + (1268)), 0xFFFFFFFF)
        -- 0x0001c9bc SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001c9c0 JAL
        S.R1 = 0x1c9c4
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c9ac] = 6

EsoDoom.AotBlocks[0x1c9c4] = function(S)
        -- 0x0001c9c4 LUI
        S.R10 = 0x68000
        -- 0x0001c9c8 ADDI
        S.R11 = BitAnd((S.R3 + (-1592)), 0xFFFFFFFF)
        -- 0x0001c9cc ADDI
        S.R10 = BitAnd((S.R10 + (1288)), 0xFFFFFFFF)
        -- 0x0001c9d0 JAL
        S.R1 = 0x1c9d4
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c9c4] = 4

EsoDoom.AotBlocks[0x1c9d4] = function(S)
        -- 0x0001c9d4 LUI
        S.R10 = 0x68000
        -- 0x0001c9d8 ADDI
        S.R11 = BitAnd((S.R3 + (-1596)), 0xFFFFFFFF)
        -- 0x0001c9dc ADDI
        S.R10 = BitAnd((S.R10 + (1300)), 0xFFFFFFFF)
        -- 0x0001c9e0 JAL
        S.R1 = 0x1c9e4
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c9d4] = 4

EsoDoom.AotBlocks[0x1c9e4] = function(S)
        -- 0x0001c9e4 LUI
        S.R10 = 0x68000
        -- 0x0001c9e8 ADDI
        S.R11 = BitAnd((S.R3 + (-1600)), 0xFFFFFFFF)
        -- 0x0001c9ec ADDI
        S.R10 = BitAnd((S.R10 + (1316)), 0xFFFFFFFF)
        -- 0x0001c9f0 JAL
        S.R1 = 0x1c9f4
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c9e4] = 4

EsoDoom.AotBlocks[0x1c9f4] = function(S)
        -- 0x0001c9f4 LUI
        S.R10 = 0x68000
        -- 0x0001c9f8 ADDI
        S.R11 = BitAnd((S.R3 + (-1604)), 0xFFFFFFFF)
        -- 0x0001c9fc ADDI
        S.R10 = BitAnd((S.R10 + (1332)), 0xFFFFFFFF)
        -- 0x0001ca00 JAL
        S.R1 = 0x1ca04
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1c9f4] = 4

EsoDoom.AotBlocks[0x1ca04] = function(S)
        -- 0x0001ca04 LUI
        S.R10 = 0x68000
        -- 0x0001ca08 ADDI
        S.R11 = BitAnd((S.R3 + (-1608)), 0xFFFFFFFF)
        -- 0x0001ca0c ADDI
        S.R10 = BitAnd((S.R10 + (1348)), 0xFFFFFFFF)
        -- 0x0001ca10 JAL
        S.R1 = 0x1ca14
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1ca04] = 4

EsoDoom.AotBlocks[0x1ca14] = function(S)
        -- 0x0001ca14 LUI
        S.R10 = 0x68000
        -- 0x0001ca18 ADDI
        S.R11 = BitAnd((S.R3 + (-1612)), 0xFFFFFFFF)
        -- 0x0001ca1c ADDI
        S.R10 = BitAnd((S.R10 + (1364)), 0xFFFFFFFF)
        -- 0x0001ca20 JAL
        S.R1 = 0x1ca24
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1ca14] = 4

EsoDoom.AotBlocks[0x1ca24] = function(S)
        -- 0x0001ca24 LUI
        S.R10 = 0x68000
        -- 0x0001ca28 ADDI
        S.R11 = BitAnd((S.R3 + (-1616)), 0xFFFFFFFF)
        -- 0x0001ca2c ADDI
        S.R10 = BitAnd((S.R10 + (1384)), 0xFFFFFFFF)
        -- 0x0001ca30 JAL
        S.R1 = 0x1ca34
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1ca24] = 4

EsoDoom.AotBlocks[0x1ca34] = function(S)
        -- 0x0001ca34 LUI
        S.R10 = 0x68000
        -- 0x0001ca38 ADDI
        S.R11 = BitAnd((S.R3 + (-1620)), 0xFFFFFFFF)
        -- 0x0001ca3c ADDI
        S.R10 = BitAnd((S.R10 + (1404)), 0xFFFFFFFF)
        -- 0x0001ca40 JAL
        S.R1 = 0x1ca44
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1ca34] = 4

EsoDoom.AotBlocks[0x1ca44] = function(S)
        -- 0x0001ca44 LUI
        S.R10 = 0x68000
        -- 0x0001ca48 ADDI
        S.R11 = BitAnd((S.R3 + (-1624)), 0xFFFFFFFF)
        -- 0x0001ca4c ADDI
        S.R10 = BitAnd((S.R10 + (1420)), 0xFFFFFFFF)
        -- 0x0001ca50 JAL
        S.R1 = 0x1ca54
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1ca44] = 4

EsoDoom.AotBlocks[0x1ca54] = function(S)
        -- 0x0001ca54 LUI
        S.R10 = 0x68000
        -- 0x0001ca58 ADDI
        S.R11 = BitAnd((S.R3 + (-1628)), 0xFFFFFFFF)
        -- 0x0001ca5c ADDI
        S.R10 = BitAnd((S.R10 + (1436)), 0xFFFFFFFF)
        -- 0x0001ca60 JAL
        S.R1 = 0x1ca64
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1ca54] = 4

EsoDoom.AotBlocks[0x1ca64] = function(S)
        -- 0x0001ca64 LUI
        S.R10 = 0x68000
        -- 0x0001ca68 ADDI
        S.R11 = BitAnd((S.R3 + (-1632)), 0xFFFFFFFF)
        -- 0x0001ca6c ADDI
        S.R10 = BitAnd((S.R10 + (1452)), 0xFFFFFFFF)
        -- 0x0001ca70 JAL
        S.R1 = 0x1ca74
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1ca64] = 4

EsoDoom.AotBlocks[0x1ca74] = function(S)
        -- 0x0001ca74 LUI
        S.R10 = 0x68000
        -- 0x0001ca78 ADDI
        S.R11 = BitAnd((S.R3 + (-1636)), 0xFFFFFFFF)
        -- 0x0001ca7c ADDI
        S.R10 = BitAnd((S.R10 + (1468)), 0xFFFFFFFF)
        -- 0x0001ca80 JAL
        S.R1 = 0x1ca84
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1ca74] = 4

EsoDoom.AotBlocks[0x1ca84] = function(S)
        -- 0x0001ca84 LUI
        S.R10 = 0x68000
        -- 0x0001ca88 ADDI
        S.R11 = BitAnd((S.R3 + (-1640)), 0xFFFFFFFF)
        -- 0x0001ca8c ADDI
        S.R10 = BitAnd((S.R10 + (1484)), 0xFFFFFFFF)
        -- 0x0001ca90 JAL
        S.R1 = 0x1ca94
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1ca84] = 4

EsoDoom.AotBlocks[0x1ca94] = function(S)
        -- 0x0001ca94 LUI
        S.R10 = 0x68000
        -- 0x0001ca98 ADDI
        S.R11 = BitAnd((S.R3 + (-1644)), 0xFFFFFFFF)
        -- 0x0001ca9c ADDI
        S.R10 = BitAnd((S.R10 + (1500)), 0xFFFFFFFF)
        -- 0x0001caa0 JAL
        S.R1 = 0x1caa4
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1ca94] = 4

EsoDoom.AotBlocks[0x1caa4] = function(S)
        -- 0x0001caa4 LUI
        S.R10 = 0x68000
        -- 0x0001caa8 ADDI
        S.R11 = BitAnd((S.R3 + (-1648)), 0xFFFFFFFF)
        -- 0x0001caac ADDI
        S.R10 = BitAnd((S.R10 + (1516)), 0xFFFFFFFF)
        -- 0x0001cab0 JAL
        S.R1 = 0x1cab4
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1caa4] = 4

EsoDoom.AotBlocks[0x1cab4] = function(S)
        -- 0x0001cab4 LUI
        S.R10 = 0x68000
        -- 0x0001cab8 ADDI
        S.R11 = BitAnd((S.R3 + (-1652)), 0xFFFFFFFF)
        -- 0x0001cabc ADDI
        S.R10 = BitAnd((S.R10 + (1536)), 0xFFFFFFFF)
        -- 0x0001cac0 JAL
        S.R1 = 0x1cac4
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1cab4] = 4

EsoDoom.AotBlocks[0x1cac4] = function(S)
        -- 0x0001cac4 LUI
        S.R10 = 0x68000
        -- 0x0001cac8 ADDI
        S.R11 = BitAnd((S.R3 + (-1656)), 0xFFFFFFFF)
        -- 0x0001cacc ADDI
        S.R10 = BitAnd((S.R10 + (1556)), 0xFFFFFFFF)
        -- 0x0001cad0 JAL
        S.R1 = 0x1cad4
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1cac4] = 4

EsoDoom.AotBlocks[0x1cad4] = function(S)
        -- 0x0001cad4 LUI
        S.R10 = 0x68000
        -- 0x0001cad8 ADDI
        S.R11 = BitAnd((S.R3 + (-1660)), 0xFFFFFFFF)
        -- 0x0001cadc ADDI
        S.R10 = BitAnd((S.R10 + (1572)), 0xFFFFFFFF)
        -- 0x0001cae0 JAL
        S.R1 = 0x1cae4
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1cad4] = 4

EsoDoom.AotBlocks[0x1cae4] = function(S)
        -- 0x0001cae4 LUI
        S.R10 = 0x68000
        -- 0x0001cae8 ADDI
        S.R11 = BitAnd((S.R3 + (-1664)), 0xFFFFFFFF)
        -- 0x0001caec ADDI
        S.R10 = BitAnd((S.R10 + (1588)), 0xFFFFFFFF)
        -- 0x0001caf0 JAL
        S.R1 = 0x1caf4
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1cae4] = 4

EsoDoom.AotBlocks[0x1caf4] = function(S)
        -- 0x0001caf4 LUI
        S.R10 = 0x68000
        -- 0x0001caf8 ADDI
        S.R11 = BitAnd((S.R3 + (-1668)), 0xFFFFFFFF)
        -- 0x0001cafc ADDI
        S.R10 = BitAnd((S.R10 + (1612)), 0xFFFFFFFF)
        -- 0x0001cb00 JAL
        S.R1 = 0x1cb04
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1caf4] = 4

EsoDoom.AotBlocks[0x1cb04] = function(S)
        -- 0x0001cb04 LUI
        S.R10 = 0x68000
        -- 0x0001cb08 ADDI
        S.R11 = BitAnd((S.R3 + (-1672)), 0xFFFFFFFF)
        -- 0x0001cb0c ADDI
        S.R10 = BitAnd((S.R10 + (1632)), 0xFFFFFFFF)
        -- 0x0001cb10 JAL
        S.R1 = 0x1cb14
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1cb04] = 4

EsoDoom.AotBlocks[0x1cb14] = function(S)
        -- 0x0001cb14 LUI
        S.R10 = 0x68000
        -- 0x0001cb18 ADDI
        S.R11 = BitAnd((S.R3 + (-596)), 0xFFFFFFFF)
        -- 0x0001cb1c ADDI
        S.R10 = BitAnd((S.R10 + (1652)), 0xFFFFFFFF)
        -- 0x0001cb20 JAL
        S.R1 = 0x1cb24
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1cb14] = 4

EsoDoom.AotBlocks[0x1cb24] = function(S)
        -- 0x0001cb24 LUI
        S.R10 = 0x69000
        -- 0x0001cb28 ADDI
        S.R11 = BitAnd((S.R3 + (-1496)), 0xFFFFFFFF)
        -- 0x0001cb2c ADDI
        S.R10 = BitAnd((S.R10 + (-1916)), 0xFFFFFFFF)
        -- 0x0001cb30 JAL
        S.R1 = 0x1cb34
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1cb24] = 4

EsoDoom.AotBlocks[0x1cb34] = function(S)
        -- 0x0001cb34 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001cb38 LUI
        S.R10 = 0x68000
        -- 0x0001cb3c ADDI
        S.R11 = BitAnd((S.R3 + (-1500)), 0xFFFFFFFF)
        -- 0x0001cb40 ADDI
        S.R10 = BitAnd((S.R10 + (1604)), 0xFFFFFFFF)
        -- 0x0001cb44 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001cb48 JAL
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1cb34] = 6

EsoDoom.AotBlocks[0x1cb4c] = function(S)
        -- 0x0001cb4c ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x0001cb50 LUI
        S.R15 = 0x69000
        -- 0x0001cb54 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x0001cb58 ADDI
        S.R11 = BitAnd((S.R3 + (-1504)), 0xFFFFFFFF)
        -- 0x0001cb5c ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001cb60 ADDI
        S.R10 = BitAnd((S.R15 + (-1900)), 0xFFFFFFFF)
        -- 0x0001cb64 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x0001cb68 JAL
        S.R1 = 0x1cb6c
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1cb4c] = 8

EsoDoom.AotBlocks[0x1cb6c] = function(S)
        -- 0x0001cb6c BEQ
        if S.R19 == S.R0 then S.pc = 0x1cbc8 else S.pc = 0x1cb70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cb6c] = 1

EsoDoom.AotBlocks[0x1cb70] = function(S)
        -- 0x0001cb70 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x0001cb74 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x0001cb78 LUI
        S.R9 = 0x499000
        -- 0x0001cb7c LUI
        S.R18 = 0x69000
        -- 0x0001cb80 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x0001cb84 ADDI
        S.R9 = BitAnd((S.R9 + (-1468)), 0xFFFFFFFF)
        -- 0x0001cb88 ADDI
        S.R18 = BitAnd((S.R18 + (-800)), 0xFFFFFFFF)
        -- 0x0001cb8c ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001cb90 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0001cb94 ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001cb98 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001cb9c ADDI
        S.R11 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0001cba0 ADDI
        S.R10 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x0001cba4 JAL
        S.R1 = 0x1cba8
        S.pc = 0x1f584
        return
end
EsoDoom.AotBlockInsnCounts[0x1cb70] = 14

EsoDoom.AotBlocks[0x1cb90] = function(S)
        -- 0x0001cb90 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0001cb94 ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001cb98 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001cb9c ADDI
        S.R11 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0001cba0 ADDI
        S.R10 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x0001cba4 JAL
        S.R1 = 0x1cba8
        S.pc = 0x1f584
        return
end
EsoDoom.AotBlockInsnCounts[0x1cb90] = 6

EsoDoom.AotBlocks[0x1cba8] = function(S)
        -- 0x0001cba8 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001cbac ADDI
        S.R10 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x0001cbb0 JAL
        S.R1 = 0x1cbb4
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1cba8] = 3

EsoDoom.AotBlocks[0x1cbb4] = function(S)
        -- 0x0001cbb4 ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x0001cbb8 BNE
        if S.R8 ~= S.R19 then S.pc = 0x1cb90 else S.pc = 0x1cbbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cbb4] = 2

EsoDoom.AotBlocks[0x1cbbc] = function(S)
        -- 0x0001cbbc LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0001cbc0 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x0001cbc4 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x0001cbc8 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0001cbcc LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001cbd0 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0001cbd4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cbbc] = 7

EsoDoom.AotBlocks[0x1cbc8] = function(S)
        -- 0x0001cbc8 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0001cbcc LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001cbd0 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0001cbd4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cbc8] = 4

EsoDoom.AotBlocks[0x1cbd8] = function(S)
        -- 0x0001cbd8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cbd8] = 1

EsoDoom.AotBlocks[0x1cbdc] = function(S)
        -- 0x0001cbdc MUL
        do local a = S.R10; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001cbe0 MULH
        do local a = S.R10; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R10 = math.floor(p / 0x100000000) end
        -- 0x0001cbe4 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0001cbe8 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x0001cbec ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0001cbf0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cbdc] = 6

EsoDoom.AotBlocks[0x1cbf4] = function(S)
        -- 0x0001cbf4 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1cc60 else S.pc = 0x1cbf8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cbf4] = 1

EsoDoom.AotBlocks[0x1cbf8] = function(S)
        -- 0x0001cbf8 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001cbfc SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 14), 0xFFFFFFFF)
        -- 0x0001cc00 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0001cc04 BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1cc58 else S.pc = 0x1cc08 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cbf8] = 4

EsoDoom.AotBlocks[0x1cbfc] = function(S)
        -- 0x0001cbfc SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 14), 0xFFFFFFFF)
        -- 0x0001cc00 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0001cc04 BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1cc58 else S.pc = 0x1cc08 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cbfc] = 3

EsoDoom.AotBlocks[0x1cc08] = function(S)
        -- 0x0001cc08 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1cc24 else S.pc = 0x1cc0c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cc08] = 1

EsoDoom.AotBlocks[0x1cc0c] = function(S)
        -- 0x0001cc0c XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R11), 0xFFFFFFFF)
        -- 0x0001cc10 LUI
        S.R15 = 0x80000000
        -- 0x0001cc14 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001cc18 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x0001cc1c XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0001cc20 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cc0c] = 6

EsoDoom.AotBlocks[0x1cc24] = function(S)
        -- 0x0001cc24 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x0001cc28 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0001cc2c SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0001cc30 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x0001cc34 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001cc38 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0001cc3c SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x0001cc40 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x0001cc44 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001cc48 JAL
        S.R1 = 0x1cc4c
        S.pc = 0x61420
        return
end
EsoDoom.AotBlockInsnCounts[0x1cc24] = 10

EsoDoom.AotBlocks[0x1cc4c] = function(S)
        -- 0x0001cc4c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001cc50 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001cc54 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cc4c] = 3

EsoDoom.AotBlocks[0x1cc58] = function(S)
        -- 0x0001cc58 SUB
        S.R14 = BitAnd((S.R0 - S.R11), 0xFFFFFFFF)
        -- 0x0001cc5c JAL
        S.pc = 0x1cc08
        return
end
EsoDoom.AotBlockInsnCounts[0x1cc58] = 2

EsoDoom.AotBlocks[0x1cc60] = function(S)
        -- 0x0001cc60 SUB
        S.R15 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x0001cc64 JAL
        S.pc = 0x1cbfc
        return
end
EsoDoom.AotBlockInsnCounts[0x1cc60] = 2

EsoDoom.AotBlocks[0x1cc68] = function(S)
        -- 0x0001cc68 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cc68] = 1

EsoDoom.AotBlocks[0x1cc6c] = function(S)
        -- 0x0001cc6c LUI
        S.R15 = 0x490000
        -- 0x0001cc70 ADDI
        S.R15 = BitAnd((S.R15 + (-1584)), 0xFFFFFFFF)
        -- 0x0001cc74 LHU
        do local a = S.R15 + (20); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R13 = h end
        -- 0x0001cc78 SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001cc7c SH
        do local a = S.R3 + (-540)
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
        -- 0x0001cc80 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cc6c] = 6

EsoDoom.AotBlocks[0x1cc84] = function(S)
        -- 0x0001cc84 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cc84] = 1

EsoDoom.AotBlocks[0x1cc88] = function(S)
        -- 0x0001cc88 LUI
        S.R15 = 0x490000
        -- 0x0001cc8c ADDI
        S.R15 = BitAnd((S.R15 + (-1392)), 0xFFFFFFFF)
        -- 0x0001cc90 LHU
        do local a = S.R15 + (20); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R13 = h end
        -- 0x0001cc94 SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001cc98 SH
        do local a = S.R3 + (-540)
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
        -- 0x0001cc9c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cc88] = 6

EsoDoom.AotBlocks[0x1cca0] = function(S)
        -- 0x0001cca0 LW
        S.R13 = S.mem[(S.R3 + (-1400))] or 0
        -- 0x0001cca4 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001cca8 SUB
        S.R11 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0001ccac SW
        S.mem[(S.R3 + (-1400))] = S.R11
        -- 0x0001ccb0 LW
        S.R15 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0001ccb4 BEQ
        if S.R13 == S.R14 then S.pc = 0x1cce8 else S.pc = 0x1ccb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cca0] = 6

EsoDoom.AotBlocks[0x1ccb8] = function(S)
        -- 0x0001ccb8 LUI
        S.R13 = 0x69000
        -- 0x0001ccbc ADDI
        S.R13 = BitAnd((S.R13 + (-760)), 0xFFFFFFFF)
        -- 0x0001ccc0 SLLI
        S.R14 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0001ccc4 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0001ccc8 LUI
        S.R15 = 0x498000
        -- 0x0001cccc SLLI
        S.R14 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x0001ccd0 ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x0001ccd4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001ccd8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001ccdc SW
        S.mem[(S.R15 + (224))] = S.R13
        -- 0x0001cce0 SW
        S.mem[(S.R3 + (-672))] = S.R12
        -- 0x0001cce4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ccb8] = 12

EsoDoom.AotBlocks[0x1ccc0] = function(S)
        -- 0x0001ccc0 SLLI
        S.R14 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0001ccc4 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0001ccc8 LUI
        S.R15 = 0x498000
        -- 0x0001cccc SLLI
        S.R14 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x0001ccd0 ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x0001ccd4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001ccd8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001ccdc SW
        S.mem[(S.R15 + (224))] = S.R13
        -- 0x0001cce0 SW
        S.mem[(S.R3 + (-672))] = S.R12
        -- 0x0001cce4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ccc0] = 10

EsoDoom.AotBlocks[0x1cce8] = function(S)
        -- 0x0001cce8 LUI
        S.R13 = 0x69000
        -- 0x0001ccec ADDI
        S.R13 = BitAnd((S.R13 + (-776)), 0xFFFFFFFF)
        -- 0x0001ccf0 JAL
        S.pc = 0x1ccc0
        return
end
EsoDoom.AotBlockInsnCounts[0x1cce8] = 3

EsoDoom.AotBlocks[0x1ccf4] = function(S)
        -- 0x0001ccf4 LUI
        S.R15 = 0x490000
        -- 0x0001ccf8 ADDI
        S.R15 = BitAnd((S.R15 + (-1436)), 0xFFFFFFFF)
        -- 0x0001ccfc LHU
        do local a = S.R15 + (20); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R13 = h end
        -- 0x0001cd00 SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001cd04 SH
        do local a = S.R3 + (-540)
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
        -- 0x0001cd08 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ccf4] = 6

EsoDoom.AotBlocks[0x1cd0c] = function(S)
        -- 0x0001cd0c LUI
        S.R15 = 0x490000
        -- 0x0001cd10 ADDI
        S.R15 = BitAnd((S.R15 + (-980)), 0xFFFFFFFF)
        -- 0x0001cd14 LHU
        do local a = S.R15 + (20); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R13 = h end
        -- 0x0001cd18 SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001cd1c SH
        do local a = S.R3 + (-540)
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
        -- 0x0001cd20 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cd0c] = 6

EsoDoom.AotBlocks[0x1cd24] = function(S)
        -- 0x0001cd24 LUI
        S.R10 = 0x69000
        -- 0x0001cd28 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001cd2c ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001cd30 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001cd34 ADDI
        S.R10 = BitAnd((S.R10 + (-748)), 0xFFFFFFFF)
        -- 0x0001cd38 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001cd3c SW
        S.mem[(S.R3 + (-532))] = S.R14
        -- 0x0001cd40 JAL
        S.R1 = 0x1cd44
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x1cd24] = 8

EsoDoom.AotBlocks[0x1cd44] = function(S)
        -- 0x0001cd44 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001cd48 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001cd4c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001cd50 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001cd54 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001cd58 JAL
        S.pc = 0x43fc0
        return
end
EsoDoom.AotBlockInsnCounts[0x1cd44] = 6

EsoDoom.AotBlocks[0x1cd58] = function(S)
        -- 0x0001cd58 JAL
        S.pc = 0x43fc0
        return
end
EsoDoom.AotBlockInsnCounts[0x1cd58] = 1

EsoDoom.AotBlocks[0x1cd5c] = function(S)
        -- 0x0001cd5c LUI
        S.R10 = 0x69000
        -- 0x0001cd60 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001cd64 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001cd68 ADDI
        S.R10 = BitAnd((S.R10 + (-740)), 0xFFFFFFFF)
        -- 0x0001cd6c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001cd70 JAL
        S.R1 = 0x1cd74
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x1cd5c] = 6

EsoDoom.AotBlocks[0x1cd74] = function(S)
        -- 0x0001cd74 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001cd78 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001cd7c ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001cd80 ADDI
        S.R10 = BitAnd((S.R0 + (94)), 0xFFFFFFFF)
        -- 0x0001cd84 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001cd88 JAL
        S.pc = 0x43fc0
        return
end
EsoDoom.AotBlockInsnCounts[0x1cd74] = 6

EsoDoom.AotBlocks[0x1cd8c] = function(S)
        -- 0x0001cd8c LUI
        S.R10 = 0x69000
        -- 0x0001cd90 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001cd94 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001cd98 ADDI
        S.R10 = BitAnd((S.R10 + (-732)), 0xFFFFFFFF)
        -- 0x0001cd9c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001cda0 JAL
        S.R1 = 0x1cda4
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x1cd8c] = 6

EsoDoom.AotBlocks[0x1cda4] = function(S)
        -- 0x0001cda4 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001cda8 ADDI
        S.R11 = BitAnd((S.R0 + (14)), 0xFFFFFFFF)
        -- 0x0001cdac ADDI
        S.R10 = BitAnd((S.R0 + (96)), 0xFFFFFFFF)
        -- 0x0001cdb0 JAL
        S.R1 = 0x1cdb4
        S.pc = 0x43fc0
        return
end
EsoDoom.AotBlockInsnCounts[0x1cda4] = 4

EsoDoom.AotBlocks[0x1cdb4] = function(S)
        -- 0x0001cdb4 LUI
        S.R10 = 0x69000
        -- 0x0001cdb8 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001cdbc ADDI
        S.R10 = BitAnd((S.R10 + (-724)), 0xFFFFFFFF)
        -- 0x0001cdc0 JAL
        S.R1 = 0x1cdc4
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x1cdb4] = 4

EsoDoom.AotBlocks[0x1cdc4] = function(S)
        -- 0x0001cdc4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001cdc8 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001cdcc ADDI
        S.R11 = BitAnd((S.R0 + (38)), 0xFFFFFFFF)
        -- 0x0001cdd0 ADDI
        S.R10 = BitAnd((S.R0 + (54)), 0xFFFFFFFF)
        -- 0x0001cdd4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001cdd8 JAL
        S.pc = 0x43fc0
        return
end
EsoDoom.AotBlockInsnCounts[0x1cdc4] = 6

EsoDoom.AotBlocks[0x1cddc] = function(S)
        -- 0x0001cddc LUI
        S.R10 = 0x69000
        -- 0x0001cde0 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001cde4 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001cde8 ADDI
        S.R10 = BitAnd((S.R10 + (-716)), 0xFFFFFFFF)
        -- 0x0001cdec SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001cdf0 JAL
        S.R1 = 0x1cdf4
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x1cddc] = 6

EsoDoom.AotBlocks[0x1cdf4] = function(S)
        -- 0x0001cdf4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001cdf8 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001cdfc ADDI
        S.R11 = BitAnd((S.R0 + (38)), 0xFFFFFFFF)
        -- 0x0001ce00 ADDI
        S.R10 = BitAnd((S.R0 + (54)), 0xFFFFFFFF)
        -- 0x0001ce04 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001ce08 JAL
        S.pc = 0x43fc0
        return
end
EsoDoom.AotBlockInsnCounts[0x1cdf4] = 6

EsoDoom.AotBlocks[0x1ce0c] = function(S)
        -- 0x0001ce0c ADDI
        S.R2 = BitAnd((S.R2 + (-272)), 0xFFFFFFFF)
        -- 0x0001ce10 SW
        S.mem[(S.R2 + (268))] = S.R1
        -- 0x0001ce14 JAL
        S.R1 = 0x1ce18
        S.pc = 0x2db8c
        return
end
EsoDoom.AotBlockInsnCounts[0x1ce0c] = 3

EsoDoom.AotBlocks[0x1ce18] = function(S)
        -- 0x0001ce18 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001ce1c ADDI
        S.R12 = BitAnd((S.R0 + (256)), 0xFFFFFFFF)
        -- 0x0001ce20 ADDI
        S.R10 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x0001ce24 JAL
        S.R1 = 0x1ce28
        S.pc = 0x1f388
        return
end
EsoDoom.AotBlockInsnCounts[0x1ce18] = 4

EsoDoom.AotBlocks[0x1ce28] = function(S)
        -- 0x0001ce28 ADDI
        S.R10 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x0001ce2c JAL
        S.R1 = 0x1ce30
        S.pc = 0x18790
        return
end
EsoDoom.AotBlockInsnCounts[0x1ce28] = 2

EsoDoom.AotBlocks[0x1ce30] = function(S)
        -- 0x0001ce30 LW
        S.R1 = S.mem[(S.R2 + (268))] or 0
        -- 0x0001ce34 SW
        S.mem[(S.R3 + (-536))] = S.R0
        -- 0x0001ce38 ADDI
        S.R2 = BitAnd((S.R2 + (272)), 0xFFFFFFFF)
        -- 0x0001ce3c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ce30] = 4

EsoDoom.AotBlocks[0x1ce40] = function(S)
        -- 0x0001ce40 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001ce44 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0001ce48 SLLI
        S.R8 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x0001ce4c ADD
        S.R8 = BitAnd((S.R8 + S.R10), 0xFFFFFFFF)
        -- 0x0001ce50 LUI
        S.R15 = 0x499000
        -- 0x0001ce54 ADDI
        S.R15 = BitAnd((S.R15 + (-1196)), 0xFFFFFFFF)
        -- 0x0001ce58 SLLI
        S.R8 = BitAnd((S.R8 * 8), 0xFFFFFFFF)
        -- 0x0001ce5c ADD
        S.R8 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x0001ce60 LUI
        S.R15 = 0x499000
        -- 0x0001ce64 SW
        S.mem[(S.R3 + (-524))] = S.R10
        -- 0x0001ce68 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001ce6c ADDI
        S.R10 = BitAnd((S.R15 + (-956)), 0xFFFFFFFF)
        -- 0x0001ce70 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001ce74 ADDI
        S.R12 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x0001ce78 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001ce7c SW
        S.mem[(S.R3 + (-520))] = S.R14
        -- 0x0001ce80 JAL
        S.R1 = 0x1ce84
        S.pc = 0x1f388
        return
end
EsoDoom.AotBlockInsnCounts[0x1ce40] = 17

EsoDoom.AotBlocks[0x1ce84] = function(S)
        -- 0x0001ce84 LUI
        S.R11 = 0x69000
        -- 0x0001ce88 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001ce8c ADDI
        S.R11 = BitAnd((S.R11 + (-704)), 0xFFFFFFFF)
        -- 0x0001ce90 JAL
        S.R1 = 0x1ce94
        S.pc = 0x54b58
        return
end
EsoDoom.AotBlockInsnCounts[0x1ce84] = 4

EsoDoom.AotBlocks[0x1ce94] = function(S)
        -- 0x0001ce94 BNE
        if S.R10 ~= S.R0 then S.pc = 0x1ce9c else S.pc = 0x1ce98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ce94] = 1

EsoDoom.AotBlocks[0x1ce98] = function(S)
        -- 0x0001ce98 SB
        do local a = S.R8 + (0)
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
        -- 0x0001ce9c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001cea0 JAL
        S.R1 = 0x1cea4
        S.pc = 0x54acc
        return
end
EsoDoom.AotBlockInsnCounts[0x1ce98] = 3

EsoDoom.AotBlocks[0x1ce9c] = function(S)
        -- 0x0001ce9c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001cea0 JAL
        S.R1 = 0x1cea4
        S.pc = 0x54acc
        return
end
EsoDoom.AotBlockInsnCounts[0x1ce9c] = 2

EsoDoom.AotBlocks[0x1cea4] = function(S)
        -- 0x0001cea4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001cea8 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001ceac SW
        S.mem[(S.R3 + (-528))] = S.R10
        -- 0x0001ceb0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001ceb4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cea4] = 5

EsoDoom.AotBlocks[0x1ceb8] = function(S)
        -- 0x0001ceb8 LW
        S.R15 = S.mem[(S.R3 + (-1156))] or 0
        -- 0x0001cebc ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001cec0 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001cec4 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0001cec8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffb)
        -- 0x0001cecc BEQ
        if S.R15 == S.R0 then S.pc = 0x1cf58 else S.pc = 0x1ced0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ceb8] = 6

EsoDoom.AotBlocks[0x1ced0] = function(S)
        -- 0x0001ced0 LUI
        S.R15 = 0x484000
        -- 0x0001ced4 ADDI
        S.R14 = BitAnd((S.R15 + (524)), 0xFFFFFFFF)
        -- 0x0001ced8 LW
        S.R15 = S.mem[(S.R3 + (-1104))] or 0
        -- 0x0001cedc LUI
        S.R13 = 0x80000000
        -- 0x0001cee0 ADDI
        S.R13 = BitAnd((S.R13 + (7)), 0xFFFFFFFF)
        -- 0x0001cee4 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R13)
        -- 0x0001cee8 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1cef8 else S.pc = 0x1ceec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ced0] = 7

EsoDoom.AotBlocks[0x1ced8] = function(S)
        -- 0x0001ced8 LW
        S.R15 = S.mem[(S.R3 + (-1104))] or 0
        -- 0x0001cedc LUI
        S.R13 = 0x80000000
        -- 0x0001cee0 ADDI
        S.R13 = BitAnd((S.R13 + (7)), 0xFFFFFFFF)
        -- 0x0001cee4 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R13)
        -- 0x0001cee8 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1cef8 else S.pc = 0x1ceec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ced8] = 5

EsoDoom.AotBlocks[0x1ceec] = function(S)
        -- 0x0001ceec ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001cef0 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0xfffffff8), 0xFFFFFFFF)
        -- 0x0001cef4 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001cef8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001cefc ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0001cf00 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001cf04 LUI
        S.R8 = 0x499000
        -- 0x0001cf08 LUI
        S.R12 = 0x69000
        -- 0x0001cf0c ADDI
        S.R12 = BitAnd((S.R12 + (-692)), 0xFFFFFFFF)
        -- 0x0001cf10 ADDI
        S.R10 = BitAnd((S.R8 + (-1356)), 0xFFFFFFFF)
        -- 0x0001cf14 ADDI
        S.R11 = BitAnd((S.R0 + (160)), 0xFFFFFFFF)
        -- 0x0001cf18 JAL
        S.R1 = 0x1cf1c
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x1ceec] = 12

EsoDoom.AotBlocks[0x1cef8] = function(S)
        -- 0x0001cef8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001cefc ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0001cf00 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001cf04 LUI
        S.R8 = 0x499000
        -- 0x0001cf08 LUI
        S.R12 = 0x69000
        -- 0x0001cf0c ADDI
        S.R12 = BitAnd((S.R12 + (-692)), 0xFFFFFFFF)
        -- 0x0001cf10 ADDI
        S.R10 = BitAnd((S.R8 + (-1356)), 0xFFFFFFFF)
        -- 0x0001cf14 ADDI
        S.R11 = BitAnd((S.R0 + (160)), 0xFFFFFFFF)
        -- 0x0001cf18 JAL
        S.R1 = 0x1cf1c
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x1cef8] = 9

EsoDoom.AotBlocks[0x1cf04] = function(S)
        -- 0x0001cf04 LUI
        S.R8 = 0x499000
        -- 0x0001cf08 LUI
        S.R12 = 0x69000
        -- 0x0001cf0c ADDI
        S.R12 = BitAnd((S.R12 + (-692)), 0xFFFFFFFF)
        -- 0x0001cf10 ADDI
        S.R10 = BitAnd((S.R8 + (-1356)), 0xFFFFFFFF)
        -- 0x0001cf14 ADDI
        S.R11 = BitAnd((S.R0 + (160)), 0xFFFFFFFF)
        -- 0x0001cf18 JAL
        S.R1 = 0x1cf1c
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x1cf04] = 6

EsoDoom.AotBlocks[0x1cf1c] = function(S)
        -- 0x0001cf1c LW
        S.R17 = S.mem[(S.R3 + (-536))] or 0
        -- 0x0001cf20 ADDI
        S.R8 = BitAnd((S.R8 + (-1356)), 0xFFFFFFFF)
        -- 0x0001cf24 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001cf28 SW
        S.mem[(S.R3 + (-504))] = S.R8
        -- 0x0001cf2c LUI
        S.R15 = 0x1d000
        -- 0x0001cf30 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001cf34 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001cf38 ADDI
        S.R15 = BitAnd((S.R15 + (1732)), 0xFFFFFFFF)
        -- 0x0001cf3c SW
        S.mem[(S.R3 + (-508))] = S.R17
        -- 0x0001cf40 SW
        S.mem[(S.R3 + (-536))] = S.R14
        -- 0x0001cf44 SW
        S.mem[(S.R3 + (-500))] = S.R14
        -- 0x0001cf48 SW
        S.mem[(S.R3 + (-512))] = S.R14
        -- 0x0001cf4c SW
        S.mem[(S.R3 + (-516))] = S.R15
        -- 0x0001cf50 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001cf54 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cf1c] = 15

EsoDoom.AotBlocks[0x1cf58] = function(S)
        -- 0x0001cf58 LUI
        S.R15 = 0x484000
        -- 0x0001cf5c ADDI
        S.R14 = BitAnd((S.R15 + (556)), 0xFFFFFFFF)
        -- 0x0001cf60 JAL
        S.pc = 0x1ced8
        return
end
EsoDoom.AotBlockInsnCounts[0x1cf58] = 3

EsoDoom.AotBlocks[0x1cf64] = function(S)
        -- 0x0001cf64 LW
        S.R15 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x0001cf68 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001cf6c ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001cf70 SW
        S.mem[(S.R3 + (-532))] = S.R13
        -- 0x0001cf74 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001cf78 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0001cf7c SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x0001cf80 ADDI
        S.R14 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001cf84 BLTU
        if S.R14 < S.R15 then S.pc = 0x1d004 else S.pc = 0x1cf88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cf64] = 9

EsoDoom.AotBlocks[0x1cf88] = function(S)
        -- 0x0001cf88 ADDI
        S.R14 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0001cf8c BLTU
        if S.R14 < S.R15 then S.pc = 0x1cfb8 else S.pc = 0x1cf90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cf88] = 2

EsoDoom.AotBlocks[0x1cf90] = function(S)
        -- 0x0001cf90 BEQ
        if S.R15 == S.R14 then S.pc = 0x1d00c else S.pc = 0x1cf94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cf90] = 1

EsoDoom.AotBlocks[0x1cf94] = function(S)
        -- 0x0001cf94 BEQ
        if S.R15 == S.R0 then S.pc = 0x1d020 else S.pc = 0x1cf98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cf94] = 1

EsoDoom.AotBlocks[0x1cf98] = function(S)
        -- 0x0001cf98 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x0001cf9c ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001cfa0 BEQ
        if S.R14 == S.R15 then S.pc = 0x1d040 else S.pc = 0x1cfa4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cf98] = 3

EsoDoom.AotBlocks[0x1cfa4] = function(S)
        -- 0x0001cfa4 LUI
        S.R10 = 0x64000
        -- 0x0001cfa8 ADDI
        S.R10 = BitAnd((S.R10 + (212)), 0xFFFFFFFF)
        -- 0x0001cfac ADDI
        S.R8 = BitAnd((S.R0 + (185)), 0xFFFFFFFF)
        -- 0x0001cfb0 ADDI
        S.R9 = BitAnd((S.R0 + (280)), 0xFFFFFFFF)
        -- 0x0001cfb4 JAL
        S.pc = 0x1cfc8
        return
end
EsoDoom.AotBlockInsnCounts[0x1cfa4] = 5

EsoDoom.AotBlocks[0x1cfb8] = function(S)
        -- 0x0001cfb8 LUI
        S.R10 = 0x69000
        -- 0x0001cfbc ADDI
        S.R10 = BitAnd((S.R10 + (-660)), 0xFFFFFFFF)
        -- 0x0001cfc0 ADDI
        S.R8 = BitAnd((S.R0 + (175)), 0xFFFFFFFF)
        -- 0x0001cfc4 ADDI
        S.R9 = BitAnd((S.R0 + (330)), 0xFFFFFFFF)
        -- 0x0001cfc8 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001cfcc JAL
        S.R1 = 0x1cfd0
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x1cfb8] = 6

EsoDoom.AotBlocks[0x1cfc8] = function(S)
        -- 0x0001cfc8 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001cfcc JAL
        S.R1 = 0x1cfd0
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x1cfc8] = 2

EsoDoom.AotBlocks[0x1cfd0] = function(S)
        -- 0x0001cfd0 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001cfd4 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001cfd8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001cfdc JAL
        S.R1 = 0x1cfe0
        S.pc = 0x43fc0
        return
end
EsoDoom.AotBlockInsnCounts[0x1cfd0] = 4

EsoDoom.AotBlocks[0x1cfe0] = function(S)
        -- 0x0001cfe0 LUI
        S.R15 = 0x490000
        -- 0x0001cfe4 ADDI
        S.R15 = BitAnd((S.R15 + (-1436)), 0xFFFFFFFF)
        -- 0x0001cfe8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001cfec SH
        do local a = S.R15 + (18)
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
        -- 0x0001cff0 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001cff4 SH
        do local a = S.R15 + (16)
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
        -- 0x0001cff8 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001cffc ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001d000 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cfe0] = 9

EsoDoom.AotBlocks[0x1d004] = function(S)
        -- 0x0001d004 ADDI
        S.R14 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0001d008 BNE
        if S.R15 ~= S.R14 then S.pc = 0x1d020 else S.pc = 0x1d00c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d004] = 2

EsoDoom.AotBlocks[0x1d00c] = function(S)
        -- 0x0001d00c LUI
        S.R10 = 0x69000
        -- 0x0001d010 ADDI
        S.R10 = BitAnd((S.R10 + (-748)), 0xFFFFFFFF)
        -- 0x0001d014 ADDI
        S.R8 = BitAnd((S.R0 + (175)), 0xFFFFFFFF)
        -- 0x0001d018 ADDI
        S.R9 = BitAnd((S.R0 + (330)), 0xFFFFFFFF)
        -- 0x0001d01c JAL
        S.pc = 0x1cfc8
        return
end
EsoDoom.AotBlockInsnCounts[0x1d00c] = 5

EsoDoom.AotBlocks[0x1d020] = function(S)
        -- 0x0001d020 LUI
        S.R10 = 0x69000
        -- 0x0001d024 ADDI
        S.R10 = BitAnd((S.R10 + (-652)), 0xFFFFFFFF)
        -- 0x0001d028 JAL
        S.R1 = 0x1d02c
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x1d020] = 3

EsoDoom.AotBlocks[0x1d02c] = function(S)
        -- 0x0001d02c LUI
        S.R10 = 0x64000
        -- 0x0001d030 ADDI
        S.R10 = BitAnd((S.R10 + (196)), 0xFFFFFFFF)
        -- 0x0001d034 ADDI
        S.R8 = BitAnd((S.R0 + (175)), 0xFFFFFFFF)
        -- 0x0001d038 ADDI
        S.R9 = BitAnd((S.R0 + (330)), 0xFFFFFFFF)
        -- 0x0001d03c JAL
        S.pc = 0x1cfc8
        return
end
EsoDoom.AotBlockInsnCounts[0x1d02c] = 5

EsoDoom.AotBlocks[0x1d040] = function(S)
        -- 0x0001d040 LUI
        S.R10 = 0x69000
        -- 0x0001d044 ADDI
        S.R10 = BitAnd((S.R10 + (-660)), 0xFFFFFFFF)
        -- 0x0001d048 ADDI
        S.R8 = BitAnd((S.R0 + (165)), 0xFFFFFFFF)
        -- 0x0001d04c ADDI
        S.R9 = BitAnd((S.R0 + (330)), 0xFFFFFFFF)
        -- 0x0001d050 JAL
        S.pc = 0x1cfc8
        return
end
EsoDoom.AotBlockInsnCounts[0x1d040] = 5

EsoDoom.AotBlocks[0x1d054] = function(S)
        -- 0x0001d054 LW
        S.R15 = S.mem[(S.R3 + (-1404))] or 0
        -- 0x0001d058 BEQ
        if S.R10 == S.R0 then S.pc = 0x1d098 else S.pc = 0x1d05c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d054] = 2

EsoDoom.AotBlocks[0x1d05c] = function(S)
        -- 0x0001d05c ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001d060 BEQ
        if S.R10 == S.R13 then S.pc = 0x1d070 else S.pc = 0x1d064 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d05c] = 2

EsoDoom.AotBlocks[0x1d064] = function(S)
        -- 0x0001d064 LW
        S.R11 = S.mem[(S.R3 + (-488))] or 0
        -- 0x0001d068 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001d06c JAL
        S.pc = 0x3c72c
        return
end
EsoDoom.AotBlockInsnCounts[0x1d064] = 3

EsoDoom.AotBlocks[0x1d070] = function(S)
        -- 0x0001d070 LW
        S.R13 = S.mem[(S.R3 + (-492))] or 0
        -- 0x0001d074 ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0001d078 BLT
        do local a = S.R11; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1d064 else S.pc = 0x1d07c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d070] = 3

EsoDoom.AotBlocks[0x1d07c] = function(S)
        -- 0x0001d07c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001d080 SW
        S.mem[(S.R3 + (-1404))] = S.R15
        -- 0x0001d084 LW
        S.R11 = S.mem[(S.R3 + (-488))] or 0
        -- 0x0001d088 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0001d08c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001d090 SW
        S.mem[(S.R3 + (-492))] = S.R13
        -- 0x0001d094 JAL
        S.pc = 0x3c72c
        return
end
EsoDoom.AotBlockInsnCounts[0x1d07c] = 7

EsoDoom.AotBlocks[0x1d098] = function(S)
        -- 0x0001d098 LW
        S.R13 = S.mem[(S.R3 + (-492))] or 0
        -- 0x0001d09c BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1d064 else S.pc = 0x1d0a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d098] = 2

EsoDoom.AotBlocks[0x1d0a0] = function(S)
        -- 0x0001d0a0 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001d0a4 SW
        S.mem[(S.R3 + (-1404))] = S.R15
        -- 0x0001d0a8 LW
        S.R11 = S.mem[(S.R3 + (-488))] or 0
        -- 0x0001d0ac ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0001d0b0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001d0b4 SW
        S.mem[(S.R3 + (-492))] = S.R13
        -- 0x0001d0b8 JAL
        S.pc = 0x3c72c
        return
end
EsoDoom.AotBlockInsnCounts[0x1d0a0] = 7

EsoDoom.AotBlocks[0x1d0bc] = function(S)
        -- 0x0001d0bc BEQ
        if S.R10 == S.R0 then S.pc = 0x1d0e4 else S.pc = 0x1d0c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d0bc] = 1

EsoDoom.AotBlocks[0x1d0c0] = function(S)
        -- 0x0001d0c0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001d0c4 BEQ
        if S.R10 == S.R15 then S.pc = 0x1d0cc else S.pc = 0x1d0c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d0c0] = 2

EsoDoom.AotBlocks[0x1d0c8] = function(S)
        -- 0x0001d0c8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d0c8] = 1

EsoDoom.AotBlocks[0x1d0cc] = function(S)
        -- 0x0001d0cc LW
        S.R15 = S.mem[(S.R3 + (-1396))] or 0
        -- 0x0001d0d0 ADDI
        S.R13 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001d0d4 BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1d0e0 else S.pc = 0x1d0d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d0cc] = 3

EsoDoom.AotBlocks[0x1d0d8] = function(S)
        -- 0x0001d0d8 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001d0dc SW
        S.mem[(S.R3 + (-1396))] = S.R15
        -- 0x0001d0e0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d0d8] = 3

EsoDoom.AotBlocks[0x1d0e0] = function(S)
        -- 0x0001d0e0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d0e0] = 1

EsoDoom.AotBlocks[0x1d0e4] = function(S)
        -- 0x0001d0e4 LW
        S.R15 = S.mem[(S.R3 + (-1396))] or 0
        -- 0x0001d0e8 BEQ
        if S.R15 == S.R0 then S.pc = 0x1d0e0 else S.pc = 0x1d0ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d0e4] = 2

EsoDoom.AotBlocks[0x1d0ec] = function(S)
        -- 0x0001d0ec ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001d0f0 SW
        S.mem[(S.R3 + (-1396))] = S.R15
        -- 0x0001d0f4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d0ec] = 3

EsoDoom.AotBlocks[0x1d0f8] = function(S)
        -- 0x0001d0f8 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001d0fc SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0001d100 LW
        S.R15 = S.mem[(S.R3 + (-488))] or 0
        -- 0x0001d104 LW
        S.R10 = S.mem[(S.R3 + (-1404))] or 0
        -- 0x0001d108 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001d10c SUB
        S.R11 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x0001d110 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001d114 SW
        S.mem[(S.R3 + (-488))] = S.R11
        -- 0x0001d118 JAL
        S.R1 = 0x1d11c
        S.pc = 0x3c72c
        return
end
EsoDoom.AotBlockInsnCounts[0x1d0f8] = 9

EsoDoom.AotBlocks[0x1d11c] = function(S)
        -- 0x0001d11c LW
        S.R14 = S.mem[(S.R3 + (-488))] or 0
        -- 0x0001d120 LW
        S.R15 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0001d124 BEQ
        if S.R14 == S.R0 then S.pc = 0x1d15c else S.pc = 0x1d128 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d11c] = 3

EsoDoom.AotBlocks[0x1d128] = function(S)
        -- 0x0001d128 LUI
        S.R13 = 0x69000
        -- 0x0001d12c ADDI
        S.R13 = BitAnd((S.R13 + (-616)), 0xFFFFFFFF)
        -- 0x0001d130 SLLI
        S.R14 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0001d134 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0001d138 LUI
        S.R15 = 0x498000
        -- 0x0001d13c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001d140 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001d144 SLLI
        S.R14 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x0001d148 ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x0001d14c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001d150 SW
        S.mem[(S.R15 + (224))] = S.R13
        -- 0x0001d154 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001d158 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d128] = 13

EsoDoom.AotBlocks[0x1d130] = function(S)
        -- 0x0001d130 SLLI
        S.R14 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0001d134 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0001d138 LUI
        S.R15 = 0x498000
        -- 0x0001d13c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001d140 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001d144 SLLI
        S.R14 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x0001d148 ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x0001d14c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001d150 SW
        S.mem[(S.R15 + (224))] = S.R13
        -- 0x0001d154 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001d158 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d130] = 11

EsoDoom.AotBlocks[0x1d15c] = function(S)
        -- 0x0001d15c LUI
        S.R13 = 0x69000
        -- 0x0001d160 ADDI
        S.R13 = BitAnd((S.R13 + (-628)), 0xFFFFFFFF)
        -- 0x0001d164 JAL
        S.pc = 0x1d130
        return
end
EsoDoom.AotBlockInsnCounts[0x1d15c] = 3

EsoDoom.AotBlocks[0x1d168] = function(S)
        -- 0x0001d168 LW
        S.R15 = S.mem[(S.R3 + (-748))] or 0
        -- 0x0001d16c BEQ
        if S.R15 == S.R0 then S.pc = 0x1d1a8 else S.pc = 0x1d170 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d168] = 2

EsoDoom.AotBlocks[0x1d170] = function(S)
        -- 0x0001d170 LW
        S.R14 = S.mem[(S.R3 + (-772))] or 0
        -- 0x0001d174 LW
        S.R11 = S.mem[(S.R3 + (-536))] or 0
        -- 0x0001d178 BNE
        if S.R14 ~= S.R0 then S.pc = 0x1d1ac else S.pc = 0x1d17c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d170] = 3

EsoDoom.AotBlocks[0x1d17c] = function(S)
        -- 0x0001d17c LUI
        S.R12 = 0x69000
        -- 0x0001d180 LUI
        S.R13 = 0x1d000
        -- 0x0001d184 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001d188 ADDI
        S.R12 = BitAnd((S.R12 + (-564)), 0xFFFFFFFF)
        -- 0x0001d18c ADDI
        S.R13 = BitAnd((S.R13 + (724)), 0xFFFFFFFF)
        -- 0x0001d190 SW
        S.mem[(S.R3 + (-504))] = S.R12
        -- 0x0001d194 SW
        S.mem[(S.R3 + (-516))] = S.R13
        -- 0x0001d198 SW
        S.mem[(S.R3 + (-508))] = S.R11
        -- 0x0001d19c SW
        S.mem[(S.R3 + (-500))] = S.R14
        -- 0x0001d1a0 SW
        S.mem[(S.R3 + (-536))] = S.R14
        -- 0x0001d1a4 SW
        S.mem[(S.R3 + (-512))] = S.R14
        -- 0x0001d1a8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d17c] = 12

EsoDoom.AotBlocks[0x1d1a8] = function(S)
        -- 0x0001d1a8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d1a8] = 1

EsoDoom.AotBlocks[0x1d1ac] = function(S)
        -- 0x0001d1ac LUI
        S.R14 = 0x69000
        -- 0x0001d1b0 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001d1b4 ADDI
        S.R14 = BitAnd((S.R14 + (-604)), 0xFFFFFFFF)
        -- 0x0001d1b8 SW
        S.mem[(S.R3 + (-504))] = S.R14
        -- 0x0001d1bc SW
        S.mem[(S.R3 + (-508))] = S.R11
        -- 0x0001d1c0 SW
        S.mem[(S.R3 + (-500))] = S.R13
        -- 0x0001d1c4 SW
        S.mem[(S.R3 + (-536))] = S.R13
        -- 0x0001d1c8 SW
        S.mem[(S.R3 + (-516))] = S.R0
        -- 0x0001d1cc SW
        S.mem[(S.R3 + (-512))] = S.R0
        -- 0x0001d1d0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d1ac] = 10

EsoDoom.AotBlocks[0x1d1d4] = function(S)
        -- 0x0001d1d4 LW
        S.R15 = S.mem[(S.R3 + (-1616))] or 0
        -- 0x0001d1d8 BEQ
        if S.R15 == S.R10 then S.pc = 0x1d1e0 else S.pc = 0x1d1dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d1d4] = 2

EsoDoom.AotBlocks[0x1d1dc] = function(S)
        -- 0x0001d1dc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d1dc] = 1

EsoDoom.AotBlocks[0x1d1e0] = function(S)
        -- 0x0001d1e0 LW
        S.R10 = S.mem[(S.R3 + (-496))] or 0
        -- 0x0001d1e4 LUI
        S.R11 = 0x499000
        -- 0x0001d1e8 ADDI
        S.R11 = BitAnd((S.R11 + (-1196)), 0xFFFFFFFF)
        -- 0x0001d1ec SLLI
        S.R15 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x0001d1f0 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0001d1f4 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0001d1f8 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0001d1fc ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0001d200 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0001d204 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0001d208 JAL
        S.R1 = 0x1d20c
        S.pc = 0x187c0
        return
end
EsoDoom.AotBlockInsnCounts[0x1d1e0] = 11

EsoDoom.AotBlocks[0x1d20c] = function(S)
        -- 0x0001d20c LW
        S.R13 = S.mem[(S.R3 + (-496))] or 0
        -- 0x0001d210 SW
        S.mem[(S.R3 + (-536))] = S.R0
        -- 0x0001d214 ADDI
        S.R15 = BitAnd((S.R0 + (-2)), 0xFFFFFFFF)
        -- 0x0001d218 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001d21c BEQ
        if S.R13 == S.R15 then S.pc = 0x1d22c else S.pc = 0x1d220 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d20c] = 5

EsoDoom.AotBlocks[0x1d220] = function(S)
        -- 0x0001d220 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001d224 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001d228 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d220] = 3

EsoDoom.AotBlocks[0x1d22c] = function(S)
        -- 0x0001d22c SW
        S.mem[(S.R3 + (-496))] = S.R10
        -- 0x0001d230 JAL
        S.pc = 0x1d220
        return
end
EsoDoom.AotBlockInsnCounts[0x1d22c] = 2

EsoDoom.AotBlocks[0x1d234] = function(S)
        -- 0x0001d234 LW
        S.R15 = S.mem[(S.R3 + (-1616))] or 0
        -- 0x0001d238 BEQ
        if S.R15 == S.R10 then S.pc = 0x1d240 else S.pc = 0x1d23c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d234] = 2

EsoDoom.AotBlocks[0x1d23c] = function(S)
        -- 0x0001d23c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d23c] = 1

EsoDoom.AotBlocks[0x1d240] = function(S)
        -- 0x0001d240 LW
        S.R11 = S.mem[(S.R3 + (-552))] or 0
        -- 0x0001d244 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001d248 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001d24c ADDI
        S.R10 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0001d250 ADD
        S.R11 = BitAnd((S.R11 + S.R12), 0xFFFFFFFF)
        -- 0x0001d254 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001d258 JAL
        S.R1 = 0x1d25c
        S.pc = 0x189b0
        return
end
EsoDoom.AotBlockInsnCounts[0x1d240] = 7

EsoDoom.AotBlocks[0x1d25c] = function(S)
        -- 0x0001d25c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001d260 SW
        S.mem[(S.R3 + (-536))] = S.R0
        -- 0x0001d264 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001d268 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d25c] = 4

EsoDoom.AotBlocks[0x1d264] = function(S)
        -- 0x0001d264 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001d268 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d264] = 2

EsoDoom.AotBlocks[0x1d26c] = function(S)
        -- 0x0001d26c ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0001d270 BEQ
        if S.R10 == S.R15 then S.pc = 0x1d2a0 else S.pc = 0x1d274 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d26c] = 2

EsoDoom.AotBlocks[0x1d274] = function(S)
        -- 0x0001d274 LW
        S.R11 = S.mem[(S.R3 + (-552))] or 0
        -- 0x0001d278 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001d27c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001d280 ADD
        S.R11 = BitAnd((S.R11 + S.R12), 0xFFFFFFFF)
        -- 0x0001d284 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001d288 JAL
        S.R1 = 0x1d28c
        S.pc = 0x189b0
        return
end
EsoDoom.AotBlockInsnCounts[0x1d274] = 6

EsoDoom.AotBlocks[0x1d28c] = function(S)
        -- 0x0001d28c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001d290 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001d294 SW
        S.mem[(S.R3 + (-536))] = S.R15
        -- 0x0001d298 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001d29c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d28c] = 5

EsoDoom.AotBlocks[0x1d2a0] = function(S)
        -- 0x0001d2a0 LW
        S.R28 = S.mem[(S.R3 + (-536))] or 0
        -- 0x0001d2a4 LUI
        S.R12 = 0x69000
        -- 0x0001d2a8 LUI
        S.R13 = 0x1d000
        -- 0x0001d2ac ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001d2b0 ADDI
        S.R12 = BitAnd((S.R12 + (-508)), 0xFFFFFFFF)
        -- 0x0001d2b4 ADDI
        S.R13 = BitAnd((S.R13 + (564)), 0xFFFFFFFF)
        -- 0x0001d2b8 SW
        S.mem[(S.R3 + (-508))] = S.R28
        -- 0x0001d2bc SW
        S.mem[(S.R3 + (-504))] = S.R12
        -- 0x0001d2c0 SW
        S.mem[(S.R3 + (-516))] = S.R13
        -- 0x0001d2c4 SW
        S.mem[(S.R3 + (-500))] = S.R15
        -- 0x0001d2c8 SW
        S.mem[(S.R3 + (-512))] = S.R15
        -- 0x0001d2cc SW
        S.mem[(S.R3 + (-536))] = S.R15
        -- 0x0001d2d0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d2a0] = 13

EsoDoom.AotBlocks[0x1d2d4] = function(S)
        -- 0x0001d2d4 LW
        S.R15 = S.mem[(S.R3 + (-1616))] or 0
        -- 0x0001d2d8 BEQ
        if S.R15 == S.R10 then S.pc = 0x1d2e0 else S.pc = 0x1d2dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d2d4] = 2

EsoDoom.AotBlocks[0x1d2dc] = function(S)
        -- 0x0001d2dc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d2dc] = 1

EsoDoom.AotBlocks[0x1d2e0] = function(S)
        -- 0x0001d2e0 LW
        S.R15 = S.mem[(S.R3 + (-548))] or 0
        -- 0x0001d2e4 LHU
        do local a = S.R3 + (-540); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R14 = h end
        -- 0x0001d2e8 SW
        S.mem[(S.R3 + (-536))] = S.R0
        -- 0x0001d2ec SH
        do local a = S.R15 + (20)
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
        -- 0x0001d2f0 JAL
        S.pc = 0x13d2c
        return
end
EsoDoom.AotBlockInsnCounts[0x1d2e0] = 5

EsoDoom.AotBlocks[0x1d2f4] = function(S)
        -- 0x0001d2f4 LW
        S.R15 = S.mem[(S.R3 + (-772))] or 0
        -- 0x0001d2f8 BEQ
        if S.R15 == S.R0 then S.pc = 0x1d304 else S.pc = 0x1d2fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d2f4] = 2

EsoDoom.AotBlocks[0x1d2fc] = function(S)
        -- 0x0001d2fc LW
        S.R15 = S.mem[(S.R3 + (-816))] or 0
        -- 0x0001d300 BEQ
        if S.R15 == S.R0 then S.pc = 0x1d34c else S.pc = 0x1d304 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d2fc] = 2

EsoDoom.AotBlocks[0x1d304] = function(S)
        -- 0x0001d304 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x0001d308 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001d30c BEQ
        if S.R14 == S.R15 then S.pc = 0x1d334 else S.pc = 0x1d310 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d304] = 3

EsoDoom.AotBlocks[0x1d310] = function(S)
        -- 0x0001d310 LW
        S.R14 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x0001d314 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0001d318 BEQ
        if S.R14 == S.R15 then S.pc = 0x1d334 else S.pc = 0x1d31c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d310] = 3

EsoDoom.AotBlocks[0x1d31c] = function(S)
        -- 0x0001d31c LUI
        S.R15 = 0x490000
        -- 0x0001d320 ADDI
        S.R15 = BitAnd((S.R15 + (-1084)), 0xFFFFFFFF)
        -- 0x0001d324 LHU
        do local a = S.R15 + (20); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R13 = h end
        -- 0x0001d328 SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001d32c SH
        do local a = S.R3 + (-540)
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
        -- 0x0001d330 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d31c] = 6

EsoDoom.AotBlocks[0x1d334] = function(S)
        -- 0x0001d334 LUI
        S.R15 = 0x490000
        -- 0x0001d338 ADDI
        S.R15 = BitAnd((S.R15 + (-1208)), 0xFFFFFFFF)
        -- 0x0001d33c LHU
        do local a = S.R15 + (20); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R13 = h end
        -- 0x0001d340 SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001d344 SH
        do local a = S.R3 + (-540)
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
        -- 0x0001d348 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d334] = 6

EsoDoom.AotBlocks[0x1d34c] = function(S)
        -- 0x0001d34c LW
        S.R6 = S.mem[(S.R3 + (-536))] or 0
        -- 0x0001d350 LUI
        S.R15 = 0x69000
        -- 0x0001d354 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001d358 ADDI
        S.R15 = BitAnd((S.R15 + (-436)), 0xFFFFFFFF)
        -- 0x0001d35c SW
        S.mem[(S.R3 + (-508))] = S.R6
        -- 0x0001d360 SW
        S.mem[(S.R3 + (-536))] = S.R14
        -- 0x0001d364 SW
        S.mem[(S.R3 + (-500))] = S.R14
        -- 0x0001d368 SW
        S.mem[(S.R3 + (-504))] = S.R15
        -- 0x0001d36c SW
        S.mem[(S.R3 + (-516))] = S.R0
        -- 0x0001d370 SW
        S.mem[(S.R3 + (-512))] = S.R0
        -- 0x0001d374 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d34c] = 11

EsoDoom.AotBlocks[0x1d378] = function(S)
        -- 0x0001d378 LW
        S.R11 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x0001d37c BNE
        if S.R11 ~= S.R0 then S.pc = 0x1d3a4 else S.pc = 0x1d380 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d378] = 2

EsoDoom.AotBlocks[0x1d380] = function(S)
        -- 0x0001d380 BNE
        if S.R10 ~= S.R0 then S.pc = 0x1d3fc else S.pc = 0x1d384 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d380] = 1

EsoDoom.AotBlocks[0x1d384] = function(S)
        -- 0x0001d384 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001d388 LUI
        S.R15 = 0x490000
        -- 0x0001d38c ADDI
        S.R15 = BitAnd((S.R15 + (-1208)), 0xFFFFFFFF)
        -- 0x0001d390 LH
        do local a = S.R15 + (20); local m = a % 4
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
        -- 0x0001d394 SW
        S.mem[(S.R3 + (-552))] = S.R10
        -- 0x0001d398 SH
        do local a = S.R3 + (-540)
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
        -- 0x0001d39c SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001d3a0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d384] = 8

EsoDoom.AotBlocks[0x1d388] = function(S)
        -- 0x0001d388 LUI
        S.R15 = 0x490000
        -- 0x0001d38c ADDI
        S.R15 = BitAnd((S.R15 + (-1208)), 0xFFFFFFFF)
        -- 0x0001d390 LH
        do local a = S.R15 + (20); local m = a % 4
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
        -- 0x0001d394 SW
        S.mem[(S.R3 + (-552))] = S.R10
        -- 0x0001d398 SH
        do local a = S.R3 + (-540)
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
        -- 0x0001d39c SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001d3a0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d388] = 7

EsoDoom.AotBlocks[0x1d3a4] = function(S)
        -- 0x0001d3a4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001d3a8 BNE
        if S.R11 ~= S.R15 then S.pc = 0x1d388 else S.pc = 0x1d3ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d3a4] = 2

EsoDoom.AotBlocks[0x1d3ac] = function(S)
        -- 0x0001d3ac ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001d3b0 BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1d388 else S.pc = 0x1d3b4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d3ac] = 2

EsoDoom.AotBlocks[0x1d3b4] = function(S)
        -- 0x0001d3b4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0001d3b8 LUI
        S.R10 = 0x69000
        -- 0x0001d3bc ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001d3c0 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0001d3c4 ADDI
        S.R12 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x0001d3c8 ADDI
        S.R10 = BitAnd((S.R10 + (-276)), 0xFFFFFFFF)
        -- 0x0001d3cc SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001d3d0 JAL
        S.R1 = 0x1d3d4
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x1d3b4] = 8

EsoDoom.AotBlocks[0x1d3d4] = function(S)
        -- 0x0001d3d4 LUI
        S.R15 = 0x490000
        -- 0x0001d3d8 ADDI
        S.R15 = BitAnd((S.R15 + (-1208)), 0xFFFFFFFF)
        -- 0x0001d3dc LH
        do local a = S.R15 + (20); local m = a % 4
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
        -- 0x0001d3e0 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001d3e4 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001d3e8 SW
        S.mem[(S.R3 + (-552))] = S.R10
        -- 0x0001d3ec SH
        do local a = S.R3 + (-540)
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
        -- 0x0001d3f0 SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001d3f4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001d3f8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d3d4] = 10

EsoDoom.AotBlocks[0x1d3fc] = function(S)
        -- 0x0001d3fc LUI
        S.R15 = 0x490000
        -- 0x0001d400 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001d404 ADDI
        S.R15 = BitAnd((S.R15 + (-1436)), 0xFFFFFFFF)
        -- 0x0001d408 LW
        S.R28 = S.mem[(S.R3 + (-536))] or 0
        -- 0x0001d40c LUI
        S.R14 = 0x69000
        -- 0x0001d410 SW
        S.mem[(S.R3 + (-536))] = S.R13
        -- 0x0001d414 LH
        do local a = S.R15 + (20); local m = a % 4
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
        -- 0x0001d418 ADDI
        S.R14 = BitAnd((S.R14 + (-368)), 0xFFFFFFFF)
        -- 0x0001d41c SW
        S.mem[(S.R3 + (-500))] = S.R13
        -- 0x0001d420 SW
        S.mem[(S.R3 + (-504))] = S.R14
        -- 0x0001d424 SW
        S.mem[(S.R3 + (-508))] = S.R28
        -- 0x0001d428 SW
        S.mem[(S.R3 + (-516))] = S.R0
        -- 0x0001d42c SW
        S.mem[(S.R3 + (-512))] = S.R0
        -- 0x0001d430 SH
        do local a = S.R3 + (-540)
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
        -- 0x0001d434 SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001d438 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d3fc] = 16

EsoDoom.AotBlocks[0x1d43c] = function(S)
        -- 0x0001d43c LW
        S.R14 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x0001d440 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0001d444 BLTU
        if S.R15 < S.R14 then S.pc = 0x1d46c else S.pc = 0x1d448 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d43c] = 3

EsoDoom.AotBlocks[0x1d448] = function(S)
        -- 0x0001d448 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x0001d44c ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001d450 BEQ
        if S.R14 == S.R15 then S.pc = 0x1d46c else S.pc = 0x1d454 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d448] = 3

EsoDoom.AotBlocks[0x1d454] = function(S)
        -- 0x0001d454 LUI
        S.R15 = 0x490000
        -- 0x0001d458 ADDI
        S.R15 = BitAnd((S.R15 + (-1480)), 0xFFFFFFFF)
        -- 0x0001d45c LH
        do local a = S.R15 + (20); local m = a % 4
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
        -- 0x0001d460 SH
        do local a = S.R3 + (-540)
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
        -- 0x0001d464 SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001d468 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d454] = 6

EsoDoom.AotBlocks[0x1d46c] = function(S)
        -- 0x0001d46c LUI
        S.R15 = 0x490000
        -- 0x0001d470 ADDI
        S.R15 = BitAnd((S.R15 + (-980)), 0xFFFFFFFF)
        -- 0x0001d474 LH
        do local a = S.R15 + (20); local m = a % 4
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
        -- 0x0001d478 SH
        do local a = S.R3 + (-540)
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
        -- 0x0001d47c SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001d480 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d46c] = 6

EsoDoom.AotBlocks[0x1d484] = function(S)
        -- 0x0001d484 LUI
        S.R10 = 0x69000
        -- 0x0001d488 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0001d48c ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001d490 ADDI
        S.R10 = BitAnd((S.R10 + (-228)), 0xFFFFFFFF)
        -- 0x0001d494 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0001d498 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0001d49c SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0001d4a0 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0001d4a4 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0001d4a8 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0001d4ac SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x0001d4b0 SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x0001d4b4 SW
        S.mem[(S.R2 + (4))] = S.R25
        -- 0x0001d4b8 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x0001d4bc SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x0001d4c0 JAL
        S.R1 = 0x1d4c4
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x1d484] = 16

EsoDoom.AotBlocks[0x1d4c4] = function(S)
        -- 0x0001d4c4 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001d4c8 ADDI
        S.R11 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0001d4cc ADDI
        S.R10 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x0001d4d0 JAL
        S.R1 = 0x1d4d4
        S.pc = 0x43fc0
        return
end
EsoDoom.AotBlockInsnCounts[0x1d4c4] = 4

EsoDoom.AotBlocks[0x1d4d4] = function(S)
        -- 0x0001d4d4 LW
        S.R14 = S.mem[(S.R3 + (-488))] or 0
        -- 0x0001d4d8 ADDI
        S.R15 = BitAnd((S.R3 + (-1812)), 0xFFFFFFFF)
        -- 0x0001d4dc SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0001d4e0 LUI
        S.R20 = 0x490000
        -- 0x0001d4e4 ADDI
        S.R20 = BitAnd((S.R20 + (-1392)), 0xFFFFFFFF)
        -- 0x0001d4e8 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001d4ec LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001d4f0 LH
        do local a = S.R20 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R8 = h end
        -- 0x0001d4f4 LH
        do local a = S.R20 + (18); local m = a % 4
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
        -- 0x0001d4f8 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001d4fc JAL
        S.R1 = 0x1d500
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x1d4d4] = 11

EsoDoom.AotBlocks[0x1d500] = function(S)
        -- 0x0001d500 ADDI
        S.R8 = BitAnd((S.R8 + (175)), 0xFFFFFFFF)
        -- 0x0001d504 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001d508 ADDI
        S.R11 = BitAnd((S.R9 + (32)), 0xFFFFFFFF)
        -- 0x0001d50c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001d510 JAL
        S.R1 = 0x1d514
        S.pc = 0x43fc0
        return
end
EsoDoom.AotBlockInsnCounts[0x1d500] = 5

EsoDoom.AotBlocks[0x1d514] = function(S)
        -- 0x0001d514 LW
        S.R14 = S.mem[(S.R3 + (-1400))] or 0
        -- 0x0001d518 ADDI
        S.R15 = BitAnd((S.R3 + (-1820)), 0xFFFFFFFF)
        -- 0x0001d51c SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0001d520 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001d524 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001d528 LH
        do local a = S.R20 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R8 = h end
        -- 0x0001d52c LH
        do local a = S.R20 + (18); local m = a % 4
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
        -- 0x0001d530 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001d534 JAL
        S.R1 = 0x1d538
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x1d514] = 9

EsoDoom.AotBlocks[0x1d538] = function(S)
        -- 0x0001d538 ADDI
        S.R8 = BitAnd((S.R8 + (120)), 0xFFFFFFFF)
        -- 0x0001d53c ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001d540 ADDI
        S.R11 = BitAnd((S.R9 + (16)), 0xFFFFFFFF)
        -- 0x0001d544 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001d548 JAL
        S.R1 = 0x1d54c
        S.pc = 0x43fc0
        return
end
EsoDoom.AotBlockInsnCounts[0x1d538] = 5

EsoDoom.AotBlocks[0x1d54c] = function(S)
        -- 0x0001d54c LH
        do local a = S.R20 + (18); local m = a % 4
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
        -- 0x0001d550 LH
        do local a = S.R20 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R19 = h end
        -- 0x0001d554 LUI
        S.R24 = 0x69000
        -- 0x0001d558 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001d55c ADDI
        S.R10 = BitAnd((S.R24 + (-216)), 0xFFFFFFFF)
        -- 0x0001d560 LW
        S.R23 = S.mem[(S.R3 + (-1396))] or 0
        -- 0x0001d564 ADDI
        S.R18 = BitAnd((S.R18 + (96)), 0xFFFFFFFF)
        -- 0x0001d568 JAL
        S.R1 = 0x1d56c
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x1d54c] = 8

EsoDoom.AotBlocks[0x1d56c] = function(S)
        -- 0x0001d56c ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001d570 ADDI
        S.R25 = BitAnd((S.R19 + (8)), 0xFFFFFFFF)
        -- 0x0001d574 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001d578 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001d57c LUI
        S.R9 = 0x69000
        -- 0x0001d580 JAL
        S.R1 = 0x1d584
        S.pc = 0x43fc0
        return
end
EsoDoom.AotBlockInsnCounts[0x1d56c] = 6

EsoDoom.AotBlocks[0x1d584] = function(S)
        -- 0x0001d584 ADDI
        S.R19 = BitAnd((S.R19 + (88)), 0xFFFFFFFF)
        -- 0x0001d588 ADDI
        S.R8 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0001d58c ADDI
        S.R9 = BitAnd((S.R9 + (-204)), 0xFFFFFFFF)
        -- 0x0001d590 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001d594 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001d598 JAL
        S.R1 = 0x1d59c
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x1d584] = 6

EsoDoom.AotBlocks[0x1d590] = function(S)
        -- 0x0001d590 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001d594 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001d598 JAL
        S.R1 = 0x1d59c
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x1d590] = 3

EsoDoom.AotBlocks[0x1d59c] = function(S)
        -- 0x0001d59c ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001d5a0 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001d5a4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001d5a8 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0001d5ac JAL
        S.R1 = 0x1d5b0
        S.pc = 0x43fc0
        return
end
EsoDoom.AotBlockInsnCounts[0x1d59c] = 5

EsoDoom.AotBlocks[0x1d5b0] = function(S)
        -- 0x0001d5b0 BNE
        if S.R8 ~= S.R19 then S.pc = 0x1d590 else S.pc = 0x1d5b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d5b0] = 1

EsoDoom.AotBlocks[0x1d5b4] = function(S)
        -- 0x0001d5b4 LUI
        S.R22 = 0x69000
        -- 0x0001d5b8 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001d5bc ADDI
        S.R10 = BitAnd((S.R22 + (-192)), 0xFFFFFFFF)
        -- 0x0001d5c0 JAL
        S.R1 = 0x1d5c4
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x1d5b4] = 4

EsoDoom.AotBlocks[0x1d5c4] = function(S)
        -- 0x0001d5c4 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001d5c8 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001d5cc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001d5d0 JAL
        S.R1 = 0x1d5d4
        S.pc = 0x43fc0
        return
end
EsoDoom.AotBlockInsnCounts[0x1d5c4] = 4

EsoDoom.AotBlocks[0x1d5d4] = function(S)
        -- 0x0001d5d4 LUI
        S.R21 = 0x69000
        -- 0x0001d5d8 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001d5dc ADDI
        S.R10 = BitAnd((S.R21 + (-180)), 0xFFFFFFFF)
        -- 0x0001d5e0 JAL
        S.R1 = 0x1d5e4
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x1d5d4] = 4

EsoDoom.AotBlocks[0x1d5e4] = function(S)
        -- 0x0001d5e4 SLLI
        S.R23 = BitAnd((S.R23 * 8), 0xFFFFFFFF)
        -- 0x0001d5e8 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001d5ec ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001d5f0 ADD
        S.R10 = BitAnd((S.R23 + S.R25), 0xFFFFFFFF)
        -- 0x0001d5f4 JAL
        S.R1 = 0x1d5f8
        S.pc = 0x43fc0
        return
end
EsoDoom.AotBlockInsnCounts[0x1d5e4] = 5

EsoDoom.AotBlocks[0x1d5f8] = function(S)
        -- 0x0001d5f8 LH
        do local a = S.R20 + (18); local m = a % 4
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
        -- 0x0001d5fc LH
        do local a = S.R20 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R19 = h end
        -- 0x0001d600 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001d604 ADDI
        S.R10 = BitAnd((S.R24 + (-216)), 0xFFFFFFFF)
        -- 0x0001d608 LW
        S.R20 = S.mem[(S.R3 + (-492))] or 0
        -- 0x0001d60c ADDI
        S.R18 = BitAnd((S.R18 + (64)), 0xFFFFFFFF)
        -- 0x0001d610 JAL
        S.R1 = 0x1d614
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x1d5f8] = 7

EsoDoom.AotBlocks[0x1d614] = function(S)
        -- 0x0001d614 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001d618 ADDI
        S.R23 = BitAnd((S.R19 + (8)), 0xFFFFFFFF)
        -- 0x0001d61c ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001d620 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001d624 JAL
        S.R1 = 0x1d628
        S.pc = 0x43fc0
        return
end
EsoDoom.AotBlockInsnCounts[0x1d614] = 5

EsoDoom.AotBlocks[0x1d628] = function(S)
        -- 0x0001d628 ADDI
        S.R19 = BitAnd((S.R19 + (80)), 0xFFFFFFFF)
        -- 0x0001d62c ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0001d630 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001d634 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001d638 JAL
        S.R1 = 0x1d63c
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x1d628] = 5

EsoDoom.AotBlocks[0x1d630] = function(S)
        -- 0x0001d630 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001d634 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001d638 JAL
        S.R1 = 0x1d63c
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x1d630] = 3

EsoDoom.AotBlocks[0x1d63c] = function(S)
        -- 0x0001d63c ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001d640 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001d644 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001d648 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0001d64c JAL
        S.R1 = 0x1d650
        S.pc = 0x43fc0
        return
end
EsoDoom.AotBlockInsnCounts[0x1d63c] = 5

EsoDoom.AotBlocks[0x1d650] = function(S)
        -- 0x0001d650 BNE
        if S.R8 ~= S.R19 then S.pc = 0x1d630 else S.pc = 0x1d654 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d650] = 1

EsoDoom.AotBlocks[0x1d654] = function(S)
        -- 0x0001d654 ADDI
        S.R10 = BitAnd((S.R22 + (-192)), 0xFFFFFFFF)
        -- 0x0001d658 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001d65c JAL
        S.R1 = 0x1d660
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x1d654] = 3

EsoDoom.AotBlocks[0x1d660] = function(S)
        -- 0x0001d660 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001d664 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001d668 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001d66c JAL
        S.R1 = 0x1d670
        S.pc = 0x43fc0
        return
end
EsoDoom.AotBlockInsnCounts[0x1d660] = 4

EsoDoom.AotBlocks[0x1d670] = function(S)
        -- 0x0001d670 ADDI
        S.R10 = BitAnd((S.R21 + (-180)), 0xFFFFFFFF)
        -- 0x0001d674 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001d678 JAL
        S.R1 = 0x1d67c
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x1d670] = 3

EsoDoom.AotBlocks[0x1d67c] = function(S)
        -- 0x0001d67c SLLI
        S.R20 = BitAnd((S.R20 * 8), 0xFFFFFFFF)
        -- 0x0001d680 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0001d684 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001d688 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0001d68c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001d690 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001d694 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001d698 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001d69c LW
        S.R25 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001d6a0 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001d6a4 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001d6a8 ADD
        S.R10 = BitAnd((S.R20 + S.R23), 0xFFFFFFFF)
        -- 0x0001d6ac LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0001d6b0 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001d6b4 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001d6b8 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0001d6bc JAL
        S.pc = 0x43fc0
        return
end
EsoDoom.AotBlockInsnCounts[0x1d67c] = 17

EsoDoom.AotBlocks[0x1d6c0] = function(S)
        -- 0x0001d6c0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d6c0] = 1

EsoDoom.AotBlocks[0x1d6c4] = function(S)
        -- 0x0001d6c4 LW
        S.R15 = S.mem[(S.R3 + (-1616))] or 0
        -- 0x0001d6c8 BNE
        if S.R15 ~= S.R10 then S.pc = 0x1d6d8 else S.pc = 0x1d6cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d6c4] = 2

EsoDoom.AotBlocks[0x1d6cc] = function(S)
        -- 0x0001d6cc LW
        S.R15 = S.mem[(S.R3 + (-772))] or 0
        -- 0x0001d6d0 BEQ
        if S.R15 == S.R0 then S.pc = 0x1d6dc else S.pc = 0x1d6d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d6cc] = 2

EsoDoom.AotBlocks[0x1d6d4] = function(S)
        -- 0x0001d6d4 JAL
        S.pc = 0x1bb40
        return
end
EsoDoom.AotBlockInsnCounts[0x1d6d4] = 1

EsoDoom.AotBlocks[0x1d6d8] = function(S)
        -- 0x0001d6d8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d6d8] = 1

EsoDoom.AotBlocks[0x1d6dc] = function(S)
        -- 0x0001d6dc ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001d6e0 ADDI
        S.R10 = BitAnd((S.R0 + (105)), 0xFFFFFFFF)
        -- 0x0001d6e4 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001d6e8 JAL
        S.R1 = 0x1d6ec
        S.pc = 0x1c104
        return
end
EsoDoom.AotBlockInsnCounts[0x1d6dc] = 4

EsoDoom.AotBlocks[0x1d6ec] = function(S)
        -- 0x0001d6ec LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001d6f0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001d6f4 JAL
        S.pc = 0x1bb40
        return
end
EsoDoom.AotBlockInsnCounts[0x1d6ec] = 3

EsoDoom.AotBlocks[0x1d6f8] = function(S)
        -- 0x0001d6f8 LW
        S.R15 = S.mem[(S.R3 + (-1616))] or 0
        -- 0x0001d6fc BEQ
        if S.R15 == S.R10 then S.pc = 0x1d704 else S.pc = 0x1d700 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d6f8] = 2

EsoDoom.AotBlocks[0x1d700] = function(S)
        -- 0x0001d700 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d700] = 1

EsoDoom.AotBlocks[0x1d704] = function(S)
        -- 0x0001d704 LW
        S.R10 = S.mem[(S.R3 + (-496))] or 0
        -- 0x0001d708 ADDI
        S.R2 = BitAnd((S.R2 + (-272)), 0xFFFFFFFF)
        -- 0x0001d70c SW
        S.mem[(S.R2 + (268))] = S.R1
        -- 0x0001d710 JAL
        S.R1 = 0x1d714
        S.pc = 0x2db8c
        return
end
EsoDoom.AotBlockInsnCounts[0x1d704] = 4

EsoDoom.AotBlocks[0x1d714] = function(S)
        -- 0x0001d714 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001d718 ADDI
        S.R12 = BitAnd((S.R0 + (256)), 0xFFFFFFFF)
        -- 0x0001d71c ADDI
        S.R10 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x0001d720 JAL
        S.R1 = 0x1d724
        S.pc = 0x1f388
        return
end
EsoDoom.AotBlockInsnCounts[0x1d714] = 4

EsoDoom.AotBlocks[0x1d724] = function(S)
        -- 0x0001d724 ADDI
        S.R10 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x0001d728 JAL
        S.R1 = 0x1d72c
        S.pc = 0x18790
        return
end
EsoDoom.AotBlockInsnCounts[0x1d724] = 2

EsoDoom.AotBlocks[0x1d72c] = function(S)
        -- 0x0001d72c LW
        S.R1 = S.mem[(S.R2 + (268))] or 0
        -- 0x0001d730 SW
        S.mem[(S.R3 + (-536))] = S.R0
        -- 0x0001d734 ADDI
        S.R2 = BitAnd((S.R2 + (272)), 0xFFFFFFFF)
        -- 0x0001d738 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d72c] = 4

EsoDoom.AotBlocks[0x1d73c] = function(S)
        -- 0x0001d73c LUI
        S.R10 = 0x69000
        -- 0x0001d740 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x0001d744 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001d748 ADDI
        S.R10 = BitAnd((S.R10 + (-168)), 0xFFFFFFFF)
        -- 0x0001d74c SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x0001d750 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x0001d754 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x0001d758 SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x0001d75c SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x0001d760 SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x0001d764 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x0001d768 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x0001d76c SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x0001d770 SW
        S.mem[(S.R2 + (24))] = S.R24
        -- 0x0001d774 SW
        S.mem[(S.R2 + (20))] = S.R25
        -- 0x0001d778 SW
        S.mem[(S.R2 + (16))] = S.R26
        -- 0x0001d77c SW
        S.mem[(S.R2 + (12))] = S.R27
        -- 0x0001d780 JAL
        S.R1 = 0x1d784
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x1d73c] = 18

EsoDoom.AotBlocks[0x1d784] = function(S)
        -- 0x0001d784 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001d788 ADDI
        S.R11 = BitAnd((S.R0 + (28)), 0xFFFFFFFF)
        -- 0x0001d78c ADDI
        S.R10 = BitAnd((S.R0 + (72)), 0xFFFFFFFF)
        -- 0x0001d790 LUI
        S.R22 = 0x499000
        -- 0x0001d794 LUI
        S.R23 = 0x490000
        -- 0x0001d798 LUI
        S.R9 = 0x47c000
        -- 0x0001d79c LUI
        S.R20 = 0x499000
        -- 0x0001d7a0 JAL
        S.R1 = 0x1d7a4
        S.pc = 0x43fc0
        return
end
EsoDoom.AotBlockInsnCounts[0x1d784] = 8

EsoDoom.AotBlocks[0x1d7a4] = function(S)
        -- 0x0001d7a4 ADDI
        S.R22 = BitAnd((S.R22 + (-1195)), 0xFFFFFFFF)
        -- 0x0001d7a8 ADDI
        S.R23 = BitAnd((S.R23 + (-1728)), 0xFFFFFFFF)
        -- 0x0001d7ac ADDI
        S.R9 = BitAnd((S.R9 + (1657)), 0xFFFFFFFF)
        -- 0x0001d7b0 ADDI
        S.R20 = BitAnd((S.R20 + (-1732)), 0xFFFFFFFF)
        -- 0x0001d7b4 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001d7b8 LH
        do local a = S.R23 + (18); local m = a % 4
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
        -- 0x0001d7bc LUI
        S.R15 = 0x69000
        -- 0x0001d7c0 LH
        do local a = S.R23 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R8 = h end
        -- 0x0001d7c4 ADDI
        S.R10 = BitAnd((S.R15 + (-160)), 0xFFFFFFFF)
        -- 0x0001d7c8 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001d7cc ADD
        S.R18 = BitAnd((S.R18 + S.R21), 0xFFFFFFFF)
        -- 0x0001d7d0 JAL
        S.R1 = 0x1d7d4
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x1d7a4] = 12

EsoDoom.AotBlocks[0x1d7b8] = function(S)
        -- 0x0001d7b8 LH
        do local a = S.R23 + (18); local m = a % 4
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
        -- 0x0001d7bc LUI
        S.R15 = 0x69000
        -- 0x0001d7c0 LH
        do local a = S.R23 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R8 = h end
        -- 0x0001d7c4 ADDI
        S.R10 = BitAnd((S.R15 + (-160)), 0xFFFFFFFF)
        -- 0x0001d7c8 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001d7cc ADD
        S.R18 = BitAnd((S.R18 + S.R21), 0xFFFFFFFF)
        -- 0x0001d7d0 JAL
        S.R1 = 0x1d7d4
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x1d7b8] = 7

EsoDoom.AotBlocks[0x1d7d4] = function(S)
        -- 0x0001d7d4 ADDI
        S.R18 = BitAnd((S.R18 + (7)), 0xFFFFFFFF)
        -- 0x0001d7d8 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001d7dc ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001d7e0 ADDI
        S.R10 = BitAnd((S.R8 + (-8)), 0xFFFFFFFF)
        -- 0x0001d7e4 JAL
        S.R1 = 0x1d7e8
        S.pc = 0x43fc0
        return
end
EsoDoom.AotBlockInsnCounts[0x1d7d4] = 5

EsoDoom.AotBlocks[0x1d7e8] = function(S)
        -- 0x0001d7e8 LUI
        S.R15 = 0x69000
        -- 0x0001d7ec ADDI
        S.R27 = BitAnd((S.R8 + (192)), 0xFFFFFFFF)
        -- 0x0001d7f0 ADDI
        S.R19 = BitAnd((S.R15 + (-148)), 0xFFFFFFFF)
        -- 0x0001d7f4 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001d7f8 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001d7fc JAL
        S.R1 = 0x1d800
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x1d7e8] = 6

EsoDoom.AotBlocks[0x1d7f4] = function(S)
        -- 0x0001d7f4 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001d7f8 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001d7fc JAL
        S.R1 = 0x1d800
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x1d7f4] = 3

EsoDoom.AotBlocks[0x1d800] = function(S)
        -- 0x0001d800 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001d804 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001d808 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001d80c ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0001d810 JAL
        S.R1 = 0x1d814
        S.pc = 0x43fc0
        return
end
EsoDoom.AotBlockInsnCounts[0x1d800] = 5

EsoDoom.AotBlocks[0x1d814] = function(S)
        -- 0x0001d814 BNE
        if S.R8 ~= S.R27 then S.pc = 0x1d7f4 else S.pc = 0x1d818 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d814] = 1

EsoDoom.AotBlocks[0x1d818] = function(S)
        -- 0x0001d818 LUI
        S.R15 = 0x69000
        -- 0x0001d81c ADDI
        S.R10 = BitAnd((S.R15 + (-136)), 0xFFFFFFFF)
        -- 0x0001d820 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001d824 JAL
        S.R1 = 0x1d828
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x1d818] = 4

EsoDoom.AotBlocks[0x1d828] = function(S)
        -- 0x0001d828 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001d82c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001d830 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001d834 JAL
        S.R1 = 0x1d838
        S.pc = 0x43fc0
        return
end
EsoDoom.AotBlockInsnCounts[0x1d828] = 4

EsoDoom.AotBlocks[0x1d838] = function(S)
        -- 0x0001d838 LBU
        do local a = S.R22 + (-1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001d83c ADDI
        S.R26 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0001d840 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001d844 BEQ
        if S.R15 == S.R0 then S.pc = 0x1d8ec else S.pc = 0x1d848 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d838] = 4

EsoDoom.AotBlocks[0x1d848] = function(S)
        -- 0x0001d848 LH
        do local a = S.R23 + (16); local m = a % 4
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
        -- 0x0001d84c LH
        do local a = S.R23 + (18); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R17 = h end
        -- 0x0001d850 ADDI
        S.R25 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0001d854 ADDI
        S.R29 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0001d858 ADD
        S.R24 = BitAnd((S.R17 + S.R21), 0xFFFFFFFF)
        -- 0x0001d85c ADDI
        S.R19 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001d860 ADDI
        S.R18 = BitAnd((S.R0 + (62)), 0xFFFFFFFF)
        -- 0x0001d864 JAL
        S.pc = 0x1d8a4
        return
end
EsoDoom.AotBlockInsnCounts[0x1d848] = 8

EsoDoom.AotBlocks[0x1d868] = function(S)
        -- 0x0001d868 LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001d86c LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001d870 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001d874 SLLI
        S.R8 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0001d878 OR
        S.R8 = BitAnd(EsoDoom.BitOr(S.R8, S.R14), 0xFFFFFFFF)
        -- 0x0001d87c SLLI
        S.R8 = BitAnd((S.R8 * 65536), 0xFFFFFFFF)
        -- 0x0001d880 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x0001d884 ADD
        S.R8 = BitAnd((S.R8 + S.R29), 0xFFFFFFFF)
        -- 0x0001d888 BLT
        do local a = S.R6; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1d8ec else S.pc = 0x1d88c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d868] = 9

EsoDoom.AotBlocks[0x1d88c] = function(S)
        -- 0x0001d88c JAL
        S.R1 = 0x1d890
        S.pc = 0x43fc0
        return
end
EsoDoom.AotBlockInsnCounts[0x1d88c] = 1

EsoDoom.AotBlocks[0x1d890] = function(S)
        -- 0x0001d890 ADDI
        S.R29 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001d894 LBU
        do local a = S.R26 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001d898 ADDI
        S.R26 = BitAnd((S.R26 + (1)), 0xFFFFFFFF)
        -- 0x0001d89c ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001d8a0 BEQ
        if S.R15 == S.R0 then S.pc = 0x1d8ec else S.pc = 0x1d8a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d890] = 5

EsoDoom.AotBlocks[0x1d894] = function(S)
        -- 0x0001d894 LBU
        do local a = S.R26 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001d898 ADDI
        S.R26 = BitAnd((S.R26 + (1)), 0xFFFFFFFF)
        -- 0x0001d89c ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001d8a0 BEQ
        if S.R15 == S.R0 then S.pc = 0x1d8ec else S.pc = 0x1d8a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d894] = 4

EsoDoom.AotBlocks[0x1d8a4] = function(S)
        -- 0x0001d8a4 ADD
        S.R13 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x0001d8a8 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0001d8ac ADDI
        S.R10 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x0001d8b0 ADDI
        S.R6 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x0001d8b4 BEQ
        if S.R15 == S.R25 then S.pc = 0x1d938 else S.pc = 0x1d8b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d8a4] = 5

EsoDoom.AotBlocks[0x1d8b8] = function(S)
        -- 0x0001d8b8 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001d8bc ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x3)
        -- 0x0001d8c0 BNE
        if S.R13 ~= S.R19 then S.pc = 0x1d8c8 else S.pc = 0x1d8c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d8b8] = 3

EsoDoom.AotBlocks[0x1d8c4] = function(S)
        -- 0x0001d8c4 ADDI
        S.R14 = BitAnd((S.R15 + (-32)), 0xFFFFFFFF)
        -- 0x0001d8c8 ADDI
        S.R15 = BitAnd((S.R14 + (-33)), 0xFFFFFFFF)
        -- 0x0001d8cc SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001d8d0 ADD
        S.R14 = BitAnd((S.R20 + S.R14), 0xFFFFFFFF)
        -- 0x0001d8d4 BGEU
        if S.R18 >= S.R15 then S.pc = 0x1d868 else S.pc = 0x1d8d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d8c4] = 5

EsoDoom.AotBlocks[0x1d8c8] = function(S)
        -- 0x0001d8c8 ADDI
        S.R15 = BitAnd((S.R14 + (-33)), 0xFFFFFFFF)
        -- 0x0001d8cc SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001d8d0 ADD
        S.R14 = BitAnd((S.R20 + S.R14), 0xFFFFFFFF)
        -- 0x0001d8d4 BGEU
        if S.R18 >= S.R15 then S.pc = 0x1d868 else S.pc = 0x1d8d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d8c8] = 4

EsoDoom.AotBlocks[0x1d8d8] = function(S)
        -- 0x0001d8d8 LBU
        do local a = S.R26 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001d8dc ADDI
        S.R26 = BitAnd((S.R26 + (1)), 0xFFFFFFFF)
        -- 0x0001d8e0 ADDI
        S.R29 = BitAnd((S.R29 + (4)), 0xFFFFFFFF)
        -- 0x0001d8e4 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001d8e8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1d8a4 else S.pc = 0x1d8ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d8d8] = 5

EsoDoom.AotBlocks[0x1d8ec] = function(S)
        -- 0x0001d8ec ADDI
        S.R21 = BitAnd((S.R21 + (16)), 0xFFFFFFFF)
        -- 0x0001d8f0 ADDI
        S.R15 = BitAnd((S.R0 + (96)), 0xFFFFFFFF)
        -- 0x0001d8f4 ADDI
        S.R22 = BitAnd((S.R22 + (24)), 0xFFFFFFFF)
        -- 0x0001d8f8 BNE
        if S.R21 ~= S.R15 then S.pc = 0x1d7b8 else S.pc = 0x1d8fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d8ec] = 4

EsoDoom.AotBlocks[0x1d8fc] = function(S)
        -- 0x0001d8fc LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0001d900 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0001d904 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x0001d908 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x0001d90c LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001d910 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x0001d914 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x0001d918 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x0001d91c LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001d920 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001d924 LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001d928 LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001d92c LW
        S.R27 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001d930 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0001d934 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d8fc] = 15

EsoDoom.AotBlocks[0x1d938] = function(S)
        -- 0x0001d938 ADDI
        S.R24 = BitAnd((S.R24 + (12)), 0xFFFFFFFF)
        -- 0x0001d93c ADDI
        S.R29 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0001d940 JAL
        S.pc = 0x1d894
        return
end
EsoDoom.AotBlockInsnCounts[0x1d938] = 3

EsoDoom.AotBlocks[0x1d940] = function(S)
        -- 0x0001d940 JAL
        S.pc = 0x1d894
        return
end
EsoDoom.AotBlockInsnCounts[0x1d940] = 1

EsoDoom.AotBlocks[0x1d944] = function(S)
        -- 0x0001d944 LUI
        S.R10 = 0x69000
        -- 0x0001d948 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x0001d94c ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001d950 ADDI
        S.R10 = BitAnd((S.R10 + (-124)), 0xFFFFFFFF)
        -- 0x0001d954 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x0001d958 SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x0001d95c SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x0001d960 SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x0001d964 SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x0001d968 SW
        S.mem[(S.R2 + (40))] = S.R24
        -- 0x0001d96c SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x0001d970 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x0001d974 SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x0001d978 SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x0001d97c SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x0001d980 SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x0001d984 SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x0001d988 JAL
        S.R1 = 0x1d98c
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x1d944] = 18

EsoDoom.AotBlocks[0x1d98c] = function(S)
        -- 0x0001d98c ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001d990 ADDI
        S.R11 = BitAnd((S.R0 + (28)), 0xFFFFFFFF)
        -- 0x0001d994 ADDI
        S.R10 = BitAnd((S.R0 + (72)), 0xFFFFFFFF)
        -- 0x0001d998 JAL
        S.R1 = 0x1d99c
        S.pc = 0x43fc0
        return
end
EsoDoom.AotBlockInsnCounts[0x1d98c] = 4

EsoDoom.AotBlocks[0x1d99c] = function(S)
        -- 0x0001d99c LUI
        S.R15 = 0x499000
        -- 0x0001d9a0 ADDI
        S.R15 = BitAnd((S.R15 + (-1196)), 0xFFFFFFFF)
        -- 0x0001d9a4 LUI
        S.R23 = 0x490000
        -- 0x0001d9a8 LUI
        S.R20 = 0x47c000
        -- 0x0001d9ac LUI
        S.R21 = 0x499000
        -- 0x0001d9b0 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0001d9b4 ADDI
        S.R24 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001d9b8 ADDI
        S.R23 = BitAnd((S.R23 + (-1728)), 0xFFFFFFFF)
        -- 0x0001d9bc ADDI
        S.R20 = BitAnd((S.R20 + (1657)), 0xFFFFFFFF)
        -- 0x0001d9c0 ADDI
        S.R21 = BitAnd((S.R21 + (-1732)), 0xFFFFFFFF)
        -- 0x0001d9c4 ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001d9c8 LH
        do local a = S.R23 + (18); local m = a % 4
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
        -- 0x0001d9cc LUI
        S.R15 = 0x69000
        -- 0x0001d9d0 LH
        do local a = S.R23 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R8 = h end
        -- 0x0001d9d4 ADDI
        S.R10 = BitAnd((S.R15 + (-160)), 0xFFFFFFFF)
        -- 0x0001d9d8 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001d9dc ADD
        S.R9 = BitAnd((S.R9 + S.R22), 0xFFFFFFFF)
        -- 0x0001d9e0 JAL
        S.R1 = 0x1d9e4
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x1d99c] = 18

EsoDoom.AotBlocks[0x1d9c8] = function(S)
        -- 0x0001d9c8 LH
        do local a = S.R23 + (18); local m = a % 4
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
        -- 0x0001d9cc LUI
        S.R15 = 0x69000
        -- 0x0001d9d0 LH
        do local a = S.R23 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R8 = h end
        -- 0x0001d9d4 ADDI
        S.R10 = BitAnd((S.R15 + (-160)), 0xFFFFFFFF)
        -- 0x0001d9d8 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001d9dc ADD
        S.R9 = BitAnd((S.R9 + S.R22), 0xFFFFFFFF)
        -- 0x0001d9e0 JAL
        S.R1 = 0x1d9e4
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x1d9c8] = 7

EsoDoom.AotBlocks[0x1d9e4] = function(S)
        -- 0x0001d9e4 ADDI
        S.R9 = BitAnd((S.R9 + (7)), 0xFFFFFFFF)
        -- 0x0001d9e8 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001d9ec ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001d9f0 ADDI
        S.R10 = BitAnd((S.R8 + (-8)), 0xFFFFFFFF)
        -- 0x0001d9f4 JAL
        S.R1 = 0x1d9f8
        S.pc = 0x43fc0
        return
end
EsoDoom.AotBlockInsnCounts[0x1d9e4] = 5

EsoDoom.AotBlocks[0x1d9f8] = function(S)
        -- 0x0001d9f8 LUI
        S.R15 = 0x69000
        -- 0x0001d9fc ADDI
        S.R19 = BitAnd((S.R8 + (192)), 0xFFFFFFFF)
        -- 0x0001da00 ADDI
        S.R18 = BitAnd((S.R15 + (-148)), 0xFFFFFFFF)
        -- 0x0001da04 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001da08 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001da0c JAL
        S.R1 = 0x1da10
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x1d9f8] = 6

EsoDoom.AotBlocks[0x1da04] = function(S)
        -- 0x0001da04 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001da08 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001da0c JAL
        S.R1 = 0x1da10
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x1da04] = 3

EsoDoom.AotBlocks[0x1da10] = function(S)
        -- 0x0001da10 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001da14 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001da18 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001da1c ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0001da20 JAL
        S.R1 = 0x1da24
        S.pc = 0x43fc0
        return
end
EsoDoom.AotBlockInsnCounts[0x1da10] = 5

EsoDoom.AotBlocks[0x1da24] = function(S)
        -- 0x0001da24 BNE
        if S.R8 ~= S.R19 then S.pc = 0x1da04 else S.pc = 0x1da28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1da24] = 1

EsoDoom.AotBlocks[0x1da28] = function(S)
        -- 0x0001da28 LUI
        S.R15 = 0x69000
        -- 0x0001da2c ADDI
        S.R10 = BitAnd((S.R15 + (-136)), 0xFFFFFFFF)
        -- 0x0001da30 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001da34 JAL
        S.R1 = 0x1da38
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x1da28] = 4

EsoDoom.AotBlocks[0x1da38] = function(S)
        -- 0x0001da38 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001da3c ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001da40 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001da44 JAL
        S.R1 = 0x1da48
        S.pc = 0x43fc0
        return
end
EsoDoom.AotBlockInsnCounts[0x1da38] = 4

EsoDoom.AotBlocks[0x1da48] = function(S)
        -- 0x0001da48 LBU
        do local a = S.R24 + (-1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001da4c ADDI
        S.R27 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0001da50 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001da54 BEQ
        if S.R15 == S.R0 then S.pc = 0x1dafc else S.pc = 0x1da58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1da48] = 4

EsoDoom.AotBlocks[0x1da58] = function(S)
        -- 0x0001da58 LH
        do local a = S.R23 + (16); local m = a % 4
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
        -- 0x0001da5c LH
        do local a = S.R23 + (18); local m = a % 4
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
        -- 0x0001da60 ADDI
        S.R26 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0001da64 ADDI
        S.R28 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001da68 ADD
        S.R25 = BitAnd((S.R16 + S.R22), 0xFFFFFFFF)
        -- 0x0001da6c ADDI
        S.R9 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001da70 ADDI
        S.R8 = BitAnd((S.R0 + (62)), 0xFFFFFFFF)
        -- 0x0001da74 JAL
        S.pc = 0x1dab4
        return
end
EsoDoom.AotBlockInsnCounts[0x1da58] = 8

EsoDoom.AotBlocks[0x1da78] = function(S)
        -- 0x0001da78 LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001da7c LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001da80 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001da84 SLLI
        S.R19 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0001da88 OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R19, S.R14), 0xFFFFFFFF)
        -- 0x0001da8c SLLI
        S.R19 = BitAnd((S.R19 * 65536), 0xFFFFFFFF)
        -- 0x0001da90 SRAI
        S.R19 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 16), 0xFFFFFFFF)
        -- 0x0001da94 ADD
        S.R19 = BitAnd((S.R19 + S.R28), 0xFFFFFFFF)
        -- 0x0001da98 BLT
        do local a = S.R17; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1dafc else S.pc = 0x1da9c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1da78] = 9

EsoDoom.AotBlocks[0x1da9c] = function(S)
        -- 0x0001da9c JAL
        S.R1 = 0x1daa0
        S.pc = 0x43fc0
        return
end
EsoDoom.AotBlockInsnCounts[0x1da9c] = 1

EsoDoom.AotBlocks[0x1daa0] = function(S)
        -- 0x0001daa0 ADDI
        S.R28 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001daa4 LBU
        do local a = S.R27 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001daa8 ADDI
        S.R27 = BitAnd((S.R27 + (1)), 0xFFFFFFFF)
        -- 0x0001daac ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001dab0 BEQ
        if S.R15 == S.R0 then S.pc = 0x1dafc else S.pc = 0x1dab4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1daa0] = 5

EsoDoom.AotBlocks[0x1daa4] = function(S)
        -- 0x0001daa4 LBU
        do local a = S.R27 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001daa8 ADDI
        S.R27 = BitAnd((S.R27 + (1)), 0xFFFFFFFF)
        -- 0x0001daac ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001dab0 BEQ
        if S.R15 == S.R0 then S.pc = 0x1dafc else S.pc = 0x1dab4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1daa4] = 4

EsoDoom.AotBlocks[0x1dab4] = function(S)
        -- 0x0001dab4 ADD
        S.R12 = BitAnd((S.R20 + S.R15), 0xFFFFFFFF)
        -- 0x0001dab8 ADDI
        S.R11 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0001dabc ADDI
        S.R10 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0001dac0 ADDI
        S.R17 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x0001dac4 BEQ
        if S.R15 == S.R26 then S.pc = 0x1db50 else S.pc = 0x1dac8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dab4] = 5

EsoDoom.AotBlocks[0x1dac8] = function(S)
        -- 0x0001dac8 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001dacc ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x3)
        -- 0x0001dad0 BNE
        if S.R12 ~= S.R9 then S.pc = 0x1dad8 else S.pc = 0x1dad4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dac8] = 3

EsoDoom.AotBlocks[0x1dad4] = function(S)
        -- 0x0001dad4 ADDI
        S.R14 = BitAnd((S.R15 + (-32)), 0xFFFFFFFF)
        -- 0x0001dad8 ADDI
        S.R15 = BitAnd((S.R14 + (-33)), 0xFFFFFFFF)
        -- 0x0001dadc SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001dae0 ADD
        S.R14 = BitAnd((S.R21 + S.R14), 0xFFFFFFFF)
        -- 0x0001dae4 BGEU
        if S.R8 >= S.R15 then S.pc = 0x1da78 else S.pc = 0x1dae8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dad4] = 5

EsoDoom.AotBlocks[0x1dad8] = function(S)
        -- 0x0001dad8 ADDI
        S.R15 = BitAnd((S.R14 + (-33)), 0xFFFFFFFF)
        -- 0x0001dadc SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001dae0 ADD
        S.R14 = BitAnd((S.R21 + S.R14), 0xFFFFFFFF)
        -- 0x0001dae4 BGEU
        if S.R8 >= S.R15 then S.pc = 0x1da78 else S.pc = 0x1dae8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dad8] = 4

EsoDoom.AotBlocks[0x1dae8] = function(S)
        -- 0x0001dae8 LBU
        do local a = S.R27 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001daec ADDI
        S.R27 = BitAnd((S.R27 + (1)), 0xFFFFFFFF)
        -- 0x0001daf0 ADDI
        S.R28 = BitAnd((S.R28 + (4)), 0xFFFFFFFF)
        -- 0x0001daf4 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001daf8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1dab4 else S.pc = 0x1dafc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dae8] = 5

EsoDoom.AotBlocks[0x1dafc] = function(S)
        -- 0x0001dafc ADDI
        S.R22 = BitAnd((S.R22 + (16)), 0xFFFFFFFF)
        -- 0x0001db00 ADDI
        S.R15 = BitAnd((S.R0 + (96)), 0xFFFFFFFF)
        -- 0x0001db04 ADDI
        S.R24 = BitAnd((S.R24 + (24)), 0xFFFFFFFF)
        -- 0x0001db08 BNE
        if S.R22 ~= S.R15 then S.pc = 0x1d9c8 else S.pc = 0x1db0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dafc] = 4

EsoDoom.AotBlocks[0x1db0c] = function(S)
        -- 0x0001db0c LW
        S.R15 = S.mem[(S.R3 + (-520))] or 0
        -- 0x0001db10 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1db5c else S.pc = 0x1db14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1db0c] = 2

EsoDoom.AotBlocks[0x1db14] = function(S)
        -- 0x0001db14 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0001db18 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x0001db1c LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x0001db20 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x0001db24 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x0001db28 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x0001db2c LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x0001db30 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x0001db34 LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001db38 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x0001db3c LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x0001db40 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x0001db44 LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001db48 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0001db4c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1db14] = 15

EsoDoom.AotBlocks[0x1db50] = function(S)
        -- 0x0001db50 ADDI
        S.R25 = BitAnd((S.R25 + (12)), 0xFFFFFFFF)
        -- 0x0001db54 ADDI
        S.R28 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001db58 JAL
        S.pc = 0x1daa4
        return
end
EsoDoom.AotBlockInsnCounts[0x1db50] = 3

EsoDoom.AotBlocks[0x1db5c] = function(S)
        -- 0x0001db5c LW
        S.R9 = S.mem[(S.R3 + (-524))] or 0
        -- 0x0001db60 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001db64 SLLI
        S.R15 = BitAnd((S.R9 * 2), 0xFFFFFFFF)
        -- 0x0001db68 ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x0001db6c SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0001db70 ADD
        S.R8 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0001db74 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001db78 JAL
        S.R1 = 0x1db7c
        S.pc = 0x54acc
        return
end
EsoDoom.AotBlockInsnCounts[0x1db5c] = 8

EsoDoom.AotBlocks[0x1db7c] = function(S)
        -- 0x0001db7c BEQ
        if S.R10 == S.R0 then S.pc = 0x1dca4 else S.pc = 0x1db80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1db7c] = 1

EsoDoom.AotBlocks[0x1db80] = function(S)
        -- 0x0001db80 LUI
        S.R16 = 0x47c000
        -- 0x0001db84 LUI
        S.R12 = 0x499000
        -- 0x0001db88 ADDI
        S.R14 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001db8c ADD
        S.R10 = BitAnd((S.R8 + S.R10), 0xFFFFFFFF)
        -- 0x0001db90 ADDI
        S.R16 = BitAnd((S.R16 + (1657)), 0xFFFFFFFF)
        -- 0x0001db94 ADDI
        S.R12 = BitAnd((S.R12 + (-1732)), 0xFFFFFFFF)
        -- 0x0001db98 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001db9c ADDI
        S.R6 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001dba0 ADDI
        S.R17 = BitAnd((S.R0 + (62)), 0xFFFFFFFF)
        -- 0x0001dba4 JAL
        S.pc = 0x1dbb4
        return
end
EsoDoom.AotBlockInsnCounts[0x1db80] = 10

EsoDoom.AotBlocks[0x1dba8] = function(S)
        -- 0x0001dba8 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0001dbac ADDI
        S.R11 = BitAnd((S.R11 + (4)), 0xFFFFFFFF)
        -- 0x0001dbb0 BEQ
        if S.R10 == S.R14 then S.pc = 0x1dc04 else S.pc = 0x1dbb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dba8] = 3

EsoDoom.AotBlocks[0x1dbb4] = function(S)
        -- 0x0001dbb4 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001dbb8 ADD
        S.R13 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x0001dbbc LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001dbc0 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x3)
        -- 0x0001dbc4 BNE
        if S.R13 ~= S.R6 then S.pc = 0x1dbcc else S.pc = 0x1dbc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dbb4] = 5

EsoDoom.AotBlocks[0x1dbc8] = function(S)
        -- 0x0001dbc8 ADDI
        S.R15 = BitAnd((S.R15 + (-32)), 0xFFFFFFFF)
        -- 0x0001dbcc ADDI
        S.R15 = BitAnd((S.R15 + (-33)), 0xFFFFFFFF)
        -- 0x0001dbd0 SLLI
        S.R13 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001dbd4 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x0001dbd8 BLTU
        if S.R17 < S.R15 then S.pc = 0x1dba8 else S.pc = 0x1dbdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dbc8] = 5

EsoDoom.AotBlocks[0x1dbcc] = function(S)
        -- 0x0001dbcc ADDI
        S.R15 = BitAnd((S.R15 + (-33)), 0xFFFFFFFF)
        -- 0x0001dbd0 SLLI
        S.R13 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001dbd4 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x0001dbd8 BLTU
        if S.R17 < S.R15 then S.pc = 0x1dba8 else S.pc = 0x1dbdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dbcc] = 4

EsoDoom.AotBlocks[0x1dbdc] = function(S)
        -- 0x0001dbdc LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x0001dbe0 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0001dbe4 LBU
        do local a = S.R13 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001dbe8 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001dbec SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0001dbf0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0001dbf4 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0001dbf8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0001dbfc ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0001dc00 BNE
        if S.R10 ~= S.R14 then S.pc = 0x1dbb4 else S.pc = 0x1dc04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dbdc] = 10

EsoDoom.AotBlocks[0x1dc04] = function(S)
        -- 0x0001dc04 LUI
        S.R15 = 0x47c000
        -- 0x0001dc08 LBU
        do local a = S.R15 + (1752); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001dc0c LH
        do local a = S.R23 + (16); local m = a % 4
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
        -- 0x0001dc10 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001dc14 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x3)
        -- 0x0001dc18 ADD
        S.R10 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x0001dc1c BEQ
        if S.R15 == S.R14 then S.pc = 0x1dc9c else S.pc = 0x1dc20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dc04] = 7

EsoDoom.AotBlocks[0x1dc20] = function(S)
        -- 0x0001dc20 ADDI
        S.R15 = BitAnd((S.R0 + (62)), 0xFFFFFFFF)
        -- 0x0001dc24 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001dc28 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0001dc2c LW
        S.R12 = S.mem[(S.R12 + (0))] or 0
        -- 0x0001dc30 ADDI
        S.R14 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x0001dc34 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001dc38 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001dc3c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0001dc40 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0001dc44 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0001dc48 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0001dc4c ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0001dc50 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1db14 else S.pc = 0x1dc54 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dc20] = 13

EsoDoom.AotBlocks[0x1dc24] = function(S)
        -- 0x0001dc24 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001dc28 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0001dc2c LW
        S.R12 = S.mem[(S.R12 + (0))] or 0
        -- 0x0001dc30 ADDI
        S.R14 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x0001dc34 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001dc38 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001dc3c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0001dc40 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0001dc44 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0001dc48 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0001dc4c ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0001dc50 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1db14 else S.pc = 0x1dc54 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dc24] = 12

EsoDoom.AotBlocks[0x1dc54] = function(S)
        -- 0x0001dc54 LH
        do local a = S.R23 + (18); local m = a % 4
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
        -- 0x0001dc58 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x0001dc5c SLLI
        S.R9 = BitAnd((S.R9 * 16), 0xFFFFFFFF)
        -- 0x0001dc60 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0001dc64 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x0001dc68 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x0001dc6c LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x0001dc70 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x0001dc74 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x0001dc78 LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001dc7c LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x0001dc80 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x0001dc84 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x0001dc88 LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001dc8c ADD
        S.R11 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x0001dc90 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x0001dc94 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0001dc98 JAL
        S.pc = 0x43fc0
        return
end
EsoDoom.AotBlockInsnCounts[0x1dc54] = 18

EsoDoom.AotBlocks[0x1dc9c] = function(S)
        -- 0x0001dc9c ADDI
        S.R15 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x0001dca0 JAL
        S.pc = 0x1dc24
        return
end
EsoDoom.AotBlockInsnCounts[0x1dc9c] = 2

EsoDoom.AotBlocks[0x1dca4] = function(S)
        -- 0x0001dca4 LUI
        S.R12 = 0x499000
        -- 0x0001dca8 ADDI
        S.R12 = BitAnd((S.R12 + (-1732)), 0xFFFFFFFF)
        -- 0x0001dcac ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001dcb0 JAL
        S.pc = 0x1dc04
        return
end
EsoDoom.AotBlockInsnCounts[0x1dca4] = 4

EsoDoom.AotBlocks[0x1dcb4] = function(S)
        -- 0x0001dcb4 ADDI
        S.R2 = BitAnd((S.R2 + (-304)), 0xFFFFFFFF)
        -- 0x0001dcb8 SW
        S.mem[(S.R2 + (288))] = S.R18
        -- 0x0001dcbc SW
        S.mem[(S.R2 + (284))] = S.R19
        -- 0x0001dcc0 SW
        S.mem[(S.R2 + (280))] = S.R20
        -- 0x0001dcc4 LUI
        S.R19 = 0x490000
        -- 0x0001dcc8 LUI
        S.R18 = 0x499000
        -- 0x0001dccc LUI
        S.R20 = 0x67000
        -- 0x0001dcd0 LUI
        S.R15 = 0x69000
        -- 0x0001dcd4 SW
        S.mem[(S.R2 + (296))] = S.R8
        -- 0x0001dcd8 SW
        S.mem[(S.R2 + (276))] = S.R21
        -- 0x0001dcdc SW
        S.mem[(S.R2 + (272))] = S.R22
        -- 0x0001dce0 SW
        S.mem[(S.R2 + (268))] = S.R23
        -- 0x0001dce4 SW
        S.mem[(S.R2 + (300))] = S.R1
        -- 0x0001dce8 SW
        S.mem[(S.R2 + (292))] = S.R9
        -- 0x0001dcec ADDI
        S.R19 = BitAnd((S.R19 + (-1704)), 0xFFFFFFFF)
        -- 0x0001dcf0 ADDI
        S.R18 = BitAnd((S.R18 + (-1196)), 0xFFFFFFFF)
        -- 0x0001dcf4 ADDI
        S.R20 = BitAnd((S.R20 + (-1352)), 0xFFFFFFFF)
        -- 0x0001dcf8 ADDI
        S.R23 = BitAnd((S.R15 + (-704)), 0xFFFFFFFF)
        -- 0x0001dcfc ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001dd00 ADDI
        S.R22 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001dd04 ADDI
        S.R21 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0001dd08 JAL
        S.pc = 0x1dd2c
        return
end
EsoDoom.AotBlockInsnCounts[0x1dcb4] = 22

EsoDoom.AotBlocks[0x1dd0c] = function(S)
        -- 0x0001dd0c JAL
        S.R1 = 0x1dd10
        S.pc = 0x52848
        return
end
EsoDoom.AotBlockInsnCounts[0x1dd0c] = 1

EsoDoom.AotBlocks[0x1dd10] = function(S)
        -- 0x0001dd10 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001dd14 JAL
        S.R1 = 0x1dd18
        S.pc = 0x51b28
        return
end
EsoDoom.AotBlockInsnCounts[0x1dd10] = 2

EsoDoom.AotBlocks[0x1dd18] = function(S)
        -- 0x0001dd18 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0001dd1c SH
        do local a = S.R19 + (0)
          local v = S.R22; local m = a % 4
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
        -- 0x0001dd20 BEQ
        if S.R8 == S.R21 then S.pc = 0x1dd7c else S.pc = 0x1dd24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dd18] = 3

EsoDoom.AotBlocks[0x1dd24] = function(S)
        -- 0x0001dd24 ADDI
        S.R19 = BitAnd((S.R19 + (20)), 0xFFFFFFFF)
        -- 0x0001dd28 ADDI
        S.R18 = BitAnd((S.R18 + (24)), 0xFFFFFFFF)
        -- 0x0001dd2c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001dd30 JAL
        S.R1 = 0x1dd34
        S.pc = 0x2db8c
        return
end
EsoDoom.AotBlockInsnCounts[0x1dd24] = 4

EsoDoom.AotBlocks[0x1dd2c] = function(S)
        -- 0x0001dd2c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001dd30 JAL
        S.R1 = 0x1dd34
        S.pc = 0x2db8c
        return
end
EsoDoom.AotBlockInsnCounts[0x1dd2c] = 2

EsoDoom.AotBlocks[0x1dd34] = function(S)
        -- 0x0001dd34 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001dd38 ADDI
        S.R12 = BitAnd((S.R0 + (256)), 0xFFFFFFFF)
        -- 0x0001dd3c ADDI
        S.R10 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x0001dd40 JAL
        S.R1 = 0x1dd44
        S.pc = 0x1f388
        return
end
EsoDoom.AotBlockInsnCounts[0x1dd34] = 4

EsoDoom.AotBlocks[0x1dd44] = function(S)
        -- 0x0001dd44 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0001dd48 ADDI
        S.R10 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x0001dd4c JAL
        S.R1 = 0x1dd50
        S.pc = 0x52498
        return
end
EsoDoom.AotBlockInsnCounts[0x1dd44] = 3

EsoDoom.AotBlocks[0x1dd50] = function(S)
        -- 0x0001dd50 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001dd54 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001dd58 ADDI
        S.R12 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x0001dd5c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001dd60 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001dd64 BNE
        if S.R9 ~= S.R0 then S.pc = 0x1dd0c else S.pc = 0x1dd68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dd50] = 6

EsoDoom.AotBlocks[0x1dd68] = function(S)
        -- 0x0001dd68 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0001dd6c JAL
        S.R1 = 0x1dd70
        S.pc = 0x1f388
        return
end
EsoDoom.AotBlockInsnCounts[0x1dd68] = 2

EsoDoom.AotBlocks[0x1dd70] = function(S)
        -- 0x0001dd70 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0001dd74 SH
        do local a = S.R19 + (0)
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
        -- 0x0001dd78 BNE
        if S.R8 ~= S.R21 then S.pc = 0x1dd24 else S.pc = 0x1dd7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dd70] = 3

EsoDoom.AotBlocks[0x1dd7c] = function(S)
        -- 0x0001dd7c LW
        S.R1 = S.mem[(S.R2 + (300))] or 0
        -- 0x0001dd80 LW
        S.R8 = S.mem[(S.R2 + (296))] or 0
        -- 0x0001dd84 LW
        S.R9 = S.mem[(S.R2 + (292))] or 0
        -- 0x0001dd88 LW
        S.R18 = S.mem[(S.R2 + (288))] or 0
        -- 0x0001dd8c LW
        S.R19 = S.mem[(S.R2 + (284))] or 0
        -- 0x0001dd90 LW
        S.R20 = S.mem[(S.R2 + (280))] or 0
        -- 0x0001dd94 LW
        S.R21 = S.mem[(S.R2 + (276))] or 0
        -- 0x0001dd98 LW
        S.R22 = S.mem[(S.R2 + (272))] or 0
        -- 0x0001dd9c LW
        S.R23 = S.mem[(S.R2 + (268))] or 0
        -- 0x0001dda0 ADDI
        S.R2 = BitAnd((S.R2 + (304)), 0xFFFFFFFF)
        -- 0x0001dda4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dd7c] = 11

EsoDoom.AotBlocks[0x1dda8] = function(S)
        -- 0x0001dda8 LW
        S.R15 = S.mem[(S.R3 + (-772))] or 0
        -- 0x0001ddac BEQ
        if S.R15 == S.R0 then S.pc = 0x1dddc else S.pc = 0x1ddb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dda8] = 2

EsoDoom.AotBlocks[0x1ddb0] = function(S)
        -- 0x0001ddb0 LW
        S.R6 = S.mem[(S.R3 + (-536))] or 0
        -- 0x0001ddb4 LUI
        S.R15 = 0x69000
        -- 0x0001ddb8 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001ddbc ADDI
        S.R15 = BitAnd((S.R15 + (-116)), 0xFFFFFFFF)
        -- 0x0001ddc0 SW
        S.mem[(S.R3 + (-508))] = S.R6
        -- 0x0001ddc4 SW
        S.mem[(S.R3 + (-536))] = S.R14
        -- 0x0001ddc8 SW
        S.mem[(S.R3 + (-500))] = S.R14
        -- 0x0001ddcc SW
        S.mem[(S.R3 + (-504))] = S.R15
        -- 0x0001ddd0 SW
        S.mem[(S.R3 + (-516))] = S.R0
        -- 0x0001ddd4 SW
        S.mem[(S.R3 + (-512))] = S.R0
        -- 0x0001ddd8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ddb0] = 11

EsoDoom.AotBlocks[0x1dddc] = function(S)
        -- 0x0001dddc LUI
        S.R15 = 0x490000
        -- 0x0001dde0 ADDI
        S.R15 = BitAnd((S.R15 + (-1728)), 0xFFFFFFFF)
        -- 0x0001dde4 LHU
        do local a = S.R15 + (20); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R13 = h end
        -- 0x0001dde8 SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001ddec SH
        do local a = S.R3 + (-540)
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
        -- 0x0001ddf0 JAL
        S.pc = 0x1dcb4
        return
end
EsoDoom.AotBlockInsnCounts[0x1dddc] = 6

EsoDoom.AotBlocks[0x1ddf4] = function(S)
        -- 0x0001ddf4 LW
        S.R15 = S.mem[(S.R3 + (-748))] or 0
        -- 0x0001ddf8 BEQ
        if S.R15 == S.R0 then S.pc = 0x1de20 else S.pc = 0x1ddfc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ddf4] = 2

EsoDoom.AotBlocks[0x1ddfc] = function(S)
        -- 0x0001ddfc LW
        S.R15 = S.mem[(S.R3 + (-712))] or 0
        -- 0x0001de00 BEQ
        if S.R15 == S.R0 then S.pc = 0x1de08 else S.pc = 0x1de04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ddfc] = 2

EsoDoom.AotBlocks[0x1de04] = function(S)
        -- 0x0001de04 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1de04] = 1

EsoDoom.AotBlocks[0x1de08] = function(S)
        -- 0x0001de08 LUI
        S.R15 = 0x490000
        -- 0x0001de0c ADDI
        S.R15 = BitAnd((S.R15 + (-1872)), 0xFFFFFFFF)
        -- 0x0001de10 LHU
        do local a = S.R15 + (20); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R13 = h end
        -- 0x0001de14 SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001de18 SH
        do local a = S.R3 + (-540)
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
        -- 0x0001de1c JAL
        S.pc = 0x1dcb4
        return
end
EsoDoom.AotBlockInsnCounts[0x1de08] = 6

EsoDoom.AotBlocks[0x1de20] = function(S)
        -- 0x0001de20 LW
        S.R6 = S.mem[(S.R3 + (-536))] or 0
        -- 0x0001de24 LUI
        S.R15 = 0x69000
        -- 0x0001de28 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001de2c ADDI
        S.R15 = BitAnd((S.R15 + (-60)), 0xFFFFFFFF)
        -- 0x0001de30 SW
        S.mem[(S.R3 + (-508))] = S.R6
        -- 0x0001de34 SW
        S.mem[(S.R3 + (-536))] = S.R14
        -- 0x0001de38 SW
        S.mem[(S.R3 + (-500))] = S.R14
        -- 0x0001de3c SW
        S.mem[(S.R3 + (-504))] = S.R15
        -- 0x0001de40 SW
        S.mem[(S.R3 + (-516))] = S.R0
        -- 0x0001de44 SW
        S.mem[(S.R3 + (-512))] = S.R0
        -- 0x0001de48 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1de20] = 11

EsoDoom.AotBlocks[0x1de4c] = function(S)
        -- 0x0001de4c LW
        S.R15 = S.mem[(S.R3 + (-748))] or 0
        -- 0x0001de50 BEQ
        if S.R15 == S.R0 then S.pc = 0x1ded8 else S.pc = 0x1de54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1de4c] = 2

EsoDoom.AotBlocks[0x1de54] = function(S)
        -- 0x0001de54 LW
        S.R15 = S.mem[(S.R3 + (-712))] or 0
        -- 0x0001de58 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1ded8 else S.pc = 0x1de5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1de54] = 2

EsoDoom.AotBlocks[0x1de5c] = function(S)
        -- 0x0001de5c LW
        S.R14 = S.mem[(S.R3 + (-496))] or 0
        -- 0x0001de60 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0001de64 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0001de68 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1dedc else S.pc = 0x1de6c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1de5c] = 4

EsoDoom.AotBlocks[0x1de6c] = function(S)
        -- 0x0001de6c SLLI
        S.R15 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0001de70 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001de74 LUI
        S.R13 = 0x499000
        -- 0x0001de78 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0001de7c ADDI
        S.R13 = BitAnd((S.R13 + (-1196)), 0xFFFFFFFF)
        -- 0x0001de80 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0001de84 LUI
        S.R12 = 0x69000
        -- 0x0001de88 LUI
        S.R15 = 0x499000
        -- 0x0001de8c ADDI
        S.R12 = BitAnd((S.R12 + (-8)), 0xFFFFFFFF)
        -- 0x0001de90 ADDI
        S.R10 = BitAnd((S.R15 + (-1436)), 0xFFFFFFFF)
        -- 0x0001de94 ADDI
        S.R11 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x0001de98 JAL
        S.R1 = 0x1de9c
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x1de6c] = 12

EsoDoom.AotBlocks[0x1de80] = function(S)
        -- 0x0001de80 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0001de84 LUI
        S.R12 = 0x69000
        -- 0x0001de88 LUI
        S.R15 = 0x499000
        -- 0x0001de8c ADDI
        S.R12 = BitAnd((S.R12 + (-8)), 0xFFFFFFFF)
        -- 0x0001de90 ADDI
        S.R10 = BitAnd((S.R15 + (-1436)), 0xFFFFFFFF)
        -- 0x0001de94 ADDI
        S.R11 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x0001de98 JAL
        S.R1 = 0x1de9c
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x1de80] = 7

EsoDoom.AotBlocks[0x1de9c] = function(S)
        -- 0x0001de9c LW
        S.R6 = S.mem[(S.R3 + (-536))] or 0
        -- 0x0001dea0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001dea4 LUI
        S.R14 = 0x1d000
        -- 0x0001dea8 LUI
        S.R15 = 0x499000
        -- 0x0001deac ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001deb0 ADDI
        S.R15 = BitAnd((S.R15 + (-1436)), 0xFFFFFFFF)
        -- 0x0001deb4 ADDI
        S.R14 = BitAnd((S.R14 + (468)), 0xFFFFFFFF)
        -- 0x0001deb8 SW
        S.mem[(S.R3 + (-504))] = S.R15
        -- 0x0001debc SW
        S.mem[(S.R3 + (-508))] = S.R6
        -- 0x0001dec0 SW
        S.mem[(S.R3 + (-536))] = S.R13
        -- 0x0001dec4 SW
        S.mem[(S.R3 + (-500))] = S.R13
        -- 0x0001dec8 SW
        S.mem[(S.R3 + (-512))] = S.R13
        -- 0x0001decc SW
        S.mem[(S.R3 + (-516))] = S.R14
        -- 0x0001ded0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001ded4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1de9c] = 15

EsoDoom.AotBlocks[0x1ded8] = function(S)
        -- 0x0001ded8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ded8] = 1

EsoDoom.AotBlocks[0x1dedc] = function(S)
        -- 0x0001dedc LW
        S.R14 = S.mem[(S.R3 + (-536))] or 0
        -- 0x0001dee0 BNE
        if S.R14 ~= S.R0 then S.pc = 0x1df3c else S.pc = 0x1dee4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dedc] = 2

EsoDoom.AotBlocks[0x1dee4] = function(S)
        -- 0x0001dee4 LUI
        S.R14 = 0x490000
        -- 0x0001dee8 ADDI
        S.R14 = BitAnd((S.R14 + (-980)), 0xFFFFFFFF)
        -- 0x0001deec LHU
        do local a = S.R14 + (20); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R16 = h end
        -- 0x0001def0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001def4 SH
        do local a = S.R3 + (-540)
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
        -- 0x0001def8 SW
        S.mem[(S.R3 + (-548))] = S.R14
        -- 0x0001defc SW
        S.mem[(S.R3 + (-536))] = S.R10
        -- 0x0001df00 SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x0001df04 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x0001df08 JAL
        S.R1 = 0x1df0c
        S.pc = 0x1dcb4
        return
end
EsoDoom.AotBlockInsnCounts[0x1dee4] = 10

EsoDoom.AotBlocks[0x1df00] = function(S)
        -- 0x0001df00 SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x0001df04 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x0001df08 JAL
        S.R1 = 0x1df0c
        S.pc = 0x1dcb4
        return
end
EsoDoom.AotBlockInsnCounts[0x1df00] = 3

EsoDoom.AotBlocks[0x1df0c] = function(S)
        -- 0x0001df0c LUI
        S.R14 = 0x490000
        -- 0x0001df10 ADDI
        S.R14 = BitAnd((S.R14 + (-1872)), 0xFFFFFFFF)
        -- 0x0001df14 LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001df18 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001df1c LHU
        do local a = S.R14 + (20); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R10 = h end
        -- 0x0001df20 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001df24 ADDI
        S.R11 = BitAnd((S.R0 + (-2)), 0xFFFFFFFF)
        -- 0x0001df28 SW
        S.mem[(S.R3 + (-548))] = S.R14
        -- 0x0001df2c SH
        do local a = S.R3 + (-540)
          local v = S.R10; local m = a % 4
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
        -- 0x0001df30 SW
        S.mem[(S.R3 + (-496))] = S.R11
        -- 0x0001df34 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001df38 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1df0c] = 12

EsoDoom.AotBlocks[0x1df3c] = function(S)
        -- 0x0001df3c JAL
        S.pc = 0x1df00
        return
end
EsoDoom.AotBlockInsnCounts[0x1df3c] = 1

EsoDoom.AotBlocks[0x1df40] = function(S)
        -- 0x0001df40 LW
        S.R14 = S.mem[(S.R3 + (-772))] or 0
        -- 0x0001df44 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001df48 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001df4c BNE
        if S.R14 ~= S.R0 then S.pc = 0x1dfdc else S.pc = 0x1df50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1df40] = 4

EsoDoom.AotBlocks[0x1df50] = function(S)
        -- 0x0001df50 LW
        S.R13 = S.mem[(S.R3 + (-496))] or 0
        -- 0x0001df54 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1dfc8 else S.pc = 0x1df58 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1df50] = 2

EsoDoom.AotBlocks[0x1df58] = function(S)
        -- 0x0001df58 SLLI
        S.R15 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0001df5c ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0001df60 LUI
        S.R13 = 0x499000
        -- 0x0001df64 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0001df68 ADDI
        S.R13 = BitAnd((S.R13 + (-1196)), 0xFFFFFFFF)
        -- 0x0001df6c ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0001df70 LUI
        S.R12 = 0x69000
        -- 0x0001df74 LUI
        S.R15 = 0x499000
        -- 0x0001df78 ADDI
        S.R12 = BitAnd((S.R12 + (156)), 0xFFFFFFFF)
        -- 0x0001df7c ADDI
        S.R10 = BitAnd((S.R15 + (-1436)), 0xFFFFFFFF)
        -- 0x0001df80 ADDI
        S.R11 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x0001df84 JAL
        S.R1 = 0x1df88
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x1df58] = 12

EsoDoom.AotBlocks[0x1df88] = function(S)
        -- 0x0001df88 LW
        S.R29 = S.mem[(S.R3 + (-536))] or 0
        -- 0x0001df8c LUI
        S.R11 = 0x1d000
        -- 0x0001df90 LUI
        S.R15 = 0x499000
        -- 0x0001df94 ADDI
        S.R15 = BitAnd((S.R15 + (-1436)), 0xFFFFFFFF)
        -- 0x0001df98 ADDI
        S.R11 = BitAnd((S.R11 + (1784)), 0xFFFFFFFF)
        -- 0x0001df9c ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001dfa0 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001dfa4 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001dfa8 SW
        S.mem[(S.R3 + (-508))] = S.R29
        -- 0x0001dfac SW
        S.mem[(S.R3 + (-500))] = S.R13
        -- 0x0001dfb0 SW
        S.mem[(S.R3 + (-536))] = S.R13
        -- 0x0001dfb4 SW
        S.mem[(S.R3 + (-504))] = S.R15
        -- 0x0001dfb8 SW
        S.mem[(S.R3 + (-516))] = S.R11
        -- 0x0001dfbc SW
        S.mem[(S.R3 + (-512))] = S.R14
        -- 0x0001dfc0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001dfc4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1df88] = 16

EsoDoom.AotBlocks[0x1dfa0] = function(S)
        -- 0x0001dfa0 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001dfa4 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001dfa8 SW
        S.mem[(S.R3 + (-508))] = S.R29
        -- 0x0001dfac SW
        S.mem[(S.R3 + (-500))] = S.R13
        -- 0x0001dfb0 SW
        S.mem[(S.R3 + (-536))] = S.R13
        -- 0x0001dfb4 SW
        S.mem[(S.R3 + (-504))] = S.R15
        -- 0x0001dfb8 SW
        S.mem[(S.R3 + (-516))] = S.R11
        -- 0x0001dfbc SW
        S.mem[(S.R3 + (-512))] = S.R14
        -- 0x0001dfc0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001dfc4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dfa0] = 10

EsoDoom.AotBlocks[0x1dfc8] = function(S)
        -- 0x0001dfc8 LUI
        S.R15 = 0x69000
        -- 0x0001dfcc LW
        S.R29 = S.mem[(S.R3 + (-536))] or 0
        -- 0x0001dfd0 ADDI
        S.R15 = BitAnd((S.R15 + (100)), 0xFFFFFFFF)
        -- 0x0001dfd4 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001dfd8 JAL
        S.pc = 0x1dfa0
        return
end
EsoDoom.AotBlockInsnCounts[0x1dfc8] = 5

EsoDoom.AotBlocks[0x1dfdc] = function(S)
        -- 0x0001dfdc LUI
        S.R15 = 0x69000
        -- 0x0001dfe0 LW
        S.R29 = S.mem[(S.R3 + (-536))] or 0
        -- 0x0001dfe4 ADDI
        S.R15 = BitAnd((S.R15 + (48)), 0xFFFFFFFF)
        -- 0x0001dfe8 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001dfec ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001dff0 JAL
        S.pc = 0x1dfa0
        return
end
EsoDoom.AotBlockInsnCounts[0x1dfdc] = 6

EsoDoom.AotBlocks[0x1dff4] = function(S)
        -- 0x0001dff4 LW
        S.R13 = S.mem[(S.R3 + (-840))] or 0
        -- 0x0001dff8 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0001dffc SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0001e000 LW
        S.R15 = S.mem[(S.R10 + (0))] or 0
        -- 0x0001e004 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001e008 BEQ
        if S.R13 == S.R0 then S.pc = 0x1e03c else S.pc = 0x1e00c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dff4] = 6

EsoDoom.AotBlocks[0x1e000] = function(S)
        -- 0x0001e000 LW
        S.R15 = S.mem[(S.R10 + (0))] or 0
        -- 0x0001e004 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001e008 BEQ
        if S.R13 == S.R0 then S.pc = 0x1e03c else S.pc = 0x1e00c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e000] = 3

EsoDoom.AotBlocks[0x1e00c] = function(S)
        -- 0x0001e00c ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0001e010 BEQ
        if S.R15 == S.R13 then S.pc = 0x1e108 else S.pc = 0x1e014 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e00c] = 2

EsoDoom.AotBlocks[0x1e014] = function(S)
        -- 0x0001e014 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1e02c else S.pc = 0x1e018 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e014] = 1

EsoDoom.AotBlocks[0x1e018] = function(S)
        -- 0x0001e018 LW
        S.R15 = S.mem[(S.R10 + (4))] or 0
        -- 0x0001e01c LW
        S.R14 = S.mem[(S.R3 + (-1588))] or 0
        -- 0x0001e020 BEQ
        if S.R15 == S.R14 then S.pc = 0x1e108 else S.pc = 0x1e024 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e018] = 3

EsoDoom.AotBlocks[0x1e024] = function(S)
        -- 0x0001e024 LW
        S.R14 = S.mem[(S.R3 + (-1660))] or 0
        -- 0x0001e028 BEQ
        if S.R15 == S.R14 then S.pc = 0x1e108 else S.pc = 0x1e02c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e024] = 2

EsoDoom.AotBlocks[0x1e02c] = function(S)
        -- 0x0001e02c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001e030 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001e034 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0001e038 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e02c] = 4

EsoDoom.AotBlocks[0x1e03c] = function(S)
        -- 0x0001e03c ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0001e040 BEQ
        if S.R15 == S.R13 then S.pc = 0x1e0d8 else S.pc = 0x1e044 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e03c] = 2

EsoDoom.AotBlocks[0x1e044] = function(S)
        -- 0x0001e044 ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0001e048 BEQ
        if S.R15 == S.R13 then S.pc = 0x1e2d8 else S.pc = 0x1e04c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e044] = 2

EsoDoom.AotBlocks[0x1e04c] = function(S)
        -- 0x0001e04c ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001e050 BEQ
        if S.R15 == S.R13 then S.pc = 0x1e244 else S.pc = 0x1e054 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e04c] = 2

EsoDoom.AotBlocks[0x1e054] = function(S)
        -- 0x0001e054 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1e02c else S.pc = 0x1e058 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e054] = 1

EsoDoom.AotBlocks[0x1e058] = function(S)
        -- 0x0001e058 LW
        S.R15 = S.mem[(S.R14 + (4))] or 0
        -- 0x0001e05c LW
        S.R13 = S.mem[(S.R14 + (8))] or 0
        -- 0x0001e060 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001e064 BEQ
        if S.R15 == S.R14 then S.pc = 0x1e02c else S.pc = 0x1e068 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e058] = 4

EsoDoom.AotBlocks[0x1e060] = function(S)
        -- 0x0001e060 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001e064 BEQ
        if S.R15 == S.R14 then S.pc = 0x1e02c else S.pc = 0x1e068 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e060] = 2

EsoDoom.AotBlocks[0x1e068] = function(S)
        -- 0x0001e068 LW
        S.R12 = S.mem[(S.R3 + (-520))] or 0
        -- 0x0001e06c BNE
        if S.R12 ~= S.R0 then S.pc = 0x1e114 else S.pc = 0x1e070 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e068] = 2

EsoDoom.AotBlocks[0x1e070] = function(S)
        -- 0x0001e070 LW
        S.R12 = S.mem[(S.R3 + (-500))] or 0
        -- 0x0001e074 BEQ
        if S.R12 == S.R0 then S.pc = 0x1e354 else S.pc = 0x1e078 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e070] = 2

EsoDoom.AotBlocks[0x1e078] = function(S)
        -- 0x0001e078 LW
        S.R14 = S.mem[(S.R3 + (-512))] or 0
        -- 0x0001e07c BEQ
        if S.R14 == S.R0 then S.pc = 0x1e0a0 else S.pc = 0x1e080 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e078] = 2

EsoDoom.AotBlocks[0x1e080] = function(S)
        -- 0x0001e080 ADDI
        S.R14 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0001e084 BEQ
        if S.R15 == S.R14 then S.pc = 0x1e0a0 else S.pc = 0x1e088 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e080] = 2

EsoDoom.AotBlocks[0x1e088] = function(S)
        -- 0x0001e088 ADDI
        S.R14 = BitAnd((S.R0 + (27)), 0xFFFFFFFF)
        -- 0x0001e08c BEQ
        if S.R15 == S.R14 then S.pc = 0x1e0a0 else S.pc = 0x1e090 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e088] = 2

EsoDoom.AotBlocks[0x1e090] = function(S)
        -- 0x0001e090 LW
        S.R14 = S.mem[(S.R3 + (-1616))] or 0
        -- 0x0001e094 BEQ
        if S.R14 == S.R15 then S.pc = 0x1e0a0 else S.pc = 0x1e098 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e090] = 2

EsoDoom.AotBlocks[0x1e098] = function(S)
        -- 0x0001e098 LW
        S.R14 = S.mem[(S.R3 + (-1620))] or 0
        -- 0x0001e09c BNE
        if S.R14 ~= S.R15 then S.pc = 0x1e02c else S.pc = 0x1e0a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e098] = 2

EsoDoom.AotBlocks[0x1e0a0] = function(S)
        -- 0x0001e0a0 LW
        S.R12 = S.mem[(S.R3 + (-508))] or 0
        -- 0x0001e0a4 LW
        S.R13 = S.mem[(S.R3 + (-516))] or 0
        -- 0x0001e0a8 SW
        S.mem[(S.R3 + (-500))] = S.R0
        -- 0x0001e0ac SW
        S.mem[(S.R3 + (-536))] = S.R12
        -- 0x0001e0b0 BEQ
        if S.R13 == S.R0 then S.pc = 0x1e0c4 else S.pc = 0x1e0b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e0a0] = 5

EsoDoom.AotBlocks[0x1e0b4] = function(S)
        -- 0x0001e0b4 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001e0b8 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0001e0bc JALR
        do local t = S.R13 + (0); S.R1 = 0x1e0c0; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e0b4] = 3

EsoDoom.AotBlocks[0x1e0c4] = function(S)
        -- 0x0001e0c4 SW
        S.mem[(S.R3 + (-536))] = S.R0
        -- 0x0001e0c8 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001e0cc LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001e0d0 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0001e0d4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e0c4] = 5

EsoDoom.AotBlocks[0x1e0c8] = function(S)
        -- 0x0001e0c8 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001e0cc LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001e0d0 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0001e0d4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e0c8] = 4

EsoDoom.AotBlocks[0x1e0cc] = function(S)
        -- 0x0001e0cc LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001e0d0 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0001e0d4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e0cc] = 3

EsoDoom.AotBlocks[0x1e0d8] = function(S)
        -- 0x0001e0d8 LW
        S.R15 = S.mem[(S.R3 + (-536))] or 0
        -- 0x0001e0dc BEQ
        if S.R15 == S.R0 then S.pc = 0x1e5bc else S.pc = 0x1e0e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e0d8] = 2

EsoDoom.AotBlocks[0x1e0e0] = function(S)
        -- 0x0001e0e0 LW
        S.R15 = S.mem[(S.R3 + (-500))] or 0
        -- 0x0001e0e4 BEQ
        if S.R15 == S.R0 then S.pc = 0x1e428 else S.pc = 0x1e0e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e0e0] = 2

EsoDoom.AotBlocks[0x1e0e8] = function(S)
        -- 0x0001e0e8 LW
        S.R15 = S.mem[(S.R3 + (-516))] or 0
        -- 0x0001e0ec LUI
        S.R17 = 0x1d000
        -- 0x0001e0f0 ADDI
        S.R17 = BitAnd((S.R17 + (1732)), 0xFFFFFFFF)
        -- 0x0001e0f4 BNE
        if S.R15 ~= S.R17 then S.pc = 0x1e430 else S.pc = 0x1e0f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e0e8] = 4

EsoDoom.AotBlocks[0x1e0f8] = function(S)
        -- 0x0001e0f8 LW
        S.R15 = S.mem[(S.R3 + (-772))] or 0
        -- 0x0001e0fc BNE
        if S.R15 ~= S.R0 then S.pc = 0x1e108 else S.pc = 0x1e100 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e0f8] = 2

EsoDoom.AotBlocks[0x1e100] = function(S)
        -- 0x0001e100 ADDI
        S.R10 = BitAnd((S.R0 + (105)), 0xFFFFFFFF)
        -- 0x0001e104 JAL
        S.R1 = 0x1e108
        S.pc = 0x1c104
        return
end
EsoDoom.AotBlockInsnCounts[0x1e100] = 2

EsoDoom.AotBlocks[0x1e108] = function(S)
        -- 0x0001e108 JAL
        S.R1 = 0x1e10c
        S.pc = 0x1bb40
        return
end
EsoDoom.AotBlockInsnCounts[0x1e108] = 1

EsoDoom.AotBlocks[0x1e10c] = function(S)
        -- 0x0001e10c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001e110 JAL
        S.pc = 0x1e0cc
        return
end
EsoDoom.AotBlockInsnCounts[0x1e10c] = 2

EsoDoom.AotBlocks[0x1e114] = function(S)
        -- 0x0001e114 ADDI
        S.R12 = BitAnd((S.R0 + (27)), 0xFFFFFFFF)
        -- 0x0001e118 BEQ
        if S.R15 == S.R12 then S.pc = 0x1e5d4 else S.pc = 0x1e11c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e114] = 2

EsoDoom.AotBlocks[0x1e11c] = function(S)
        -- 0x0001e11c ADDI
        S.R12 = BitAnd((S.R0 + (127)), 0xFFFFFFFF)
        -- 0x0001e120 BEQ
        if S.R15 == S.R12 then S.pc = 0x1e580 else S.pc = 0x1e124 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e11c] = 2

EsoDoom.AotBlocks[0x1e124] = function(S)
        -- 0x0001e124 ADDI
        S.R12 = BitAnd((S.R0 + (13)), 0xFFFFFFFF)
        -- 0x0001e128 BEQ
        if S.R15 == S.R12 then S.pc = 0x1e60c else S.pc = 0x1e12c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e124] = 2

EsoDoom.AotBlocks[0x1e128] = function(S)
        -- 0x0001e128 BEQ
        if S.R15 == S.R12 then S.pc = 0x1e60c else S.pc = 0x1e12c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e128] = 1

EsoDoom.AotBlocks[0x1e12c] = function(S)
        -- 0x0001e12c LW
        S.R14 = S.mem[(S.R3 + (-1356))] or 0
        -- 0x0001e130 BNE
        if S.R14 ~= S.R0 then S.pc = 0x1e138 else S.pc = 0x1e134 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e12c] = 2

EsoDoom.AotBlocks[0x1e134] = function(S)
        -- 0x0001e134 ADDI
        S.R15 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0001e138 LUI
        S.R11 = 0x47c000
        -- 0x0001e13c ADDI
        S.R11 = BitAnd((S.R11 + (1657)), 0xFFFFFFFF)
        -- 0x0001e140 ADD
        S.R14 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0001e144 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001e148 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001e14c ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x0001e150 BNE
        if S.R14 ~= S.R13 then S.pc = 0x1e158 else S.pc = 0x1e154 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e134] = 8

EsoDoom.AotBlocks[0x1e138] = function(S)
        -- 0x0001e138 LUI
        S.R11 = 0x47c000
        -- 0x0001e13c ADDI
        S.R11 = BitAnd((S.R11 + (1657)), 0xFFFFFFFF)
        -- 0x0001e140 ADD
        S.R14 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0001e144 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001e148 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001e14c ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x0001e150 BNE
        if S.R14 ~= S.R13 then S.pc = 0x1e158 else S.pc = 0x1e154 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e138] = 7

EsoDoom.AotBlocks[0x1e154] = function(S)
        -- 0x0001e154 ADDI
        S.R15 = BitAnd((S.R15 + (-32)), 0xFFFFFFFF)
        -- 0x0001e158 ADDI
        S.R14 = BitAnd((S.R15 + (-32)), 0xFFFFFFFF)
        -- 0x0001e15c ADDI
        S.R13 = BitAnd((S.R0 + (63)), 0xFFFFFFFF)
        -- 0x0001e160 BLTU
        if S.R13 < S.R14 then S.pc = 0x1e0c8 else S.pc = 0x1e164 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e154] = 4

EsoDoom.AotBlocks[0x1e158] = function(S)
        -- 0x0001e158 ADDI
        S.R14 = BitAnd((S.R15 + (-32)), 0xFFFFFFFF)
        -- 0x0001e15c ADDI
        S.R13 = BitAnd((S.R0 + (63)), 0xFFFFFFFF)
        -- 0x0001e160 BLTU
        if S.R13 < S.R14 then S.pc = 0x1e0c8 else S.pc = 0x1e164 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e158] = 3

EsoDoom.AotBlocks[0x1e164] = function(S)
        -- 0x0001e164 LW
        S.R28 = S.mem[(S.R3 + (-528))] or 0
        -- 0x0001e168 ADDI
        S.R14 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x0001e16c BLT
        do local a = S.R14; local b = S.R28
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1e0c8 else S.pc = 0x1e170 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e164] = 3

EsoDoom.AotBlocks[0x1e170] = function(S)
        -- 0x0001e170 LW
        S.R5 = S.mem[(S.R3 + (-524))] or 0
        -- 0x0001e174 LUI
        S.R29 = 0x499000
        -- 0x0001e178 ADDI
        S.R29 = BitAnd((S.R29 + (-1196)), 0xFFFFFFFF)
        -- 0x0001e17c SLLI
        S.R31 = BitAnd((S.R5 * 2), 0xFFFFFFFF)
        -- 0x0001e180 ADD
        S.R13 = BitAnd((S.R31 + S.R5), 0xFFFFFFFF)
        -- 0x0001e184 SLLI
        S.R13 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0001e188 ADD
        S.R13 = BitAnd((S.R29 + S.R13), 0xFFFFFFFF)
        -- 0x0001e18c ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0001e190 SW
        S.mem[(S.R2 + (20))] = S.R5
        -- 0x0001e194 SW
        S.mem[(S.R2 + (16))] = S.R31
        -- 0x0001e198 SW
        S.mem[(S.R2 + (24))] = S.R28
        -- 0x0001e19c SW
        S.mem[(S.R2 + (28))] = S.R15
        -- 0x0001e1a0 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x0001e1a4 JAL
        S.R1 = 0x1e1a8
        S.pc = 0x54acc
        return
end
EsoDoom.AotBlockInsnCounts[0x1e170] = 14

EsoDoom.AotBlocks[0x1e1a8] = function(S)
        -- 0x0001e1a8 LUI
        S.R15 = 0x499000
        -- 0x0001e1ac ADDI
        S.R29 = BitAnd((S.R15 + (-1196)), 0xFFFFFFFF)
        -- 0x0001e1b0 LW
        S.R31 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001e1b4 LW
        S.R5 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001e1b8 LW
        S.R28 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001e1bc LW
        S.R15 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001e1c0 BEQ
        if S.R10 == S.R0 then S.pc = 0x1e884 else S.pc = 0x1e1c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e1a8] = 7

EsoDoom.AotBlocks[0x1e1c4] = function(S)
        -- 0x0001e1c4 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001e1c8 LUI
        S.R7 = 0x499000
        -- 0x0001e1cc LUI
        S.R14 = 0x47c000
        -- 0x0001e1d0 ADD
        S.R16 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0001e1d4 ADDI
        S.R7 = BitAnd((S.R7 + (-1732)), 0xFFFFFFFF)
        -- 0x0001e1d8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001e1dc ADDI
        S.R6 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001e1e0 ADDI
        S.R17 = BitAnd((S.R0 + (62)), 0xFFFFFFFF)
        -- 0x0001e1e4 ADDI
        S.R11 = BitAnd((S.R14 + (1657)), 0xFFFFFFFF)
        -- 0x0001e1e8 JAL
        S.pc = 0x1e1f8
        return
end
EsoDoom.AotBlockInsnCounts[0x1e1c4] = 10

EsoDoom.AotBlocks[0x1e1ec] = function(S)
        -- 0x0001e1ec ADDI
        S.R10 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x0001e1f0 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0001e1f4 BEQ
        if S.R13 == S.R16 then S.pc = 0x1e87c else S.pc = 0x1e1f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e1ec] = 3

EsoDoom.AotBlocks[0x1e1f0] = function(S)
        -- 0x0001e1f0 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0001e1f4 BEQ
        if S.R13 == S.R16 then S.pc = 0x1e87c else S.pc = 0x1e1f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e1f0] = 2

EsoDoom.AotBlocks[0x1e1f8] = function(S)
        -- 0x0001e1f8 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001e1fc ADD
        S.R12 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x0001e200 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001e204 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x3)
        -- 0x0001e208 BNE
        if S.R12 ~= S.R6 then S.pc = 0x1e210 else S.pc = 0x1e20c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e1f8] = 5

EsoDoom.AotBlocks[0x1e20c] = function(S)
        -- 0x0001e20c ADDI
        S.R14 = BitAnd((S.R14 + (-32)), 0xFFFFFFFF)
        -- 0x0001e210 ADDI
        S.R14 = BitAnd((S.R14 + (-33)), 0xFFFFFFFF)
        -- 0x0001e214 SLLI
        S.R12 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0001e218 BLTU
        if S.R17 < S.R14 then S.pc = 0x1e1ec else S.pc = 0x1e21c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e20c] = 4

EsoDoom.AotBlocks[0x1e210] = function(S)
        -- 0x0001e210 ADDI
        S.R14 = BitAnd((S.R14 + (-33)), 0xFFFFFFFF)
        -- 0x0001e214 SLLI
        S.R12 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0001e218 BLTU
        if S.R17 < S.R14 then S.pc = 0x1e1ec else S.pc = 0x1e21c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e210] = 3

EsoDoom.AotBlocks[0x1e21c] = function(S)
        -- 0x0001e21c ADD
        S.R12 = BitAnd((S.R7 + S.R12), 0xFFFFFFFF)
        -- 0x0001e220 LW
        S.R12 = S.mem[(S.R12 + (0))] or 0
        -- 0x0001e224 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001e228 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001e22c SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x0001e230 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x0001e234 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x0001e238 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x0001e23c ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0001e240 JAL
        S.pc = 0x1e1f0
        return
end
EsoDoom.AotBlockInsnCounts[0x1e21c] = 10

EsoDoom.AotBlocks[0x1e244] = function(S)
        -- 0x0001e244 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0001e248 JAL
        S.R1 = 0x1e24c
        S.pc = 0x1c070
        return
end
EsoDoom.AotBlockInsnCounts[0x1e244] = 2

EsoDoom.AotBlocks[0x1e24c] = function(S)
        -- 0x0001e24c LW
        S.R15 = S.mem[(S.R3 + (-560))] or 0
        -- 0x0001e250 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001e254 BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1e420 else S.pc = 0x1e258 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e24c] = 3

EsoDoom.AotBlocks[0x1e258] = function(S)
        -- 0x0001e258 LW
        S.R10 = S.mem[(S.R3 + (-564))] or 0
        -- 0x0001e25c LW
        S.R15 = S.mem[(S.R14 + (12))] or 0
        -- 0x0001e260 LW
        S.R13 = S.mem[(S.R3 + (-568))] or 0
        -- 0x0001e264 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0001e268 SW
        S.mem[(S.R3 + (-564))] = S.R15
        -- 0x0001e26c ADDI
        S.R10 = BitAnd((S.R13 + (-30)), 0xFFFFFFFF)
        -- 0x0001e270 BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1e70c else S.pc = 0x1e274 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e258] = 7

EsoDoom.AotBlocks[0x1e274] = function(S)
        -- 0x0001e274 ADDI
        S.R13 = BitAnd((S.R13 + (30)), 0xFFFFFFFF)
        -- 0x0001e278 BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1e7f4 else S.pc = 0x1e27c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e274] = 2

EsoDoom.AotBlocks[0x1e27c] = function(S)
        -- 0x0001e27c ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001e280 LW
        S.R10 = S.mem[(S.R3 + (-572))] or 0
        -- 0x0001e284 LW
        S.R13 = S.mem[(S.R14 + (8))] or 0
        -- 0x0001e288 LW
        S.R12 = S.mem[(S.R3 + (-576))] or 0
        -- 0x0001e28c ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0001e290 SW
        S.mem[(S.R3 + (-572))] = S.R13
        -- 0x0001e294 ADDI
        S.R10 = BitAnd((S.R12 + (-30)), 0xFFFFFFFF)
        -- 0x0001e298 BLT
        do local a = S.R13; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1e6d8 else S.pc = 0x1e29c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e27c] = 8

EsoDoom.AotBlocks[0x1e280] = function(S)
        -- 0x0001e280 LW
        S.R10 = S.mem[(S.R3 + (-572))] or 0
        -- 0x0001e284 LW
        S.R13 = S.mem[(S.R14 + (8))] or 0
        -- 0x0001e288 LW
        S.R12 = S.mem[(S.R3 + (-576))] or 0
        -- 0x0001e28c ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0001e290 SW
        S.mem[(S.R3 + (-572))] = S.R13
        -- 0x0001e294 ADDI
        S.R10 = BitAnd((S.R12 + (-30)), 0xFFFFFFFF)
        -- 0x0001e298 BLT
        do local a = S.R13; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1e6d8 else S.pc = 0x1e29c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e280] = 7

EsoDoom.AotBlocks[0x1e29c] = function(S)
        -- 0x0001e29c ADDI
        S.R12 = BitAnd((S.R12 + (30)), 0xFFFFFFFF)
        -- 0x0001e2a0 BLT
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1e818 else S.pc = 0x1e2a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e29c] = 2

EsoDoom.AotBlocks[0x1e2a4] = function(S)
        -- 0x0001e2a4 LW
        S.R13 = S.mem[(S.R14 + (4))] or 0
        -- 0x0001e2a8 ANDI
        S.R12 = EsoDoom.BitAnd(S.R13, 0x1)
        -- 0x0001e2ac BNE
        if S.R12 ~= S.R0 then S.pc = 0x1e6b0 else S.pc = 0x1e2b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e2a4] = 3

EsoDoom.AotBlocks[0x1e2b0] = function(S)
        -- 0x0001e2b0 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x2)
        -- 0x0001e2b4 BEQ
        if S.R13 == S.R0 then S.pc = 0x1e060 else S.pc = 0x1e2b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e2b0] = 2

EsoDoom.AotBlocks[0x1e2b8] = function(S)
        -- 0x0001e2b8 LW
        S.R15 = S.mem[(S.R3 + (-1608))] or 0
        -- 0x0001e2bc SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0001e2c0 JAL
        S.R1 = 0x1e2c4
        S.pc = 0x1c070
        return
end
EsoDoom.AotBlockInsnCounts[0x1e2b8] = 3

EsoDoom.AotBlocks[0x1e2c4] = function(S)
        -- 0x0001e2c4 ADDI
        S.R14 = BitAnd((S.R10 + (15)), 0xFFFFFFFF)
        -- 0x0001e2c8 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001e2cc SW
        S.mem[(S.R3 + (-560))] = S.R14
        -- 0x0001e2d0 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001e2d4 JAL
        S.pc = 0x1e060
        return
end
EsoDoom.AotBlockInsnCounts[0x1e2c4] = 5

EsoDoom.AotBlocks[0x1e2d8] = function(S)
        -- 0x0001e2d8 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0001e2dc JAL
        S.R1 = 0x1e2e0
        S.pc = 0x1c070
        return
end
EsoDoom.AotBlockInsnCounts[0x1e2d8] = 2

EsoDoom.AotBlocks[0x1e2e0] = function(S)
        -- 0x0001e2e0 LW
        S.R15 = S.mem[(S.R3 + (-556))] or 0
        -- 0x0001e2e4 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001e2e8 BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1e418 else S.pc = 0x1e2ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e2e0] = 3

EsoDoom.AotBlocks[0x1e2ec] = function(S)
        -- 0x0001e2ec LW
        S.R15 = S.mem[(S.R14 + (12))] or 0
        -- 0x0001e2f0 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1e7a0 else S.pc = 0x1e2f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e2ec] = 2

EsoDoom.AotBlocks[0x1e2f4] = function(S)
        -- 0x0001e2f4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1e7e8 else S.pc = 0x1e2f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e2f4] = 1

EsoDoom.AotBlocks[0x1e2f8] = function(S)
        -- 0x0001e2f8 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001e2fc LW
        S.R13 = S.mem[(S.R14 + (8))] or 0
        -- 0x0001e300 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1e77c else S.pc = 0x1e304 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e2f8] = 3

EsoDoom.AotBlocks[0x1e2fc] = function(S)
        -- 0x0001e2fc LW
        S.R13 = S.mem[(S.R14 + (8))] or 0
        -- 0x0001e300 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1e77c else S.pc = 0x1e304 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e2fc] = 2

EsoDoom.AotBlocks[0x1e304] = function(S)
        -- 0x0001e304 BNE
        if S.R13 ~= S.R0 then S.pc = 0x1e7c4 else S.pc = 0x1e308 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e304] = 1

EsoDoom.AotBlocks[0x1e308] = function(S)
        -- 0x0001e308 LW
        S.R13 = S.mem[(S.R14 + (4))] or 0
        -- 0x0001e30c ANDI
        S.R11 = EsoDoom.BitAnd(S.R13, 0x1)
        -- 0x0001e310 BNE
        if S.R11 ~= S.R0 then S.pc = 0x1e688 else S.pc = 0x1e314 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e308] = 3

EsoDoom.AotBlocks[0x1e314] = function(S)
        -- 0x0001e314 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x2)
        -- 0x0001e318 BNE
        if S.R13 ~= S.R0 then S.pc = 0x1e664 else S.pc = 0x1e31c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e314] = 2

EsoDoom.AotBlocks[0x1e31c] = function(S)
        -- 0x0001e31c LW
        S.R11 = S.mem[(S.R3 + (-1704))] or 0
        -- 0x0001e320 BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1e65c else S.pc = 0x1e324 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e31c] = 2

EsoDoom.AotBlocks[0x1e324] = function(S)
        -- 0x0001e324 LW
        S.R13 = S.mem[(S.R14 + (4))] or 0
        -- 0x0001e328 SRA
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x0001e32c ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x1)
        -- 0x0001e330 BEQ
        if S.R13 == S.R0 then S.pc = 0x1e060 else S.pc = 0x1e334 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e324] = 4

EsoDoom.AotBlocks[0x1e334] = function(S)
        -- 0x0001e334 LW
        S.R15 = S.mem[(S.R3 + (-1588))] or 0
        -- 0x0001e338 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0001e33c JAL
        S.R1 = 0x1e340
        S.pc = 0x1c070
        return
end
EsoDoom.AotBlockInsnCounts[0x1e334] = 3

EsoDoom.AotBlocks[0x1e340] = function(S)
        -- 0x0001e340 ADDI
        S.R14 = BitAnd((S.R10 + (5)), 0xFFFFFFFF)
        -- 0x0001e344 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001e348 SW
        S.mem[(S.R3 + (-556))] = S.R14
        -- 0x0001e34c ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001e350 JAL
        S.pc = 0x1e060
        return
end
EsoDoom.AotBlockInsnCounts[0x1e340] = 5

EsoDoom.AotBlocks[0x1e354] = function(S)
        -- 0x0001e354 LW
        S.R14 = S.mem[(S.R3 + (-1012))] or 0
        -- 0x0001e358 BEQ
        if S.R14 == S.R0 then S.pc = 0x1e370 else S.pc = 0x1e35c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e354] = 2

EsoDoom.AotBlocks[0x1e35c] = function(S)
        -- 0x0001e35c LW
        S.R14 = S.mem[(S.R3 + (-1624))] or 0
        -- 0x0001e360 BNE
        if S.R14 ~= S.R15 then S.pc = 0x1e370 else S.pc = 0x1e364 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e35c] = 2

EsoDoom.AotBlocks[0x1e364] = function(S)
        -- 0x0001e364 JAL
        S.R1 = 0x1e368
        S.pc = 0x1807c
        return
end
EsoDoom.AotBlockInsnCounts[0x1e364] = 1

EsoDoom.AotBlocks[0x1e368] = function(S)
        -- 0x0001e368 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001e36c JAL
        S.pc = 0x1e0cc
        return
end
EsoDoom.AotBlockInsnCounts[0x1e368] = 2

EsoDoom.AotBlocks[0x1e370] = function(S)
        -- 0x0001e370 BEQ
        if S.R15 == S.R0 then S.pc = 0x1e37c else S.pc = 0x1e374 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e370] = 1

EsoDoom.AotBlocks[0x1e374] = function(S)
        -- 0x0001e374 LW
        S.R14 = S.mem[(S.R3 + (-596))] or 0
        -- 0x0001e378 BEQ
        if S.R14 == S.R15 then S.pc = 0x1e364 else S.pc = 0x1e37c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e374] = 2

EsoDoom.AotBlocks[0x1e37c] = function(S)
        -- 0x0001e37c LW
        S.R11 = S.mem[(S.R3 + (-536))] or 0
        -- 0x0001e380 BNE
        if S.R11 ~= S.R0 then S.pc = 0x1e4d8 else S.pc = 0x1e384 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e37c] = 2

EsoDoom.AotBlocks[0x1e384] = function(S)
        -- 0x0001e384 LW
        S.R13 = S.mem[(S.R3 + (-1672))] or 0
        -- 0x0001e388 BEQ
        if S.R13 == S.R15 then S.pc = 0x1e740 else S.pc = 0x1e38c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e384] = 2

EsoDoom.AotBlocks[0x1e38c] = function(S)
        -- 0x0001e38c LW
        S.R13 = S.mem[(S.R3 + (-1668))] or 0
        -- 0x0001e390 BEQ
        if S.R13 == S.R15 then S.pc = 0x1e84c else S.pc = 0x1e394 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e38c] = 2

EsoDoom.AotBlocks[0x1e394] = function(S)
        -- 0x0001e394 LW
        S.R13 = S.mem[(S.R3 + (-1624))] or 0
        -- 0x0001e398 BEQ
        if S.R13 == S.R15 then S.pc = 0x1ea14 else S.pc = 0x1e39c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e394] = 2

EsoDoom.AotBlocks[0x1e39c] = function(S)
        -- 0x0001e39c LW
        S.R13 = S.mem[(S.R3 + (-1628))] or 0
        -- 0x0001e3a0 BEQ
        if S.R13 == S.R15 then S.pc = 0x1ea88 else S.pc = 0x1e3a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e39c] = 2

EsoDoom.AotBlocks[0x1e3a4] = function(S)
        -- 0x0001e3a4 LW
        S.R13 = S.mem[(S.R3 + (-1632))] or 0
        -- 0x0001e3a8 BEQ
        if S.R13 == S.R15 then S.pc = 0x1ead4 else S.pc = 0x1e3ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e3a4] = 2

EsoDoom.AotBlocks[0x1e3ac] = function(S)
        -- 0x0001e3ac LW
        S.R13 = S.mem[(S.R3 + (-1636))] or 0
        -- 0x0001e3b0 BEQ
        if S.R13 == S.R15 then S.pc = 0x1eb80 else S.pc = 0x1e3b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e3ac] = 2

EsoDoom.AotBlocks[0x1e3b4] = function(S)
        -- 0x0001e3b4 LW
        S.R13 = S.mem[(S.R3 + (-1640))] or 0
        -- 0x0001e3b8 BEQ
        if S.R13 == S.R15 then S.pc = 0x1eba0 else S.pc = 0x1e3bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e3b4] = 2

EsoDoom.AotBlocks[0x1e3bc] = function(S)
        -- 0x0001e3bc LW
        S.R13 = S.mem[(S.R3 + (-1644))] or 0
        -- 0x0001e3c0 BEQ
        if S.R13 == S.R15 then S.pc = 0x1ebb0 else S.pc = 0x1e3c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e3bc] = 2

EsoDoom.AotBlocks[0x1e3c4] = function(S)
        -- 0x0001e3c4 LW
        S.R13 = S.mem[(S.R3 + (-1648))] or 0
        -- 0x0001e3c8 BEQ
        if S.R13 == S.R15 then S.pc = 0x1ec60 else S.pc = 0x1e3cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e3c4] = 2

EsoDoom.AotBlocks[0x1e3cc] = function(S)
        -- 0x0001e3cc LW
        S.R13 = S.mem[(S.R3 + (-1652))] or 0
        -- 0x0001e3d0 BEQ
        if S.R13 == S.R15 then S.pc = 0x1eb1c else S.pc = 0x1e3d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e3cc] = 2

EsoDoom.AotBlocks[0x1e3d4] = function(S)
        -- 0x0001e3d4 LW
        S.R13 = S.mem[(S.R3 + (-1656))] or 0
        -- 0x0001e3d8 BEQ
        if S.R13 == S.R15 then S.pc = 0x1ec90 else S.pc = 0x1e3dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e3d4] = 2

EsoDoom.AotBlocks[0x1e3dc] = function(S)
        -- 0x0001e3dc LW
        S.R13 = S.mem[(S.R3 + (-1660))] or 0
        -- 0x0001e3e0 BEQ
        if S.R13 == S.R15 then S.pc = 0x1ecb8 else S.pc = 0x1e3e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e3dc] = 2

EsoDoom.AotBlocks[0x1e3e4] = function(S)
        -- 0x0001e3e4 LW
        S.R13 = S.mem[(S.R3 + (-1664))] or 0
        -- 0x0001e3e8 BEQ
        if S.R13 == S.R15 then S.pc = 0x1ebe4 else S.pc = 0x1e3ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e3e4] = 2

EsoDoom.AotBlocks[0x1e3ec] = function(S)
        -- 0x0001e3ec LW
        S.R13 = S.mem[(S.R3 + (-1588))] or 0
        -- 0x0001e3f0 BNE
        if S.R13 ~= S.R15 then S.pc = 0x1e02c else S.pc = 0x1e3f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e3ec] = 2

EsoDoom.AotBlocks[0x1e3f4] = function(S)
        -- 0x0001e3f4 LUI
        S.R15 = 0x490000
        -- 0x0001e3f8 ADDI
        S.R15 = BitAnd((S.R15 + (-980)), 0xFFFFFFFF)
        -- 0x0001e3fc LHU
        do local a = S.R15 + (20); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R11 = h end
        -- 0x0001e400 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001e404 SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001e408 SH
        do local a = S.R3 + (-540)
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
        -- 0x0001e40c SW
        S.mem[(S.R3 + (-536))] = S.R13
        -- 0x0001e410 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001e414 JAL
        S.pc = 0x1e0cc
        return
end
EsoDoom.AotBlockInsnCounts[0x1e3f4] = 9

EsoDoom.AotBlocks[0x1e418] = function(S)
        -- 0x0001e418 LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001e41c JAL
        S.pc = 0x1e04c
        return
end
EsoDoom.AotBlockInsnCounts[0x1e418] = 2

EsoDoom.AotBlocks[0x1e420] = function(S)
        -- 0x0001e420 LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001e424 JAL
        S.pc = 0x1e054
        return
end
EsoDoom.AotBlockInsnCounts[0x1e420] = 2

EsoDoom.AotBlocks[0x1e428] = function(S)
        -- 0x0001e428 LUI
        S.R17 = 0x1d000
        -- 0x0001e42c ADDI
        S.R17 = BitAnd((S.R17 + (1732)), 0xFFFFFFFF)
        -- 0x0001e430 LW
        S.R15 = S.mem[(S.R3 + (-1156))] or 0
        -- 0x0001e434 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffb)
        -- 0x0001e438 BEQ
        if S.R15 == S.R0 then S.pc = 0x1e5c8 else S.pc = 0x1e43c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e428] = 5

EsoDoom.AotBlocks[0x1e430] = function(S)
        -- 0x0001e430 LW
        S.R15 = S.mem[(S.R3 + (-1156))] or 0
        -- 0x0001e434 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffb)
        -- 0x0001e438 BEQ
        if S.R15 == S.R0 then S.pc = 0x1e5c8 else S.pc = 0x1e43c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e430] = 3

