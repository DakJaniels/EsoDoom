-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x1a5e4] = function(S)
        -- 0x0001a5e4 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0001a5e8 SW
        S.mem[(S.R26 + (100))] = S.R15
        -- 0x0001a5ec LW
        S.R14 = S.mem[(S.R27 + (432))] or 0
        -- 0x0001a5f0 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0001a5f4 BGE
        do local a = S.R18; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a56c else S.pc = 0x1a5f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a5e4] = 5

EsoDoom.AotBlocks[0x1a5f8] = function(S)
        -- 0x0001a5f8 ADDI
        S.R26 = BitAnd((S.R26 + (108)), 0xFFFFFFFF)
        -- 0x0001a5fc JAL
        S.pc = 0x1a3e0
        return
end
EsoDoom.AotBlockInsnCounts[0x1a5f8] = 2

EsoDoom.AotBlocks[0x1a600] = function(S)
        -- 0x0001a600 ADDI
        S.R12 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x0001a604 MUL
        do local a = S.R18; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001a608 ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0001a60c ADDI
        S.R15 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0001a610 ADD
        S.R12 = BitAnd((S.R27 + S.R12), 0xFFFFFFFF)
        -- 0x0001a614 SW
        S.mem[(S.R12 + (104))] = S.R11
        -- 0x0001a618 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1a43c else S.pc = 0x1a61c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a600] = 7

EsoDoom.AotBlocks[0x1a61c] = function(S)
        -- 0x0001a61c JAL
        S.pc = 0x1a56c
        return
end
EsoDoom.AotBlockInsnCounts[0x1a61c] = 1

EsoDoom.AotBlocks[0x1a620] = function(S)
        -- 0x0001a620 ADDI
        S.R12 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x0001a624 MUL
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001a628 ADD
        S.R15 = BitAnd((S.R27 + S.R15), 0xFFFFFFFF)
        -- 0x0001a62c LW
        S.R12 = S.mem[(S.R15 + (104))] or 0
        -- 0x0001a630 BNE
        if S.R12 ~= S.R0 then S.pc = 0x1a680 else S.pc = 0x1a634 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a620] = 5

EsoDoom.AotBlocks[0x1a634] = function(S)
        -- 0x0001a634 ADDI
        S.R12 = BitAnd((S.R18 + (2)), 0xFFFFFFFF)
        -- 0x0001a638 BLT
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1a460 else S.pc = 0x1a63c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a634] = 2

EsoDoom.AotBlocks[0x1a63c] = function(S)
        -- 0x0001a63c JAL
        S.pc = 0x1a56c
        return
end
EsoDoom.AotBlockInsnCounts[0x1a63c] = 1

EsoDoom.AotBlocks[0x1a640] = function(S)
        -- 0x0001a640 ADDI
        S.R15 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x0001a644 MUL
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001a648 ADD
        S.R15 = BitAnd((S.R27 + S.R15), 0xFFFFFFFF)
        -- 0x0001a64c LW
        S.R12 = S.mem[(S.R15 + (104))] or 0
        -- 0x0001a650 BNE
        if S.R12 ~= S.R0 then S.pc = 0x1a660 else S.pc = 0x1a654 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a640] = 5

EsoDoom.AotBlocks[0x1a654] = function(S)
        -- 0x0001a654 ADDI
        S.R18 = BitAnd((S.R18 + (3)), 0xFFFFFFFF)
        -- 0x0001a658 BLT
        do local a = S.R18; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1a484 else S.pc = 0x1a65c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a654] = 2

EsoDoom.AotBlocks[0x1a65c] = function(S)
        -- 0x0001a65c JAL
        S.pc = 0x1a56c
        return
end
EsoDoom.AotBlockInsnCounts[0x1a65c] = 1

EsoDoom.AotBlocks[0x1a660] = function(S)
        -- 0x0001a660 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0001a664 SW
        S.mem[(S.R15 + (104))] = S.R12
        -- 0x0001a668 JAL
        S.pc = 0x1a654
        return
end
EsoDoom.AotBlockInsnCounts[0x1a660] = 3

EsoDoom.AotBlocks[0x1a66c] = function(S)
        -- 0x0001a66c ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0001a670 SW
        S.mem[(S.R15 + (104))] = S.R12
        -- 0x0001a674 ADDI
        S.R15 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0001a678 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1a43c else S.pc = 0x1a67c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a66c] = 4

EsoDoom.AotBlocks[0x1a67c] = function(S)
        -- 0x0001a67c JAL
        S.pc = 0x1a56c
        return
end
EsoDoom.AotBlockInsnCounts[0x1a67c] = 1

EsoDoom.AotBlocks[0x1a680] = function(S)
        -- 0x0001a680 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0001a684 SW
        S.mem[(S.R15 + (104))] = S.R12
        -- 0x0001a688 ADDI
        S.R12 = BitAnd((S.R18 + (2)), 0xFFFFFFFF)
        -- 0x0001a68c BLT
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1a460 else S.pc = 0x1a690 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a680] = 4

EsoDoom.AotBlocks[0x1a690] = function(S)
        -- 0x0001a690 JAL
        S.pc = 0x1a56c
        return
end
EsoDoom.AotBlockInsnCounts[0x1a690] = 1

EsoDoom.AotBlocks[0x1a694] = function(S)
        -- 0x0001a694 ADDI
        S.R16 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001a698 SW
        S.mem[(S.R10 + (108))] = S.R0
        -- 0x0001a69c SW
        S.mem[(S.R10 + (100))] = S.R0
        -- 0x0001a6a0 SB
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
        -- 0x0001a6a4 SW
        S.mem[(S.R10 + (0))] = S.R11
        -- 0x0001a6a8 SW
        S.mem[(S.R10 + (4))] = S.R12
        -- 0x0001a6ac SW
        S.mem[(S.R10 + (8))] = S.R13
        -- 0x0001a6b0 SW
        S.mem[(S.R10 + (12))] = S.R14
        -- 0x0001a6b4 SW
        S.mem[(S.R10 + (112))] = S.R15
        -- 0x0001a6b8 SW
        S.mem[(S.R10 + (116))] = S.R16
        -- 0x0001a6bc SW
        S.mem[(S.R10 + (104))] = S.R16
        -- 0x0001a6c0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a694] = 12

EsoDoom.AotBlocks[0x1a6c4] = function(S)
        -- 0x0001a6c4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001a6c8 SW
        S.mem[(S.R10 + (108))] = S.R0
        -- 0x0001a6cc SW
        S.mem[(S.R10 + (100))] = S.R0
        -- 0x0001a6d0 SB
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
        -- 0x0001a6d4 SW
        S.mem[(S.R10 + (104))] = S.R15
        -- 0x0001a6d8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a6c4] = 6

EsoDoom.AotBlocks[0x1a6dc] = function(S)
        -- 0x0001a6dc LUI
        S.R15 = 0x47c000
        -- 0x0001a6e0 ADDI
        S.R15 = BitAnd((S.R15 + (1409)), 0xFFFFFFFF)
        -- 0x0001a6e4 ADD
        S.R15 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0001a6e8 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001a6ec ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001a6f0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x3)
        -- 0x0001a6f4 BNE
        if S.R15 ~= S.R14 then S.pc = 0x1a700 else S.pc = 0x1a6f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a6dc] = 7

EsoDoom.AotBlocks[0x1a6f8] = function(S)
        -- 0x0001a6f8 ADDI
        S.R11 = BitAnd((S.R11 + (-32)), 0xFFFFFFFF)
        -- 0x0001a6fc ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0xff)
        -- 0x0001a700 ADDI
        S.R15 = BitAnd((S.R11 + (-32)), 0xFFFFFFFF)
        -- 0x0001a704 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x0001a708 ADDI
        S.R14 = BitAnd((S.R0 + (63)), 0xFFFFFFFF)
        -- 0x0001a70c BLTU
        if S.R14 < S.R15 then S.pc = 0x1a744 else S.pc = 0x1a710 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a6f8] = 6

EsoDoom.AotBlocks[0x1a700] = function(S)
        -- 0x0001a700 ADDI
        S.R15 = BitAnd((S.R11 + (-32)), 0xFFFFFFFF)
        -- 0x0001a704 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x0001a708 ADDI
        S.R14 = BitAnd((S.R0 + (63)), 0xFFFFFFFF)
        -- 0x0001a70c BLTU
        if S.R14 < S.R15 then S.pc = 0x1a744 else S.pc = 0x1a710 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a700] = 4

EsoDoom.AotBlocks[0x1a710] = function(S)
        -- 0x0001a710 LW
        S.R15 = S.mem[(S.R10 + (100))] or 0
        -- 0x0001a714 ADDI
        S.R14 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x0001a718 BEQ
        if S.R15 == S.R14 then S.pc = 0x1a73c else S.pc = 0x1a71c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a710] = 3

EsoDoom.AotBlocks[0x1a71c] = function(S)
        -- 0x0001a71c ADDI
        S.R14 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001a720 SW
        S.mem[(S.R10 + (100))] = S.R14
        -- 0x0001a724 ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0001a728 SB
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
        -- 0x0001a72c ADD
        S.R14 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0001a730 SB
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
        -- 0x0001a734 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0001a738 SW
        S.mem[(S.R10 + (104))] = S.R15
        -- 0x0001a73c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001a740 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a71c] = 10

EsoDoom.AotBlocks[0x1a73c] = function(S)
        -- 0x0001a73c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001a740 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a73c] = 2

EsoDoom.AotBlocks[0x1a744] = function(S)
        -- 0x0001a744 ADDI
        S.R15 = BitAnd((S.R0 + (127)), 0xFFFFFFFF)
        -- 0x0001a748 BEQ
        if S.R11 == S.R15 then S.pc = 0x1a758 else S.pc = 0x1a74c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a744] = 2

EsoDoom.AotBlocks[0x1a74c] = function(S)
        -- 0x0001a74c ADDI
        S.R11 = BitAnd((S.R11 + (-13)), 0xFFFFFFFF)
        -- 0x0001a750 SLTIU
        S.R10 = (S.R11 < 0x1) and 1 or 0
        -- 0x0001a754 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a74c] = 3

EsoDoom.AotBlocks[0x1a758] = function(S)
        -- 0x0001a758 LW
        S.R15 = S.mem[(S.R10 + (100))] or 0
        -- 0x0001a75c LW
        S.R14 = S.mem[(S.R10 + (108))] or 0
        -- 0x0001a760 BEQ
        if S.R15 == S.R14 then S.pc = 0x1a73c else S.pc = 0x1a764 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a758] = 3

EsoDoom.AotBlocks[0x1a764] = function(S)
        -- 0x0001a764 BEQ
        if S.R15 == S.R0 then S.pc = 0x1a73c else S.pc = 0x1a768 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a764] = 1

EsoDoom.AotBlocks[0x1a768] = function(S)
        -- 0x0001a768 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001a76c SW
        S.mem[(S.R10 + (100))] = S.R15
        -- 0x0001a770 ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0001a774 SB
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
        -- 0x0001a778 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0001a77c SW
        S.mem[(S.R10 + (104))] = S.R15
        -- 0x0001a780 JAL
        S.pc = 0x1a73c
        return
end
EsoDoom.AotBlockInsnCounts[0x1a768] = 7

EsoDoom.AotBlocks[0x1a784] = function(S)
        -- 0x0001a784 LW
        S.R15 = S.mem[(S.R10 + (112))] or 0
        -- 0x0001a788 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001a78c BNE
        if S.R15 ~= S.R0 then S.pc = 0x1a794 else S.pc = 0x1a790 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a784] = 3

EsoDoom.AotBlocks[0x1a790] = function(S)
        -- 0x0001a790 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a790] = 1

EsoDoom.AotBlocks[0x1a794] = function(S)
        -- 0x0001a794 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001a798 JAL
        S.pc = 0x19d0c
        return
end
EsoDoom.AotBlockInsnCounts[0x1a794] = 2

EsoDoom.AotBlocks[0x1a79c] = function(S)
        -- 0x0001a79c LW
        S.R15 = S.mem[(S.R10 + (116))] or 0
        -- 0x0001a7a0 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0001a7a4 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0001a7a8 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0001a7ac LW
        S.R13 = S.mem[(S.R3 + (-1176))] or 0
        -- 0x0001a7b0 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001a7b4 BEQ
        if S.R15 == S.R0 then S.pc = 0x1a800 else S.pc = 0x1a7b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a79c] = 7

EsoDoom.AotBlocks[0x1a7b8] = function(S)
        -- 0x0001a7b8 LW
        S.R14 = S.mem[(S.R10 + (112))] or 0
        -- 0x0001a7bc LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001a7c0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1a800 else S.pc = 0x1a7c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a7b8] = 3

EsoDoom.AotBlocks[0x1a7c4] = function(S)
        -- 0x0001a7c4 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0001a7c8 SW
        S.mem[(S.R10 + (104))] = S.R15
        -- 0x0001a7cc BNE
        if S.R13 ~= S.R0 then S.pc = 0x1a85c else S.pc = 0x1a7d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a7c4] = 3

EsoDoom.AotBlocks[0x1a7d0] = function(S)
        -- 0x0001a7d0 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0001a7d4 LW
        S.R13 = S.mem[(S.R3 + (104))] or 0
        -- 0x0001a7d8 BNE
        if S.R13 ~= S.R0 then S.pc = 0x1a868 else S.pc = 0x1a7dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a7d0] = 3

EsoDoom.AotBlocks[0x1a7dc] = function(S)
        -- 0x0001a7dc LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001a7e0 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001a7e4 SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x0001a7e8 LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001a7ec LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001a7f0 SW
        S.mem[(S.R8 + (116))] = S.R15
        -- 0x0001a7f4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001a7f8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001a7fc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a7dc] = 9

EsoDoom.AotBlocks[0x1a7e0] = function(S)
        -- 0x0001a7e0 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001a7e4 SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x0001a7e8 LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001a7ec LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001a7f0 SW
        S.mem[(S.R8 + (116))] = S.R15
        -- 0x0001a7f4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001a7f8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001a7fc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a7e0] = 8

EsoDoom.AotBlocks[0x1a7e8] = function(S)
        -- 0x0001a7e8 LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001a7ec LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001a7f0 SW
        S.mem[(S.R8 + (116))] = S.R15
        -- 0x0001a7f4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001a7f8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001a7fc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a7e8] = 6

EsoDoom.AotBlocks[0x1a800] = function(S)
        -- 0x0001a800 LW
        S.R15 = S.mem[(S.R8 + (104))] or 0
        -- 0x0001a804 BNE
        if S.R13 ~= S.R0 then S.pc = 0x1a83c else S.pc = 0x1a808 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a800] = 2

EsoDoom.AotBlocks[0x1a808] = function(S)
        -- 0x0001a808 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0001a80c LW
        S.R14 = S.mem[(S.R3 + (104))] or 0
        -- 0x0001a810 BEQ
        if S.R14 == S.R0 then S.pc = 0x1a838 else S.pc = 0x1a814 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a808] = 3

EsoDoom.AotBlocks[0x1a814] = function(S)
        -- 0x0001a814 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1a868 else S.pc = 0x1a818 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a814] = 1

EsoDoom.AotBlocks[0x1a818] = function(S)
        -- 0x0001a818 LW
        S.R14 = S.mem[(S.R8 + (112))] or 0
        -- 0x0001a81c LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001a820 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001a824 LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001a828 SW
        S.mem[(S.R8 + (116))] = S.R15
        -- 0x0001a82c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001a830 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001a834 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a818] = 8

EsoDoom.AotBlocks[0x1a838] = function(S)
        -- 0x0001a838 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001a83c LW
        S.R14 = S.mem[(S.R8 + (112))] or 0
        -- 0x0001a840 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1a7e0 else S.pc = 0x1a844 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a838] = 3

EsoDoom.AotBlocks[0x1a83c] = function(S)
        -- 0x0001a83c LW
        S.R14 = S.mem[(S.R8 + (112))] or 0
        -- 0x0001a840 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1a7e0 else S.pc = 0x1a844 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a83c] = 2

EsoDoom.AotBlocks[0x1a844] = function(S)
        -- 0x0001a844 LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001a848 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001a84c SW
        S.mem[(S.R8 + (116))] = S.R15
        -- 0x0001a850 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001a854 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001a858 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a844] = 6

EsoDoom.AotBlocks[0x1a85c] = function(S)
        -- 0x0001a85c ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0001a860 SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x0001a864 JAL
        S.pc = 0x1a7e8
        return
end
EsoDoom.AotBlockInsnCounts[0x1a85c] = 3

EsoDoom.AotBlocks[0x1a868] = function(S)
        -- 0x0001a868 LW
        S.R14 = S.mem[(S.R8 + (8))] or 0
        -- 0x0001a86c SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x0001a870 LW
        S.R13 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001a874 LBU
        do local a = S.R13 + (3); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001a878 LBU
        do local a = S.R13 + (2); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001a87c SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x0001a880 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x0001a884 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x0001a888 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x0001a88c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0001a890 ADDI
        S.R20 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0001a894 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a938 else S.pc = 0x1a898 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a868] = 12

EsoDoom.AotBlocks[0x1a898] = function(S)
        -- 0x0001a898 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0001a89c LW
        S.R9 = S.mem[(S.R8 + (4))] or 0
        -- 0x0001a8a0 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0001a8a4 SLLI
        S.R18 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x0001a8a8 ADD
        S.R18 = BitAnd((S.R18 + S.R9), 0xFFFFFFFF)
        -- 0x0001a8ac SLLI
        S.R18 = BitAnd((S.R18 * 64), 0xFFFFFFFF)
        -- 0x0001a8b0 JAL
        S.pc = 0x1a8cc
        return
end
EsoDoom.AotBlockInsnCounts[0x1a898] = 7

EsoDoom.AotBlocks[0x1a8b4] = function(S)
        -- 0x0001a8b4 JAL
        S.R1 = 0x1a8b8
        S.pc = 0x3bc20
        return
end
EsoDoom.AotBlockInsnCounts[0x1a8b4] = 1

EsoDoom.AotBlocks[0x1a8b8] = function(S)
        -- 0x0001a8b8 LW
        S.R15 = S.mem[(S.R8 + (4))] or 0
        -- 0x0001a8bc ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0001a8c0 ADDI
        S.R18 = BitAnd((S.R18 + (320)), 0xFFFFFFFF)
        -- 0x0001a8c4 ADD
        S.R15 = BitAnd((S.R20 + S.R15), 0xFFFFFFFF)
        -- 0x0001a8c8 BGE
        do local a = S.R9; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a918 else S.pc = 0x1a8cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a8b8] = 5

EsoDoom.AotBlocks[0x1a8cc] = function(S)
        -- 0x0001a8cc LW
        S.R15 = S.mem[(S.R3 + (100))] or 0
        -- 0x0001a8d0 ADDI
        S.R11 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x0001a8d4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001a8d8 BLT
        do local a = S.R9; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1a8b4 else S.pc = 0x1a8dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a8cc] = 4

EsoDoom.AotBlocks[0x1a8dc] = function(S)
        -- 0x0001a8dc LW
        S.R14 = S.mem[(S.R3 + (108))] or 0
        -- 0x0001a8e0 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001a8e4 BGE
        do local a = S.R9; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a8b4 else S.pc = 0x1a8e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a8dc] = 3

EsoDoom.AotBlocks[0x1a8e8] = function(S)
        -- 0x0001a8e8 LW
        S.R11 = S.mem[(S.R3 + (104))] or 0
        -- 0x0001a8ec ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0001a8f0 JAL
        S.R1 = 0x1a8f4
        S.pc = 0x3bc20
        return
end
EsoDoom.AotBlockInsnCounts[0x1a8e8] = 3

EsoDoom.AotBlocks[0x1a8f4] = function(S)
        -- 0x0001a8f4 LW
        S.R11 = S.mem[(S.R3 + (104))] or 0
        -- 0x0001a8f8 LW
        S.R15 = S.mem[(S.R3 + (116))] or 0
        -- 0x0001a8fc ADD
        S.R10 = BitAnd((S.R11 + S.R18), 0xFFFFFFFF)
        -- 0x0001a900 ADDI
        S.R18 = BitAnd((S.R18 + (320)), 0xFFFFFFFF)
        -- 0x0001a904 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0001a908 JAL
        S.R1 = 0x1a90c
        S.pc = 0x3bc20
        return
end
EsoDoom.AotBlockInsnCounts[0x1a8f4] = 6

EsoDoom.AotBlocks[0x1a90c] = function(S)
        -- 0x0001a90c LW
        S.R15 = S.mem[(S.R8 + (4))] or 0
        -- 0x0001a910 ADD
        S.R15 = BitAnd((S.R20 + S.R15), 0xFFFFFFFF)
        -- 0x0001a914 BLT
        do local a = S.R9; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1a8cc else S.pc = 0x1a918 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a90c] = 3

EsoDoom.AotBlocks[0x1a918] = function(S)
        -- 0x0001a918 LW
        S.R15 = S.mem[(S.R8 + (104))] or 0
        -- 0x0001a91c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001a920 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001a924 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001a928 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001a92c LW
        S.R14 = S.mem[(S.R8 + (112))] or 0
        -- 0x0001a930 BEQ
        if S.R15 == S.R0 then S.pc = 0x1a844 else S.pc = 0x1a934 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a918] = 7

EsoDoom.AotBlocks[0x1a934] = function(S)
        -- 0x0001a934 JAL
        S.pc = 0x1a7e0
        return
end
EsoDoom.AotBlockInsnCounts[0x1a934] = 1

EsoDoom.AotBlocks[0x1a938] = function(S)
        -- 0x0001a938 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001a93c LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001a940 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001a944 LW
        S.R14 = S.mem[(S.R8 + (112))] or 0
        -- 0x0001a948 SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x0001a94c JAL
        S.pc = 0x1a7e8
        return
end
EsoDoom.AotBlockInsnCounts[0x1a938] = 6

EsoDoom.AotBlocks[0x1a950] = function(S)
        -- 0x0001a950 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0001a954 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0001a958 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0001a95c LUI
        S.R9 = 0x499000
        -- 0x0001a960 LUI
        S.R18 = 0x67000
        -- 0x0001a964 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0001a968 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0001a96c SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0001a970 ADDI
        S.R9 = BitAnd((S.R9 + (-1732)), 0xFFFFFFFF)
        -- 0x0001a974 ADDI
        S.R18 = BitAnd((S.R18 + (-1008)), 0xFFFFFFFF)
        -- 0x0001a978 ADDI
        S.R8 = BitAnd((S.R0 + (33)), 0xFFFFFFFF)
        -- 0x0001a97c ADDI
        S.R19 = BitAnd((S.R0 + (96)), 0xFFFFFFFF)
        -- 0x0001a980 ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001a984 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001a988 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0001a98c ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x0001a990 JAL
        S.R1 = 0x1a994
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x1a950] = 17

EsoDoom.AotBlocks[0x1a980] = function(S)
        -- 0x0001a980 ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001a984 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001a988 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0001a98c ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x0001a990 JAL
        S.R1 = 0x1a994
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x1a980] = 5

EsoDoom.AotBlocks[0x1a994] = function(S)
        -- 0x0001a994 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x0001a998 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001a99c JAL
        S.R1 = 0x1a9a0
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x1a994] = 3

EsoDoom.AotBlocks[0x1a9a0] = function(S)
        -- 0x0001a9a0 SW
        S.mem[(S.R9 + (0))] = S.R10
        -- 0x0001a9a4 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0001a9a8 ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x0001a9ac BNE
        if S.R8 ~= S.R19 then S.pc = 0x1a980 else S.pc = 0x1a9b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a9a0] = 4

EsoDoom.AotBlocks[0x1a9b0] = function(S)
        -- 0x0001a9b0 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001a9b4 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0001a9b8 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0001a9bc LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0001a9c0 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001a9c4 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0001a9c8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a9b0] = 7

EsoDoom.AotBlocks[0x1a9cc] = function(S)
        -- 0x0001a9cc ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0001a9d0 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0001a9d4 LW
        S.R15 = S.mem[(S.R3 + (-684))] or 0
        -- 0x0001a9d8 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0001a9dc SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0001a9e0 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0001a9e4 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0001a9e8 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x0001a9ec BEQ
        if S.R15 == S.R0 then S.pc = 0x1a9f4 else S.pc = 0x1a9f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a9cc] = 9

EsoDoom.AotBlocks[0x1a9f0] = function(S)
        -- 0x0001a9f0 SW
        S.mem[(S.R3 + (-684))] = S.R0
        -- 0x0001a9f4 LW
        S.R13 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0001a9f8 LUI
        S.R14 = 0x498000
        -- 0x0001a9fc ADDI
        S.R14 = BitAnd((S.R14 + (-172)), 0xFFFFFFFF)
        -- 0x0001aa00 SLLI
        S.R15 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0001aa04 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0001aa08 SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x0001aa0c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001aa10 SW
        S.mem[(S.R3 + (-652))] = S.R15
        -- 0x0001aa14 LUI
        S.R18 = 0x499000
        -- 0x0001aa18 SW
        S.mem[(S.R3 + (-672))] = S.R0
        -- 0x0001aa1c LUI
        S.R10 = 0x498000
        -- 0x0001aa20 ADDI
        S.R16 = BitAnd((S.R3 + (-668)), 0xFFFFFFFF)
        -- 0x0001aa24 SW
        S.mem[(S.R3 + (-668))] = S.R0
        -- 0x0001aa28 ADDI
        S.R10 = BitAnd((S.R10 + (1208)), 0xFFFFFFFF)
        -- 0x0001aa2c ADDI
        S.R14 = BitAnd((S.R18 + (-1732)), 0xFFFFFFFF)
        -- 0x0001aa30 SW
        S.mem[(S.R3 + (-676))] = S.R0
        -- 0x0001aa34 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001aa38 ADDI
        S.R15 = BitAnd((S.R0 + (33)), 0xFFFFFFFF)
        -- 0x0001aa3c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001aa40 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001aa44 ADDI
        S.R18 = BitAnd((S.R18 + (-1732)), 0xFFFFFFFF)
        -- 0x0001aa48 SW
        S.mem[(S.R3 + (-656))] = S.R0
        -- 0x0001aa4c JAL
        S.R1 = 0x1aa50
        S.pc = 0x19fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x1a9f0] = 24

EsoDoom.AotBlocks[0x1a9f4] = function(S)
        -- 0x0001a9f4 LW
        S.R13 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0001a9f8 LUI
        S.R14 = 0x498000
        -- 0x0001a9fc ADDI
        S.R14 = BitAnd((S.R14 + (-172)), 0xFFFFFFFF)
        -- 0x0001aa00 SLLI
        S.R15 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0001aa04 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0001aa08 SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x0001aa0c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001aa10 SW
        S.mem[(S.R3 + (-652))] = S.R15
        -- 0x0001aa14 LUI
        S.R18 = 0x499000
        -- 0x0001aa18 SW
        S.mem[(S.R3 + (-672))] = S.R0
        -- 0x0001aa1c LUI
        S.R10 = 0x498000
        -- 0x0001aa20 ADDI
        S.R16 = BitAnd((S.R3 + (-668)), 0xFFFFFFFF)
        -- 0x0001aa24 SW
        S.mem[(S.R3 + (-668))] = S.R0
        -- 0x0001aa28 ADDI
        S.R10 = BitAnd((S.R10 + (1208)), 0xFFFFFFFF)
        -- 0x0001aa2c ADDI
        S.R14 = BitAnd((S.R18 + (-1732)), 0xFFFFFFFF)
        -- 0x0001aa30 SW
        S.mem[(S.R3 + (-676))] = S.R0
        -- 0x0001aa34 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001aa38 ADDI
        S.R15 = BitAnd((S.R0 + (33)), 0xFFFFFFFF)
        -- 0x0001aa3c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001aa40 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001aa44 ADDI
        S.R18 = BitAnd((S.R18 + (-1732)), 0xFFFFFFFF)
        -- 0x0001aa48 SW
        S.mem[(S.R3 + (-656))] = S.R0
        -- 0x0001aa4c JAL
        S.R1 = 0x1aa50
        S.pc = 0x19fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x1a9f4] = 23

EsoDoom.AotBlocks[0x1aa50] = function(S)
        -- 0x0001aa50 LW
        S.R14 = S.mem[(S.R18 + (0))] or 0
        -- 0x0001aa54 ADDI
        S.R12 = BitAnd((S.R0 + (167)), 0xFFFFFFFF)
        -- 0x0001aa58 LUI
        S.R9 = 0x499000
        -- 0x0001aa5c LBU
        do local a = S.R14 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001aa60 LBU
        do local a = S.R14 + (2); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001aa64 ADDI
        S.R13 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001aa68 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0001aa6c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x0001aa70 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0001aa74 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0001aa78 ADDI
        S.R14 = BitAnd((S.R0 + (33)), 0xFFFFFFFF)
        -- 0x0001aa7c SUB
        S.R12 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x0001aa80 ADDI
        S.R10 = BitAnd((S.R9 + (-1840)), 0xFFFFFFFF)
        -- 0x0001aa84 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001aa88 JAL
        S.R1 = 0x1aa8c
        S.pc = 0x19cac
        return
end
EsoDoom.AotBlockInsnCounts[0x1aa50] = 15

EsoDoom.AotBlocks[0x1aa8c] = function(S)
        -- 0x0001aa8c LW
        S.R15 = S.mem[(S.R3 + (-1156))] or 0
        -- 0x0001aa90 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0001aa94 BEQ
        if S.R15 == S.R14 then S.pc = 0x1ab88 else S.pc = 0x1aa98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1aa8c] = 3

EsoDoom.AotBlocks[0x1aa98] = function(S)
        -- 0x0001aa98 ADDI
        S.R14 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0001aa9c BEQ
        if S.R15 == S.R14 then S.pc = 0x1aab0 else S.pc = 0x1aaa0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1aa98] = 2

EsoDoom.AotBlocks[0x1aaa0] = function(S)
        -- 0x0001aaa0 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001aaa4 BEQ
        if S.R15 == S.R14 then S.pc = 0x1ac00 else S.pc = 0x1aaa8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1aaa0] = 2

EsoDoom.AotBlocks[0x1aaa8] = function(S)
        -- 0x0001aaa8 BLTU
        if S.R14 < S.R15 then S.pc = 0x1abdc else S.pc = 0x1aaac end
        return
end
EsoDoom.AotBlockInsnCounts[0x1aaa8] = 1

EsoDoom.AotBlocks[0x1aaac] = function(S)
        -- 0x0001aaac BEQ
        if S.R15 == S.R0 then S.pc = 0x1ab88 else S.pc = 0x1aab0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1aaac] = 1

EsoDoom.AotBlocks[0x1aab0] = function(S)
        -- 0x0001aab0 LW
        S.R14 = S.mem[(S.R3 + (-728))] or 0
        -- 0x0001aab4 LUI
        S.R15 = 0x484000
        -- 0x0001aab8 ADDI
        S.R15 = BitAnd((S.R15 + (1704)), 0xFFFFFFFF)
        -- 0x0001aabc SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0001aac0 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001aac4 LW
        S.R8 = S.mem[(S.R15 + (-4))] or 0
        -- 0x0001aac8 LW
        S.R14 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x0001aacc ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0001aad0 BEQ
        if S.R14 == S.R15 then S.pc = 0x1abc0 else S.pc = 0x1aad4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1aab0] = 9

EsoDoom.AotBlocks[0x1aac8] = function(S)
        -- 0x0001aac8 LW
        S.R14 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x0001aacc ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0001aad0 BEQ
        if S.R14 == S.R15 then S.pc = 0x1abc0 else S.pc = 0x1aad4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1aac8] = 3

EsoDoom.AotBlocks[0x1aad4] = function(S)
        -- 0x0001aad4 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001aad8 BEQ
        if S.R11 == S.R0 then S.pc = 0x1aaf4 else S.pc = 0x1aadc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1aad4] = 2

EsoDoom.AotBlocks[0x1aadc] = function(S)
        -- 0x0001aadc ADDI
        S.R9 = BitAnd((S.R9 + (-1840)), 0xFFFFFFFF)
        -- 0x0001aae0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001aae4 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0001aae8 JAL
        S.R1 = 0x1aaec
        S.pc = 0x19cd0
        return
end
EsoDoom.AotBlockInsnCounts[0x1aadc] = 4

EsoDoom.AotBlocks[0x1aae0] = function(S)
        -- 0x0001aae0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001aae4 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0001aae8 JAL
        S.R1 = 0x1aaec
        S.pc = 0x19cd0
        return
end
EsoDoom.AotBlockInsnCounts[0x1aae0] = 3

EsoDoom.AotBlocks[0x1aaec] = function(S)
        -- 0x0001aaec LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001aaf0 BNE
        if S.R11 ~= S.R0 then S.pc = 0x1aae0 else S.pc = 0x1aaf4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1aaec] = 2

EsoDoom.AotBlocks[0x1aaf4] = function(S)
        -- 0x0001aaf4 LW
        S.R14 = S.mem[(S.R18 + (0))] or 0
        -- 0x0001aaf8 LUI
        S.R10 = 0x499000
        -- 0x0001aafc LUI
        S.R8 = 0x498000
        -- 0x0001ab00 LBU
        do local a = S.R14 + (3); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001ab04 LBU
        do local a = S.R14 + (2); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001ab08 ADDI
        S.R13 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001ab0c SLLI
        S.R12 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x0001ab10 OR
        S.R12 = BitAnd(EsoDoom.BitOr(S.R12, S.R14), 0xFFFFFFFF)
        -- 0x0001ab14 SLLI
        S.R12 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x0001ab18 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x0001ab1c ADDI
        S.R15 = BitAnd((S.R3 + (-656)), 0xFFFFFFFF)
        -- 0x0001ab20 ADDI
        S.R10 = BitAnd((S.R10 + (-1960)), 0xFFFFFFFF)
        -- 0x0001ab24 ADDI
        S.R14 = BitAnd((S.R0 + (33)), 0xFFFFFFFF)
        -- 0x0001ab28 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0001ab2c ADDI
        S.R8 = BitAnd((S.R8 + (1656)), 0xFFFFFFFF)
        -- 0x0001ab30 JAL
        S.R1 = 0x1ab34
        S.pc = 0x1a694
        return
end
EsoDoom.AotBlockInsnCounts[0x1aaf4] = 16

EsoDoom.AotBlocks[0x1ab34] = function(S)
        -- 0x0001ab34 ADDI
        S.R18 = BitAnd((S.R8 + (480)), 0xFFFFFFFF)
        -- 0x0001ab38 ADDI
        S.R9 = BitAnd((S.R3 + (-660)), 0xFFFFFFFF)
        -- 0x0001ab3c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001ab40 ADDI
        S.R15 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001ab44 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001ab48 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001ab4c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001ab50 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001ab54 ADDI
        S.R8 = BitAnd((S.R8 + (120)), 0xFFFFFFFF)
        -- 0x0001ab58 JAL
        S.R1 = 0x1ab5c
        S.pc = 0x1a694
        return
end
EsoDoom.AotBlockInsnCounts[0x1ab34] = 10

EsoDoom.AotBlocks[0x1ab3c] = function(S)
        -- 0x0001ab3c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001ab40 ADDI
        S.R15 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001ab44 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001ab48 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001ab4c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001ab50 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001ab54 ADDI
        S.R8 = BitAnd((S.R8 + (120)), 0xFFFFFFFF)
        -- 0x0001ab58 JAL
        S.R1 = 0x1ab5c
        S.pc = 0x1a694
        return
end
EsoDoom.AotBlockInsnCounts[0x1ab3c] = 8

EsoDoom.AotBlocks[0x1ab5c] = function(S)
        -- 0x0001ab5c BNE
        if S.R18 ~= S.R8 then S.pc = 0x1ab3c else S.pc = 0x1ab60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ab5c] = 1

EsoDoom.AotBlocks[0x1ab60] = function(S)
        -- 0x0001ab60 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001ab64 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001ab68 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001ab6c SW
        S.mem[(S.R3 + (-684))] = S.R15
        -- 0x0001ab70 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001ab74 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001ab78 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001ab7c LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001ab80 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001ab84 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ab60] = 10

EsoDoom.AotBlocks[0x1ab88] = function(S)
        -- 0x0001ab88 LW
        S.R14 = S.mem[(S.R3 + (-724))] or 0
        -- 0x0001ab8c LW
        S.R12 = S.mem[(S.R3 + (-728))] or 0
        -- 0x0001ab90 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0001ab94 SLLI
        S.R15 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x0001ab98 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001ab9c ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0001aba0 LUI
        S.R14 = 0x485000
        -- 0x0001aba4 ADDI
        S.R14 = BitAnd((S.R14 + (-2008)), 0xFFFFFFFF)
        -- 0x0001aba8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001abac ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0001abb0 LW
        S.R8 = S.mem[(S.R15 + (-4))] or 0
        -- 0x0001abb4 LW
        S.R14 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x0001abb8 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0001abbc BNE
        if S.R14 ~= S.R15 then S.pc = 0x1aad4 else S.pc = 0x1abc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ab88] = 14

EsoDoom.AotBlocks[0x1abc0] = function(S)
        -- 0x0001abc0 LW
        S.R14 = S.mem[(S.R3 + (-728))] or 0
        -- 0x0001abc4 LUI
        S.R15 = 0x485000
        -- 0x0001abc8 ADDI
        S.R15 = BitAnd((S.R15 + (-2008)), 0xFFFFFFFF)
        -- 0x0001abcc SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0001abd0 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001abd4 LW
        S.R8 = S.mem[(S.R15 + (-4))] or 0
        -- 0x0001abd8 JAL
        S.pc = 0x1aad4
        return
end
EsoDoom.AotBlockInsnCounts[0x1abc0] = 7

EsoDoom.AotBlocks[0x1abdc] = function(S)
        -- 0x0001abdc ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0001abe0 BNE
        if S.R15 ~= S.R14 then S.pc = 0x1ac1c else S.pc = 0x1abe4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1abdc] = 2

EsoDoom.AotBlocks[0x1abe4] = function(S)
        -- 0x0001abe4 LW
        S.R14 = S.mem[(S.R3 + (-728))] or 0
        -- 0x0001abe8 LUI
        S.R15 = 0x484000
        -- 0x0001abec ADDI
        S.R15 = BitAnd((S.R15 + (1704)), 0xFFFFFFFF)
        -- 0x0001abf0 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0001abf4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001abf8 LW
        S.R8 = S.mem[(S.R15 + (124))] or 0
        -- 0x0001abfc JAL
        S.pc = 0x1aac8
        return
end
EsoDoom.AotBlockInsnCounts[0x1abe4] = 7

EsoDoom.AotBlocks[0x1ac00] = function(S)
        -- 0x0001ac00 LW
        S.R14 = S.mem[(S.R3 + (-728))] or 0
        -- 0x0001ac04 LUI
        S.R15 = 0x484000
        -- 0x0001ac08 ADDI
        S.R15 = BitAnd((S.R15 + (1704)), 0xFFFFFFFF)
        -- 0x0001ac0c SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0001ac10 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001ac14 LW
        S.R8 = S.mem[(S.R15 + (252))] or 0
        -- 0x0001ac18 JAL
        S.pc = 0x1aac8
        return
end
EsoDoom.AotBlockInsnCounts[0x1ac00] = 7

EsoDoom.AotBlocks[0x1ac1c] = function(S)
        -- 0x0001ac1c LW
        S.R14 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x0001ac20 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0001ac24 BEQ
        if S.R14 == S.R15 then S.pc = 0x1ac38 else S.pc = 0x1ac28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ac1c] = 3

EsoDoom.AotBlocks[0x1ac28] = function(S)
        -- 0x0001ac28 LUI
        S.R8 = 0x67000
        -- 0x0001ac2c ADDI
        S.R8 = BitAnd((S.R8 + (-996)), 0xFFFFFFFF)
        -- 0x0001ac30 ADDI
        S.R11 = BitAnd((S.R0 + (85)), 0xFFFFFFFF)
        -- 0x0001ac34 JAL
        S.pc = 0x1aadc
        return
end
EsoDoom.AotBlockInsnCounts[0x1ac28] = 4

EsoDoom.AotBlocks[0x1ac38] = function(S)
        -- 0x0001ac38 JAL
        S.pc = 0x1abc0
        return
end
EsoDoom.AotBlockInsnCounts[0x1ac38] = 1

EsoDoom.AotBlocks[0x1ac3c] = function(S)
        -- 0x0001ac3c LUI
        S.R10 = 0x498000
        -- 0x0001ac40 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001ac44 ADDI
        S.R10 = BitAnd((S.R10 + (1208)), 0xFFFFFFFF)
        -- 0x0001ac48 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001ac4c JAL
        S.R1 = 0x1ac50
        S.pc = 0x1a234
        return
end
EsoDoom.AotBlockInsnCounts[0x1ac3c] = 5

EsoDoom.AotBlocks[0x1ac50] = function(S)
        -- 0x0001ac50 LUI
        S.R10 = 0x499000
        -- 0x0001ac54 ADDI
        S.R10 = BitAnd((S.R10 + (-1960)), 0xFFFFFFFF)
        -- 0x0001ac58 JAL
        S.R1 = 0x1ac5c
        S.pc = 0x1a784
        return
end
EsoDoom.AotBlockInsnCounts[0x1ac50] = 3

EsoDoom.AotBlocks[0x1ac5c] = function(S)
        -- 0x0001ac5c LW
        S.R15 = S.mem[(S.R3 + (-1176))] or 0
        -- 0x0001ac60 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1ac70 else S.pc = 0x1ac64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ac5c] = 2

EsoDoom.AotBlocks[0x1ac64] = function(S)
        -- 0x0001ac64 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001ac68 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001ac6c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ac64] = 3

EsoDoom.AotBlocks[0x1ac70] = function(S)
        -- 0x0001ac70 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001ac74 LUI
        S.R10 = 0x499000
        -- 0x0001ac78 ADDI
        S.R10 = BitAnd((S.R10 + (-1840)), 0xFFFFFFFF)
        -- 0x0001ac7c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001ac80 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001ac84 JAL
        S.pc = 0x19d0c
        return
end
EsoDoom.AotBlockInsnCounts[0x1ac70] = 6

EsoDoom.AotBlocks[0x1ac88] = function(S)
        -- 0x0001ac88 LUI
        S.R10 = 0x498000
        -- 0x0001ac8c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001ac90 ADDI
        S.R10 = BitAnd((S.R10 + (1208)), 0xFFFFFFFF)
        -- 0x0001ac94 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001ac98 JAL
        S.R1 = 0x1ac9c
        S.pc = 0x1a2b0
        return
end
EsoDoom.AotBlockInsnCounts[0x1ac88] = 5

EsoDoom.AotBlocks[0x1ac9c] = function(S)
        -- 0x0001ac9c LUI
        S.R10 = 0x499000
        -- 0x0001aca0 ADDI
        S.R10 = BitAnd((S.R10 + (-1960)), 0xFFFFFFFF)
        -- 0x0001aca4 JAL
        S.R1 = 0x1aca8
        S.pc = 0x1a79c
        return
end
EsoDoom.AotBlockInsnCounts[0x1ac9c] = 3

EsoDoom.AotBlocks[0x1aca8] = function(S)
        -- 0x0001aca8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001acac LUI
        S.R10 = 0x499000
        -- 0x0001acb0 ADDI
        S.R10 = BitAnd((S.R10 + (-1840)), 0xFFFFFFFF)
        -- 0x0001acb4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001acb8 JAL
        S.pc = 0x19e98
        return
end
EsoDoom.AotBlockInsnCounts[0x1aca8] = 5

EsoDoom.AotBlocks[0x1acbc] = function(S)
        -- 0x0001acbc LW
        S.R15 = S.mem[(S.R3 + (-680))] or 0
        -- 0x0001acc0 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0001acc4 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0001acc8 BEQ
        if S.R15 == S.R0 then S.pc = 0x1acd8 else S.pc = 0x1accc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1acbc] = 4

EsoDoom.AotBlocks[0x1accc] = function(S)
        -- 0x0001accc ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001acd0 SW
        S.mem[(S.R3 + (-680))] = S.R15
        -- 0x0001acd4 BEQ
        if S.R15 == S.R0 then S.pc = 0x1ade8 else S.pc = 0x1acd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1accc] = 3

EsoDoom.AotBlocks[0x1acd8] = function(S)
        -- 0x0001acd8 LW
        S.R13 = S.mem[(S.R3 + (-672))] or 0
        -- 0x0001acdc LW
        S.R15 = S.mem[(S.R3 + (-1400))] or 0
        -- 0x0001ace0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R13, S.R15), 0xFFFFFFFF)
        -- 0x0001ace4 BEQ
        if S.R15 == S.R0 then S.pc = 0x1ad00 else S.pc = 0x1ace8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1acd8] = 4

EsoDoom.AotBlocks[0x1ace8] = function(S)
        -- 0x0001ace8 LW
        S.R12 = S.mem[(S.R3 + (-652))] or 0
        -- 0x0001acec LW
        S.R12 = S.mem[(S.R12 + (224))] or 0
        -- 0x0001acf0 BEQ
        if S.R12 == S.R0 then S.pc = 0x1ad00 else S.pc = 0x1acf4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ace8] = 3

EsoDoom.AotBlocks[0x1acf4] = function(S)
        -- 0x0001acf4 LW
        S.R11 = S.mem[(S.R3 + (-676))] or 0
        -- 0x0001acf8 BEQ
        if S.R11 == S.R0 then S.pc = 0x1adf4 else S.pc = 0x1acfc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1acf4] = 2

EsoDoom.AotBlocks[0x1acfc] = function(S)
        -- 0x0001acfc BNE
        if S.R13 ~= S.R0 then S.pc = 0x1adf4 else S.pc = 0x1ad00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1acfc] = 1

EsoDoom.AotBlocks[0x1ad00] = function(S)
        -- 0x0001ad00 LW
        S.R15 = S.mem[(S.R3 + (-772))] or 0
        -- 0x0001ad04 BEQ
        if S.R15 == S.R0 then S.pc = 0x1addc else S.pc = 0x1ad08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ad00] = 2

EsoDoom.AotBlocks[0x1ad08] = function(S)
        -- 0x0001ad08 LUI
        S.R14 = 0x498000
        -- 0x0001ad0c ADDI
        S.R14 = BitAnd((S.R14 + (980)), 0xFFFFFFFF)
        -- 0x0001ad10 LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001ad14 BEQ
        if S.R15 == S.R0 then S.pc = 0x1ad40 else S.pc = 0x1ad18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ad08] = 4

EsoDoom.AotBlocks[0x1ad18] = function(S)
        -- 0x0001ad18 LW
        S.R15 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0001ad1c BEQ
        if S.R15 == S.R0 then S.pc = 0x1ae44 else S.pc = 0x1ad20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ad18] = 2

EsoDoom.AotBlocks[0x1ad20] = function(S)
        -- 0x0001ad20 LUI
        S.R15 = 0x498000
        -- 0x0001ad24 ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x0001ad28 LBU
        do local a = S.R15 + (12); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001ad2c BEQ
        if S.R11 == S.R0 then S.pc = 0x1ad40 else S.pc = 0x1ad30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ad20] = 4

EsoDoom.AotBlocks[0x1ad30] = function(S)
        -- 0x0001ad30 ADDI
        S.R12 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0001ad34 BLTU
        if S.R12 < S.R11 then S.pc = 0x1afc0 else S.pc = 0x1ad38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ad30] = 2

EsoDoom.AotBlocks[0x1ad38] = function(S)
        -- 0x0001ad38 SB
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
        -- 0x0001ad3c SB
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
        -- 0x0001ad40 LW
        S.R15 = S.mem[(S.R14 + (4))] or 0
        -- 0x0001ad44 BEQ
        if S.R15 == S.R0 then S.pc = 0x1ad74 else S.pc = 0x1ad48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ad38] = 4

EsoDoom.AotBlocks[0x1ad3c] = function(S)
        -- 0x0001ad3c SB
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
        -- 0x0001ad40 LW
        S.R15 = S.mem[(S.R14 + (4))] or 0
        -- 0x0001ad44 BEQ
        if S.R15 == S.R0 then S.pc = 0x1ad74 else S.pc = 0x1ad48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ad3c] = 3

EsoDoom.AotBlocks[0x1ad40] = function(S)
        -- 0x0001ad40 LW
        S.R15 = S.mem[(S.R14 + (4))] or 0
        -- 0x0001ad44 BEQ
        if S.R15 == S.R0 then S.pc = 0x1ad74 else S.pc = 0x1ad48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ad40] = 2

EsoDoom.AotBlocks[0x1ad48] = function(S)
        -- 0x0001ad48 LW
        S.R12 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0001ad4c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001ad50 BEQ
        if S.R12 == S.R15 then S.pc = 0x1ae38 else S.pc = 0x1ad54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ad48] = 3

EsoDoom.AotBlocks[0x1ad54] = function(S)
        -- 0x0001ad54 LUI
        S.R15 = 0x498000
        -- 0x0001ad58 ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x0001ad5c LBU
        do local a = S.R15 + (300); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001ad60 BEQ
        if S.R11 == S.R0 then S.pc = 0x1ad74 else S.pc = 0x1ad64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ad54] = 4

EsoDoom.AotBlocks[0x1ad64] = function(S)
        -- 0x0001ad64 ADDI
        S.R12 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0001ad68 BLTU
        if S.R12 < S.R11 then S.pc = 0x1ae50 else S.pc = 0x1ad6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ad64] = 2

EsoDoom.AotBlocks[0x1ad6c] = function(S)
        -- 0x0001ad6c SB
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
        -- 0x0001ad70 SB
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
        -- 0x0001ad74 LW
        S.R15 = S.mem[(S.R14 + (8))] or 0
        -- 0x0001ad78 BEQ
        if S.R15 == S.R0 then S.pc = 0x1ada8 else S.pc = 0x1ad7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ad6c] = 4

EsoDoom.AotBlocks[0x1ad70] = function(S)
        -- 0x0001ad70 SB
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
        -- 0x0001ad74 LW
        S.R15 = S.mem[(S.R14 + (8))] or 0
        -- 0x0001ad78 BEQ
        if S.R15 == S.R0 then S.pc = 0x1ada8 else S.pc = 0x1ad7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ad70] = 3

EsoDoom.AotBlocks[0x1ad74] = function(S)
        -- 0x0001ad74 LW
        S.R15 = S.mem[(S.R14 + (8))] or 0
        -- 0x0001ad78 BEQ
        if S.R15 == S.R0 then S.pc = 0x1ada8 else S.pc = 0x1ad7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ad74] = 2

EsoDoom.AotBlocks[0x1ad7c] = function(S)
        -- 0x0001ad7c LW
        S.R12 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0001ad80 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001ad84 BEQ
        if S.R12 == S.R15 then S.pc = 0x1ae2c else S.pc = 0x1ad88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ad7c] = 3

EsoDoom.AotBlocks[0x1ad88] = function(S)
        -- 0x0001ad88 LUI
        S.R15 = 0x498000
        -- 0x0001ad8c ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x0001ad90 LBU
        do local a = S.R15 + (588); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001ad94 BEQ
        if S.R11 == S.R0 then S.pc = 0x1ada8 else S.pc = 0x1ad98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ad88] = 4

EsoDoom.AotBlocks[0x1ad98] = function(S)
        -- 0x0001ad98 ADDI
        S.R12 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0001ad9c BLTU
        if S.R12 < S.R11 then S.pc = 0x1af40 else S.pc = 0x1ada0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ad98] = 2

EsoDoom.AotBlocks[0x1ada0] = function(S)
        -- 0x0001ada0 SB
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
        -- 0x0001ada4 SB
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
        -- 0x0001ada8 LW
        S.R15 = S.mem[(S.R14 + (12))] or 0
        -- 0x0001adac BEQ
        if S.R15 == S.R0 then S.pc = 0x1addc else S.pc = 0x1adb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ada0] = 4

EsoDoom.AotBlocks[0x1ada4] = function(S)
        -- 0x0001ada4 SB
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
        -- 0x0001ada8 LW
        S.R15 = S.mem[(S.R14 + (12))] or 0
        -- 0x0001adac BEQ
        if S.R15 == S.R0 then S.pc = 0x1addc else S.pc = 0x1adb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ada4] = 3

EsoDoom.AotBlocks[0x1ada8] = function(S)
        -- 0x0001ada8 LW
        S.R15 = S.mem[(S.R14 + (12))] or 0
        -- 0x0001adac BEQ
        if S.R15 == S.R0 then S.pc = 0x1addc else S.pc = 0x1adb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ada8] = 2

EsoDoom.AotBlocks[0x1adb0] = function(S)
        -- 0x0001adb0 LW
        S.R14 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0001adb4 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0001adb8 BEQ
        if S.R14 == S.R15 then S.pc = 0x1addc else S.pc = 0x1adbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1adb0] = 3

EsoDoom.AotBlocks[0x1adb8] = function(S)
        -- 0x0001adb8 BEQ
        if S.R14 == S.R15 then S.pc = 0x1addc else S.pc = 0x1adbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1adb8] = 1

EsoDoom.AotBlocks[0x1adbc] = function(S)
        -- 0x0001adbc LUI
        S.R15 = 0x498000
        -- 0x0001adc0 ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x0001adc4 LBU
        do local a = S.R15 + (876); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001adc8 BEQ
        if S.R11 == S.R0 then S.pc = 0x1addc else S.pc = 0x1adcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1adbc] = 4

EsoDoom.AotBlocks[0x1adcc] = function(S)
        -- 0x0001adcc ADDI
        S.R14 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0001add0 BLTU
        if S.R14 < S.R11 then S.pc = 0x1aed0 else S.pc = 0x1add4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1adcc] = 2

EsoDoom.AotBlocks[0x1add4] = function(S)
        -- 0x0001add4 SB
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
        -- 0x0001add8 SB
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
        -- 0x0001addc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001ade0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001ade4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1add4] = 5

EsoDoom.AotBlocks[0x1add8] = function(S)
        -- 0x0001add8 SB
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
        -- 0x0001addc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001ade0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001ade4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1add8] = 4

EsoDoom.AotBlocks[0x1addc] = function(S)
        -- 0x0001addc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001ade0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001ade4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1addc] = 3

EsoDoom.AotBlocks[0x1ade8] = function(S)
        -- 0x0001ade8 SW
        S.mem[(S.R3 + (-668))] = S.R0
        -- 0x0001adec SW
        S.mem[(S.R3 + (-676))] = S.R0
        -- 0x0001adf0 JAL
        S.pc = 0x1acd8
        return
end
EsoDoom.AotBlockInsnCounts[0x1ade8] = 3

EsoDoom.AotBlocks[0x1adf4] = function(S)
        -- 0x0001adf4 LUI
        S.R10 = 0x498000
        -- 0x0001adf8 ADDI
        S.R10 = BitAnd((S.R10 + (1208)), 0xFFFFFFFF)
        -- 0x0001adfc ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001ae00 JAL
        S.R1 = 0x1ae04
        S.pc = 0x1a0ec
        return
end
EsoDoom.AotBlockInsnCounts[0x1adf4] = 4

EsoDoom.AotBlocks[0x1ae04] = function(S)
        -- 0x0001ae04 LW
        S.R10 = S.mem[(S.R3 + (-652))] or 0
        -- 0x0001ae08 LW
        S.R12 = S.mem[(S.R3 + (-672))] or 0
        -- 0x0001ae0c ADDI
        S.R11 = BitAnd((S.R0 + (140)), 0xFFFFFFFF)
        -- 0x0001ae10 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001ae14 SW
        S.mem[(S.R10 + (224))] = S.R0
        -- 0x0001ae18 SW
        S.mem[(S.R3 + (-680))] = S.R11
        -- 0x0001ae1c SW
        S.mem[(S.R3 + (-676))] = S.R12
        -- 0x0001ae20 SW
        S.mem[(S.R3 + (-672))] = S.R0
        -- 0x0001ae24 SW
        S.mem[(S.R3 + (-668))] = S.R13
        -- 0x0001ae28 JAL
        S.pc = 0x1ad00
        return
end
EsoDoom.AotBlockInsnCounts[0x1ae04] = 10

EsoDoom.AotBlocks[0x1ae2c] = function(S)
        -- 0x0001ae2c LW
        S.R15 = S.mem[(S.R14 + (12))] or 0
        -- 0x0001ae30 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1adbc else S.pc = 0x1ae34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ae2c] = 2

EsoDoom.AotBlocks[0x1ae34] = function(S)
        -- 0x0001ae34 JAL
        S.pc = 0x1addc
        return
end
EsoDoom.AotBlockInsnCounts[0x1ae34] = 1

EsoDoom.AotBlocks[0x1ae38] = function(S)
        -- 0x0001ae38 LW
        S.R15 = S.mem[(S.R14 + (8))] or 0
        -- 0x0001ae3c BNE
        if S.R15 ~= S.R0 then S.pc = 0x1ad88 else S.pc = 0x1ae40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ae38] = 2

EsoDoom.AotBlocks[0x1ae40] = function(S)
        -- 0x0001ae40 JAL
        S.pc = 0x1ada8
        return
end
EsoDoom.AotBlockInsnCounts[0x1ae40] = 1

EsoDoom.AotBlocks[0x1ae44] = function(S)
        -- 0x0001ae44 LW
        S.R15 = S.mem[(S.R14 + (4))] or 0
        -- 0x0001ae48 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1ad54 else S.pc = 0x1ae4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ae44] = 2

EsoDoom.AotBlocks[0x1ae4c] = function(S)
        -- 0x0001ae4c JAL
        S.pc = 0x1ad74
        return
end
EsoDoom.AotBlockInsnCounts[0x1ae4c] = 1

EsoDoom.AotBlocks[0x1ae50] = function(S)
        -- 0x0001ae50 LUI
        S.R16 = 0x498000
        -- 0x0001ae54 ADDI
        S.R10 = BitAnd((S.R16 + (1776)), 0xFFFFFFFF)
        -- 0x0001ae58 SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x0001ae5c SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x0001ae60 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x0001ae64 JAL
        S.R1 = 0x1ae68
        S.pc = 0x1a6dc
        return
end
EsoDoom.AotBlockInsnCounts[0x1ae50] = 6

EsoDoom.AotBlocks[0x1ae68] = function(S)
        -- 0x0001ae68 LUI
        S.R14 = 0x498000
        -- 0x0001ae6c LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001ae70 ADDI
        S.R14 = BitAnd((S.R14 + (980)), 0xFFFFFFFF)
        -- 0x0001ae74 BEQ
        if S.R10 == S.R0 then S.pc = 0x1ad70 else S.pc = 0x1ae78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ae68] = 4

EsoDoom.AotBlocks[0x1ae78] = function(S)
        -- 0x0001ae78 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001ae7c ADDI
        S.R10 = BitAnd((S.R0 + (13)), 0xFFFFFFFF)
        -- 0x0001ae80 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001ae84 LUI
        S.R16 = 0x498000
        -- 0x0001ae88 ADDI
        S.R12 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0001ae8c BNE
        if S.R11 ~= S.R10 then S.pc = 0x1ad70 else S.pc = 0x1ae90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ae78] = 6

EsoDoom.AotBlocks[0x1ae90] = function(S)
        -- 0x0001ae90 LUI
        S.R11 = 0x498000
        -- 0x0001ae94 LW
        S.R11 = S.mem[(S.R11 + (1876))] or 0
        -- 0x0001ae98 BEQ
        if S.R11 == S.R0 then S.pc = 0x1aeb0 else S.pc = 0x1ae9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ae90] = 3

EsoDoom.AotBlocks[0x1ae9c] = function(S)
        -- 0x0001ae9c LW
        S.R13 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0001aea0 LBU
        do local a = S.R3 + (-663); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001aea4 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0001aea8 BEQ
        if S.R11 == S.R13 then S.pc = 0x1b040 else S.pc = 0x1aeac end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ae9c] = 4

EsoDoom.AotBlocks[0x1aeac] = function(S)
        -- 0x0001aeac BEQ
        if S.R11 == S.R12 then S.pc = 0x1b040 else S.pc = 0x1aeb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1aeac] = 1

EsoDoom.AotBlocks[0x1aeb0] = function(S)
        -- 0x0001aeb0 ADDI
        S.R10 = BitAnd((S.R16 + (1776)), 0xFFFFFFFF)
        -- 0x0001aeb4 SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x0001aeb8 JAL
        S.R1 = 0x1aebc
        S.pc = 0x1a6c4
        return
end
EsoDoom.AotBlockInsnCounts[0x1aeb0] = 3

EsoDoom.AotBlocks[0x1aebc] = function(S)
        -- 0x0001aebc LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001aec0 LUI
        S.R14 = 0x498000
        -- 0x0001aec4 ADDI
        S.R14 = BitAnd((S.R14 + (980)), 0xFFFFFFFF)
        -- 0x0001aec8 SB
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
        -- 0x0001aecc JAL
        S.pc = 0x1ad74
        return
end
EsoDoom.AotBlockInsnCounts[0x1aebc] = 5

EsoDoom.AotBlocks[0x1aed0] = function(S)
        -- 0x0001aed0 LUI
        S.R16 = 0x498000
        -- 0x0001aed4 ADDI
        S.R10 = BitAnd((S.R16 + (2016)), 0xFFFFFFFF)
        -- 0x0001aed8 SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x0001aedc SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x0001aee0 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x0001aee4 JAL
        S.R1 = 0x1aee8
        S.pc = 0x1a6dc
        return
end
EsoDoom.AotBlockInsnCounts[0x1aed0] = 6

EsoDoom.AotBlocks[0x1aee8] = function(S)
        -- 0x0001aee8 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001aeec BEQ
        if S.R10 == S.R0 then S.pc = 0x1add8 else S.pc = 0x1aef0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1aee8] = 2

EsoDoom.AotBlocks[0x1aef0] = function(S)
        -- 0x0001aef0 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001aef4 ADDI
        S.R12 = BitAnd((S.R0 + (13)), 0xFFFFFFFF)
        -- 0x0001aef8 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001aefc LUI
        S.R16 = 0x498000
        -- 0x0001af00 ADDI
        S.R14 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0001af04 BNE
        if S.R11 ~= S.R12 then S.pc = 0x1add8 else S.pc = 0x1af08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1aef0] = 6

EsoDoom.AotBlocks[0x1af08] = function(S)
        -- 0x0001af08 LUI
        S.R12 = 0x499000
        -- 0x0001af0c LW
        S.R12 = S.mem[(S.R12 + (-1980))] or 0
        -- 0x0001af10 BEQ
        if S.R12 == S.R0 then S.pc = 0x1af28 else S.pc = 0x1af14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1af08] = 3

EsoDoom.AotBlocks[0x1af14] = function(S)
        -- 0x0001af14 LW
        S.R13 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0001af18 LBU
        do local a = S.R3 + (-661); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001af1c ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0001af20 BEQ
        if S.R12 == S.R13 then S.pc = 0x1b0c0 else S.pc = 0x1af24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1af14] = 4

EsoDoom.AotBlocks[0x1af24] = function(S)
        -- 0x0001af24 BEQ
        if S.R12 == S.R14 then S.pc = 0x1b0c0 else S.pc = 0x1af28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1af24] = 1

EsoDoom.AotBlocks[0x1af28] = function(S)
        -- 0x0001af28 ADDI
        S.R10 = BitAnd((S.R16 + (2016)), 0xFFFFFFFF)
        -- 0x0001af2c SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x0001af30 JAL
        S.R1 = 0x1af34
        S.pc = 0x1a6c4
        return
end
EsoDoom.AotBlockInsnCounts[0x1af28] = 3

EsoDoom.AotBlocks[0x1af34] = function(S)
        -- 0x0001af34 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001af38 SB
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
        -- 0x0001af3c JAL
        S.pc = 0x1addc
        return
end
EsoDoom.AotBlockInsnCounts[0x1af34] = 3

EsoDoom.AotBlocks[0x1af40] = function(S)
        -- 0x0001af40 LUI
        S.R16 = 0x498000
        -- 0x0001af44 ADDI
        S.R10 = BitAnd((S.R16 + (1896)), 0xFFFFFFFF)
        -- 0x0001af48 SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x0001af4c SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x0001af50 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x0001af54 JAL
        S.R1 = 0x1af58
        S.pc = 0x1a6dc
        return
end
EsoDoom.AotBlockInsnCounts[0x1af40] = 6

EsoDoom.AotBlocks[0x1af58] = function(S)
        -- 0x0001af58 LUI
        S.R14 = 0x498000
        -- 0x0001af5c LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001af60 ADDI
        S.R14 = BitAnd((S.R14 + (980)), 0xFFFFFFFF)
        -- 0x0001af64 BEQ
        if S.R10 == S.R0 then S.pc = 0x1ada4 else S.pc = 0x1af68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1af58] = 4

EsoDoom.AotBlocks[0x1af68] = function(S)
        -- 0x0001af68 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001af6c ADDI
        S.R10 = BitAnd((S.R0 + (13)), 0xFFFFFFFF)
        -- 0x0001af70 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001af74 LUI
        S.R16 = 0x498000
        -- 0x0001af78 ADDI
        S.R12 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0001af7c BNE
        if S.R11 ~= S.R10 then S.pc = 0x1ada4 else S.pc = 0x1af80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1af68] = 6

EsoDoom.AotBlocks[0x1af80] = function(S)
        -- 0x0001af80 LUI
        S.R11 = 0x498000
        -- 0x0001af84 LW
        S.R11 = S.mem[(S.R11 + (1996))] or 0
        -- 0x0001af88 BEQ
        if S.R11 == S.R0 then S.pc = 0x1afa0 else S.pc = 0x1af8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1af80] = 3

EsoDoom.AotBlocks[0x1af8c] = function(S)
        -- 0x0001af8c LW
        S.R13 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0001af90 LBU
        do local a = S.R3 + (-662); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001af94 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0001af98 BEQ
        if S.R11 == S.R13 then S.pc = 0x1b080 else S.pc = 0x1af9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1af8c] = 4

EsoDoom.AotBlocks[0x1af9c] = function(S)
        -- 0x0001af9c BEQ
        if S.R11 == S.R12 then S.pc = 0x1b080 else S.pc = 0x1afa0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1af9c] = 1

EsoDoom.AotBlocks[0x1afa0] = function(S)
        -- 0x0001afa0 ADDI
        S.R10 = BitAnd((S.R16 + (1896)), 0xFFFFFFFF)
        -- 0x0001afa4 SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x0001afa8 JAL
        S.R1 = 0x1afac
        S.pc = 0x1a6c4
        return
end
EsoDoom.AotBlockInsnCounts[0x1afa0] = 3

EsoDoom.AotBlocks[0x1afac] = function(S)
        -- 0x0001afac LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001afb0 LUI
        S.R14 = 0x498000
        -- 0x0001afb4 ADDI
        S.R14 = BitAnd((S.R14 + (980)), 0xFFFFFFFF)
        -- 0x0001afb8 SB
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
        -- 0x0001afbc JAL
        S.pc = 0x1ada8
        return
end
EsoDoom.AotBlockInsnCounts[0x1afac] = 5

EsoDoom.AotBlocks[0x1afc0] = function(S)
        -- 0x0001afc0 LUI
        S.R16 = 0x498000
        -- 0x0001afc4 ADDI
        S.R10 = BitAnd((S.R16 + (1656)), 0xFFFFFFFF)
        -- 0x0001afc8 SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x0001afcc SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x0001afd0 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x0001afd4 JAL
        S.R1 = 0x1afd8
        S.pc = 0x1a6dc
        return
end
EsoDoom.AotBlockInsnCounts[0x1afc0] = 6

EsoDoom.AotBlocks[0x1afd8] = function(S)
        -- 0x0001afd8 LUI
        S.R14 = 0x498000
        -- 0x0001afdc LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001afe0 ADDI
        S.R14 = BitAnd((S.R14 + (980)), 0xFFFFFFFF)
        -- 0x0001afe4 BEQ
        if S.R10 == S.R0 then S.pc = 0x1ad3c else S.pc = 0x1afe8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1afd8] = 4

EsoDoom.AotBlocks[0x1afe8] = function(S)
        -- 0x0001afe8 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001afec ADDI
        S.R10 = BitAnd((S.R0 + (13)), 0xFFFFFFFF)
        -- 0x0001aff0 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001aff4 LUI
        S.R16 = 0x498000
        -- 0x0001aff8 ADDI
        S.R12 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0001affc BNE
        if S.R11 ~= S.R10 then S.pc = 0x1ad3c else S.pc = 0x1b000 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1afe8] = 6

EsoDoom.AotBlocks[0x1b000] = function(S)
        -- 0x0001b000 ADDI
        S.R11 = BitAnd((S.R16 + (1656)), 0xFFFFFFFF)
        -- 0x0001b004 LW
        S.R11 = S.mem[(S.R11 + (100))] or 0
        -- 0x0001b008 BEQ
        if S.R11 == S.R0 then S.pc = 0x1b020 else S.pc = 0x1b00c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b000] = 3

EsoDoom.AotBlocks[0x1b00c] = function(S)
        -- 0x0001b00c LW
        S.R13 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0001b010 LBU
        do local a = S.R3 + (-664); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001b014 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0001b018 BEQ
        if S.R11 == S.R13 then S.pc = 0x1b100 else S.pc = 0x1b01c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b00c] = 4

EsoDoom.AotBlocks[0x1b01c] = function(S)
        -- 0x0001b01c BEQ
        if S.R11 == S.R12 then S.pc = 0x1b100 else S.pc = 0x1b020 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b01c] = 1

EsoDoom.AotBlocks[0x1b020] = function(S)
        -- 0x0001b020 ADDI
        S.R10 = BitAnd((S.R16 + (1656)), 0xFFFFFFFF)
        -- 0x0001b024 SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x0001b028 JAL
        S.R1 = 0x1b02c
        S.pc = 0x1a6c4
        return
end
EsoDoom.AotBlockInsnCounts[0x1b020] = 3

EsoDoom.AotBlocks[0x1b02c] = function(S)
        -- 0x0001b02c LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001b030 LUI
        S.R14 = 0x498000
        -- 0x0001b034 ADDI
        S.R14 = BitAnd((S.R14 + (980)), 0xFFFFFFFF)
        -- 0x0001b038 SB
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
        -- 0x0001b03c JAL
        S.pc = 0x1ad40
        return
end
EsoDoom.AotBlockInsnCounts[0x1b02c] = 5

EsoDoom.AotBlocks[0x1b040] = function(S)
        -- 0x0001b040 LUI
        S.R13 = 0x485000
        -- 0x0001b044 LW
        S.R11 = S.mem[(S.R13 + (-1824))] or 0
        -- 0x0001b048 LUI
        S.R12 = 0x498000
        -- 0x0001b04c LUI
        S.R10 = 0x498000
        -- 0x0001b050 ADDI
        S.R12 = BitAnd((S.R12 + (1792)), 0xFFFFFFFF)
        -- 0x0001b054 ADDI
        S.R10 = BitAnd((S.R10 + (1208)), 0xFFFFFFFF)
        -- 0x0001b058 SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x0001b05c JAL
        S.R1 = 0x1b060
        S.pc = 0x1a0ec
        return
end
EsoDoom.AotBlockInsnCounts[0x1b040] = 8

EsoDoom.AotBlocks[0x1b060] = function(S)
        -- 0x0001b060 ADDI
        S.R13 = BitAnd((S.R0 + (140)), 0xFFFFFFFF)
        -- 0x0001b064 SW
        S.mem[(S.R3 + (-680))] = S.R13
        -- 0x0001b068 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001b06c LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001b070 SW
        S.mem[(S.R3 + (-676))] = S.R13
        -- 0x0001b074 SW
        S.mem[(S.R3 + (-668))] = S.R13
        -- 0x0001b078 LUI
        S.R16 = 0x498000
        -- 0x0001b07c JAL
        S.pc = 0x1aeb0
        return
end
EsoDoom.AotBlockInsnCounts[0x1b060] = 8

EsoDoom.AotBlocks[0x1b080] = function(S)
        -- 0x0001b080 LUI
        S.R13 = 0x485000
        -- 0x0001b084 LW
        S.R11 = S.mem[(S.R13 + (-1820))] or 0
        -- 0x0001b088 LUI
        S.R12 = 0x498000
        -- 0x0001b08c LUI
        S.R10 = 0x498000
        -- 0x0001b090 ADDI
        S.R12 = BitAnd((S.R12 + (1912)), 0xFFFFFFFF)
        -- 0x0001b094 ADDI
        S.R10 = BitAnd((S.R10 + (1208)), 0xFFFFFFFF)
        -- 0x0001b098 SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x0001b09c JAL
        S.R1 = 0x1b0a0
        S.pc = 0x1a0ec
        return
end
EsoDoom.AotBlockInsnCounts[0x1b080] = 8

EsoDoom.AotBlocks[0x1b0a0] = function(S)
        -- 0x0001b0a0 ADDI
        S.R13 = BitAnd((S.R0 + (140)), 0xFFFFFFFF)
        -- 0x0001b0a4 SW
        S.mem[(S.R3 + (-680))] = S.R13
        -- 0x0001b0a8 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001b0ac LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001b0b0 SW
        S.mem[(S.R3 + (-676))] = S.R13
        -- 0x0001b0b4 SW
        S.mem[(S.R3 + (-668))] = S.R13
        -- 0x0001b0b8 LUI
        S.R16 = 0x498000
        -- 0x0001b0bc JAL
        S.pc = 0x1afa0
        return
end
EsoDoom.AotBlockInsnCounts[0x1b0a0] = 8

EsoDoom.AotBlocks[0x1b0bc] = function(S)
        -- 0x0001b0bc JAL
        S.pc = 0x1afa0
        return
end
EsoDoom.AotBlockInsnCounts[0x1b0bc] = 1

EsoDoom.AotBlocks[0x1b0c0] = function(S)
        -- 0x0001b0c0 LUI
        S.R14 = 0x485000
        -- 0x0001b0c4 LW
        S.R11 = S.mem[(S.R14 + (-1816))] or 0
        -- 0x0001b0c8 LUI
        S.R12 = 0x498000
        -- 0x0001b0cc LUI
        S.R10 = 0x498000
        -- 0x0001b0d0 ADDI
        S.R12 = BitAnd((S.R12 + (2032)), 0xFFFFFFFF)
        -- 0x0001b0d4 ADDI
        S.R10 = BitAnd((S.R10 + (1208)), 0xFFFFFFFF)
        -- 0x0001b0d8 SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x0001b0dc JAL
        S.R1 = 0x1b0e0
        S.pc = 0x1a0ec
        return
end
EsoDoom.AotBlockInsnCounts[0x1b0c0] = 8

EsoDoom.AotBlocks[0x1b0e0] = function(S)
        -- 0x0001b0e0 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001b0e4 ADDI
        S.R11 = BitAnd((S.R0 + (140)), 0xFFFFFFFF)
        -- 0x0001b0e8 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001b0ec SW
        S.mem[(S.R3 + (-680))] = S.R11
        -- 0x0001b0f0 SW
        S.mem[(S.R3 + (-676))] = S.R14
        -- 0x0001b0f4 SW
        S.mem[(S.R3 + (-668))] = S.R14
        -- 0x0001b0f8 LUI
        S.R16 = 0x498000
        -- 0x0001b0fc JAL
        S.pc = 0x1af28
        return
end
EsoDoom.AotBlockInsnCounts[0x1b0e0] = 8

EsoDoom.AotBlocks[0x1b100] = function(S)
        -- 0x0001b100 LUI
        S.R13 = 0x485000
        -- 0x0001b104 LW
        S.R11 = S.mem[(S.R13 + (-1828))] or 0
        -- 0x0001b108 LUI
        S.R12 = 0x498000
        -- 0x0001b10c LUI
        S.R10 = 0x498000
        -- 0x0001b110 ADDI
        S.R12 = BitAnd((S.R12 + (1672)), 0xFFFFFFFF)
        -- 0x0001b114 ADDI
        S.R10 = BitAnd((S.R10 + (1208)), 0xFFFFFFFF)
        -- 0x0001b118 SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x0001b11c JAL
        S.R1 = 0x1b120
        S.pc = 0x1a0ec
        return
end
EsoDoom.AotBlockInsnCounts[0x1b100] = 8

EsoDoom.AotBlocks[0x1b120] = function(S)
        -- 0x0001b120 ADDI
        S.R13 = BitAnd((S.R0 + (140)), 0xFFFFFFFF)
        -- 0x0001b124 SW
        S.mem[(S.R3 + (-680))] = S.R13
        -- 0x0001b128 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001b12c LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001b130 SW
        S.mem[(S.R3 + (-676))] = S.R13
        -- 0x0001b134 SW
        S.mem[(S.R3 + (-668))] = S.R13
        -- 0x0001b138 LUI
        S.R16 = 0x498000
        -- 0x0001b13c JAL
        S.pc = 0x1b020
        return
end
EsoDoom.AotBlockInsnCounts[0x1b120] = 8

EsoDoom.AotBlocks[0x1b140] = function(S)
        -- 0x0001b140 LW
        S.R14 = S.mem[(S.R3 + (-692))] or 0
        -- 0x0001b144 LW
        S.R15 = S.mem[(S.R3 + (-688))] or 0
        -- 0x0001b148 BEQ
        if S.R15 == S.R14 then S.pc = 0x1b16c else S.pc = 0x1b14c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b140] = 3

EsoDoom.AotBlocks[0x1b14c] = function(S)
        -- 0x0001b14c LUI
        S.R15 = 0x498000
        -- 0x0001b150 ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0001b154 ADDI
        S.R15 = BitAnd((S.R15 + (1080)), 0xFFFFFFFF)
        -- 0x0001b158 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001b15c ANDI
        S.R14 = EsoDoom.BitAnd(S.R12, 0x7f)
        -- 0x0001b160 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001b164 SW
        S.mem[(S.R3 + (-692))] = S.R14
        -- 0x0001b168 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b14c] = 8

EsoDoom.AotBlocks[0x1b16c] = function(S)
        -- 0x0001b16c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001b170 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b16c] = 2

EsoDoom.AotBlocks[0x1b174] = function(S)
        -- 0x0001b174 LW
        S.R15 = S.mem[(S.R10 + (4))] or 0
        -- 0x0001b178 ADDI
        S.R14 = BitAnd((S.R0 + (182)), 0xFFFFFFFF)
        -- 0x0001b17c BEQ
        if S.R15 == S.R14 then S.pc = 0x1b260 else S.pc = 0x1b180 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b174] = 3

EsoDoom.AotBlocks[0x1b180] = function(S)
        -- 0x0001b180 ADDI
        S.R13 = BitAnd((S.R0 + (184)), 0xFFFFFFFF)
        -- 0x0001b184 LW
        S.R14 = S.mem[(S.R10 + (0))] or 0
        -- 0x0001b188 BEQ
        if S.R15 == S.R13 then S.pc = 0x1b258 else S.pc = 0x1b18c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b180] = 3

EsoDoom.AotBlocks[0x1b18c] = function(S)
        -- 0x0001b18c BNE
        if S.R14 ~= S.R0 then S.pc = 0x1b260 else S.pc = 0x1b190 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b18c] = 1

EsoDoom.AotBlocks[0x1b190] = function(S)
        -- 0x0001b190 LW
        S.R14 = S.mem[(S.R3 + (-656))] or 0
        -- 0x0001b194 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0001b198 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0001b19c BNE
        if S.R14 ~= S.R0 then S.pc = 0x1b26c else S.pc = 0x1b1a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b190] = 4

EsoDoom.AotBlocks[0x1b1a0] = function(S)
        -- 0x0001b1a0 LW
        S.R14 = S.mem[(S.R3 + (-1488))] or 0
        -- 0x0001b1a4 BEQ
        if S.R15 == S.R14 then S.pc = 0x1b380 else S.pc = 0x1b1a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b1a0] = 2

EsoDoom.AotBlocks[0x1b1a8] = function(S)
        -- 0x0001b1a8 LW
        S.R15 = S.mem[(S.R3 + (-772))] or 0
        -- 0x0001b1ac BEQ
        if S.R15 == S.R0 then S.pc = 0x1b244 else S.pc = 0x1b1b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b1a8] = 2

EsoDoom.AotBlocks[0x1b1b0] = function(S)
        -- 0x0001b1b0 LW
        S.R14 = S.mem[(S.R10 + (8))] or 0
        -- 0x0001b1b4 LW
        S.R15 = S.mem[(S.R3 + (-1504))] or 0
        -- 0x0001b1b8 BEQ
        if S.R14 == S.R15 then S.pc = 0x1b4a8 else S.pc = 0x1b1bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b1b0] = 3

EsoDoom.AotBlocks[0x1b1bc] = function(S)
        -- 0x0001b1bc LUI
        S.R15 = 0x498000
        -- 0x0001b1c0 ADDI
        S.R15 = BitAnd((S.R15 + (980)), 0xFFFFFFFF)
        -- 0x0001b1c4 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001b1c8 LW
        S.R12 = S.mem[(S.R15 + (4))] or 0
        -- 0x0001b1cc LW
        S.R13 = S.mem[(S.R15 + (8))] or 0
        -- 0x0001b1d0 LW
        S.R17 = S.mem[(S.R15 + (12))] or 0
        -- 0x0001b1d4 ADD
        S.R15 = BitAnd((S.R11 + S.R12), 0xFFFFFFFF)
        -- 0x0001b1d8 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0001b1dc ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x0001b1e0 ADDI
        S.R10 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001b1e4 BGE
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1b244 else S.pc = 0x1b1e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b1bc] = 11

EsoDoom.AotBlocks[0x1b1e8] = function(S)
        -- 0x0001b1e8 LUI
        S.R15 = 0x499000
        -- 0x0001b1ec ADDI
        S.R15 = BitAnd((S.R15 + (-1468)), 0xFFFFFFFF)
        -- 0x0001b1f0 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001b1f4 BEQ
        if S.R10 == S.R14 then S.pc = 0x1b53c else S.pc = 0x1b1f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b1e8] = 4

EsoDoom.AotBlocks[0x1b1f8] = function(S)
        -- 0x0001b1f8 LW
        S.R11 = S.mem[(S.R15 + (4))] or 0
        -- 0x0001b1fc BEQ
        if S.R14 == S.R11 then S.pc = 0x1b4ec else S.pc = 0x1b200 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b1f8] = 2

EsoDoom.AotBlocks[0x1b200] = function(S)
        -- 0x0001b200 LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x0001b204 BEQ
        if S.R14 == S.R12 then S.pc = 0x1b588 else S.pc = 0x1b208 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b200] = 2

EsoDoom.AotBlocks[0x1b208] = function(S)
        -- 0x0001b208 LW
        S.R15 = S.mem[(S.R15 + (12))] or 0
        -- 0x0001b20c BNE
        if S.R14 ~= S.R15 then S.pc = 0x1b244 else S.pc = 0x1b210 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b208] = 2

EsoDoom.AotBlocks[0x1b210] = function(S)
        -- 0x0001b210 LW
        S.R14 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0001b214 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0001b218 BEQ
        if S.R17 == S.R0 then S.pc = 0x1b5ec else S.pc = 0x1b21c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b210] = 3

EsoDoom.AotBlocks[0x1b21c] = function(S)
        -- 0x0001b21c BNE
        if S.R14 ~= S.R15 then S.pc = 0x1b6a8 else S.pc = 0x1b220 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b21c] = 1

EsoDoom.AotBlocks[0x1b220] = function(S)
        -- 0x0001b220 LW
        S.R15 = S.mem[(S.R3 + (-700))] or 0
        -- 0x0001b224 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001b228 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001b22c SW
        S.mem[(S.R3 + (-700))] = S.R15
        -- 0x0001b230 LW
        S.R14 = S.mem[(S.R3 + (-652))] or 0
        -- 0x0001b234 BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1b658 else S.pc = 0x1b238 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b220] = 6

EsoDoom.AotBlocks[0x1b238] = function(S)
        -- 0x0001b238 LUI
        S.R15 = 0x67000
        -- 0x0001b23c ADDI
        S.R15 = BitAnd((S.R15 + (-884)), 0xFFFFFFFF)
        -- 0x0001b240 SW
        S.mem[(S.R14 + (224))] = S.R15
        -- 0x0001b244 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001b248 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001b24c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001b250 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001b254 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b238] = 8

EsoDoom.AotBlocks[0x1b244] = function(S)
        -- 0x0001b244 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001b248 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001b24c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001b250 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001b254 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b244] = 5

EsoDoom.AotBlocks[0x1b248] = function(S)
        -- 0x0001b248 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001b24c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001b250 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001b254 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b248] = 4

EsoDoom.AotBlocks[0x1b258] = function(S)
        -- 0x0001b258 SLTIU
        S.R14 = (S.R14 < 0x1) and 1 or 0
        -- 0x0001b25c SW
        S.mem[(S.R3 + (-696))] = S.R14
        -- 0x0001b260 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001b264 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001b268 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b258] = 5

EsoDoom.AotBlocks[0x1b260] = function(S)
        -- 0x0001b260 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001b264 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001b268 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b260] = 3

EsoDoom.AotBlocks[0x1b26c] = function(S)
        -- 0x0001b26c LW
        S.R14 = S.mem[(S.R3 + (-696))] or 0
        -- 0x0001b270 BEQ
        if S.R14 == S.R0 then S.pc = 0x1b394 else S.pc = 0x1b274 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b26c] = 2

EsoDoom.AotBlocks[0x1b274] = function(S)
        -- 0x0001b274 ADDI
        S.R15 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0001b278 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x0001b27c ADDI
        S.R14 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0001b280 BLTU
        if S.R14 < S.R15 then S.pc = 0x1b244 else S.pc = 0x1b284 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b274] = 4

EsoDoom.AotBlocks[0x1b284] = function(S)
        -- 0x0001b284 LW
        S.R31 = S.mem[(S.R3 + (-688))] or 0
        -- 0x0001b288 LUI
        S.R14 = 0x485000
        -- 0x0001b28c LW
        S.R6 = S.mem[(S.R3 + (-692))] or 0
        -- 0x0001b290 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001b294 ADDI
        S.R14 = BitAnd((S.R14 + (-1812)), 0xFFFFFFFF)
        -- 0x0001b298 ADDI
        S.R10 = BitAnd((S.R31 + (1)), 0xFFFFFFFF)
        -- 0x0001b29c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0001b2a0 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0x7f)
        -- 0x0001b2a4 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001b2a8 BEQ
        if S.R10 == S.R6 then S.pc = 0x1b3d0 else S.pc = 0x1b2ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b284] = 10

EsoDoom.AotBlocks[0x1b2ac] = function(S)
        -- 0x0001b2ac LUI
        S.R15 = 0x498000
        -- 0x0001b2b0 ADDI
        S.R15 = BitAnd((S.R15 + (1080)), 0xFFFFFFFF)
        -- 0x0001b2b4 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001b2b8 ADDI
        S.R14 = BitAnd((S.R0 + (13)), 0xFFFFFFFF)
        -- 0x0001b2bc ADD
        S.R15 = BitAnd((S.R15 + S.R31), 0xFFFFFFFF)
        -- 0x0001b2c0 SB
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
        -- 0x0001b2c4 SW
        S.mem[(S.R3 + (-688))] = S.R10
        -- 0x0001b2c8 ADDI
        S.R14 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0001b2cc BEQ
        if S.R13 == S.R0 then S.pc = 0x1b618 else S.pc = 0x1b2d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b2ac] = 9

EsoDoom.AotBlocks[0x1b2d0] = function(S)
        -- 0x0001b2d0 LW
        S.R30 = S.mem[(S.R3 + (-652))] or 0
        -- 0x0001b2d4 ADDI
        S.R31 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001b2d8 ANDI
        S.R10 = EsoDoom.BitAnd(S.R14, 0x7f)
        -- 0x0001b2dc LUI
        S.R28 = 0x498000
        -- 0x0001b2e0 ADDI
        S.R28 = BitAnd((S.R28 + (1080)), 0xFFFFFFFF)
        -- 0x0001b2e4 ADDI
        S.R15 = BitAnd((S.R31 + (0)), 0xFFFFFFFF)
        -- 0x0001b2e8 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0001b2ec ADDI
        S.R29 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001b2f0 ADDI
        S.R12 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001b2f4 ADD
        S.R17 = BitAnd((S.R28 + S.R15), 0xFFFFFFFF)
        -- 0x0001b2f8 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001b2fc ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x7f)
        -- 0x0001b300 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0001b304 BEQ
        if S.R6 == S.R15 then S.pc = 0x1b460 else S.pc = 0x1b308 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b2d0] = 14

EsoDoom.AotBlocks[0x1b2dc] = function(S)
        -- 0x0001b2dc LUI
        S.R28 = 0x498000
        -- 0x0001b2e0 ADDI
        S.R28 = BitAnd((S.R28 + (1080)), 0xFFFFFFFF)
        -- 0x0001b2e4 ADDI
        S.R15 = BitAnd((S.R31 + (0)), 0xFFFFFFFF)
        -- 0x0001b2e8 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0001b2ec ADDI
        S.R29 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001b2f0 ADDI
        S.R12 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001b2f4 ADD
        S.R17 = BitAnd((S.R28 + S.R15), 0xFFFFFFFF)
        -- 0x0001b2f8 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001b2fc ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x7f)
        -- 0x0001b300 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0001b304 BEQ
        if S.R6 == S.R15 then S.pc = 0x1b460 else S.pc = 0x1b308 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b2dc] = 11

EsoDoom.AotBlocks[0x1b2f0] = function(S)
        -- 0x0001b2f0 ADDI
        S.R12 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001b2f4 ADD
        S.R17 = BitAnd((S.R28 + S.R15), 0xFFFFFFFF)
        -- 0x0001b2f8 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001b2fc ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x7f)
        -- 0x0001b300 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0001b304 BEQ
        if S.R6 == S.R15 then S.pc = 0x1b460 else S.pc = 0x1b308 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b2f0] = 6

EsoDoom.AotBlocks[0x1b304] = function(S)
        -- 0x0001b304 BEQ
        if S.R6 == S.R15 then S.pc = 0x1b460 else S.pc = 0x1b308 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b304] = 1

EsoDoom.AotBlocks[0x1b308] = function(S)
        -- 0x0001b308 SB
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
        -- 0x0001b30c LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001b310 ADDI
        S.R29 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001b314 BNE
        if S.R13 ~= S.R0 then S.pc = 0x1b2f0 else S.pc = 0x1b318 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b308] = 4

EsoDoom.AotBlocks[0x1b318] = function(S)
        -- 0x0001b318 ADDI
        S.R10 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001b31c SW
        S.mem[(S.R3 + (-688))] = S.R15
        -- 0x0001b320 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0x7f)
        -- 0x0001b324 BEQ
        if S.R6 == S.R10 then S.pc = 0x1b494 else S.pc = 0x1b328 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b318] = 4

EsoDoom.AotBlocks[0x1b324] = function(S)
        -- 0x0001b324 BEQ
        if S.R6 == S.R10 then S.pc = 0x1b494 else S.pc = 0x1b328 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b324] = 1

EsoDoom.AotBlocks[0x1b328] = function(S)
        -- 0x0001b328 LUI
        S.R14 = 0x498000
        -- 0x0001b32c ADDI
        S.R14 = BitAnd((S.R14 + (1080)), 0xFFFFFFFF)
        -- 0x0001b330 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0001b334 ADDI
        S.R14 = BitAnd((S.R0 + (13)), 0xFFFFFFFF)
        -- 0x0001b338 SW
        S.mem[(S.R3 + (-688))] = S.R10
        -- 0x0001b33c SB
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
        -- 0x0001b340 LUI
        S.R15 = 0x498000
        -- 0x0001b344 ADDI
        S.R10 = BitAnd((S.R15 + (996)), 0xFFFFFFFF)
        -- 0x0001b348 ADDI
        S.R12 = BitAnd((S.R0 + (81)), 0xFFFFFFFF)
        -- 0x0001b34c SW
        S.mem[(S.R2 + (12))] = S.R7
        -- 0x0001b350 SW
        S.mem[(S.R3 + (-656))] = S.R0
        -- 0x0001b354 JAL
        S.R1 = 0x1b358
        S.pc = 0x1f2a4
        return
end
EsoDoom.AotBlockInsnCounts[0x1b328] = 12

EsoDoom.AotBlocks[0x1b340] = function(S)
        -- 0x0001b340 LUI
        S.R15 = 0x498000
        -- 0x0001b344 ADDI
        S.R10 = BitAnd((S.R15 + (996)), 0xFFFFFFFF)
        -- 0x0001b348 ADDI
        S.R12 = BitAnd((S.R0 + (81)), 0xFFFFFFFF)
        -- 0x0001b34c SW
        S.mem[(S.R2 + (12))] = S.R7
        -- 0x0001b350 SW
        S.mem[(S.R3 + (-656))] = S.R0
        -- 0x0001b354 JAL
        S.R1 = 0x1b358
        S.pc = 0x1f2a4
        return
end
EsoDoom.AotBlockInsnCounts[0x1b340] = 6

EsoDoom.AotBlocks[0x1b358] = function(S)
        -- 0x0001b358 LW
        S.R7 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001b35c LUI
        S.R15 = 0x498000
        -- 0x0001b360 ADDI
        S.R15 = BitAnd((S.R15 + (996)), 0xFFFFFFFF)
        -- 0x0001b364 LW
        S.R14 = S.mem[(S.R3 + (-652))] or 0
        -- 0x0001b368 SW
        S.mem[(S.R14 + (224))] = S.R15
        -- 0x0001b36c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001b370 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001b374 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001b378 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001b37c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b358] = 10

EsoDoom.AotBlocks[0x1b36c] = function(S)
        -- 0x0001b36c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001b370 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001b374 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001b378 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001b37c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b36c] = 5

EsoDoom.AotBlocks[0x1b370] = function(S)
        -- 0x0001b370 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001b374 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001b378 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001b37c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b370] = 4

EsoDoom.AotBlocks[0x1b380] = function(S)
        -- 0x0001b380 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001b384 ADDI
        S.R14 = BitAnd((S.R0 + (140)), 0xFFFFFFFF)
        -- 0x0001b388 SW
        S.mem[(S.R3 + (-668))] = S.R12
        -- 0x0001b38c SW
        S.mem[(S.R3 + (-680))] = S.R14
        -- 0x0001b390 JAL
        S.pc = 0x1b36c
        return
end
EsoDoom.AotBlockInsnCounts[0x1b380] = 5

EsoDoom.AotBlocks[0x1b394] = function(S)
        -- 0x0001b394 LBU
        do local a = S.R10 + (8); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001b398 LUI
        S.R14 = 0x499000
        -- 0x0001b39c ADDI
        S.R10 = BitAnd((S.R14 + (-1960)), 0xFFFFFFFF)
        -- 0x0001b3a0 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0001b3a4 JAL
        S.R1 = 0x1b3a8
        S.pc = 0x1a6dc
        return
end
EsoDoom.AotBlockInsnCounts[0x1b394] = 5

EsoDoom.AotBlocks[0x1b3a8] = function(S)
        -- 0x0001b3a8 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001b3ac ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001b3b0 LUI
        S.R14 = 0x499000
        -- 0x0001b3b4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x1b434 else S.pc = 0x1b3b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b3a8] = 4

EsoDoom.AotBlocks[0x1b3b8] = function(S)
        -- 0x0001b3b8 ADDI
        S.R13 = BitAnd((S.R0 + (13)), 0xFFFFFFFF)
        -- 0x0001b3bc BEQ
        if S.R11 == S.R13 then S.pc = 0x1b3f0 else S.pc = 0x1b3c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b3b8] = 2

EsoDoom.AotBlocks[0x1b3c0] = function(S)
        -- 0x0001b3c0 ADDI
        S.R14 = BitAnd((S.R0 + (27)), 0xFFFFFFFF)
        -- 0x0001b3c4 BNE
        if S.R11 ~= S.R14 then S.pc = 0x1b370 else S.pc = 0x1b3c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b3c0] = 2

EsoDoom.AotBlocks[0x1b3c8] = function(S)
        -- 0x0001b3c8 SW
        S.mem[(S.R3 + (-656))] = S.R0
        -- 0x0001b3cc JAL
        S.pc = 0x1b370
        return
end
EsoDoom.AotBlockInsnCounts[0x1b3c8] = 2

EsoDoom.AotBlocks[0x1b3d0] = function(S)
        -- 0x0001b3d0 LW
        S.R30 = S.mem[(S.R3 + (-652))] or 0
        -- 0x0001b3d4 LUI
        S.R15 = 0x67000
        -- 0x0001b3d8 ADDI
        S.R15 = BitAnd((S.R15 + (-980)), 0xFFFFFFFF)
        -- 0x0001b3dc SW
        S.mem[(S.R30 + (224))] = S.R15
        -- 0x0001b3e0 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001b3e4 BNE
        if S.R13 ~= S.R0 then S.pc = 0x1b2dc else S.pc = 0x1b3e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b3d0] = 6

EsoDoom.AotBlocks[0x1b3e8] = function(S)
        -- 0x0001b3e8 SW
        S.mem[(S.R30 + (224))] = S.R15
        -- 0x0001b3ec JAL
        S.pc = 0x1b340
        return
end
EsoDoom.AotBlockInsnCounts[0x1b3e8] = 2

EsoDoom.AotBlocks[0x1b3f0] = function(S)
        -- 0x0001b3f0 ADDI
        S.R14 = BitAnd((S.R14 + (-1960)), 0xFFFFFFFF)
        -- 0x0001b3f4 LW
        S.R14 = S.mem[(S.R14 + (100))] or 0
        -- 0x0001b3f8 SW
        S.mem[(S.R3 + (-656))] = S.R0
        -- 0x0001b3fc BEQ
        if S.R14 == S.R0 then S.pc = 0x1b370 else S.pc = 0x1b400 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b3f0] = 4

EsoDoom.AotBlocks[0x1b400] = function(S)
        -- 0x0001b400 LUI
        S.R14 = 0x498000
        -- 0x0001b404 LUI
        S.R11 = 0x499000
        -- 0x0001b408 ADDI
        S.R10 = BitAnd((S.R14 + (996)), 0xFFFFFFFF)
        -- 0x0001b40c ADDI
        S.R11 = BitAnd((S.R11 + (-1944)), 0xFFFFFFFF)
        -- 0x0001b410 ADDI
        S.R12 = BitAnd((S.R0 + (81)), 0xFFFFFFFF)
        -- 0x0001b414 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0001b418 JAL
        S.R1 = 0x1b41c
        S.pc = 0x1f2a4
        return
end
EsoDoom.AotBlockInsnCounts[0x1b400] = 7

EsoDoom.AotBlocks[0x1b41c] = function(S)
        -- 0x0001b41c LW
        S.R13 = S.mem[(S.R3 + (-652))] or 0
        -- 0x0001b420 LUI
        S.R14 = 0x498000
        -- 0x0001b424 ADDI
        S.R14 = BitAnd((S.R14 + (996)), 0xFFFFFFFF)
        -- 0x0001b428 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001b42c SW
        S.mem[(S.R13 + (224))] = S.R14
        -- 0x0001b430 JAL
        S.pc = 0x1b370
        return
end
EsoDoom.AotBlockInsnCounts[0x1b41c] = 6

EsoDoom.AotBlocks[0x1b434] = function(S)
        -- 0x0001b434 LW
        S.R17 = S.mem[(S.R3 + (-688))] or 0
        -- 0x0001b438 LW
        S.R12 = S.mem[(S.R3 + (-692))] or 0
        -- 0x0001b43c ADDI
        S.R13 = BitAnd((S.R17 + (1)), 0xFFFFFFFF)
        -- 0x0001b440 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x7f)
        -- 0x0001b444 BEQ
        if S.R13 == S.R12 then S.pc = 0x1b5d8 else S.pc = 0x1b448 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b434] = 5

EsoDoom.AotBlocks[0x1b448] = function(S)
        -- 0x0001b448 LUI
        S.R12 = 0x498000
        -- 0x0001b44c ADDI
        S.R12 = BitAnd((S.R12 + (1080)), 0xFFFFFFFF)
        -- 0x0001b450 ADD
        S.R12 = BitAnd((S.R12 + S.R17), 0xFFFFFFFF)
        -- 0x0001b454 SW
        S.mem[(S.R3 + (-688))] = S.R13
        -- 0x0001b458 SB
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
        -- 0x0001b45c JAL
        S.pc = 0x1b3b8
        return
end
EsoDoom.AotBlockInsnCounts[0x1b448] = 6

EsoDoom.AotBlocks[0x1b460] = function(S)
        -- 0x0001b460 LUI
        S.R15 = 0x67000
        -- 0x0001b464 ADDI
        S.R15 = BitAnd((S.R15 + (-980)), 0xFFFFFFFF)
        -- 0x0001b468 SW
        S.mem[(S.R30 + (224))] = S.R15
        -- 0x0001b46c LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001b470 BEQ
        if S.R13 == S.R0 then S.pc = 0x1b484 else S.pc = 0x1b474 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b460] = 5

EsoDoom.AotBlocks[0x1b474] = function(S)
        -- 0x0001b474 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0001b478 SW
        S.mem[(S.R30 + (224))] = S.R15
        -- 0x0001b47c LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001b480 BNE
        if S.R13 ~= S.R0 then S.pc = 0x1b474 else S.pc = 0x1b484 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b474] = 4

EsoDoom.AotBlocks[0x1b484] = function(S)
        -- 0x0001b484 ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0001b488 BNE
        if S.R29 ~= S.R0 then S.pc = 0x1b318 else S.pc = 0x1b48c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b484] = 2

EsoDoom.AotBlocks[0x1b48c] = function(S)
        -- 0x0001b48c ADDI
        S.R15 = BitAnd((S.R31 + (0)), 0xFFFFFFFF)
        -- 0x0001b490 JAL
        S.pc = 0x1b324
        return
end
EsoDoom.AotBlockInsnCounts[0x1b48c] = 2

EsoDoom.AotBlocks[0x1b494] = function(S)
        -- 0x0001b494 LW
        S.R30 = S.mem[(S.R3 + (-652))] or 0
        -- 0x0001b498 LUI
        S.R15 = 0x67000
        -- 0x0001b49c ADDI
        S.R15 = BitAnd((S.R15 + (-980)), 0xFFFFFFFF)
        -- 0x0001b4a0 SW
        S.mem[(S.R30 + (224))] = S.R15
        -- 0x0001b4a4 JAL
        S.pc = 0x1b340
        return
end
EsoDoom.AotBlockInsnCounts[0x1b494] = 5

EsoDoom.AotBlocks[0x1b4a8] = function(S)
        -- 0x0001b4a8 LUI
        S.R10 = 0x499000
        -- 0x0001b4ac ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001b4b0 ADDI
        S.R10 = BitAnd((S.R10 + (-1960)), 0xFFFFFFFF)
        -- 0x0001b4b4 SW
        S.mem[(S.R3 + (-656))] = S.R15
        -- 0x0001b4b8 JAL
        S.R1 = 0x1b4bc
        S.pc = 0x1a6c4
        return
end
EsoDoom.AotBlockInsnCounts[0x1b4a8] = 5

EsoDoom.AotBlocks[0x1b4bc] = function(S)
        -- 0x0001b4bc LW
        S.R12 = S.mem[(S.R3 + (-688))] or 0
        -- 0x0001b4c0 LW
        S.R14 = S.mem[(S.R3 + (-692))] or 0
        -- 0x0001b4c4 ADDI
        S.R15 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0001b4c8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x7f)
        -- 0x0001b4cc BEQ
        if S.R15 == S.R14 then S.pc = 0x1b624 else S.pc = 0x1b4d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b4bc] = 5

EsoDoom.AotBlocks[0x1b4d0] = function(S)
        -- 0x0001b4d0 LUI
        S.R14 = 0x498000
        -- 0x0001b4d4 ADDI
        S.R14 = BitAnd((S.R14 + (1080)), 0xFFFFFFFF)
        -- 0x0001b4d8 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0001b4dc ADDI
        S.R12 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0001b4e0 SW
        S.mem[(S.R3 + (-688))] = S.R15
        -- 0x0001b4e4 SB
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
        -- 0x0001b4e8 JAL
        S.pc = 0x1b36c
        return
end
EsoDoom.AotBlockInsnCounts[0x1b4d0] = 7

EsoDoom.AotBlocks[0x1b4ec] = function(S)
        -- 0x0001b4ec LW
        S.R11 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0001b4f0 BEQ
        if S.R12 == S.R0 then S.pc = 0x1b5f8 else S.pc = 0x1b4f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b4ec] = 2

EsoDoom.AotBlocks[0x1b4f4] = function(S)
        -- 0x0001b4f4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001b4f8 BNE
        if S.R11 ~= S.R12 then S.pc = 0x1b774 else S.pc = 0x1b4fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b4f4] = 2

EsoDoom.AotBlocks[0x1b4fc] = function(S)
        -- 0x0001b4fc LW
        S.R12 = S.mem[(S.R3 + (-700))] or 0
        -- 0x0001b500 ADDI
        S.R10 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001b504 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0001b508 SW
        S.mem[(S.R3 + (-700))] = S.R12
        -- 0x0001b50c LW
        S.R11 = S.mem[(S.R3 + (-652))] or 0
        -- 0x0001b510 BGE
        do local a = S.R10; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1b648 else S.pc = 0x1b514 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b4fc] = 6

EsoDoom.AotBlocks[0x1b514] = function(S)
        -- 0x0001b514 ADDI
        S.R10 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0001b518 BGE
        do local a = S.R10; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1b694 else S.pc = 0x1b51c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b514] = 2

EsoDoom.AotBlocks[0x1b51c] = function(S)
        -- 0x0001b51c ADDI
        S.R10 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001b520 BGE
        do local a = S.R10; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1b754 else S.pc = 0x1b524 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b51c] = 2

EsoDoom.AotBlocks[0x1b524] = function(S)
        -- 0x0001b524 ADDI
        S.R10 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x0001b528 BGE
        do local a = S.R10; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1b77c else S.pc = 0x1b52c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b524] = 2

EsoDoom.AotBlocks[0x1b52c] = function(S)
        -- 0x0001b52c LUI
        S.R12 = 0x67000
        -- 0x0001b530 ADDI
        S.R12 = BitAnd((S.R12 + (-960)), 0xFFFFFFFF)
        -- 0x0001b534 SW
        S.mem[(S.R11 + (224))] = S.R12
        -- 0x0001b538 JAL
        S.pc = 0x1b200
        return
end
EsoDoom.AotBlockInsnCounts[0x1b52c] = 4

EsoDoom.AotBlocks[0x1b53c] = function(S)
        -- 0x0001b53c LW
        S.R10 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0001b540 BEQ
        if S.R11 == S.R0 then S.pc = 0x1b604 else S.pc = 0x1b544 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b53c] = 2

EsoDoom.AotBlocks[0x1b544] = function(S)
        -- 0x0001b544 BNE
        if S.R10 ~= S.R0 then S.pc = 0x1b6a4 else S.pc = 0x1b548 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b544] = 1

EsoDoom.AotBlocks[0x1b548] = function(S)
        -- 0x0001b548 LW
        S.R11 = S.mem[(S.R3 + (-700))] or 0
        -- 0x0001b54c ADDI
        S.R6 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001b550 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0001b554 SW
        S.mem[(S.R3 + (-700))] = S.R11
        -- 0x0001b558 LW
        S.R10 = S.mem[(S.R3 + (-652))] or 0
        -- 0x0001b55c BGE
        do local a = S.R6; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1b674 else S.pc = 0x1b560 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b548] = 6

EsoDoom.AotBlocks[0x1b550] = function(S)
        -- 0x0001b550 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0001b554 SW
        S.mem[(S.R3 + (-700))] = S.R11
        -- 0x0001b558 LW
        S.R10 = S.mem[(S.R3 + (-652))] or 0
        -- 0x0001b55c BGE
        do local a = S.R6; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1b674 else S.pc = 0x1b560 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b550] = 4

EsoDoom.AotBlocks[0x1b560] = function(S)
        -- 0x0001b560 ADDI
        S.R6 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0001b564 BGE
        do local a = S.R6; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1b6f4 else S.pc = 0x1b568 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b560] = 2

EsoDoom.AotBlocks[0x1b568] = function(S)
        -- 0x0001b568 ADDI
        S.R6 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001b56c BGE
        do local a = S.R6; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1b764 else S.pc = 0x1b570 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b568] = 2

EsoDoom.AotBlocks[0x1b570] = function(S)
        -- 0x0001b570 ADDI
        S.R6 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x0001b574 BGE
        do local a = S.R6; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1b78c else S.pc = 0x1b578 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b570] = 2

EsoDoom.AotBlocks[0x1b578] = function(S)
        -- 0x0001b578 LUI
        S.R11 = 0x67000
        -- 0x0001b57c ADDI
        S.R11 = BitAnd((S.R11 + (-960)), 0xFFFFFFFF)
        -- 0x0001b580 SW
        S.mem[(S.R10 + (224))] = S.R11
        -- 0x0001b584 JAL
        S.pc = 0x1b1f8
        return
end
EsoDoom.AotBlockInsnCounts[0x1b578] = 4

EsoDoom.AotBlocks[0x1b588] = function(S)
        -- 0x0001b588 LW
        S.R12 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0001b58c BEQ
        if S.R13 == S.R0 then S.pc = 0x1b60c else S.pc = 0x1b590 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b588] = 2

EsoDoom.AotBlocks[0x1b590] = function(S)
        -- 0x0001b590 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001b594 BNE
        if S.R12 ~= S.R13 then S.pc = 0x1b720 else S.pc = 0x1b598 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b590] = 2

EsoDoom.AotBlocks[0x1b598] = function(S)
        -- 0x0001b598 LW
        S.R13 = S.mem[(S.R3 + (-700))] or 0
        -- 0x0001b59c ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001b5a0 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0001b5a4 SW
        S.mem[(S.R3 + (-700))] = S.R13
        -- 0x0001b5a8 LW
        S.R12 = S.mem[(S.R3 + (-652))] or 0
        -- 0x0001b5ac BGE
        do local a = S.R11; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1b638 else S.pc = 0x1b5b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b598] = 6

EsoDoom.AotBlocks[0x1b5b0] = function(S)
        -- 0x0001b5b0 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0001b5b4 BGE
        do local a = S.R11; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1b684 else S.pc = 0x1b5b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b5b0] = 2

EsoDoom.AotBlocks[0x1b5b8] = function(S)
        -- 0x0001b5b8 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001b5bc BGE
        do local a = S.R11; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1b744 else S.pc = 0x1b5c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b5b8] = 2

EsoDoom.AotBlocks[0x1b5c0] = function(S)
        -- 0x0001b5c0 ADDI
        S.R11 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x0001b5c4 BGE
        do local a = S.R11; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1b79c else S.pc = 0x1b5c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b5c0] = 2

EsoDoom.AotBlocks[0x1b5c8] = function(S)
        -- 0x0001b5c8 LUI
        S.R13 = 0x67000
        -- 0x0001b5cc ADDI
        S.R13 = BitAnd((S.R13 + (-960)), 0xFFFFFFFF)
        -- 0x0001b5d0 SW
        S.mem[(S.R12 + (224))] = S.R13
        -- 0x0001b5d4 JAL
        S.pc = 0x1b208
        return
end
EsoDoom.AotBlockInsnCounts[0x1b5c8] = 4

EsoDoom.AotBlocks[0x1b5d8] = function(S)
        -- 0x0001b5d8 LW
        S.R12 = S.mem[(S.R3 + (-652))] or 0
        -- 0x0001b5dc LUI
        S.R13 = 0x67000
        -- 0x0001b5e0 ADDI
        S.R13 = BitAnd((S.R13 + (-980)), 0xFFFFFFFF)
        -- 0x0001b5e4 SW
        S.mem[(S.R12 + (224))] = S.R13
        -- 0x0001b5e8 JAL
        S.pc = 0x1b3b8
        return
end
EsoDoom.AotBlockInsnCounts[0x1b5d8] = 5

EsoDoom.AotBlocks[0x1b5ec] = function(S)
        -- 0x0001b5ec BEQ
        if S.R14 == S.R15 then S.pc = 0x1b220 else S.pc = 0x1b5f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b5ec] = 1

EsoDoom.AotBlocks[0x1b5f0] = function(S)
        -- 0x0001b5f0 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001b5f4 JAL
        S.pc = 0x1b248
        return
end
EsoDoom.AotBlockInsnCounts[0x1b5f0] = 2

EsoDoom.AotBlocks[0x1b5f8] = function(S)
        -- 0x0001b5f8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001b5fc BNE
        if S.R11 ~= S.R12 then S.pc = 0x1b200 else S.pc = 0x1b600 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b5f8] = 2

EsoDoom.AotBlocks[0x1b600] = function(S)
        -- 0x0001b600 JAL
        S.pc = 0x1b4fc
        return
end
EsoDoom.AotBlockInsnCounts[0x1b600] = 1

EsoDoom.AotBlocks[0x1b604] = function(S)
        -- 0x0001b604 BNE
        if S.R10 ~= S.R0 then S.pc = 0x1b1f8 else S.pc = 0x1b608 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b604] = 1

EsoDoom.AotBlocks[0x1b608] = function(S)
        -- 0x0001b608 JAL
        S.pc = 0x1b548
        return
end
EsoDoom.AotBlockInsnCounts[0x1b608] = 1

EsoDoom.AotBlocks[0x1b60c] = function(S)
        -- 0x0001b60c ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001b610 BNE
        if S.R12 ~= S.R13 then S.pc = 0x1b208 else S.pc = 0x1b614 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b60c] = 2

EsoDoom.AotBlocks[0x1b614] = function(S)
        -- 0x0001b614 JAL
        S.pc = 0x1b598
        return
end
EsoDoom.AotBlockInsnCounts[0x1b614] = 1

EsoDoom.AotBlocks[0x1b618] = function(S)
        -- 0x0001b618 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001b61c ANDI
        S.R10 = EsoDoom.BitAnd(S.R14, 0x7f)
        -- 0x0001b620 JAL
        S.pc = 0x1b324
        return
end
EsoDoom.AotBlockInsnCounts[0x1b618] = 3

EsoDoom.AotBlocks[0x1b624] = function(S)
        -- 0x0001b624 LW
        S.R14 = S.mem[(S.R3 + (-652))] or 0
        -- 0x0001b628 LUI
        S.R15 = 0x67000
        -- 0x0001b62c ADDI
        S.R15 = BitAnd((S.R15 + (-980)), 0xFFFFFFFF)
        -- 0x0001b630 SW
        S.mem[(S.R14 + (224))] = S.R15
        -- 0x0001b634 JAL
        S.pc = 0x1b36c
        return
end
EsoDoom.AotBlockInsnCounts[0x1b624] = 5

EsoDoom.AotBlocks[0x1b638] = function(S)
        -- 0x0001b638 LUI
        S.R13 = 0x67000
        -- 0x0001b63c ADDI
        S.R13 = BitAnd((S.R13 + (-884)), 0xFFFFFFFF)
        -- 0x0001b640 SW
        S.mem[(S.R12 + (224))] = S.R13
        -- 0x0001b644 JAL
        S.pc = 0x1b208
        return
end
EsoDoom.AotBlockInsnCounts[0x1b638] = 4

EsoDoom.AotBlocks[0x1b648] = function(S)
        -- 0x0001b648 LUI
        S.R12 = 0x67000
        -- 0x0001b64c ADDI
        S.R12 = BitAnd((S.R12 + (-884)), 0xFFFFFFFF)
        -- 0x0001b650 SW
        S.mem[(S.R11 + (224))] = S.R12
        -- 0x0001b654 JAL
        S.pc = 0x1b200
        return
end
EsoDoom.AotBlockInsnCounts[0x1b648] = 4

EsoDoom.AotBlocks[0x1b658] = function(S)
        -- 0x0001b658 ADDI
        S.R13 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0001b65c BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1b704 else S.pc = 0x1b660 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b658] = 2

EsoDoom.AotBlocks[0x1b660] = function(S)
        -- 0x0001b660 LUI
        S.R15 = 0x67000
        -- 0x0001b664 ADDI
        S.R15 = BitAnd((S.R15 + (-900)), 0xFFFFFFFF)
        -- 0x0001b668 SW
        S.mem[(S.R14 + (224))] = S.R15
        -- 0x0001b66c ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001b670 JAL
        S.pc = 0x1b248
        return
end
EsoDoom.AotBlockInsnCounts[0x1b660] = 5

EsoDoom.AotBlocks[0x1b674] = function(S)
        -- 0x0001b674 LUI
        S.R11 = 0x67000
        -- 0x0001b678 ADDI
        S.R11 = BitAnd((S.R11 + (-884)), 0xFFFFFFFF)
        -- 0x0001b67c SW
        S.mem[(S.R10 + (224))] = S.R11
        -- 0x0001b680 JAL
        S.pc = 0x1b1f8
        return
end
EsoDoom.AotBlockInsnCounts[0x1b674] = 4

EsoDoom.AotBlocks[0x1b684] = function(S)
        -- 0x0001b684 LUI
        S.R13 = 0x67000
        -- 0x0001b688 ADDI
        S.R13 = BitAnd((S.R13 + (-900)), 0xFFFFFFFF)
        -- 0x0001b68c SW
        S.mem[(S.R12 + (224))] = S.R13
        -- 0x0001b690 JAL
        S.pc = 0x1b208
        return
end
EsoDoom.AotBlockInsnCounts[0x1b684] = 4

EsoDoom.AotBlocks[0x1b694] = function(S)
        -- 0x0001b694 LUI
        S.R12 = 0x67000
        -- 0x0001b698 ADDI
        S.R12 = BitAnd((S.R12 + (-900)), 0xFFFFFFFF)
        -- 0x0001b69c SW
        S.mem[(S.R11 + (224))] = S.R12
        -- 0x0001b6a0 JAL
        S.pc = 0x1b200
        return
end
EsoDoom.AotBlockInsnCounts[0x1b694] = 4

EsoDoom.AotBlocks[0x1b6a4] = function(S)
        -- 0x0001b6a4 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001b6a8 LUI
        S.R10 = 0x499000
        -- 0x0001b6ac ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001b6b0 ADDI
        S.R10 = BitAnd((S.R10 + (-1960)), 0xFFFFFFFF)
        -- 0x0001b6b4 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0001b6b8 SW
        S.mem[(S.R3 + (-656))] = S.R14
        -- 0x0001b6bc JAL
        S.R1 = 0x1b6c0
        S.pc = 0x1a6c4
        return
end
EsoDoom.AotBlockInsnCounts[0x1b6a4] = 7

EsoDoom.AotBlocks[0x1b6a8] = function(S)
        -- 0x0001b6a8 LUI
        S.R10 = 0x499000
        -- 0x0001b6ac ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001b6b0 ADDI
        S.R10 = BitAnd((S.R10 + (-1960)), 0xFFFFFFFF)
        -- 0x0001b6b4 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0001b6b8 SW
        S.mem[(S.R3 + (-656))] = S.R14
        -- 0x0001b6bc JAL
        S.R1 = 0x1b6c0
        S.pc = 0x1a6c4
        return
end
EsoDoom.AotBlockInsnCounts[0x1b6a8] = 6

EsoDoom.AotBlocks[0x1b6c0] = function(S)
        -- 0x0001b6c0 LW
        S.R11 = S.mem[(S.R3 + (-688))] or 0
        -- 0x0001b6c4 LW
        S.R14 = S.mem[(S.R3 + (-692))] or 0
        -- 0x0001b6c8 ADDI
        S.R13 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0001b6cc ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x7f)
        -- 0x0001b6d0 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001b6d4 BEQ
        if S.R13 == S.R14 then S.pc = 0x1b624 else S.pc = 0x1b6d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b6c0] = 6

EsoDoom.AotBlocks[0x1b6d8] = function(S)
        -- 0x0001b6d8 LUI
        S.R14 = 0x498000
        -- 0x0001b6dc ADDI
        S.R14 = BitAnd((S.R14 + (1080)), 0xFFFFFFFF)
        -- 0x0001b6e0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001b6e4 ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x0001b6e8 SW
        S.mem[(S.R3 + (-688))] = S.R13
        -- 0x0001b6ec SB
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
        -- 0x0001b6f0 JAL
        S.pc = 0x1b36c
        return
end
EsoDoom.AotBlockInsnCounts[0x1b6d8] = 7

EsoDoom.AotBlocks[0x1b6f4] = function(S)
        -- 0x0001b6f4 LUI
        S.R11 = 0x67000
        -- 0x0001b6f8 ADDI
        S.R11 = BitAnd((S.R11 + (-900)), 0xFFFFFFFF)
        -- 0x0001b6fc SW
        S.mem[(S.R10 + (224))] = S.R11
        -- 0x0001b700 JAL
        S.pc = 0x1b1f8
        return
end
EsoDoom.AotBlockInsnCounts[0x1b6f4] = 4

EsoDoom.AotBlocks[0x1b704] = function(S)
        -- 0x0001b704 ADDI
        S.R13 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001b708 BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1b728 else S.pc = 0x1b70c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b704] = 2

EsoDoom.AotBlocks[0x1b70c] = function(S)
        -- 0x0001b70c LUI
        S.R15 = 0x67000
        -- 0x0001b710 ADDI
        S.R15 = BitAnd((S.R15 + (-920)), 0xFFFFFFFF)
        -- 0x0001b714 SW
        S.mem[(S.R14 + (224))] = S.R15
        -- 0x0001b718 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001b71c JAL
        S.pc = 0x1b248
        return
end
EsoDoom.AotBlockInsnCounts[0x1b70c] = 5

EsoDoom.AotBlocks[0x1b720] = function(S)
        -- 0x0001b720 ADDI
        S.R15 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0001b724 JAL
        S.pc = 0x1b6a8
        return
end
EsoDoom.AotBlockInsnCounts[0x1b720] = 2

EsoDoom.AotBlocks[0x1b728] = function(S)
        -- 0x0001b728 ADDI
        S.R13 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x0001b72c BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1b7ac else S.pc = 0x1b730 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b728] = 2

EsoDoom.AotBlocks[0x1b730] = function(S)
        -- 0x0001b730 LUI
        S.R15 = 0x67000
        -- 0x0001b734 ADDI
        S.R15 = BitAnd((S.R15 + (-940)), 0xFFFFFFFF)
        -- 0x0001b738 SW
        S.mem[(S.R14 + (224))] = S.R15
        -- 0x0001b73c ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001b740 JAL
        S.pc = 0x1b248
        return
end
EsoDoom.AotBlockInsnCounts[0x1b730] = 5

EsoDoom.AotBlocks[0x1b744] = function(S)
        -- 0x0001b744 LUI
        S.R13 = 0x67000
        -- 0x0001b748 ADDI
        S.R13 = BitAnd((S.R13 + (-920)), 0xFFFFFFFF)
        -- 0x0001b74c SW
        S.mem[(S.R12 + (224))] = S.R13
        -- 0x0001b750 JAL
        S.pc = 0x1b208
        return
end
EsoDoom.AotBlockInsnCounts[0x1b744] = 4

EsoDoom.AotBlocks[0x1b754] = function(S)
        -- 0x0001b754 LUI
        S.R12 = 0x67000
        -- 0x0001b758 ADDI
        S.R12 = BitAnd((S.R12 + (-920)), 0xFFFFFFFF)
        -- 0x0001b75c SW
        S.mem[(S.R11 + (224))] = S.R12
        -- 0x0001b760 JAL
        S.pc = 0x1b200
        return
end
EsoDoom.AotBlockInsnCounts[0x1b754] = 4

EsoDoom.AotBlocks[0x1b764] = function(S)
        -- 0x0001b764 LUI
        S.R11 = 0x67000
        -- 0x0001b768 ADDI
        S.R11 = BitAnd((S.R11 + (-920)), 0xFFFFFFFF)
        -- 0x0001b76c SW
        S.mem[(S.R10 + (224))] = S.R11
        -- 0x0001b770 JAL
        S.pc = 0x1b1f8
        return
end
EsoDoom.AotBlockInsnCounts[0x1b764] = 4

EsoDoom.AotBlocks[0x1b774] = function(S)
        -- 0x0001b774 ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0001b778 JAL
        S.pc = 0x1b6a8
        return
end
EsoDoom.AotBlockInsnCounts[0x1b774] = 2

EsoDoom.AotBlocks[0x1b77c] = function(S)
        -- 0x0001b77c LUI
        S.R12 = 0x67000
        -- 0x0001b780 ADDI
        S.R12 = BitAnd((S.R12 + (-940)), 0xFFFFFFFF)
        -- 0x0001b784 SW
        S.mem[(S.R11 + (224))] = S.R12
        -- 0x0001b788 JAL
        S.pc = 0x1b200
        return
end
EsoDoom.AotBlockInsnCounts[0x1b77c] = 4

EsoDoom.AotBlocks[0x1b78c] = function(S)
        -- 0x0001b78c LUI
        S.R11 = 0x67000
        -- 0x0001b790 ADDI
        S.R11 = BitAnd((S.R11 + (-940)), 0xFFFFFFFF)
        -- 0x0001b794 SW
        S.mem[(S.R10 + (224))] = S.R11
        -- 0x0001b798 JAL
        S.pc = 0x1b1f8
        return
end
EsoDoom.AotBlockInsnCounts[0x1b78c] = 4

EsoDoom.AotBlocks[0x1b79c] = function(S)
        -- 0x0001b79c LUI
        S.R13 = 0x67000
        -- 0x0001b7a0 ADDI
        S.R13 = BitAnd((S.R13 + (-940)), 0xFFFFFFFF)
        -- 0x0001b7a4 SW
        S.mem[(S.R12 + (224))] = S.R13
        -- 0x0001b7a8 JAL
        S.pc = 0x1b208
        return
end
EsoDoom.AotBlockInsnCounts[0x1b79c] = 4

EsoDoom.AotBlocks[0x1b7ac] = function(S)
        -- 0x0001b7ac LUI
        S.R15 = 0x67000
        -- 0x0001b7b0 ADDI
        S.R15 = BitAnd((S.R15 + (-960)), 0xFFFFFFFF)
        -- 0x0001b7b4 SW
        S.mem[(S.R14 + (224))] = S.R15
        -- 0x0001b7b8 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001b7bc JAL
        S.pc = 0x1b248
        return
end
EsoDoom.AotBlockInsnCounts[0x1b7ac] = 5

EsoDoom.AotBlocks[0x1b7c0] = function(S)
        -- 0x0001b7c0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b7c0] = 1

EsoDoom.AotBlocks[0x1b7c4] = function(S)
        -- 0x0001b7c4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b7c4] = 1

EsoDoom.AotBlocks[0x1b7c8] = function(S)
        -- 0x0001b7c8 LUI
        S.R10 = 0x68000
        -- 0x0001b7cc ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x0001b7d0 ADDI
        S.R11 = BitAnd((S.R3 + (-632)), 0xFFFFFFFF)
        -- 0x0001b7d4 ADDI
        S.R10 = BitAnd((S.R10 + (-672)), 0xFFFFFFFF)
        -- 0x0001b7d8 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x0001b7dc SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x0001b7e0 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x0001b7e4 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x0001b7e8 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x0001b7ec JAL
        S.R1 = 0x1b7f0
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1b7c8] = 10

EsoDoom.AotBlocks[0x1b7f0] = function(S)
        -- 0x0001b7f0 LUI
        S.R10 = 0x68000
        -- 0x0001b7f4 ADDI
        S.R11 = BitAnd((S.R3 + (-1720)), 0xFFFFFFFF)
        -- 0x0001b7f8 ADDI
        S.R10 = BitAnd((S.R10 + (-656)), 0xFFFFFFFF)
        -- 0x0001b7fc JAL
        S.R1 = 0x1b800
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1b7f0] = 4

EsoDoom.AotBlocks[0x1b800] = function(S)
        -- 0x0001b800 LUI
        S.R10 = 0x68000
        -- 0x0001b804 ADDI
        S.R11 = BitAnd((S.R3 + (-636)), 0xFFFFFFFF)
        -- 0x0001b808 ADDI
        S.R10 = BitAnd((S.R10 + (-640)), 0xFFFFFFFF)
        -- 0x0001b80c JAL
        S.R1 = 0x1b810
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1b800] = 4

EsoDoom.AotBlocks[0x1b810] = function(S)
        -- 0x0001b810 LUI
        S.R10 = 0x68000
        -- 0x0001b814 ADDI
        S.R11 = BitAnd((S.R3 + (-1724)), 0xFFFFFFFF)
        -- 0x0001b818 ADDI
        S.R10 = BitAnd((S.R10 + (-624)), 0xFFFFFFFF)
        -- 0x0001b81c JAL
        S.R1 = 0x1b820
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1b810] = 4

EsoDoom.AotBlocks[0x1b820] = function(S)
        -- 0x0001b820 LUI
        S.R10 = 0x68000
        -- 0x0001b824 ADDI
        S.R11 = BitAnd((S.R3 + (-1728)), 0xFFFFFFFF)
        -- 0x0001b828 ADDI
        S.R10 = BitAnd((S.R10 + (-608)), 0xFFFFFFFF)
        -- 0x0001b82c JAL
        S.R1 = 0x1b830
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1b820] = 4

EsoDoom.AotBlocks[0x1b830] = function(S)
        -- 0x0001b830 LUI
        S.R10 = 0x68000
        -- 0x0001b834 ADDI
        S.R11 = BitAnd((S.R3 + (-640)), 0xFFFFFFFF)
        -- 0x0001b838 ADDI
        S.R10 = BitAnd((S.R10 + (-584)), 0xFFFFFFFF)
        -- 0x0001b83c JAL
        S.R1 = 0x1b840
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1b830] = 4

EsoDoom.AotBlocks[0x1b840] = function(S)
        -- 0x0001b840 LUI
        S.R10 = 0x68000
        -- 0x0001b844 ADDI
        S.R11 = BitAnd((S.R3 + (-644)), 0xFFFFFFFF)
        -- 0x0001b848 ADDI
        S.R10 = BitAnd((S.R10 + (-564)), 0xFFFFFFFF)
        -- 0x0001b84c JAL
        S.R1 = 0x1b850
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1b840] = 4

EsoDoom.AotBlocks[0x1b850] = function(S)
        -- 0x0001b850 LUI
        S.R10 = 0x68000
        -- 0x0001b854 ADDI
        S.R11 = BitAnd((S.R3 + (-648)), 0xFFFFFFFF)
        -- 0x0001b858 ADDI
        S.R10 = BitAnd((S.R10 + (-544)), 0xFFFFFFFF)
        -- 0x0001b85c LUI
        S.R9 = 0x48e000
        -- 0x0001b860 LUI
        S.R18 = 0x68000
        -- 0x0001b864 JAL
        S.R1 = 0x1b868
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1b850] = 6

EsoDoom.AotBlocks[0x1b868] = function(S)
        -- 0x0001b868 ADDI
        S.R9 = BitAnd((S.R9 + (1600)), 0xFFFFFFFF)
        -- 0x0001b86c ADDI
        S.R18 = BitAnd((S.R18 + (-520)), 0xFFFFFFFF)
        -- 0x0001b870 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001b874 ADDI
        S.R19 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0001b878 ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001b87c ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001b880 ADDI
        S.R11 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0001b884 ADDI
        S.R10 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x0001b888 JAL
        S.R1 = 0x1b88c
        S.pc = 0x1f4a0
        return
end
EsoDoom.AotBlockInsnCounts[0x1b868] = 9

EsoDoom.AotBlocks[0x1b878] = function(S)
        -- 0x0001b878 ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001b87c ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001b880 ADDI
        S.R11 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0001b884 ADDI
        S.R10 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x0001b888 JAL
        S.R1 = 0x1b88c
        S.pc = 0x1f4a0
        return
end
EsoDoom.AotBlockInsnCounts[0x1b878] = 5

EsoDoom.AotBlocks[0x1b88c] = function(S)
        -- 0x0001b88c ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001b890 ADDI
        S.R10 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x0001b894 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0001b898 JAL
        S.R1 = 0x1b89c
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1b88c] = 4

EsoDoom.AotBlocks[0x1b89c] = function(S)
        -- 0x0001b89c ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x0001b8a0 BNE
        if S.R8 ~= S.R19 then S.pc = 0x1b878 else S.pc = 0x1b8a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b89c] = 2

EsoDoom.AotBlocks[0x1b8a4] = function(S)
        -- 0x0001b8a4 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0001b8a8 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0001b8ac LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x0001b8b0 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x0001b8b4 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001b8b8 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0001b8bc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b8a4] = 7

EsoDoom.AotBlocks[0x1b8c0] = function(S)
        -- 0x0001b8c0 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0001b8c4 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0001b8c8 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001b8cc ADDI
        S.R10 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x0001b8d0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0001b8d4 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0001b8d8 JAL
        S.R1 = 0x1b8dc
        S.pc = 0x4bc18
        return
end
EsoDoom.AotBlockInsnCounts[0x1b8c0] = 7

EsoDoom.AotBlocks[0x1b8dc] = function(S)
        -- 0x0001b8dc LW
        S.R14 = S.mem[(S.R3 + (-624))] or 0
        -- 0x0001b8e0 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001b8e4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001b8e8 SW
        S.mem[(S.R10 + (0))] = S.R8
        -- 0x0001b8ec LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001b8f0 SW
        S.mem[(S.R10 + (4))] = S.R11
        -- 0x0001b8f4 SW
        S.mem[(S.R10 + (8))] = S.R14
        -- 0x0001b8f8 SW
        S.mem[(S.R3 + (-624))] = S.R10
        -- 0x0001b8fc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001b900 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b8dc] = 10

EsoDoom.AotBlocks[0x1b904] = function(S)
        -- 0x0001b904 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b904] = 1

EsoDoom.AotBlocks[0x1b908] = function(S)
        -- 0x0001b908 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001b90c SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x0001b910 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0001b914 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001b918 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001b91c JAL
        S.R1 = 0x1b920
        S.pc = 0x549fc
        return
end
EsoDoom.AotBlockInsnCounts[0x1b908] = 6

EsoDoom.AotBlocks[0x1b920] = function(S)
        -- 0x0001b920 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 1), 0xFFFFFFFF)
        -- 0x0001b924 ADDI
        S.R9 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x0001b928 SUB
        S.R9 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x0001b92c BGE
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1b94c else S.pc = 0x1b930 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b920] = 4

EsoDoom.AotBlocks[0x1b930] = function(S)
        -- 0x0001b930 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0001b934 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001b938 ADDI
        S.R10 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0001b93c ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0001b940 JAL
        S.R1 = 0x1b944
        S.pc = 0x52f6c
        return
end
EsoDoom.AotBlockInsnCounts[0x1b930] = 5

EsoDoom.AotBlocks[0x1b938] = function(S)
        -- 0x0001b938 ADDI
        S.R10 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0001b93c ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0001b940 JAL
        S.R1 = 0x1b944
        S.pc = 0x52f6c
        return
end
EsoDoom.AotBlockInsnCounts[0x1b938] = 3

EsoDoom.AotBlocks[0x1b944] = function(S)
        -- 0x0001b944 BNE
        if S.R9 ~= S.R8 then S.pc = 0x1b938 else S.pc = 0x1b948 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b944] = 1

EsoDoom.AotBlocks[0x1b948] = function(S)
        -- 0x0001b948 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001b94c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001b950 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001b954 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001b958 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0001b95c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001b960 JAL
        S.pc = 0x530e8
        return
end
EsoDoom.AotBlockInsnCounts[0x1b948] = 7

EsoDoom.AotBlocks[0x1b94c] = function(S)
        -- 0x0001b94c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001b950 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001b954 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001b958 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0001b95c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001b960 JAL
        S.pc = 0x530e8
        return
end
EsoDoom.AotBlockInsnCounts[0x1b94c] = 6

EsoDoom.AotBlocks[0x1b964] = function(S)
        -- 0x0001b964 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001b968 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0001b96c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001b970 ADDI
        S.R8 = BitAnd((S.R0 + (75)), 0xFFFFFFFF)
        -- 0x0001b974 ADDI
        S.R10 = BitAnd((S.R0 + (61)), 0xFFFFFFFF)
        -- 0x0001b978 ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x0001b97c JAL
        S.R1 = 0x1b980
        S.pc = 0x52f6c
        return
end
EsoDoom.AotBlockInsnCounts[0x1b964] = 7

EsoDoom.AotBlocks[0x1b974] = function(S)
        -- 0x0001b974 ADDI
        S.R10 = BitAnd((S.R0 + (61)), 0xFFFFFFFF)
        -- 0x0001b978 ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x0001b97c JAL
        S.R1 = 0x1b980
        S.pc = 0x52f6c
        return
end
EsoDoom.AotBlockInsnCounts[0x1b974] = 3

EsoDoom.AotBlocks[0x1b980] = function(S)
        -- 0x0001b980 BNE
        if S.R8 ~= S.R0 then S.pc = 0x1b974 else S.pc = 0x1b984 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b980] = 1

EsoDoom.AotBlocks[0x1b984] = function(S)
        -- 0x0001b984 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001b988 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001b98c ADDI
        S.R10 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0001b990 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001b994 JAL
        S.pc = 0x52f6c
        return
end
EsoDoom.AotBlockInsnCounts[0x1b984] = 5

EsoDoom.AotBlocks[0x1b998] = function(S)
        -- 0x0001b998 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001b99c SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0001b9a0 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0001b9a4 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001b9a8 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x0001b9ac ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001b9b0 ADDI
        S.R8 = BitAnd((S.R0 + (75)), 0xFFFFFFFF)
        -- 0x0001b9b4 ADDI
        S.R10 = BitAnd((S.R0 + (61)), 0xFFFFFFFF)
        -- 0x0001b9b8 ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x0001b9bc JAL
        S.R1 = 0x1b9c0
        S.pc = 0x52f6c
        return
end
EsoDoom.AotBlockInsnCounts[0x1b998] = 10

EsoDoom.AotBlocks[0x1b9b4] = function(S)
        -- 0x0001b9b4 ADDI
        S.R10 = BitAnd((S.R0 + (61)), 0xFFFFFFFF)
        -- 0x0001b9b8 ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x0001b9bc JAL
        S.R1 = 0x1b9c0
        S.pc = 0x52f6c
        return
end
EsoDoom.AotBlockInsnCounts[0x1b9b4] = 3

EsoDoom.AotBlocks[0x1b9c0] = function(S)
        -- 0x0001b9c0 BNE
        if S.R8 ~= S.R0 then S.pc = 0x1b9b4 else S.pc = 0x1b9c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b9c0] = 1

EsoDoom.AotBlocks[0x1b9c4] = function(S)
        -- 0x0001b9c4 ADDI
        S.R10 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0001b9c8 JAL
        S.R1 = 0x1b9cc
        S.pc = 0x52f6c
        return
end
EsoDoom.AotBlockInsnCounts[0x1b9c4] = 2

EsoDoom.AotBlocks[0x1b9cc] = function(S)
        -- 0x0001b9cc ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001b9d0 JAL
        S.R1 = 0x1b9d4
        S.pc = 0x549fc
        return
end
EsoDoom.AotBlockInsnCounts[0x1b9cc] = 2

EsoDoom.AotBlocks[0x1b9d4] = function(S)
        -- 0x0001b9d4 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R10, 1), 0xFFFFFFFF)
        -- 0x0001b9d8 ADDI
        S.R9 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x0001b9dc SUB
        S.R9 = BitAnd((S.R9 - S.R15), 0xFFFFFFFF)
        -- 0x0001b9e0 BGE
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1b9f4 else S.pc = 0x1b9e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b9d4] = 4

EsoDoom.AotBlocks[0x1b9e4] = function(S)
        -- 0x0001b9e4 ADDI
        S.R10 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0001b9e8 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0001b9ec JAL
        S.R1 = 0x1b9f0
        S.pc = 0x52f6c
        return
end
EsoDoom.AotBlockInsnCounts[0x1b9e4] = 3

EsoDoom.AotBlocks[0x1b9f0] = function(S)
        -- 0x0001b9f0 BNE
        if S.R9 ~= S.R8 then S.pc = 0x1b9e4 else S.pc = 0x1b9f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1b9f0] = 1

EsoDoom.AotBlocks[0x1b9f4] = function(S)
        -- 0x0001b9f4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001b9f8 JAL
        S.R1 = 0x1b9fc
        S.pc = 0x530e8
        return
end
EsoDoom.AotBlockInsnCounts[0x1b9f4] = 2

EsoDoom.AotBlocks[0x1b9fc] = function(S)
        -- 0x0001b9fc ADDI
        S.R8 = BitAnd((S.R0 + (75)), 0xFFFFFFFF)
        -- 0x0001ba00 ADDI
        S.R10 = BitAnd((S.R0 + (61)), 0xFFFFFFFF)
        -- 0x0001ba04 ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x0001ba08 JAL
        S.R1 = 0x1ba0c
        S.pc = 0x52f6c
        return
end
EsoDoom.AotBlockInsnCounts[0x1b9fc] = 4

EsoDoom.AotBlocks[0x1ba00] = function(S)
        -- 0x0001ba00 ADDI
        S.R10 = BitAnd((S.R0 + (61)), 0xFFFFFFFF)
        -- 0x0001ba04 ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x0001ba08 JAL
        S.R1 = 0x1ba0c
        S.pc = 0x52f6c
        return
end
EsoDoom.AotBlockInsnCounts[0x1ba00] = 3

EsoDoom.AotBlocks[0x1ba0c] = function(S)
        -- 0x0001ba0c BNE
        if S.R8 ~= S.R0 then S.pc = 0x1ba00 else S.pc = 0x1ba10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ba0c] = 1

EsoDoom.AotBlocks[0x1ba10] = function(S)
        -- 0x0001ba10 ADDI
        S.R10 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0001ba14 JAL
        S.R1 = 0x1ba18
        S.pc = 0x52f6c
        return
end
EsoDoom.AotBlockInsnCounts[0x1ba10] = 2

EsoDoom.AotBlocks[0x1ba18] = function(S)
        -- 0x0001ba18 LUI
        S.R10 = 0x68000
        -- 0x0001ba1c ADDI
        S.R10 = BitAnd((S.R10 + (-492)), 0xFFFFFFFF)
        -- 0x0001ba20 JAL
        S.R1 = 0x1ba24
        S.pc = 0x530e8
        return
end
EsoDoom.AotBlockInsnCounts[0x1ba18] = 3

EsoDoom.AotBlocks[0x1ba1c] = function(S)
        -- 0x0001ba1c ADDI
        S.R10 = BitAnd((S.R10 + (-492)), 0xFFFFFFFF)
        -- 0x0001ba20 JAL
        S.R1 = 0x1ba24
        S.pc = 0x530e8
        return
end
EsoDoom.AotBlockInsnCounts[0x1ba1c] = 2

EsoDoom.AotBlocks[0x1ba24] = function(S)
        -- 0x0001ba24 ADDI
        S.R8 = BitAnd((S.R0 + (75)), 0xFFFFFFFF)
        -- 0x0001ba28 ADDI
        S.R10 = BitAnd((S.R0 + (61)), 0xFFFFFFFF)
        -- 0x0001ba2c ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x0001ba30 JAL
        S.R1 = 0x1ba34
        S.pc = 0x52f6c
        return
end
EsoDoom.AotBlockInsnCounts[0x1ba24] = 4

EsoDoom.AotBlocks[0x1ba28] = function(S)
        -- 0x0001ba28 ADDI
        S.R10 = BitAnd((S.R0 + (61)), 0xFFFFFFFF)
        -- 0x0001ba2c ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x0001ba30 JAL
        S.R1 = 0x1ba34
        S.pc = 0x52f6c
        return
end
EsoDoom.AotBlockInsnCounts[0x1ba28] = 3

EsoDoom.AotBlocks[0x1ba34] = function(S)
        -- 0x0001ba34 BNE
        if S.R8 ~= S.R0 then S.pc = 0x1ba28 else S.pc = 0x1ba38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ba34] = 1

EsoDoom.AotBlocks[0x1ba38] = function(S)
        -- 0x0001ba38 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001ba3c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001ba40 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001ba44 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0001ba48 ADDI
        S.R10 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0001ba4c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001ba50 JAL
        S.pc = 0x52f6c
        return
end
EsoDoom.AotBlockInsnCounts[0x1ba38] = 7

EsoDoom.AotBlocks[0x1ba54] = function(S)
        -- 0x0001ba54 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001ba58 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ba54] = 2

EsoDoom.AotBlocks[0x1ba5c] = function(S)
        -- 0x0001ba5c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001ba60 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0001ba64 LW
        S.R8 = S.mem[(S.R3 + (-624))] or 0
        -- 0x0001ba68 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001ba6c BEQ
        if S.R8 == S.R0 then S.pc = 0x1ba80 else S.pc = 0x1ba70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ba5c] = 5

EsoDoom.AotBlocks[0x1ba70] = function(S)
        -- 0x0001ba70 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x0001ba74 JALR
        do local t = S.R15 + (0); S.R1 = 0x1ba78; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ba70] = 2

EsoDoom.AotBlocks[0x1ba80] = function(S)
        -- 0x0001ba80 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001ba84 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001ba88 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001ba8c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ba80] = 4

EsoDoom.AotBlocks[0x1ba90] = function(S)
        -- 0x0001ba90 LW
        S.R28 = S.mem[(S.R3 + (-628))] or 0
        -- 0x0001ba94 ADDI
        S.R2 = BitAnd((S.R2 + (-592)), 0xFFFFFFFF)
        -- 0x0001ba98 SW
        S.mem[(S.R2 + (544))] = S.R18
        -- 0x0001ba9c SW
        S.mem[(S.R2 + (556))] = S.R1
        -- 0x0001baa0 SW
        S.mem[(S.R2 + (552))] = S.R8
        -- 0x0001baa4 SW
        S.mem[(S.R2 + (548))] = S.R9
        -- 0x0001baa8 SW
        S.mem[(S.R2 + (564))] = S.R11
        -- 0x0001baac SW
        S.mem[(S.R2 + (568))] = S.R12
        -- 0x0001bab0 SW
        S.mem[(S.R2 + (572))] = S.R13
        -- 0x0001bab4 SW
        S.mem[(S.R2 + (576))] = S.R14
        -- 0x0001bab8 SW
        S.mem[(S.R2 + (580))] = S.R15
        -- 0x0001babc SW
        S.mem[(S.R2 + (584))] = S.R16
        -- 0x0001bac0 SW
        S.mem[(S.R2 + (588))] = S.R17
        -- 0x0001bac4 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001bac8 BNE
        if S.R28 ~= S.R0 then S.pc = 0x1bb80 else S.pc = 0x1bacc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ba90] = 15

EsoDoom.AotBlocks[0x1bac0] = function(S)
        -- 0x0001bac0 SW
        S.mem[(S.R2 + (588))] = S.R17
        -- 0x0001bac4 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001bac8 BNE
        if S.R28 ~= S.R0 then S.pc = 0x1bb80 else S.pc = 0x1bacc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bac0] = 3

EsoDoom.AotBlocks[0x1bacc] = function(S)
        -- 0x0001bacc ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001bad0 SW
        S.mem[(S.R3 + (-628))] = S.R15
        -- 0x0001bad4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0001bad8 ADDI
        S.R8 = BitAnd((S.R2 + (564)), 0xFFFFFFFF)
        -- 0x0001badc ADDI
        S.R12 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001bae0 LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x0001bae4 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001bae8 SW
        S.mem[(S.R2 + (12))] = S.R8
        -- 0x0001baec JAL
        S.R1 = 0x1baf0
        S.pc = 0x517b4
        return
end
EsoDoom.AotBlockInsnCounts[0x1bacc] = 9

EsoDoom.AotBlocks[0x1bad4] = function(S)
        -- 0x0001bad4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0001bad8 ADDI
        S.R8 = BitAnd((S.R2 + (564)), 0xFFFFFFFF)
        -- 0x0001badc ADDI
        S.R12 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001bae0 LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x0001bae4 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001bae8 SW
        S.mem[(S.R2 + (12))] = S.R8
        -- 0x0001baec JAL
        S.R1 = 0x1baf0
        S.pc = 0x517b4
        return
end
EsoDoom.AotBlockInsnCounts[0x1bad4] = 7

EsoDoom.AotBlocks[0x1baf0] = function(S)
        -- 0x0001baf0 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0001baf4 LUI
        S.R10 = 0x68000
        -- 0x0001baf8 ADDI
        S.R12 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001bafc LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0001bb00 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001bb04 ADDI
        S.R10 = BitAnd((S.R10 + (-164)), 0xFFFFFFFF)
        -- 0x0001bb08 JAL
        S.R1 = 0x1bb0c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x1baf0] = 7

EsoDoom.AotBlocks[0x1bb0c] = function(S)
        -- 0x0001bb0c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0001bb10 LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x0001bb14 JAL
        S.R1 = 0x1bb18
        S.pc = 0x51d88
        return
end
EsoDoom.AotBlockInsnCounts[0x1bb0c] = 3

EsoDoom.AotBlocks[0x1bb18] = function(S)
        -- 0x0001bb18 ADDI
        S.R12 = BitAnd((S.R0 + (512)), 0xFFFFFFFF)
        -- 0x0001bb1c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001bb20 ADDI
        S.R10 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001bb24 SW
        S.mem[(S.R2 + (12))] = S.R8
        -- 0x0001bb28 JAL
        S.R1 = 0x1bb2c
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x1bb18] = 5

EsoDoom.AotBlocks[0x1bb2c] = function(S)
        -- 0x0001bb2c ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001bb30 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001bb34 ADDI
        S.R10 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001bb38 ADDI
        S.R11 = BitAnd((S.R0 + (512)), 0xFFFFFFFF)
        -- 0x0001bb3c JAL
        S.R1 = 0x1bb40
        S.pc = 0x1f454
        return
end
EsoDoom.AotBlockInsnCounts[0x1bb2c] = 5

EsoDoom.AotBlocks[0x1bb40] = function(S)
        -- 0x0001bb40 LW
        S.R8 = S.mem[(S.R3 + (-624))] or 0
        -- 0x0001bb44 BEQ
        if S.R8 == S.R0 then S.pc = 0x1bb60 else S.pc = 0x1bb48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bb40] = 2

EsoDoom.AotBlocks[0x1bb48] = function(S)
        -- 0x0001bb48 LW
        S.R15 = S.mem[(S.R8 + (4))] or 0
        -- 0x0001bb4c BEQ
        if S.R15 == S.R0 then S.pc = 0x1bb74 else S.pc = 0x1bb50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bb48] = 2

EsoDoom.AotBlocks[0x1bb50] = function(S)
        -- 0x0001bb50 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x0001bb54 JALR
        do local t = S.R15 + (0); S.R1 = 0x1bb58; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bb50] = 2

EsoDoom.AotBlocks[0x1bb60] = function(S)
        -- 0x0001bb60 LUI
        S.R10 = 0x68000
        -- 0x0001bb64 ADDI
        S.R10 = BitAnd((S.R10 + (-160)), 0xFFFFFFFF)
        -- 0x0001bb68 JAL
        S.R1 = 0x1bb6c
        S.pc = 0x1c0c8
        return
end
EsoDoom.AotBlockInsnCounts[0x1bb60] = 3

EsoDoom.AotBlocks[0x1bb6c] = function(S)
        -- 0x0001bb6c BEQ
        if S.R10 == S.R0 then S.pc = 0x1bba0 else S.pc = 0x1bb70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bb6c] = 1

EsoDoom.AotBlocks[0x1bb70] = function(S)
        -- 0x0001bb70 JAL
        S.pc = 0x1bb70
        return
end
EsoDoom.AotBlockInsnCounts[0x1bb70] = 1

EsoDoom.AotBlocks[0x1bb74] = function(S)
        -- 0x0001bb74 LW
        S.R8 = S.mem[(S.R8 + (8))] or 0
        -- 0x0001bb78 BNE
        if S.R8 ~= S.R0 then S.pc = 0x1bb48 else S.pc = 0x1bb7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bb74] = 2

EsoDoom.AotBlocks[0x1bb7c] = function(S)
        -- 0x0001bb7c JAL
        S.pc = 0x1bb60
        return
end
EsoDoom.AotBlockInsnCounts[0x1bb7c] = 1

EsoDoom.AotBlocks[0x1bb80] = function(S)
        -- 0x0001bb80 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0001bb84 LUI
        S.R10 = 0x68000
        -- 0x0001bb88 ADDI
        S.R12 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x0001bb8c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0001bb90 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001bb94 ADDI
        S.R10 = BitAnd((S.R10 + (-212)), 0xFFFFFFFF)
        -- 0x0001bb98 JAL
        S.R1 = 0x1bb9c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x1bb80] = 7

EsoDoom.AotBlocks[0x1bb9c] = function(S)
        -- 0x0001bb9c JAL
        S.pc = 0x1bad4
        return
end
EsoDoom.AotBlockInsnCounts[0x1bb9c] = 1

EsoDoom.AotBlocks[0x1bba0] = function(S)
        -- 0x0001bba0 LUI
        S.R10 = 0x68000
        -- 0x0001bba4 ADDI
        S.R10 = BitAnd((S.R10 + (-152)), 0xFFFFFFFF)
        -- 0x0001bba8 JAL
        S.R1 = 0x1bbac
        S.pc = 0x4e504
        return
end
EsoDoom.AotBlockInsnCounts[0x1bba0] = 3

EsoDoom.AotBlocks[0x1bbac] = function(S)
        -- 0x0001bbac BNE
        if S.R10 ~= S.R0 then S.pc = 0x1bb70 else S.pc = 0x1bbb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bbac] = 1

EsoDoom.AotBlocks[0x1bbb0] = function(S)
        -- 0x0001bbb0 ADDI
        S.R10 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001bbb4 SW
        S.mem[(S.R2 + (532))] = S.R21
        -- 0x0001bbb8 JAL
        S.R1 = 0x1bbbc
        S.pc = 0x549fc
        return
end
EsoDoom.AotBlockInsnCounts[0x1bbb0] = 3

EsoDoom.AotBlocks[0x1bbbc] = function(S)
        -- 0x0001bbbc SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x0001bbc0 ADDI
        S.R10 = BitAnd((S.R10 + (3)), 0xFFFFFFFF)
        -- 0x0001bbc4 JAL
        S.R1 = 0x1bbc8
        S.pc = 0x4bc18
        return
end
EsoDoom.AotBlockInsnCounts[0x1bbbc] = 3

EsoDoom.AotBlocks[0x1bbc8] = function(S)
        -- 0x0001bbc8 LBU
        do local a = S.R2 + (16); local m = a % 4
          S.R9 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001bbcc ADDI
        S.R15 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x0001bbd0 SB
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
        -- 0x0001bbd4 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001bbd8 ADDI
        S.R18 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0001bbdc BEQ
        if S.R9 == S.R0 then S.pc = 0x1bc28 else S.pc = 0x1bbe0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bbc8] = 6

EsoDoom.AotBlocks[0x1bbe0] = function(S)
        -- 0x0001bbe0 SW
        S.mem[(S.R2 + (540))] = S.R19
        -- 0x0001bbe4 LUI
        S.R19 = 0x68000
        -- 0x0001bbe8 SW
        S.mem[(S.R2 + (536))] = S.R20
        -- 0x0001bbec ADDI
        S.R8 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001bbf0 ADDI
        S.R19 = BitAnd((S.R19 + (-112)), 0xFFFFFFFF)
        -- 0x0001bbf4 ADDI
        S.R20 = BitAnd((S.R0 + (92)), 0xFFFFFFFF)
        -- 0x0001bbf8 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001bbfc ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001bc00 JAL
        S.R1 = 0x1bc04
        S.pc = 0x53f90
        return
end
EsoDoom.AotBlockInsnCounts[0x1bbe0] = 9

EsoDoom.AotBlocks[0x1bbf8] = function(S)
        -- 0x0001bbf8 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001bbfc ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001bc00 JAL
        S.R1 = 0x1bc04
        S.pc = 0x53f90
        return
end
EsoDoom.AotBlockInsnCounts[0x1bbf8] = 3

EsoDoom.AotBlocks[0x1bc04] = function(S)
        -- 0x0001bc04 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0001bc08 BEQ
        if S.R10 == S.R0 then S.pc = 0x1bc88 else S.pc = 0x1bc0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bc04] = 2

EsoDoom.AotBlocks[0x1bc0c] = function(S)
        -- 0x0001bc0c SB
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
        -- 0x0001bc10 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R9 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001bc14 SB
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
        -- 0x0001bc18 ADDI
        S.R18 = BitAnd((S.R18 + (2)), 0xFFFFFFFF)
        -- 0x0001bc1c BNE
        if S.R9 ~= S.R0 then S.pc = 0x1bbf8 else S.pc = 0x1bc20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bc0c] = 5

EsoDoom.AotBlocks[0x1bc20] = function(S)
        -- 0x0001bc20 LW
        S.R19 = S.mem[(S.R2 + (540))] or 0
        -- 0x0001bc24 LW
        S.R20 = S.mem[(S.R2 + (536))] or 0
        -- 0x0001bc28 ADDI
        S.R15 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x0001bc2c SB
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
        -- 0x0001bc30 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0001bc34 SB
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
        -- 0x0001bc38 JAL
        S.R1 = 0x1bc3c
        S.pc = 0x549fc
        return
end
EsoDoom.AotBlockInsnCounts[0x1bc20] = 7

EsoDoom.AotBlocks[0x1bc28] = function(S)
        -- 0x0001bc28 ADDI
        S.R15 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x0001bc2c SB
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
        -- 0x0001bc30 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0001bc34 SB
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
        -- 0x0001bc38 JAL
        S.R1 = 0x1bc3c
        S.pc = 0x549fc
        return
end
EsoDoom.AotBlockInsnCounts[0x1bc28] = 5

EsoDoom.AotBlocks[0x1bc3c] = function(S)
        -- 0x0001bc3c ADDI
        S.R8 = BitAnd((S.R10 + (34)), 0xFFFFFFFF)
        -- 0x0001bc40 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001bc44 JAL
        S.R1 = 0x1bc48
        S.pc = 0x4bc18
        return
end
EsoDoom.AotBlockInsnCounts[0x1bc3c] = 3

EsoDoom.AotBlocks[0x1bc48] = function(S)
        -- 0x0001bc48 LUI
        S.R13 = 0x68000
        -- 0x0001bc4c LUI
        S.R12 = 0x68000
        -- 0x0001bc50 ADDI
        S.R14 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0001bc54 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001bc58 ADDI
        S.R13 = BitAnd((S.R13 + (-104)), 0xFFFFFFFF)
        -- 0x0001bc5c ADDI
        S.R12 = BitAnd((S.R12 + (-88)), 0xFFFFFFFF)
        -- 0x0001bc60 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001bc64 JAL
        S.R1 = 0x1bc68
        S.pc = 0x1f4a0
        return
end
EsoDoom.AotBlockInsnCounts[0x1bc48] = 8

EsoDoom.AotBlocks[0x1bc68] = function(S)
        -- 0x0001bc68 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001bc6c JAL
        S.R1 = 0x1bc70
        S.pc = 0x4e504
        return
end
EsoDoom.AotBlockInsnCounts[0x1bc68] = 2

EsoDoom.AotBlocks[0x1bc70] = function(S)
        -- 0x0001bc70 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001bc74 JAL
        S.R1 = 0x1bc78
        S.pc = 0x4bc24
        return
end
EsoDoom.AotBlockInsnCounts[0x1bc70] = 2

EsoDoom.AotBlocks[0x1bc78] = function(S)
        -- 0x0001bc78 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0001bc7c JAL
        S.R1 = 0x1bc80
        S.pc = 0x4bc24
        return
end
EsoDoom.AotBlockInsnCounts[0x1bc78] = 2

EsoDoom.AotBlocks[0x1bc80] = function(S)
        -- 0x0001bc80 LW
        S.R21 = S.mem[(S.R2 + (532))] or 0
        -- 0x0001bc84 JAL
        S.pc = 0x1bb70
        return
end
EsoDoom.AotBlockInsnCounts[0x1bc80] = 2

EsoDoom.AotBlocks[0x1bc88] = function(S)
        -- 0x0001bc88 SB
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
        -- 0x0001bc8c LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R9 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001bc90 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0001bc94 BNE
        if S.R9 ~= S.R0 then S.pc = 0x1bbf8 else S.pc = 0x1bc98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bc88] = 4

EsoDoom.AotBlocks[0x1bc98] = function(S)
        -- 0x0001bc98 JAL
        S.pc = 0x1bc20
        return
end
EsoDoom.AotBlockInsnCounts[0x1bc98] = 1

EsoDoom.AotBlocks[0x1bc9c] = function(S)
        -- 0x0001bc9c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0001bca0 LUI
        S.R15 = 0x68000
        -- 0x0001bca4 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0001bca8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001bcac ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001bcb0 ADDI
        S.R10 = BitAnd((S.R15 + (-64)), 0xFFFFFFFF)
        -- 0x0001bcb4 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0001bcb8 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0001bcbc JAL
        S.R1 = 0x1bcc0
        S.pc = 0x1c028
        return
end
EsoDoom.AotBlockInsnCounts[0x1bc9c] = 9

EsoDoom.AotBlocks[0x1bcc0] = function(S)
        -- 0x0001bcc0 BLT
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1bd0c else S.pc = 0x1bcc4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bcc0] = 1

EsoDoom.AotBlocks[0x1bcc4] = function(S)
        -- 0x0001bcc4 LUI
        S.R10 = 0x600000
        -- 0x0001bcc8 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001bccc ADDI
        S.R9 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0001bcd0 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x0001bcd4 JAL
        S.R1 = 0x1bcd8
        S.pc = 0x4bc18
        return
end
EsoDoom.AotBlockInsnCounts[0x1bcc4] = 5

EsoDoom.AotBlocks[0x1bcd0] = function(S)
        -- 0x0001bcd0 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x0001bcd4 JAL
        S.R1 = 0x1bcd8
        S.pc = 0x4bc18
        return
end
EsoDoom.AotBlockInsnCounts[0x1bcd0] = 2

EsoDoom.AotBlocks[0x1bcd8] = function(S)
        -- 0x0001bcd8 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001bcdc BEQ
        if S.R10 == S.R0 then S.pc = 0x1bd30 else S.pc = 0x1bce0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bcd8] = 2

EsoDoom.AotBlocks[0x1bce0] = function(S)
        -- 0x0001bce0 LW
        S.R12 = S.mem[(S.R8 + (0))] or 0
        -- 0x0001bce4 LUI
        S.R10 = 0x68000
        -- 0x0001bce8 ADDI
        S.R10 = BitAnd((S.R10 + (-60)), 0xFFFFFFFF)
        -- 0x0001bcec SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0001bcf0 JAL
        S.R1 = 0x1bcf4
        S.pc = 0x52f20
        return
end
EsoDoom.AotBlockInsnCounts[0x1bce0] = 5

EsoDoom.AotBlocks[0x1bcf4] = function(S)
        -- 0x0001bcf4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001bcf8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001bcfc LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001bd00 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001bd04 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001bd08 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bcf4] = 6

EsoDoom.AotBlocks[0x1bd0c] = function(S)
        -- 0x0001bd0c LW
        S.R15 = S.mem[(S.R3 + (-616))] or 0
        -- 0x0001bd10 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0001bd14 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0001bd18 LW
        S.R10 = S.mem[(S.R15 + (4))] or 0
        -- 0x0001bd1c JAL
        S.R1 = 0x1bd20
        S.pc = 0x4ba64
        return
end
EsoDoom.AotBlockInsnCounts[0x1bd0c] = 5

EsoDoom.AotBlocks[0x1bd1c] = function(S)
        -- 0x0001bd1c JAL
        S.R1 = 0x1bd20
        S.pc = 0x4ba64
        return
end
EsoDoom.AotBlockInsnCounts[0x1bd1c] = 1

EsoDoom.AotBlocks[0x1bd20] = function(S)
        -- 0x0001bd20 SLLI
        S.R15 = BitAnd((S.R10 * 1048576), 0xFFFFFFFF)
        -- 0x0001bd24 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001bd28 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001bd2c JAL
        S.pc = 0x1bcd0
        return
end
EsoDoom.AotBlockInsnCounts[0x1bd20] = 4

EsoDoom.AotBlocks[0x1bd30] = function(S)
        -- 0x0001bd30 LUI
        S.R10 = 0x68000
        -- 0x0001bd34 ADDI
        S.R11 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0001bd38 ADDI
        S.R10 = BitAnd((S.R10 + (-20)), 0xFFFFFFFF)
        -- 0x0001bd3c JAL
        S.R1 = 0x1bd40
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x1bd30] = 4

EsoDoom.AotBlocks[0x1bd40] = function(S)
        -- 0x0001bd40 LW
        S.R14 = S.mem[(S.R3 + (-1716))] or 0
        -- 0x0001bd44 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x0001bd48 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x0001bd4c SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x0001bd50 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x0001bd54 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001bd58 ADDI
        S.R18 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0001bd5c BNE
        if S.R14 ~= S.R0 then S.pc = 0x1bdd8 else S.pc = 0x1bd60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bd40] = 8

EsoDoom.AotBlocks[0x1bd60] = function(S)
        -- 0x0001bd60 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001bd64 BEQ
        if S.R12 == S.R15 then S.pc = 0x1be80 else S.pc = 0x1bd68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bd60] = 2

EsoDoom.AotBlocks[0x1bd68] = function(S)
        -- 0x0001bd68 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0001bd6c BEQ
        if S.R12 == S.R15 then S.pc = 0x1bda0 else S.pc = 0x1bd70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bd68] = 2

EsoDoom.AotBlocks[0x1bd70] = function(S)
        -- 0x0001bd70 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001bd74 BNE
        if S.R12 ~= S.R15 then S.pc = 0x1bea0 else S.pc = 0x1bd78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bd70] = 2

EsoDoom.AotBlocks[0x1bd78] = function(S)
        -- 0x0001bd78 LW
        S.R15 = S.mem[(S.R3 + (-1712))] or 0
        -- 0x0001bd7c ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x0001bd80 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001bd84 SB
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
        -- 0x0001bd88 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0001bd8c LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x0001bd90 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x0001bd94 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001bd98 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0001bd9c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bd78] = 10

EsoDoom.AotBlocks[0x1bd88] = function(S)
        -- 0x0001bd88 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0001bd8c LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x0001bd90 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x0001bd94 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001bd98 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0001bd9c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bd88] = 6

EsoDoom.AotBlocks[0x1bda0] = function(S)
        -- 0x0001bda0 LW
        S.R10 = S.mem[(S.R3 + (-1712))] or 0
        -- 0x0001bda4 ADD
        S.R10 = BitAnd((S.R10 + S.R9), 0xFFFFFFFF)
        -- 0x0001bda8 LBU
        do local a = S.R10 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001bdac LBU
        do local a = S.R10 + (2); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001bdb0 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001bdb4 LBU
        do local a = S.R10 + (3); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001bdb8 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0001bdbc SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0001bdc0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0001bdc4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x0001bdc8 SLLI
        S.R14 = BitAnd((S.R14 * 16777216), 0xFFFFFFFF)
        -- 0x0001bdcc OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x0001bdd0 SW
        S.mem[(S.R18 + (0))] = S.R15
        -- 0x0001bdd4 JAL
        S.pc = 0x1bd88
        return
end
EsoDoom.AotBlockInsnCounts[0x1bda0] = 14

EsoDoom.AotBlocks[0x1bdd8] = function(S)
        -- 0x0001bdd8 LUI
        S.R10 = 0x68000
        -- 0x0001bddc ADDI
        S.R10 = BitAnd((S.R10 + (24)), 0xFFFFFFFF)
        -- 0x0001bde0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001bde4 SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x0001bde8 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x0001bdec SW
        S.mem[(S.R3 + (-1716))] = S.R0
        -- 0x0001bdf0 JAL
        S.R1 = 0x1bdf4
        S.pc = 0x1c028
        return
end
EsoDoom.AotBlockInsnCounts[0x1bdd8] = 7

EsoDoom.AotBlocks[0x1bdf4] = function(S)
        -- 0x0001bdf4 LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001bdf8 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001bdfc BGE
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1beb8 else S.pc = 0x1be00 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bdf4] = 3

EsoDoom.AotBlocks[0x1be00] = function(S)
        -- 0x0001be00 LW
        S.R15 = S.mem[(S.R3 + (-616))] or 0
        -- 0x0001be04 ADDI
        S.R14 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0001be08 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x0001be0c ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0001be10 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0001be14 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001be18 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001be1c LUI
        S.R11 = 0x68000
        -- 0x0001be20 ADDI
        S.R11 = BitAnd((S.R11 + (32)), 0xFFFFFFFF)
        -- 0x0001be24 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001be28 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x0001be2c SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x0001be30 ADDI
        S.R19 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001be34 JAL
        S.R1 = 0x1be38
        S.pc = 0x53f24
        return
end
EsoDoom.AotBlockInsnCounts[0x1be00] = 14

EsoDoom.AotBlocks[0x1be04] = function(S)
        -- 0x0001be04 ADDI
        S.R14 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0001be08 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x0001be0c ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0001be10 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0001be14 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001be18 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001be1c LUI
        S.R11 = 0x68000
        -- 0x0001be20 ADDI
        S.R11 = BitAnd((S.R11 + (32)), 0xFFFFFFFF)
        -- 0x0001be24 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001be28 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x0001be2c SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x0001be30 ADDI
        S.R19 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001be34 JAL
        S.R1 = 0x1be38
        S.pc = 0x53f24
        return
end
EsoDoom.AotBlockInsnCounts[0x1be04] = 13

EsoDoom.AotBlocks[0x1be38] = function(S)
        -- 0x0001be38 LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001be3c BEQ
        if S.R10 == S.R0 then S.pc = 0x1bf6c else S.pc = 0x1be40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1be38] = 2

EsoDoom.AotBlocks[0x1be40] = function(S)
        -- 0x0001be40 LUI
        S.R11 = 0x68000
        -- 0x0001be44 ADDI
        S.R11 = BitAnd((S.R11 + (40)), 0xFFFFFFFF)
        -- 0x0001be48 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001be4c SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x0001be50 JAL
        S.R1 = 0x1be54
        S.pc = 0x53f24
        return
end
EsoDoom.AotBlockInsnCounts[0x1be40] = 5

EsoDoom.AotBlocks[0x1be54] = function(S)
        -- 0x0001be54 LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001be58 BNE
        if S.R10 ~= S.R0 then S.pc = 0x1bec0 else S.pc = 0x1be5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1be54] = 2

EsoDoom.AotBlocks[0x1be5c] = function(S)
        -- 0x0001be5c LUI
        S.R15 = 0x6b000
        -- 0x0001be60 ADDI
        S.R15 = BitAnd((S.R15 + (-620)), 0xFFFFFFFF)
        -- 0x0001be64 SW
        S.mem[(S.R3 + (-1712))] = S.R15
        -- 0x0001be68 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001be6c LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0001be70 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001be74 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x0001be78 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x0001be7c BNE
        if S.R12 ~= S.R15 then S.pc = 0x1bd68 else S.pc = 0x1be80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1be5c] = 9

EsoDoom.AotBlocks[0x1be64] = function(S)
        -- 0x0001be64 SW
        S.mem[(S.R3 + (-1712))] = S.R15
        -- 0x0001be68 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001be6c LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0001be70 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001be74 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x0001be78 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x0001be7c BNE
        if S.R12 ~= S.R15 then S.pc = 0x1bd68 else S.pc = 0x1be80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1be64] = 7

EsoDoom.AotBlocks[0x1be80] = function(S)
        -- 0x0001be80 LW
        S.R14 = S.mem[(S.R3 + (-1712))] or 0
        -- 0x0001be84 ADD
        S.R14 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x0001be88 LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001be8c LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001be90 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0001be94 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x0001be98 SH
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
        -- 0x0001be9c JAL
        S.pc = 0x1bd88
        return
end
EsoDoom.AotBlockInsnCounts[0x1be80] = 8

EsoDoom.AotBlocks[0x1bea0] = function(S)
        -- 0x0001bea0 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0001bea4 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x0001bea8 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x0001beac ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001beb0 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0001beb4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bea0] = 6

EsoDoom.AotBlocks[0x1beb8] = function(S)
        -- 0x0001beb8 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x0001bebc JAL
        S.pc = 0x1bd60
        return
end
EsoDoom.AotBlockInsnCounts[0x1beb8] = 2

EsoDoom.AotBlocks[0x1bec0] = function(S)
        -- 0x0001bec0 LUI
        S.R11 = 0x68000
        -- 0x0001bec4 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001bec8 ADDI
        S.R11 = BitAnd((S.R11 + (48)), 0xFFFFFFFF)
        -- 0x0001becc SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x0001bed0 JAL
        S.R1 = 0x1bed4
        S.pc = 0x53f24
        return
end
EsoDoom.AotBlockInsnCounts[0x1bec0] = 5

EsoDoom.AotBlocks[0x1bed4] = function(S)
        -- 0x0001bed4 LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001bed8 BEQ
        if S.R10 == S.R0 then S.pc = 0x1bf80 else S.pc = 0x1bedc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bed4] = 2

EsoDoom.AotBlocks[0x1bedc] = function(S)
        -- 0x0001bedc LUI
        S.R15 = 0x499000
        -- 0x0001bee0 ADDI
        S.R14 = BitAnd((S.R15 + (-1480)), 0xFFFFFFFF)
        -- 0x0001bee4 LW
        S.R15 = S.mem[(S.R3 + (-612))] or 0
        -- 0x0001bee8 SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x0001beec SLLI
        S.R13 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x0001bef0 ADDI
        S.R22 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0001bef4 ADDI
        S.R11 = BitAnd((S.R2 + (28)), 0xFFFFFFFF)
        -- 0x0001bef8 BGE
        do local a = S.R8; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1bf50 else S.pc = 0x1befc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bedc] = 8

EsoDoom.AotBlocks[0x1befc] = function(S)
        -- 0x0001befc LW
        S.R15 = S.mem[(S.R3 + (-616))] or 0
        -- 0x0001bf00 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0001bf04 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001bf08 ADDI
        S.R13 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x0001bf0c LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001bf10 BEQ
        if S.R15 == S.R13 then S.pc = 0x1bf50 else S.pc = 0x1bf14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1befc] = 6

EsoDoom.AotBlocks[0x1bf14] = function(S)
        -- 0x0001bf14 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x0001bf18 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0001bf1c JAL
        S.R1 = 0x1bf20
        S.pc = 0x1f1f4
        return
end
EsoDoom.AotBlockInsnCounts[0x1bf14] = 3

EsoDoom.AotBlocks[0x1bf20] = function(S)
        -- 0x0001bf20 LW
        S.R15 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001bf24 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001bf28 LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001bf2c SB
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
        -- 0x0001bf30 ADDI
        S.R15 = BitAnd((S.R21 + (5)), 0xFFFFFFFF)
        -- 0x0001bf34 ADDI
        S.R14 = BitAnd((S.R14 + (2)), 0xFFFFFFFF)
        -- 0x0001bf38 BEQ
        if S.R8 == S.R15 then S.pc = 0x1bf50 else S.pc = 0x1bf3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bf20] = 7

EsoDoom.AotBlocks[0x1bf3c] = function(S)
        -- 0x0001bf3c LW
        S.R15 = S.mem[(S.R3 + (-612))] or 0
        -- 0x0001bf40 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0001bf44 SLLI
        S.R13 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x0001bf48 ADDI
        S.R11 = BitAnd((S.R2 + (28)), 0xFFFFFFFF)
        -- 0x0001bf4c BLT
        do local a = S.R8; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1befc else S.pc = 0x1bf50 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bf3c] = 5

EsoDoom.AotBlocks[0x1bf50] = function(S)
        -- 0x0001bf50 SW
        S.mem[(S.R3 + (-1712))] = S.R22
        -- 0x0001bf54 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0001bf58 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001bf5c LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x0001bf60 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x0001bf64 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x0001bf68 JAL
        S.pc = 0x1bd60
        return
end
EsoDoom.AotBlockInsnCounts[0x1bf50] = 7

EsoDoom.AotBlocks[0x1bf6c] = function(S)
        -- 0x0001bf6c LUI
        S.R15 = 0x6b000
        -- 0x0001bf70 ADDI
        S.R15 = BitAnd((S.R15 + (-608)), 0xFFFFFFFF)
        -- 0x0001bf74 ADDI
        S.R20 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0001bf78 SW
        S.mem[(S.R3 + (-1712))] = S.R15
        -- 0x0001bf7c JAL
        S.pc = 0x1be40
        return
end
EsoDoom.AotBlockInsnCounts[0x1bf6c] = 5

EsoDoom.AotBlocks[0x1bf80] = function(S)
        -- 0x0001bf80 LUI
        S.R15 = 0x6b000
        -- 0x0001bf84 ADDI
        S.R15 = BitAnd((S.R15 + (-632)), 0xFFFFFFFF)
        -- 0x0001bf88 JAL
        S.pc = 0x1be64
        return
end
EsoDoom.AotBlockInsnCounts[0x1bf80] = 3

EsoDoom.AotBlocks[0x1bf8c] = function(S)
        -- 0x0001bf8c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001bf90 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001bf94 JAL
        S.R1 = 0x1bf98
        S.pc = 0x4b7a0
        return
end
EsoDoom.AotBlockInsnCounts[0x1bf8c] = 3

EsoDoom.AotBlocks[0x1bf98] = function(S)
        -- 0x0001bf98 LW
        S.R14 = S.mem[(S.R3 + (-620))] or 0
        -- 0x0001bf9c BEQ
        if S.R14 == S.R0 then S.pc = 0x1bfd0 else S.pc = 0x1bfa0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bf98] = 2

EsoDoom.AotBlocks[0x1bfa0] = function(S)
        -- 0x0001bfa0 SUB
        S.R15 = BitAnd((S.R10 - S.R14), 0xFFFFFFFF)
        -- 0x0001bfa4 SLLI
        S.R10 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0001bfa8 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0001bfac SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0001bfb0 SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x0001bfb4 LUI
        S.R15 = 0x10625000
        -- 0x0001bfb8 ADDI
        S.R15 = BitAnd((S.R15 + (-557)), 0xFFFFFFFF)
        -- 0x0001bfbc MULHU
        S.R10 = math.floor((S.R10 * S.R15) / 0x100000000)
        -- 0x0001bfc0 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001bfc4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001bfc8 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 6), 0xFFFFFFFF)
        -- 0x0001bfcc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bfa0] = 12

EsoDoom.AotBlocks[0x1bfd0] = function(S)
        -- 0x0001bfd0 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001bfd4 SW
        S.mem[(S.R3 + (-620))] = S.R10
        -- 0x0001bfd8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001bfdc ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001bfe0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bfd0] = 5

EsoDoom.AotBlocks[0x1bfe4] = function(S)
        -- 0x0001bfe4 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001bfe8 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001bfec JAL
        S.R1 = 0x1bff0
        S.pc = 0x4b7a0
        return
end
EsoDoom.AotBlockInsnCounts[0x1bfe4] = 3

EsoDoom.AotBlocks[0x1bff0] = function(S)
        -- 0x0001bff0 LW
        S.R14 = S.mem[(S.R3 + (-620))] or 0
        -- 0x0001bff4 BEQ
        if S.R14 == S.R0 then S.pc = 0x1c008 else S.pc = 0x1bff8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bff0] = 2

EsoDoom.AotBlocks[0x1bff8] = function(S)
        -- 0x0001bff8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001bffc SUB
        S.R10 = BitAnd((S.R10 - S.R14), 0xFFFFFFFF)
        -- 0x0001c000 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001c004 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1bff8] = 4

EsoDoom.AotBlocks[0x1c000] = function(S)
        -- 0x0001c000 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001c004 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c000] = 2

EsoDoom.AotBlocks[0x1c008] = function(S)
        -- 0x0001c008 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001c00c SW
        S.mem[(S.R3 + (-620))] = S.R10
        -- 0x0001c010 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001c014 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001c018 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c008] = 5

EsoDoom.AotBlocks[0x1c01c] = function(S)
        -- 0x0001c01c JAL
        S.pc = 0x4b78c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c01c] = 1

EsoDoom.AotBlocks[0x1c020] = function(S)
        -- 0x0001c020 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c020] = 1

EsoDoom.AotBlocks[0x1c024] = function(S)
        -- 0x0001c024 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c024] = 1

EsoDoom.AotBlocks[0x1c028] = function(S)
        -- 0x0001c028 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0001c02c SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0001c030 LW
        S.R18 = S.mem[(S.R3 + (-612))] or 0
        -- 0x0001c034 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0001c038 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0001c03c ADDI
        S.R8 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001c040 SUB
        S.R18 = BitAnd((S.R18 - S.R11), 0xFFFFFFFF)
        -- 0x0001c044 BGE
        do local a = S.R8; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1c0c0 else S.pc = 0x1c048 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c028] = 8

EsoDoom.AotBlocks[0x1c048] = function(S)
        -- 0x0001c048 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0001c04c LW
        S.R9 = S.mem[(S.R3 + (-616))] or 0
        -- 0x0001c050 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0001c054 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001c058 ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x0001c05c JAL
        S.pc = 0x1c06c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c048] = 6

EsoDoom.AotBlocks[0x1c060] = function(S)
        -- 0x0001c060 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0001c064 ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x0001c068 BEQ
        if S.R8 == S.R18 then S.pc = 0x1c09c else S.pc = 0x1c06c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c060] = 3

EsoDoom.AotBlocks[0x1c06c] = function(S)
        -- 0x0001c06c LW
        S.R11 = S.mem[(S.R9 + (0))] or 0
        -- 0x0001c070 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001c074 JAL
        S.R1 = 0x1c078
        S.pc = 0x53f24
        return
end
EsoDoom.AotBlockInsnCounts[0x1c06c] = 3

EsoDoom.AotBlocks[0x1c078] = function(S)
        -- 0x0001c078 BNE
        if S.R10 ~= S.R0 then S.pc = 0x1c060 else S.pc = 0x1c07c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c078] = 1

EsoDoom.AotBlocks[0x1c07c] = function(S)
        -- 0x0001c07c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001c080 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001c084 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001c088 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001c08c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001c090 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001c094 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001c098 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c07c] = 8

EsoDoom.AotBlocks[0x1c084] = function(S)
        -- 0x0001c084 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001c088 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001c08c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001c090 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001c094 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001c098 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c084] = 6

EsoDoom.AotBlocks[0x1c09c] = function(S)
        -- 0x0001c09c ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001c0a0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001c0a4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001c0a8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001c0ac LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001c0b0 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001c0b4 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001c0b8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001c0bc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c09c] = 9

EsoDoom.AotBlocks[0x1c0c0] = function(S)
        -- 0x0001c0c0 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001c0c4 JAL
        S.pc = 0x1c084
        return
end
EsoDoom.AotBlockInsnCounts[0x1c0c0] = 2

EsoDoom.AotBlocks[0x1c0c8] = function(S)
        -- 0x0001c0c8 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0001c0cc SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0001c0d0 LW
        S.R19 = S.mem[(S.R3 + (-612))] or 0
        -- 0x0001c0d4 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0001c0d8 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0001c0dc ADDI
        S.R8 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001c0e0 BGE
        do local a = S.R8; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1c158 else S.pc = 0x1c0e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c0c8] = 7

EsoDoom.AotBlocks[0x1c0e4] = function(S)
        -- 0x0001c0e4 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0001c0e8 LW
        S.R9 = S.mem[(S.R3 + (-616))] or 0
        -- 0x0001c0ec SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0001c0f0 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001c0f4 ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x0001c0f8 JAL
        S.pc = 0x1c104
        return
end
EsoDoom.AotBlockInsnCounts[0x1c0e4] = 6

EsoDoom.AotBlocks[0x1c0fc] = function(S)
        -- 0x0001c0fc ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x0001c100 BEQ
        if S.R19 == S.R8 then S.pc = 0x1c138 else S.pc = 0x1c104 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c0fc] = 2

EsoDoom.AotBlocks[0x1c104] = function(S)
        -- 0x0001c104 LW
        S.R11 = S.mem[(S.R9 + (0))] or 0
        -- 0x0001c108 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001c10c ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0001c110 JAL
        S.R1 = 0x1c114
        S.pc = 0x53f24
        return
end
EsoDoom.AotBlockInsnCounts[0x1c104] = 4

EsoDoom.AotBlocks[0x1c114] = function(S)
        -- 0x0001c114 BNE
        if S.R10 ~= S.R0 then S.pc = 0x1c0fc else S.pc = 0x1c118 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c114] = 1

EsoDoom.AotBlocks[0x1c118] = function(S)
        -- 0x0001c118 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001c11c LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001c120 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001c124 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001c128 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001c12c LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001c130 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001c134 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c118] = 8

EsoDoom.AotBlocks[0x1c124] = function(S)
        -- 0x0001c124 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001c128 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001c12c LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001c130 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001c134 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c124] = 5

EsoDoom.AotBlocks[0x1c138] = function(S)
        -- 0x0001c138 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001c13c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001c140 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001c144 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001c148 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001c14c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001c150 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001c154 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c138] = 8

EsoDoom.AotBlocks[0x1c158] = function(S)
        -- 0x0001c158 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001c15c JAL
        S.pc = 0x1c124
        return
end
EsoDoom.AotBlockInsnCounts[0x1c158] = 2

EsoDoom.AotBlocks[0x1c160] = function(S)
        -- 0x0001c160 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0001c164 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0001c168 LW
        S.R19 = S.mem[(S.R3 + (-612))] or 0
        -- 0x0001c16c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0001c170 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0001c174 ADDI
        S.R8 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001c178 BGE
        do local a = S.R8; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1c1f4 else S.pc = 0x1c17c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c160] = 7

EsoDoom.AotBlocks[0x1c17c] = function(S)
        -- 0x0001c17c SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0001c180 LW
        S.R9 = S.mem[(S.R3 + (-616))] or 0
        -- 0x0001c184 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0001c188 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001c18c ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x0001c190 JAL
        S.pc = 0x1c1a0
        return
end
EsoDoom.AotBlockInsnCounts[0x1c17c] = 6

EsoDoom.AotBlocks[0x1c194] = function(S)
        -- 0x0001c194 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0001c198 ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x0001c19c BEQ
        if S.R19 == S.R8 then S.pc = 0x1c1d0 else S.pc = 0x1c1a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c194] = 3

EsoDoom.AotBlocks[0x1c1a0] = function(S)
        -- 0x0001c1a0 LW
        S.R11 = S.mem[(S.R9 + (0))] or 0
        -- 0x0001c1a4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001c1a8 JAL
        S.R1 = 0x1c1ac
        S.pc = 0x53f24
        return
end
EsoDoom.AotBlockInsnCounts[0x1c1a0] = 3

EsoDoom.AotBlocks[0x1c1ac] = function(S)
        -- 0x0001c1ac BNE
        if S.R10 ~= S.R0 then S.pc = 0x1c194 else S.pc = 0x1c1b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c1ac] = 1

EsoDoom.AotBlocks[0x1c1b0] = function(S)
        -- 0x0001c1b0 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001c1b4 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001c1b8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001c1bc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001c1c0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001c1c4 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001c1c8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001c1cc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c1b0] = 8

EsoDoom.AotBlocks[0x1c1b8] = function(S)
        -- 0x0001c1b8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001c1bc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001c1c0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001c1c4 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001c1c8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001c1cc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c1b8] = 6

EsoDoom.AotBlocks[0x1c1d0] = function(S)
        -- 0x0001c1d0 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001c1d4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001c1d8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001c1dc LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001c1e0 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001c1e4 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001c1e8 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001c1ec ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001c1f0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c1d0] = 9

EsoDoom.AotBlocks[0x1c1f4] = function(S)
        -- 0x0001c1f4 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001c1f8 JAL
        S.pc = 0x1c1b8
        return
end
EsoDoom.AotBlockInsnCounts[0x1c1f4] = 2

EsoDoom.AotBlocks[0x1c1fc] = function(S)
        -- 0x0001c1fc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c1fc] = 1

EsoDoom.AotBlocks[0x1c200] = function(S)
        -- 0x0001c200 LUI
        S.R15 = 0x80000000
        -- 0x0001c204 ADDI
        S.R14 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001c208 SW
        S.mem[(S.R10 + (12))] = S.R15
        -- 0x0001c20c SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x0001c210 SW
        S.mem[(S.R10 + (8))] = S.R14
        -- 0x0001c214 SW
        S.mem[(S.R10 + (4))] = S.R14
        -- 0x0001c218 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c200] = 7

EsoDoom.AotBlocks[0x1c21c] = function(S)
        -- 0x0001c21c LW
        S.R15 = S.mem[(S.R10 + (8))] or 0
        -- 0x0001c220 BGE
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1c238 else S.pc = 0x1c224 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c21c] = 2

EsoDoom.AotBlocks[0x1c224] = function(S)
        -- 0x0001c224 SW
        S.mem[(S.R10 + (8))] = S.R11
        -- 0x0001c228 LW
        S.R15 = S.mem[(S.R10 + (4))] or 0
        -- 0x0001c22c BGE
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1c24c else S.pc = 0x1c230 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c224] = 3

EsoDoom.AotBlocks[0x1c228] = function(S)
        -- 0x0001c228 LW
        S.R15 = S.mem[(S.R10 + (4))] or 0
        -- 0x0001c22c BGE
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1c24c else S.pc = 0x1c230 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c228] = 2

EsoDoom.AotBlocks[0x1c230] = function(S)
        -- 0x0001c230 SW
        S.mem[(S.R10 + (4))] = S.R12
        -- 0x0001c234 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c230] = 2

EsoDoom.AotBlocks[0x1c238] = function(S)
        -- 0x0001c238 LW
        S.R15 = S.mem[(S.R10 + (12))] or 0
        -- 0x0001c23c BGE
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1c228 else S.pc = 0x1c240 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c238] = 2

EsoDoom.AotBlocks[0x1c240] = function(S)
        -- 0x0001c240 LW
        S.R15 = S.mem[(S.R10 + (4))] or 0
        -- 0x0001c244 SW
        S.mem[(S.R10 + (12))] = S.R11
        -- 0x0001c248 BLT
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1c230 else S.pc = 0x1c24c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c240] = 3

EsoDoom.AotBlocks[0x1c24c] = function(S)
        -- 0x0001c24c LW
        S.R15 = S.mem[(S.R10 + (0))] or 0
        -- 0x0001c250 BGE
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1c258 else S.pc = 0x1c254 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c24c] = 2

EsoDoom.AotBlocks[0x1c254] = function(S)
        -- 0x0001c254 SW
        S.mem[(S.R10 + (0))] = S.R12
        -- 0x0001c258 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c254] = 2

EsoDoom.AotBlocks[0x1c258] = function(S)
        -- 0x0001c258 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c258] = 1

EsoDoom.AotBlocks[0x1c25c] = function(S)
        -- 0x0001c25c ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0001c260 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0001c264 LW
        S.R18 = S.mem[(S.R10 + (32))] or 0
        -- 0x0001c268 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0001c26c SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0001c270 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0001c274 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001c278 ADDI
        S.R19 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0001c27c BGE
        do local a = S.R0; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1c28c else S.pc = 0x1c280 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c25c] = 9

EsoDoom.AotBlocks[0x1c280] = function(S)
        -- 0x0001c280 JAL
        S.R1 = 0x1c284
        S.pc = 0x549fc
        return
end
EsoDoom.AotBlockInsnCounts[0x1c280] = 1

EsoDoom.AotBlocks[0x1c284] = function(S)
        -- 0x0001c284 LW
        S.R15 = S.mem[(S.R8 + (28))] or 0
        -- 0x0001c288 BLTU
        if S.R10 < S.R15 then S.pc = 0x1c2d4 else S.pc = 0x1c28c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c284] = 2

EsoDoom.AotBlocks[0x1c28c] = function(S)
        -- 0x0001c28c SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0001c290 LW
        S.R9 = S.mem[(S.R8 + (36))] or 0
        -- 0x0001c294 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001c298 JAL
        S.R1 = 0x1c29c
        S.pc = 0x549fc
        return
end
EsoDoom.AotBlockInsnCounts[0x1c28c] = 4

EsoDoom.AotBlocks[0x1c29c] = function(S)
        -- 0x0001c29c BGEU
        if S.R9 >= S.R10 then S.pc = 0x1c2f0 else S.pc = 0x1c2a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c29c] = 1

EsoDoom.AotBlocks[0x1c2a0] = function(S)
        -- 0x0001c2a0 ADD
        S.R15 = BitAnd((S.R8 + S.R9), 0xFFFFFFFF)
        -- 0x0001c2a4 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001c2a8 BEQ
        if S.R15 == S.R19 then S.pc = 0x1c348 else S.pc = 0x1c2ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c2a0] = 3

EsoDoom.AotBlocks[0x1c2ac] = function(S)
        -- 0x0001c2ac ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001c2b0 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001c2b4 SW
        S.mem[(S.R8 + (40))] = S.R15
        -- 0x0001c2b8 SW
        S.mem[(S.R8 + (36))] = S.R9
        -- 0x0001c2bc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001c2c0 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0001c2c4 JAL
        S.R1 = 0x1c2c8
        S.pc = 0x549fc
        return
end
EsoDoom.AotBlockInsnCounts[0x1c2ac] = 7

EsoDoom.AotBlocks[0x1c2b0] = function(S)
        -- 0x0001c2b0 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001c2b4 SW
        S.mem[(S.R8 + (40))] = S.R15
        -- 0x0001c2b8 SW
        S.mem[(S.R8 + (36))] = S.R9
        -- 0x0001c2bc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001c2c0 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0001c2c4 JAL
        S.R1 = 0x1c2c8
        S.pc = 0x549fc
        return
end
EsoDoom.AotBlockInsnCounts[0x1c2b0] = 6

EsoDoom.AotBlocks[0x1c2c0] = function(S)
        -- 0x0001c2c0 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0001c2c4 JAL
        S.R1 = 0x1c2c8
        S.pc = 0x549fc
        return
end
EsoDoom.AotBlockInsnCounts[0x1c2c0] = 2

EsoDoom.AotBlocks[0x1c2c8] = function(S)
        -- 0x0001c2c8 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001c2cc BGEU
        if S.R9 >= S.R10 then S.pc = 0x1c31c else S.pc = 0x1c2d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c2c8] = 2

EsoDoom.AotBlocks[0x1c2d0] = function(S)
        -- 0x0001c2d0 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0001c2d4 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001c2d8 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0001c2dc LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0001c2e0 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001c2e4 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001c2e8 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0001c2ec JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c2d0] = 8

EsoDoom.AotBlocks[0x1c2d4] = function(S)
        -- 0x0001c2d4 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001c2d8 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0001c2dc LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0001c2e0 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001c2e4 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001c2e8 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0001c2ec JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c2d4] = 7

EsoDoom.AotBlocks[0x1c2f0] = function(S)
        -- 0x0001c2f0 LW
        S.R15 = S.mem[(S.R8 + (40))] or 0
        -- 0x0001c2f4 BGE
        do local a = S.R15; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1c320 else S.pc = 0x1c2f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c2f0] = 2

EsoDoom.AotBlocks[0x1c2f8] = function(S)
        -- 0x0001c2f8 ADD
        S.R14 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x0001c2fc SB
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
        -- 0x0001c300 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001c304 SW
        S.mem[(S.R8 + (40))] = S.R15
        -- 0x0001c308 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001c30c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0001c310 JAL
        S.R1 = 0x1c314
        S.pc = 0x549fc
        return
end
EsoDoom.AotBlockInsnCounts[0x1c2f8] = 7

EsoDoom.AotBlocks[0x1c314] = function(S)
        -- 0x0001c314 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001c318 BLTU
        if S.R9 < S.R10 then S.pc = 0x1c2d0 else S.pc = 0x1c31c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c314] = 2

EsoDoom.AotBlocks[0x1c31c] = function(S)
        -- 0x0001c31c BLT
        do local a = S.R15; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1c2d0 else S.pc = 0x1c320 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c31c] = 1

EsoDoom.AotBlocks[0x1c320] = function(S)
        -- 0x0001c320 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001c324 SW
        S.mem[(S.R8 + (40))] = S.R0
        -- 0x0001c328 SW
        S.mem[(S.R8 + (36))] = S.R0
        -- 0x0001c32c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0001c330 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0001c334 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0001c338 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001c33c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001c340 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0001c344 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c320] = 10

EsoDoom.AotBlocks[0x1c348] = function(S)
        -- 0x0001c348 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0001c34c JAL
        S.pc = 0x1c2b0
        return
end
EsoDoom.AotBlockInsnCounts[0x1c348] = 2

EsoDoom.AotBlocks[0x1c350] = function(S)
        -- 0x0001c350 LW
        S.R12 = S.mem[(S.R10 + (32))] or 0
        -- 0x0001c354 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001c358 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0001c35c ADDI
        S.R11 = BitAnd((S.R15 + (44)), 0xFFFFFFFF)
        -- 0x0001c360 JAL
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x1c350] = 5

EsoDoom.AotBlocks[0x1c364] = function(S)
        -- 0x0001c364 SW
        S.mem[(S.R3 + (-604))] = S.R10
        -- 0x0001c368 SW
        S.mem[(S.R3 + (-608))] = S.R11
        -- 0x0001c36c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c364] = 3

EsoDoom.AotBlocks[0x1c370] = function(S)
        -- 0x0001c370 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c370] = 1

EsoDoom.AotBlocks[0x1c374] = function(S)
        -- 0x0001c374 LUI
        S.R10 = 0x68000
        -- 0x0001c378 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001c37c ADDI
        S.R10 = BitAnd((S.R10 + (96)), 0xFFFFFFFF)
        -- 0x0001c380 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001c384 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001c388 JAL
        S.R1 = 0x1c38c
        S.pc = 0x1c028
        return
end
EsoDoom.AotBlockInsnCounts[0x1c374] = 6

EsoDoom.AotBlocks[0x1c38c] = function(S)
        -- 0x0001c38c BEQ
        if S.R10 == S.R0 then S.pc = 0x1c410 else S.pc = 0x1c390 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c38c] = 1

EsoDoom.AotBlocks[0x1c390] = function(S)
        -- 0x0001c390 LW
        S.R15 = S.mem[(S.R3 + (-616))] or 0
        -- 0x0001c394 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0001c398 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0001c39c LW
        S.R11 = S.mem[(S.R15 + (4))] or 0
        -- 0x0001c3a0 LUI
        S.R10 = 0x68000
        -- 0x0001c3a4 LUI
        S.R15 = 0x48f000
        -- 0x0001c3a8 ADDI
        S.R15 = BitAnd((S.R15 + (412)), 0xFFFFFFFF)
        -- 0x0001c3ac ADDI
        S.R10 = BitAnd((S.R10 + (104)), 0xFFFFFFFF)
        -- 0x0001c3b0 SW
        S.mem[(S.R15 + (8))] = S.R11
        -- 0x0001c3b4 JAL
        S.R1 = 0x1c3b8
        S.pc = 0x52f20
        return
end
EsoDoom.AotBlockInsnCounts[0x1c390] = 10

EsoDoom.AotBlocks[0x1c3b8] = function(S)
        -- 0x0001c3b8 LUI
        S.R15 = 0x48f000
        -- 0x0001c3bc ADDI
        S.R15 = BitAnd((S.R15 + (412)), 0xFFFFFFFF)
        -- 0x0001c3c0 LW
        S.R11 = S.mem[(S.R15 + (8))] or 0
        -- 0x0001c3c4 LUI
        S.R10 = 0x68000
        -- 0x0001c3c8 ADDI
        S.R10 = BitAnd((S.R10 + (124)), 0xFFFFFFFF)
        -- 0x0001c3cc JAL
        S.R1 = 0x1c3d0
        S.pc = 0x52f20
        return
end
EsoDoom.AotBlockInsnCounts[0x1c3b8] = 6

EsoDoom.AotBlocks[0x1c3c4] = function(S)
        -- 0x0001c3c4 LUI
        S.R10 = 0x68000
        -- 0x0001c3c8 ADDI
        S.R10 = BitAnd((S.R10 + (124)), 0xFFFFFFFF)
        -- 0x0001c3cc JAL
        S.R1 = 0x1c3d0
        S.pc = 0x52f20
        return
end
EsoDoom.AotBlockInsnCounts[0x1c3c4] = 3

EsoDoom.AotBlocks[0x1c3d0] = function(S)
        -- 0x0001c3d0 LUI
        S.R10 = 0x68000
        -- 0x0001c3d4 ADDI
        S.R10 = BitAnd((S.R10 + (148)), 0xFFFFFFFF)
        -- 0x0001c3d8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001c3dc JAL
        S.R1 = 0x1c3e0
        S.pc = 0x1c028
        return
end
EsoDoom.AotBlockInsnCounts[0x1c3d0] = 4

EsoDoom.AotBlocks[0x1c3e0] = function(S)
        -- 0x0001c3e0 BEQ
        if S.R10 == S.R0 then S.pc = 0x1c434 else S.pc = 0x1c3e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c3e0] = 1

EsoDoom.AotBlocks[0x1c3e4] = function(S)
        -- 0x0001c3e4 LW
        S.R15 = S.mem[(S.R3 + (-616))] or 0
        -- 0x0001c3e8 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0001c3ec LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001c3f0 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0001c3f4 LW
        S.R11 = S.mem[(S.R15 + (4))] or 0
        -- 0x0001c3f8 LUI
        S.R15 = 0x48e000
        -- 0x0001c3fc LUI
        S.R10 = 0x68000
        -- 0x0001c400 SW
        S.mem[(S.R15 + (1648))] = S.R11
        -- 0x0001c404 ADDI
        S.R10 = BitAnd((S.R10 + (164)), 0xFFFFFFFF)
        -- 0x0001c408 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001c40c JAL
        S.pc = 0x52f20
        return
end
EsoDoom.AotBlockInsnCounts[0x1c3e4] = 11

EsoDoom.AotBlocks[0x1c410] = function(S)
        -- 0x0001c410 LW
        S.R11 = S.mem[(S.R3 + (-604))] or 0
        -- 0x0001c414 LUI
        S.R10 = 0x66000
        -- 0x0001c418 ADDI
        S.R10 = BitAnd((S.R10 + (-1460)), 0xFFFFFFFF)
        -- 0x0001c41c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001c420 JAL
        S.R1 = 0x1c424
        S.pc = 0x1f2f8
        return
end
EsoDoom.AotBlockInsnCounts[0x1c410] = 5

EsoDoom.AotBlocks[0x1c424] = function(S)
        -- 0x0001c424 LUI
        S.R15 = 0x48f000
        -- 0x0001c428 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001c42c SW
        S.mem[(S.R15 + (420))] = S.R10
        -- 0x0001c430 JAL
        S.pc = 0x1c3c4
        return
end
EsoDoom.AotBlockInsnCounts[0x1c424] = 4

EsoDoom.AotBlocks[0x1c434] = function(S)
        -- 0x0001c434 LW
        S.R11 = S.mem[(S.R3 + (-608))] or 0
        -- 0x0001c438 LUI
        S.R10 = 0x66000
        -- 0x0001c43c ADDI
        S.R10 = BitAnd((S.R10 + (-1460)), 0xFFFFFFFF)
        -- 0x0001c440 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001c444 JAL
        S.R1 = 0x1c448
        S.pc = 0x1f2f8
        return
end
EsoDoom.AotBlockInsnCounts[0x1c434] = 5

EsoDoom.AotBlocks[0x1c448] = function(S)
        -- 0x0001c448 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001c44c LUI
        S.R15 = 0x48e000
        -- 0x0001c450 SW
        S.mem[(S.R15 + (1648))] = S.R10
        -- 0x0001c454 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001c458 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c448] = 5

EsoDoom.AotBlocks[0x1c45c] = function(S)
        -- 0x0001c45c LUI
        S.R15 = 0x48f000
        -- 0x0001c460 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0001c464 ADDI
        S.R14 = BitAnd((S.R15 + (412)), 0xFFFFFFFF)
        -- 0x0001c468 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x0001c46c LW
        S.R20 = S.mem[(S.R14 + (4))] or 0
        -- 0x0001c470 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0001c474 SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x0001c478 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0001c47c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0001c480 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0001c484 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0001c488 ADDI
        S.R21 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0001c48c ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001c490 BGE
        do local a = S.R0; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1c4f0 else S.pc = 0x1c494 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c45c] = 14

EsoDoom.AotBlocks[0x1c494] = function(S)
        -- 0x0001c494 LW
        S.R8 = S.mem[(S.R15 + (412))] or 0
        -- 0x0001c498 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001c49c JAL
        S.pc = 0x1c4ac
        return
end
EsoDoom.AotBlockInsnCounts[0x1c494] = 3

EsoDoom.AotBlocks[0x1c4a0] = function(S)
        -- 0x0001c4a0 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0001c4a4 ADDI
        S.R8 = BitAnd((S.R8 + (24)), 0xFFFFFFFF)
        -- 0x0001c4a8 BEQ
        if S.R20 == S.R9 then S.pc = 0x1c4f0 else S.pc = 0x1c4ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c4a0] = 3

EsoDoom.AotBlocks[0x1c4ac] = function(S)
        -- 0x0001c4ac LW
        S.R11 = S.mem[(S.R8 + (0))] or 0
        -- 0x0001c4b0 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001c4b4 ADDI
        S.R18 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001c4b8 JAL
        S.R1 = 0x1c4bc
        S.pc = 0x54a88
        return
end
EsoDoom.AotBlockInsnCounts[0x1c4ac] = 4

EsoDoom.AotBlocks[0x1c4bc] = function(S)
        -- 0x0001c4bc BNE
        if S.R10 ~= S.R0 then S.pc = 0x1c4a0 else S.pc = 0x1c4c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c4bc] = 1

EsoDoom.AotBlocks[0x1c4c0] = function(S)
        -- 0x0001c4c0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001c4c4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001c4c8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001c4cc SW
        S.mem[(S.R18 + (4))] = S.R21
        -- 0x0001c4d0 SW
        S.mem[(S.R18 + (20))] = S.R15
        -- 0x0001c4d4 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001c4d8 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001c4dc LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001c4e0 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001c4e4 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001c4e8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001c4ec JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c4c0] = 12

EsoDoom.AotBlocks[0x1c4f0] = function(S)
        -- 0x0001c4f0 LUI
        S.R15 = 0x48e000
        -- 0x0001c4f4 ADDI
        S.R14 = BitAnd((S.R15 + (1640)), 0xFFFFFFFF)
        -- 0x0001c4f8 LW
        S.R20 = S.mem[(S.R14 + (4))] or 0
        -- 0x0001c4fc BGE
        do local a = S.R0; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1c530 else S.pc = 0x1c500 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c4f0] = 4

EsoDoom.AotBlocks[0x1c500] = function(S)
        -- 0x0001c500 LW
        S.R8 = S.mem[(S.R15 + (1640))] or 0
        -- 0x0001c504 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001c508 JAL
        S.pc = 0x1c518
        return
end
EsoDoom.AotBlockInsnCounts[0x1c500] = 3

EsoDoom.AotBlocks[0x1c50c] = function(S)
        -- 0x0001c50c ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0001c510 ADDI
        S.R8 = BitAnd((S.R8 + (24)), 0xFFFFFFFF)
        -- 0x0001c514 BEQ
        if S.R20 == S.R9 then S.pc = 0x1c530 else S.pc = 0x1c518 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c50c] = 3

EsoDoom.AotBlocks[0x1c518] = function(S)
        -- 0x0001c518 LW
        S.R11 = S.mem[(S.R8 + (0))] or 0
        -- 0x0001c51c ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001c520 ADDI
        S.R18 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001c524 JAL
        S.R1 = 0x1c528
        S.pc = 0x54a88
        return
end
EsoDoom.AotBlockInsnCounts[0x1c518] = 4

EsoDoom.AotBlocks[0x1c528] = function(S)
        -- 0x0001c528 BNE
        if S.R10 ~= S.R0 then S.pc = 0x1c50c else S.pc = 0x1c52c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1c528] = 1

EsoDoom.AotBlocks[0x1c52c] = function(S)
        -- 0x0001c52c JAL
        S.pc = 0x1c4c0
        return
end
EsoDoom.AotBlockInsnCounts[0x1c52c] = 1

EsoDoom.AotBlocks[0x1c530] = function(S)
        -- 0x0001c530 LUI
        S.R10 = 0x68000
        -- 0x0001c534 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001c538 ADDI
        S.R10 = BitAnd((S.R10 + (56)), 0xFFFFFFFF)
        -- 0x0001c53c JAL
        S.R1 = 0x1c540
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x1c530] = 4

EsoDoom.AotBlocks[0x1c540] = function(S)
        -- 0x0001c540 SW
        S.mem[(S.R0 + (4))] = S.R21
        -- 0x0001c544 EBREAK
        S.bootState.is_running = 0
        S.pc = 0x1c548
        return
end
EsoDoom.AotBlockInsnCounts[0x1c540] = 2

EsoDoom.AotBlocks[0x1c548] = function(S)
        -- 0x0001c548 LUI
        S.R10 = 0x69000
        -- 0x0001c54c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001c550 ADDI
        S.R11 = BitAnd((S.R3 + (-1416)), 0xFFFFFFFF)
        -- 0x0001c554 ADDI
        S.R10 = BitAnd((S.R10 + (-1844)), 0xFFFFFFFF)
        -- 0x0001c558 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001c55c JAL
        S.R1 = 0x1c560
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c548] = 6

EsoDoom.AotBlocks[0x1c560] = function(S)
        -- 0x0001c560 LUI
        S.R10 = 0x69000
        -- 0x0001c564 ADDI
        S.R11 = BitAnd((S.R3 + (-1420)), 0xFFFFFFFF)
        -- 0x0001c568 ADDI
        S.R10 = BitAnd((S.R10 + (-1832)), 0xFFFFFFFF)
        -- 0x0001c56c JAL
        S.R1 = 0x1c570
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c560] = 4

EsoDoom.AotBlocks[0x1c570] = function(S)
        -- 0x0001c570 LUI
        S.R10 = 0x69000
        -- 0x0001c574 ADDI
        S.R11 = BitAnd((S.R3 + (-1424)), 0xFFFFFFFF)
        -- 0x0001c578 ADDI
        S.R10 = BitAnd((S.R10 + (-1820)), 0xFFFFFFFF)
        -- 0x0001c57c JAL
        S.R1 = 0x1c580
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c570] = 4

EsoDoom.AotBlocks[0x1c580] = function(S)
        -- 0x0001c580 LUI
        S.R10 = 0x69000
        -- 0x0001c584 ADDI
        S.R11 = BitAnd((S.R3 + (-1428)), 0xFFFFFFFF)
        -- 0x0001c588 ADDI
        S.R10 = BitAnd((S.R10 + (-1812)), 0xFFFFFFFF)
        -- 0x0001c58c JAL
        S.R1 = 0x1c590
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c580] = 4

EsoDoom.AotBlocks[0x1c590] = function(S)
        -- 0x0001c590 LUI
        S.R10 = 0x69000
        -- 0x0001c594 ADDI
        S.R11 = BitAnd((S.R3 + (-1432)), 0xFFFFFFFF)
        -- 0x0001c598 ADDI
        S.R10 = BitAnd((S.R10 + (-1800)), 0xFFFFFFFF)
        -- 0x0001c59c JAL
        S.R1 = 0x1c5a0
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c590] = 4

EsoDoom.AotBlocks[0x1c5a0] = function(S)
        -- 0x0001c5a0 LUI
        S.R10 = 0x69000
        -- 0x0001c5a4 ADDI
        S.R11 = BitAnd((S.R3 + (-1436)), 0xFFFFFFFF)
        -- 0x0001c5a8 ADDI
        S.R10 = BitAnd((S.R10 + (-1784)), 0xFFFFFFFF)
        -- 0x0001c5ac JAL
        S.R1 = 0x1c5b0
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c5a0] = 4

EsoDoom.AotBlocks[0x1c5b0] = function(S)
        -- 0x0001c5b0 LUI
        S.R10 = 0x69000
        -- 0x0001c5b4 ADDI
        S.R11 = BitAnd((S.R3 + (-1440)), 0xFFFFFFFF)
        -- 0x0001c5b8 ADDI
        S.R10 = BitAnd((S.R10 + (-1456)), 0xFFFFFFFF)
        -- 0x0001c5bc JAL
        S.R1 = 0x1c5c0
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c5b0] = 4

EsoDoom.AotBlocks[0x1c5c0] = function(S)
        -- 0x0001c5c0 LUI
        S.R10 = 0x69000
        -- 0x0001c5c4 ADDI
        S.R11 = BitAnd((S.R3 + (-1444)), 0xFFFFFFFF)
        -- 0x0001c5c8 ADDI
        S.R10 = BitAnd((S.R10 + (-1444)), 0xFFFFFFFF)
        -- 0x0001c5cc JAL
        S.R1 = 0x1c5d0
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c5c0] = 4

EsoDoom.AotBlocks[0x1c5d0] = function(S)
        -- 0x0001c5d0 LUI
        S.R10 = 0x69000
        -- 0x0001c5d4 ADDI
        S.R11 = BitAnd((S.R3 + (-1448)), 0xFFFFFFFF)
        -- 0x0001c5d8 ADDI
        S.R10 = BitAnd((S.R10 + (-1436)), 0xFFFFFFFF)
        -- 0x0001c5dc JAL
        S.R1 = 0x1c5e0
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c5d0] = 4

EsoDoom.AotBlocks[0x1c5e0] = function(S)
        -- 0x0001c5e0 LUI
        S.R10 = 0x69000
        -- 0x0001c5e4 ADDI
        S.R11 = BitAnd((S.R3 + (-1452)), 0xFFFFFFFF)
        -- 0x0001c5e8 ADDI
        S.R10 = BitAnd((S.R10 + (-1424)), 0xFFFFFFFF)
        -- 0x0001c5ec JAL
        S.R1 = 0x1c5f0
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c5e0] = 4

EsoDoom.AotBlocks[0x1c5f0] = function(S)
        -- 0x0001c5f0 LUI
        S.R10 = 0x69000
        -- 0x0001c5f4 ADDI
        S.R11 = BitAnd((S.R3 + (-584)), 0xFFFFFFFF)
        -- 0x0001c5f8 ADDI
        S.R10 = BitAnd((S.R10 + (-1400)), 0xFFFFFFFF)
        -- 0x0001c5fc JAL
        S.R1 = 0x1c600
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c5f0] = 4

EsoDoom.AotBlocks[0x1c600] = function(S)
        -- 0x0001c600 LUI
        S.R10 = 0x69000
        -- 0x0001c604 ADDI
        S.R11 = BitAnd((S.R3 + (-1456)), 0xFFFFFFFF)
        -- 0x0001c608 ADDI
        S.R10 = BitAnd((S.R10 + (-1388)), 0xFFFFFFFF)
        -- 0x0001c60c JAL
        S.R1 = 0x1c610
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c600] = 4

EsoDoom.AotBlocks[0x1c610] = function(S)
        -- 0x0001c610 LUI
        S.R10 = 0x69000
        -- 0x0001c614 ADDI
        S.R11 = BitAnd((S.R3 + (-1460)), 0xFFFFFFFF)
        -- 0x0001c618 ADDI
        S.R10 = BitAnd((S.R10 + (-1372)), 0xFFFFFFFF)
        -- 0x0001c61c JAL
        S.R1 = 0x1c620
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c610] = 4

EsoDoom.AotBlocks[0x1c620] = function(S)
        -- 0x0001c620 LUI
        S.R10 = 0x69000
        -- 0x0001c624 ADDI
        S.R11 = BitAnd((S.R3 + (-600)), 0xFFFFFFFF)
        -- 0x0001c628 ADDI
        S.R10 = BitAnd((S.R10 + (-1344)), 0xFFFFFFFF)
        -- 0x0001c62c JAL
        S.R1 = 0x1c630
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c620] = 4

EsoDoom.AotBlocks[0x1c630] = function(S)
        -- 0x0001c630 LUI
        S.R10 = 0x69000
        -- 0x0001c634 ADDI
        S.R11 = BitAnd((S.R3 + (-1676)), 0xFFFFFFFF)
        -- 0x0001c638 ADDI
        S.R10 = BitAnd((S.R10 + (-1332)), 0xFFFFFFFF)
        -- 0x0001c63c JAL
        S.R1 = 0x1c640
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c630] = 4

EsoDoom.AotBlocks[0x1c640] = function(S)
        -- 0x0001c640 LUI
        S.R10 = 0x69000
        -- 0x0001c644 ADDI
        S.R11 = BitAnd((S.R3 + (-1680)), 0xFFFFFFFF)
        -- 0x0001c648 ADDI
        S.R10 = BitAnd((S.R10 + (-1320)), 0xFFFFFFFF)
        -- 0x0001c64c JAL
        S.R1 = 0x1c650
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c640] = 4

EsoDoom.AotBlocks[0x1c648] = function(S)
        -- 0x0001c648 ADDI
        S.R10 = BitAnd((S.R10 + (-1320)), 0xFFFFFFFF)
        -- 0x0001c64c JAL
        S.R1 = 0x1c650
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c648] = 2

EsoDoom.AotBlocks[0x1c650] = function(S)
        -- 0x0001c650 LUI
        S.R10 = 0x69000
        -- 0x0001c654 ADDI
        S.R11 = BitAnd((S.R3 + (-1684)), 0xFFFFFFFF)
        -- 0x0001c658 ADDI
        S.R10 = BitAnd((S.R10 + (-1308)), 0xFFFFFFFF)
        -- 0x0001c65c JAL
        S.R1 = 0x1c660
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c650] = 4

EsoDoom.AotBlocks[0x1c660] = function(S)
        -- 0x0001c660 LUI
        S.R10 = 0x68000
        -- 0x0001c664 ADDI
        S.R11 = BitAnd((S.R3 + (-1704)), 0xFFFFFFFF)
        -- 0x0001c668 ADDI
        S.R10 = BitAnd((S.R10 + (876)), 0xFFFFFFFF)
        -- 0x0001c66c JAL
        S.R1 = 0x1c670
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c660] = 4

EsoDoom.AotBlocks[0x1c670] = function(S)
        -- 0x0001c670 LUI
        S.R10 = 0x68000
        -- 0x0001c674 ADDI
        S.R11 = BitAnd((S.R3 + (-1688)), 0xFFFFFFFF)
        -- 0x0001c678 ADDI
        S.R10 = BitAnd((S.R10 + (840)), 0xFFFFFFFF)
        -- 0x0001c67c JAL
        S.R1 = 0x1c680
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c670] = 4

EsoDoom.AotBlocks[0x1c680] = function(S)
        -- 0x0001c680 LUI
        S.R10 = 0x68000
        -- 0x0001c684 ADDI
        S.R11 = BitAnd((S.R3 + (-1692)), 0xFFFFFFFF)
        -- 0x0001c688 ADDI
        S.R10 = BitAnd((S.R10 + (856)), 0xFFFFFFFF)
        -- 0x0001c68c JAL
        S.R1 = 0x1c690
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c680] = 4

EsoDoom.AotBlocks[0x1c690] = function(S)
        -- 0x0001c690 LUI
        S.R10 = 0x68000
        -- 0x0001c694 ADDI
        S.R11 = BitAnd((S.R3 + (-1464)), 0xFFFFFFFF)
        -- 0x0001c698 ADDI
        S.R10 = BitAnd((S.R10 + (928)), 0xFFFFFFFF)
        -- 0x0001c69c JAL
        S.R1 = 0x1c6a0
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c690] = 4

EsoDoom.AotBlocks[0x1c6a0] = function(S)
        -- 0x0001c6a0 LUI
        S.R10 = 0x68000
        -- 0x0001c6a4 ADDI
        S.R11 = BitAnd((S.R3 + (-1468)), 0xFFFFFFFF)
        -- 0x0001c6a8 ADDI
        S.R10 = BitAnd((S.R10 + (948)), 0xFFFFFFFF)
        -- 0x0001c6ac JAL
        S.R1 = 0x1c6b0
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c6a0] = 4

EsoDoom.AotBlocks[0x1c6b0] = function(S)
        -- 0x0001c6b0 LUI
        S.R10 = 0x68000
        -- 0x0001c6b4 ADDI
        S.R11 = BitAnd((S.R3 + (-1476)), 0xFFFFFFFF)
        -- 0x0001c6b8 ADDI
        S.R10 = BitAnd((S.R10 + (968)), 0xFFFFFFFF)
        -- 0x0001c6bc JAL
        S.R1 = 0x1c6c0
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c6b0] = 4

EsoDoom.AotBlocks[0x1c6c0] = function(S)
        -- 0x0001c6c0 LUI
        S.R10 = 0x68000
        -- 0x0001c6c4 ADDI
        S.R11 = BitAnd((S.R3 + (-1472)), 0xFFFFFFFF)
        -- 0x0001c6c8 ADDI
        S.R10 = BitAnd((S.R10 + (980)), 0xFFFFFFFF)
        -- 0x0001c6cc JAL
        S.R1 = 0x1c6d0
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c6c0] = 4

EsoDoom.AotBlocks[0x1c6d0] = function(S)
        -- 0x0001c6d0 LUI
        S.R10 = 0x68000
        -- 0x0001c6d4 ADDI
        S.R11 = BitAnd((S.R3 + (-1708)), 0xFFFFFFFF)
        -- 0x0001c6d8 ADDI
        S.R10 = BitAnd((S.R10 + (1036)), 0xFFFFFFFF)
        -- 0x0001c6dc JAL
        S.R1 = 0x1c6e0
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c6d0] = 4

EsoDoom.AotBlocks[0x1c6e0] = function(S)
        -- 0x0001c6e0 LUI
        S.R10 = 0x68000
        -- 0x0001c6e4 ADDI
        S.R11 = BitAnd((S.R3 + (-1492)), 0xFFFFFFFF)
        -- 0x0001c6e8 ADDI
        S.R10 = BitAnd((S.R10 + (1048)), 0xFFFFFFFF)
        -- 0x0001c6ec JAL
        S.R1 = 0x1c6f0
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c6e0] = 4

EsoDoom.AotBlocks[0x1c6f0] = function(S)
        -- 0x0001c6f0 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001c6f4 LUI
        S.R10 = 0x68000
        -- 0x0001c6f8 ADDI
        S.R11 = BitAnd((S.R3 + (-1488)), 0xFFFFFFFF)
        -- 0x0001c6fc ADDI
        S.R10 = BitAnd((S.R10 + (1952)), 0xFFFFFFFF)
        -- 0x0001c700 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001c704 JAL
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c6f0] = 6

EsoDoom.AotBlocks[0x1c708] = function(S)
        -- 0x0001c708 LUI
        S.R10 = 0x68000
        -- 0x0001c70c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001c710 ADDI
        S.R11 = BitAnd((S.R3 + (-1508)), 0xFFFFFFFF)
        -- 0x0001c714 ADDI
        S.R10 = BitAnd((S.R10 + (1660)), 0xFFFFFFFF)
        -- 0x0001c718 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001c71c JAL
        S.R1 = 0x1c720
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c708] = 6

EsoDoom.AotBlocks[0x1c720] = function(S)
        -- 0x0001c720 LUI
        S.R10 = 0x68000
        -- 0x0001c724 ADDI
        S.R11 = BitAnd((S.R3 + (-1512)), 0xFFFFFFFF)
        -- 0x0001c728 ADDI
        S.R10 = BitAnd((S.R10 + (1672)), 0xFFFFFFFF)
        -- 0x0001c72c JAL
        S.R1 = 0x1c730
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c720] = 4

EsoDoom.AotBlocks[0x1c730] = function(S)
        -- 0x0001c730 LUI
        S.R10 = 0x68000
        -- 0x0001c734 ADDI
        S.R11 = BitAnd((S.R3 + (-1516)), 0xFFFFFFFF)
        -- 0x0001c738 ADDI
        S.R10 = BitAnd((S.R10 + (1684)), 0xFFFFFFFF)
        -- 0x0001c73c JAL
        S.R1 = 0x1c740
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c730] = 4

EsoDoom.AotBlocks[0x1c740] = function(S)
        -- 0x0001c740 LUI
        S.R10 = 0x68000
        -- 0x0001c744 ADDI
        S.R11 = BitAnd((S.R3 + (-1520)), 0xFFFFFFFF)
        -- 0x0001c748 ADDI
        S.R10 = BitAnd((S.R10 + (1696)), 0xFFFFFFFF)
        -- 0x0001c74c JAL
        S.R1 = 0x1c750
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c740] = 4

EsoDoom.AotBlocks[0x1c750] = function(S)
        -- 0x0001c750 LUI
        S.R10 = 0x68000
        -- 0x0001c754 ADDI
        S.R11 = BitAnd((S.R3 + (-1524)), 0xFFFFFFFF)
        -- 0x0001c758 ADDI
        S.R10 = BitAnd((S.R10 + (1708)), 0xFFFFFFFF)
        -- 0x0001c75c JAL
        S.R1 = 0x1c760
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c750] = 4

EsoDoom.AotBlocks[0x1c760] = function(S)
        -- 0x0001c760 LUI
        S.R10 = 0x68000
        -- 0x0001c764 ADDI
        S.R11 = BitAnd((S.R3 + (-1528)), 0xFFFFFFFF)
        -- 0x0001c768 ADDI
        S.R10 = BitAnd((S.R10 + (1720)), 0xFFFFFFFF)
        -- 0x0001c76c JAL
        S.R1 = 0x1c770
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c760] = 4

EsoDoom.AotBlocks[0x1c770] = function(S)
        -- 0x0001c770 LUI
        S.R10 = 0x68000
        -- 0x0001c774 ADDI
        S.R11 = BitAnd((S.R3 + (-1532)), 0xFFFFFFFF)
        -- 0x0001c778 ADDI
        S.R10 = BitAnd((S.R10 + (1732)), 0xFFFFFFFF)
        -- 0x0001c77c JAL
        S.R1 = 0x1c780
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c770] = 4

EsoDoom.AotBlocks[0x1c780] = function(S)
        -- 0x0001c780 LUI
        S.R10 = 0x68000
        -- 0x0001c784 ADDI
        S.R11 = BitAnd((S.R3 + (-1536)), 0xFFFFFFFF)
        -- 0x0001c788 ADDI
        S.R10 = BitAnd((S.R10 + (1744)), 0xFFFFFFFF)
        -- 0x0001c78c JAL
        S.R1 = 0x1c790
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c780] = 4

EsoDoom.AotBlocks[0x1c790] = function(S)
        -- 0x0001c790 LUI
        S.R10 = 0x68000
        -- 0x0001c794 ADDI
        S.R11 = BitAnd((S.R3 + (-588)), 0xFFFFFFFF)
        -- 0x0001c798 ADDI
        S.R10 = BitAnd((S.R10 + (1756)), 0xFFFFFFFF)
        -- 0x0001c79c JAL
        S.R1 = 0x1c7a0
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c790] = 4

EsoDoom.AotBlocks[0x1c7a0] = function(S)
        -- 0x0001c7a0 LUI
        S.R10 = 0x68000
        -- 0x0001c7a4 ADDI
        S.R11 = BitAnd((S.R3 + (-592)), 0xFFFFFFFF)
        -- 0x0001c7a8 ADDI
        S.R10 = BitAnd((S.R10 + (1772)), 0xFFFFFFFF)
        -- 0x0001c7ac JAL
        S.R1 = 0x1c7b0
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c7a0] = 4

EsoDoom.AotBlocks[0x1c7b0] = function(S)
        -- 0x0001c7b0 LUI
        S.R10 = 0x68000
        -- 0x0001c7b4 ADDI
        S.R11 = BitAnd((S.R3 + (-1696)), 0xFFFFFFFF)
        -- 0x0001c7b8 ADDI
        S.R10 = BitAnd((S.R10 + (896)), 0xFFFFFFFF)
        -- 0x0001c7bc JAL
        S.R1 = 0x1c7c0
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c7b0] = 4

EsoDoom.AotBlocks[0x1c7c0] = function(S)
        -- 0x0001c7c0 LUI
        S.R10 = 0x68000
        -- 0x0001c7c4 ADDI
        S.R11 = BitAnd((S.R3 + (-1700)), 0xFFFFFFFF)
        -- 0x0001c7c8 ADDI
        S.R10 = BitAnd((S.R10 + (912)), 0xFFFFFFFF)
        -- 0x0001c7cc JAL
        S.R1 = 0x1c7d0
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c7c0] = 4

EsoDoom.AotBlocks[0x1c7d0] = function(S)
        -- 0x0001c7d0 LUI
        S.R10 = 0x68000
        -- 0x0001c7d4 ADDI
        S.R11 = BitAnd((S.R3 + (-1480)), 0xFFFFFFFF)
        -- 0x0001c7d8 ADDI
        S.R10 = BitAnd((S.R10 + (996)), 0xFFFFFFFF)
        -- 0x0001c7dc JAL
        S.R1 = 0x1c7e0
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c7d0] = 4

EsoDoom.AotBlocks[0x1c7e0] = function(S)
        -- 0x0001c7e0 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001c7e4 LUI
        S.R10 = 0x68000
        -- 0x0001c7e8 ADDI
        S.R11 = BitAnd((S.R3 + (-1484)), 0xFFFFFFFF)
        -- 0x0001c7ec ADDI
        S.R10 = BitAnd((S.R10 + (1016)), 0xFFFFFFFF)
        -- 0x0001c7f0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001c7f4 JAL
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c7e0] = 6

EsoDoom.AotBlocks[0x1c7f8] = function(S)
        -- 0x0001c7f8 LUI
        S.R10 = 0x68000
        -- 0x0001c7fc ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001c800 ADDI
        S.R11 = BitAnd((S.R3 + (-1540)), 0xFFFFFFFF)
        -- 0x0001c804 ADDI
        S.R10 = BitAnd((S.R10 + (1480)), 0xFFFFFFFF)
        -- 0x0001c808 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001c80c JAL
        S.R1 = 0x1c810
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c7f8] = 6

EsoDoom.AotBlocks[0x1c810] = function(S)
        -- 0x0001c810 LUI
        S.R10 = 0x68000
        -- 0x0001c814 ADDI
        S.R11 = BitAnd((S.R3 + (-1544)), 0xFFFFFFFF)
        -- 0x0001c818 ADDI
        S.R10 = BitAnd((S.R10 + (1496)), 0xFFFFFFFF)
        -- 0x0001c81c JAL
        S.R1 = 0x1c820
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c810] = 4

EsoDoom.AotBlocks[0x1c820] = function(S)
        -- 0x0001c820 LUI
        S.R10 = 0x68000
        -- 0x0001c824 ADDI
        S.R11 = BitAnd((S.R3 + (-1548)), 0xFFFFFFFF)
        -- 0x0001c828 ADDI
        S.R10 = BitAnd((S.R10 + (1512)), 0xFFFFFFFF)
        -- 0x0001c82c JAL
        S.R1 = 0x1c830
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c820] = 4

EsoDoom.AotBlocks[0x1c830] = function(S)
        -- 0x0001c830 LUI
        S.R10 = 0x68000
        -- 0x0001c834 ADDI
        S.R11 = BitAnd((S.R3 + (-1552)), 0xFFFFFFFF)
        -- 0x0001c838 ADDI
        S.R10 = BitAnd((S.R10 + (1528)), 0xFFFFFFFF)
        -- 0x0001c83c JAL
        S.R1 = 0x1c840
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c830] = 4

EsoDoom.AotBlocks[0x1c840] = function(S)
        -- 0x0001c840 LUI
        S.R10 = 0x68000
        -- 0x0001c844 ADDI
        S.R11 = BitAnd((S.R3 + (-1556)), 0xFFFFFFFF)
        -- 0x0001c848 ADDI
        S.R10 = BitAnd((S.R10 + (1544)), 0xFFFFFFFF)
        -- 0x0001c84c JAL
        S.R1 = 0x1c850
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c840] = 4

EsoDoom.AotBlocks[0x1c850] = function(S)
        -- 0x0001c850 LUI
        S.R10 = 0x68000
        -- 0x0001c854 ADDI
        S.R11 = BitAnd((S.R3 + (-1560)), 0xFFFFFFFF)
        -- 0x0001c858 ADDI
        S.R10 = BitAnd((S.R10 + (1560)), 0xFFFFFFFF)
        -- 0x0001c85c JAL
        S.R1 = 0x1c860
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c850] = 4

EsoDoom.AotBlocks[0x1c860] = function(S)
        -- 0x0001c860 LUI
        S.R10 = 0x68000
        -- 0x0001c864 ADDI
        S.R11 = BitAnd((S.R3 + (-1564)), 0xFFFFFFFF)
        -- 0x0001c868 ADDI
        S.R10 = BitAnd((S.R10 + (1464)), 0xFFFFFFFF)
        -- 0x0001c86c JAL
        S.R1 = 0x1c870
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c860] = 4

EsoDoom.AotBlocks[0x1c870] = function(S)
        -- 0x0001c870 LUI
        S.R10 = 0x68000
        -- 0x0001c874 ADDI
        S.R11 = BitAnd((S.R3 + (-1568)), 0xFFFFFFFF)
        -- 0x0001c878 ADDI
        S.R10 = BitAnd((S.R10 + (1576)), 0xFFFFFFFF)
        -- 0x0001c87c JAL
        S.R1 = 0x1c880
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c870] = 4

EsoDoom.AotBlocks[0x1c880] = function(S)
        -- 0x0001c880 LUI
        S.R10 = 0x68000
        -- 0x0001c884 ADDI
        S.R11 = BitAnd((S.R3 + (-1572)), 0xFFFFFFFF)
        -- 0x0001c888 ADDI
        S.R10 = BitAnd((S.R10 + (1592)), 0xFFFFFFFF)
        -- 0x0001c88c JAL
        S.R1 = 0x1c890
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c880] = 4

EsoDoom.AotBlocks[0x1c890] = function(S)
        -- 0x0001c890 LUI
        S.R10 = 0x68000
        -- 0x0001c894 ADDI
        S.R11 = BitAnd((S.R3 + (-1576)), 0xFFFFFFFF)
        -- 0x0001c898 ADDI
        S.R10 = BitAnd((S.R10 + (1608)), 0xFFFFFFFF)
        -- 0x0001c89c JAL
        S.R1 = 0x1c8a0
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c890] = 4

EsoDoom.AotBlocks[0x1c8a0] = function(S)
        -- 0x0001c8a0 LUI
        S.R10 = 0x68000
        -- 0x0001c8a4 ADDI
        S.R11 = BitAnd((S.R3 + (-1580)), 0xFFFFFFFF)
        -- 0x0001c8a8 ADDI
        S.R10 = BitAnd((S.R10 + (1624)), 0xFFFFFFFF)
        -- 0x0001c8ac JAL
        S.R1 = 0x1c8b0
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c8a0] = 4

EsoDoom.AotBlocks[0x1c8b0] = function(S)
        -- 0x0001c8b0 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001c8b4 LUI
        S.R10 = 0x68000
        -- 0x0001c8b8 ADDI
        S.R11 = BitAnd((S.R3 + (-1584)), 0xFFFFFFFF)
        -- 0x0001c8bc ADDI
        S.R10 = BitAnd((S.R10 + (1640)), 0xFFFFFFFF)
        -- 0x0001c8c0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001c8c4 JAL
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c8b0] = 6

EsoDoom.AotBlocks[0x1c8c8] = function(S)
        -- 0x0001c8c8 LUI
        S.R10 = 0x68000
        -- 0x0001c8cc ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001c8d0 ADDI
        S.R11 = BitAnd((S.R3 + (-1588)), 0xFFFFFFFF)
        -- 0x0001c8d4 ADDI
        S.R10 = BitAnd((S.R10 + (1060)), 0xFFFFFFFF)
        -- 0x0001c8d8 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001c8dc JAL
        S.R1 = 0x1c8e0
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c8c8] = 6

EsoDoom.AotBlocks[0x1c8e0] = function(S)
        -- 0x0001c8e0 LUI
        S.R10 = 0x68000
        -- 0x0001c8e4 ADDI
        S.R11 = BitAnd((S.R3 + (-1592)), 0xFFFFFFFF)
        -- 0x0001c8e8 ADDI
        S.R10 = BitAnd((S.R10 + (1080)), 0xFFFFFFFF)
        -- 0x0001c8ec JAL
        S.R1 = 0x1c8f0
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c8e0] = 4

EsoDoom.AotBlocks[0x1c8f0] = function(S)
        -- 0x0001c8f0 LUI
        S.R10 = 0x68000
        -- 0x0001c8f4 ADDI
        S.R11 = BitAnd((S.R3 + (-1596)), 0xFFFFFFFF)
        -- 0x0001c8f8 ADDI
        S.R10 = BitAnd((S.R10 + (1092)), 0xFFFFFFFF)
        -- 0x0001c8fc JAL
        S.R1 = 0x1c900
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c8f0] = 4

EsoDoom.AotBlocks[0x1c900] = function(S)
        -- 0x0001c900 LUI
        S.R10 = 0x68000
        -- 0x0001c904 ADDI
        S.R11 = BitAnd((S.R3 + (-1600)), 0xFFFFFFFF)
        -- 0x0001c908 ADDI
        S.R10 = BitAnd((S.R10 + (1108)), 0xFFFFFFFF)
        -- 0x0001c90c JAL
        S.R1 = 0x1c910
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c900] = 4

EsoDoom.AotBlocks[0x1c910] = function(S)
        -- 0x0001c910 LUI
        S.R10 = 0x68000
        -- 0x0001c914 ADDI
        S.R11 = BitAnd((S.R3 + (-1604)), 0xFFFFFFFF)
        -- 0x0001c918 ADDI
        S.R10 = BitAnd((S.R10 + (1124)), 0xFFFFFFFF)
        -- 0x0001c91c JAL
        S.R1 = 0x1c920
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c910] = 4

EsoDoom.AotBlocks[0x1c920] = function(S)
        -- 0x0001c920 LUI
        S.R10 = 0x68000
        -- 0x0001c924 ADDI
        S.R11 = BitAnd((S.R3 + (-1608)), 0xFFFFFFFF)
        -- 0x0001c928 ADDI
        S.R10 = BitAnd((S.R10 + (1140)), 0xFFFFFFFF)
        -- 0x0001c92c JAL
        S.R1 = 0x1c930
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c920] = 4

EsoDoom.AotBlocks[0x1c930] = function(S)
        -- 0x0001c930 LUI
        S.R10 = 0x68000
        -- 0x0001c934 ADDI
        S.R11 = BitAnd((S.R3 + (-1612)), 0xFFFFFFFF)
        -- 0x0001c938 ADDI
        S.R10 = BitAnd((S.R10 + (1156)), 0xFFFFFFFF)
        -- 0x0001c93c JAL
        S.R1 = 0x1c940
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c930] = 4

EsoDoom.AotBlocks[0x1c934] = function(S)
        -- 0x0001c934 ADDI
        S.R11 = BitAnd((S.R3 + (-1612)), 0xFFFFFFFF)
        -- 0x0001c938 ADDI
        S.R10 = BitAnd((S.R10 + (1156)), 0xFFFFFFFF)
        -- 0x0001c93c JAL
        S.R1 = 0x1c940
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c934] = 3

EsoDoom.AotBlocks[0x1c940] = function(S)
        -- 0x0001c940 LUI
        S.R10 = 0x68000
        -- 0x0001c944 ADDI
        S.R11 = BitAnd((S.R3 + (-1616)), 0xFFFFFFFF)
        -- 0x0001c948 ADDI
        S.R10 = BitAnd((S.R10 + (1176)), 0xFFFFFFFF)
        -- 0x0001c94c JAL
        S.R1 = 0x1c950
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c940] = 4

EsoDoom.AotBlocks[0x1c950] = function(S)
        -- 0x0001c950 LUI
        S.R10 = 0x68000
        -- 0x0001c954 ADDI
        S.R11 = BitAnd((S.R3 + (-1620)), 0xFFFFFFFF)
        -- 0x0001c958 ADDI
        S.R10 = BitAnd((S.R10 + (1196)), 0xFFFFFFFF)
        -- 0x0001c95c JAL
        S.R1 = 0x1c960
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c950] = 4

EsoDoom.AotBlocks[0x1c960] = function(S)
        -- 0x0001c960 LUI
        S.R10 = 0x68000
        -- 0x0001c964 ADDI
        S.R11 = BitAnd((S.R3 + (-1624)), 0xFFFFFFFF)
        -- 0x0001c968 ADDI
        S.R10 = BitAnd((S.R10 + (1212)), 0xFFFFFFFF)
        -- 0x0001c96c JAL
        S.R1 = 0x1c970
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c960] = 4

EsoDoom.AotBlocks[0x1c970] = function(S)
        -- 0x0001c970 LUI
        S.R10 = 0x68000
        -- 0x0001c974 ADDI
        S.R11 = BitAnd((S.R3 + (-1628)), 0xFFFFFFFF)
        -- 0x0001c978 ADDI
        S.R10 = BitAnd((S.R10 + (1228)), 0xFFFFFFFF)
        -- 0x0001c97c JAL
        S.R1 = 0x1c980
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c970] = 4

EsoDoom.AotBlocks[0x1c980] = function(S)
        -- 0x0001c980 LUI
        S.R10 = 0x68000
        -- 0x0001c984 ADDI
        S.R11 = BitAnd((S.R3 + (-1632)), 0xFFFFFFFF)
        -- 0x0001c988 ADDI
        S.R10 = BitAnd((S.R10 + (1244)), 0xFFFFFFFF)
        -- 0x0001c98c JAL
        S.R1 = 0x1c990
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c980] = 4

EsoDoom.AotBlocks[0x1c990] = function(S)
        -- 0x0001c990 LUI
        S.R10 = 0x68000
        -- 0x0001c994 ADDI
        S.R11 = BitAnd((S.R3 + (-1636)), 0xFFFFFFFF)
        -- 0x0001c998 ADDI
        S.R10 = BitAnd((S.R10 + (1260)), 0xFFFFFFFF)
        -- 0x0001c99c JAL
        S.R1 = 0x1c9a0
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c990] = 4

EsoDoom.AotBlocks[0x1c9a0] = function(S)
        -- 0x0001c9a0 LUI
        S.R10 = 0x68000
        -- 0x0001c9a4 ADDI
        S.R11 = BitAnd((S.R3 + (-1640)), 0xFFFFFFFF)
        -- 0x0001c9a8 ADDI
        S.R10 = BitAnd((S.R10 + (1276)), 0xFFFFFFFF)
        -- 0x0001c9ac JAL
        S.R1 = 0x1c9b0
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c9a0] = 4

EsoDoom.AotBlocks[0x1c9b0] = function(S)
        -- 0x0001c9b0 LUI
        S.R10 = 0x68000
        -- 0x0001c9b4 ADDI
        S.R11 = BitAnd((S.R3 + (-1644)), 0xFFFFFFFF)
        -- 0x0001c9b8 ADDI
        S.R10 = BitAnd((S.R10 + (1292)), 0xFFFFFFFF)
        -- 0x0001c9bc JAL
        S.R1 = 0x1c9c0
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c9b0] = 4

EsoDoom.AotBlocks[0x1c9c0] = function(S)
        -- 0x0001c9c0 LUI
        S.R10 = 0x68000
        -- 0x0001c9c4 ADDI
        S.R11 = BitAnd((S.R3 + (-1648)), 0xFFFFFFFF)
        -- 0x0001c9c8 ADDI
        S.R10 = BitAnd((S.R10 + (1308)), 0xFFFFFFFF)
        -- 0x0001c9cc JAL
        S.R1 = 0x1c9d0
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c9c0] = 4

EsoDoom.AotBlocks[0x1c9d0] = function(S)
        -- 0x0001c9d0 LUI
        S.R10 = 0x68000
        -- 0x0001c9d4 ADDI
        S.R11 = BitAnd((S.R3 + (-1652)), 0xFFFFFFFF)
        -- 0x0001c9d8 ADDI
        S.R10 = BitAnd((S.R10 + (1328)), 0xFFFFFFFF)
        -- 0x0001c9dc JAL
        S.R1 = 0x1c9e0
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c9d0] = 4

EsoDoom.AotBlocks[0x1c9e0] = function(S)
        -- 0x0001c9e0 LUI
        S.R10 = 0x68000
        -- 0x0001c9e4 ADDI
        S.R11 = BitAnd((S.R3 + (-1656)), 0xFFFFFFFF)
        -- 0x0001c9e8 ADDI
        S.R10 = BitAnd((S.R10 + (1348)), 0xFFFFFFFF)
        -- 0x0001c9ec JAL
        S.R1 = 0x1c9f0
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c9e0] = 4

EsoDoom.AotBlocks[0x1c9f0] = function(S)
        -- 0x0001c9f0 LUI
        S.R10 = 0x68000
        -- 0x0001c9f4 ADDI
        S.R11 = BitAnd((S.R3 + (-1660)), 0xFFFFFFFF)
        -- 0x0001c9f8 ADDI
        S.R10 = BitAnd((S.R10 + (1364)), 0xFFFFFFFF)
        -- 0x0001c9fc JAL
        S.R1 = 0x1ca00
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1c9f0] = 4

EsoDoom.AotBlocks[0x1ca00] = function(S)
        -- 0x0001ca00 LUI
        S.R10 = 0x68000
        -- 0x0001ca04 ADDI
        S.R11 = BitAnd((S.R3 + (-1664)), 0xFFFFFFFF)
        -- 0x0001ca08 ADDI
        S.R10 = BitAnd((S.R10 + (1380)), 0xFFFFFFFF)
        -- 0x0001ca0c JAL
        S.R1 = 0x1ca10
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1ca00] = 4

EsoDoom.AotBlocks[0x1ca10] = function(S)
        -- 0x0001ca10 LUI
        S.R10 = 0x68000
        -- 0x0001ca14 ADDI
        S.R11 = BitAnd((S.R3 + (-1668)), 0xFFFFFFFF)
        -- 0x0001ca18 ADDI
        S.R10 = BitAnd((S.R10 + (1404)), 0xFFFFFFFF)
        -- 0x0001ca1c JAL
        S.R1 = 0x1ca20
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1ca10] = 4

EsoDoom.AotBlocks[0x1ca20] = function(S)
        -- 0x0001ca20 LUI
        S.R10 = 0x68000
        -- 0x0001ca24 ADDI
        S.R11 = BitAnd((S.R3 + (-1672)), 0xFFFFFFFF)
        -- 0x0001ca28 ADDI
        S.R10 = BitAnd((S.R10 + (1424)), 0xFFFFFFFF)
        -- 0x0001ca2c JAL
        S.R1 = 0x1ca30
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1ca20] = 4

EsoDoom.AotBlocks[0x1ca30] = function(S)
        -- 0x0001ca30 LUI
        S.R10 = 0x68000
        -- 0x0001ca34 ADDI
        S.R11 = BitAnd((S.R3 + (-596)), 0xFFFFFFFF)
        -- 0x0001ca38 ADDI
        S.R10 = BitAnd((S.R10 + (1444)), 0xFFFFFFFF)
        -- 0x0001ca3c JAL
        S.R1 = 0x1ca40
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1ca30] = 4

EsoDoom.AotBlocks[0x1ca40] = function(S)
        -- 0x0001ca40 LUI
        S.R10 = 0x68000
        -- 0x0001ca44 ADDI
        S.R11 = BitAnd((S.R3 + (-1496)), 0xFFFFFFFF)
        -- 0x0001ca48 ADDI
        S.R10 = BitAnd((S.R10 + (1972)), 0xFFFFFFFF)
        -- 0x0001ca4c JAL
        S.R1 = 0x1ca50
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1ca40] = 4

EsoDoom.AotBlocks[0x1ca50] = function(S)
        -- 0x0001ca50 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001ca54 LUI
        S.R10 = 0x68000
        -- 0x0001ca58 ADDI
        S.R11 = BitAnd((S.R3 + (-1500)), 0xFFFFFFFF)
        -- 0x0001ca5c ADDI
        S.R10 = BitAnd((S.R10 + (1396)), 0xFFFFFFFF)
        -- 0x0001ca60 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001ca64 JAL
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1ca50] = 6

EsoDoom.AotBlocks[0x1ca68] = function(S)
        -- 0x0001ca68 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x0001ca6c LUI
        S.R15 = 0x68000
        -- 0x0001ca70 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x0001ca74 ADDI
        S.R11 = BitAnd((S.R3 + (-1504)), 0xFFFFFFFF)
        -- 0x0001ca78 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001ca7c ADDI
        S.R10 = BitAnd((S.R15 + (1988)), 0xFFFFFFFF)
        -- 0x0001ca80 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x0001ca84 JAL
        S.R1 = 0x1ca88
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1ca68] = 8

EsoDoom.AotBlocks[0x1ca88] = function(S)
        -- 0x0001ca88 BEQ
        if S.R19 == S.R0 then S.pc = 0x1cae4 else S.pc = 0x1ca8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ca88] = 1

EsoDoom.AotBlocks[0x1ca8c] = function(S)
        -- 0x0001ca8c SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x0001ca90 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x0001ca94 LUI
        S.R9 = 0x499000
        -- 0x0001ca98 LUI
        S.R18 = 0x69000
        -- 0x0001ca9c SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x0001caa0 ADDI
        S.R9 = BitAnd((S.R9 + (-1468)), 0xFFFFFFFF)
        -- 0x0001caa4 ADDI
        S.R18 = BitAnd((S.R18 + (-1008)), 0xFFFFFFFF)
        -- 0x0001caa8 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001caac ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0001cab0 ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001cab4 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001cab8 ADDI
        S.R11 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0001cabc ADDI
        S.R10 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x0001cac0 JAL
        S.R1 = 0x1cac4
        S.pc = 0x1f4a0
        return
end
EsoDoom.AotBlockInsnCounts[0x1ca8c] = 14

EsoDoom.AotBlocks[0x1caac] = function(S)
        -- 0x0001caac ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0001cab0 ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001cab4 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001cab8 ADDI
        S.R11 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0001cabc ADDI
        S.R10 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x0001cac0 JAL
        S.R1 = 0x1cac4
        S.pc = 0x1f4a0
        return
end
EsoDoom.AotBlockInsnCounts[0x1caac] = 6

EsoDoom.AotBlocks[0x1cac4] = function(S)
        -- 0x0001cac4 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001cac8 ADDI
        S.R10 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x0001cacc JAL
        S.R1 = 0x1cad0
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x1cac4] = 3

EsoDoom.AotBlocks[0x1cad0] = function(S)
        -- 0x0001cad0 ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x0001cad4 BNE
        if S.R8 ~= S.R19 then S.pc = 0x1caac else S.pc = 0x1cad8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cad0] = 2

EsoDoom.AotBlocks[0x1cad8] = function(S)
        -- 0x0001cad8 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0001cadc LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x0001cae0 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x0001cae4 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0001cae8 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001caec ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0001caf0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cad8] = 7

EsoDoom.AotBlocks[0x1cae4] = function(S)
        -- 0x0001cae4 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0001cae8 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001caec ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0001caf0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cae4] = 4

EsoDoom.AotBlocks[0x1caf4] = function(S)
        -- 0x0001caf4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1caf4] = 1

EsoDoom.AotBlocks[0x1caf8] = function(S)
        -- 0x0001caf8 MUL
        do local a = S.R10; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001cafc MULH
        do local a = S.R10; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R10 = math.floor(p / 0x100000000) end
        -- 0x0001cb00 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0001cb04 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x0001cb08 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0001cb0c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1caf8] = 6

EsoDoom.AotBlocks[0x1cb10] = function(S)
        -- 0x0001cb10 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1cb7c else S.pc = 0x1cb14 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cb10] = 1

EsoDoom.AotBlocks[0x1cb14] = function(S)
        -- 0x0001cb14 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001cb18 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 14), 0xFFFFFFFF)
        -- 0x0001cb1c ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0001cb20 BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1cb74 else S.pc = 0x1cb24 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cb14] = 4

EsoDoom.AotBlocks[0x1cb18] = function(S)
        -- 0x0001cb18 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 14), 0xFFFFFFFF)
        -- 0x0001cb1c ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0001cb20 BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1cb74 else S.pc = 0x1cb24 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cb18] = 3

EsoDoom.AotBlocks[0x1cb24] = function(S)
        -- 0x0001cb24 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1cb40 else S.pc = 0x1cb28 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cb24] = 1

EsoDoom.AotBlocks[0x1cb28] = function(S)
        -- 0x0001cb28 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R11), 0xFFFFFFFF)
        -- 0x0001cb2c LUI
        S.R15 = 0x80000000
        -- 0x0001cb30 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001cb34 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x0001cb38 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0001cb3c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cb28] = 6

EsoDoom.AotBlocks[0x1cb40] = function(S)
        -- 0x0001cb40 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x0001cb44 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0001cb48 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0001cb4c SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x0001cb50 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001cb54 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0001cb58 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x0001cb5c SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x0001cb60 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001cb64 JAL
        S.R1 = 0x1cb68
        S.pc = 0x61350
        return
end
EsoDoom.AotBlockInsnCounts[0x1cb40] = 10

EsoDoom.AotBlocks[0x1cb68] = function(S)
        -- 0x0001cb68 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001cb6c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001cb70 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cb68] = 3

EsoDoom.AotBlocks[0x1cb74] = function(S)
        -- 0x0001cb74 SUB
        S.R14 = BitAnd((S.R0 - S.R11), 0xFFFFFFFF)
        -- 0x0001cb78 JAL
        S.pc = 0x1cb24
        return
end
EsoDoom.AotBlockInsnCounts[0x1cb74] = 2

EsoDoom.AotBlocks[0x1cb7c] = function(S)
        -- 0x0001cb7c SUB
        S.R15 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x0001cb80 JAL
        S.pc = 0x1cb18
        return
end
EsoDoom.AotBlockInsnCounts[0x1cb7c] = 2

EsoDoom.AotBlocks[0x1cb84] = function(S)
        -- 0x0001cb84 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cb84] = 1

EsoDoom.AotBlocks[0x1cb88] = function(S)
        -- 0x0001cb88 LUI
        S.R15 = 0x490000
        -- 0x0001cb8c ADDI
        S.R15 = BitAnd((S.R15 + (-1584)), 0xFFFFFFFF)
        -- 0x0001cb90 LHU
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
        -- 0x0001cb94 SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001cb98 SH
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
        -- 0x0001cb9c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cb88] = 6

EsoDoom.AotBlocks[0x1cba0] = function(S)
        -- 0x0001cba0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cba0] = 1

EsoDoom.AotBlocks[0x1cba4] = function(S)
        -- 0x0001cba4 LUI
        S.R15 = 0x490000
        -- 0x0001cba8 ADDI
        S.R15 = BitAnd((S.R15 + (-1392)), 0xFFFFFFFF)
        -- 0x0001cbac LHU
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
        -- 0x0001cbb0 SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001cbb4 SH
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
        -- 0x0001cbb8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cba4] = 6

EsoDoom.AotBlocks[0x1cbbc] = function(S)
        -- 0x0001cbbc LW
        S.R13 = S.mem[(S.R3 + (-1400))] or 0
        -- 0x0001cbc0 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001cbc4 SUB
        S.R11 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0001cbc8 SW
        S.mem[(S.R3 + (-1400))] = S.R11
        -- 0x0001cbcc LW
        S.R15 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0001cbd0 BEQ
        if S.R13 == S.R14 then S.pc = 0x1cc04 else S.pc = 0x1cbd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cbbc] = 6

EsoDoom.AotBlocks[0x1cbd4] = function(S)
        -- 0x0001cbd4 LUI
        S.R13 = 0x69000
        -- 0x0001cbd8 ADDI
        S.R13 = BitAnd((S.R13 + (-968)), 0xFFFFFFFF)
        -- 0x0001cbdc SLLI
        S.R14 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0001cbe0 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0001cbe4 LUI
        S.R15 = 0x498000
        -- 0x0001cbe8 SLLI
        S.R14 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x0001cbec ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x0001cbf0 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001cbf4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001cbf8 SW
        S.mem[(S.R15 + (224))] = S.R13
        -- 0x0001cbfc SW
        S.mem[(S.R3 + (-672))] = S.R12
        -- 0x0001cc00 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cbd4] = 12

EsoDoom.AotBlocks[0x1cbdc] = function(S)
        -- 0x0001cbdc SLLI
        S.R14 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0001cbe0 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0001cbe4 LUI
        S.R15 = 0x498000
        -- 0x0001cbe8 SLLI
        S.R14 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x0001cbec ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x0001cbf0 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001cbf4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001cbf8 SW
        S.mem[(S.R15 + (224))] = S.R13
        -- 0x0001cbfc SW
        S.mem[(S.R3 + (-672))] = S.R12
        -- 0x0001cc00 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cbdc] = 10

EsoDoom.AotBlocks[0x1cc04] = function(S)
        -- 0x0001cc04 LUI
        S.R13 = 0x69000
        -- 0x0001cc08 ADDI
        S.R13 = BitAnd((S.R13 + (-984)), 0xFFFFFFFF)
        -- 0x0001cc0c JAL
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x1cc04] = 3

EsoDoom.AotBlocks[0x1cc10] = function(S)
        -- 0x0001cc10 LUI
        S.R15 = 0x490000
        -- 0x0001cc14 ADDI
        S.R15 = BitAnd((S.R15 + (-1436)), 0xFFFFFFFF)
        -- 0x0001cc18 LHU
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
        -- 0x0001cc1c SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001cc20 SH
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
        -- 0x0001cc24 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cc10] = 6

EsoDoom.AotBlocks[0x1cc28] = function(S)
        -- 0x0001cc28 LUI
        S.R15 = 0x490000
        -- 0x0001cc2c ADDI
        S.R15 = BitAnd((S.R15 + (-980)), 0xFFFFFFFF)
        -- 0x0001cc30 LHU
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
        -- 0x0001cc34 SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001cc38 SH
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
        -- 0x0001cc3c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cc28] = 6

EsoDoom.AotBlocks[0x1cc40] = function(S)
        -- 0x0001cc40 LUI
        S.R10 = 0x69000
        -- 0x0001cc44 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001cc48 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001cc4c ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001cc50 ADDI
        S.R10 = BitAnd((S.R10 + (-956)), 0xFFFFFFFF)
        -- 0x0001cc54 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001cc58 SW
        S.mem[(S.R3 + (-532))] = S.R14
        -- 0x0001cc5c JAL
        S.R1 = 0x1cc60
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x1cc40] = 8

EsoDoom.AotBlocks[0x1cc60] = function(S)
        -- 0x0001cc60 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001cc64 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001cc68 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001cc6c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001cc70 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001cc74 JAL
        S.pc = 0x43edc
        return
end
EsoDoom.AotBlockInsnCounts[0x1cc60] = 6

EsoDoom.AotBlocks[0x1cc78] = function(S)
        -- 0x0001cc78 LUI
        S.R10 = 0x69000
        -- 0x0001cc7c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001cc80 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001cc84 ADDI
        S.R10 = BitAnd((S.R10 + (-948)), 0xFFFFFFFF)
        -- 0x0001cc88 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001cc8c JAL
        S.R1 = 0x1cc90
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x1cc78] = 6

EsoDoom.AotBlocks[0x1cc90] = function(S)
        -- 0x0001cc90 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001cc94 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001cc98 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001cc9c ADDI
        S.R10 = BitAnd((S.R0 + (94)), 0xFFFFFFFF)
        -- 0x0001cca0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001cca4 JAL
        S.pc = 0x43edc
        return
end
EsoDoom.AotBlockInsnCounts[0x1cc90] = 6

EsoDoom.AotBlocks[0x1cca8] = function(S)
        -- 0x0001cca8 LUI
        S.R10 = 0x69000
        -- 0x0001ccac ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001ccb0 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001ccb4 ADDI
        S.R10 = BitAnd((S.R10 + (-940)), 0xFFFFFFFF)
        -- 0x0001ccb8 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001ccbc JAL
        S.R1 = 0x1ccc0
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x1cca8] = 6

EsoDoom.AotBlocks[0x1ccc0] = function(S)
        -- 0x0001ccc0 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001ccc4 ADDI
        S.R11 = BitAnd((S.R0 + (14)), 0xFFFFFFFF)
        -- 0x0001ccc8 ADDI
        S.R10 = BitAnd((S.R0 + (96)), 0xFFFFFFFF)
        -- 0x0001cccc JAL
        S.R1 = 0x1ccd0
        S.pc = 0x43edc
        return
end
EsoDoom.AotBlockInsnCounts[0x1ccc0] = 4

EsoDoom.AotBlocks[0x1ccd0] = function(S)
        -- 0x0001ccd0 LUI
        S.R10 = 0x69000
        -- 0x0001ccd4 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001ccd8 ADDI
        S.R10 = BitAnd((S.R10 + (-932)), 0xFFFFFFFF)
        -- 0x0001ccdc JAL
        S.R1 = 0x1cce0
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x1ccd0] = 4

EsoDoom.AotBlocks[0x1cce0] = function(S)
        -- 0x0001cce0 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001cce4 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001cce8 ADDI
        S.R11 = BitAnd((S.R0 + (38)), 0xFFFFFFFF)
        -- 0x0001ccec ADDI
        S.R10 = BitAnd((S.R0 + (54)), 0xFFFFFFFF)
        -- 0x0001ccf0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001ccf4 JAL
        S.pc = 0x43edc
        return
end
EsoDoom.AotBlockInsnCounts[0x1cce0] = 6

EsoDoom.AotBlocks[0x1ccf8] = function(S)
        -- 0x0001ccf8 LUI
        S.R10 = 0x69000
        -- 0x0001ccfc ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001cd00 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001cd04 ADDI
        S.R10 = BitAnd((S.R10 + (-924)), 0xFFFFFFFF)
        -- 0x0001cd08 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001cd0c JAL
        S.R1 = 0x1cd10
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x1ccf8] = 6

EsoDoom.AotBlocks[0x1cd10] = function(S)
        -- 0x0001cd10 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001cd14 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001cd18 ADDI
        S.R11 = BitAnd((S.R0 + (38)), 0xFFFFFFFF)
        -- 0x0001cd1c ADDI
        S.R10 = BitAnd((S.R0 + (54)), 0xFFFFFFFF)
        -- 0x0001cd20 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001cd24 JAL
        S.pc = 0x43edc
        return
end
EsoDoom.AotBlockInsnCounts[0x1cd10] = 6

EsoDoom.AotBlocks[0x1cd28] = function(S)
        -- 0x0001cd28 ADDI
        S.R2 = BitAnd((S.R2 + (-272)), 0xFFFFFFFF)
        -- 0x0001cd2c SW
        S.mem[(S.R2 + (268))] = S.R1
        -- 0x0001cd30 JAL
        S.R1 = 0x1cd34
        S.pc = 0x2daa8
        return
end
EsoDoom.AotBlockInsnCounts[0x1cd28] = 3

EsoDoom.AotBlocks[0x1cd34] = function(S)
        -- 0x0001cd34 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001cd38 ADDI
        S.R12 = BitAnd((S.R0 + (256)), 0xFFFFFFFF)
        -- 0x0001cd3c ADDI
        S.R10 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x0001cd40 JAL
        S.R1 = 0x1cd44
        S.pc = 0x1f2a4
        return
end
EsoDoom.AotBlockInsnCounts[0x1cd34] = 4

EsoDoom.AotBlocks[0x1cd44] = function(S)
        -- 0x0001cd44 ADDI
        S.R10 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x0001cd48 JAL
        S.R1 = 0x1cd4c
        S.pc = 0x186ac
        return
end
EsoDoom.AotBlockInsnCounts[0x1cd44] = 2

EsoDoom.AotBlocks[0x1cd4c] = function(S)
        -- 0x0001cd4c LW
        S.R1 = S.mem[(S.R2 + (268))] or 0
        -- 0x0001cd50 SW
        S.mem[(S.R3 + (-536))] = S.R0
        -- 0x0001cd54 ADDI
        S.R2 = BitAnd((S.R2 + (272)), 0xFFFFFFFF)
        -- 0x0001cd58 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cd4c] = 4

EsoDoom.AotBlocks[0x1cd58] = function(S)
        -- 0x0001cd58 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cd58] = 1

EsoDoom.AotBlocks[0x1cd5c] = function(S)
        -- 0x0001cd5c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001cd60 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0001cd64 SLLI
        S.R8 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x0001cd68 ADD
        S.R8 = BitAnd((S.R8 + S.R10), 0xFFFFFFFF)
        -- 0x0001cd6c LUI
        S.R15 = 0x499000
        -- 0x0001cd70 ADDI
        S.R15 = BitAnd((S.R15 + (-1196)), 0xFFFFFFFF)
        -- 0x0001cd74 SLLI
        S.R8 = BitAnd((S.R8 * 8), 0xFFFFFFFF)
        -- 0x0001cd78 ADD
        S.R8 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x0001cd7c LUI
        S.R15 = 0x499000
        -- 0x0001cd80 SW
        S.mem[(S.R3 + (-524))] = S.R10
        -- 0x0001cd84 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001cd88 ADDI
        S.R10 = BitAnd((S.R15 + (-956)), 0xFFFFFFFF)
        -- 0x0001cd8c ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001cd90 ADDI
        S.R12 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x0001cd94 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001cd98 SW
        S.mem[(S.R3 + (-520))] = S.R14
        -- 0x0001cd9c JAL
        S.R1 = 0x1cda0
        S.pc = 0x1f2a4
        return
end
EsoDoom.AotBlockInsnCounts[0x1cd5c] = 17

EsoDoom.AotBlocks[0x1cda0] = function(S)
        -- 0x0001cda0 LUI
        S.R11 = 0x69000
        -- 0x0001cda4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001cda8 ADDI
        S.R11 = BitAnd((S.R11 + (-912)), 0xFFFFFFFF)
        -- 0x0001cdac JAL
        S.R1 = 0x1cdb0
        S.pc = 0x54a88
        return
end
EsoDoom.AotBlockInsnCounts[0x1cda0] = 4

EsoDoom.AotBlocks[0x1cdb0] = function(S)
        -- 0x0001cdb0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x1cdb8 else S.pc = 0x1cdb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cdb0] = 1

EsoDoom.AotBlocks[0x1cdb4] = function(S)
        -- 0x0001cdb4 SB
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
        -- 0x0001cdb8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001cdbc JAL
        S.R1 = 0x1cdc0
        S.pc = 0x549fc
        return
end
EsoDoom.AotBlockInsnCounts[0x1cdb4] = 3

EsoDoom.AotBlocks[0x1cdb8] = function(S)
        -- 0x0001cdb8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001cdbc JAL
        S.R1 = 0x1cdc0
        S.pc = 0x549fc
        return
end
EsoDoom.AotBlockInsnCounts[0x1cdb8] = 2

EsoDoom.AotBlocks[0x1cdc0] = function(S)
        -- 0x0001cdc0 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001cdc4 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001cdc8 SW
        S.mem[(S.R3 + (-528))] = S.R10
        -- 0x0001cdcc ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001cdd0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cdc0] = 5

EsoDoom.AotBlocks[0x1cdd4] = function(S)
        -- 0x0001cdd4 LW
        S.R15 = S.mem[(S.R3 + (-1156))] or 0
        -- 0x0001cdd8 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001cddc SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001cde0 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0001cde4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffb)
        -- 0x0001cde8 BEQ
        if S.R15 == S.R0 then S.pc = 0x1ce74 else S.pc = 0x1cdec end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cdd4] = 6

EsoDoom.AotBlocks[0x1cdec] = function(S)
        -- 0x0001cdec LUI
        S.R15 = 0x484000
        -- 0x0001cdf0 ADDI
        S.R14 = BitAnd((S.R15 + (524)), 0xFFFFFFFF)
        -- 0x0001cdf4 LW
        S.R15 = S.mem[(S.R3 + (-1104))] or 0
        -- 0x0001cdf8 LUI
        S.R13 = 0x80000000
        -- 0x0001cdfc ADDI
        S.R13 = BitAnd((S.R13 + (7)), 0xFFFFFFFF)
        -- 0x0001ce00 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R13)
        -- 0x0001ce04 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1ce14 else S.pc = 0x1ce08 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cdec] = 7

EsoDoom.AotBlocks[0x1cdf4] = function(S)
        -- 0x0001cdf4 LW
        S.R15 = S.mem[(S.R3 + (-1104))] or 0
        -- 0x0001cdf8 LUI
        S.R13 = 0x80000000
        -- 0x0001cdfc ADDI
        S.R13 = BitAnd((S.R13 + (7)), 0xFFFFFFFF)
        -- 0x0001ce00 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R13)
        -- 0x0001ce04 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1ce14 else S.pc = 0x1ce08 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cdf4] = 5

EsoDoom.AotBlocks[0x1ce08] = function(S)
        -- 0x0001ce08 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001ce0c ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0xfffffff8), 0xFFFFFFFF)
        -- 0x0001ce10 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001ce14 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001ce18 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0001ce1c LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001ce20 LUI
        S.R8 = 0x499000
        -- 0x0001ce24 LUI
        S.R12 = 0x69000
        -- 0x0001ce28 ADDI
        S.R12 = BitAnd((S.R12 + (-900)), 0xFFFFFFFF)
        -- 0x0001ce2c ADDI
        S.R10 = BitAnd((S.R8 + (-1356)), 0xFFFFFFFF)
        -- 0x0001ce30 ADDI
        S.R11 = BitAnd((S.R0 + (160)), 0xFFFFFFFF)
        -- 0x0001ce34 JAL
        S.R1 = 0x1ce38
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x1ce08] = 12

EsoDoom.AotBlocks[0x1ce14] = function(S)
        -- 0x0001ce14 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001ce18 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0001ce1c LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001ce20 LUI
        S.R8 = 0x499000
        -- 0x0001ce24 LUI
        S.R12 = 0x69000
        -- 0x0001ce28 ADDI
        S.R12 = BitAnd((S.R12 + (-900)), 0xFFFFFFFF)
        -- 0x0001ce2c ADDI
        S.R10 = BitAnd((S.R8 + (-1356)), 0xFFFFFFFF)
        -- 0x0001ce30 ADDI
        S.R11 = BitAnd((S.R0 + (160)), 0xFFFFFFFF)
        -- 0x0001ce34 JAL
        S.R1 = 0x1ce38
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x1ce14] = 9

EsoDoom.AotBlocks[0x1ce38] = function(S)
        -- 0x0001ce38 LW
        S.R17 = S.mem[(S.R3 + (-536))] or 0
        -- 0x0001ce3c ADDI
        S.R8 = BitAnd((S.R8 + (-1356)), 0xFFFFFFFF)
        -- 0x0001ce40 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001ce44 SW
        S.mem[(S.R3 + (-504))] = S.R8
        -- 0x0001ce48 LUI
        S.R15 = 0x1d000
        -- 0x0001ce4c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001ce50 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001ce54 ADDI
        S.R15 = BitAnd((S.R15 + (1504)), 0xFFFFFFFF)
        -- 0x0001ce58 SW
        S.mem[(S.R3 + (-508))] = S.R17
        -- 0x0001ce5c SW
        S.mem[(S.R3 + (-536))] = S.R14
        -- 0x0001ce60 SW
        S.mem[(S.R3 + (-500))] = S.R14
        -- 0x0001ce64 SW
        S.mem[(S.R3 + (-512))] = S.R14
        -- 0x0001ce68 SW
        S.mem[(S.R3 + (-516))] = S.R15
        -- 0x0001ce6c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001ce70 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ce38] = 15

EsoDoom.AotBlocks[0x1ce74] = function(S)
        -- 0x0001ce74 LUI
        S.R15 = 0x484000
        -- 0x0001ce78 ADDI
        S.R14 = BitAnd((S.R15 + (556)), 0xFFFFFFFF)
        -- 0x0001ce7c JAL
        S.pc = 0x1cdf4
        return
end
EsoDoom.AotBlockInsnCounts[0x1ce74] = 3

EsoDoom.AotBlocks[0x1ce80] = function(S)
        -- 0x0001ce80 LW
        S.R15 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x0001ce84 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001ce88 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001ce8c SW
        S.mem[(S.R3 + (-532))] = S.R13
        -- 0x0001ce90 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001ce94 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0001ce98 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x0001ce9c ADDI
        S.R14 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001cea0 BLTU
        if S.R14 < S.R15 then S.pc = 0x1cf20 else S.pc = 0x1cea4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ce80] = 9

EsoDoom.AotBlocks[0x1cea4] = function(S)
        -- 0x0001cea4 ADDI
        S.R14 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0001cea8 BLTU
        if S.R14 < S.R15 then S.pc = 0x1ced4 else S.pc = 0x1ceac end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cea4] = 2

EsoDoom.AotBlocks[0x1ceac] = function(S)
        -- 0x0001ceac BEQ
        if S.R15 == S.R14 then S.pc = 0x1cf28 else S.pc = 0x1ceb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ceac] = 1

EsoDoom.AotBlocks[0x1ceb0] = function(S)
        -- 0x0001ceb0 BEQ
        if S.R15 == S.R0 then S.pc = 0x1cf3c else S.pc = 0x1ceb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ceb0] = 1

EsoDoom.AotBlocks[0x1ceb4] = function(S)
        -- 0x0001ceb4 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x0001ceb8 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001cebc BEQ
        if S.R14 == S.R15 then S.pc = 0x1cf5c else S.pc = 0x1cec0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ceb4] = 3

EsoDoom.AotBlocks[0x1cec0] = function(S)
        -- 0x0001cec0 LUI
        S.R10 = 0x64000
        -- 0x0001cec4 ADDI
        S.R10 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x0001cec8 ADDI
        S.R8 = BitAnd((S.R0 + (185)), 0xFFFFFFFF)
        -- 0x0001cecc ADDI
        S.R9 = BitAnd((S.R0 + (280)), 0xFFFFFFFF)
        -- 0x0001ced0 JAL
        S.pc = 0x1cee4
        return
end
EsoDoom.AotBlockInsnCounts[0x1cec0] = 5

EsoDoom.AotBlocks[0x1ced4] = function(S)
        -- 0x0001ced4 LUI
        S.R10 = 0x69000
        -- 0x0001ced8 ADDI
        S.R10 = BitAnd((S.R10 + (-868)), 0xFFFFFFFF)
        -- 0x0001cedc ADDI
        S.R8 = BitAnd((S.R0 + (175)), 0xFFFFFFFF)
        -- 0x0001cee0 ADDI
        S.R9 = BitAnd((S.R0 + (330)), 0xFFFFFFFF)
        -- 0x0001cee4 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001cee8 JAL
        S.R1 = 0x1ceec
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x1ced4] = 6

EsoDoom.AotBlocks[0x1cee4] = function(S)
        -- 0x0001cee4 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001cee8 JAL
        S.R1 = 0x1ceec
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x1cee4] = 2

EsoDoom.AotBlocks[0x1ceec] = function(S)
        -- 0x0001ceec ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001cef0 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001cef4 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001cef8 JAL
        S.R1 = 0x1cefc
        S.pc = 0x43edc
        return
end
EsoDoom.AotBlockInsnCounts[0x1ceec] = 4

EsoDoom.AotBlocks[0x1cefc] = function(S)
        -- 0x0001cefc LUI
        S.R15 = 0x490000
        -- 0x0001cf00 ADDI
        S.R15 = BitAnd((S.R15 + (-1436)), 0xFFFFFFFF)
        -- 0x0001cf04 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001cf08 SH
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
        -- 0x0001cf0c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001cf10 SH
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
        -- 0x0001cf14 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001cf18 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001cf1c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cefc] = 9

EsoDoom.AotBlocks[0x1cf04] = function(S)
        -- 0x0001cf04 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001cf08 SH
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
        -- 0x0001cf0c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001cf10 SH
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
        -- 0x0001cf14 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001cf18 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001cf1c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cf04] = 7

EsoDoom.AotBlocks[0x1cf20] = function(S)
        -- 0x0001cf20 ADDI
        S.R14 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0001cf24 BNE
        if S.R15 ~= S.R14 then S.pc = 0x1cf3c else S.pc = 0x1cf28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cf20] = 2

EsoDoom.AotBlocks[0x1cf28] = function(S)
        -- 0x0001cf28 LUI
        S.R10 = 0x69000
        -- 0x0001cf2c ADDI
        S.R10 = BitAnd((S.R10 + (-956)), 0xFFFFFFFF)
        -- 0x0001cf30 ADDI
        S.R8 = BitAnd((S.R0 + (175)), 0xFFFFFFFF)
        -- 0x0001cf34 ADDI
        S.R9 = BitAnd((S.R0 + (330)), 0xFFFFFFFF)
        -- 0x0001cf38 JAL
        S.pc = 0x1cee4
        return
end
EsoDoom.AotBlockInsnCounts[0x1cf28] = 5

EsoDoom.AotBlocks[0x1cf3c] = function(S)
        -- 0x0001cf3c LUI
        S.R10 = 0x69000
        -- 0x0001cf40 ADDI
        S.R10 = BitAnd((S.R10 + (-860)), 0xFFFFFFFF)
        -- 0x0001cf44 JAL
        S.R1 = 0x1cf48
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x1cf3c] = 3

EsoDoom.AotBlocks[0x1cf48] = function(S)
        -- 0x0001cf48 LUI
        S.R10 = 0x64000
        -- 0x0001cf4c ADDI
        S.R10 = BitAnd((S.R10 + (-12)), 0xFFFFFFFF)
        -- 0x0001cf50 ADDI
        S.R8 = BitAnd((S.R0 + (175)), 0xFFFFFFFF)
        -- 0x0001cf54 ADDI
        S.R9 = BitAnd((S.R0 + (330)), 0xFFFFFFFF)
        -- 0x0001cf58 JAL
        S.pc = 0x1cee4
        return
end
EsoDoom.AotBlockInsnCounts[0x1cf48] = 5

EsoDoom.AotBlocks[0x1cf5c] = function(S)
        -- 0x0001cf5c LUI
        S.R10 = 0x69000
        -- 0x0001cf60 ADDI
        S.R10 = BitAnd((S.R10 + (-868)), 0xFFFFFFFF)
        -- 0x0001cf64 ADDI
        S.R8 = BitAnd((S.R0 + (165)), 0xFFFFFFFF)
        -- 0x0001cf68 ADDI
        S.R9 = BitAnd((S.R0 + (330)), 0xFFFFFFFF)
        -- 0x0001cf6c JAL
        S.pc = 0x1cee4
        return
end
EsoDoom.AotBlockInsnCounts[0x1cf5c] = 5

EsoDoom.AotBlocks[0x1cf70] = function(S)
        -- 0x0001cf70 LW
        S.R15 = S.mem[(S.R3 + (-1404))] or 0
        -- 0x0001cf74 BEQ
        if S.R10 == S.R0 then S.pc = 0x1cfb4 else S.pc = 0x1cf78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cf70] = 2

EsoDoom.AotBlocks[0x1cf78] = function(S)
        -- 0x0001cf78 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001cf7c BEQ
        if S.R10 == S.R13 then S.pc = 0x1cf8c else S.pc = 0x1cf80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cf78] = 2

EsoDoom.AotBlocks[0x1cf80] = function(S)
        -- 0x0001cf80 LW
        S.R11 = S.mem[(S.R3 + (-488))] or 0
        -- 0x0001cf84 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001cf88 JAL
        S.pc = 0x3c648
        return
end
EsoDoom.AotBlockInsnCounts[0x1cf80] = 3

EsoDoom.AotBlocks[0x1cf8c] = function(S)
        -- 0x0001cf8c LW
        S.R13 = S.mem[(S.R3 + (-492))] or 0
        -- 0x0001cf90 ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0001cf94 BLT
        do local a = S.R11; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1cf80 else S.pc = 0x1cf98 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cf8c] = 3

EsoDoom.AotBlocks[0x1cf98] = function(S)
        -- 0x0001cf98 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001cf9c SW
        S.mem[(S.R3 + (-1404))] = S.R15
        -- 0x0001cfa0 LW
        S.R11 = S.mem[(S.R3 + (-488))] or 0
        -- 0x0001cfa4 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0001cfa8 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001cfac SW
        S.mem[(S.R3 + (-492))] = S.R13
        -- 0x0001cfb0 JAL
        S.pc = 0x3c648
        return
end
EsoDoom.AotBlockInsnCounts[0x1cf98] = 7

EsoDoom.AotBlocks[0x1cfb4] = function(S)
        -- 0x0001cfb4 LW
        S.R13 = S.mem[(S.R3 + (-492))] or 0
        -- 0x0001cfb8 BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1cf80 else S.pc = 0x1cfbc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cfb4] = 2

EsoDoom.AotBlocks[0x1cfbc] = function(S)
        -- 0x0001cfbc ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001cfc0 SW
        S.mem[(S.R3 + (-1404))] = S.R15
        -- 0x0001cfc4 LW
        S.R11 = S.mem[(S.R3 + (-488))] or 0
        -- 0x0001cfc8 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0001cfcc ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001cfd0 SW
        S.mem[(S.R3 + (-492))] = S.R13
        -- 0x0001cfd4 JAL
        S.pc = 0x3c648
        return
end
EsoDoom.AotBlockInsnCounts[0x1cfbc] = 7

EsoDoom.AotBlocks[0x1cfd8] = function(S)
        -- 0x0001cfd8 BEQ
        if S.R10 == S.R0 then S.pc = 0x1d000 else S.pc = 0x1cfdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cfd8] = 1

EsoDoom.AotBlocks[0x1cfdc] = function(S)
        -- 0x0001cfdc ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001cfe0 BEQ
        if S.R10 == S.R15 then S.pc = 0x1cfe8 else S.pc = 0x1cfe4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cfdc] = 2

EsoDoom.AotBlocks[0x1cfe4] = function(S)
        -- 0x0001cfe4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cfe4] = 1

EsoDoom.AotBlocks[0x1cfe8] = function(S)
        -- 0x0001cfe8 LW
        S.R15 = S.mem[(S.R3 + (-1396))] or 0
        -- 0x0001cfec ADDI
        S.R13 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001cff0 BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1cffc else S.pc = 0x1cff4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cfe8] = 3

EsoDoom.AotBlocks[0x1cff4] = function(S)
        -- 0x0001cff4 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001cff8 SW
        S.mem[(S.R3 + (-1396))] = S.R15
        -- 0x0001cffc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cff4] = 3

EsoDoom.AotBlocks[0x1cffc] = function(S)
        -- 0x0001cffc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1cffc] = 1

EsoDoom.AotBlocks[0x1d000] = function(S)
        -- 0x0001d000 LW
        S.R15 = S.mem[(S.R3 + (-1396))] or 0
        -- 0x0001d004 BEQ
        if S.R15 == S.R0 then S.pc = 0x1cffc else S.pc = 0x1d008 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d000] = 2

EsoDoom.AotBlocks[0x1d008] = function(S)
        -- 0x0001d008 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001d00c SW
        S.mem[(S.R3 + (-1396))] = S.R15
        -- 0x0001d010 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d008] = 3

EsoDoom.AotBlocks[0x1d014] = function(S)
        -- 0x0001d014 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001d018 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0001d01c LW
        S.R15 = S.mem[(S.R3 + (-488))] or 0
        -- 0x0001d020 LW
        S.R10 = S.mem[(S.R3 + (-1404))] or 0
        -- 0x0001d024 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001d028 SUB
        S.R11 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x0001d02c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001d030 SW
        S.mem[(S.R3 + (-488))] = S.R11
        -- 0x0001d034 JAL
        S.R1 = 0x1d038
        S.pc = 0x3c648
        return
end
EsoDoom.AotBlockInsnCounts[0x1d014] = 9

EsoDoom.AotBlocks[0x1d038] = function(S)
        -- 0x0001d038 LW
        S.R14 = S.mem[(S.R3 + (-488))] or 0
        -- 0x0001d03c LW
        S.R15 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0001d040 BEQ
        if S.R14 == S.R0 then S.pc = 0x1d078 else S.pc = 0x1d044 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d038] = 3

EsoDoom.AotBlocks[0x1d044] = function(S)
        -- 0x0001d044 LUI
        S.R13 = 0x69000
        -- 0x0001d048 ADDI
        S.R13 = BitAnd((S.R13 + (-824)), 0xFFFFFFFF)
        -- 0x0001d04c SLLI
        S.R14 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0001d050 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0001d054 LUI
        S.R15 = 0x498000
        -- 0x0001d058 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001d05c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001d060 SLLI
        S.R14 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x0001d064 ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x0001d068 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001d06c SW
        S.mem[(S.R15 + (224))] = S.R13
        -- 0x0001d070 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001d074 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d044] = 13

EsoDoom.AotBlocks[0x1d04c] = function(S)
        -- 0x0001d04c SLLI
        S.R14 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0001d050 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0001d054 LUI
        S.R15 = 0x498000
        -- 0x0001d058 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001d05c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001d060 SLLI
        S.R14 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x0001d064 ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x0001d068 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001d06c SW
        S.mem[(S.R15 + (224))] = S.R13
        -- 0x0001d070 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001d074 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d04c] = 11

EsoDoom.AotBlocks[0x1d078] = function(S)
        -- 0x0001d078 LUI
        S.R13 = 0x69000
        -- 0x0001d07c ADDI
        S.R13 = BitAnd((S.R13 + (-836)), 0xFFFFFFFF)
        -- 0x0001d080 JAL
        S.pc = 0x1d04c
        return
end
EsoDoom.AotBlockInsnCounts[0x1d078] = 3

EsoDoom.AotBlocks[0x1d084] = function(S)
        -- 0x0001d084 LW
        S.R15 = S.mem[(S.R3 + (-748))] or 0
        -- 0x0001d088 BEQ
        if S.R15 == S.R0 then S.pc = 0x1d0c4 else S.pc = 0x1d08c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d084] = 2

EsoDoom.AotBlocks[0x1d08c] = function(S)
        -- 0x0001d08c LW
        S.R14 = S.mem[(S.R3 + (-772))] or 0
        -- 0x0001d090 LW
        S.R11 = S.mem[(S.R3 + (-536))] or 0
        -- 0x0001d094 BNE
        if S.R14 ~= S.R0 then S.pc = 0x1d0c8 else S.pc = 0x1d098 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d08c] = 3

EsoDoom.AotBlocks[0x1d098] = function(S)
        -- 0x0001d098 LUI
        S.R12 = 0x69000
        -- 0x0001d09c LUI
        S.R13 = 0x1d000
        -- 0x0001d0a0 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001d0a4 ADDI
        S.R12 = BitAnd((S.R12 + (-772)), 0xFFFFFFFF)
        -- 0x0001d0a8 ADDI
        S.R13 = BitAnd((S.R13 + (496)), 0xFFFFFFFF)
        -- 0x0001d0ac SW
        S.mem[(S.R3 + (-504))] = S.R12
        -- 0x0001d0b0 SW
        S.mem[(S.R3 + (-516))] = S.R13
        -- 0x0001d0b4 SW
        S.mem[(S.R3 + (-508))] = S.R11
        -- 0x0001d0b8 SW
        S.mem[(S.R3 + (-500))] = S.R14
        -- 0x0001d0bc SW
        S.mem[(S.R3 + (-536))] = S.R14
        -- 0x0001d0c0 SW
        S.mem[(S.R3 + (-512))] = S.R14
        -- 0x0001d0c4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d098] = 12

EsoDoom.AotBlocks[0x1d0c4] = function(S)
        -- 0x0001d0c4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d0c4] = 1

EsoDoom.AotBlocks[0x1d0c8] = function(S)
        -- 0x0001d0c8 LUI
        S.R14 = 0x69000
        -- 0x0001d0cc ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001d0d0 ADDI
        S.R14 = BitAnd((S.R14 + (-812)), 0xFFFFFFFF)
        -- 0x0001d0d4 SW
        S.mem[(S.R3 + (-504))] = S.R14
        -- 0x0001d0d8 SW
        S.mem[(S.R3 + (-508))] = S.R11
        -- 0x0001d0dc SW
        S.mem[(S.R3 + (-500))] = S.R13
        -- 0x0001d0e0 SW
        S.mem[(S.R3 + (-536))] = S.R13
        -- 0x0001d0e4 SW
        S.mem[(S.R3 + (-516))] = S.R0
        -- 0x0001d0e8 SW
        S.mem[(S.R3 + (-512))] = S.R0
        -- 0x0001d0ec JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d0c8] = 10

EsoDoom.AotBlocks[0x1d0f0] = function(S)
        -- 0x0001d0f0 LW
        S.R15 = S.mem[(S.R3 + (-1616))] or 0
        -- 0x0001d0f4 BEQ
        if S.R15 == S.R10 then S.pc = 0x1d0fc else S.pc = 0x1d0f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d0f0] = 2

EsoDoom.AotBlocks[0x1d0f8] = function(S)
        -- 0x0001d0f8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d0f8] = 1

EsoDoom.AotBlocks[0x1d0fc] = function(S)
        -- 0x0001d0fc LW
        S.R10 = S.mem[(S.R3 + (-496))] or 0
        -- 0x0001d100 LUI
        S.R11 = 0x499000
        -- 0x0001d104 ADDI
        S.R11 = BitAnd((S.R11 + (-1196)), 0xFFFFFFFF)
        -- 0x0001d108 SLLI
        S.R15 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x0001d10c ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0001d110 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0001d114 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0001d118 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0001d11c SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0001d120 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0001d124 JAL
        S.R1 = 0x1d128
        S.pc = 0x186dc
        return
end
EsoDoom.AotBlockInsnCounts[0x1d0fc] = 11

EsoDoom.AotBlocks[0x1d128] = function(S)
        -- 0x0001d128 LW
        S.R13 = S.mem[(S.R3 + (-496))] or 0
        -- 0x0001d12c SW
        S.mem[(S.R3 + (-536))] = S.R0
        -- 0x0001d130 ADDI
        S.R15 = BitAnd((S.R0 + (-2)), 0xFFFFFFFF)
        -- 0x0001d134 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001d138 BEQ
        if S.R13 == S.R15 then S.pc = 0x1d148 else S.pc = 0x1d13c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d128] = 5

EsoDoom.AotBlocks[0x1d13c] = function(S)
        -- 0x0001d13c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001d140 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001d144 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d13c] = 3

EsoDoom.AotBlocks[0x1d148] = function(S)
        -- 0x0001d148 SW
        S.mem[(S.R3 + (-496))] = S.R10
        -- 0x0001d14c JAL
        S.pc = 0x1d13c
        return
end
EsoDoom.AotBlockInsnCounts[0x1d148] = 2

EsoDoom.AotBlocks[0x1d150] = function(S)
        -- 0x0001d150 LW
        S.R15 = S.mem[(S.R3 + (-1616))] or 0
        -- 0x0001d154 BEQ
        if S.R15 == S.R10 then S.pc = 0x1d15c else S.pc = 0x1d158 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d150] = 2

EsoDoom.AotBlocks[0x1d158] = function(S)
        -- 0x0001d158 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d158] = 1

EsoDoom.AotBlocks[0x1d15c] = function(S)
        -- 0x0001d15c LW
        S.R11 = S.mem[(S.R3 + (-552))] or 0
        -- 0x0001d160 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001d164 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001d168 ADDI
        S.R10 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0001d16c ADD
        S.R11 = BitAnd((S.R11 + S.R12), 0xFFFFFFFF)
        -- 0x0001d170 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001d174 JAL
        S.R1 = 0x1d178
        S.pc = 0x188cc
        return
end
EsoDoom.AotBlockInsnCounts[0x1d15c] = 7

EsoDoom.AotBlocks[0x1d178] = function(S)
        -- 0x0001d178 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001d17c SW
        S.mem[(S.R3 + (-536))] = S.R0
        -- 0x0001d180 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001d184 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d178] = 4

EsoDoom.AotBlocks[0x1d188] = function(S)
        -- 0x0001d188 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0001d18c BEQ
        if S.R10 == S.R15 then S.pc = 0x1d1bc else S.pc = 0x1d190 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d188] = 2

EsoDoom.AotBlocks[0x1d190] = function(S)
        -- 0x0001d190 LW
        S.R11 = S.mem[(S.R3 + (-552))] or 0
        -- 0x0001d194 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001d198 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001d19c ADD
        S.R11 = BitAnd((S.R11 + S.R12), 0xFFFFFFFF)
        -- 0x0001d1a0 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001d1a4 JAL
        S.R1 = 0x1d1a8
        S.pc = 0x188cc
        return
end
EsoDoom.AotBlockInsnCounts[0x1d190] = 6

EsoDoom.AotBlocks[0x1d1a8] = function(S)
        -- 0x0001d1a8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001d1ac ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001d1b0 SW
        S.mem[(S.R3 + (-536))] = S.R15
        -- 0x0001d1b4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001d1b8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d1a8] = 5

EsoDoom.AotBlocks[0x1d1bc] = function(S)
        -- 0x0001d1bc LW
        S.R28 = S.mem[(S.R3 + (-536))] or 0
        -- 0x0001d1c0 LUI
        S.R12 = 0x69000
        -- 0x0001d1c4 LUI
        S.R13 = 0x1d000
        -- 0x0001d1c8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001d1cc ADDI
        S.R12 = BitAnd((S.R12 + (-716)), 0xFFFFFFFF)
        -- 0x0001d1d0 ADDI
        S.R13 = BitAnd((S.R13 + (336)), 0xFFFFFFFF)
        -- 0x0001d1d4 SW
        S.mem[(S.R3 + (-508))] = S.R28
        -- 0x0001d1d8 SW
        S.mem[(S.R3 + (-504))] = S.R12
        -- 0x0001d1dc SW
        S.mem[(S.R3 + (-516))] = S.R13
        -- 0x0001d1e0 SW
        S.mem[(S.R3 + (-500))] = S.R15
        -- 0x0001d1e4 SW
        S.mem[(S.R3 + (-512))] = S.R15
        -- 0x0001d1e8 SW
        S.mem[(S.R3 + (-536))] = S.R15
        -- 0x0001d1ec JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d1bc] = 13

EsoDoom.AotBlocks[0x1d1f0] = function(S)
        -- 0x0001d1f0 LW
        S.R15 = S.mem[(S.R3 + (-1616))] or 0
        -- 0x0001d1f4 BEQ
        if S.R15 == S.R10 then S.pc = 0x1d1fc else S.pc = 0x1d1f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d1f0] = 2

EsoDoom.AotBlocks[0x1d1f8] = function(S)
        -- 0x0001d1f8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d1f8] = 1

EsoDoom.AotBlocks[0x1d1fc] = function(S)
        -- 0x0001d1fc LW
        S.R15 = S.mem[(S.R3 + (-548))] or 0
        -- 0x0001d200 LHU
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
        -- 0x0001d204 SW
        S.mem[(S.R3 + (-536))] = S.R0
        -- 0x0001d208 SH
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
        -- 0x0001d20c JAL
        S.pc = 0x13c48
        return
end
EsoDoom.AotBlockInsnCounts[0x1d1fc] = 5

EsoDoom.AotBlocks[0x1d210] = function(S)
        -- 0x0001d210 LW
        S.R15 = S.mem[(S.R3 + (-772))] or 0
        -- 0x0001d214 BEQ
        if S.R15 == S.R0 then S.pc = 0x1d220 else S.pc = 0x1d218 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d210] = 2

EsoDoom.AotBlocks[0x1d218] = function(S)
        -- 0x0001d218 LW
        S.R15 = S.mem[(S.R3 + (-816))] or 0
        -- 0x0001d21c BEQ
        if S.R15 == S.R0 then S.pc = 0x1d268 else S.pc = 0x1d220 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d218] = 2

EsoDoom.AotBlocks[0x1d220] = function(S)
        -- 0x0001d220 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x0001d224 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001d228 BEQ
        if S.R14 == S.R15 then S.pc = 0x1d250 else S.pc = 0x1d22c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d220] = 3

EsoDoom.AotBlocks[0x1d22c] = function(S)
        -- 0x0001d22c LW
        S.R14 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x0001d230 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0001d234 BEQ
        if S.R14 == S.R15 then S.pc = 0x1d250 else S.pc = 0x1d238 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d22c] = 3

EsoDoom.AotBlocks[0x1d238] = function(S)
        -- 0x0001d238 LUI
        S.R15 = 0x490000
        -- 0x0001d23c ADDI
        S.R15 = BitAnd((S.R15 + (-1084)), 0xFFFFFFFF)
        -- 0x0001d240 LHU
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
        -- 0x0001d244 SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001d248 SH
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
        -- 0x0001d24c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d238] = 6

EsoDoom.AotBlocks[0x1d250] = function(S)
        -- 0x0001d250 LUI
        S.R15 = 0x490000
        -- 0x0001d254 ADDI
        S.R15 = BitAnd((S.R15 + (-1208)), 0xFFFFFFFF)
        -- 0x0001d258 LHU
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
        -- 0x0001d25c SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001d260 SH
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
        -- 0x0001d264 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d250] = 6

EsoDoom.AotBlocks[0x1d264] = function(S)
        -- 0x0001d264 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d264] = 1

EsoDoom.AotBlocks[0x1d268] = function(S)
        -- 0x0001d268 LW
        S.R6 = S.mem[(S.R3 + (-536))] or 0
        -- 0x0001d26c LUI
        S.R15 = 0x69000
        -- 0x0001d270 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001d274 ADDI
        S.R15 = BitAnd((S.R15 + (-644)), 0xFFFFFFFF)
        -- 0x0001d278 SW
        S.mem[(S.R3 + (-508))] = S.R6
        -- 0x0001d27c SW
        S.mem[(S.R3 + (-536))] = S.R14
        -- 0x0001d280 SW
        S.mem[(S.R3 + (-500))] = S.R14
        -- 0x0001d284 SW
        S.mem[(S.R3 + (-504))] = S.R15
        -- 0x0001d288 SW
        S.mem[(S.R3 + (-516))] = S.R0
        -- 0x0001d28c SW
        S.mem[(S.R3 + (-512))] = S.R0
        -- 0x0001d290 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d268] = 11

EsoDoom.AotBlocks[0x1d294] = function(S)
        -- 0x0001d294 LW
        S.R11 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x0001d298 BNE
        if S.R11 ~= S.R0 then S.pc = 0x1d2c0 else S.pc = 0x1d29c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d294] = 2

EsoDoom.AotBlocks[0x1d29c] = function(S)
        -- 0x0001d29c BNE
        if S.R10 ~= S.R0 then S.pc = 0x1d318 else S.pc = 0x1d2a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d29c] = 1

EsoDoom.AotBlocks[0x1d2a0] = function(S)
        -- 0x0001d2a0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001d2a4 LUI
        S.R15 = 0x490000
        -- 0x0001d2a8 ADDI
        S.R15 = BitAnd((S.R15 + (-1208)), 0xFFFFFFFF)
        -- 0x0001d2ac LH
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
        -- 0x0001d2b0 SW
        S.mem[(S.R3 + (-552))] = S.R10
        -- 0x0001d2b4 SH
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
        -- 0x0001d2b8 SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001d2bc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d2a0] = 8

EsoDoom.AotBlocks[0x1d2a4] = function(S)
        -- 0x0001d2a4 LUI
        S.R15 = 0x490000
        -- 0x0001d2a8 ADDI
        S.R15 = BitAnd((S.R15 + (-1208)), 0xFFFFFFFF)
        -- 0x0001d2ac LH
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
        -- 0x0001d2b0 SW
        S.mem[(S.R3 + (-552))] = S.R10
        -- 0x0001d2b4 SH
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
        -- 0x0001d2b8 SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001d2bc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d2a4] = 7

EsoDoom.AotBlocks[0x1d2c0] = function(S)
        -- 0x0001d2c0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001d2c4 BNE
        if S.R11 ~= S.R15 then S.pc = 0x1d2a4 else S.pc = 0x1d2c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d2c0] = 2

EsoDoom.AotBlocks[0x1d2c8] = function(S)
        -- 0x0001d2c8 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001d2cc BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1d2a4 else S.pc = 0x1d2d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d2c8] = 2

EsoDoom.AotBlocks[0x1d2d0] = function(S)
        -- 0x0001d2d0 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0001d2d4 LUI
        S.R10 = 0x69000
        -- 0x0001d2d8 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001d2dc LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0001d2e0 ADDI
        S.R12 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x0001d2e4 ADDI
        S.R10 = BitAnd((S.R10 + (-484)), 0xFFFFFFFF)
        -- 0x0001d2e8 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001d2ec JAL
        S.R1 = 0x1d2f0
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x1d2d0] = 8

EsoDoom.AotBlocks[0x1d2f0] = function(S)
        -- 0x0001d2f0 LUI
        S.R15 = 0x490000
        -- 0x0001d2f4 ADDI
        S.R15 = BitAnd((S.R15 + (-1208)), 0xFFFFFFFF)
        -- 0x0001d2f8 LH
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
        -- 0x0001d2fc LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001d300 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001d304 SW
        S.mem[(S.R3 + (-552))] = S.R10
        -- 0x0001d308 SH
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
        -- 0x0001d30c SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001d310 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001d314 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d2f0] = 10

EsoDoom.AotBlocks[0x1d318] = function(S)
        -- 0x0001d318 LUI
        S.R15 = 0x490000
        -- 0x0001d31c ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001d320 ADDI
        S.R15 = BitAnd((S.R15 + (-1436)), 0xFFFFFFFF)
        -- 0x0001d324 LW
        S.R28 = S.mem[(S.R3 + (-536))] or 0
        -- 0x0001d328 LUI
        S.R14 = 0x69000
        -- 0x0001d32c SW
        S.mem[(S.R3 + (-536))] = S.R13
        -- 0x0001d330 LH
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
        -- 0x0001d334 ADDI
        S.R14 = BitAnd((S.R14 + (-576)), 0xFFFFFFFF)
        -- 0x0001d338 SW
        S.mem[(S.R3 + (-500))] = S.R13
        -- 0x0001d33c SW
        S.mem[(S.R3 + (-504))] = S.R14
        -- 0x0001d340 SW
        S.mem[(S.R3 + (-508))] = S.R28
        -- 0x0001d344 SW
        S.mem[(S.R3 + (-516))] = S.R0
        -- 0x0001d348 SW
        S.mem[(S.R3 + (-512))] = S.R0
        -- 0x0001d34c SH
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
        -- 0x0001d350 SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001d354 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d318] = 16

EsoDoom.AotBlocks[0x1d358] = function(S)
        -- 0x0001d358 LW
        S.R14 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x0001d35c ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0001d360 BLTU
        if S.R15 < S.R14 then S.pc = 0x1d388 else S.pc = 0x1d364 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d358] = 3

EsoDoom.AotBlocks[0x1d364] = function(S)
        -- 0x0001d364 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x0001d368 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001d36c BEQ
        if S.R14 == S.R15 then S.pc = 0x1d388 else S.pc = 0x1d370 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d364] = 3

EsoDoom.AotBlocks[0x1d370] = function(S)
        -- 0x0001d370 LUI
        S.R15 = 0x490000
        -- 0x0001d374 ADDI
        S.R15 = BitAnd((S.R15 + (-1480)), 0xFFFFFFFF)
        -- 0x0001d378 LH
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
        -- 0x0001d37c SH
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
        -- 0x0001d380 SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001d384 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d370] = 6

EsoDoom.AotBlocks[0x1d388] = function(S)
        -- 0x0001d388 LUI
        S.R15 = 0x490000
        -- 0x0001d38c ADDI
        S.R15 = BitAnd((S.R15 + (-980)), 0xFFFFFFFF)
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
        -- 0x0001d394 SH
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
        -- 0x0001d398 SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001d39c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d388] = 6

EsoDoom.AotBlocks[0x1d3a0] = function(S)
        -- 0x0001d3a0 LUI
        S.R10 = 0x69000
        -- 0x0001d3a4 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0001d3a8 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001d3ac ADDI
        S.R10 = BitAnd((S.R10 + (-436)), 0xFFFFFFFF)
        -- 0x0001d3b0 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0001d3b4 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0001d3b8 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0001d3bc SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0001d3c0 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0001d3c4 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0001d3c8 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x0001d3cc SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x0001d3d0 SW
        S.mem[(S.R2 + (4))] = S.R25
        -- 0x0001d3d4 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x0001d3d8 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x0001d3dc JAL
        S.R1 = 0x1d3e0
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x1d3a0] = 16

EsoDoom.AotBlocks[0x1d3e0] = function(S)
        -- 0x0001d3e0 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001d3e4 ADDI
        S.R11 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0001d3e8 ADDI
        S.R10 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x0001d3ec JAL
        S.R1 = 0x1d3f0
        S.pc = 0x43edc
        return
end
EsoDoom.AotBlockInsnCounts[0x1d3e0] = 4

EsoDoom.AotBlocks[0x1d3f0] = function(S)
        -- 0x0001d3f0 LW
        S.R14 = S.mem[(S.R3 + (-488))] or 0
        -- 0x0001d3f4 ADDI
        S.R15 = BitAnd((S.R3 + (-1812)), 0xFFFFFFFF)
        -- 0x0001d3f8 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0001d3fc LUI
        S.R20 = 0x490000
        -- 0x0001d400 ADDI
        S.R20 = BitAnd((S.R20 + (-1392)), 0xFFFFFFFF)
        -- 0x0001d404 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001d408 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001d40c LH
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
        -- 0x0001d410 LH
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
        -- 0x0001d414 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001d418 JAL
        S.R1 = 0x1d41c
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x1d3f0] = 11

EsoDoom.AotBlocks[0x1d41c] = function(S)
        -- 0x0001d41c ADDI
        S.R8 = BitAnd((S.R8 + (175)), 0xFFFFFFFF)
        -- 0x0001d420 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001d424 ADDI
        S.R11 = BitAnd((S.R9 + (32)), 0xFFFFFFFF)
        -- 0x0001d428 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001d42c JAL
        S.R1 = 0x1d430
        S.pc = 0x43edc
        return
end
EsoDoom.AotBlockInsnCounts[0x1d41c] = 5

EsoDoom.AotBlocks[0x1d430] = function(S)
        -- 0x0001d430 LW
        S.R14 = S.mem[(S.R3 + (-1400))] or 0
        -- 0x0001d434 ADDI
        S.R15 = BitAnd((S.R3 + (-1820)), 0xFFFFFFFF)
        -- 0x0001d438 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0001d43c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001d440 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001d444 LH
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
        -- 0x0001d448 LH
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
        -- 0x0001d44c ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001d450 JAL
        S.R1 = 0x1d454
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x1d430] = 9

EsoDoom.AotBlocks[0x1d454] = function(S)
        -- 0x0001d454 ADDI
        S.R8 = BitAnd((S.R8 + (120)), 0xFFFFFFFF)
        -- 0x0001d458 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001d45c ADDI
        S.R11 = BitAnd((S.R9 + (16)), 0xFFFFFFFF)
        -- 0x0001d460 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001d464 JAL
        S.R1 = 0x1d468
        S.pc = 0x43edc
        return
end
EsoDoom.AotBlockInsnCounts[0x1d454] = 5

EsoDoom.AotBlocks[0x1d468] = function(S)
        -- 0x0001d468 LH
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
        -- 0x0001d46c LH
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
        -- 0x0001d470 LUI
        S.R24 = 0x69000
        -- 0x0001d474 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001d478 ADDI
        S.R10 = BitAnd((S.R24 + (-424)), 0xFFFFFFFF)
        -- 0x0001d47c LW
        S.R23 = S.mem[(S.R3 + (-1396))] or 0
        -- 0x0001d480 ADDI
        S.R18 = BitAnd((S.R18 + (96)), 0xFFFFFFFF)
        -- 0x0001d484 JAL
        S.R1 = 0x1d488
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x1d468] = 8

EsoDoom.AotBlocks[0x1d488] = function(S)
        -- 0x0001d488 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001d48c ADDI
        S.R25 = BitAnd((S.R19 + (8)), 0xFFFFFFFF)
        -- 0x0001d490 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001d494 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001d498 LUI
        S.R9 = 0x69000
        -- 0x0001d49c JAL
        S.R1 = 0x1d4a0
        S.pc = 0x43edc
        return
end
EsoDoom.AotBlockInsnCounts[0x1d488] = 6

EsoDoom.AotBlocks[0x1d4a0] = function(S)
        -- 0x0001d4a0 ADDI
        S.R19 = BitAnd((S.R19 + (88)), 0xFFFFFFFF)
        -- 0x0001d4a4 ADDI
        S.R8 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0001d4a8 ADDI
        S.R9 = BitAnd((S.R9 + (-412)), 0xFFFFFFFF)
        -- 0x0001d4ac ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001d4b0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001d4b4 JAL
        S.R1 = 0x1d4b8
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x1d4a0] = 6

EsoDoom.AotBlocks[0x1d4ac] = function(S)
        -- 0x0001d4ac ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001d4b0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001d4b4 JAL
        S.R1 = 0x1d4b8
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x1d4ac] = 3

EsoDoom.AotBlocks[0x1d4b8] = function(S)
        -- 0x0001d4b8 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001d4bc ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001d4c0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001d4c4 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0001d4c8 JAL
        S.R1 = 0x1d4cc
        S.pc = 0x43edc
        return
end
EsoDoom.AotBlockInsnCounts[0x1d4b8] = 5

EsoDoom.AotBlocks[0x1d4cc] = function(S)
        -- 0x0001d4cc BNE
        if S.R8 ~= S.R19 then S.pc = 0x1d4ac else S.pc = 0x1d4d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d4cc] = 1

EsoDoom.AotBlocks[0x1d4d0] = function(S)
        -- 0x0001d4d0 LUI
        S.R22 = 0x69000
        -- 0x0001d4d4 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001d4d8 ADDI
        S.R10 = BitAnd((S.R22 + (-400)), 0xFFFFFFFF)
        -- 0x0001d4dc JAL
        S.R1 = 0x1d4e0
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x1d4d0] = 4

EsoDoom.AotBlocks[0x1d4e0] = function(S)
        -- 0x0001d4e0 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001d4e4 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001d4e8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001d4ec JAL
        S.R1 = 0x1d4f0
        S.pc = 0x43edc
        return
end
EsoDoom.AotBlockInsnCounts[0x1d4e0] = 4

EsoDoom.AotBlocks[0x1d4f0] = function(S)
        -- 0x0001d4f0 LUI
        S.R21 = 0x69000
        -- 0x0001d4f4 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001d4f8 ADDI
        S.R10 = BitAnd((S.R21 + (-388)), 0xFFFFFFFF)
        -- 0x0001d4fc JAL
        S.R1 = 0x1d500
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x1d4f0] = 4

EsoDoom.AotBlocks[0x1d500] = function(S)
        -- 0x0001d500 SLLI
        S.R23 = BitAnd((S.R23 * 8), 0xFFFFFFFF)
        -- 0x0001d504 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001d508 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001d50c ADD
        S.R10 = BitAnd((S.R23 + S.R25), 0xFFFFFFFF)
        -- 0x0001d510 JAL
        S.R1 = 0x1d514
        S.pc = 0x43edc
        return
end
EsoDoom.AotBlockInsnCounts[0x1d500] = 5

EsoDoom.AotBlocks[0x1d514] = function(S)
        -- 0x0001d514 LH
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
        -- 0x0001d518 LH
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
        -- 0x0001d51c ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001d520 ADDI
        S.R10 = BitAnd((S.R24 + (-424)), 0xFFFFFFFF)
        -- 0x0001d524 LW
        S.R20 = S.mem[(S.R3 + (-492))] or 0
        -- 0x0001d528 ADDI
        S.R18 = BitAnd((S.R18 + (64)), 0xFFFFFFFF)
        -- 0x0001d52c JAL
        S.R1 = 0x1d530
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x1d514] = 7

EsoDoom.AotBlocks[0x1d530] = function(S)
        -- 0x0001d530 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001d534 ADDI
        S.R23 = BitAnd((S.R19 + (8)), 0xFFFFFFFF)
        -- 0x0001d538 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001d53c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001d540 JAL
        S.R1 = 0x1d544
        S.pc = 0x43edc
        return
end
EsoDoom.AotBlockInsnCounts[0x1d530] = 5

EsoDoom.AotBlocks[0x1d544] = function(S)
        -- 0x0001d544 ADDI
        S.R19 = BitAnd((S.R19 + (80)), 0xFFFFFFFF)
        -- 0x0001d548 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0001d54c ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001d550 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001d554 JAL
        S.R1 = 0x1d558
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x1d544] = 5

EsoDoom.AotBlocks[0x1d54c] = function(S)
        -- 0x0001d54c ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001d550 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001d554 JAL
        S.R1 = 0x1d558
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x1d54c] = 3

EsoDoom.AotBlocks[0x1d558] = function(S)
        -- 0x0001d558 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001d55c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001d560 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001d564 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0001d568 JAL
        S.R1 = 0x1d56c
        S.pc = 0x43edc
        return
end
EsoDoom.AotBlockInsnCounts[0x1d558] = 5

EsoDoom.AotBlocks[0x1d56c] = function(S)
        -- 0x0001d56c BNE
        if S.R8 ~= S.R19 then S.pc = 0x1d54c else S.pc = 0x1d570 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d56c] = 1

EsoDoom.AotBlocks[0x1d570] = function(S)
        -- 0x0001d570 ADDI
        S.R10 = BitAnd((S.R22 + (-400)), 0xFFFFFFFF)
        -- 0x0001d574 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001d578 JAL
        S.R1 = 0x1d57c
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x1d570] = 3

EsoDoom.AotBlocks[0x1d57c] = function(S)
        -- 0x0001d57c ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001d580 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001d584 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001d588 JAL
        S.R1 = 0x1d58c
        S.pc = 0x43edc
        return
end
EsoDoom.AotBlockInsnCounts[0x1d57c] = 4

EsoDoom.AotBlocks[0x1d58c] = function(S)
        -- 0x0001d58c ADDI
        S.R10 = BitAnd((S.R21 + (-388)), 0xFFFFFFFF)
        -- 0x0001d590 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001d594 JAL
        S.R1 = 0x1d598
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x1d58c] = 3

EsoDoom.AotBlocks[0x1d598] = function(S)
        -- 0x0001d598 SLLI
        S.R20 = BitAnd((S.R20 * 8), 0xFFFFFFFF)
        -- 0x0001d59c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0001d5a0 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001d5a4 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0001d5a8 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001d5ac LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001d5b0 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001d5b4 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001d5b8 LW
        S.R25 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001d5bc ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001d5c0 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001d5c4 ADD
        S.R10 = BitAnd((S.R20 + S.R23), 0xFFFFFFFF)
        -- 0x0001d5c8 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0001d5cc LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001d5d0 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001d5d4 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0001d5d8 JAL
        S.pc = 0x43edc
        return
end
EsoDoom.AotBlockInsnCounts[0x1d598] = 17

EsoDoom.AotBlocks[0x1d5dc] = function(S)
        -- 0x0001d5dc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d5dc] = 1

EsoDoom.AotBlocks[0x1d5e0] = function(S)
        -- 0x0001d5e0 LW
        S.R15 = S.mem[(S.R3 + (-1616))] or 0
        -- 0x0001d5e4 BNE
        if S.R15 ~= S.R10 then S.pc = 0x1d5f4 else S.pc = 0x1d5e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d5e0] = 2

EsoDoom.AotBlocks[0x1d5e8] = function(S)
        -- 0x0001d5e8 LW
        S.R15 = S.mem[(S.R3 + (-772))] or 0
        -- 0x0001d5ec BEQ
        if S.R15 == S.R0 then S.pc = 0x1d5f8 else S.pc = 0x1d5f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d5e8] = 2

EsoDoom.AotBlocks[0x1d5f0] = function(S)
        -- 0x0001d5f0 JAL
        S.pc = 0x1ba5c
        return
end
EsoDoom.AotBlockInsnCounts[0x1d5f0] = 1

EsoDoom.AotBlocks[0x1d5f4] = function(S)
        -- 0x0001d5f4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d5f4] = 1

EsoDoom.AotBlocks[0x1d5f8] = function(S)
        -- 0x0001d5f8 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001d5fc ADDI
        S.R10 = BitAnd((S.R0 + (105)), 0xFFFFFFFF)
        -- 0x0001d600 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001d604 JAL
        S.R1 = 0x1d608
        S.pc = 0x1c020
        return
end
EsoDoom.AotBlockInsnCounts[0x1d5f8] = 4

EsoDoom.AotBlocks[0x1d608] = function(S)
        -- 0x0001d608 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001d60c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001d610 JAL
        S.pc = 0x1ba5c
        return
end
EsoDoom.AotBlockInsnCounts[0x1d608] = 3

EsoDoom.AotBlocks[0x1d614] = function(S)
        -- 0x0001d614 LW
        S.R15 = S.mem[(S.R3 + (-1616))] or 0
        -- 0x0001d618 BEQ
        if S.R15 == S.R10 then S.pc = 0x1d620 else S.pc = 0x1d61c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d614] = 2

EsoDoom.AotBlocks[0x1d61c] = function(S)
        -- 0x0001d61c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d61c] = 1

EsoDoom.AotBlocks[0x1d620] = function(S)
        -- 0x0001d620 LW
        S.R10 = S.mem[(S.R3 + (-496))] or 0
        -- 0x0001d624 ADDI
        S.R2 = BitAnd((S.R2 + (-272)), 0xFFFFFFFF)
        -- 0x0001d628 SW
        S.mem[(S.R2 + (268))] = S.R1
        -- 0x0001d62c JAL
        S.R1 = 0x1d630
        S.pc = 0x2daa8
        return
end
EsoDoom.AotBlockInsnCounts[0x1d620] = 4

EsoDoom.AotBlocks[0x1d630] = function(S)
        -- 0x0001d630 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001d634 ADDI
        S.R12 = BitAnd((S.R0 + (256)), 0xFFFFFFFF)
        -- 0x0001d638 ADDI
        S.R10 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x0001d63c JAL
        S.R1 = 0x1d640
        S.pc = 0x1f2a4
        return
end
EsoDoom.AotBlockInsnCounts[0x1d630] = 4

EsoDoom.AotBlocks[0x1d640] = function(S)
        -- 0x0001d640 ADDI
        S.R10 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x0001d644 JAL
        S.R1 = 0x1d648
        S.pc = 0x186ac
        return
end
EsoDoom.AotBlockInsnCounts[0x1d640] = 2

EsoDoom.AotBlocks[0x1d648] = function(S)
        -- 0x0001d648 LW
        S.R1 = S.mem[(S.R2 + (268))] or 0
        -- 0x0001d64c SW
        S.mem[(S.R3 + (-536))] = S.R0
        -- 0x0001d650 ADDI
        S.R2 = BitAnd((S.R2 + (272)), 0xFFFFFFFF)
        -- 0x0001d654 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d648] = 4

EsoDoom.AotBlocks[0x1d658] = function(S)
        -- 0x0001d658 LUI
        S.R10 = 0x69000
        -- 0x0001d65c ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x0001d660 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001d664 ADDI
        S.R10 = BitAnd((S.R10 + (-376)), 0xFFFFFFFF)
        -- 0x0001d668 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x0001d66c SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x0001d670 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x0001d674 SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x0001d678 SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x0001d67c SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x0001d680 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x0001d684 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x0001d688 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x0001d68c SW
        S.mem[(S.R2 + (24))] = S.R24
        -- 0x0001d690 SW
        S.mem[(S.R2 + (20))] = S.R25
        -- 0x0001d694 SW
        S.mem[(S.R2 + (16))] = S.R26
        -- 0x0001d698 SW
        S.mem[(S.R2 + (12))] = S.R27
        -- 0x0001d69c JAL
        S.R1 = 0x1d6a0
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x1d658] = 18

EsoDoom.AotBlocks[0x1d6a0] = function(S)
        -- 0x0001d6a0 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001d6a4 ADDI
        S.R11 = BitAnd((S.R0 + (28)), 0xFFFFFFFF)
        -- 0x0001d6a8 ADDI
        S.R10 = BitAnd((S.R0 + (72)), 0xFFFFFFFF)
        -- 0x0001d6ac LUI
        S.R22 = 0x499000
        -- 0x0001d6b0 LUI
        S.R23 = 0x490000
        -- 0x0001d6b4 LUI
        S.R9 = 0x47c000
        -- 0x0001d6b8 LUI
        S.R20 = 0x499000
        -- 0x0001d6bc JAL
        S.R1 = 0x1d6c0
        S.pc = 0x43edc
        return
end
EsoDoom.AotBlockInsnCounts[0x1d6a0] = 8

EsoDoom.AotBlocks[0x1d6c0] = function(S)
        -- 0x0001d6c0 ADDI
        S.R22 = BitAnd((S.R22 + (-1195)), 0xFFFFFFFF)
        -- 0x0001d6c4 ADDI
        S.R23 = BitAnd((S.R23 + (-1728)), 0xFFFFFFFF)
        -- 0x0001d6c8 ADDI
        S.R9 = BitAnd((S.R9 + (1409)), 0xFFFFFFFF)
        -- 0x0001d6cc ADDI
        S.R20 = BitAnd((S.R20 + (-1732)), 0xFFFFFFFF)
        -- 0x0001d6d0 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001d6d4 LH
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
        -- 0x0001d6d8 LUI
        S.R15 = 0x69000
        -- 0x0001d6dc LH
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
        -- 0x0001d6e0 ADDI
        S.R10 = BitAnd((S.R15 + (-368)), 0xFFFFFFFF)
        -- 0x0001d6e4 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001d6e8 ADD
        S.R18 = BitAnd((S.R18 + S.R21), 0xFFFFFFFF)
        -- 0x0001d6ec JAL
        S.R1 = 0x1d6f0
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x1d6c0] = 12

EsoDoom.AotBlocks[0x1d6d4] = function(S)
        -- 0x0001d6d4 LH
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
        -- 0x0001d6d8 LUI
        S.R15 = 0x69000
        -- 0x0001d6dc LH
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
        -- 0x0001d6e0 ADDI
        S.R10 = BitAnd((S.R15 + (-368)), 0xFFFFFFFF)
        -- 0x0001d6e4 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001d6e8 ADD
        S.R18 = BitAnd((S.R18 + S.R21), 0xFFFFFFFF)
        -- 0x0001d6ec JAL
        S.R1 = 0x1d6f0
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x1d6d4] = 7

EsoDoom.AotBlocks[0x1d6f0] = function(S)
        -- 0x0001d6f0 ADDI
        S.R18 = BitAnd((S.R18 + (7)), 0xFFFFFFFF)
        -- 0x0001d6f4 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001d6f8 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001d6fc ADDI
        S.R10 = BitAnd((S.R8 + (-8)), 0xFFFFFFFF)
        -- 0x0001d700 JAL
        S.R1 = 0x1d704
        S.pc = 0x43edc
        return
end
EsoDoom.AotBlockInsnCounts[0x1d6f0] = 5

EsoDoom.AotBlocks[0x1d704] = function(S)
        -- 0x0001d704 LUI
        S.R15 = 0x69000
        -- 0x0001d708 ADDI
        S.R27 = BitAnd((S.R8 + (192)), 0xFFFFFFFF)
        -- 0x0001d70c ADDI
        S.R19 = BitAnd((S.R15 + (-356)), 0xFFFFFFFF)
        -- 0x0001d710 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001d714 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001d718 JAL
        S.R1 = 0x1d71c
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x1d704] = 6

EsoDoom.AotBlocks[0x1d710] = function(S)
        -- 0x0001d710 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001d714 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001d718 JAL
        S.R1 = 0x1d71c
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x1d710] = 3

EsoDoom.AotBlocks[0x1d71c] = function(S)
        -- 0x0001d71c ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001d720 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001d724 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001d728 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0001d72c JAL
        S.R1 = 0x1d730
        S.pc = 0x43edc
        return
end
EsoDoom.AotBlockInsnCounts[0x1d71c] = 5

EsoDoom.AotBlocks[0x1d730] = function(S)
        -- 0x0001d730 BNE
        if S.R8 ~= S.R27 then S.pc = 0x1d710 else S.pc = 0x1d734 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d730] = 1

EsoDoom.AotBlocks[0x1d734] = function(S)
        -- 0x0001d734 LUI
        S.R15 = 0x69000
        -- 0x0001d738 ADDI
        S.R10 = BitAnd((S.R15 + (-344)), 0xFFFFFFFF)
        -- 0x0001d73c ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001d740 JAL
        S.R1 = 0x1d744
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x1d734] = 4

EsoDoom.AotBlocks[0x1d744] = function(S)
        -- 0x0001d744 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001d748 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001d74c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001d750 JAL
        S.R1 = 0x1d754
        S.pc = 0x43edc
        return
end
EsoDoom.AotBlockInsnCounts[0x1d744] = 4

EsoDoom.AotBlocks[0x1d754] = function(S)
        -- 0x0001d754 LBU
        do local a = S.R22 + (-1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001d758 ADDI
        S.R26 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0001d75c ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001d760 BEQ
        if S.R15 == S.R0 then S.pc = 0x1d808 else S.pc = 0x1d764 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d754] = 4

EsoDoom.AotBlocks[0x1d764] = function(S)
        -- 0x0001d764 LH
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
        -- 0x0001d768 LH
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
        -- 0x0001d76c ADDI
        S.R25 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0001d770 ADDI
        S.R29 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0001d774 ADD
        S.R24 = BitAnd((S.R17 + S.R21), 0xFFFFFFFF)
        -- 0x0001d778 ADDI
        S.R19 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001d77c ADDI
        S.R18 = BitAnd((S.R0 + (62)), 0xFFFFFFFF)
        -- 0x0001d780 JAL
        S.pc = 0x1d7c0
        return
end
EsoDoom.AotBlockInsnCounts[0x1d764] = 8

EsoDoom.AotBlocks[0x1d784] = function(S)
        -- 0x0001d784 LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001d788 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001d78c LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001d790 SLLI
        S.R8 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0001d794 OR
        S.R8 = BitAnd(EsoDoom.BitOr(S.R8, S.R14), 0xFFFFFFFF)
        -- 0x0001d798 SLLI
        S.R8 = BitAnd((S.R8 * 65536), 0xFFFFFFFF)
        -- 0x0001d79c SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x0001d7a0 ADD
        S.R8 = BitAnd((S.R8 + S.R29), 0xFFFFFFFF)
        -- 0x0001d7a4 BLT
        do local a = S.R6; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1d808 else S.pc = 0x1d7a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d784] = 9

EsoDoom.AotBlocks[0x1d7a8] = function(S)
        -- 0x0001d7a8 JAL
        S.R1 = 0x1d7ac
        S.pc = 0x43edc
        return
end
EsoDoom.AotBlockInsnCounts[0x1d7a8] = 1

EsoDoom.AotBlocks[0x1d7ac] = function(S)
        -- 0x0001d7ac ADDI
        S.R29 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001d7b0 LBU
        do local a = S.R26 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001d7b4 ADDI
        S.R26 = BitAnd((S.R26 + (1)), 0xFFFFFFFF)
        -- 0x0001d7b8 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001d7bc BEQ
        if S.R15 == S.R0 then S.pc = 0x1d808 else S.pc = 0x1d7c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d7ac] = 5

EsoDoom.AotBlocks[0x1d7b0] = function(S)
        -- 0x0001d7b0 LBU
        do local a = S.R26 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001d7b4 ADDI
        S.R26 = BitAnd((S.R26 + (1)), 0xFFFFFFFF)
        -- 0x0001d7b8 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001d7bc BEQ
        if S.R15 == S.R0 then S.pc = 0x1d808 else S.pc = 0x1d7c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d7b0] = 4

EsoDoom.AotBlocks[0x1d7c0] = function(S)
        -- 0x0001d7c0 ADD
        S.R13 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x0001d7c4 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0001d7c8 ADDI
        S.R10 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x0001d7cc ADDI
        S.R6 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x0001d7d0 BEQ
        if S.R15 == S.R25 then S.pc = 0x1d854 else S.pc = 0x1d7d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d7c0] = 5

EsoDoom.AotBlocks[0x1d7d4] = function(S)
        -- 0x0001d7d4 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001d7d8 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x3)
        -- 0x0001d7dc BNE
        if S.R13 ~= S.R19 then S.pc = 0x1d7e4 else S.pc = 0x1d7e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d7d4] = 3

EsoDoom.AotBlocks[0x1d7e0] = function(S)
        -- 0x0001d7e0 ADDI
        S.R14 = BitAnd((S.R15 + (-32)), 0xFFFFFFFF)
        -- 0x0001d7e4 ADDI
        S.R15 = BitAnd((S.R14 + (-33)), 0xFFFFFFFF)
        -- 0x0001d7e8 SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001d7ec ADD
        S.R14 = BitAnd((S.R20 + S.R14), 0xFFFFFFFF)
        -- 0x0001d7f0 BGEU
        if S.R18 >= S.R15 then S.pc = 0x1d784 else S.pc = 0x1d7f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d7e0] = 5

EsoDoom.AotBlocks[0x1d7e4] = function(S)
        -- 0x0001d7e4 ADDI
        S.R15 = BitAnd((S.R14 + (-33)), 0xFFFFFFFF)
        -- 0x0001d7e8 SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001d7ec ADD
        S.R14 = BitAnd((S.R20 + S.R14), 0xFFFFFFFF)
        -- 0x0001d7f0 BGEU
        if S.R18 >= S.R15 then S.pc = 0x1d784 else S.pc = 0x1d7f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d7e4] = 4

EsoDoom.AotBlocks[0x1d7f4] = function(S)
        -- 0x0001d7f4 LBU
        do local a = S.R26 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001d7f8 ADDI
        S.R26 = BitAnd((S.R26 + (1)), 0xFFFFFFFF)
        -- 0x0001d7fc ADDI
        S.R29 = BitAnd((S.R29 + (4)), 0xFFFFFFFF)
        -- 0x0001d800 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001d804 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1d7c0 else S.pc = 0x1d808 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d7f4] = 5

EsoDoom.AotBlocks[0x1d808] = function(S)
        -- 0x0001d808 ADDI
        S.R21 = BitAnd((S.R21 + (16)), 0xFFFFFFFF)
        -- 0x0001d80c ADDI
        S.R15 = BitAnd((S.R0 + (96)), 0xFFFFFFFF)
        -- 0x0001d810 ADDI
        S.R22 = BitAnd((S.R22 + (24)), 0xFFFFFFFF)
        -- 0x0001d814 BNE
        if S.R21 ~= S.R15 then S.pc = 0x1d6d4 else S.pc = 0x1d818 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d808] = 4

EsoDoom.AotBlocks[0x1d818] = function(S)
        -- 0x0001d818 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0001d81c LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0001d820 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x0001d824 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x0001d828 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001d82c LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x0001d830 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x0001d834 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x0001d838 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001d83c LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001d840 LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001d844 LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001d848 LW
        S.R27 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001d84c ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0001d850 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d818] = 15

EsoDoom.AotBlocks[0x1d854] = function(S)
        -- 0x0001d854 ADDI
        S.R24 = BitAnd((S.R24 + (12)), 0xFFFFFFFF)
        -- 0x0001d858 ADDI
        S.R29 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0001d85c JAL
        S.pc = 0x1d7b0
        return
end
EsoDoom.AotBlockInsnCounts[0x1d854] = 3

EsoDoom.AotBlocks[0x1d860] = function(S)
        -- 0x0001d860 LUI
        S.R10 = 0x69000
        -- 0x0001d864 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x0001d868 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001d86c ADDI
        S.R10 = BitAnd((S.R10 + (-332)), 0xFFFFFFFF)
        -- 0x0001d870 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x0001d874 SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x0001d878 SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x0001d87c SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x0001d880 SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x0001d884 SW
        S.mem[(S.R2 + (40))] = S.R24
        -- 0x0001d888 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x0001d88c SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x0001d890 SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x0001d894 SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x0001d898 SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x0001d89c SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x0001d8a0 SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x0001d8a4 JAL
        S.R1 = 0x1d8a8
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x1d860] = 18

EsoDoom.AotBlocks[0x1d8a8] = function(S)
        -- 0x0001d8a8 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001d8ac ADDI
        S.R11 = BitAnd((S.R0 + (28)), 0xFFFFFFFF)
        -- 0x0001d8b0 ADDI
        S.R10 = BitAnd((S.R0 + (72)), 0xFFFFFFFF)
        -- 0x0001d8b4 JAL
        S.R1 = 0x1d8b8
        S.pc = 0x43edc
        return
end
EsoDoom.AotBlockInsnCounts[0x1d8a8] = 4

EsoDoom.AotBlocks[0x1d8b8] = function(S)
        -- 0x0001d8b8 LUI
        S.R15 = 0x499000
        -- 0x0001d8bc ADDI
        S.R15 = BitAnd((S.R15 + (-1196)), 0xFFFFFFFF)
        -- 0x0001d8c0 LUI
        S.R23 = 0x490000
        -- 0x0001d8c4 LUI
        S.R20 = 0x47c000
        -- 0x0001d8c8 LUI
        S.R21 = 0x499000
        -- 0x0001d8cc SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0001d8d0 ADDI
        S.R24 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001d8d4 ADDI
        S.R23 = BitAnd((S.R23 + (-1728)), 0xFFFFFFFF)
        -- 0x0001d8d8 ADDI
        S.R20 = BitAnd((S.R20 + (1409)), 0xFFFFFFFF)
        -- 0x0001d8dc ADDI
        S.R21 = BitAnd((S.R21 + (-1732)), 0xFFFFFFFF)
        -- 0x0001d8e0 ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001d8e4 LH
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
        -- 0x0001d8e8 LUI
        S.R15 = 0x69000
        -- 0x0001d8ec LH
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
        -- 0x0001d8f0 ADDI
        S.R10 = BitAnd((S.R15 + (-368)), 0xFFFFFFFF)
        -- 0x0001d8f4 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001d8f8 ADD
        S.R9 = BitAnd((S.R9 + S.R22), 0xFFFFFFFF)
        -- 0x0001d8fc JAL
        S.R1 = 0x1d900
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x1d8b8] = 18

EsoDoom.AotBlocks[0x1d8e4] = function(S)
        -- 0x0001d8e4 LH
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
        -- 0x0001d8e8 LUI
        S.R15 = 0x69000
        -- 0x0001d8ec LH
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
        -- 0x0001d8f0 ADDI
        S.R10 = BitAnd((S.R15 + (-368)), 0xFFFFFFFF)
        -- 0x0001d8f4 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001d8f8 ADD
        S.R9 = BitAnd((S.R9 + S.R22), 0xFFFFFFFF)
        -- 0x0001d8fc JAL
        S.R1 = 0x1d900
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x1d8e4] = 7

EsoDoom.AotBlocks[0x1d900] = function(S)
        -- 0x0001d900 ADDI
        S.R9 = BitAnd((S.R9 + (7)), 0xFFFFFFFF)
        -- 0x0001d904 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001d908 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001d90c ADDI
        S.R10 = BitAnd((S.R8 + (-8)), 0xFFFFFFFF)
        -- 0x0001d910 JAL
        S.R1 = 0x1d914
        S.pc = 0x43edc
        return
end
EsoDoom.AotBlockInsnCounts[0x1d900] = 5

EsoDoom.AotBlocks[0x1d914] = function(S)
        -- 0x0001d914 LUI
        S.R15 = 0x69000
        -- 0x0001d918 ADDI
        S.R19 = BitAnd((S.R8 + (192)), 0xFFFFFFFF)
        -- 0x0001d91c ADDI
        S.R18 = BitAnd((S.R15 + (-356)), 0xFFFFFFFF)
        -- 0x0001d920 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001d924 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001d928 JAL
        S.R1 = 0x1d92c
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x1d914] = 6

EsoDoom.AotBlocks[0x1d920] = function(S)
        -- 0x0001d920 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001d924 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001d928 JAL
        S.R1 = 0x1d92c
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x1d920] = 3

EsoDoom.AotBlocks[0x1d92c] = function(S)
        -- 0x0001d92c ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001d930 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001d934 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001d938 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0001d93c JAL
        S.R1 = 0x1d940
        S.pc = 0x43edc
        return
end
EsoDoom.AotBlockInsnCounts[0x1d92c] = 5

EsoDoom.AotBlocks[0x1d940] = function(S)
        -- 0x0001d940 BNE
        if S.R8 ~= S.R19 then S.pc = 0x1d920 else S.pc = 0x1d944 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d940] = 1

EsoDoom.AotBlocks[0x1d944] = function(S)
        -- 0x0001d944 LUI
        S.R15 = 0x69000
        -- 0x0001d948 ADDI
        S.R10 = BitAnd((S.R15 + (-344)), 0xFFFFFFFF)
        -- 0x0001d94c ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001d950 JAL
        S.R1 = 0x1d954
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x1d944] = 4

EsoDoom.AotBlocks[0x1d954] = function(S)
        -- 0x0001d954 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001d958 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001d95c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001d960 JAL
        S.R1 = 0x1d964
        S.pc = 0x43edc
        return
end
EsoDoom.AotBlockInsnCounts[0x1d954] = 4

EsoDoom.AotBlocks[0x1d964] = function(S)
        -- 0x0001d964 LBU
        do local a = S.R24 + (-1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001d968 ADDI
        S.R27 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0001d96c ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001d970 BEQ
        if S.R15 == S.R0 then S.pc = 0x1da18 else S.pc = 0x1d974 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d964] = 4

EsoDoom.AotBlocks[0x1d974] = function(S)
        -- 0x0001d974 LH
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
        -- 0x0001d978 LH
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
        -- 0x0001d97c ADDI
        S.R26 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0001d980 ADDI
        S.R28 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001d984 ADD
        S.R25 = BitAnd((S.R16 + S.R22), 0xFFFFFFFF)
        -- 0x0001d988 ADDI
        S.R9 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001d98c ADDI
        S.R8 = BitAnd((S.R0 + (62)), 0xFFFFFFFF)
        -- 0x0001d990 JAL
        S.pc = 0x1d9d0
        return
end
EsoDoom.AotBlockInsnCounts[0x1d974] = 8

EsoDoom.AotBlocks[0x1d994] = function(S)
        -- 0x0001d994 LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001d998 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001d99c LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001d9a0 SLLI
        S.R19 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0001d9a4 OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R19, S.R14), 0xFFFFFFFF)
        -- 0x0001d9a8 SLLI
        S.R19 = BitAnd((S.R19 * 65536), 0xFFFFFFFF)
        -- 0x0001d9ac SRAI
        S.R19 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 16), 0xFFFFFFFF)
        -- 0x0001d9b0 ADD
        S.R19 = BitAnd((S.R19 + S.R28), 0xFFFFFFFF)
        -- 0x0001d9b4 BLT
        do local a = S.R17; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1da18 else S.pc = 0x1d9b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d994] = 9

EsoDoom.AotBlocks[0x1d9b8] = function(S)
        -- 0x0001d9b8 JAL
        S.R1 = 0x1d9bc
        S.pc = 0x43edc
        return
end
EsoDoom.AotBlockInsnCounts[0x1d9b8] = 1

EsoDoom.AotBlocks[0x1d9bc] = function(S)
        -- 0x0001d9bc ADDI
        S.R28 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001d9c0 LBU
        do local a = S.R27 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001d9c4 ADDI
        S.R27 = BitAnd((S.R27 + (1)), 0xFFFFFFFF)
        -- 0x0001d9c8 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001d9cc BEQ
        if S.R15 == S.R0 then S.pc = 0x1da18 else S.pc = 0x1d9d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d9bc] = 5

EsoDoom.AotBlocks[0x1d9c0] = function(S)
        -- 0x0001d9c0 LBU
        do local a = S.R27 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001d9c4 ADDI
        S.R27 = BitAnd((S.R27 + (1)), 0xFFFFFFFF)
        -- 0x0001d9c8 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001d9cc BEQ
        if S.R15 == S.R0 then S.pc = 0x1da18 else S.pc = 0x1d9d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d9c0] = 4

EsoDoom.AotBlocks[0x1d9d0] = function(S)
        -- 0x0001d9d0 ADD
        S.R12 = BitAnd((S.R20 + S.R15), 0xFFFFFFFF)
        -- 0x0001d9d4 ADDI
        S.R11 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0001d9d8 ADDI
        S.R10 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0001d9dc ADDI
        S.R17 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x0001d9e0 BEQ
        if S.R15 == S.R26 then S.pc = 0x1da6c else S.pc = 0x1d9e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d9d0] = 5

EsoDoom.AotBlocks[0x1d9e4] = function(S)
        -- 0x0001d9e4 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001d9e8 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x3)
        -- 0x0001d9ec BNE
        if S.R12 ~= S.R9 then S.pc = 0x1d9f4 else S.pc = 0x1d9f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d9e4] = 3

EsoDoom.AotBlocks[0x1d9f0] = function(S)
        -- 0x0001d9f0 ADDI
        S.R14 = BitAnd((S.R15 + (-32)), 0xFFFFFFFF)
        -- 0x0001d9f4 ADDI
        S.R15 = BitAnd((S.R14 + (-33)), 0xFFFFFFFF)
        -- 0x0001d9f8 SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001d9fc ADD
        S.R14 = BitAnd((S.R21 + S.R14), 0xFFFFFFFF)
        -- 0x0001da00 BGEU
        if S.R8 >= S.R15 then S.pc = 0x1d994 else S.pc = 0x1da04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d9f0] = 5

EsoDoom.AotBlocks[0x1d9f4] = function(S)
        -- 0x0001d9f4 ADDI
        S.R15 = BitAnd((S.R14 + (-33)), 0xFFFFFFFF)
        -- 0x0001d9f8 SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001d9fc ADD
        S.R14 = BitAnd((S.R21 + S.R14), 0xFFFFFFFF)
        -- 0x0001da00 BGEU
        if S.R8 >= S.R15 then S.pc = 0x1d994 else S.pc = 0x1da04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1d9f4] = 4

EsoDoom.AotBlocks[0x1da04] = function(S)
        -- 0x0001da04 LBU
        do local a = S.R27 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001da08 ADDI
        S.R27 = BitAnd((S.R27 + (1)), 0xFFFFFFFF)
        -- 0x0001da0c ADDI
        S.R28 = BitAnd((S.R28 + (4)), 0xFFFFFFFF)
        -- 0x0001da10 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001da14 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1d9d0 else S.pc = 0x1da18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1da04] = 5

EsoDoom.AotBlocks[0x1da18] = function(S)
        -- 0x0001da18 ADDI
        S.R22 = BitAnd((S.R22 + (16)), 0xFFFFFFFF)
        -- 0x0001da1c ADDI
        S.R15 = BitAnd((S.R0 + (96)), 0xFFFFFFFF)
        -- 0x0001da20 ADDI
        S.R24 = BitAnd((S.R24 + (24)), 0xFFFFFFFF)
        -- 0x0001da24 BNE
        if S.R22 ~= S.R15 then S.pc = 0x1d8e4 else S.pc = 0x1da28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1da18] = 4

EsoDoom.AotBlocks[0x1da28] = function(S)
        -- 0x0001da28 LW
        S.R15 = S.mem[(S.R3 + (-520))] or 0
        -- 0x0001da2c BNE
        if S.R15 ~= S.R0 then S.pc = 0x1da78 else S.pc = 0x1da30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1da28] = 2

EsoDoom.AotBlocks[0x1da30] = function(S)
        -- 0x0001da30 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0001da34 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x0001da38 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x0001da3c LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x0001da40 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x0001da44 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x0001da48 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x0001da4c LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x0001da50 LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001da54 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x0001da58 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x0001da5c LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x0001da60 LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001da64 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0001da68 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1da30] = 15

EsoDoom.AotBlocks[0x1da6c] = function(S)
        -- 0x0001da6c ADDI
        S.R25 = BitAnd((S.R25 + (12)), 0xFFFFFFFF)
        -- 0x0001da70 ADDI
        S.R28 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001da74 JAL
        S.pc = 0x1d9c0
        return
end
EsoDoom.AotBlockInsnCounts[0x1da6c] = 3

EsoDoom.AotBlocks[0x1da78] = function(S)
        -- 0x0001da78 LW
        S.R9 = S.mem[(S.R3 + (-524))] or 0
        -- 0x0001da7c LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001da80 SLLI
        S.R15 = BitAnd((S.R9 * 2), 0xFFFFFFFF)
        -- 0x0001da84 ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x0001da88 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0001da8c ADD
        S.R8 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0001da90 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001da94 JAL
        S.R1 = 0x1da98
        S.pc = 0x549fc
        return
end
EsoDoom.AotBlockInsnCounts[0x1da78] = 8

EsoDoom.AotBlocks[0x1da98] = function(S)
        -- 0x0001da98 BEQ
        if S.R10 == S.R0 then S.pc = 0x1dbc0 else S.pc = 0x1da9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1da98] = 1

EsoDoom.AotBlocks[0x1da9c] = function(S)
        -- 0x0001da9c LUI
        S.R16 = 0x47c000
        -- 0x0001daa0 LUI
        S.R12 = 0x499000
        -- 0x0001daa4 ADDI
        S.R14 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001daa8 ADD
        S.R10 = BitAnd((S.R8 + S.R10), 0xFFFFFFFF)
        -- 0x0001daac ADDI
        S.R16 = BitAnd((S.R16 + (1409)), 0xFFFFFFFF)
        -- 0x0001dab0 ADDI
        S.R12 = BitAnd((S.R12 + (-1732)), 0xFFFFFFFF)
        -- 0x0001dab4 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001dab8 ADDI
        S.R6 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001dabc ADDI
        S.R17 = BitAnd((S.R0 + (62)), 0xFFFFFFFF)
        -- 0x0001dac0 JAL
        S.pc = 0x1dad0
        return
end
EsoDoom.AotBlockInsnCounts[0x1da9c] = 10

EsoDoom.AotBlocks[0x1dac4] = function(S)
        -- 0x0001dac4 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0001dac8 ADDI
        S.R11 = BitAnd((S.R11 + (4)), 0xFFFFFFFF)
        -- 0x0001dacc BEQ
        if S.R10 == S.R14 then S.pc = 0x1db20 else S.pc = 0x1dad0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dac4] = 3

EsoDoom.AotBlocks[0x1dad0] = function(S)
        -- 0x0001dad0 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001dad4 ADD
        S.R13 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x0001dad8 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001dadc ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x3)
        -- 0x0001dae0 BNE
        if S.R13 ~= S.R6 then S.pc = 0x1dae8 else S.pc = 0x1dae4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dad0] = 5

EsoDoom.AotBlocks[0x1dae4] = function(S)
        -- 0x0001dae4 ADDI
        S.R15 = BitAnd((S.R15 + (-32)), 0xFFFFFFFF)
        -- 0x0001dae8 ADDI
        S.R15 = BitAnd((S.R15 + (-33)), 0xFFFFFFFF)
        -- 0x0001daec SLLI
        S.R13 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001daf0 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x0001daf4 BLTU
        if S.R17 < S.R15 then S.pc = 0x1dac4 else S.pc = 0x1daf8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dae4] = 5

EsoDoom.AotBlocks[0x1dae8] = function(S)
        -- 0x0001dae8 ADDI
        S.R15 = BitAnd((S.R15 + (-33)), 0xFFFFFFFF)
        -- 0x0001daec SLLI
        S.R13 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001daf0 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x0001daf4 BLTU
        if S.R17 < S.R15 then S.pc = 0x1dac4 else S.pc = 0x1daf8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dae8] = 4

EsoDoom.AotBlocks[0x1daf8] = function(S)
        -- 0x0001daf8 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x0001dafc ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0001db00 LBU
        do local a = S.R13 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001db04 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001db08 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0001db0c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0001db10 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0001db14 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0001db18 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0001db1c BNE
        if S.R10 ~= S.R14 then S.pc = 0x1dad0 else S.pc = 0x1db20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1daf8] = 10

EsoDoom.AotBlocks[0x1db20] = function(S)
        -- 0x0001db20 LUI
        S.R15 = 0x47c000
        -- 0x0001db24 LBU
        do local a = S.R15 + (1504); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001db28 LH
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
        -- 0x0001db2c ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001db30 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x3)
        -- 0x0001db34 ADD
        S.R10 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x0001db38 BEQ
        if S.R15 == S.R14 then S.pc = 0x1dbb8 else S.pc = 0x1db3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1db20] = 7

EsoDoom.AotBlocks[0x1db3c] = function(S)
        -- 0x0001db3c ADDI
        S.R15 = BitAnd((S.R0 + (62)), 0xFFFFFFFF)
        -- 0x0001db40 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001db44 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0001db48 LW
        S.R12 = S.mem[(S.R12 + (0))] or 0
        -- 0x0001db4c ADDI
        S.R14 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x0001db50 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001db54 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001db58 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0001db5c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0001db60 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0001db64 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0001db68 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0001db6c BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1da30 else S.pc = 0x1db70 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1db3c] = 13

EsoDoom.AotBlocks[0x1db40] = function(S)
        -- 0x0001db40 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001db44 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0001db48 LW
        S.R12 = S.mem[(S.R12 + (0))] or 0
        -- 0x0001db4c ADDI
        S.R14 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x0001db50 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001db54 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001db58 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0001db5c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0001db60 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0001db64 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0001db68 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0001db6c BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1da30 else S.pc = 0x1db70 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1db40] = 12

EsoDoom.AotBlocks[0x1db70] = function(S)
        -- 0x0001db70 LH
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
        -- 0x0001db74 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x0001db78 SLLI
        S.R9 = BitAnd((S.R9 * 16), 0xFFFFFFFF)
        -- 0x0001db7c LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0001db80 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x0001db84 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x0001db88 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x0001db8c LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x0001db90 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x0001db94 LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001db98 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x0001db9c LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x0001dba0 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x0001dba4 LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001dba8 ADD
        S.R11 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x0001dbac LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x0001dbb0 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0001dbb4 JAL
        S.pc = 0x43edc
        return
end
EsoDoom.AotBlockInsnCounts[0x1db70] = 18

EsoDoom.AotBlocks[0x1dbb8] = function(S)
        -- 0x0001dbb8 ADDI
        S.R15 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x0001dbbc JAL
        S.pc = 0x1db40
        return
end
EsoDoom.AotBlockInsnCounts[0x1dbb8] = 2

EsoDoom.AotBlocks[0x1dbc0] = function(S)
        -- 0x0001dbc0 LUI
        S.R12 = 0x499000
        -- 0x0001dbc4 ADDI
        S.R12 = BitAnd((S.R12 + (-1732)), 0xFFFFFFFF)
        -- 0x0001dbc8 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001dbcc JAL
        S.pc = 0x1db20
        return
end
EsoDoom.AotBlockInsnCounts[0x1dbc0] = 4

EsoDoom.AotBlocks[0x1dbd0] = function(S)
        -- 0x0001dbd0 ADDI
        S.R2 = BitAnd((S.R2 + (-304)), 0xFFFFFFFF)
        -- 0x0001dbd4 SW
        S.mem[(S.R2 + (288))] = S.R18
        -- 0x0001dbd8 SW
        S.mem[(S.R2 + (284))] = S.R19
        -- 0x0001dbdc SW
        S.mem[(S.R2 + (280))] = S.R20
        -- 0x0001dbe0 LUI
        S.R19 = 0x490000
        -- 0x0001dbe4 LUI
        S.R18 = 0x499000
        -- 0x0001dbe8 LUI
        S.R20 = 0x67000
        -- 0x0001dbec LUI
        S.R15 = 0x69000
        -- 0x0001dbf0 SW
        S.mem[(S.R2 + (296))] = S.R8
        -- 0x0001dbf4 SW
        S.mem[(S.R2 + (276))] = S.R21
        -- 0x0001dbf8 SW
        S.mem[(S.R2 + (272))] = S.R22
        -- 0x0001dbfc SW
        S.mem[(S.R2 + (268))] = S.R23
        -- 0x0001dc00 SW
        S.mem[(S.R2 + (300))] = S.R1
        -- 0x0001dc04 SW
        S.mem[(S.R2 + (292))] = S.R9
        -- 0x0001dc08 ADDI
        S.R19 = BitAnd((S.R19 + (-1704)), 0xFFFFFFFF)
        -- 0x0001dc0c ADDI
        S.R18 = BitAnd((S.R18 + (-1196)), 0xFFFFFFFF)
        -- 0x0001dc10 ADDI
        S.R20 = BitAnd((S.R20 + (-1560)), 0xFFFFFFFF)
        -- 0x0001dc14 ADDI
        S.R23 = BitAnd((S.R15 + (-912)), 0xFFFFFFFF)
        -- 0x0001dc18 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001dc1c ADDI
        S.R22 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001dc20 ADDI
        S.R21 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0001dc24 JAL
        S.pc = 0x1dc48
        return
end
EsoDoom.AotBlockInsnCounts[0x1dbd0] = 22

EsoDoom.AotBlocks[0x1dc28] = function(S)
        -- 0x0001dc28 JAL
        S.R1 = 0x1dc2c
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x1dc28] = 1

EsoDoom.AotBlocks[0x1dc2c] = function(S)
        -- 0x0001dc2c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001dc30 JAL
        S.R1 = 0x1dc34
        S.pc = 0x51a58
        return
end
EsoDoom.AotBlockInsnCounts[0x1dc2c] = 2

EsoDoom.AotBlocks[0x1dc34] = function(S)
        -- 0x0001dc34 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0001dc38 SH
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
        -- 0x0001dc3c BEQ
        if S.R8 == S.R21 then S.pc = 0x1dc98 else S.pc = 0x1dc40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dc34] = 3

EsoDoom.AotBlocks[0x1dc40] = function(S)
        -- 0x0001dc40 ADDI
        S.R19 = BitAnd((S.R19 + (20)), 0xFFFFFFFF)
        -- 0x0001dc44 ADDI
        S.R18 = BitAnd((S.R18 + (24)), 0xFFFFFFFF)
        -- 0x0001dc48 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001dc4c JAL
        S.R1 = 0x1dc50
        S.pc = 0x2daa8
        return
end
EsoDoom.AotBlockInsnCounts[0x1dc40] = 4

EsoDoom.AotBlocks[0x1dc48] = function(S)
        -- 0x0001dc48 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001dc4c JAL
        S.R1 = 0x1dc50
        S.pc = 0x2daa8
        return
end
EsoDoom.AotBlockInsnCounts[0x1dc48] = 2

EsoDoom.AotBlocks[0x1dc50] = function(S)
        -- 0x0001dc50 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001dc54 ADDI
        S.R12 = BitAnd((S.R0 + (256)), 0xFFFFFFFF)
        -- 0x0001dc58 ADDI
        S.R10 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x0001dc5c JAL
        S.R1 = 0x1dc60
        S.pc = 0x1f2a4
        return
end
EsoDoom.AotBlockInsnCounts[0x1dc50] = 4

EsoDoom.AotBlocks[0x1dc60] = function(S)
        -- 0x0001dc60 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0001dc64 ADDI
        S.R10 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x0001dc68 JAL
        S.R1 = 0x1dc6c
        S.pc = 0x523c8
        return
end
EsoDoom.AotBlockInsnCounts[0x1dc60] = 3

EsoDoom.AotBlocks[0x1dc6c] = function(S)
        -- 0x0001dc6c ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001dc70 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001dc74 ADDI
        S.R12 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x0001dc78 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001dc7c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001dc80 BNE
        if S.R9 ~= S.R0 then S.pc = 0x1dc28 else S.pc = 0x1dc84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dc6c] = 6

EsoDoom.AotBlocks[0x1dc84] = function(S)
        -- 0x0001dc84 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0001dc88 JAL
        S.R1 = 0x1dc8c
        S.pc = 0x1f2a4
        return
end
EsoDoom.AotBlockInsnCounts[0x1dc84] = 2

EsoDoom.AotBlocks[0x1dc8c] = function(S)
        -- 0x0001dc8c ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0001dc90 SH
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
        -- 0x0001dc94 BNE
        if S.R8 ~= S.R21 then S.pc = 0x1dc40 else S.pc = 0x1dc98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dc8c] = 3

EsoDoom.AotBlocks[0x1dc98] = function(S)
        -- 0x0001dc98 LW
        S.R1 = S.mem[(S.R2 + (300))] or 0
        -- 0x0001dc9c LW
        S.R8 = S.mem[(S.R2 + (296))] or 0
        -- 0x0001dca0 LW
        S.R9 = S.mem[(S.R2 + (292))] or 0
        -- 0x0001dca4 LW
        S.R18 = S.mem[(S.R2 + (288))] or 0
        -- 0x0001dca8 LW
        S.R19 = S.mem[(S.R2 + (284))] or 0
        -- 0x0001dcac LW
        S.R20 = S.mem[(S.R2 + (280))] or 0
        -- 0x0001dcb0 LW
        S.R21 = S.mem[(S.R2 + (276))] or 0
        -- 0x0001dcb4 LW
        S.R22 = S.mem[(S.R2 + (272))] or 0
        -- 0x0001dcb8 LW
        S.R23 = S.mem[(S.R2 + (268))] or 0
        -- 0x0001dcbc ADDI
        S.R2 = BitAnd((S.R2 + (304)), 0xFFFFFFFF)
        -- 0x0001dcc0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dc98] = 11

EsoDoom.AotBlocks[0x1dcc4] = function(S)
        -- 0x0001dcc4 LW
        S.R15 = S.mem[(S.R3 + (-772))] or 0
        -- 0x0001dcc8 BEQ
        if S.R15 == S.R0 then S.pc = 0x1dcf8 else S.pc = 0x1dccc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dcc4] = 2

EsoDoom.AotBlocks[0x1dccc] = function(S)
        -- 0x0001dccc LW
        S.R6 = S.mem[(S.R3 + (-536))] or 0
        -- 0x0001dcd0 LUI
        S.R15 = 0x69000
        -- 0x0001dcd4 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001dcd8 ADDI
        S.R15 = BitAnd((S.R15 + (-324)), 0xFFFFFFFF)
        -- 0x0001dcdc SW
        S.mem[(S.R3 + (-508))] = S.R6
        -- 0x0001dce0 SW
        S.mem[(S.R3 + (-536))] = S.R14
        -- 0x0001dce4 SW
        S.mem[(S.R3 + (-500))] = S.R14
        -- 0x0001dce8 SW
        S.mem[(S.R3 + (-504))] = S.R15
        -- 0x0001dcec SW
        S.mem[(S.R3 + (-516))] = S.R0
        -- 0x0001dcf0 SW
        S.mem[(S.R3 + (-512))] = S.R0
        -- 0x0001dcf4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dccc] = 11

EsoDoom.AotBlocks[0x1dcf8] = function(S)
        -- 0x0001dcf8 LUI
        S.R15 = 0x490000
        -- 0x0001dcfc ADDI
        S.R15 = BitAnd((S.R15 + (-1728)), 0xFFFFFFFF)
        -- 0x0001dd00 LHU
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
        -- 0x0001dd04 SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001dd08 SH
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
        -- 0x0001dd0c JAL
        S.pc = 0x1dbd0
        return
end
EsoDoom.AotBlockInsnCounts[0x1dcf8] = 6

EsoDoom.AotBlocks[0x1dd10] = function(S)
        -- 0x0001dd10 LW
        S.R15 = S.mem[(S.R3 + (-748))] or 0
        -- 0x0001dd14 BEQ
        if S.R15 == S.R0 then S.pc = 0x1dd3c else S.pc = 0x1dd18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dd10] = 2

EsoDoom.AotBlocks[0x1dd18] = function(S)
        -- 0x0001dd18 LW
        S.R15 = S.mem[(S.R3 + (-712))] or 0
        -- 0x0001dd1c BEQ
        if S.R15 == S.R0 then S.pc = 0x1dd24 else S.pc = 0x1dd20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dd18] = 2

EsoDoom.AotBlocks[0x1dd20] = function(S)
        -- 0x0001dd20 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dd20] = 1

EsoDoom.AotBlocks[0x1dd24] = function(S)
        -- 0x0001dd24 LUI
        S.R15 = 0x490000
        -- 0x0001dd28 ADDI
        S.R15 = BitAnd((S.R15 + (-1872)), 0xFFFFFFFF)
        -- 0x0001dd2c LHU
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
        -- 0x0001dd30 SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001dd34 SH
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
        -- 0x0001dd38 JAL
        S.pc = 0x1dbd0
        return
end
EsoDoom.AotBlockInsnCounts[0x1dd24] = 6

EsoDoom.AotBlocks[0x1dd3c] = function(S)
        -- 0x0001dd3c LW
        S.R6 = S.mem[(S.R3 + (-536))] or 0
        -- 0x0001dd40 LUI
        S.R15 = 0x69000
        -- 0x0001dd44 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001dd48 ADDI
        S.R15 = BitAnd((S.R15 + (-268)), 0xFFFFFFFF)
        -- 0x0001dd4c SW
        S.mem[(S.R3 + (-508))] = S.R6
        -- 0x0001dd50 SW
        S.mem[(S.R3 + (-536))] = S.R14
        -- 0x0001dd54 SW
        S.mem[(S.R3 + (-500))] = S.R14
        -- 0x0001dd58 SW
        S.mem[(S.R3 + (-504))] = S.R15
        -- 0x0001dd5c SW
        S.mem[(S.R3 + (-516))] = S.R0
        -- 0x0001dd60 SW
        S.mem[(S.R3 + (-512))] = S.R0
        -- 0x0001dd64 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dd3c] = 11

EsoDoom.AotBlocks[0x1dd68] = function(S)
        -- 0x0001dd68 LW
        S.R15 = S.mem[(S.R3 + (-748))] or 0
        -- 0x0001dd6c BEQ
        if S.R15 == S.R0 then S.pc = 0x1ddf4 else S.pc = 0x1dd70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dd68] = 2

EsoDoom.AotBlocks[0x1dd70] = function(S)
        -- 0x0001dd70 LW
        S.R15 = S.mem[(S.R3 + (-712))] or 0
        -- 0x0001dd74 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1ddf4 else S.pc = 0x1dd78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dd70] = 2

EsoDoom.AotBlocks[0x1dd78] = function(S)
        -- 0x0001dd78 LW
        S.R14 = S.mem[(S.R3 + (-496))] or 0
        -- 0x0001dd7c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0001dd80 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0001dd84 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1ddf8 else S.pc = 0x1dd88 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dd78] = 4

EsoDoom.AotBlocks[0x1dd88] = function(S)
        -- 0x0001dd88 SLLI
        S.R15 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0001dd8c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001dd90 LUI
        S.R13 = 0x499000
        -- 0x0001dd94 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0001dd98 ADDI
        S.R13 = BitAnd((S.R13 + (-1196)), 0xFFFFFFFF)
        -- 0x0001dd9c ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0001dda0 LUI
        S.R12 = 0x69000
        -- 0x0001dda4 LUI
        S.R15 = 0x499000
        -- 0x0001dda8 ADDI
        S.R12 = BitAnd((S.R12 + (-216)), 0xFFFFFFFF)
        -- 0x0001ddac ADDI
        S.R10 = BitAnd((S.R15 + (-1436)), 0xFFFFFFFF)
        -- 0x0001ddb0 ADDI
        S.R11 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x0001ddb4 JAL
        S.R1 = 0x1ddb8
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x1dd88] = 12

EsoDoom.AotBlocks[0x1ddb8] = function(S)
        -- 0x0001ddb8 LW
        S.R6 = S.mem[(S.R3 + (-536))] or 0
        -- 0x0001ddbc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001ddc0 LUI
        S.R14 = 0x1d000
        -- 0x0001ddc4 LUI
        S.R15 = 0x499000
        -- 0x0001ddc8 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001ddcc ADDI
        S.R15 = BitAnd((S.R15 + (-1436)), 0xFFFFFFFF)
        -- 0x0001ddd0 ADDI
        S.R14 = BitAnd((S.R14 + (240)), 0xFFFFFFFF)
        -- 0x0001ddd4 SW
        S.mem[(S.R3 + (-504))] = S.R15
        -- 0x0001ddd8 SW
        S.mem[(S.R3 + (-508))] = S.R6
        -- 0x0001dddc SW
        S.mem[(S.R3 + (-536))] = S.R13
        -- 0x0001dde0 SW
        S.mem[(S.R3 + (-500))] = S.R13
        -- 0x0001dde4 SW
        S.mem[(S.R3 + (-512))] = S.R13
        -- 0x0001dde8 SW
        S.mem[(S.R3 + (-516))] = S.R14
        -- 0x0001ddec ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001ddf0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ddb8] = 15

EsoDoom.AotBlocks[0x1ddf4] = function(S)
        -- 0x0001ddf4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ddf4] = 1

EsoDoom.AotBlocks[0x1ddf8] = function(S)
        -- 0x0001ddf8 LW
        S.R14 = S.mem[(S.R3 + (-536))] or 0
        -- 0x0001ddfc BNE
        if S.R14 ~= S.R0 then S.pc = 0x1de58 else S.pc = 0x1de00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ddf8] = 2

EsoDoom.AotBlocks[0x1de00] = function(S)
        -- 0x0001de00 LUI
        S.R14 = 0x490000
        -- 0x0001de04 ADDI
        S.R14 = BitAnd((S.R14 + (-980)), 0xFFFFFFFF)
        -- 0x0001de08 LHU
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
        -- 0x0001de0c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001de10 SH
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
        -- 0x0001de14 SW
        S.mem[(S.R3 + (-548))] = S.R14
        -- 0x0001de18 SW
        S.mem[(S.R3 + (-536))] = S.R10
        -- 0x0001de1c SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x0001de20 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x0001de24 JAL
        S.R1 = 0x1de28
        S.pc = 0x1dbd0
        return
end
EsoDoom.AotBlockInsnCounts[0x1de00] = 10

EsoDoom.AotBlocks[0x1de1c] = function(S)
        -- 0x0001de1c SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x0001de20 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x0001de24 JAL
        S.R1 = 0x1de28
        S.pc = 0x1dbd0
        return
end
EsoDoom.AotBlockInsnCounts[0x1de1c] = 3

EsoDoom.AotBlocks[0x1de28] = function(S)
        -- 0x0001de28 LUI
        S.R14 = 0x490000
        -- 0x0001de2c ADDI
        S.R14 = BitAnd((S.R14 + (-1872)), 0xFFFFFFFF)
        -- 0x0001de30 LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001de34 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001de38 LHU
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
        -- 0x0001de3c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001de40 ADDI
        S.R11 = BitAnd((S.R0 + (-2)), 0xFFFFFFFF)
        -- 0x0001de44 SW
        S.mem[(S.R3 + (-548))] = S.R14
        -- 0x0001de48 SH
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
        -- 0x0001de4c SW
        S.mem[(S.R3 + (-496))] = S.R11
        -- 0x0001de50 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001de54 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1de28] = 12

EsoDoom.AotBlocks[0x1de58] = function(S)
        -- 0x0001de58 JAL
        S.pc = 0x1de1c
        return
end
EsoDoom.AotBlockInsnCounts[0x1de58] = 1

EsoDoom.AotBlocks[0x1de5c] = function(S)
        -- 0x0001de5c LW
        S.R14 = S.mem[(S.R3 + (-772))] or 0
        -- 0x0001de60 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001de64 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001de68 BNE
        if S.R14 ~= S.R0 then S.pc = 0x1def8 else S.pc = 0x1de6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1de5c] = 4

EsoDoom.AotBlocks[0x1de6c] = function(S)
        -- 0x0001de6c LW
        S.R13 = S.mem[(S.R3 + (-496))] or 0
        -- 0x0001de70 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1dee4 else S.pc = 0x1de74 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1de6c] = 2

EsoDoom.AotBlocks[0x1de74] = function(S)
        -- 0x0001de74 SLLI
        S.R15 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0001de78 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0001de7c LUI
        S.R13 = 0x499000
        -- 0x0001de80 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0001de84 ADDI
        S.R13 = BitAnd((S.R13 + (-1196)), 0xFFFFFFFF)
        -- 0x0001de88 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0001de8c LUI
        S.R12 = 0x69000
        -- 0x0001de90 LUI
        S.R15 = 0x499000
        -- 0x0001de94 ADDI
        S.R12 = BitAnd((S.R12 + (-52)), 0xFFFFFFFF)
        -- 0x0001de98 ADDI
        S.R10 = BitAnd((S.R15 + (-1436)), 0xFFFFFFFF)
        -- 0x0001de9c ADDI
        S.R11 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x0001dea0 JAL
        S.R1 = 0x1dea4
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x1de74] = 12

EsoDoom.AotBlocks[0x1de80] = function(S)
        -- 0x0001de80 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0001de84 ADDI
        S.R13 = BitAnd((S.R13 + (-1196)), 0xFFFFFFFF)
        -- 0x0001de88 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0001de8c LUI
        S.R12 = 0x69000
        -- 0x0001de90 LUI
        S.R15 = 0x499000
        -- 0x0001de94 ADDI
        S.R12 = BitAnd((S.R12 + (-52)), 0xFFFFFFFF)
        -- 0x0001de98 ADDI
        S.R10 = BitAnd((S.R15 + (-1436)), 0xFFFFFFFF)
        -- 0x0001de9c ADDI
        S.R11 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x0001dea0 JAL
        S.R1 = 0x1dea4
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x1de80] = 9

EsoDoom.AotBlocks[0x1dea4] = function(S)
        -- 0x0001dea4 LW
        S.R29 = S.mem[(S.R3 + (-536))] or 0
        -- 0x0001dea8 LUI
        S.R11 = 0x1d000
        -- 0x0001deac LUI
        S.R15 = 0x499000
        -- 0x0001deb0 ADDI
        S.R15 = BitAnd((S.R15 + (-1436)), 0xFFFFFFFF)
        -- 0x0001deb4 ADDI
        S.R11 = BitAnd((S.R11 + (1556)), 0xFFFFFFFF)
        -- 0x0001deb8 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001debc LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001dec0 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001dec4 SW
        S.mem[(S.R3 + (-508))] = S.R29
        -- 0x0001dec8 SW
        S.mem[(S.R3 + (-500))] = S.R13
        -- 0x0001decc SW
        S.mem[(S.R3 + (-536))] = S.R13
        -- 0x0001ded0 SW
        S.mem[(S.R3 + (-504))] = S.R15
        -- 0x0001ded4 SW
        S.mem[(S.R3 + (-516))] = S.R11
        -- 0x0001ded8 SW
        S.mem[(S.R3 + (-512))] = S.R14
        -- 0x0001dedc ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001dee0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dea4] = 16

EsoDoom.AotBlocks[0x1debc] = function(S)
        -- 0x0001debc LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001dec0 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001dec4 SW
        S.mem[(S.R3 + (-508))] = S.R29
        -- 0x0001dec8 SW
        S.mem[(S.R3 + (-500))] = S.R13
        -- 0x0001decc SW
        S.mem[(S.R3 + (-536))] = S.R13
        -- 0x0001ded0 SW
        S.mem[(S.R3 + (-504))] = S.R15
        -- 0x0001ded4 SW
        S.mem[(S.R3 + (-516))] = S.R11
        -- 0x0001ded8 SW
        S.mem[(S.R3 + (-512))] = S.R14
        -- 0x0001dedc ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001dee0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1debc] = 10

EsoDoom.AotBlocks[0x1dee4] = function(S)
        -- 0x0001dee4 LUI
        S.R15 = 0x69000
        -- 0x0001dee8 LW
        S.R29 = S.mem[(S.R3 + (-536))] or 0
        -- 0x0001deec ADDI
        S.R15 = BitAnd((S.R15 + (-108)), 0xFFFFFFFF)
        -- 0x0001def0 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001def4 JAL
        S.pc = 0x1debc
        return
end
EsoDoom.AotBlockInsnCounts[0x1dee4] = 5

EsoDoom.AotBlocks[0x1def8] = function(S)
        -- 0x0001def8 LUI
        S.R15 = 0x69000
        -- 0x0001defc LW
        S.R29 = S.mem[(S.R3 + (-536))] or 0
        -- 0x0001df00 ADDI
        S.R15 = BitAnd((S.R15 + (-160)), 0xFFFFFFFF)
        -- 0x0001df04 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001df08 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001df0c JAL
        S.pc = 0x1debc
        return
end
EsoDoom.AotBlockInsnCounts[0x1def8] = 6

EsoDoom.AotBlocks[0x1df10] = function(S)
        -- 0x0001df10 LW
        S.R13 = S.mem[(S.R3 + (-840))] or 0
        -- 0x0001df14 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0001df18 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0001df1c LW
        S.R15 = S.mem[(S.R10 + (0))] or 0
        -- 0x0001df20 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001df24 BEQ
        if S.R13 == S.R0 then S.pc = 0x1df58 else S.pc = 0x1df28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1df10] = 6

EsoDoom.AotBlocks[0x1df28] = function(S)
        -- 0x0001df28 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0001df2c BEQ
        if S.R15 == S.R13 then S.pc = 0x1e024 else S.pc = 0x1df30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1df28] = 2

EsoDoom.AotBlocks[0x1df30] = function(S)
        -- 0x0001df30 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1df48 else S.pc = 0x1df34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1df30] = 1

EsoDoom.AotBlocks[0x1df34] = function(S)
        -- 0x0001df34 LW
        S.R15 = S.mem[(S.R10 + (4))] or 0
        -- 0x0001df38 LW
        S.R14 = S.mem[(S.R3 + (-1588))] or 0
        -- 0x0001df3c BEQ
        if S.R15 == S.R14 then S.pc = 0x1e024 else S.pc = 0x1df40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1df34] = 3

EsoDoom.AotBlocks[0x1df40] = function(S)
        -- 0x0001df40 LW
        S.R14 = S.mem[(S.R3 + (-1660))] or 0
        -- 0x0001df44 BEQ
        if S.R15 == S.R14 then S.pc = 0x1e024 else S.pc = 0x1df48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1df40] = 2

EsoDoom.AotBlocks[0x1df48] = function(S)
        -- 0x0001df48 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001df4c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001df50 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0001df54 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1df48] = 4

EsoDoom.AotBlocks[0x1df58] = function(S)
        -- 0x0001df58 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0001df5c BEQ
        if S.R15 == S.R13 then S.pc = 0x1dff4 else S.pc = 0x1df60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1df58] = 2

EsoDoom.AotBlocks[0x1df60] = function(S)
        -- 0x0001df60 ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0001df64 BEQ
        if S.R15 == S.R13 then S.pc = 0x1e1f4 else S.pc = 0x1df68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1df60] = 2

EsoDoom.AotBlocks[0x1df68] = function(S)
        -- 0x0001df68 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001df6c BEQ
        if S.R15 == S.R13 then S.pc = 0x1e160 else S.pc = 0x1df70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1df68] = 2

EsoDoom.AotBlocks[0x1df70] = function(S)
        -- 0x0001df70 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1df48 else S.pc = 0x1df74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1df70] = 1

EsoDoom.AotBlocks[0x1df74] = function(S)
        -- 0x0001df74 LW
        S.R15 = S.mem[(S.R14 + (4))] or 0
        -- 0x0001df78 LW
        S.R13 = S.mem[(S.R14 + (8))] or 0
        -- 0x0001df7c ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001df80 BEQ
        if S.R15 == S.R14 then S.pc = 0x1df48 else S.pc = 0x1df84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1df74] = 4

EsoDoom.AotBlocks[0x1df7c] = function(S)
        -- 0x0001df7c ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001df80 BEQ
        if S.R15 == S.R14 then S.pc = 0x1df48 else S.pc = 0x1df84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1df7c] = 2

EsoDoom.AotBlocks[0x1df84] = function(S)
        -- 0x0001df84 LW
        S.R12 = S.mem[(S.R3 + (-520))] or 0
        -- 0x0001df88 BNE
        if S.R12 ~= S.R0 then S.pc = 0x1e030 else S.pc = 0x1df8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1df84] = 2

EsoDoom.AotBlocks[0x1df8c] = function(S)
        -- 0x0001df8c LW
        S.R12 = S.mem[(S.R3 + (-500))] or 0
        -- 0x0001df90 BEQ
        if S.R12 == S.R0 then S.pc = 0x1e270 else S.pc = 0x1df94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1df8c] = 2

EsoDoom.AotBlocks[0x1df94] = function(S)
        -- 0x0001df94 LW
        S.R14 = S.mem[(S.R3 + (-512))] or 0
        -- 0x0001df98 BEQ
        if S.R14 == S.R0 then S.pc = 0x1dfbc else S.pc = 0x1df9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1df94] = 2

EsoDoom.AotBlocks[0x1df9c] = function(S)
        -- 0x0001df9c ADDI
        S.R14 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0001dfa0 BEQ
        if S.R15 == S.R14 then S.pc = 0x1dfbc else S.pc = 0x1dfa4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1df9c] = 2

EsoDoom.AotBlocks[0x1dfa4] = function(S)
        -- 0x0001dfa4 ADDI
        S.R14 = BitAnd((S.R0 + (27)), 0xFFFFFFFF)
        -- 0x0001dfa8 BEQ
        if S.R15 == S.R14 then S.pc = 0x1dfbc else S.pc = 0x1dfac end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dfa4] = 2

EsoDoom.AotBlocks[0x1dfac] = function(S)
        -- 0x0001dfac LW
        S.R14 = S.mem[(S.R3 + (-1616))] or 0
        -- 0x0001dfb0 BEQ
        if S.R14 == S.R15 then S.pc = 0x1dfbc else S.pc = 0x1dfb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dfac] = 2

EsoDoom.AotBlocks[0x1dfb4] = function(S)
        -- 0x0001dfb4 LW
        S.R14 = S.mem[(S.R3 + (-1620))] or 0
        -- 0x0001dfb8 BNE
        if S.R14 ~= S.R15 then S.pc = 0x1df48 else S.pc = 0x1dfbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dfb4] = 2

EsoDoom.AotBlocks[0x1dfbc] = function(S)
        -- 0x0001dfbc LW
        S.R12 = S.mem[(S.R3 + (-508))] or 0
        -- 0x0001dfc0 LW
        S.R13 = S.mem[(S.R3 + (-516))] or 0
        -- 0x0001dfc4 SW
        S.mem[(S.R3 + (-500))] = S.R0
        -- 0x0001dfc8 SW
        S.mem[(S.R3 + (-536))] = S.R12
        -- 0x0001dfcc BEQ
        if S.R13 == S.R0 then S.pc = 0x1dfe0 else S.pc = 0x1dfd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dfbc] = 5

EsoDoom.AotBlocks[0x1dfd0] = function(S)
        -- 0x0001dfd0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001dfd4 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0001dfd8 JALR
        do local t = S.R13 + (0); S.R1 = 0x1dfdc; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dfd0] = 3

EsoDoom.AotBlocks[0x1dfe0] = function(S)
        -- 0x0001dfe0 SW
        S.mem[(S.R3 + (-536))] = S.R0
        -- 0x0001dfe4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001dfe8 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001dfec ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0001dff0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dfe0] = 5

EsoDoom.AotBlocks[0x1dfe4] = function(S)
        -- 0x0001dfe4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001dfe8 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001dfec ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0001dff0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dfe4] = 4

EsoDoom.AotBlocks[0x1dfe8] = function(S)
        -- 0x0001dfe8 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001dfec ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0001dff0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dfe8] = 3

EsoDoom.AotBlocks[0x1dff4] = function(S)
        -- 0x0001dff4 LW
        S.R15 = S.mem[(S.R3 + (-536))] or 0
        -- 0x0001dff8 BEQ
        if S.R15 == S.R0 then S.pc = 0x1e4d8 else S.pc = 0x1dffc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dff4] = 2

EsoDoom.AotBlocks[0x1dffc] = function(S)
        -- 0x0001dffc LW
        S.R15 = S.mem[(S.R3 + (-500))] or 0
        -- 0x0001e000 BEQ
        if S.R15 == S.R0 then S.pc = 0x1e344 else S.pc = 0x1e004 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1dffc] = 2

EsoDoom.AotBlocks[0x1e000] = function(S)
        -- 0x0001e000 BEQ
        if S.R15 == S.R0 then S.pc = 0x1e344 else S.pc = 0x1e004 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e000] = 1

EsoDoom.AotBlocks[0x1e004] = function(S)
        -- 0x0001e004 LW
        S.R15 = S.mem[(S.R3 + (-516))] or 0
        -- 0x0001e008 LUI
        S.R17 = 0x1d000
        -- 0x0001e00c ADDI
        S.R17 = BitAnd((S.R17 + (1504)), 0xFFFFFFFF)
        -- 0x0001e010 BNE
        if S.R15 ~= S.R17 then S.pc = 0x1e34c else S.pc = 0x1e014 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e004] = 4

EsoDoom.AotBlocks[0x1e014] = function(S)
        -- 0x0001e014 LW
        S.R15 = S.mem[(S.R3 + (-772))] or 0
        -- 0x0001e018 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1e024 else S.pc = 0x1e01c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e014] = 2

EsoDoom.AotBlocks[0x1e01c] = function(S)
        -- 0x0001e01c ADDI
        S.R10 = BitAnd((S.R0 + (105)), 0xFFFFFFFF)
        -- 0x0001e020 JAL
        S.R1 = 0x1e024
        S.pc = 0x1c020
        return
end
EsoDoom.AotBlockInsnCounts[0x1e01c] = 2

EsoDoom.AotBlocks[0x1e024] = function(S)
        -- 0x0001e024 JAL
        S.R1 = 0x1e028
        S.pc = 0x1ba5c
        return
end
EsoDoom.AotBlockInsnCounts[0x1e024] = 1

EsoDoom.AotBlocks[0x1e028] = function(S)
        -- 0x0001e028 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001e02c JAL
        S.pc = 0x1dfe8
        return
end
EsoDoom.AotBlockInsnCounts[0x1e028] = 2

EsoDoom.AotBlocks[0x1e030] = function(S)
        -- 0x0001e030 ADDI
        S.R12 = BitAnd((S.R0 + (27)), 0xFFFFFFFF)
        -- 0x0001e034 BEQ
        if S.R15 == S.R12 then S.pc = 0x1e4f0 else S.pc = 0x1e038 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e030] = 2

EsoDoom.AotBlocks[0x1e038] = function(S)
        -- 0x0001e038 ADDI
        S.R12 = BitAnd((S.R0 + (127)), 0xFFFFFFFF)
        -- 0x0001e03c BEQ
        if S.R15 == S.R12 then S.pc = 0x1e49c else S.pc = 0x1e040 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e038] = 2

EsoDoom.AotBlocks[0x1e040] = function(S)
        -- 0x0001e040 ADDI
        S.R12 = BitAnd((S.R0 + (13)), 0xFFFFFFFF)
        -- 0x0001e044 BEQ
        if S.R15 == S.R12 then S.pc = 0x1e528 else S.pc = 0x1e048 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e040] = 2

EsoDoom.AotBlocks[0x1e048] = function(S)
        -- 0x0001e048 LW
        S.R14 = S.mem[(S.R3 + (-1356))] or 0
        -- 0x0001e04c BNE
        if S.R14 ~= S.R0 then S.pc = 0x1e054 else S.pc = 0x1e050 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e048] = 2

EsoDoom.AotBlocks[0x1e050] = function(S)
        -- 0x0001e050 ADDI
        S.R15 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0001e054 LUI
        S.R11 = 0x47c000
        -- 0x0001e058 ADDI
        S.R11 = BitAnd((S.R11 + (1409)), 0xFFFFFFFF)
        -- 0x0001e05c ADD
        S.R14 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0001e060 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001e064 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001e068 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x0001e06c BNE
        if S.R14 ~= S.R13 then S.pc = 0x1e074 else S.pc = 0x1e070 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e050] = 8

EsoDoom.AotBlocks[0x1e054] = function(S)
        -- 0x0001e054 LUI
        S.R11 = 0x47c000
        -- 0x0001e058 ADDI
        S.R11 = BitAnd((S.R11 + (1409)), 0xFFFFFFFF)
        -- 0x0001e05c ADD
        S.R14 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0001e060 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001e064 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001e068 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x0001e06c BNE
        if S.R14 ~= S.R13 then S.pc = 0x1e074 else S.pc = 0x1e070 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e054] = 7

EsoDoom.AotBlocks[0x1e070] = function(S)
        -- 0x0001e070 ADDI
        S.R15 = BitAnd((S.R15 + (-32)), 0xFFFFFFFF)
        -- 0x0001e074 ADDI
        S.R14 = BitAnd((S.R15 + (-32)), 0xFFFFFFFF)
        -- 0x0001e078 ADDI
        S.R13 = BitAnd((S.R0 + (63)), 0xFFFFFFFF)
        -- 0x0001e07c BLTU
        if S.R13 < S.R14 then S.pc = 0x1dfe4 else S.pc = 0x1e080 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e070] = 4

EsoDoom.AotBlocks[0x1e074] = function(S)
        -- 0x0001e074 ADDI
        S.R14 = BitAnd((S.R15 + (-32)), 0xFFFFFFFF)
        -- 0x0001e078 ADDI
        S.R13 = BitAnd((S.R0 + (63)), 0xFFFFFFFF)
        -- 0x0001e07c BLTU
        if S.R13 < S.R14 then S.pc = 0x1dfe4 else S.pc = 0x1e080 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e074] = 3

EsoDoom.AotBlocks[0x1e080] = function(S)
        -- 0x0001e080 LW
        S.R28 = S.mem[(S.R3 + (-528))] or 0
        -- 0x0001e084 ADDI
        S.R14 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x0001e088 BLT
        do local a = S.R14; local b = S.R28
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1dfe4 else S.pc = 0x1e08c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e080] = 3

EsoDoom.AotBlocks[0x1e08c] = function(S)
        -- 0x0001e08c LW
        S.R5 = S.mem[(S.R3 + (-524))] or 0
        -- 0x0001e090 LUI
        S.R29 = 0x499000
        -- 0x0001e094 ADDI
        S.R29 = BitAnd((S.R29 + (-1196)), 0xFFFFFFFF)
        -- 0x0001e098 SLLI
        S.R31 = BitAnd((S.R5 * 2), 0xFFFFFFFF)
        -- 0x0001e09c ADD
        S.R13 = BitAnd((S.R31 + S.R5), 0xFFFFFFFF)
        -- 0x0001e0a0 SLLI
        S.R13 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0001e0a4 ADD
        S.R13 = BitAnd((S.R29 + S.R13), 0xFFFFFFFF)
        -- 0x0001e0a8 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0001e0ac SW
        S.mem[(S.R2 + (20))] = S.R5
        -- 0x0001e0b0 SW
        S.mem[(S.R2 + (16))] = S.R31
        -- 0x0001e0b4 SW
        S.mem[(S.R2 + (24))] = S.R28
        -- 0x0001e0b8 SW
        S.mem[(S.R2 + (28))] = S.R15
        -- 0x0001e0bc SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x0001e0c0 JAL
        S.R1 = 0x1e0c4
        S.pc = 0x549fc
        return
end
EsoDoom.AotBlockInsnCounts[0x1e08c] = 14

EsoDoom.AotBlocks[0x1e0c4] = function(S)
        -- 0x0001e0c4 LUI
        S.R15 = 0x499000
        -- 0x0001e0c8 ADDI
        S.R29 = BitAnd((S.R15 + (-1196)), 0xFFFFFFFF)
        -- 0x0001e0cc LW
        S.R31 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001e0d0 LW
        S.R5 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001e0d4 LW
        S.R28 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001e0d8 LW
        S.R15 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001e0dc BEQ
        if S.R10 == S.R0 then S.pc = 0x1e7a0 else S.pc = 0x1e0e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e0c4] = 7

EsoDoom.AotBlocks[0x1e0e0] = function(S)
        -- 0x0001e0e0 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001e0e4 LUI
        S.R7 = 0x499000
        -- 0x0001e0e8 LUI
        S.R14 = 0x47c000
        -- 0x0001e0ec ADD
        S.R16 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0001e0f0 ADDI
        S.R7 = BitAnd((S.R7 + (-1732)), 0xFFFFFFFF)
        -- 0x0001e0f4 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001e0f8 ADDI
        S.R6 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001e0fc ADDI
        S.R17 = BitAnd((S.R0 + (62)), 0xFFFFFFFF)
        -- 0x0001e100 ADDI
        S.R11 = BitAnd((S.R14 + (1409)), 0xFFFFFFFF)
        -- 0x0001e104 JAL
        S.pc = 0x1e114
        return
end
EsoDoom.AotBlockInsnCounts[0x1e0e0] = 10

EsoDoom.AotBlocks[0x1e108] = function(S)
        -- 0x0001e108 ADDI
        S.R10 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x0001e10c ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0001e110 BEQ
        if S.R13 == S.R16 then S.pc = 0x1e798 else S.pc = 0x1e114 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e108] = 3

EsoDoom.AotBlocks[0x1e10c] = function(S)
        -- 0x0001e10c ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0001e110 BEQ
        if S.R13 == S.R16 then S.pc = 0x1e798 else S.pc = 0x1e114 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e10c] = 2

EsoDoom.AotBlocks[0x1e114] = function(S)
        -- 0x0001e114 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001e118 ADD
        S.R12 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x0001e11c LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001e120 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x3)
        -- 0x0001e124 BNE
        if S.R12 ~= S.R6 then S.pc = 0x1e12c else S.pc = 0x1e128 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e114] = 5

EsoDoom.AotBlocks[0x1e128] = function(S)
        -- 0x0001e128 ADDI
        S.R14 = BitAnd((S.R14 + (-32)), 0xFFFFFFFF)
        -- 0x0001e12c ADDI
        S.R14 = BitAnd((S.R14 + (-33)), 0xFFFFFFFF)
        -- 0x0001e130 SLLI
        S.R12 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0001e134 BLTU
        if S.R17 < S.R14 then S.pc = 0x1e108 else S.pc = 0x1e138 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e128] = 4

EsoDoom.AotBlocks[0x1e12c] = function(S)
        -- 0x0001e12c ADDI
        S.R14 = BitAnd((S.R14 + (-33)), 0xFFFFFFFF)
        -- 0x0001e130 SLLI
        S.R12 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0001e134 BLTU
        if S.R17 < S.R14 then S.pc = 0x1e108 else S.pc = 0x1e138 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e12c] = 3

EsoDoom.AotBlocks[0x1e138] = function(S)
        -- 0x0001e138 ADD
        S.R12 = BitAnd((S.R7 + S.R12), 0xFFFFFFFF)
        -- 0x0001e13c LW
        S.R12 = S.mem[(S.R12 + (0))] or 0
        -- 0x0001e140 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001e144 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001e148 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x0001e14c OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x0001e150 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x0001e154 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x0001e158 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0001e15c JAL
        S.pc = 0x1e10c
        return
end
EsoDoom.AotBlockInsnCounts[0x1e138] = 10

EsoDoom.AotBlocks[0x1e154] = function(S)
        -- 0x0001e154 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x0001e158 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0001e15c JAL
        S.pc = 0x1e10c
        return
end
EsoDoom.AotBlockInsnCounts[0x1e154] = 3

EsoDoom.AotBlocks[0x1e160] = function(S)
        -- 0x0001e160 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0001e164 JAL
        S.R1 = 0x1e168
        S.pc = 0x1bf8c
        return
end
EsoDoom.AotBlockInsnCounts[0x1e160] = 2

EsoDoom.AotBlocks[0x1e168] = function(S)
        -- 0x0001e168 LW
        S.R15 = S.mem[(S.R3 + (-560))] or 0
        -- 0x0001e16c LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001e170 BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1e33c else S.pc = 0x1e174 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e168] = 3

EsoDoom.AotBlocks[0x1e174] = function(S)
        -- 0x0001e174 LW
        S.R10 = S.mem[(S.R3 + (-564))] or 0
        -- 0x0001e178 LW
        S.R15 = S.mem[(S.R14 + (12))] or 0
        -- 0x0001e17c LW
        S.R13 = S.mem[(S.R3 + (-568))] or 0
        -- 0x0001e180 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0001e184 SW
        S.mem[(S.R3 + (-564))] = S.R15
        -- 0x0001e188 ADDI
        S.R10 = BitAnd((S.R13 + (-30)), 0xFFFFFFFF)
        -- 0x0001e18c BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1e628 else S.pc = 0x1e190 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e174] = 7

EsoDoom.AotBlocks[0x1e190] = function(S)
        -- 0x0001e190 ADDI
        S.R13 = BitAnd((S.R13 + (30)), 0xFFFFFFFF)
        -- 0x0001e194 BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1e710 else S.pc = 0x1e198 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e190] = 2

EsoDoom.AotBlocks[0x1e198] = function(S)
        -- 0x0001e198 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001e19c LW
        S.R10 = S.mem[(S.R3 + (-572))] or 0
        -- 0x0001e1a0 LW
        S.R13 = S.mem[(S.R14 + (8))] or 0
        -- 0x0001e1a4 LW
        S.R12 = S.mem[(S.R3 + (-576))] or 0
        -- 0x0001e1a8 ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0001e1ac SW
        S.mem[(S.R3 + (-572))] = S.R13
        -- 0x0001e1b0 ADDI
        S.R10 = BitAnd((S.R12 + (-30)), 0xFFFFFFFF)
        -- 0x0001e1b4 BLT
        do local a = S.R13; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1e5f4 else S.pc = 0x1e1b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e198] = 8

EsoDoom.AotBlocks[0x1e19c] = function(S)
        -- 0x0001e19c LW
        S.R10 = S.mem[(S.R3 + (-572))] or 0
        -- 0x0001e1a0 LW
        S.R13 = S.mem[(S.R14 + (8))] or 0
        -- 0x0001e1a4 LW
        S.R12 = S.mem[(S.R3 + (-576))] or 0
        -- 0x0001e1a8 ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0001e1ac SW
        S.mem[(S.R3 + (-572))] = S.R13
        -- 0x0001e1b0 ADDI
        S.R10 = BitAnd((S.R12 + (-30)), 0xFFFFFFFF)
        -- 0x0001e1b4 BLT
        do local a = S.R13; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1e5f4 else S.pc = 0x1e1b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e19c] = 7

EsoDoom.AotBlocks[0x1e1b8] = function(S)
        -- 0x0001e1b8 ADDI
        S.R12 = BitAnd((S.R12 + (30)), 0xFFFFFFFF)
        -- 0x0001e1bc BLT
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1e734 else S.pc = 0x1e1c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e1b8] = 2

EsoDoom.AotBlocks[0x1e1c0] = function(S)
        -- 0x0001e1c0 LW
        S.R13 = S.mem[(S.R14 + (4))] or 0
        -- 0x0001e1c4 ANDI
        S.R12 = EsoDoom.BitAnd(S.R13, 0x1)
        -- 0x0001e1c8 BNE
        if S.R12 ~= S.R0 then S.pc = 0x1e5cc else S.pc = 0x1e1cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e1c0] = 3

EsoDoom.AotBlocks[0x1e1cc] = function(S)
        -- 0x0001e1cc ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x2)
        -- 0x0001e1d0 BEQ
        if S.R13 == S.R0 then S.pc = 0x1df7c else S.pc = 0x1e1d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e1cc] = 2

EsoDoom.AotBlocks[0x1e1d4] = function(S)
        -- 0x0001e1d4 LW
        S.R15 = S.mem[(S.R3 + (-1608))] or 0
        -- 0x0001e1d8 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0001e1dc JAL
        S.R1 = 0x1e1e0
        S.pc = 0x1bf8c
        return
end
EsoDoom.AotBlockInsnCounts[0x1e1d4] = 3

EsoDoom.AotBlocks[0x1e1e0] = function(S)
        -- 0x0001e1e0 ADDI
        S.R14 = BitAnd((S.R10 + (15)), 0xFFFFFFFF)
        -- 0x0001e1e4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001e1e8 SW
        S.mem[(S.R3 + (-560))] = S.R14
        -- 0x0001e1ec ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001e1f0 JAL
        S.pc = 0x1df7c
        return
end
EsoDoom.AotBlockInsnCounts[0x1e1e0] = 5

EsoDoom.AotBlocks[0x1e1f4] = function(S)
        -- 0x0001e1f4 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0001e1f8 JAL
        S.R1 = 0x1e1fc
        S.pc = 0x1bf8c
        return
end
EsoDoom.AotBlockInsnCounts[0x1e1f4] = 2

EsoDoom.AotBlocks[0x1e1fc] = function(S)
        -- 0x0001e1fc LW
        S.R15 = S.mem[(S.R3 + (-556))] or 0
        -- 0x0001e200 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001e204 BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1e334 else S.pc = 0x1e208 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e1fc] = 3

EsoDoom.AotBlocks[0x1e208] = function(S)
        -- 0x0001e208 LW
        S.R15 = S.mem[(S.R14 + (12))] or 0
        -- 0x0001e20c BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1e6bc else S.pc = 0x1e210 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e208] = 2

EsoDoom.AotBlocks[0x1e20c] = function(S)
        -- 0x0001e20c BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1e6bc else S.pc = 0x1e210 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e20c] = 1

EsoDoom.AotBlocks[0x1e210] = function(S)
        -- 0x0001e210 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1e704 else S.pc = 0x1e214 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e210] = 1

EsoDoom.AotBlocks[0x1e214] = function(S)
        -- 0x0001e214 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001e218 LW
        S.R13 = S.mem[(S.R14 + (8))] or 0
        -- 0x0001e21c BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1e698 else S.pc = 0x1e220 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e214] = 3

EsoDoom.AotBlocks[0x1e218] = function(S)
        -- 0x0001e218 LW
        S.R13 = S.mem[(S.R14 + (8))] or 0
        -- 0x0001e21c BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1e698 else S.pc = 0x1e220 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e218] = 2

EsoDoom.AotBlocks[0x1e220] = function(S)
        -- 0x0001e220 BNE
        if S.R13 ~= S.R0 then S.pc = 0x1e6e0 else S.pc = 0x1e224 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e220] = 1

EsoDoom.AotBlocks[0x1e224] = function(S)
        -- 0x0001e224 LW
        S.R13 = S.mem[(S.R14 + (4))] or 0
        -- 0x0001e228 ANDI
        S.R11 = EsoDoom.BitAnd(S.R13, 0x1)
        -- 0x0001e22c BNE
        if S.R11 ~= S.R0 then S.pc = 0x1e5a4 else S.pc = 0x1e230 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e224] = 3

EsoDoom.AotBlocks[0x1e230] = function(S)
        -- 0x0001e230 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x2)
        -- 0x0001e234 BNE
        if S.R13 ~= S.R0 then S.pc = 0x1e580 else S.pc = 0x1e238 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e230] = 2

EsoDoom.AotBlocks[0x1e238] = function(S)
        -- 0x0001e238 LW
        S.R11 = S.mem[(S.R3 + (-1704))] or 0
        -- 0x0001e23c BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1e578 else S.pc = 0x1e240 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e238] = 2

EsoDoom.AotBlocks[0x1e240] = function(S)
        -- 0x0001e240 LW
        S.R13 = S.mem[(S.R14 + (4))] or 0
        -- 0x0001e244 SRA
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x0001e248 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x1)
        -- 0x0001e24c BEQ
        if S.R13 == S.R0 then S.pc = 0x1df7c else S.pc = 0x1e250 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e240] = 4

EsoDoom.AotBlocks[0x1e250] = function(S)
        -- 0x0001e250 LW
        S.R15 = S.mem[(S.R3 + (-1588))] or 0
        -- 0x0001e254 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0001e258 JAL
        S.R1 = 0x1e25c
        S.pc = 0x1bf8c
        return
end
EsoDoom.AotBlockInsnCounts[0x1e250] = 3

EsoDoom.AotBlocks[0x1e25c] = function(S)
        -- 0x0001e25c ADDI
        S.R14 = BitAnd((S.R10 + (5)), 0xFFFFFFFF)
        -- 0x0001e260 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001e264 SW
        S.mem[(S.R3 + (-556))] = S.R14
        -- 0x0001e268 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001e26c JAL
        S.pc = 0x1df7c
        return
end
EsoDoom.AotBlockInsnCounts[0x1e25c] = 5

