-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x3a7a4] = function(S)
        -- 0x0003a7a4 SW
        S.mem[(S.R22 + (0))] = S.R10
        -- 0x0003a7a8 LBU
        do local a = S.R26 + (13); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a7ac LBU
        do local a = S.R26 + (12); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a7b0 ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x0003a7b4 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003a7b8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0003a7bc SH
        do local a = S.R10 + (8)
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
        -- 0x0003a7c0 LBU
        do local a = S.R26 + (15); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a7c4 LBU
        do local a = S.R26 + (14); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a7c8 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003a7cc SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003a7d0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0003a7d4 SH
        do local a = S.R10 + (10)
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
        -- 0x0003a7d8 LBU
        do local a = S.R26 + (21); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a7dc LBU
        do local a = S.R26 + (20); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a7e0 ADDI
        S.R25 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003a7e4 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003a7e8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0003a7ec SH
        do local a = S.R10 + (20)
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
        -- 0x0003a7f0 JAL
        S.R1 = 0x3a7f4
        S.pc = 0x4bad8
        return
end
EsoDoom.AotBlockInsnCounts[0x3a7a4] = 20

EsoDoom.AotBlocks[0x3a7f4] = function(S)
        -- 0x0003a7f4 LH
        do local a = S.R25 + (20); local m = a % 4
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
        -- 0x0003a7f8 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a894 else S.pc = 0x3a7fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a7f4] = 2

EsoDoom.AotBlocks[0x3a7fc] = function(S)
        -- 0x0003a7fc ADDI
        S.R26 = BitAnd((S.R26 + (22)), 0xFFFFFFFF)
        -- 0x0003a800 ADDI
        S.R24 = BitAnd((S.R25 + (24)), 0xFFFFFFFF)
        -- 0x0003a804 ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a808 ADDI
        S.R23 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003a80c LBU
        do local a = S.R26 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a810 LBU
        do local a = S.R26 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a814 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003a818 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0003a81c SH
        do local a = S.R24 + (0)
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
        -- 0x0003a820 LBU
        do local a = S.R26 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a824 LBU
        do local a = S.R26 + (2); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a828 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003a82c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0003a830 SH
        do local a = S.R24 + (2)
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
        -- 0x0003a834 LBU
        do local a = S.R26 + (5); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a838 LBU
        do local a = S.R26 + (4); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a83c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003a840 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0003a844 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0003a848 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0003a84c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003a850 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x0003a854 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003a858 SW
        S.mem[(S.R24 + (4))] = S.R15
        -- 0x0003a85c BEQ
        if S.R15 == S.R23 then S.pc = 0x3a878 else S.pc = 0x3a860 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a7fc] = 25

EsoDoom.AotBlocks[0x3a80c] = function(S)
        -- 0x0003a80c LBU
        do local a = S.R26 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a810 LBU
        do local a = S.R26 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a814 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003a818 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0003a81c SH
        do local a = S.R24 + (0)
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
        -- 0x0003a820 LBU
        do local a = S.R26 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a824 LBU
        do local a = S.R26 + (2); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a828 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003a82c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0003a830 SH
        do local a = S.R24 + (2)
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
        -- 0x0003a834 LBU
        do local a = S.R26 + (5); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a838 LBU
        do local a = S.R26 + (4); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003a83c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003a840 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0003a844 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0003a848 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0003a84c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003a850 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x0003a854 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003a858 SW
        S.mem[(S.R24 + (4))] = S.R15
        -- 0x0003a85c BEQ
        if S.R15 == S.R23 then S.pc = 0x3a878 else S.pc = 0x3a860 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a80c] = 21

EsoDoom.AotBlocks[0x3a860] = function(S)
        -- 0x0003a860 LH
        do local a = S.R25 + (20); local m = a % 4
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
        -- 0x0003a864 ADDI
        S.R22 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x0003a868 ADDI
        S.R26 = BitAnd((S.R26 + (10)), 0xFFFFFFFF)
        -- 0x0003a86c BGE
        do local a = S.R22; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a894 else S.pc = 0x3a870 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a860] = 4

EsoDoom.AotBlocks[0x3a870] = function(S)
        -- 0x0003a870 ADDI
        S.R24 = BitAnd((S.R24 + (8)), 0xFFFFFFFF)
        -- 0x0003a874 JAL
        S.pc = 0x3a80c
        return
end
EsoDoom.AotBlockInsnCounts[0x3a870] = 2

EsoDoom.AotBlocks[0x3a878] = function(S)
        -- 0x0003a878 LW
        S.R10 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003a87c ADDI
        S.R11 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0003a880 ADDI
        S.R22 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x0003a884 JAL
        S.R1 = 0x3a888
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x3a878] = 4

EsoDoom.AotBlocks[0x3a888] = function(S)
        -- 0x0003a888 LH
        do local a = S.R25 + (20); local m = a % 4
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
        -- 0x0003a88c ADDI
        S.R26 = BitAnd((S.R26 + (10)), 0xFFFFFFFF)
        -- 0x0003a890 BLT
        do local a = S.R22; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3a870 else S.pc = 0x3a894 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a888] = 3

EsoDoom.AotBlocks[0x3a894] = function(S)
        -- 0x0003a894 LH
        do local a = S.R25 + (8); local m = a % 4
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
        -- 0x0003a898 LW
        S.R15 = S.mem[(S.R3 + (-32))] or 0
        -- 0x0003a89c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a8a0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003a8a4 SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x0003a8a8 ADD
        S.R22 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x0003a8ac JAL
        S.R1 = 0x3a8b0
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x3a894] = 7

EsoDoom.AotBlocks[0x3a8b0] = function(S)
        -- 0x0003a8b0 SW
        S.mem[(S.R22 + (0))] = S.R10
        -- 0x0003a8b4 LH
        do local a = S.R25 + (8); local m = a % 4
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
        -- 0x0003a8b8 LW
        S.R15 = S.mem[(S.R3 + (-36))] or 0
        -- 0x0003a8bc ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a8c0 SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x0003a8c4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003a8c8 ADD
        S.R22 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x0003a8cc JAL
        S.R1 = 0x3a8d0
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x3a8b0] = 8

EsoDoom.AotBlocks[0x3a8d0] = function(S)
        -- 0x0003a8d0 LH
        do local a = S.R25 + (8); local m = a % 4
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
        -- 0x0003a8d4 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003a8d8 SW
        S.mem[(S.R22 + (0))] = S.R10
        -- 0x0003a8dc ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0003a8e0 BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3aa8c else S.pc = 0x3a8e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a8d0] = 5

EsoDoom.AotBlocks[0x3a8e4] = function(S)
        -- 0x0003a8e4 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003a8e8 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003a8ec BGE
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a8e4 else S.pc = 0x3a8f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a8e4] = 3

EsoDoom.AotBlocks[0x3a8f0] = function(S)
        -- 0x0003a8f0 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0003a8f4 LW
        S.R12 = S.mem[(S.R3 + (-20))] or 0
        -- 0x0003a8f8 LH
        do local a = S.R25 + (10); local m = a % 4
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
        -- 0x0003a8fc LW
        S.R15 = S.mem[(S.R3 + (-24))] or 0
        -- 0x0003a900 ADD
        S.R12 = BitAnd((S.R12 + S.R18), 0xFFFFFFFF)
        -- 0x0003a904 SW
        S.mem[(S.R12 + (0))] = S.R14
        -- 0x0003a908 ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x0003a90c SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0003a910 SW
        S.mem[(S.R15 + (0))] = S.R13
        -- 0x0003a914 LW
        S.R15 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003a918 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0003a91c ADDI
        S.R20 = BitAnd((S.R20 + (4)), 0xFFFFFFFF)
        -- 0x0003a920 BLT
        do local a = S.R9; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3a734 else S.pc = 0x3a924 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a8f0] = 13

EsoDoom.AotBlocks[0x3a8f4] = function(S)
        -- 0x0003a8f4 LW
        S.R12 = S.mem[(S.R3 + (-20))] or 0
        -- 0x0003a8f8 LH
        do local a = S.R25 + (10); local m = a % 4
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
        -- 0x0003a8fc LW
        S.R15 = S.mem[(S.R3 + (-24))] or 0
        -- 0x0003a900 ADD
        S.R12 = BitAnd((S.R12 + S.R18), 0xFFFFFFFF)
        -- 0x0003a904 SW
        S.mem[(S.R12 + (0))] = S.R14
        -- 0x0003a908 ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x0003a90c SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0003a910 SW
        S.mem[(S.R15 + (0))] = S.R13
        -- 0x0003a914 LW
        S.R15 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003a918 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0003a91c ADDI
        S.R20 = BitAnd((S.R20 + (4)), 0xFFFFFFFF)
        -- 0x0003a920 BLT
        do local a = S.R9; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3a734 else S.pc = 0x3a924 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a8f4] = 12

EsoDoom.AotBlocks[0x3a924] = function(S)
        -- 0x0003a924 LW
        S.R22 = S.mem[(S.R2 + (80))] or 0
        -- 0x0003a928 LW
        S.R23 = S.mem[(S.R2 + (76))] or 0
        -- 0x0003a92c LW
        S.R24 = S.mem[(S.R2 + (72))] or 0
        -- 0x0003a930 LW
        S.R25 = S.mem[(S.R2 + (68))] or 0
        -- 0x0003a934 LW
        S.R26 = S.mem[(S.R2 + (64))] or 0
        -- 0x0003a938 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003a93c JAL
        S.R1 = 0x3a940
        S.pc = 0x4af28
        return
end
EsoDoom.AotBlockInsnCounts[0x3a924] = 7

EsoDoom.AotBlocks[0x3a938] = function(S)
        -- 0x0003a938 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003a93c JAL
        S.R1 = 0x3a940
        S.pc = 0x4af28
        return
end
EsoDoom.AotBlockInsnCounts[0x3a938] = 2

EsoDoom.AotBlocks[0x3a940] = function(S)
        -- 0x0003a940 LUI
        S.R15 = 0x6a000
        -- 0x0003a944 ADDI
        S.R10 = BitAnd((S.R15 + (-984)), 0xFFFFFFFF)
        -- 0x0003a948 JAL
        S.R1 = 0x3a94c
        S.pc = 0x4aa4c
        return
end
EsoDoom.AotBlockInsnCounts[0x3a940] = 3

EsoDoom.AotBlocks[0x3a94c] = function(S)
        -- 0x0003a94c LW
        S.R15 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003a950 BEQ
        if S.R15 == S.R0 then S.pc = 0x3a960 else S.pc = 0x3a954 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a94c] = 2

EsoDoom.AotBlocks[0x3a954] = function(S)
        -- 0x0003a954 LUI
        S.R15 = 0x6a000
        -- 0x0003a958 ADDI
        S.R10 = BitAnd((S.R15 + (-972)), 0xFFFFFFFF)
        -- 0x0003a95c JAL
        S.R1 = 0x3a960
        S.pc = 0x4aa4c
        return
end
EsoDoom.AotBlockInsnCounts[0x3a954] = 3

EsoDoom.AotBlocks[0x3a960] = function(S)
        -- 0x0003a960 LW
        S.R15 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003a964 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a980 else S.pc = 0x3a968 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a960] = 2

EsoDoom.AotBlocks[0x3a968] = function(S)
        -- 0x0003a968 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a96c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003a970 JAL
        S.R1 = 0x3a974
        S.pc = 0x3a230
        return
end
EsoDoom.AotBlockInsnCounts[0x3a968] = 3

EsoDoom.AotBlocks[0x3a96c] = function(S)
        -- 0x0003a96c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003a970 JAL
        S.R1 = 0x3a974
        S.pc = 0x3a230
        return
end
EsoDoom.AotBlockInsnCounts[0x3a96c] = 2

EsoDoom.AotBlocks[0x3a974] = function(S)
        -- 0x0003a974 LW
        S.R15 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003a978 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0003a97c BLT
        do local a = S.R8; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3a96c else S.pc = 0x3a980 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a974] = 3

EsoDoom.AotBlocks[0x3a980] = function(S)
        -- 0x0003a980 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003a984 SLLI
        S.R10 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003a988 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a98c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003a990 JAL
        S.R1 = 0x3a994
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x3a980] = 5

EsoDoom.AotBlocks[0x3a994] = function(S)
        -- 0x0003a994 LW
        S.R14 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003a998 SW
        S.mem[(S.R3 + (-48))] = S.R10
        -- 0x0003a99c BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3a9b8 else S.pc = 0x3a9a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a994] = 3

EsoDoom.AotBlocks[0x3a9a0] = function(S)
        -- 0x0003a9a0 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a9a4 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x0003a9a8 LW
        S.R14 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003a9ac ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003a9b0 ADDI
        S.R10 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x0003a9b4 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3a9a4 else S.pc = 0x3a9b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a9a0] = 6

EsoDoom.AotBlocks[0x3a9a4] = function(S)
        -- 0x0003a9a4 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x0003a9a8 LW
        S.R14 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003a9ac ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003a9b0 ADDI
        S.R10 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x0003a9b4 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3a9a4 else S.pc = 0x3a9b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a9a4] = 5

EsoDoom.AotBlocks[0x3a9b8] = function(S)
        -- 0x0003a9b8 SLLI
        S.R10 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0003a9bc ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a9c0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003a9c4 JAL
        S.R1 = 0x3a9c8
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x3a9b8] = 4

EsoDoom.AotBlocks[0x3a9c8] = function(S)
        -- 0x0003a9c8 LW
        S.R12 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003a9cc ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a9d0 SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x0003a9d4 SW
        S.mem[(S.R3 + (-16))] = S.R10
        -- 0x0003a9d8 JAL
        S.R1 = 0x3a9dc
        S.pc = 0x548a8
        return
end
EsoDoom.AotBlockInsnCounts[0x3a9c8] = 5

EsoDoom.AotBlocks[0x3a9dc] = function(S)
        -- 0x0003a9dc LW
        S.R15 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003a9e0 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3aa4c else S.pc = 0x3a9e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3a9dc] = 2

EsoDoom.AotBlocks[0x3a9e4] = function(S)
        -- 0x0003a9e4 LW
        S.R15 = S.mem[(S.R3 + (-12))] or 0
        -- 0x0003a9e8 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003a9ec SLLI
        S.R8 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x0003a9f0 ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0003a9f4 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003a9f8 SW
        S.mem[(S.R10 + (12))] = S.R9
        -- 0x0003a9fc JAL
        S.R1 = 0x3aa00
        S.pc = 0x49ebc
        return
end
EsoDoom.AotBlockInsnCounts[0x3a9e4] = 7

EsoDoom.AotBlocks[0x3a9ec] = function(S)
        -- 0x0003a9ec SLLI
        S.R8 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x0003a9f0 ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0003a9f4 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003a9f8 SW
        S.mem[(S.R10 + (12))] = S.R9
        -- 0x0003a9fc JAL
        S.R1 = 0x3aa00
        S.pc = 0x49ebc
        return
end
EsoDoom.AotBlockInsnCounts[0x3a9ec] = 5

EsoDoom.AotBlocks[0x3aa00] = function(S)
        -- 0x0003aa00 LW
        S.R13 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003aa04 LW
        S.R14 = S.mem[(S.R3 + (-16))] or 0
        -- 0x0003aa08 REMU
        do local a = S.R10; local b = S.R13; local r
          if b == 0 then r = a else r = a % b end
          S.R10 = r end
        -- 0x0003aa0c SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003aa10 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0003aa14 LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x0003aa18 BEQ
        if S.R15 == S.R0 then S.pc = 0x3aa2c else S.pc = 0x3aa1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3aa00] = 7

EsoDoom.AotBlocks[0x3aa1c] = function(S)
        -- 0x0003aa1c ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003aa20 LW
        S.R15 = S.mem[(S.R15 + (16))] or 0
        -- 0x0003aa24 BNE
        if S.R15 ~= S.R0 then S.pc = 0x3aa1c else S.pc = 0x3aa28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3aa1c] = 3

EsoDoom.AotBlocks[0x3aa28] = function(S)
        -- 0x0003aa28 ADDI
        S.R14 = BitAnd((S.R14 + (16)), 0xFFFFFFFF)
        -- 0x0003aa2c LW
        S.R15 = S.mem[(S.R3 + (-12))] or 0
        -- 0x0003aa30 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0003aa34 ADD
        S.R8 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0003aa38 LW
        S.R12 = S.mem[(S.R8 + (0))] or 0
        -- 0x0003aa3c SW
        S.mem[(S.R12 + (16))] = S.R0
        -- 0x0003aa40 LW
        S.R12 = S.mem[(S.R8 + (0))] or 0
        -- 0x0003aa44 SW
        S.mem[(S.R14 + (0))] = S.R12
        -- 0x0003aa48 BLT
        do local a = S.R9; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3a9ec else S.pc = 0x3aa4c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3aa28] = 9

EsoDoom.AotBlocks[0x3aa2c] = function(S)
        -- 0x0003aa2c LW
        S.R15 = S.mem[(S.R3 + (-12))] or 0
        -- 0x0003aa30 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0003aa34 ADD
        S.R8 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0003aa38 LW
        S.R12 = S.mem[(S.R8 + (0))] or 0
        -- 0x0003aa3c SW
        S.mem[(S.R12 + (16))] = S.R0
        -- 0x0003aa40 LW
        S.R12 = S.mem[(S.R8 + (0))] or 0
        -- 0x0003aa44 SW
        S.mem[(S.R14 + (0))] = S.R12
        -- 0x0003aa48 BLT
        do local a = S.R9; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3a9ec else S.pc = 0x3aa4c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3aa2c] = 8

EsoDoom.AotBlocks[0x3aa4c] = function(S)
        -- 0x0003aa4c LW
        S.R1 = S.mem[(S.R2 + (108))] or 0
        -- 0x0003aa50 LW
        S.R8 = S.mem[(S.R2 + (104))] or 0
        -- 0x0003aa54 LW
        S.R9 = S.mem[(S.R2 + (100))] or 0
        -- 0x0003aa58 LW
        S.R18 = S.mem[(S.R2 + (96))] or 0
        -- 0x0003aa5c LW
        S.R19 = S.mem[(S.R2 + (92))] or 0
        -- 0x0003aa60 LW
        S.R20 = S.mem[(S.R2 + (88))] or 0
        -- 0x0003aa64 LW
        S.R21 = S.mem[(S.R2 + (84))] or 0
        -- 0x0003aa68 LW
        S.R27 = S.mem[(S.R2 + (60))] or 0
        -- 0x0003aa6c ADDI
        S.R2 = BitAnd((S.R2 + (112)), 0xFFFFFFFF)
        -- 0x0003aa70 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3aa4c] = 10

EsoDoom.AotBlocks[0x3aa74] = function(S)
        -- 0x0003aa74 ADDI
        S.R10 = BitAnd((S.R0 + (46)), 0xFFFFFFFF)
        -- 0x0003aa78 JAL
        S.R1 = 0x3aa7c
        S.pc = 0x5301c
        return
end
EsoDoom.AotBlockInsnCounts[0x3aa74] = 2

EsoDoom.AotBlocks[0x3aa7c] = function(S)
        -- 0x0003aa7c JAL
        S.pc = 0x3a73c
        return
end
EsoDoom.AotBlockInsnCounts[0x3aa7c] = 1

EsoDoom.AotBlocks[0x3aa80] = function(S)
        -- 0x0003aa80 LW
        S.R10 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003aa84 JAL
        S.R1 = 0x3aa88
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x3aa80] = 2

EsoDoom.AotBlocks[0x3aa88] = function(S)
        -- 0x0003aa88 JAL
        S.pc = 0x3a764
        return
end
EsoDoom.AotBlockInsnCounts[0x3aa88] = 1

EsoDoom.AotBlocks[0x3aa8c] = function(S)
        -- 0x0003aa8c ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003aa90 JAL
        S.pc = 0x3a8f4
        return
end
EsoDoom.AotBlockInsnCounts[0x3aa8c] = 2

EsoDoom.AotBlocks[0x3aa94] = function(S)
        -- 0x0003aa94 LUI
        S.R9 = 0x6a000
        -- 0x0003aa98 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003aa9c ADDI
        S.R10 = BitAnd((S.R9 + (-972)), 0xFFFFFFFF)
        -- 0x0003aaa0 JAL
        S.R1 = 0x3aaa4
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x3aa94] = 4

EsoDoom.AotBlocks[0x3aaa4] = function(S)
        -- 0x0003aaa4 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003aaa8 SW
        S.mem[(S.R2 + (20))] = S.R10
        -- 0x0003aaac ADDI
        S.R10 = BitAnd((S.R9 + (-972)), 0xFFFFFFFF)
        -- 0x0003aab0 LW
        S.R9 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003aab4 JAL
        S.R1 = 0x3aab8
        S.pc = 0x4a5a4
        return
end
EsoDoom.AotBlockInsnCounts[0x3aaa4] = 5

EsoDoom.AotBlocks[0x3aab8] = function(S)
        -- 0x0003aab8 JAL
        S.R1 = 0x3aabc
        S.pc = 0x4a600
        return
end
EsoDoom.AotBlockInsnCounts[0x3aab8] = 1

EsoDoom.AotBlocks[0x3aabc] = function(S)
        -- 0x0003aabc LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003aac0 SW
        S.mem[(S.R2 + (24))] = S.R10
        -- 0x0003aac4 ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x0003aac8 JAL
        S.pc = 0x3a620
        return
end
EsoDoom.AotBlockInsnCounts[0x3aabc] = 4

EsoDoom.AotBlocks[0x3aacc] = function(S)
        -- 0x0003aacc ADDI
        S.R15 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0003aad0 SUB
        S.R15 = BitAnd((S.R15 - S.R18), 0xFFFFFFFF)
        -- 0x0003aad4 ADDI
        S.R14 = BitAnd((S.R15 + (63)), 0xFFFFFFFF)
        -- 0x0003aad8 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3ab44 else S.pc = 0x3aadc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3aacc] = 4

EsoDoom.AotBlocks[0x3aadc] = function(S)
        -- 0x0003aadc ADDI
        S.R15 = BitAnd((S.R20 + (63)), 0xFFFFFFFF)
        -- 0x0003aae0 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 6), 0xFFFFFFFF)
        -- 0x0003aae4 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3ab3c else S.pc = 0x3aae8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3aadc] = 3

EsoDoom.AotBlocks[0x3aae8] = function(S)
        -- 0x0003aae8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 6), 0xFFFFFFFF)
        -- 0x0003aaec ADDI
        S.R10 = BitAnd((S.R0 + (91)), 0xFFFFFFFF)
        -- 0x0003aaf0 ADD
        S.R18 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003aaf4 JAL
        S.R1 = 0x3aaf8
        S.pc = 0x5301c
        return
end
EsoDoom.AotBlockInsnCounts[0x3aae8] = 4

EsoDoom.AotBlocks[0x3aaf8] = function(S)
        -- 0x0003aaf8 ADDI
        S.R15 = BitAnd((S.R0 + (-8)), 0xFFFFFFFF)
        -- 0x0003aafc BLT
        do local a = S.R18; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3ab58 else S.pc = 0x3ab00 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3aaf8] = 2

EsoDoom.AotBlocks[0x3ab00] = function(S)
        -- 0x0003ab00 ADDI
        S.R9 = BitAnd((S.R18 + (8)), 0xFFFFFFFF)
        -- 0x0003ab04 ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003ab08 ADDI
        S.R10 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0003ab0c ADDI
        S.R20 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x0003ab10 JAL
        S.R1 = 0x3ab14
        S.pc = 0x5301c
        return
end
EsoDoom.AotBlockInsnCounts[0x3ab00] = 5

EsoDoom.AotBlocks[0x3ab08] = function(S)
        -- 0x0003ab08 ADDI
        S.R10 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0003ab0c ADDI
        S.R20 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x0003ab10 JAL
        S.R1 = 0x3ab14
        S.pc = 0x5301c
        return
end
EsoDoom.AotBlockInsnCounts[0x3ab08] = 3

EsoDoom.AotBlocks[0x3ab14] = function(S)
        -- 0x0003ab14 BGE
        do local a = S.R9; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3ab08 else S.pc = 0x3ab18 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ab14] = 1

EsoDoom.AotBlocks[0x3ab18] = function(S)
        -- 0x0003ab18 ADDI
        S.R10 = BitAnd((S.R0 + (93)), 0xFFFFFFFF)
        -- 0x0003ab1c JAL
        S.R1 = 0x3ab20
        S.pc = 0x5301c
        return
end
EsoDoom.AotBlockInsnCounts[0x3ab18] = 2

EsoDoom.AotBlocks[0x3ab20] = function(S)
        -- 0x0003ab20 ADDI
        S.R9 = BitAnd((S.R18 + (9)), 0xFFFFFFFF)
        -- 0x0003ab24 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003ab28 ADDI
        S.R10 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003ab2c ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0003ab30 JAL
        S.R1 = 0x3ab34
        S.pc = 0x5301c
        return
end
EsoDoom.AotBlockInsnCounts[0x3ab20] = 5

EsoDoom.AotBlocks[0x3ab28] = function(S)
        -- 0x0003ab28 ADDI
        S.R10 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003ab2c ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0003ab30 JAL
        S.R1 = 0x3ab34
        S.pc = 0x5301c
        return
end
EsoDoom.AotBlockInsnCounts[0x3ab28] = 3

EsoDoom.AotBlocks[0x3ab34] = function(S)
        -- 0x0003ab34 BGE
        do local a = S.R9; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3ab28 else S.pc = 0x3ab38 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ab34] = 1

EsoDoom.AotBlocks[0x3ab38] = function(S)
        -- 0x0003ab38 JAL
        S.pc = 0x3a6f4
        return
end
EsoDoom.AotBlockInsnCounts[0x3ab38] = 1

EsoDoom.AotBlocks[0x3ab3c] = function(S)
        -- 0x0003ab3c ADDI
        S.R15 = BitAnd((S.R20 + (126)), 0xFFFFFFFF)
        -- 0x0003ab40 JAL
        S.pc = 0x3aae8
        return
end
EsoDoom.AotBlockInsnCounts[0x3ab3c] = 2

EsoDoom.AotBlocks[0x3ab44] = function(S)
        -- 0x0003ab44 ADDI
        S.R14 = BitAnd((S.R15 + (126)), 0xFFFFFFFF)
        -- 0x0003ab48 ADDI
        S.R15 = BitAnd((S.R20 + (63)), 0xFFFFFFFF)
        -- 0x0003ab4c SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 6), 0xFFFFFFFF)
        -- 0x0003ab50 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3aae8 else S.pc = 0x3ab54 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ab44] = 4

EsoDoom.AotBlocks[0x3ab54] = function(S)
        -- 0x0003ab54 JAL
        S.pc = 0x3ab3c
        return
end
EsoDoom.AotBlockInsnCounts[0x3ab54] = 1

EsoDoom.AotBlocks[0x3ab58] = function(S)
        -- 0x0003ab58 ADDI
        S.R10 = BitAnd((S.R0 + (93)), 0xFFFFFFFF)
        -- 0x0003ab5c JAL
        S.R1 = 0x3ab60
        S.pc = 0x5301c
        return
end
EsoDoom.AotBlockInsnCounts[0x3ab58] = 2

EsoDoom.AotBlocks[0x3ab60] = function(S)
        -- 0x0003ab60 ADDI
        S.R15 = BitAnd((S.R0 + (-9)), 0xFFFFFFFF)
        -- 0x0003ab64 BNE
        if S.R18 ~= S.R15 then S.pc = 0x3a6f4 else S.pc = 0x3ab68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ab60] = 2

EsoDoom.AotBlocks[0x3ab68] = function(S)
        -- 0x0003ab68 JAL
        S.pc = 0x3ab20
        return
end
EsoDoom.AotBlockInsnCounts[0x3ab68] = 1

EsoDoom.AotBlocks[0x3ab6c] = function(S)
        -- 0x0003ab6c LUI
        S.R10 = 0x6a000
        -- 0x0003ab70 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0003ab74 ADDI
        S.R10 = BitAnd((S.R10 + (-960)), 0xFFFFFFFF)
        -- 0x0003ab78 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0003ab7c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0003ab80 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0003ab84 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0003ab88 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0003ab8c SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x0003ab90 JAL
        S.R1 = 0x3ab94
        S.pc = 0x4a5a4
        return
end
EsoDoom.AotBlockInsnCounts[0x3ab6c] = 10

EsoDoom.AotBlocks[0x3ab94] = function(S)
        -- 0x0003ab94 LUI
        S.R14 = 0x6a000
        -- 0x0003ab98 ADDI
        S.R15 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0003ab9c ADDI
        S.R10 = BitAnd((S.R14 + (-952)), 0xFFFFFFFF)
        -- 0x0003aba0 SW
        S.mem[(S.R3 + (4))] = S.R15
        -- 0x0003aba4 JAL
        S.R1 = 0x3aba8
        S.pc = 0x4a5a4
        return
end
EsoDoom.AotBlockInsnCounts[0x3ab94] = 5

EsoDoom.AotBlocks[0x3aba8] = function(S)
        -- 0x0003aba8 LW
        S.R15 = S.mem[(S.R3 + (4))] or 0
        -- 0x0003abac ADDI
        S.R10 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x0003abb0 SW
        S.mem[(S.R3 + (0))] = S.R10
        -- 0x0003abb4 SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x0003abb8 ADDI
        S.R15 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0003abbc SLLI
        S.R10 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003abc0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003abc4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003abc8 SW
        S.mem[(S.R3 + (-4))] = S.R15
        -- 0x0003abcc JAL
        S.R1 = 0x3abd0
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x3aba8] = 10

EsoDoom.AotBlocks[0x3abd0] = function(S)
        -- 0x0003abd0 LW
        S.R15 = S.mem[(S.R3 + (-4))] or 0
        -- 0x0003abd4 SW
        S.mem[(S.R3 + (-52))] = S.R10
        -- 0x0003abd8 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003abdc SLLI
        S.R10 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003abe0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003abe4 JAL
        S.R1 = 0x3abe8
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x3abd0] = 6

EsoDoom.AotBlocks[0x3abe8] = function(S)
        -- 0x0003abe8 LW
        S.R15 = S.mem[(S.R3 + (-4))] or 0
        -- 0x0003abec SW
        S.mem[(S.R3 + (-56))] = S.R10
        -- 0x0003abf0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003abf4 SLLI
        S.R10 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003abf8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003abfc JAL
        S.R1 = 0x3ac00
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x3abe8] = 6

EsoDoom.AotBlocks[0x3ac00] = function(S)
        -- 0x0003ac00 LW
        S.R15 = S.mem[(S.R3 + (-4))] or 0
        -- 0x0003ac04 SW
        S.mem[(S.R3 + (-60))] = S.R10
        -- 0x0003ac08 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3acb0 else S.pc = 0x3ac0c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ac00] = 3

EsoDoom.AotBlocks[0x3ac0c] = function(S)
        -- 0x0003ac0c SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x0003ac10 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003ac14 JAL
        S.pc = 0x3ac98
        return
end
EsoDoom.AotBlockInsnCounts[0x3ac0c] = 3

EsoDoom.AotBlocks[0x3ac18] = function(S)
        -- 0x0003ac18 LW
        S.R10 = S.mem[(S.R3 + (4))] or 0
        -- 0x0003ac1c ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003ac20 ADD
        S.R10 = BitAnd((S.R21 + S.R10), 0xFFFFFFFF)
        -- 0x0003ac24 JAL
        S.R1 = 0x3ac28
        S.pc = 0x4a6ec
        return
end
EsoDoom.AotBlockInsnCounts[0x3ac18] = 4

EsoDoom.AotBlocks[0x3ac28] = function(S)
        -- 0x0003ac28 LBU
        do local a = S.R10 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003ac2c LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003ac30 LW
        S.R14 = S.mem[(S.R3 + (-52))] or 0
        -- 0x0003ac34 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003ac38 SLLI
        S.R13 = BitAnd((S.R21 * 4), 0xFFFFFFFF)
        -- 0x0003ac3c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x0003ac40 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003ac44 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0003ac48 SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x0003ac4c LBU
        do local a = S.R10 + (5); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003ac50 LBU
        do local a = S.R10 + (4); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003ac54 LW
        S.R14 = S.mem[(S.R3 + (-56))] or 0
        -- 0x0003ac58 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003ac5c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x0003ac60 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0003ac64 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003ac68 SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x0003ac6c LBU
        do local a = S.R10 + (7); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003ac70 LBU
        do local a = S.R10 + (6); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003ac74 LW
        S.R14 = S.mem[(S.R3 + (-60))] or 0
        -- 0x0003ac78 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003ac7c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x0003ac80 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0003ac84 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003ac88 SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x0003ac8c LW
        S.R15 = S.mem[(S.R3 + (-4))] or 0
        -- 0x0003ac90 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x0003ac94 BGE
        do local a = S.R21; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3acac else S.pc = 0x3ac98 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ac28] = 28

EsoDoom.AotBlocks[0x3ac98] = function(S)
        -- 0x0003ac98 ANDI
        S.R15 = EsoDoom.BitAnd(S.R21, 0x3f)
        -- 0x0003ac9c BNE
        if S.R15 ~= S.R0 then S.pc = 0x3ac18 else S.pc = 0x3aca0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ac98] = 2

EsoDoom.AotBlocks[0x3aca0] = function(S)
        -- 0x0003aca0 ADDI
        S.R10 = BitAnd((S.R0 + (46)), 0xFFFFFFFF)
        -- 0x0003aca4 JAL
        S.R1 = 0x3aca8
        S.pc = 0x5301c
        return
end
EsoDoom.AotBlockInsnCounts[0x3aca0] = 2

EsoDoom.AotBlocks[0x3aca8] = function(S)
        -- 0x0003aca8 JAL
        S.pc = 0x3ac18
        return
end
EsoDoom.AotBlockInsnCounts[0x3aca8] = 1

EsoDoom.AotBlocks[0x3acac] = function(S)
        -- 0x0003acac LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003acb0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003acb4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003acb8 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003acbc LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003acc0 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003acc4 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003acc8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0003accc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3acac] = 9

EsoDoom.AotBlocks[0x3acb0] = function(S)
        -- 0x0003acb0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003acb4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003acb8 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003acbc LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003acc0 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003acc4 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003acc8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0003accc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3acb0] = 8

EsoDoom.AotBlocks[0x3acd0] = function(S)
        -- 0x0003acd0 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0003acd4 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0003acd8 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0003acdc JAL
        S.R1 = 0x3ace0
        S.pc = 0x3a538
        return
end
EsoDoom.AotBlockInsnCounts[0x3acd0] = 4

EsoDoom.AotBlocks[0x3ace0] = function(S)
        -- 0x0003ace0 ADDI
        S.R10 = BitAnd((S.R0 + (46)), 0xFFFFFFFF)
        -- 0x0003ace4 JAL
        S.R1 = 0x3ace8
        S.pc = 0x5301c
        return
end
EsoDoom.AotBlockInsnCounts[0x3ace0] = 2

EsoDoom.AotBlocks[0x3ace8] = function(S)
        -- 0x0003ace8 LUI
        S.R10 = 0x6a000
        -- 0x0003acec ADDI
        S.R10 = BitAnd((S.R10 + (-860)), 0xFFFFFFFF)
        -- 0x0003acf0 JAL
        S.R1 = 0x3acf4
        S.pc = 0x4a5a4
        return
end
EsoDoom.AotBlockInsnCounts[0x3ace8] = 3

EsoDoom.AotBlocks[0x3acf4] = function(S)
        -- 0x0003acf4 LUI
        S.R14 = 0x6a000
        -- 0x0003acf8 ADDI
        S.R15 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0003acfc ADDI
        S.R10 = BitAnd((S.R14 + (-852)), 0xFFFFFFFF)
        -- 0x0003ad00 SW
        S.mem[(S.R3 + (16))] = S.R15
        -- 0x0003ad04 JAL
        S.R1 = 0x3ad08
        S.pc = 0x4a5a4
        return
end
EsoDoom.AotBlockInsnCounts[0x3acf4] = 5

EsoDoom.AotBlocks[0x3ad08] = function(S)
        -- 0x0003ad08 LW
        S.R14 = S.mem[(S.R3 + (16))] or 0
        -- 0x0003ad0c ADDI
        S.R15 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x0003ad10 SW
        S.mem[(S.R3 + (12))] = S.R15
        -- 0x0003ad14 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0003ad18 ADDI
        S.R10 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x0003ad1c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003ad20 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003ad24 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003ad28 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003ad2c SW
        S.mem[(S.R3 + (8))] = S.R15
        -- 0x0003ad30 JAL
        S.R1 = 0x3ad34
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x3ad08] = 11

EsoDoom.AotBlocks[0x3ad34] = function(S)
        -- 0x0003ad34 LW
        S.R15 = S.mem[(S.R3 + (8))] or 0
        -- 0x0003ad38 SW
        S.mem[(S.R3 + (-44))] = S.R10
        -- 0x0003ad3c BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3ad58 else S.pc = 0x3ad40 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ad34] = 3

EsoDoom.AotBlocks[0x3ad40] = function(S)
        -- 0x0003ad40 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003ad44 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x0003ad48 LW
        S.R14 = S.mem[(S.R3 + (8))] or 0
        -- 0x0003ad4c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003ad50 ADDI
        S.R10 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x0003ad54 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3ad44 else S.pc = 0x3ad58 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ad40] = 6

EsoDoom.AotBlocks[0x3ad44] = function(S)
        -- 0x0003ad44 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x0003ad48 LW
        S.R14 = S.mem[(S.R3 + (8))] or 0
        -- 0x0003ad4c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003ad50 ADDI
        S.R10 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x0003ad54 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3ad44 else S.pc = 0x3ad58 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ad44] = 5

EsoDoom.AotBlocks[0x3ad58] = function(S)
        -- 0x0003ad58 ADDI
        S.R10 = BitAnd((S.R0 + (46)), 0xFFFFFFFF)
        -- 0x0003ad5c JAL
        S.R1 = 0x3ad60
        S.pc = 0x5301c
        return
end
EsoDoom.AotBlockInsnCounts[0x3ad58] = 2

EsoDoom.AotBlocks[0x3ad60] = function(S)
        -- 0x0003ad60 JAL
        S.R1 = 0x3ad64
        S.pc = 0x3ab6c
        return
end
EsoDoom.AotBlockInsnCounts[0x3ad60] = 1

EsoDoom.AotBlocks[0x3ad64] = function(S)
        -- 0x0003ad64 ADDI
        S.R10 = BitAnd((S.R0 + (46)), 0xFFFFFFFF)
        -- 0x0003ad68 JAL
        S.R1 = 0x3ad6c
        S.pc = 0x5301c
        return
end
EsoDoom.AotBlockInsnCounts[0x3ad64] = 2

EsoDoom.AotBlocks[0x3ad6c] = function(S)
        -- 0x0003ad6c LUI
        S.R10 = 0x6a000
        -- 0x0003ad70 ADDI
        S.R10 = BitAnd((S.R10 + (-844)), 0xFFFFFFFF)
        -- 0x0003ad74 JAL
        S.R1 = 0x3ad78
        S.pc = 0x4a5a4
        return
end
EsoDoom.AotBlockInsnCounts[0x3ad6c] = 3

EsoDoom.AotBlocks[0x3ad78] = function(S)
        -- 0x0003ad78 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003ad7c JAL
        S.R1 = 0x3ad80
        S.pc = 0x4a6ec
        return
end
EsoDoom.AotBlockInsnCounts[0x3ad78] = 2

EsoDoom.AotBlocks[0x3ad80] = function(S)
        -- 0x0003ad80 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003ad84 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003ad88 SW
        S.mem[(S.R3 + (-64))] = S.R10
        -- 0x0003ad8c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003ad90 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ad80] = 5

EsoDoom.AotBlocks[0x3ad94] = function(S)
        -- 0x0003ad94 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0003ad98 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0003ad9c SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0003ada0 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003ada4 JAL
        S.R1 = 0x3ada8
        S.pc = 0x4a2e0
        return
end
EsoDoom.AotBlockInsnCounts[0x3ad94] = 5

EsoDoom.AotBlocks[0x3ada8] = function(S)
        -- 0x0003ada8 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003adac ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003adb0 BEQ
        if S.R10 == S.R14 then S.pc = 0x3adcc else S.pc = 0x3adb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ada8] = 3

EsoDoom.AotBlocks[0x3adb4] = function(S)
        -- 0x0003adb4 LW
        S.R10 = S.mem[(S.R3 + (16))] or 0
        -- 0x0003adb8 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003adbc LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0003adc0 SUB
        S.R10 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0003adc4 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0003adc8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3adb4] = 6

EsoDoom.AotBlocks[0x3adcc] = function(S)
        -- 0x0003adcc SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0003add0 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003add4 ADDI
        S.R10 = BitAnd((S.R2 + (20)), 0xFFFFFFFF)
        -- 0x0003add8 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003addc SB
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
        -- 0x0003ade0 JAL
        S.R1 = 0x3ade4
        S.pc = 0x4bad8
        return
end
EsoDoom.AotBlockInsnCounts[0x3adcc] = 6

EsoDoom.AotBlocks[0x3ade4] = function(S)
        -- 0x0003ade4 LUI
        S.R10 = 0x6a000
        -- 0x0003ade8 ADDI
        S.R11 = BitAnd((S.R2 + (20)), 0xFFFFFFFF)
        -- 0x0003adec ADDI
        S.R10 = BitAnd((S.R10 + (-832)), 0xFFFFFFFF)
        -- 0x0003adf0 JAL
        S.R1 = 0x3adf4
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x3ade4] = 4

EsoDoom.AotBlocks[0x3adf4] = function(S)
        -- 0x0003adf4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003adf8 LW
        S.R10 = S.mem[(S.R3 + (16))] or 0
        -- 0x0003adfc LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003ae00 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0003ae04 SUB
        S.R10 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0003ae08 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0003ae0c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3adf4] = 7

EsoDoom.AotBlocks[0x3ae10] = function(S)
        -- 0x0003ae10 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003ae14 ADDI
        S.R15 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x0003ae18 BEQ
        if S.R14 == S.R15 then S.pc = 0x3ae88 else S.pc = 0x3ae1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ae10] = 3

EsoDoom.AotBlocks[0x3ae1c] = function(S)
        -- 0x0003ae1c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0003ae20 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0003ae24 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x0003ae28 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0003ae2c ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003ae30 JAL
        S.R1 = 0x3ae34
        S.pc = 0x49ebc
        return
end
EsoDoom.AotBlockInsnCounts[0x3ae1c] = 6

EsoDoom.AotBlocks[0x3ae34] = function(S)
        -- 0x0003ae34 LW
        S.R14 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003ae38 LW
        S.R15 = S.mem[(S.R3 + (-16))] or 0
        -- 0x0003ae3c REMU
        do local a = S.R10; local b = S.R14; local r
          if b == 0 then r = a else r = a % b end
          S.R10 = r end
        -- 0x0003ae40 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003ae44 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003ae48 LW
        S.R8 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003ae4c BNE
        if S.R8 ~= S.R0 then S.pc = 0x3ae5c else S.pc = 0x3ae50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ae34] = 7

EsoDoom.AotBlocks[0x3ae50] = function(S)
        -- 0x0003ae50 JAL
        S.pc = 0x3ae90
        return
end
EsoDoom.AotBlockInsnCounts[0x3ae50] = 1

EsoDoom.AotBlocks[0x3ae54] = function(S)
        -- 0x0003ae54 LW
        S.R8 = S.mem[(S.R8 + (16))] or 0
        -- 0x0003ae58 BEQ
        if S.R8 == S.R0 then S.pc = 0x3ae90 else S.pc = 0x3ae5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ae54] = 2

EsoDoom.AotBlocks[0x3ae5c] = function(S)
        -- 0x0003ae5c ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003ae60 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003ae64 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003ae68 JAL
        S.R1 = 0x3ae6c
        S.pc = 0x54180
        return
end
EsoDoom.AotBlockInsnCounts[0x3ae5c] = 4

EsoDoom.AotBlocks[0x3ae6c] = function(S)
        -- 0x0003ae6c BNE
        if S.R10 ~= S.R0 then S.pc = 0x3ae54 else S.pc = 0x3ae70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ae6c] = 1

EsoDoom.AotBlocks[0x3ae70] = function(S)
        -- 0x0003ae70 LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x0003ae74 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003ae78 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003ae7c LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003ae80 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003ae84 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ae70] = 6

EsoDoom.AotBlocks[0x3ae88] = function(S)
        -- 0x0003ae88 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003ae8c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ae88] = 2

EsoDoom.AotBlocks[0x3ae90] = function(S)
        -- 0x0003ae90 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003ae94 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003ae98 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003ae9c ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003aea0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003aea4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ae90] = 6

EsoDoom.AotBlocks[0x3aea8] = function(S)
        -- 0x0003aea8 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003aeac ADDI
        S.R15 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x0003aeb0 BEQ
        if S.R14 == S.R15 then S.pc = 0x3af28 else S.pc = 0x3aeb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3aea8] = 3

EsoDoom.AotBlocks[0x3aeb4] = function(S)
        -- 0x0003aeb4 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0003aeb8 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0003aebc SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x0003aec0 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0003aec4 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003aec8 JAL
        S.R1 = 0x3aecc
        S.pc = 0x49ebc
        return
end
EsoDoom.AotBlockInsnCounts[0x3aeb4] = 6

EsoDoom.AotBlocks[0x3aecc] = function(S)
        -- 0x0003aecc LW
        S.R14 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003aed0 LW
        S.R15 = S.mem[(S.R3 + (-16))] or 0
        -- 0x0003aed4 REMU
        do local a = S.R10; local b = S.R14; local r
          if b == 0 then r = a else r = a % b end
          S.R10 = r end
        -- 0x0003aed8 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003aedc ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003aee0 LW
        S.R8 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003aee4 BNE
        if S.R8 ~= S.R0 then S.pc = 0x3aef4 else S.pc = 0x3aee8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3aecc] = 7

EsoDoom.AotBlocks[0x3aee8] = function(S)
        -- 0x0003aee8 JAL
        S.pc = 0x3af30
        return
end
EsoDoom.AotBlockInsnCounts[0x3aee8] = 1

EsoDoom.AotBlocks[0x3aeec] = function(S)
        -- 0x0003aeec LW
        S.R8 = S.mem[(S.R8 + (16))] or 0
        -- 0x0003aef0 BEQ
        if S.R8 == S.R0 then S.pc = 0x3af30 else S.pc = 0x3aef4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3aeec] = 2

EsoDoom.AotBlocks[0x3aef4] = function(S)
        -- 0x0003aef4 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003aef8 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003aefc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003af00 JAL
        S.R1 = 0x3af04
        S.pc = 0x54180
        return
end
EsoDoom.AotBlockInsnCounts[0x3aef4] = 4

EsoDoom.AotBlocks[0x3af04] = function(S)
        -- 0x0003af04 BNE
        if S.R10 ~= S.R0 then S.pc = 0x3aeec else S.pc = 0x3af08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3af04] = 1

EsoDoom.AotBlocks[0x3af08] = function(S)
        -- 0x0003af08 LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x0003af0c ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003af10 BEQ
        if S.R10 == S.R15 then S.pc = 0x3af30 else S.pc = 0x3af14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3af08] = 3

EsoDoom.AotBlocks[0x3af14] = function(S)
        -- 0x0003af14 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003af18 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003af1c LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003af20 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003af24 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3af14] = 5

EsoDoom.AotBlocks[0x3af28] = function(S)
        -- 0x0003af28 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003af2c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3af28] = 2

EsoDoom.AotBlocks[0x3af30] = function(S)
        -- 0x0003af30 LUI
        S.R10 = 0x6a000
        -- 0x0003af34 ADDI
        S.R10 = BitAnd((S.R10 + (-800)), 0xFFFFFFFF)
        -- 0x0003af38 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003af3c JAL
        S.R1 = 0x3af40
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x3af30] = 4

EsoDoom.AotBlocks[0x3af40] = function(S)
        -- 0x0003af40 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003af44 JAL
        S.pc = 0x3af14
        return
end
EsoDoom.AotBlockInsnCounts[0x3af40] = 2

EsoDoom.AotBlocks[0x3af48] = function(S)
        -- 0x0003af48 LW
        S.R15 = S.mem[(S.R3 + (-816))] or 0
        -- 0x0003af4c BEQ
        if S.R15 == S.R0 then S.pc = 0x3af54 else S.pc = 0x3af50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3af48] = 2

EsoDoom.AotBlocks[0x3af50] = function(S)
        -- 0x0003af50 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3af50] = 1

EsoDoom.AotBlocks[0x3af54] = function(S)
        -- 0x0003af54 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x0003af58 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x0003af5c LW
        S.R10 = S.mem[(S.R3 + (8))] or 0
        -- 0x0003af60 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003af64 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003af68 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x0003af6c SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x0003af70 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x0003af74 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x0003af78 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x0003af7c SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x0003af80 SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x0003af84 SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x0003af88 SW
        S.mem[(S.R2 + (24))] = S.R24
        -- 0x0003af8c SW
        S.mem[(S.R2 + (20))] = S.R25
        -- 0x0003af90 JAL
        S.R1 = 0x3af94
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x3af54] = 16

EsoDoom.AotBlocks[0x3af5c] = function(S)
        -- 0x0003af5c LW
        S.R10 = S.mem[(S.R3 + (8))] or 0
        -- 0x0003af60 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003af64 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003af68 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x0003af6c SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x0003af70 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x0003af74 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x0003af78 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x0003af7c SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x0003af80 SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x0003af84 SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x0003af88 SW
        S.mem[(S.R2 + (24))] = S.R24
        -- 0x0003af8c SW
        S.mem[(S.R2 + (20))] = S.R25
        -- 0x0003af90 JAL
        S.R1 = 0x3af94
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x3af5c] = 14

EsoDoom.AotBlocks[0x3af94] = function(S)
        -- 0x0003af94 LW
        S.R12 = S.mem[(S.R3 + (8))] or 0
        -- 0x0003af98 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003af9c ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003afa0 JAL
        S.R1 = 0x3afa4
        S.pc = 0x548a8
        return
end
EsoDoom.AotBlockInsnCounts[0x3af94] = 4

EsoDoom.AotBlocks[0x3afa4] = function(S)
        -- 0x0003afa4 LW
        S.R15 = S.mem[(S.R3 + (-188))] or 0
        -- 0x0003afa8 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3aff0 else S.pc = 0x3afac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3afa4] = 2

EsoDoom.AotBlocks[0x3afac] = function(S)
        -- 0x0003afac ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003afb0 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003afb4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003afb8 LW
        S.R14 = S.mem[(S.R3 + (-192))] or 0
        -- 0x0003afbc ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0003afc0 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003afc4 LH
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
        -- 0x0003afc8 ADD
        S.R14 = BitAnd((S.R9 + S.R14), 0xFFFFFFFF)
        -- 0x0003afcc SB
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
        -- 0x0003afd0 LW
        S.R14 = S.mem[(S.R3 + (-192))] or 0
        -- 0x0003afd4 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003afd8 LH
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
        -- 0x0003afdc ADDI
        S.R15 = BitAnd((S.R15 + (88)), 0xFFFFFFFF)
        -- 0x0003afe0 ADD
        S.R14 = BitAnd((S.R9 + S.R14), 0xFFFFFFFF)
        -- 0x0003afe4 SB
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
        -- 0x0003afe8 LW
        S.R14 = S.mem[(S.R3 + (-188))] or 0
        -- 0x0003afec BLT
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3afb8 else S.pc = 0x3aff0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3afac] = 17

EsoDoom.AotBlocks[0x3afb8] = function(S)
        -- 0x0003afb8 LW
        S.R14 = S.mem[(S.R3 + (-192))] or 0
        -- 0x0003afbc ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0003afc0 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003afc4 LH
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
        -- 0x0003afc8 ADD
        S.R14 = BitAnd((S.R9 + S.R14), 0xFFFFFFFF)
        -- 0x0003afcc SB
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
        -- 0x0003afd0 LW
        S.R14 = S.mem[(S.R3 + (-192))] or 0
        -- 0x0003afd4 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003afd8 LH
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
        -- 0x0003afdc ADDI
        S.R15 = BitAnd((S.R15 + (88)), 0xFFFFFFFF)
        -- 0x0003afe0 ADD
        S.R14 = BitAnd((S.R9 + S.R14), 0xFFFFFFFF)
        -- 0x0003afe4 SB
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
        -- 0x0003afe8 LW
        S.R14 = S.mem[(S.R3 + (-188))] or 0
        -- 0x0003afec BLT
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3afb8 else S.pc = 0x3aff0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3afb8] = 14

EsoDoom.AotBlocks[0x3aff0] = function(S)
        -- 0x0003aff0 LW
        S.R14 = S.mem[(S.R3 + (8))] or 0
        -- 0x0003aff4 SW
        S.mem[(S.R3 + (-68))] = S.R0
        -- 0x0003aff8 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003affc BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3b014 else S.pc = 0x3b000 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3aff0] = 4

EsoDoom.AotBlocks[0x3b000] = function(S)
        -- 0x0003b000 ADD
        S.R15 = BitAnd((S.R9 + S.R8), 0xFFFFFFFF)
        -- 0x0003b004 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b008 BNE
        if S.R15 ~= S.R0 then S.pc = 0x3b294 else S.pc = 0x3b00c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b000] = 3

EsoDoom.AotBlocks[0x3b00c] = function(S)
        -- 0x0003b00c ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0003b010 BLT
        do local a = S.R8; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3b000 else S.pc = 0x3b014 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b00c] = 2

EsoDoom.AotBlocks[0x3b014] = function(S)
        -- 0x0003b014 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003b018 JAL
        S.R1 = 0x3b01c
        S.pc = 0x4af28
        return
end
EsoDoom.AotBlockInsnCounts[0x3b014] = 2

EsoDoom.AotBlocks[0x3b01c] = function(S)
        -- 0x0003b01c LW
        S.R10 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003b020 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003b024 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003b028 JAL
        S.R1 = 0x3b02c
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x3b01c] = 4

EsoDoom.AotBlocks[0x3b02c] = function(S)
        -- 0x0003b02c LW
        S.R12 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003b030 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003b034 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003b038 JAL
        S.R1 = 0x3b03c
        S.pc = 0x548a8
        return
end
EsoDoom.AotBlockInsnCounts[0x3b02c] = 4

EsoDoom.AotBlocks[0x3b03c] = function(S)
        -- 0x0003b03c LW
        S.R15 = S.mem[(S.R3 + (-220))] or 0
        -- 0x0003b040 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3b09c else S.pc = 0x3b044 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b03c] = 2

EsoDoom.AotBlocks[0x3b044] = function(S)
        -- 0x0003b044 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003b048 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003b04c ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003b050 LW
        S.R14 = S.mem[(S.R3 + (-224))] or 0
        -- 0x0003b054 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0003b058 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003b05c LH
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
        -- 0x0003b060 ADD
        S.R14 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0003b064 SB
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
        -- 0x0003b068 LW
        S.R14 = S.mem[(S.R3 + (-224))] or 0
        -- 0x0003b06c ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003b070 LH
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
        -- 0x0003b074 ADD
        S.R14 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0003b078 SB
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
        -- 0x0003b07c LW
        S.R14 = S.mem[(S.R3 + (-224))] or 0
        -- 0x0003b080 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003b084 LH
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
        -- 0x0003b088 ADDI
        S.R15 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x0003b08c ADD
        S.R14 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0003b090 SB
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
        -- 0x0003b094 LW
        S.R14 = S.mem[(S.R3 + (-220))] or 0
        -- 0x0003b098 BLT
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3b050 else S.pc = 0x3b09c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b044] = 22

EsoDoom.AotBlocks[0x3b050] = function(S)
        -- 0x0003b050 LW
        S.R14 = S.mem[(S.R3 + (-224))] or 0
        -- 0x0003b054 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0003b058 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003b05c LH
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
        -- 0x0003b060 ADD
        S.R14 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0003b064 SB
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
        -- 0x0003b068 LW
        S.R14 = S.mem[(S.R3 + (-224))] or 0
        -- 0x0003b06c ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003b070 LH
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
        -- 0x0003b074 ADD
        S.R14 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0003b078 SB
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
        -- 0x0003b07c LW
        S.R14 = S.mem[(S.R3 + (-224))] or 0
        -- 0x0003b080 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003b084 LH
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
        -- 0x0003b088 ADDI
        S.R15 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x0003b08c ADD
        S.R14 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0003b090 SB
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
        -- 0x0003b094 LW
        S.R14 = S.mem[(S.R3 + (-220))] or 0
        -- 0x0003b098 BLT
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3b050 else S.pc = 0x3b09c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b050] = 19

EsoDoom.AotBlocks[0x3b09c] = function(S)
        -- 0x0003b09c LW
        S.R15 = S.mem[(S.R3 + (396))] or 0
        -- 0x0003b0a0 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003b0a4 ADD
        S.R15 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0003b0a8 SB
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
        -- 0x0003b0ac LW
        S.R14 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003b0b0 SW
        S.mem[(S.R3 + (-72))] = S.R0
        -- 0x0003b0b4 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003b0b8 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3b140 else S.pc = 0x3b0bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b09c] = 8

EsoDoom.AotBlocks[0x3b0bc] = function(S)
        -- 0x0003b0bc JAL
        S.pc = 0x3b0c8
        return
end
EsoDoom.AotBlockInsnCounts[0x3b0bc] = 1

EsoDoom.AotBlocks[0x3b0c0] = function(S)
        -- 0x0003b0c0 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0003b0c4 BGE
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3b140 else S.pc = 0x3b0c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b0c0] = 2

EsoDoom.AotBlocks[0x3b0c8] = function(S)
        -- 0x0003b0c8 ADD
        S.R15 = BitAnd((S.R18 + S.R9), 0xFFFFFFFF)
        -- 0x0003b0cc LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b0d0 BEQ
        if S.R15 == S.R0 then S.pc = 0x3b0c0 else S.pc = 0x3b0d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b0c8] = 3

EsoDoom.AotBlocks[0x3b0d4] = function(S)
        -- 0x0003b0d4 LW
        S.R15 = S.mem[(S.R3 + (-12))] or 0
        -- 0x0003b0d8 SLLI
        S.R13 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x0003b0dc ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0003b0e0 LW
        S.R8 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003b0e4 LH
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
        -- 0x0003b0e8 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3b0c0 else S.pc = 0x3b0ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b0d4] = 6

EsoDoom.AotBlocks[0x3b0ec] = function(S)
        -- 0x0003b0ec ADDI
        S.R22 = BitAnd((S.R8 + (28)), 0xFFFFFFFF)
        -- 0x0003b0f0 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003b0f4 LW
        S.R10 = S.mem[(S.R22 + (0))] or 0
        -- 0x0003b0f8 LW
        S.R14 = S.mem[(S.R3 + (724))] or 0
        -- 0x0003b0fc LW
        S.R13 = S.mem[(S.R3 + (-72))] or 0
        -- 0x0003b100 SLLI
        S.R15 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0003b104 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0003b108 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003b10c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003b110 LW
        S.R15 = S.mem[(S.R15 + (16))] or 0
        -- 0x0003b114 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003b118 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x0003b11c ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0003b120 SW
        S.mem[(S.R3 + (-72))] = S.R15
        -- 0x0003b124 JAL
        S.R1 = 0x3b128
        S.pc = 0x4a6ec
        return
end
EsoDoom.AotBlockInsnCounts[0x3b0ec] = 15

EsoDoom.AotBlocks[0x3b0f4] = function(S)
        -- 0x0003b0f4 LW
        S.R10 = S.mem[(S.R22 + (0))] or 0
        -- 0x0003b0f8 LW
        S.R14 = S.mem[(S.R3 + (724))] or 0
        -- 0x0003b0fc LW
        S.R13 = S.mem[(S.R3 + (-72))] or 0
        -- 0x0003b100 SLLI
        S.R15 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0003b104 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0003b108 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003b10c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003b110 LW
        S.R15 = S.mem[(S.R15 + (16))] or 0
        -- 0x0003b114 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003b118 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x0003b11c ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0003b120 SW
        S.mem[(S.R3 + (-72))] = S.R15
        -- 0x0003b124 JAL
        S.R1 = 0x3b128
        S.pc = 0x4a6ec
        return
end
EsoDoom.AotBlockInsnCounts[0x3b0f4] = 13

EsoDoom.AotBlocks[0x3b128] = function(S)
        -- 0x0003b128 LH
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
        -- 0x0003b12c ADDI
        S.R22 = BitAnd((S.R22 + (8)), 0xFFFFFFFF)
        -- 0x0003b130 BLT
        do local a = S.R21; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3b0f4 else S.pc = 0x3b134 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b128] = 3

EsoDoom.AotBlocks[0x3b134] = function(S)
        -- 0x0003b134 LW
        S.R14 = S.mem[(S.R3 + (-8))] or 0
        -- 0x0003b138 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0003b13c BLT
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3b0c8 else S.pc = 0x3b140 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b134] = 3

EsoDoom.AotBlocks[0x3b140] = function(S)
        -- 0x0003b140 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0003b144 JAL
        S.R1 = 0x3b148
        S.pc = 0x4af28
        return
end
EsoDoom.AotBlockInsnCounts[0x3b140] = 2

EsoDoom.AotBlocks[0x3b148] = function(S)
        -- 0x0003b148 LW
        S.R10 = S.mem[(S.R3 + (432))] or 0
        -- 0x0003b14c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003b150 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003b154 JAL
        S.R1 = 0x3b158
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x3b148] = 4

EsoDoom.AotBlocks[0x3b158] = function(S)
        -- 0x0003b158 LW
        S.R12 = S.mem[(S.R3 + (432))] or 0
        -- 0x0003b15c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003b160 ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003b164 JAL
        S.R1 = 0x3b168
        S.pc = 0x548a8
        return
end
EsoDoom.AotBlockInsnCounts[0x3b158] = 4

EsoDoom.AotBlocks[0x3b168] = function(S)
        -- 0x0003b168 LUI
        S.R13 = 0x49a000
        -- 0x0003b16c ADDI
        S.R13 = BitAnd((S.R13 + (1528)), 0xFFFFFFFF)
        -- 0x0003b170 LW
        S.R15 = S.mem[(S.R13 + (4))] or 0
        -- 0x0003b174 BEQ
        if S.R15 == S.R13 then S.pc = 0x3b194 else S.pc = 0x3b178 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b168] = 4

EsoDoom.AotBlocks[0x3b178] = function(S)
        -- 0x0003b178 LUI
        S.R12 = 0x2b000
        -- 0x0003b17c ADDI
        S.R12 = BitAnd((S.R12 + (-1920)), 0xFFFFFFFF)
        -- 0x0003b180 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003b184 LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x0003b188 BEQ
        if S.R14 == S.R12 then S.pc = 0x3b2d8 else S.pc = 0x3b18c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b178] = 5

EsoDoom.AotBlocks[0x3b184] = function(S)
        -- 0x0003b184 LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x0003b188 BEQ
        if S.R14 == S.R12 then S.pc = 0x3b2d8 else S.pc = 0x3b18c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b184] = 2

EsoDoom.AotBlocks[0x3b18c] = function(S)
        -- 0x0003b18c LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x0003b190 BNE
        if S.R15 ~= S.R13 then S.pc = 0x3b184 else S.pc = 0x3b194 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b18c] = 2

EsoDoom.AotBlocks[0x3b194] = function(S)
        -- 0x0003b194 LW
        S.R14 = S.mem[(S.R3 + (432))] or 0
        -- 0x0003b198 SW
        S.mem[(S.R3 + (-76))] = S.R0
        -- 0x0003b19c ADDI
        S.R19 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003b1a0 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3b25c else S.pc = 0x3b1a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b194] = 4

EsoDoom.AotBlocks[0x3b1a4] = function(S)
        -- 0x0003b1a4 SW
        S.mem[(S.R2 + (16))] = S.R26
        -- 0x0003b1a8 SW
        S.mem[(S.R2 + (12))] = S.R27
        -- 0x0003b1ac JAL
        S.pc = 0x3b1b8
        return
end
EsoDoom.AotBlockInsnCounts[0x3b1a4] = 3

EsoDoom.AotBlocks[0x3b1b0] = function(S)
        -- 0x0003b1b0 ADDI
        S.R19 = BitAnd((S.R19 + (1)), 0xFFFFFFFF)
        -- 0x0003b1b4 BGE
        do local a = S.R19; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3b254 else S.pc = 0x3b1b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b1b0] = 2

EsoDoom.AotBlocks[0x3b1b8] = function(S)
        -- 0x0003b1b8 ADD
        S.R15 = BitAnd((S.R22 + S.R19), 0xFFFFFFFF)
        -- 0x0003b1bc LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b1c0 BEQ
        if S.R15 == S.R0 then S.pc = 0x3b1b0 else S.pc = 0x3b1c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b1b8] = 3

EsoDoom.AotBlocks[0x3b1c4] = function(S)
        -- 0x0003b1c4 LW
        S.R15 = S.mem[(S.R3 + (436))] or 0
        -- 0x0003b1c8 SLLI
        S.R20 = BitAnd((S.R19 * 8), 0xFFFFFFFF)
        -- 0x0003b1cc ADD
        S.R15 = BitAnd((S.R15 + S.R20), 0xFFFFFFFF)
        -- 0x0003b1d0 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003b1d4 BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3b1b0 else S.pc = 0x3b1d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b1c4] = 5

EsoDoom.AotBlocks[0x3b1d8] = function(S)
        -- 0x0003b1d8 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003b1dc ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003b1e0 LW
        S.R8 = S.mem[(S.R15 + (4))] or 0
        -- 0x0003b1e4 ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x0003b1e8 ADDI
        S.R24 = BitAnd((S.R8 + (4)), 0xFFFFFFFF)
        -- 0x0003b1ec ADDI
        S.R8 = BitAnd((S.R8 + (20)), 0xFFFFFFFF)
        -- 0x0003b1f0 LH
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
        -- 0x0003b1f4 LW
        S.R15 = S.mem[(S.R3 + (4))] or 0
        -- 0x0003b1f8 LW
        S.R14 = S.mem[(S.R3 + (724))] or 0
        -- 0x0003b1fc LW
        S.R13 = S.mem[(S.R3 + (-76))] or 0
        -- 0x0003b200 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0003b204 SLLI
        S.R15 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0003b208 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0003b20c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003b210 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003b214 LW
        S.R15 = S.mem[(S.R15 + (16))] or 0
        -- 0x0003b218 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003b21c ADDI
        S.R24 = BitAnd((S.R24 + (2)), 0xFFFFFFFF)
        -- 0x0003b220 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0003b224 SW
        S.mem[(S.R3 + (-76))] = S.R15
        -- 0x0003b228 JAL
        S.R1 = 0x3b22c
        S.pc = 0x4a6ec
        return
end
EsoDoom.AotBlockInsnCounts[0x3b1d8] = 21

EsoDoom.AotBlocks[0x3b1e0] = function(S)
        -- 0x0003b1e0 LW
        S.R8 = S.mem[(S.R15 + (4))] or 0
        -- 0x0003b1e4 ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x0003b1e8 ADDI
        S.R24 = BitAnd((S.R8 + (4)), 0xFFFFFFFF)
        -- 0x0003b1ec ADDI
        S.R8 = BitAnd((S.R8 + (20)), 0xFFFFFFFF)
        -- 0x0003b1f0 LH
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
        -- 0x0003b1f4 LW
        S.R15 = S.mem[(S.R3 + (4))] or 0
        -- 0x0003b1f8 LW
        S.R14 = S.mem[(S.R3 + (724))] or 0
        -- 0x0003b1fc LW
        S.R13 = S.mem[(S.R3 + (-76))] or 0
        -- 0x0003b200 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0003b204 SLLI
        S.R15 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0003b208 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0003b20c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003b210 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003b214 LW
        S.R15 = S.mem[(S.R15 + (16))] or 0
        -- 0x0003b218 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003b21c ADDI
        S.R24 = BitAnd((S.R24 + (2)), 0xFFFFFFFF)
        -- 0x0003b220 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0003b224 SW
        S.mem[(S.R3 + (-76))] = S.R15
        -- 0x0003b228 JAL
        S.R1 = 0x3b22c
        S.pc = 0x4a6ec
        return
end
EsoDoom.AotBlockInsnCounts[0x3b1e0] = 19

EsoDoom.AotBlocks[0x3b1f0] = function(S)
        -- 0x0003b1f0 LH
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
        -- 0x0003b1f4 LW
        S.R15 = S.mem[(S.R3 + (4))] or 0
        -- 0x0003b1f8 LW
        S.R14 = S.mem[(S.R3 + (724))] or 0
        -- 0x0003b1fc LW
        S.R13 = S.mem[(S.R3 + (-76))] or 0
        -- 0x0003b200 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0003b204 SLLI
        S.R15 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0003b208 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0003b20c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003b210 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003b214 LW
        S.R15 = S.mem[(S.R15 + (16))] or 0
        -- 0x0003b218 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003b21c ADDI
        S.R24 = BitAnd((S.R24 + (2)), 0xFFFFFFFF)
        -- 0x0003b220 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0003b224 SW
        S.mem[(S.R3 + (-76))] = S.R15
        -- 0x0003b228 JAL
        S.R1 = 0x3b22c
        S.pc = 0x4a6ec
        return
end
EsoDoom.AotBlockInsnCounts[0x3b1f0] = 15

EsoDoom.AotBlocks[0x3b22c] = function(S)
        -- 0x0003b22c BNE
        if S.R8 ~= S.R24 then S.pc = 0x3b1f0 else S.pc = 0x3b230 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b22c] = 1

EsoDoom.AotBlocks[0x3b230] = function(S)
        -- 0x0003b230 LW
        S.R15 = S.mem[(S.R3 + (436))] or 0
        -- 0x0003b234 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0003b238 ADDI
        S.R18 = BitAnd((S.R18 + (28)), 0xFFFFFFFF)
        -- 0x0003b23c ADD
        S.R15 = BitAnd((S.R15 + S.R20), 0xFFFFFFFF)
        -- 0x0003b240 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003b244 BLT
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3b1e0 else S.pc = 0x3b248 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b230] = 6

EsoDoom.AotBlocks[0x3b234] = function(S)
        -- 0x0003b234 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0003b238 ADDI
        S.R18 = BitAnd((S.R18 + (28)), 0xFFFFFFFF)
        -- 0x0003b23c ADD
        S.R15 = BitAnd((S.R15 + S.R20), 0xFFFFFFFF)
        -- 0x0003b240 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003b244 BLT
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3b1e0 else S.pc = 0x3b248 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b234] = 5

EsoDoom.AotBlocks[0x3b248] = function(S)
        -- 0x0003b248 LW
        S.R14 = S.mem[(S.R3 + (432))] or 0
        -- 0x0003b24c ADDI
        S.R19 = BitAnd((S.R19 + (1)), 0xFFFFFFFF)
        -- 0x0003b250 BLT
        do local a = S.R19; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3b1b8 else S.pc = 0x3b254 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b248] = 3

EsoDoom.AotBlocks[0x3b254] = function(S)
        -- 0x0003b254 LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003b258 LW
        S.R27 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003b25c LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0003b260 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0003b264 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x0003b268 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x0003b26c LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003b270 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x0003b274 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x0003b278 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003b27c LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003b280 LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003b284 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0003b288 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x0003b28c ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0003b290 JAL
        S.pc = 0x4af28
        return
end
EsoDoom.AotBlockInsnCounts[0x3b254] = 16

EsoDoom.AotBlocks[0x3b25c] = function(S)
        -- 0x0003b25c LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0003b260 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0003b264 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x0003b268 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x0003b26c LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003b270 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x0003b274 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x0003b278 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003b27c LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003b280 LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003b284 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0003b288 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x0003b28c ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0003b290 JAL
        S.pc = 0x4af28
        return
end
EsoDoom.AotBlockInsnCounts[0x3b25c] = 14

EsoDoom.AotBlocks[0x3b294] = function(S)
        -- 0x0003b294 LW
        S.R10 = S.mem[(S.R3 + (16))] or 0
        -- 0x0003b298 LW
        S.R14 = S.mem[(S.R3 + (724))] or 0
        -- 0x0003b29c LW
        S.R13 = S.mem[(S.R3 + (-68))] or 0
        -- 0x0003b2a0 ADD
        S.R10 = BitAnd((S.R8 + S.R10), 0xFFFFFFFF)
        -- 0x0003b2a4 SLLI
        S.R15 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0003b2a8 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0003b2ac SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003b2b0 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003b2b4 LW
        S.R15 = S.mem[(S.R15 + (16))] or 0
        -- 0x0003b2b8 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003b2bc ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0003b2c0 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0003b2c4 SW
        S.mem[(S.R3 + (-68))] = S.R15
        -- 0x0003b2c8 JAL
        S.R1 = 0x3b2cc
        S.pc = 0x4a6ec
        return
end
EsoDoom.AotBlockInsnCounts[0x3b294] = 14

EsoDoom.AotBlocks[0x3b2cc] = function(S)
        -- 0x0003b2cc LW
        S.R14 = S.mem[(S.R3 + (8))] or 0
        -- 0x0003b2d0 BLT
        do local a = S.R8; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3b000 else S.pc = 0x3b2d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b2cc] = 2

EsoDoom.AotBlocks[0x3b2d4] = function(S)
        -- 0x0003b2d4 JAL
        S.pc = 0x3b014
        return
end
EsoDoom.AotBlockInsnCounts[0x3b2d4] = 1

EsoDoom.AotBlocks[0x3b2d8] = function(S)
        -- 0x0003b2d8 LW
        S.R14 = S.mem[(S.R15 + (36))] or 0
        -- 0x0003b2dc ADD
        S.R14 = BitAnd((S.R22 + S.R14), 0xFFFFFFFF)
        -- 0x0003b2e0 SB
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
        -- 0x0003b2e4 LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x0003b2e8 BNE
        if S.R15 ~= S.R13 then S.pc = 0x3b184 else S.pc = 0x3b2ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b2d8] = 5

EsoDoom.AotBlocks[0x3b2ec] = function(S)
        -- 0x0003b2ec JAL
        S.pc = 0x3b194
        return
end
EsoDoom.AotBlockInsnCounts[0x3b2ec] = 1

EsoDoom.AotBlocks[0x3b2f0] = function(S)
        -- 0x0003b2f0 LW
        S.R12 = S.mem[(S.R3 + (84))] or 0
        -- 0x0003b2f4 LW
        S.R15 = S.mem[(S.R3 + (80))] or 0
        -- 0x0003b2f8 SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x0003b2fc BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3b354 else S.pc = 0x3b300 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b2f0] = 4

EsoDoom.AotBlocks[0x3b300] = function(S)
        -- 0x0003b300 LW
        S.R13 = S.mem[(S.R3 + (212))] or 0
        -- 0x0003b304 LW
        S.R14 = S.mem[(S.R3 + (76))] or 0
        -- 0x0003b308 SUB
        S.R13 = BitAnd((S.R12 - S.R13), 0xFFFFFFFF)
        -- 0x0003b30c MUL
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0003b310 LW
        S.R16 = S.mem[(S.R3 + (88))] or 0
        -- 0x0003b314 LUI
        S.R10 = 0x49d000
        -- 0x0003b318 LUI
        S.R11 = 0x49f000
        -- 0x0003b31c SLLI
        S.R16 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x0003b320 ADDI
        S.R11 = BitAnd((S.R11 + (-1916)), 0xFFFFFFFF)
        -- 0x0003b324 ADDI
        S.R10 = BitAnd((S.R10 + (1796)), 0xFFFFFFFF)
        -- 0x0003b328 SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x0003b32c ADD
        S.R12 = BitAnd((S.R11 + S.R12), 0xFFFFFFFF)
        -- 0x0003b330 ADD
        S.R10 = BitAnd((S.R10 + S.R16), 0xFFFFFFFF)
        -- 0x0003b334 LW
        S.R17 = S.mem[(S.R12 + (0))] or 0
        -- 0x0003b338 LW
        S.R16 = S.mem[(S.R3 + (72))] or 0
        -- 0x0003b33c LW
        S.R10 = S.mem[(S.R10 + (0))] or 0
        -- 0x0003b340 LW
        S.R12 = S.mem[(S.R3 + (68))] or 0
        -- 0x0003b344 LW
        S.R11 = S.mem[(S.R3 + (92))] or 0
        -- 0x0003b348 ADD
        S.R10 = BitAnd((S.R17 + S.R10), 0xFFFFFFFF)
        -- 0x0003b34c ADD
        S.R13 = BitAnd((S.R13 + S.R16), 0xFFFFFFFF)
        -- 0x0003b350 JAL
        S.pc = 0x4b958
        return
end
EsoDoom.AotBlockInsnCounts[0x3b300] = 21

EsoDoom.AotBlocks[0x3b354] = function(S)
        -- 0x0003b354 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b354] = 1

EsoDoom.AotBlocks[0x3b358] = function(S)
        -- 0x0003b358 LW
        S.R14 = S.mem[(S.R3 + (84))] or 0
        -- 0x0003b35c LW
        S.R12 = S.mem[(S.R3 + (80))] or 0
        -- 0x0003b360 SUB
        S.R12 = BitAnd((S.R12 - S.R14), 0xFFFFFFFF)
        -- 0x0003b364 BLT
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3b3f8 else S.pc = 0x3b368 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b358] = 4

EsoDoom.AotBlocks[0x3b368] = function(S)
        -- 0x0003b368 LW
        S.R13 = S.mem[(S.R3 + (212))] or 0
        -- 0x0003b36c LW
        S.R16 = S.mem[(S.R3 + (76))] or 0
        -- 0x0003b370 SUB
        S.R13 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0003b374 MUL
        do local a = S.R13; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0003b378 LW
        S.R10 = S.mem[(S.R3 + (88))] or 0
        -- 0x0003b37c LUI
        S.R11 = 0x49f000
        -- 0x0003b380 LUI
        S.R15 = 0x49d000
        -- 0x0003b384 SLLI
        S.R17 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0003b388 ADDI
        S.R15 = BitAnd((S.R15 + (1796)), 0xFFFFFFFF)
        -- 0x0003b38c ADDI
        S.R11 = BitAnd((S.R11 + (-1916)), 0xFFFFFFFF)
        -- 0x0003b390 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0003b394 ADD
        S.R17 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x0003b398 ADD
        S.R14 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x0003b39c LW
        S.R10 = S.mem[(S.R17 + (0))] or 0
        -- 0x0003b3a0 LW
        S.R11 = S.mem[(S.R14 + (0))] or 0
        -- 0x0003b3a4 LW
        S.R17 = S.mem[(S.R17 + (4))] or 0
        -- 0x0003b3a8 LW
        S.R15 = S.mem[(S.R3 + (72))] or 0
        -- 0x0003b3ac ADD
        S.R10 = BitAnd((S.R11 + S.R10), 0xFFFFFFFF)
        -- 0x0003b3b0 ADD
        S.R11 = BitAnd((S.R11 + S.R17), 0xFFFFFFFF)
        -- 0x0003b3b4 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0003b3b8 ADDI
        S.R17 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003b3bc LW
        S.R15 = S.mem[(S.R3 + (68))] or 0
        -- 0x0003b3c0 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x0003b3c4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x7f)
        -- 0x0003b3c8 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0003b3cc LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b3d0 LW
        S.R15 = S.mem[(S.R3 + (92))] or 0
        -- 0x0003b3d4 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0003b3d8 ADD
        S.R13 = BitAnd((S.R13 + S.R16), 0xFFFFFFFF)
        -- 0x0003b3dc ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0003b3e0 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b3e4 ADDI
        S.R10 = BitAnd((S.R10 + (320)), 0xFFFFFFFF)
        -- 0x0003b3e8 ADDI
        S.R11 = BitAnd((S.R11 + (320)), 0xFFFFFFFF)
        -- 0x0003b3ec SB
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
        -- 0x0003b3f0 SB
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
        -- 0x0003b3f4 BNE
        if S.R12 ~= S.R17 then S.pc = 0x3b3bc else S.pc = 0x3b3f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b368] = 36

EsoDoom.AotBlocks[0x3b3bc] = function(S)
        -- 0x0003b3bc LW
        S.R15 = S.mem[(S.R3 + (68))] or 0
        -- 0x0003b3c0 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x0003b3c4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x7f)
        -- 0x0003b3c8 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0003b3cc LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b3d0 LW
        S.R15 = S.mem[(S.R3 + (92))] or 0
        -- 0x0003b3d4 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0003b3d8 ADD
        S.R13 = BitAnd((S.R13 + S.R16), 0xFFFFFFFF)
        -- 0x0003b3dc ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0003b3e0 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b3e4 ADDI
        S.R10 = BitAnd((S.R10 + (320)), 0xFFFFFFFF)
        -- 0x0003b3e8 ADDI
        S.R11 = BitAnd((S.R11 + (320)), 0xFFFFFFFF)
        -- 0x0003b3ec SB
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
        -- 0x0003b3f0 SB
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
        -- 0x0003b3f4 BNE
        if S.R12 ~= S.R17 then S.pc = 0x3b3bc else S.pc = 0x3b3f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b3bc] = 15

EsoDoom.AotBlocks[0x3b3f8] = function(S)
        -- 0x0003b3f8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b3f8] = 1

EsoDoom.AotBlocks[0x3b3fc] = function(S)
        -- 0x0003b3fc LW
        S.R15 = S.mem[(S.R3 + (84))] or 0
        -- 0x0003b400 BNE
        if S.R15 ~= S.R0 then S.pc = 0x3b40c else S.pc = 0x3b404 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b3fc] = 2

EsoDoom.AotBlocks[0x3b404] = function(S)
        -- 0x0003b404 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003b408 SW
        S.mem[(S.R3 + (84))] = S.R15
        -- 0x0003b40c LW
        S.R13 = S.mem[(S.R3 + (108))] or 0
        -- 0x0003b410 LW
        S.R12 = S.mem[(S.R3 + (80))] or 0
        -- 0x0003b414 ADDI
        S.R11 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0003b418 BNE
        if S.R11 ~= S.R12 then S.pc = 0x3b424 else S.pc = 0x3b41c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b404] = 6

EsoDoom.AotBlocks[0x3b40c] = function(S)
        -- 0x0003b40c LW
        S.R13 = S.mem[(S.R3 + (108))] or 0
        -- 0x0003b410 LW
        S.R12 = S.mem[(S.R3 + (80))] or 0
        -- 0x0003b414 ADDI
        S.R11 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0003b418 BNE
        if S.R11 ~= S.R12 then S.pc = 0x3b424 else S.pc = 0x3b41c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b40c] = 4

EsoDoom.AotBlocks[0x3b41c] = function(S)
        -- 0x0003b41c ADDI
        S.R12 = BitAnd((S.R13 + (-2)), 0xFFFFFFFF)
        -- 0x0003b420 SW
        S.mem[(S.R3 + (80))] = S.R12
        -- 0x0003b424 SUB
        S.R12 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x0003b428 BLT
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3b4cc else S.pc = 0x3b42c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b41c] = 4

EsoDoom.AotBlocks[0x3b424] = function(S)
        -- 0x0003b424 SUB
        S.R12 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x0003b428 BLT
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3b4cc else S.pc = 0x3b42c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b424] = 2

EsoDoom.AotBlocks[0x3b42c] = function(S)
        -- 0x0003b42c LW
        S.R11 = S.mem[(S.R3 + (88))] or 0
        -- 0x0003b430 LUI
        S.R13 = 0x49f000
        -- 0x0003b434 LUI
        S.R14 = 0x49d000
        -- 0x0003b438 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003b43c ADDI
        S.R13 = BitAnd((S.R13 + (-1916)), 0xFFFFFFFF)
        -- 0x0003b440 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0003b444 SLLI
        S.R11 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x0003b448 ADDI
        S.R15 = BitAnd((S.R14 + (1796)), 0xFFFFFFFF)
        -- 0x0003b44c ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x0003b450 LW
        S.R14 = S.mem[(S.R13 + (0))] or 0
        -- 0x0003b454 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003b458 LW
        S.R15 = S.mem[(S.R3 + (64))] or 0
        -- 0x0003b45c LUI
        S.R10 = 0x490000
        -- 0x0003b460 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003b464 ADDI
        S.R10 = BitAnd((S.R10 + (1100)), 0xFFFFFFFF)
        -- 0x0003b468 ADDI
        S.R17 = BitAnd((S.R0 + (50)), 0xFFFFFFFF)
        -- 0x0003b46c ADDI
        S.R16 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003b470 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003b474 ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0003b478 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003b47c LW
        S.R15 = S.mem[(S.R3 + (-64))] or 0
        -- 0x0003b480 ADD
        S.R13 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003b484 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b488 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0003b48c LBU
        do local a = S.R15 + (1536); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b490 SB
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
        -- 0x0003b494 LW
        S.R15 = S.mem[(S.R3 + (64))] or 0
        -- 0x0003b498 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003b49c BEQ
        if S.R15 == S.R17 then S.pc = 0x3b4b4 else S.pc = 0x3b4a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b42c] = 29

EsoDoom.AotBlocks[0x3b470] = function(S)
        -- 0x0003b470 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003b474 ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0003b478 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003b47c LW
        S.R15 = S.mem[(S.R3 + (-64))] or 0
        -- 0x0003b480 ADD
        S.R13 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003b484 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b488 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0003b48c LBU
        do local a = S.R15 + (1536); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b490 SB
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
        -- 0x0003b494 LW
        S.R15 = S.mem[(S.R3 + (64))] or 0
        -- 0x0003b498 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003b49c BEQ
        if S.R15 == S.R17 then S.pc = 0x3b4b4 else S.pc = 0x3b4a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b470] = 12

EsoDoom.AotBlocks[0x3b4a0] = function(S)
        -- 0x0003b4a0 SW
        S.mem[(S.R3 + (64))] = S.R15
        -- 0x0003b4a4 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0003b4a8 BEQ
        if S.R12 == S.R16 then S.pc = 0x3b4cc else S.pc = 0x3b4ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b4a0] = 3

EsoDoom.AotBlocks[0x3b4ac] = function(S)
        -- 0x0003b4ac ADDI
        S.R14 = BitAnd((S.R14 + (320)), 0xFFFFFFFF)
        -- 0x0003b4b0 JAL
        S.pc = 0x3b470
        return
end
EsoDoom.AotBlockInsnCounts[0x3b4ac] = 2

EsoDoom.AotBlocks[0x3b4b4] = function(S)
        -- 0x0003b4b4 SW
        S.mem[(S.R3 + (64))] = S.R0
        -- 0x0003b4b8 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0003b4bc BEQ
        if S.R12 == S.R16 then S.pc = 0x3b4cc else S.pc = 0x3b4c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b4b4] = 3

EsoDoom.AotBlocks[0x3b4c0] = function(S)
        -- 0x0003b4c0 ADDI
        S.R14 = BitAnd((S.R14 + (320)), 0xFFFFFFFF)
        -- 0x0003b4c4 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003b4c8 JAL
        S.pc = 0x3b470
        return
end
EsoDoom.AotBlockInsnCounts[0x3b4c0] = 3

EsoDoom.AotBlocks[0x3b4cc] = function(S)
        -- 0x0003b4cc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b4cc] = 1

EsoDoom.AotBlocks[0x3b4d0] = function(S)
        -- 0x0003b4d0 LW
        S.R15 = S.mem[(S.R3 + (84))] or 0
        -- 0x0003b4d4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x3b4e0 else S.pc = 0x3b4d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b4d0] = 2

EsoDoom.AotBlocks[0x3b4d8] = function(S)
        -- 0x0003b4d8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003b4dc SW
        S.mem[(S.R3 + (84))] = S.R15
        -- 0x0003b4e0 LW
        S.R13 = S.mem[(S.R3 + (108))] or 0
        -- 0x0003b4e4 LW
        S.R11 = S.mem[(S.R3 + (80))] or 0
        -- 0x0003b4e8 ADDI
        S.R12 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0003b4ec BNE
        if S.R12 ~= S.R11 then S.pc = 0x3b4f8 else S.pc = 0x3b4f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b4d8] = 6

EsoDoom.AotBlocks[0x3b4e0] = function(S)
        -- 0x0003b4e0 LW
        S.R13 = S.mem[(S.R3 + (108))] or 0
        -- 0x0003b4e4 LW
        S.R11 = S.mem[(S.R3 + (80))] or 0
        -- 0x0003b4e8 ADDI
        S.R12 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0003b4ec BNE
        if S.R12 ~= S.R11 then S.pc = 0x3b4f8 else S.pc = 0x3b4f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b4e0] = 4

EsoDoom.AotBlocks[0x3b4f0] = function(S)
        -- 0x0003b4f0 ADDI
        S.R11 = BitAnd((S.R13 + (-2)), 0xFFFFFFFF)
        -- 0x0003b4f4 SW
        S.mem[(S.R3 + (80))] = S.R11
        -- 0x0003b4f8 SUB
        S.R11 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x0003b4fc BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3b5d8 else S.pc = 0x3b500 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b4f0] = 4

EsoDoom.AotBlocks[0x3b4f8] = function(S)
        -- 0x0003b4f8 SUB
        S.R11 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x0003b4fc BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3b5d8 else S.pc = 0x3b500 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b4f8] = 2

EsoDoom.AotBlocks[0x3b500] = function(S)
        -- 0x0003b500 LW
        S.R12 = S.mem[(S.R3 + (88))] or 0
        -- 0x0003b504 LUI
        S.R13 = 0x49f000
        -- 0x0003b508 LUI
        S.R14 = 0x49d000
        -- 0x0003b50c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003b510 ADDI
        S.R13 = BitAnd((S.R13 + (-1916)), 0xFFFFFFFF)
        -- 0x0003b514 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0003b518 SLLI
        S.R10 = BitAnd((S.R12 * 8), 0xFFFFFFFF)
        -- 0x0003b51c ADDI
        S.R15 = BitAnd((S.R14 + (1796)), 0xFFFFFFFF)
        -- 0x0003b520 ADD
        S.R10 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003b524 LW
        S.R14 = S.mem[(S.R13 + (0))] or 0
        -- 0x0003b528 LW
        S.R12 = S.mem[(S.R10 + (4))] or 0
        -- 0x0003b52c LW
        S.R13 = S.mem[(S.R10 + (0))] or 0
        -- 0x0003b530 LW
        S.R15 = S.mem[(S.R3 + (64))] or 0
        -- 0x0003b534 LUI
        S.R16 = 0x490000
        -- 0x0003b538 ADD
        S.R13 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003b53c ADDI
        S.R16 = BitAnd((S.R16 + (1100)), 0xFFFFFFFF)
        -- 0x0003b540 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0003b544 ADDI
        S.R28 = BitAnd((S.R0 + (50)), 0xFFFFFFFF)
        -- 0x0003b548 ADDI
        S.R6 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003b54c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003b550 ADD
        S.R15 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x0003b554 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003b558 LW
        S.R15 = S.mem[(S.R3 + (-64))] or 0
        -- 0x0003b55c ADD
        S.R12 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x0003b560 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b564 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0003b568 LBU
        do local a = S.R15 + (1536); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b56c SB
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
        -- 0x0003b570 LW
        S.R15 = S.mem[(S.R3 + (64))] or 0
        -- 0x0003b574 LW
        S.R12 = S.mem[(S.R3 + (-64))] or 0
        -- 0x0003b578 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003b57c ADD
        S.R15 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x0003b580 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003b584 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003b588 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b58c ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0003b590 LBU
        do local a = S.R15 + (1536); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b594 SB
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
        -- 0x0003b598 LW
        S.R15 = S.mem[(S.R3 + (64))] or 0
        -- 0x0003b59c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003b5a0 BEQ
        if S.R15 == S.R28 then S.pc = 0x3b5bc else S.pc = 0x3b5a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b500] = 41

EsoDoom.AotBlocks[0x3b54c] = function(S)
        -- 0x0003b54c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003b550 ADD
        S.R15 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x0003b554 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003b558 LW
        S.R15 = S.mem[(S.R3 + (-64))] or 0
        -- 0x0003b55c ADD
        S.R12 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x0003b560 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b564 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0003b568 LBU
        do local a = S.R15 + (1536); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b56c SB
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
        -- 0x0003b570 LW
        S.R15 = S.mem[(S.R3 + (64))] or 0
        -- 0x0003b574 LW
        S.R12 = S.mem[(S.R3 + (-64))] or 0
        -- 0x0003b578 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003b57c ADD
        S.R15 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x0003b580 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003b584 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003b588 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b58c ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0003b590 LBU
        do local a = S.R15 + (1536); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b594 SB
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
        -- 0x0003b598 LW
        S.R15 = S.mem[(S.R3 + (64))] or 0
        -- 0x0003b59c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003b5a0 BEQ
        if S.R15 == S.R28 then S.pc = 0x3b5bc else S.pc = 0x3b5a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b54c] = 22

EsoDoom.AotBlocks[0x3b5a4] = function(S)
        -- 0x0003b5a4 SW
        S.mem[(S.R3 + (64))] = S.R15
        -- 0x0003b5a8 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x0003b5ac BEQ
        if S.R11 == S.R6 then S.pc = 0x3b5d8 else S.pc = 0x3b5b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b5a4] = 3

EsoDoom.AotBlocks[0x3b5b0] = function(S)
        -- 0x0003b5b0 ADDI
        S.R13 = BitAnd((S.R13 + (320)), 0xFFFFFFFF)
        -- 0x0003b5b4 ADDI
        S.R14 = BitAnd((S.R14 + (320)), 0xFFFFFFFF)
        -- 0x0003b5b8 JAL
        S.pc = 0x3b54c
        return
end
EsoDoom.AotBlockInsnCounts[0x3b5b0] = 3

EsoDoom.AotBlocks[0x3b5bc] = function(S)
        -- 0x0003b5bc SW
        S.mem[(S.R3 + (64))] = S.R0
        -- 0x0003b5c0 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x0003b5c4 BEQ
        if S.R11 == S.R6 then S.pc = 0x3b5d8 else S.pc = 0x3b5c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b5bc] = 3

EsoDoom.AotBlocks[0x3b5c8] = function(S)
        -- 0x0003b5c8 ADDI
        S.R13 = BitAnd((S.R13 + (320)), 0xFFFFFFFF)
        -- 0x0003b5cc ADDI
        S.R14 = BitAnd((S.R14 + (320)), 0xFFFFFFFF)
        -- 0x0003b5d0 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003b5d4 JAL
        S.pc = 0x3b54c
        return
end
EsoDoom.AotBlockInsnCounts[0x3b5c8] = 4

EsoDoom.AotBlocks[0x3b5d8] = function(S)
        -- 0x0003b5d8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b5d8] = 1

EsoDoom.AotBlocks[0x3b5dc] = function(S)
        -- 0x0003b5dc LW
        S.R15 = S.mem[(S.R3 + (84))] or 0
        -- 0x0003b5e0 LW
        S.R12 = S.mem[(S.R3 + (80))] or 0
        -- 0x0003b5e4 SUB
        S.R12 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x0003b5e8 BLT
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3b674 else S.pc = 0x3b5ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b5dc] = 4

EsoDoom.AotBlocks[0x3b5ec] = function(S)
        -- 0x0003b5ec LW
        S.R13 = S.mem[(S.R3 + (212))] or 0
        -- 0x0003b5f0 LW
        S.R16 = S.mem[(S.R3 + (76))] or 0
        -- 0x0003b5f4 SUB
        S.R13 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x0003b5f8 MUL
        do local a = S.R13; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0003b5fc LW
        S.R10 = S.mem[(S.R3 + (88))] or 0
        -- 0x0003b600 LUI
        S.R11 = 0x49d000
        -- 0x0003b604 LUI
        S.R14 = 0x49f000
        -- 0x0003b608 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003b60c ADDI
        S.R14 = BitAnd((S.R14 + (-1916)), 0xFFFFFFFF)
        -- 0x0003b610 ADDI
        S.R11 = BitAnd((S.R11 + (1796)), 0xFFFFFFFF)
        -- 0x0003b614 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003b618 ADD
        S.R11 = BitAnd((S.R11 + S.R10), 0xFFFFFFFF)
        -- 0x0003b61c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003b620 LW
        S.R14 = S.mem[(S.R11 + (0))] or 0
        -- 0x0003b624 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003b628 LW
        S.R15 = S.mem[(S.R3 + (72))] or 0
        -- 0x0003b62c ADD
        S.R11 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x0003b630 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0003b634 ADDI
        S.R17 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003b638 LW
        S.R15 = S.mem[(S.R3 + (68))] or 0
        -- 0x0003b63c SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x0003b640 LW
        S.R14 = S.mem[(S.R3 + (60))] or 0
        -- 0x0003b644 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003b648 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b64c LW
        S.R15 = S.mem[(S.R3 + (92))] or 0
        -- 0x0003b650 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0003b654 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0003b658 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b65c ADD
        S.R13 = BitAnd((S.R13 + S.R16), 0xFFFFFFFF)
        -- 0x0003b660 ADDI
        S.R11 = BitAnd((S.R11 + (320)), 0xFFFFFFFF)
        -- 0x0003b664 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0003b668 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b66c SB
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
        -- 0x0003b670 BNE
        if S.R12 ~= S.R17 then S.pc = 0x3b638 else S.pc = 0x3b674 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b5ec] = 34

EsoDoom.AotBlocks[0x3b638] = function(S)
        -- 0x0003b638 LW
        S.R15 = S.mem[(S.R3 + (68))] or 0
        -- 0x0003b63c SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x0003b640 LW
        S.R14 = S.mem[(S.R3 + (60))] or 0
        -- 0x0003b644 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003b648 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b64c LW
        S.R15 = S.mem[(S.R3 + (92))] or 0
        -- 0x0003b650 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0003b654 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0003b658 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b65c ADD
        S.R13 = BitAnd((S.R13 + S.R16), 0xFFFFFFFF)
        -- 0x0003b660 ADDI
        S.R11 = BitAnd((S.R11 + (320)), 0xFFFFFFFF)
        -- 0x0003b664 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0003b668 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b66c SB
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
        -- 0x0003b670 BNE
        if S.R12 ~= S.R17 then S.pc = 0x3b638 else S.pc = 0x3b674 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b638] = 15

EsoDoom.AotBlocks[0x3b674] = function(S)
        -- 0x0003b674 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b674] = 1

EsoDoom.AotBlocks[0x3b678] = function(S)
        -- 0x0003b678 LW
        S.R14 = S.mem[(S.R3 + (84))] or 0
        -- 0x0003b67c LW
        S.R11 = S.mem[(S.R3 + (80))] or 0
        -- 0x0003b680 SUB
        S.R11 = BitAnd((S.R11 - S.R14), 0xFFFFFFFF)
        -- 0x0003b684 BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3b744 else S.pc = 0x3b688 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b678] = 4

EsoDoom.AotBlocks[0x3b688] = function(S)
        -- 0x0003b688 LW
        S.R12 = S.mem[(S.R3 + (212))] or 0
        -- 0x0003b68c LW
        S.R30 = S.mem[(S.R3 + (76))] or 0
        -- 0x0003b690 SUB
        S.R12 = BitAnd((S.R14 - S.R12), 0xFFFFFFFF)
        -- 0x0003b694 MUL
        do local a = S.R12; local b = S.R30
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0003b698 LW
        S.R10 = S.mem[(S.R3 + (88))] or 0
        -- 0x0003b69c LUI
        S.R13 = 0x49f000
        -- 0x0003b6a0 LUI
        S.R15 = 0x49d000
        -- 0x0003b6a4 SLLI
        S.R16 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0003b6a8 ADDI
        S.R15 = BitAnd((S.R15 + (1796)), 0xFFFFFFFF)
        -- 0x0003b6ac ADDI
        S.R13 = BitAnd((S.R13 + (-1916)), 0xFFFFFFFF)
        -- 0x0003b6b0 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0003b6b4 ADD
        S.R14 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0003b6b8 ADD
        S.R13 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x0003b6bc LW
        S.R16 = S.mem[(S.R13 + (0))] or 0
        -- 0x0003b6c0 LW
        S.R10 = S.mem[(S.R14 + (0))] or 0
        -- 0x0003b6c4 LW
        S.R13 = S.mem[(S.R13 + (4))] or 0
        -- 0x0003b6c8 LW
        S.R15 = S.mem[(S.R3 + (72))] or 0
        -- 0x0003b6cc ADD
        S.R16 = BitAnd((S.R10 + S.R16), 0xFFFFFFFF)
        -- 0x0003b6d0 ADD
        S.R10 = BitAnd((S.R10 + S.R13), 0xFFFFFFFF)
        -- 0x0003b6d4 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0003b6d8 ADDI
        S.R31 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003b6dc LW
        S.R15 = S.mem[(S.R3 + (68))] or 0
        -- 0x0003b6e0 SRAI
        S.R17 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x0003b6e4 LW
        S.R14 = S.mem[(S.R3 + (60))] or 0
        -- 0x0003b6e8 ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x0003b6ec LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b6f0 LW
        S.R15 = S.mem[(S.R3 + (92))] or 0
        -- 0x0003b6f4 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x0003b6f8 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003b6fc LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b700 ADD
        S.R12 = BitAnd((S.R12 + S.R30), 0xFFFFFFFF)
        -- 0x0003b704 ADDI
        S.R16 = BitAnd((S.R16 + (320)), 0xFFFFFFFF)
        -- 0x0003b708 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0003b70c LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b710 ADDI
        S.R10 = BitAnd((S.R10 + (320)), 0xFFFFFFFF)
        -- 0x0003b714 SB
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
        -- 0x0003b718 LW
        S.R13 = S.mem[(S.R3 + (68))] or 0
        -- 0x0003b71c LW
        S.R14 = S.mem[(S.R3 + (60))] or 0
        -- 0x0003b720 LW
        S.R15 = S.mem[(S.R3 + (92))] or 0
        -- 0x0003b724 ADD
        S.R13 = BitAnd((S.R13 + S.R17), 0xFFFFFFFF)
        -- 0x0003b728 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b72c ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003b730 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b734 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0003b738 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b73c SB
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
        -- 0x0003b740 BNE
        if S.R11 ~= S.R31 then S.pc = 0x3b6dc else S.pc = 0x3b744 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b688] = 47

EsoDoom.AotBlocks[0x3b6dc] = function(S)
        -- 0x0003b6dc LW
        S.R15 = S.mem[(S.R3 + (68))] or 0
        -- 0x0003b6e0 SRAI
        S.R17 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x0003b6e4 LW
        S.R14 = S.mem[(S.R3 + (60))] or 0
        -- 0x0003b6e8 ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x0003b6ec LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b6f0 LW
        S.R15 = S.mem[(S.R3 + (92))] or 0
        -- 0x0003b6f4 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x0003b6f8 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003b6fc LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b700 ADD
        S.R12 = BitAnd((S.R12 + S.R30), 0xFFFFFFFF)
        -- 0x0003b704 ADDI
        S.R16 = BitAnd((S.R16 + (320)), 0xFFFFFFFF)
        -- 0x0003b708 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0003b70c LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b710 ADDI
        S.R10 = BitAnd((S.R10 + (320)), 0xFFFFFFFF)
        -- 0x0003b714 SB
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
        -- 0x0003b718 LW
        S.R13 = S.mem[(S.R3 + (68))] or 0
        -- 0x0003b71c LW
        S.R14 = S.mem[(S.R3 + (60))] or 0
        -- 0x0003b720 LW
        S.R15 = S.mem[(S.R3 + (92))] or 0
        -- 0x0003b724 ADD
        S.R13 = BitAnd((S.R13 + S.R17), 0xFFFFFFFF)
        -- 0x0003b728 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b72c ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003b730 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b734 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0003b738 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b73c SB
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
        -- 0x0003b740 BNE
        if S.R11 ~= S.R31 then S.pc = 0x3b6dc else S.pc = 0x3b744 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b6dc] = 26

EsoDoom.AotBlocks[0x3b744] = function(S)
        -- 0x0003b744 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b744] = 1

EsoDoom.AotBlocks[0x3b748] = function(S)
        -- 0x0003b748 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0003b74c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003b750 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003b754 ADDI
        S.R10 = BitAnd((S.R0 + (768)), 0xFFFFFFFF)
        -- 0x0003b758 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0003b75c JAL
        S.R1 = 0x3b760
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x3b748] = 6

EsoDoom.AotBlocks[0x3b760] = function(S)
        -- 0x0003b760 SW
        S.mem[(S.R3 + (56))] = S.R10
        -- 0x0003b764 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003b768 ADDI
        S.R6 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0003b76c ADDI
        S.R17 = BitAnd((S.R0 + (256)), 0xFFFFFFFF)
        -- 0x0003b770 JAL
        S.pc = 0x3b778
        return
end
EsoDoom.AotBlockInsnCounts[0x3b760] = 5

EsoDoom.AotBlocks[0x3b774] = function(S)
        -- 0x0003b774 LW
        S.R10 = S.mem[(S.R3 + (56))] or 0
        -- 0x0003b778 ADDI
        S.R11 = BitAnd((S.R15 + (512)), 0xFFFFFFFF)
        -- 0x0003b77c ADDI
        S.R14 = BitAnd((S.R15 + (-112)), 0xFFFFFFFF)
        -- 0x0003b780 ADD
        S.R16 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x0003b784 ADDI
        S.R12 = BitAnd((S.R15 + (256)), 0xFFFFFFFF)
        -- 0x0003b788 BGEU
        if S.R6 >= S.R14 then S.pc = 0x3b7bc else S.pc = 0x3b78c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b774] = 6

EsoDoom.AotBlocks[0x3b778] = function(S)
        -- 0x0003b778 ADDI
        S.R11 = BitAnd((S.R15 + (512)), 0xFFFFFFFF)
        -- 0x0003b77c ADDI
        S.R14 = BitAnd((S.R15 + (-112)), 0xFFFFFFFF)
        -- 0x0003b780 ADD
        S.R16 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x0003b784 ADDI
        S.R12 = BitAnd((S.R15 + (256)), 0xFFFFFFFF)
        -- 0x0003b788 BGEU
        if S.R6 >= S.R14 then S.pc = 0x3b7bc else S.pc = 0x3b78c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b778] = 5

EsoDoom.AotBlocks[0x3b78c] = function(S)
        -- 0x0003b78c SB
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
        -- 0x0003b790 LW
        S.R14 = S.mem[(S.R3 + (56))] or 0
        -- 0x0003b794 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0003b798 SB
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
        -- 0x0003b79c LW
        S.R14 = S.mem[(S.R3 + (56))] or 0
        -- 0x0003b7a0 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003b7a4 SB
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
        -- 0x0003b7a8 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003b7ac BNE
        if S.R15 ~= S.R17 then S.pc = 0x3b774 else S.pc = 0x3b7b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b78c] = 9

EsoDoom.AotBlocks[0x3b7b0] = function(S)
        -- 0x0003b7b0 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003b7b4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003b7b8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b7b0] = 3

EsoDoom.AotBlocks[0x3b7bc] = function(S)
        -- 0x0003b7bc ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x0003b7c0 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0003b7c4 ADDI
        S.R16 = BitAnd((S.R14 + (96)), 0xFFFFFFFF)
        -- 0x0003b7c8 SB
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
        -- 0x0003b7cc LW
        S.R10 = S.mem[(S.R3 + (56))] or 0
        -- 0x0003b7d0 ADDI
        S.R16 = BitAnd((S.R14 + (64)), 0xFFFFFFFF)
        -- 0x0003b7d4 ADDI
        S.R14 = BitAnd((S.R14 + (32)), 0xFFFFFFFF)
        -- 0x0003b7d8 ADD
        S.R12 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x0003b7dc SB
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
        -- 0x0003b7e0 LW
        S.R12 = S.mem[(S.R3 + (56))] or 0
        -- 0x0003b7e4 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003b7e8 ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x0003b7ec SB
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
        -- 0x0003b7f0 JAL
        S.pc = 0x3b774
        return
end
EsoDoom.AotBlockInsnCounts[0x3b7bc] = 14

EsoDoom.AotBlocks[0x3b7f4] = function(S)
        -- 0x0003b7f4 LW
        S.R14 = S.mem[(S.R3 + (52))] or 0
        -- 0x0003b7f8 LW
        S.R15 = S.mem[(S.R3 + (48))] or 0
        -- 0x0003b7fc LUI
        S.R12 = 0x49f000
        -- 0x0003b800 LW
        S.R17 = S.mem[(S.R3 + (28))] or 0
        -- 0x0003b804 LW
        S.R16 = S.mem[(S.R3 + (36))] or 0
        -- 0x0003b808 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0003b80c LUI
        S.R11 = 0x49d000
        -- 0x0003b810 ADDI
        S.R12 = BitAnd((S.R12 + (-1916)), 0xFFFFFFFF)
        -- 0x0003b814 SLLI
        S.R6 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003b818 ADD
        S.R12 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x0003b81c LW
        S.R13 = S.mem[(S.R3 + (32))] or 0
        -- 0x0003b820 LW
        S.R14 = S.mem[(S.R3 + (24))] or 0
        -- 0x0003b824 ADDI
        S.R11 = BitAnd((S.R11 + (1796)), 0xFFFFFFFF)
        -- 0x0003b828 ADD
        S.R11 = BitAnd((S.R11 + S.R6), 0xFFFFFFFF)
        -- 0x0003b82c LW
        S.R10 = S.mem[(S.R11 + (0))] or 0
        -- 0x0003b830 LW
        S.R29 = S.mem[(S.R12 + (0))] or 0
        -- 0x0003b834 LW
        S.R28 = S.mem[(S.R3 + (44))] or 0
        -- 0x0003b838 LUI
        S.R6 = 0xffff0000
        -- 0x0003b83c SLLI
        S.R17 = BitAnd((S.R17 * 1024), 0xFFFFFFFF)
        -- 0x0003b840 SLLI
        S.R16 = BitAnd((S.R16 * 1024), 0xFFFFFFFF)
        -- 0x0003b844 AND
        S.R17 = EsoDoom.BitAnd(S.R17, S.R6)
        -- 0x0003b848 AND
        S.R16 = EsoDoom.BitAnd(S.R16, S.R6)
        -- 0x0003b84c SLLI
        S.R30 = BitAnd((S.R14 * 1024), 0xFFFFFFFF)
        -- 0x0003b850 SLLI
        S.R6 = BitAnd((S.R13 * 1024), 0xFFFFFFFF)
        -- 0x0003b854 LW
        S.R12 = S.mem[(S.R3 + (20))] or 0
        -- 0x0003b858 LW
        S.R11 = S.mem[(S.R3 + (40))] or 0
        -- 0x0003b85c SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R30, 16), 0xFFFFFFFF)
        -- 0x0003b860 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R6, 16), 0xFFFFFFFF)
        -- 0x0003b864 ADD
        S.R10 = BitAnd((S.R29 + S.R10), 0xFFFFFFFF)
        -- 0x0003b868 SUB
        S.R15 = BitAnd((S.R28 - S.R15), 0xFFFFFFFF)
        -- 0x0003b86c OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R17, S.R14), 0xFFFFFFFF)
        -- 0x0003b870 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R16, S.R13), 0xFFFFFFFF)
        -- 0x0003b874 JAL
        S.pc = 0x4b99c
        return
end
EsoDoom.AotBlockInsnCounts[0x3b7f4] = 33

EsoDoom.AotBlocks[0x3b878] = function(S)
        -- 0x0003b878 LW
        S.R15 = S.mem[(S.R3 + (48))] or 0
        -- 0x0003b87c LW
        S.R13 = S.mem[(S.R3 + (52))] or 0
        -- 0x0003b880 LUI
        S.R12 = 0x49d000
        -- 0x0003b884 LUI
        S.R14 = 0x49f000
        -- 0x0003b888 SLLI
        S.R6 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0003b88c SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0003b890 ADDI
        S.R12 = BitAnd((S.R12 + (1796)), 0xFFFFFFFF)
        -- 0x0003b894 ADDI
        S.R14 = BitAnd((S.R14 + (-1916)), 0xFFFFFFFF)
        -- 0x0003b898 LW
        S.R11 = S.mem[(S.R3 + (44))] or 0
        -- 0x0003b89c ADD
        S.R12 = BitAnd((S.R12 + S.R6), 0xFFFFFFFF)
        -- 0x0003b8a0 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003b8a4 LW
        S.R13 = S.mem[(S.R3 + (36))] or 0
        -- 0x0003b8a8 LW
        S.R17 = S.mem[(S.R3 + (28))] or 0
        -- 0x0003b8ac LW
        S.R30 = S.mem[(S.R12 + (0))] or 0
        -- 0x0003b8b0 LW
        S.R10 = S.mem[(S.R3 + (32))] or 0
        -- 0x0003b8b4 LW
        S.R12 = S.mem[(S.R3 + (24))] or 0
        -- 0x0003b8b8 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x0003b8bc SUB
        S.R6 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x0003b8c0 LUI
        S.R28 = 0xffff0000
        -- 0x0003b8c4 SLLI
        S.R13 = BitAnd((S.R13 * 1024), 0xFFFFFFFF)
        -- 0x0003b8c8 SLLI
        S.R17 = BitAnd((S.R17 * 1024), 0xFFFFFFFF)
        -- 0x0003b8cc ADD
        S.R14 = BitAnd((S.R14 + S.R30), 0xFFFFFFFF)
        -- 0x0003b8d0 AND
        S.R13 = EsoDoom.BitAnd(S.R13, S.R28)
        -- 0x0003b8d4 AND
        S.R17 = EsoDoom.BitAnd(S.R17, S.R28)
        -- 0x0003b8d8 ADDI
        S.R6 = BitAnd((S.R6 + (1)), 0xFFFFFFFF)
        -- 0x0003b8dc SLLI
        S.R28 = BitAnd((S.R12 * 1024), 0xFFFFFFFF)
        -- 0x0003b8e0 SLLI
        S.R30 = BitAnd((S.R10 * 1024), 0xFFFFFFFF)
        -- 0x0003b8e4 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R30, 16), 0xFFFFFFFF)
        -- 0x0003b8e8 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R28, 16), 0xFFFFFFFF)
        -- 0x0003b8ec SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003b8f0 SLLI
        S.R6 = BitAnd((S.R6 * 2), 0xFFFFFFFF)
        -- 0x0003b8f4 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x0003b8f8 LUI
        S.R28 = 0x1000
        -- 0x0003b8fc SW
        S.mem[(S.R3 + (44))] = S.R11
        -- 0x0003b900 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R10), 0xFFFFFFFF)
        -- 0x0003b904 SW
        S.mem[(S.R3 + (48))] = S.R15
        -- 0x0003b908 ADD
        S.R6 = BitAnd((S.R14 + S.R6), 0xFFFFFFFF)
        -- 0x0003b90c OR
        S.R17 = BitAnd(EsoDoom.BitOr(S.R17, S.R12), 0xFFFFFFFF)
        -- 0x0003b910 ADDI
        S.R28 = BitAnd((S.R28 + (-64)), 0xFFFFFFFF)
        -- 0x0003b914 LW
        S.R12 = S.mem[(S.R3 + (20))] or 0
        -- 0x0003b918 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R13, 4), 0xFFFFFFFF)
        -- 0x0003b91c SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R13, 26), 0xFFFFFFFF)
        -- 0x0003b920 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R28)
        -- 0x0003b924 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0003b928 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0003b92c LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b930 LW
        S.R12 = S.mem[(S.R3 + (40))] or 0
        -- 0x0003b934 ADDI
        S.R14 = BitAnd((S.R14 + (2)), 0xFFFFFFFF)
        -- 0x0003b938 ADD
        S.R13 = BitAnd((S.R13 + S.R17), 0xFFFFFFFF)
        -- 0x0003b93c ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x0003b940 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b944 SB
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
        -- 0x0003b948 LW
        S.R11 = S.mem[(S.R3 + (20))] or 0
        -- 0x0003b94c LW
        S.R12 = S.mem[(S.R3 + (40))] or 0
        -- 0x0003b950 ADD
        S.R15 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0003b954 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b958 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0003b95c LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b960 SB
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
        -- 0x0003b964 BNE
        if S.R14 ~= S.R6 then S.pc = 0x3b914 else S.pc = 0x3b968 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b878] = 60

EsoDoom.AotBlocks[0x3b914] = function(S)
        -- 0x0003b914 LW
        S.R12 = S.mem[(S.R3 + (20))] or 0
        -- 0x0003b918 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R13, 4), 0xFFFFFFFF)
        -- 0x0003b91c SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R13, 26), 0xFFFFFFFF)
        -- 0x0003b920 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R28)
        -- 0x0003b924 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0003b928 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0003b92c LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b930 LW
        S.R12 = S.mem[(S.R3 + (40))] or 0
        -- 0x0003b934 ADDI
        S.R14 = BitAnd((S.R14 + (2)), 0xFFFFFFFF)
        -- 0x0003b938 ADD
        S.R13 = BitAnd((S.R13 + S.R17), 0xFFFFFFFF)
        -- 0x0003b93c ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x0003b940 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b944 SB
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
        -- 0x0003b948 LW
        S.R11 = S.mem[(S.R3 + (20))] or 0
        -- 0x0003b94c LW
        S.R12 = S.mem[(S.R3 + (40))] or 0
        -- 0x0003b950 ADD
        S.R15 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0003b954 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b958 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0003b95c LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003b960 SB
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
        -- 0x0003b964 BNE
        if S.R14 ~= S.R6 then S.pc = 0x3b914 else S.pc = 0x3b968 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b914] = 21

EsoDoom.AotBlocks[0x3b968] = function(S)
        -- 0x0003b968 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b968] = 1

EsoDoom.AotBlocks[0x3b96c] = function(S)
        -- 0x0003b96c ADDI
        S.R15 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x0003b970 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0003b974 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x0003b978 SW
        S.mem[(S.R3 + (104))] = S.R15
        -- 0x0003b97c BGE
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3b9a4 else S.pc = 0x3b980 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b96c] = 5

EsoDoom.AotBlocks[0x3b980] = function(S)
        -- 0x0003b980 LUI
        S.R14 = 0x49d000
        -- 0x0003b984 ADD
        S.R13 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0003b988 ADDI
        S.R14 = BitAnd((S.R14 + (1796)), 0xFFFFFFFF)
        -- 0x0003b98c SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x0003b990 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003b994 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x0003b998 BNE
        if S.R15 ~= S.R13 then S.pc = 0x3b98c else S.pc = 0x3b99c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b980] = 7

EsoDoom.AotBlocks[0x3b98c] = function(S)
        -- 0x0003b98c SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x0003b990 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003b994 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x0003b998 BNE
        if S.R15 ~= S.R13 then S.pc = 0x3b98c else S.pc = 0x3b99c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b98c] = 4

EsoDoom.AotBlocks[0x3b99c] = function(S)
        -- 0x0003b99c ADDI
        S.R15 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x0003b9a0 BEQ
        if S.R10 == S.R15 then S.pc = 0x3b9f0 else S.pc = 0x3b9a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b99c] = 2

EsoDoom.AotBlocks[0x3b9a4] = function(S)
        -- 0x0003b9a4 ADDI
        S.R15 = BitAnd((S.R0 + (168)), 0xFFFFFFFF)
        -- 0x0003b9a8 SUB
        S.R15 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x0003b9ac SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x0003b9b0 SW
        S.mem[(S.R3 + (100))] = S.R15
        -- 0x0003b9b4 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3b9ec else S.pc = 0x3b9b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b9a4] = 5

EsoDoom.AotBlocks[0x3b9b0] = function(S)
        -- 0x0003b9b0 SW
        S.mem[(S.R3 + (100))] = S.R15
        -- 0x0003b9b4 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3b9ec else S.pc = 0x3b9b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b9b0] = 2

EsoDoom.AotBlocks[0x3b9b8] = function(S)
        -- 0x0003b9b8 SLLI
        S.R13 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003b9bc LW
        S.R14 = S.mem[(S.R3 + (752))] or 0
        -- 0x0003b9c0 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0003b9c4 LUI
        S.R15 = 0x49f000
        -- 0x0003b9c8 SLLI
        S.R11 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x0003b9cc SLLI
        S.R13 = BitAnd((S.R13 * 64), 0xFFFFFFFF)
        -- 0x0003b9d0 ADDI
        S.R15 = BitAnd((S.R15 + (-1916)), 0xFFFFFFFF)
        -- 0x0003b9d4 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003b9d8 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0003b9dc SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x0003b9e0 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003b9e4 ADDI
        S.R14 = BitAnd((S.R14 + (320)), 0xFFFFFFFF)
        -- 0x0003b9e8 BNE
        if S.R15 ~= S.R11 then S.pc = 0x3b9dc else S.pc = 0x3b9ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b9b8] = 13

EsoDoom.AotBlocks[0x3b9dc] = function(S)
        -- 0x0003b9dc SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x0003b9e0 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003b9e4 ADDI
        S.R14 = BitAnd((S.R14 + (320)), 0xFFFFFFFF)
        -- 0x0003b9e8 BNE
        if S.R15 ~= S.R11 then S.pc = 0x3b9dc else S.pc = 0x3b9ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b9dc] = 4

EsoDoom.AotBlocks[0x3b9ec] = function(S)
        -- 0x0003b9ec JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b9ec] = 1

EsoDoom.AotBlocks[0x3b9f0] = function(S)
        -- 0x0003b9f0 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003b9f4 JAL
        S.pc = 0x3b9b0
        return
end
EsoDoom.AotBlockInsnCounts[0x3b9f0] = 2

EsoDoom.AotBlocks[0x3b9f8] = function(S)
        -- 0x0003b9f8 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0003b9fc SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x0003ba00 LW
        S.R14 = S.mem[(S.R3 + (112))] or 0
        -- 0x0003ba04 SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x0003ba08 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0003ba0c ADDI
        S.R15 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x0003ba10 LW
        S.R10 = S.mem[(S.R3 + (96))] or 0
        -- 0x0003ba14 BEQ
        if S.R14 == S.R15 then S.pc = 0x3bcc0 else S.pc = 0x3ba18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3b9f8] = 8

EsoDoom.AotBlocks[0x3ba18] = function(S)
        -- 0x0003ba18 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0003ba1c SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0003ba20 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0003ba24 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0003ba28 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0003ba2c SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x0003ba30 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x0003ba34 BEQ
        if S.R10 == S.R0 then S.pc = 0x3bce0 else S.pc = 0x3ba38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ba18] = 8

EsoDoom.AotBlocks[0x3ba38] = function(S)
        -- 0x0003ba38 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x0003ba3c ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0003ba40 BEQ
        if S.R14 == S.R15 then S.pc = 0x3bcb4 else S.pc = 0x3ba44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ba38] = 3

EsoDoom.AotBlocks[0x3ba44] = function(S)
        -- 0x0003ba44 LUI
        S.R10 = 0x6a000
        -- 0x0003ba48 ADDI
        S.R10 = BitAnd((S.R10 + (-756)), 0xFFFFFFFF)
        -- 0x0003ba4c ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003ba50 JAL
        S.R1 = 0x3ba54
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x3ba44] = 4

EsoDoom.AotBlocks[0x3ba4c] = function(S)
        -- 0x0003ba4c ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003ba50 JAL
        S.R1 = 0x3ba54
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x3ba4c] = 2

EsoDoom.AotBlocks[0x3ba54] = function(S)
        -- 0x0003ba54 LW
        S.R18 = S.mem[(S.R3 + (96))] or 0
        -- 0x0003ba58 LUI
        S.R21 = 0x1000
        -- 0x0003ba5c LUI
        S.R20 = 0x3000
        -- 0x0003ba60 ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003ba64 ADDI
        S.R18 = BitAnd((S.R18 + (320)), 0xFFFFFFFF)
        -- 0x0003ba68 ADDI
        S.R21 = BitAnd((S.R21 + (-64)), 0xFFFFFFFF)
        -- 0x0003ba6c ADDI
        S.R20 = BitAnd((S.R20 + (-1536)), 0xFFFFFFFF)
        -- 0x0003ba70 ADDI
        S.R19 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003ba74 AND
        S.R9 = EsoDoom.BitAnd(S.R19, S.R21)
        -- 0x0003ba78 ADD
        S.R9 = BitAnd((S.R22 + S.R9), 0xFFFFFFFF)
        -- 0x0003ba7c ADDI
        S.R8 = BitAnd((S.R18 + (-320)), 0xFFFFFFFF)
        -- 0x0003ba80 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003ba84 ADDI
        S.R12 = BitAnd((S.R0 + (64)), 0xFFFFFFFF)
        -- 0x0003ba88 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003ba8c ADDI
        S.R8 = BitAnd((S.R8 + (64)), 0xFFFFFFFF)
        -- 0x0003ba90 JAL
        S.R1 = 0x3ba94
        S.pc = 0x4bad8
        return
end
EsoDoom.AotBlockInsnCounts[0x3ba54] = 16

EsoDoom.AotBlocks[0x3ba74] = function(S)
        -- 0x0003ba74 AND
        S.R9 = EsoDoom.BitAnd(S.R19, S.R21)
        -- 0x0003ba78 ADD
        S.R9 = BitAnd((S.R22 + S.R9), 0xFFFFFFFF)
        -- 0x0003ba7c ADDI
        S.R8 = BitAnd((S.R18 + (-320)), 0xFFFFFFFF)
        -- 0x0003ba80 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003ba84 ADDI
        S.R12 = BitAnd((S.R0 + (64)), 0xFFFFFFFF)
        -- 0x0003ba88 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003ba8c ADDI
        S.R8 = BitAnd((S.R8 + (64)), 0xFFFFFFFF)
        -- 0x0003ba90 JAL
        S.R1 = 0x3ba94
        S.pc = 0x4bad8
        return
end
EsoDoom.AotBlockInsnCounts[0x3ba74] = 8

EsoDoom.AotBlocks[0x3ba80] = function(S)
        -- 0x0003ba80 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003ba84 ADDI
        S.R12 = BitAnd((S.R0 + (64)), 0xFFFFFFFF)
        -- 0x0003ba88 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003ba8c ADDI
        S.R8 = BitAnd((S.R8 + (64)), 0xFFFFFFFF)
        -- 0x0003ba90 JAL
        S.R1 = 0x3ba94
        S.pc = 0x4bad8
        return
end
EsoDoom.AotBlockInsnCounts[0x3ba80] = 5

EsoDoom.AotBlocks[0x3ba94] = function(S)
        -- 0x0003ba94 BNE
        if S.R8 ~= S.R18 then S.pc = 0x3ba80 else S.pc = 0x3ba98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ba94] = 1

EsoDoom.AotBlocks[0x3ba98] = function(S)
        -- 0x0003ba98 ADDI
        S.R19 = BitAnd((S.R19 + (64)), 0xFFFFFFFF)
        -- 0x0003ba9c ADDI
        S.R18 = BitAnd((S.R8 + (320)), 0xFFFFFFFF)
        -- 0x0003baa0 BNE
        if S.R19 ~= S.R20 then S.pc = 0x3ba74 else S.pc = 0x3baa4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ba98] = 3

EsoDoom.AotBlocks[0x3baa4] = function(S)
        -- 0x0003baa4 LW
        S.R10 = S.mem[(S.R3 + (96))] or 0
        -- 0x0003baa8 JAL
        S.R1 = 0x3baac
        S.pc = 0x442b8
        return
end
EsoDoom.AotBlockInsnCounts[0x3baa4] = 2

EsoDoom.AotBlocks[0x3baac] = function(S)
        -- 0x0003baac LUI
        S.R10 = 0x6a000
        -- 0x0003bab0 ADDI
        S.R10 = BitAnd((S.R10 + (-744)), 0xFFFFFFFF)
        -- 0x0003bab4 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003bab8 JAL
        S.R1 = 0x3babc
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x3baac] = 4

EsoDoom.AotBlocks[0x3babc] = function(S)
        -- 0x0003babc LW
        S.R15 = S.mem[(S.R3 + (112))] or 0
        -- 0x0003bac0 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003bac4 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3bcfc else S.pc = 0x3bac8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3babc] = 3

EsoDoom.AotBlocks[0x3bac8] = function(S)
        -- 0x0003bac8 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003bacc LW
        S.R11 = S.mem[(S.R3 + (100))] or 0
        -- 0x0003bad0 LW
        S.R10 = S.mem[(S.R3 + (104))] or 0
        -- 0x0003bad4 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0003bad8 ADDI
        S.R11 = BitAnd((S.R11 + (-8)), 0xFFFFFFFF)
        -- 0x0003badc ADD
        S.R10 = BitAnd((S.R18 + S.R10), 0xFFFFFFFF)
        -- 0x0003bae0 JAL
        S.R1 = 0x3bae4
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x3bac8] = 7

EsoDoom.AotBlocks[0x3bacc] = function(S)
        -- 0x0003bacc LW
        S.R11 = S.mem[(S.R3 + (100))] or 0
        -- 0x0003bad0 LW
        S.R10 = S.mem[(S.R3 + (104))] or 0
        -- 0x0003bad4 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0003bad8 ADDI
        S.R11 = BitAnd((S.R11 + (-8)), 0xFFFFFFFF)
        -- 0x0003badc ADD
        S.R10 = BitAnd((S.R18 + S.R10), 0xFFFFFFFF)
        -- 0x0003bae0 JAL
        S.R1 = 0x3bae4
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x3bacc] = 6

EsoDoom.AotBlocks[0x3bae4] = function(S)
        -- 0x0003bae4 LW
        S.R15 = S.mem[(S.R3 + (112))] or 0
        -- 0x0003bae8 ADDI
        S.R18 = BitAnd((S.R18 + (8)), 0xFFFFFFFF)
        -- 0x0003baec BLT
        do local a = S.R18; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3bacc else S.pc = 0x3baf0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bae4] = 3

EsoDoom.AotBlocks[0x3baf0] = function(S)
        -- 0x0003baf0 LUI
        S.R10 = 0x6a000
        -- 0x0003baf4 ADDI
        S.R10 = BitAnd((S.R10 + (-736)), 0xFFFFFFFF)
        -- 0x0003baf8 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003bafc JAL
        S.R1 = 0x3bb00
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x3baf0] = 4

EsoDoom.AotBlocks[0x3bb00] = function(S)
        -- 0x0003bb00 LW
        S.R15 = S.mem[(S.R3 + (112))] or 0
        -- 0x0003bb04 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003bb08 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3bd00 else S.pc = 0x3bb0c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bb00] = 3

EsoDoom.AotBlocks[0x3bb0c] = function(S)
        -- 0x0003bb0c ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003bb10 LW
        S.R15 = S.mem[(S.R3 + (108))] or 0
        -- 0x0003bb14 LW
        S.R11 = S.mem[(S.R3 + (100))] or 0
        -- 0x0003bb18 LW
        S.R10 = S.mem[(S.R3 + (104))] or 0
        -- 0x0003bb1c ADDI
        S.R12 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0003bb20 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0003bb24 ADD
        S.R10 = BitAnd((S.R18 + S.R10), 0xFFFFFFFF)
        -- 0x0003bb28 JAL
        S.R1 = 0x3bb2c
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x3bb0c] = 8

EsoDoom.AotBlocks[0x3bb10] = function(S)
        -- 0x0003bb10 LW
        S.R15 = S.mem[(S.R3 + (108))] or 0
        -- 0x0003bb14 LW
        S.R11 = S.mem[(S.R3 + (100))] or 0
        -- 0x0003bb18 LW
        S.R10 = S.mem[(S.R3 + (104))] or 0
        -- 0x0003bb1c ADDI
        S.R12 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0003bb20 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0003bb24 ADD
        S.R10 = BitAnd((S.R18 + S.R10), 0xFFFFFFFF)
        -- 0x0003bb28 JAL
        S.R1 = 0x3bb2c
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x3bb10] = 7

EsoDoom.AotBlocks[0x3bb2c] = function(S)
        -- 0x0003bb2c LW
        S.R15 = S.mem[(S.R3 + (112))] or 0
        -- 0x0003bb30 ADDI
        S.R18 = BitAnd((S.R18 + (8)), 0xFFFFFFFF)
        -- 0x0003bb34 BLT
        do local a = S.R18; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3bb10 else S.pc = 0x3bb38 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bb2c] = 3

EsoDoom.AotBlocks[0x3bb38] = function(S)
        -- 0x0003bb38 LUI
        S.R10 = 0x6a000
        -- 0x0003bb3c ADDI
        S.R10 = BitAnd((S.R10 + (-728)), 0xFFFFFFFF)
        -- 0x0003bb40 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003bb44 JAL
        S.R1 = 0x3bb48
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x3bb38] = 4

EsoDoom.AotBlocks[0x3bb48] = function(S)
        -- 0x0003bb48 LW
        S.R15 = S.mem[(S.R3 + (108))] or 0
        -- 0x0003bb4c ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003bb50 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003bb54 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3bb7c else S.pc = 0x3bb58 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bb48] = 4

EsoDoom.AotBlocks[0x3bb58] = function(S)
        -- 0x0003bb58 LW
        S.R11 = S.mem[(S.R3 + (100))] or 0
        -- 0x0003bb5c LW
        S.R10 = S.mem[(S.R3 + (104))] or 0
        -- 0x0003bb60 ADDI
        S.R12 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0003bb64 ADD
        S.R11 = BitAnd((S.R18 + S.R11), 0xFFFFFFFF)
        -- 0x0003bb68 ADDI
        S.R10 = BitAnd((S.R10 + (-8)), 0xFFFFFFFF)
        -- 0x0003bb6c JAL
        S.R1 = 0x3bb70
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x3bb58] = 6

EsoDoom.AotBlocks[0x3bb70] = function(S)
        -- 0x0003bb70 LW
        S.R15 = S.mem[(S.R3 + (108))] or 0
        -- 0x0003bb74 ADDI
        S.R18 = BitAnd((S.R18 + (8)), 0xFFFFFFFF)
        -- 0x0003bb78 BLT
        do local a = S.R18; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3bb58 else S.pc = 0x3bb7c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bb70] = 3

EsoDoom.AotBlocks[0x3bb7c] = function(S)
        -- 0x0003bb7c LUI
        S.R10 = 0x6a000
        -- 0x0003bb80 ADDI
        S.R10 = BitAnd((S.R10 + (-720)), 0xFFFFFFFF)
        -- 0x0003bb84 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003bb88 JAL
        S.R1 = 0x3bb8c
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x3bb7c] = 4

EsoDoom.AotBlocks[0x3bb8c] = function(S)
        -- 0x0003bb8c LW
        S.R15 = S.mem[(S.R3 + (108))] or 0
        -- 0x0003bb90 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003bb94 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003bb98 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3bbc4 else S.pc = 0x3bb9c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bb8c] = 4

EsoDoom.AotBlocks[0x3bb9c] = function(S)
        -- 0x0003bb9c LW
        S.R15 = S.mem[(S.R3 + (112))] or 0
        -- 0x0003bba0 LW
        S.R11 = S.mem[(S.R3 + (100))] or 0
        -- 0x0003bba4 LW
        S.R10 = S.mem[(S.R3 + (104))] or 0
        -- 0x0003bba8 ADDI
        S.R12 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0003bbac ADD
        S.R11 = BitAnd((S.R18 + S.R11), 0xFFFFFFFF)
        -- 0x0003bbb0 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0003bbb4 JAL
        S.R1 = 0x3bbb8
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x3bb9c] = 7

EsoDoom.AotBlocks[0x3bbb8] = function(S)
        -- 0x0003bbb8 LW
        S.R15 = S.mem[(S.R3 + (108))] or 0
        -- 0x0003bbbc ADDI
        S.R18 = BitAnd((S.R18 + (8)), 0xFFFFFFFF)
        -- 0x0003bbc0 BLT
        do local a = S.R18; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3bb9c else S.pc = 0x3bbc4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bbb8] = 3

EsoDoom.AotBlocks[0x3bbc4] = function(S)
        -- 0x0003bbc4 LW
        S.R18 = S.mem[(S.R3 + (104))] or 0
        -- 0x0003bbc8 LW
        S.R20 = S.mem[(S.R3 + (100))] or 0
        -- 0x0003bbcc LUI
        S.R10 = 0x6a000
        -- 0x0003bbd0 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003bbd4 ADDI
        S.R10 = BitAnd((S.R10 + (-712)), 0xFFFFFFFF)
        -- 0x0003bbd8 JAL
        S.R1 = 0x3bbdc
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x3bbc4] = 6

EsoDoom.AotBlocks[0x3bbdc] = function(S)
        -- 0x0003bbdc ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003bbe0 ADDI
        S.R11 = BitAnd((S.R20 + (-8)), 0xFFFFFFFF)
        -- 0x0003bbe4 ADDI
        S.R10 = BitAnd((S.R18 + (-8)), 0xFFFFFFFF)
        -- 0x0003bbe8 JAL
        S.R1 = 0x3bbec
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x3bbdc] = 4

EsoDoom.AotBlocks[0x3bbec] = function(S)
        -- 0x0003bbec LW
        S.R15 = S.mem[(S.R3 + (112))] or 0
        -- 0x0003bbf0 LW
        S.R18 = S.mem[(S.R3 + (104))] or 0
        -- 0x0003bbf4 LW
        S.R20 = S.mem[(S.R3 + (100))] or 0
        -- 0x0003bbf8 LUI
        S.R10 = 0x6a000
        -- 0x0003bbfc ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003bc00 ADDI
        S.R10 = BitAnd((S.R10 + (-704)), 0xFFFFFFFF)
        -- 0x0003bc04 ADD
        S.R18 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0003bc08 JAL
        S.R1 = 0x3bc0c
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x3bbec] = 8

EsoDoom.AotBlocks[0x3bc0c] = function(S)
        -- 0x0003bc0c ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003bc10 ADDI
        S.R11 = BitAnd((S.R20 + (-8)), 0xFFFFFFFF)
        -- 0x0003bc14 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0003bc18 JAL
        S.R1 = 0x3bc1c
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x3bc0c] = 4

EsoDoom.AotBlocks[0x3bc1c] = function(S)
        -- 0x0003bc1c LW
        S.R15 = S.mem[(S.R3 + (108))] or 0
        -- 0x0003bc20 LW
        S.R20 = S.mem[(S.R3 + (100))] or 0
        -- 0x0003bc24 LW
        S.R18 = S.mem[(S.R3 + (104))] or 0
        -- 0x0003bc28 LUI
        S.R10 = 0x6a000
        -- 0x0003bc2c ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003bc30 ADDI
        S.R10 = BitAnd((S.R10 + (-696)), 0xFFFFFFFF)
        -- 0x0003bc34 ADD
        S.R20 = BitAnd((S.R20 + S.R15), 0xFFFFFFFF)
        -- 0x0003bc38 JAL
        S.R1 = 0x3bc3c
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x3bc1c] = 8

EsoDoom.AotBlocks[0x3bc3c] = function(S)
        -- 0x0003bc3c ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003bc40 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0003bc44 ADDI
        S.R10 = BitAnd((S.R18 + (-8)), 0xFFFFFFFF)
        -- 0x0003bc48 JAL
        S.R1 = 0x3bc4c
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x3bc3c] = 4

EsoDoom.AotBlocks[0x3bc4c] = function(S)
        -- 0x0003bc4c LW
        S.R14 = S.mem[(S.R3 + (112))] or 0
        -- 0x0003bc50 LW
        S.R15 = S.mem[(S.R3 + (108))] or 0
        -- 0x0003bc54 LW
        S.R8 = S.mem[(S.R3 + (104))] or 0
        -- 0x0003bc58 LW
        S.R9 = S.mem[(S.R3 + (100))] or 0
        -- 0x0003bc5c LUI
        S.R10 = 0x6a000
        -- 0x0003bc60 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003bc64 ADDI
        S.R10 = BitAnd((S.R10 + (-688)), 0xFFFFFFFF)
        -- 0x0003bc68 ADD
        S.R8 = BitAnd((S.R8 + S.R14), 0xFFFFFFFF)
        -- 0x0003bc6c ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x0003bc70 JAL
        S.R1 = 0x3bc74
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x3bc4c] = 10

EsoDoom.AotBlocks[0x3bc74] = function(S)
        -- 0x0003bc74 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003bc78 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003bc7c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003bc80 JAL
        S.R1 = 0x3bc84
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x3bc74] = 4

EsoDoom.AotBlocks[0x3bc84] = function(S)
        -- 0x0003bc84 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0003bc88 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0003bc8c LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0003bc90 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003bc94 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003bc98 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003bc9c LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003bca0 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003bca4 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003bca8 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003bcac ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0003bcb0 JAL
        S.pc = 0x442c0
        return
end
EsoDoom.AotBlockInsnCounts[0x3bc84] = 12

EsoDoom.AotBlocks[0x3bcb4] = function(S)
        -- 0x0003bcb4 LUI
        S.R10 = 0x6a000
        -- 0x0003bcb8 ADDI
        S.R10 = BitAnd((S.R10 + (-764)), 0xFFFFFFFF)
        -- 0x0003bcbc JAL
        S.pc = 0x3ba4c
        return
end
EsoDoom.AotBlockInsnCounts[0x3bcb4] = 3

EsoDoom.AotBlocks[0x3bcc0] = function(S)
        -- 0x0003bcc0 BEQ
        if S.R10 == S.R0 then S.pc = 0x3bccc else S.pc = 0x3bcc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bcc0] = 1

EsoDoom.AotBlocks[0x3bcc4] = function(S)
        -- 0x0003bcc4 JAL
        S.R1 = 0x3bcc8
        S.pc = 0x4af28
        return
end
EsoDoom.AotBlockInsnCounts[0x3bcc4] = 1

EsoDoom.AotBlocks[0x3bcc8] = function(S)
        -- 0x0003bcc8 SW
        S.mem[(S.R3 + (96))] = S.R0
        -- 0x0003bccc LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003bcd0 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003bcd4 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003bcd8 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0003bcdc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bcc8] = 6

EsoDoom.AotBlocks[0x3bccc] = function(S)
        -- 0x0003bccc LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003bcd0 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003bcd4 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003bcd8 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0003bcdc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bccc] = 5

EsoDoom.AotBlocks[0x3bce0] = function(S)
        -- 0x0003bce0 LUI
        S.R10 = 0xd000
        -- 0x0003bce4 ADDI
        S.R10 = BitAnd((S.R10 + (512)), 0xFFFFFFFF)
        -- 0x0003bce8 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003bcec ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003bcf0 JAL
        S.R1 = 0x3bcf4
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x3bce0] = 5

EsoDoom.AotBlocks[0x3bcf4] = function(S)
        -- 0x0003bcf4 SW
        S.mem[(S.R3 + (96))] = S.R10
        -- 0x0003bcf8 JAL
        S.pc = 0x3ba38
        return
end
EsoDoom.AotBlockInsnCounts[0x3bcf4] = 2

EsoDoom.AotBlocks[0x3bcfc] = function(S)
        -- 0x0003bcfc JAL
        S.pc = 0x3baf0
        return
end
EsoDoom.AotBlockInsnCounts[0x3bcfc] = 1

EsoDoom.AotBlocks[0x3bd00] = function(S)
        -- 0x0003bd00 JAL
        S.pc = 0x3bb38
        return
end
EsoDoom.AotBlockInsnCounts[0x3bd00] = 1

EsoDoom.AotBlocks[0x3bd04] = function(S)
        -- 0x0003bd04 LW
        S.R15 = S.mem[(S.R3 + (96))] or 0
        -- 0x0003bd08 BEQ
        if S.R15 == S.R0 then S.pc = 0x3bd20 else S.pc = 0x3bd0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bd04] = 2

EsoDoom.AotBlocks[0x3bd0c] = function(S)
        -- 0x0003bd0c LW
        S.R14 = S.mem[(S.R3 + (752))] or 0
        -- 0x0003bd10 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0003bd14 ADD
        S.R11 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003bd18 ADD
        S.R10 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0003bd1c JAL
        S.pc = 0x4bad8
        return
end
EsoDoom.AotBlockInsnCounts[0x3bd0c] = 5

EsoDoom.AotBlocks[0x3bd20] = function(S)
        -- 0x0003bd20 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bd20] = 1

EsoDoom.AotBlocks[0x3bd24] = function(S)
        -- 0x0003bd24 LW
        S.R14 = S.mem[(S.R3 + (112))] or 0
        -- 0x0003bd28 ADDI
        S.R15 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x0003bd2c BEQ
        if S.R14 == S.R15 then S.pc = 0x3be54 else S.pc = 0x3bd30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bd24] = 3

EsoDoom.AotBlocks[0x3bd30] = function(S)
        -- 0x0003bd30 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0003bd34 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0003bd38 LW
        S.R13 = S.mem[(S.R3 + (108))] or 0
        -- 0x0003bd3c SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0003bd40 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x0003bd44 ADDI
        S.R14 = BitAnd((S.R0 + (168)), 0xFFFFFFFF)
        -- 0x0003bd48 SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0003bd4c LW
        S.R11 = S.mem[(S.R3 + (96))] or 0
        -- 0x0003bd50 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0003bd54 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0003bd58 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x0003bd5c SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x0003bd60 ADD
        S.R8 = BitAnd((S.R8 + S.R14), 0xFFFFFFFF)
        -- 0x0003bd64 ADD
        S.R18 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0003bd68 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0003bd6c SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0003bd70 SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x0003bd74 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 1), 0xFFFFFFFF)
        -- 0x0003bd78 SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 1), 0xFFFFFFFF)
        -- 0x0003bd7c BEQ
        if S.R11 == S.R0 then S.pc = 0x3bdd0 else S.pc = 0x3bd80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bd30] = 20

EsoDoom.AotBlocks[0x3bd80] = function(S)
        -- 0x0003bd80 SLLI
        S.R9 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x0003bd84 LW
        S.R10 = S.mem[(S.R3 + (752))] or 0
        -- 0x0003bd88 ADD
        S.R9 = BitAnd((S.R9 + S.R8), 0xFFFFFFFF)
        -- 0x0003bd8c SLLI
        S.R9 = BitAnd((S.R9 * 64), 0xFFFFFFFF)
        -- 0x0003bd90 ADD
        S.R12 = BitAnd((S.R9 + S.R18), 0xFFFFFFFF)
        -- 0x0003bd94 JAL
        S.R1 = 0x3bd98
        S.pc = 0x4bad8
        return
end
EsoDoom.AotBlockInsnCounts[0x3bd80] = 6

EsoDoom.AotBlocks[0x3bd98] = function(S)
        -- 0x0003bd98 LW
        S.R13 = S.mem[(S.R3 + (108))] or 0
        -- 0x0003bd9c LW
        S.R11 = S.mem[(S.R3 + (96))] or 0
        -- 0x0003bda0 ADD
        S.R14 = BitAnd((S.R13 + S.R8), 0xFFFFFFFF)
        -- 0x0003bda4 SLLI
        S.R15 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0003bda8 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0003bdac SLLI
        S.R15 = BitAnd((S.R15 * 64), 0xFFFFFFFF)
        -- 0x0003bdb0 SUB
        S.R15 = BitAnd((S.R15 - S.R18), 0xFFFFFFFF)
        -- 0x0003bdb4 BEQ
        if S.R11 == S.R0 then S.pc = 0x3bdd0 else S.pc = 0x3bdb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bd98] = 8

EsoDoom.AotBlocks[0x3bdb8] = function(S)
        -- 0x0003bdb8 LW
        S.R10 = S.mem[(S.R3 + (752))] or 0
        -- 0x0003bdbc ADD
        S.R12 = BitAnd((S.R9 + S.R18), 0xFFFFFFFF)
        -- 0x0003bdc0 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0003bdc4 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0003bdc8 JAL
        S.R1 = 0x3bdcc
        S.pc = 0x4bad8
        return
end
EsoDoom.AotBlockInsnCounts[0x3bdb8] = 5

EsoDoom.AotBlocks[0x3bdcc] = function(S)
        -- 0x0003bdcc LW
        S.R13 = S.mem[(S.R3 + (108))] or 0
        -- 0x0003bdd0 ADDI
        S.R9 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003bdd4 BGE
        do local a = S.R9; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3be20 else S.pc = 0x3bdd8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bdcc] = 3

EsoDoom.AotBlocks[0x3bdd0] = function(S)
        -- 0x0003bdd0 ADDI
        S.R9 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003bdd4 BGE
        do local a = S.R9; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3be20 else S.pc = 0x3bdd8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bdd0] = 2

EsoDoom.AotBlocks[0x3bdd8] = function(S)
        -- 0x0003bdd8 ADDI
        S.R15 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0003bddc SLLI
        S.R8 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003bde0 ADD
        S.R8 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x0003bde4 SLLI
        S.R8 = BitAnd((S.R8 * 64), 0xFFFFFFFF)
        -- 0x0003bde8 SUB
        S.R8 = BitAnd((S.R8 - S.R18), 0xFFFFFFFF)
        -- 0x0003bdec SLLI
        S.R18 = BitAnd((S.R18 * 2), 0xFFFFFFFF)
        -- 0x0003bdf0 JAL
        S.pc = 0x3be10
        return
end
EsoDoom.AotBlockInsnCounts[0x3bdd8] = 7

EsoDoom.AotBlocks[0x3bdf4] = function(S)
        -- 0x0003bdf4 LW
        S.R10 = S.mem[(S.R3 + (752))] or 0
        -- 0x0003bdf8 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0003bdfc ADD
        S.R10 = BitAnd((S.R10 + S.R8), 0xFFFFFFFF)
        -- 0x0003be00 JAL
        S.R1 = 0x3be04
        S.pc = 0x4bad8
        return
end
EsoDoom.AotBlockInsnCounts[0x3bdf4] = 4

EsoDoom.AotBlocks[0x3be04] = function(S)
        -- 0x0003be04 LW
        S.R15 = S.mem[(S.R3 + (108))] or 0
        -- 0x0003be08 ADDI
        S.R8 = BitAnd((S.R8 + (320)), 0xFFFFFFFF)
        -- 0x0003be0c BGE
        do local a = S.R9; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3be20 else S.pc = 0x3be10 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3be04] = 3

EsoDoom.AotBlocks[0x3be10] = function(S)
        -- 0x0003be10 LW
        S.R15 = S.mem[(S.R3 + (96))] or 0
        -- 0x0003be14 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0003be18 ADD
        S.R11 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0003be1c BNE
        if S.R15 ~= S.R0 then S.pc = 0x3bdf4 else S.pc = 0x3be20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3be10] = 4

EsoDoom.AotBlocks[0x3be20] = function(S)
        -- 0x0003be20 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003be24 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003be28 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003be2c LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003be30 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003be34 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003be38 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003be3c ADDI
        S.R13 = BitAnd((S.R0 + (168)), 0xFFFFFFFF)
        -- 0x0003be40 ADDI
        S.R12 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x0003be44 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003be48 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003be4c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0003be50 JAL
        S.pc = 0x43998
        return
end
EsoDoom.AotBlockInsnCounts[0x3be20] = 13

EsoDoom.AotBlocks[0x3be54] = function(S)
        -- 0x0003be54 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3be54] = 1

EsoDoom.AotBlocks[0x3be58] = function(S)
        -- 0x0003be58 LW
        S.R14 = S.mem[(S.R12 + (8))] or 0
        -- 0x0003be5c LW
        S.R15 = S.mem[(S.R12 + (12))] or 0
        -- 0x0003be60 BNE
        if S.R14 ~= S.R0 then S.pc = 0x3be74 else S.pc = 0x3be64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3be58] = 3

EsoDoom.AotBlocks[0x3be64] = function(S)
        -- 0x0003be64 LW
        S.R14 = S.mem[(S.R12 + (0))] or 0
        -- 0x0003be68 BLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3beb0 else S.pc = 0x3be6c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3be64] = 2

EsoDoom.AotBlocks[0x3be6c] = function(S)
        -- 0x0003be6c SLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = (a < b) and 1 or 0 end
        -- 0x0003be70 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3be6c] = 2

EsoDoom.AotBlocks[0x3be74] = function(S)
        -- 0x0003be74 LW
        S.R13 = S.mem[(S.R12 + (4))] or 0
        -- 0x0003be78 BNE
        if S.R15 ~= S.R0 then S.pc = 0x3be88 else S.pc = 0x3be7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3be74] = 2

EsoDoom.AotBlocks[0x3be7c] = function(S)
        -- 0x0003be7c BLT
        do local a = S.R13; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3beb8 else S.pc = 0x3be80 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3be7c] = 1

EsoDoom.AotBlocks[0x3be80] = function(S)
        -- 0x0003be80 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x0003be84 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3be80] = 2

EsoDoom.AotBlocks[0x3be88] = function(S)
        -- 0x0003be88 LW
        S.R16 = S.mem[(S.R12 + (0))] or 0
        -- 0x0003be8c SUB
        S.R13 = BitAnd((S.R11 - S.R13), 0xFFFFFFFF)
        -- 0x0003be90 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x0003be94 SUB
        S.R11 = BitAnd((S.R10 - S.R16), 0xFFFFFFFF)
        -- 0x0003be98 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R11), 0xFFFFFFFF)
        -- 0x0003be9c XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x0003bea0 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3bec0 else S.pc = 0x3bea4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3be88] = 7

EsoDoom.AotBlocks[0x3bea4] = function(S)
        -- 0x0003bea4 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R11, S.R15), 0xFFFFFFFF)
        -- 0x0003bea8 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x0003beac JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bea4] = 3

EsoDoom.AotBlocks[0x3beb0] = function(S)
        -- 0x0003beb0 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x0003beb4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3beb0] = 2

EsoDoom.AotBlocks[0x3beb8] = function(S)
        -- 0x0003beb8 SLT
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = (a < b) and 1 or 0 end
        -- 0x0003bebc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3beb8] = 2

EsoDoom.AotBlocks[0x3bec0] = function(S)
        -- 0x0003bec0 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0003bec4 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0003bec8 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0003becc SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0003bed0 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x0003bed4 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x0003bed8 JAL
        S.R1 = 0x3bedc
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x3bec0] = 7

EsoDoom.AotBlocks[0x3bedc] = function(S)
        -- 0x0003bedc LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003bee0 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003bee4 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003bee8 LH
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
        -- 0x0003beec JAL
        S.R1 = 0x3bef0
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x3bedc] = 5

EsoDoom.AotBlocks[0x3bef0] = function(S)
        -- 0x0003bef0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003bef4 SLT
        do local a = S.R10; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = (a < b) and 1 or 0 end
        -- 0x0003bef8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003befc SLTIU
        S.R10 = (S.R10 < 0x1) and 1 or 0
        -- 0x0003bf00 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0003bf04 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bef0] = 6

EsoDoom.AotBlocks[0x3bf08] = function(S)
        -- 0x0003bf08 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x0003bf0c LW
        S.R15 = S.mem[(S.R12 + (4))] or 0
        -- 0x0003bf10 LW
        S.R14 = S.mem[(S.R13 + (0))] or 0
        -- 0x0003bf14 LW
        S.R12 = S.mem[(S.R13 + (4))] or 0
        -- 0x0003bf18 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003bf1c LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x0003bf20 SUB
        S.R16 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x0003bf24 SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x0003bf28 BNE
        if S.R13 ~= S.R14 then S.pc = 0x3bf38 else S.pc = 0x3bf2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bf08] = 9

EsoDoom.AotBlocks[0x3bf2c] = function(S)
        -- 0x0003bf2c BLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3bf64 else S.pc = 0x3bf30 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bf2c] = 1

EsoDoom.AotBlocks[0x3bf30] = function(S)
        -- 0x0003bf30 SLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = (a < b) and 1 or 0 end
        -- 0x0003bf34 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bf30] = 2

EsoDoom.AotBlocks[0x3bf38] = function(S)
        -- 0x0003bf38 BNE
        if S.R15 ~= S.R0 then S.pc = 0x3bf48 else S.pc = 0x3bf3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bf38] = 1

EsoDoom.AotBlocks[0x3bf3c] = function(S)
        -- 0x0003bf3c BLT
        do local a = S.R12; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3bf6c else S.pc = 0x3bf40 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bf3c] = 1

EsoDoom.AotBlocks[0x3bf40] = function(S)
        -- 0x0003bf40 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R16, 31), 0xFFFFFFFF)
        -- 0x0003bf44 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bf40] = 2

EsoDoom.AotBlocks[0x3bf48] = function(S)
        -- 0x0003bf48 SUB
        S.R10 = BitAnd((S.R10 - S.R14), 0xFFFFFFFF)
        -- 0x0003bf4c XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R16, S.R15), 0xFFFFFFFF)
        -- 0x0003bf50 SUB
        S.R12 = BitAnd((S.R11 - S.R12), 0xFFFFFFFF)
        -- 0x0003bf54 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R10), 0xFFFFFFFF)
        -- 0x0003bf58 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x0003bf5c BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3bf74 else S.pc = 0x3bf60 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bf48] = 6

EsoDoom.AotBlocks[0x3bf60] = function(S)
        -- 0x0003bf60 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x0003bf64 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x0003bf68 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bf60] = 3

EsoDoom.AotBlocks[0x3bf64] = function(S)
        -- 0x0003bf64 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x0003bf68 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bf64] = 2

EsoDoom.AotBlocks[0x3bf6c] = function(S)
        -- 0x0003bf6c SLT
        do local a = S.R0; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = (a < b) and 1 or 0 end
        -- 0x0003bf70 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bf6c] = 2

EsoDoom.AotBlocks[0x3bf74] = function(S)
        -- 0x0003bf74 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0003bf78 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003bf7c SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0003bf80 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0003bf84 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0003bf88 SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x0003bf8c SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x0003bf90 JAL
        S.R1 = 0x3bf94
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x3bf74] = 8

EsoDoom.AotBlocks[0x3bf94] = function(S)
        -- 0x0003bf94 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003bf98 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003bf9c LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003bfa0 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R16, 16), 0xFFFFFFFF)
        -- 0x0003bfa4 JAL
        S.R1 = 0x3bfa8
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x3bf94] = 5

EsoDoom.AotBlocks[0x3bfa8] = function(S)
        -- 0x0003bfa8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003bfac SLT
        do local a = S.R10; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = (a < b) and 1 or 0 end
        -- 0x0003bfb0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003bfb4 SLTIU
        S.R10 = (S.R10 < 0x1) and 1 or 0
        -- 0x0003bfb8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0003bfbc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bfa8] = 6

EsoDoom.AotBlocks[0x3bfc0] = function(S)
        -- 0x0003bfc0 LW
        S.R15 = S.mem[(S.R3 + (188))] or 0
        -- 0x0003bfc4 LW
        S.R14 = S.mem[(S.R3 + (184))] or 0
        -- 0x0003bfc8 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0003bfcc SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0003bfd0 SUB
        S.R12 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x0003bfd4 SUB
        S.R13 = BitAnd((S.R11 - S.R14), 0xFFFFFFFF)
        -- 0x0003bfd8 BNE
        if S.R10 ~= S.R15 then S.pc = 0x3c01c else S.pc = 0x3bfdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bfc0] = 7

EsoDoom.AotBlocks[0x3bfdc] = function(S)
        -- 0x0003bfdc BEQ
        if S.R13 == S.R0 then S.pc = 0x3c098 else S.pc = 0x3bfe0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bfdc] = 1

EsoDoom.AotBlocks[0x3bfe0] = function(S)
        -- 0x0003bfe0 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3c064 else S.pc = 0x3bfe4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bfe0] = 1

EsoDoom.AotBlocks[0x3bfe4] = function(S)
        -- 0x0003bfe4 ADDI
        S.R11 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0003bfe8 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003bfec JAL
        S.R1 = 0x3bff0
        S.pc = 0x43960
        return
end
EsoDoom.AotBlockInsnCounts[0x3bfe4] = 3

EsoDoom.AotBlocks[0x3bff0] = function(S)
        -- 0x0003bff0 LUI
        S.R15 = 0x6c000
        -- 0x0003bff4 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003bff8 ADDI
        S.R15 = BitAnd((S.R15 + (-1120)), 0xFFFFFFFF)
        -- 0x0003bffc ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003c000 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c004 LUI
        S.R10 = 0x40000000
        -- 0x0003c008 ADDI
        S.R10 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x0003c00c SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x0003c010 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003c014 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003c018 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3bff0] = 11

EsoDoom.AotBlocks[0x3c010] = function(S)
        -- 0x0003c010 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003c014 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003c018 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c010] = 3

EsoDoom.AotBlocks[0x3c01c] = function(S)
        -- 0x0003c01c BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c0a8 else S.pc = 0x3c020 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c01c] = 1

EsoDoom.AotBlocks[0x3c020] = function(S)
        -- 0x0003c020 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0003c024 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3c144 else S.pc = 0x3c028 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c020] = 2

EsoDoom.AotBlocks[0x3c028] = function(S)
        -- 0x0003c028 BGE
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c0dc else S.pc = 0x3c02c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c028] = 1

EsoDoom.AotBlocks[0x3c02c] = function(S)
        -- 0x0003c02c ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003c030 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0003c034 JAL
        S.R1 = 0x3c038
        S.pc = 0x43960
        return
end
EsoDoom.AotBlockInsnCounts[0x3c02c] = 3

EsoDoom.AotBlocks[0x3c038] = function(S)
        -- 0x0003c038 LUI
        S.R15 = 0x6c000
        -- 0x0003c03c SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003c040 ADDI
        S.R15 = BitAnd((S.R15 + (-1120)), 0xFFFFFFFF)
        -- 0x0003c044 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003c048 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c04c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003c050 LUI
        S.R10 = 0x80000000
        -- 0x0003c054 ADDI
        S.R10 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x0003c058 SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x0003c05c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003c060 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c038] = 11

EsoDoom.AotBlocks[0x3c064] = function(S)
        -- 0x0003c064 SUB
        S.R10 = BitAnd((S.R14 - S.R11), 0xFFFFFFFF)
        -- 0x0003c068 BGE
        do local a = S.R10; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c110 else S.pc = 0x3c06c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c064] = 2

EsoDoom.AotBlocks[0x3c06c] = function(S)
        -- 0x0003c06c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003c070 JAL
        S.R1 = 0x3c074
        S.pc = 0x43960
        return
end
EsoDoom.AotBlockInsnCounts[0x3c06c] = 2

EsoDoom.AotBlocks[0x3c074] = function(S)
        -- 0x0003c074 LUI
        S.R15 = 0x6c000
        -- 0x0003c078 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003c07c ADDI
        S.R15 = BitAnd((S.R15 + (-1120)), 0xFFFFFFFF)
        -- 0x0003c080 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003c084 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c088 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003c08c SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x0003c090 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003c094 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c074] = 9

EsoDoom.AotBlocks[0x3c098] = function(S)
        -- 0x0003c098 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003c09c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003c0a0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003c0a4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c098] = 4

EsoDoom.AotBlocks[0x3c0a8] = function(S)
        -- 0x0003c0a8 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3c064 else S.pc = 0x3c0ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c0a8] = 1

EsoDoom.AotBlocks[0x3c0ac] = function(S)
        -- 0x0003c0ac BGE
        do local a = S.R13; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3bfe4 else S.pc = 0x3c0b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c0ac] = 1

EsoDoom.AotBlocks[0x3c0b0] = function(S)
        -- 0x0003c0b0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003c0b4 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0003c0b8 JAL
        S.R1 = 0x3c0bc
        S.pc = 0x43960
        return
end
EsoDoom.AotBlockInsnCounts[0x3c0b0] = 3

EsoDoom.AotBlocks[0x3c0bc] = function(S)
        -- 0x0003c0bc LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003c0c0 LUI
        S.R15 = 0x6c000
        -- 0x0003c0c4 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003c0c8 ADDI
        S.R15 = BitAnd((S.R15 + (-1120)), 0xFFFFFFFF)
        -- 0x0003c0cc ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003c0d0 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c0d4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003c0d8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c0bc] = 8

EsoDoom.AotBlocks[0x3c0dc] = function(S)
        -- 0x0003c0dc ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003c0e0 ADDI
        S.R11 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0003c0e4 JAL
        S.R1 = 0x3c0e8
        S.pc = 0x43960
        return
end
EsoDoom.AotBlockInsnCounts[0x3c0dc] = 3

EsoDoom.AotBlocks[0x3c0e8] = function(S)
        -- 0x0003c0e8 LUI
        S.R15 = 0x6c000
        -- 0x0003c0ec SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003c0f0 ADDI
        S.R15 = BitAnd((S.R15 + (-1120)), 0xFFFFFFFF)
        -- 0x0003c0f4 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003c0f8 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c0fc LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003c100 LUI
        S.R15 = 0x40000000
        -- 0x0003c104 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0003c108 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003c10c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c0e8] = 10

EsoDoom.AotBlocks[0x3c110] = function(S)
        -- 0x0003c110 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003c114 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003c118 JAL
        S.R1 = 0x3c11c
        S.pc = 0x43960
        return
end
EsoDoom.AotBlockInsnCounts[0x3c110] = 3

EsoDoom.AotBlocks[0x3c11c] = function(S)
        -- 0x0003c11c LUI
        S.R15 = 0x6c000
        -- 0x0003c120 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003c124 ADDI
        S.R15 = BitAnd((S.R15 + (-1120)), 0xFFFFFFFF)
        -- 0x0003c128 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003c12c LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c130 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003c134 LUI
        S.R15 = 0xc0000000
        -- 0x0003c138 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0003c13c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003c140 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c11c] = 10

EsoDoom.AotBlocks[0x3c144] = function(S)
        -- 0x0003c144 SUB
        S.R10 = BitAnd((S.R14 - S.R11), 0xFFFFFFFF)
        -- 0x0003c148 BGE
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c174 else S.pc = 0x3c14c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c144] = 2

EsoDoom.AotBlocks[0x3c14c] = function(S)
        -- 0x0003c14c ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003c150 JAL
        S.R1 = 0x3c154
        S.pc = 0x43960
        return
end
EsoDoom.AotBlockInsnCounts[0x3c14c] = 2

EsoDoom.AotBlocks[0x3c154] = function(S)
        -- 0x0003c154 LUI
        S.R15 = 0x6c000
        -- 0x0003c158 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003c15c ADDI
        S.R15 = BitAnd((S.R15 + (-1120)), 0xFFFFFFFF)
        -- 0x0003c160 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003c164 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c168 LUI
        S.R15 = 0x80000000
        -- 0x0003c16c ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0003c170 JAL
        S.pc = 0x3c010
        return
end
EsoDoom.AotBlockInsnCounts[0x3c154] = 8

EsoDoom.AotBlocks[0x3c174] = function(S)
        -- 0x0003c174 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003c178 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003c17c JAL
        S.R1 = 0x3c180
        S.pc = 0x43960
        return
end
EsoDoom.AotBlockInsnCounts[0x3c174] = 3

EsoDoom.AotBlocks[0x3c180] = function(S)
        -- 0x0003c180 LUI
        S.R15 = 0x6c000
        -- 0x0003c184 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003c188 ADDI
        S.R15 = BitAnd((S.R15 + (-1120)), 0xFFFFFFFF)
        -- 0x0003c18c ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003c190 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c194 LUI
        S.R10 = 0xc0000000
        -- 0x0003c198 ADDI
        S.R10 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x0003c19c SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x0003c1a0 JAL
        S.pc = 0x3c010
        return
end
EsoDoom.AotBlockInsnCounts[0x3c180] = 9

EsoDoom.AotBlocks[0x3c1a4] = function(S)
        -- 0x0003c1a4 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0003c1a8 SW
        S.mem[(S.R3 + (188))] = S.R10
        -- 0x0003c1ac SW
        S.mem[(S.R3 + (184))] = S.R11
        -- 0x0003c1b0 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0003c1b4 SUB
        S.R14 = BitAnd((S.R12 - S.R10), 0xFFFFFFFF)
        -- 0x0003c1b8 SUB
        S.R15 = BitAnd((S.R13 - S.R11), 0xFFFFFFFF)
        -- 0x0003c1bc BNE
        if S.R12 ~= S.R10 then S.pc = 0x3c200 else S.pc = 0x3c1c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c1a4] = 7

EsoDoom.AotBlocks[0x3c1c0] = function(S)
        -- 0x0003c1c0 BEQ
        if S.R15 == S.R0 then S.pc = 0x3c27c else S.pc = 0x3c1c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c1c0] = 1

EsoDoom.AotBlocks[0x3c1c4] = function(S)
        -- 0x0003c1c4 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3c248 else S.pc = 0x3c1c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c1c4] = 1

EsoDoom.AotBlocks[0x3c1c8] = function(S)
        -- 0x0003c1c8 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003c1cc ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0003c1d0 JAL
        S.R1 = 0x3c1d4
        S.pc = 0x43960
        return
end
EsoDoom.AotBlockInsnCounts[0x3c1c8] = 3

EsoDoom.AotBlocks[0x3c1d4] = function(S)
        -- 0x0003c1d4 LUI
        S.R15 = 0x6c000
        -- 0x0003c1d8 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003c1dc ADDI
        S.R15 = BitAnd((S.R15 + (-1120)), 0xFFFFFFFF)
        -- 0x0003c1e0 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003c1e4 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c1e8 LUI
        S.R10 = 0x40000000
        -- 0x0003c1ec ADDI
        S.R10 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x0003c1f0 SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x0003c1f4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003c1f8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003c1fc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c1d4] = 11

EsoDoom.AotBlocks[0x3c1f4] = function(S)
        -- 0x0003c1f4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003c1f8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003c1fc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c1f4] = 3

EsoDoom.AotBlocks[0x3c200] = function(S)
        -- 0x0003c200 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c28c else S.pc = 0x3c204 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c200] = 1

EsoDoom.AotBlocks[0x3c204] = function(S)
        -- 0x0003c204 SUB
        S.R12 = BitAnd((S.R10 - S.R12), 0xFFFFFFFF)
        -- 0x0003c208 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3c328 else S.pc = 0x3c20c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c204] = 2

EsoDoom.AotBlocks[0x3c20c] = function(S)
        -- 0x0003c20c BGE
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c2c0 else S.pc = 0x3c210 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c20c] = 1

EsoDoom.AotBlocks[0x3c210] = function(S)
        -- 0x0003c210 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003c214 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003c218 JAL
        S.R1 = 0x3c21c
        S.pc = 0x43960
        return
end
EsoDoom.AotBlockInsnCounts[0x3c210] = 3

EsoDoom.AotBlocks[0x3c21c] = function(S)
        -- 0x0003c21c LUI
        S.R15 = 0x6c000
        -- 0x0003c220 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003c224 ADDI
        S.R15 = BitAnd((S.R15 + (-1120)), 0xFFFFFFFF)
        -- 0x0003c228 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003c22c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c230 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003c234 LUI
        S.R10 = 0x80000000
        -- 0x0003c238 ADDI
        S.R10 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x0003c23c SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x0003c240 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003c244 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c21c] = 11

EsoDoom.AotBlocks[0x3c248] = function(S)
        -- 0x0003c248 SUB
        S.R10 = BitAnd((S.R11 - S.R13), 0xFFFFFFFF)
        -- 0x0003c24c BGE
        do local a = S.R10; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c2f4 else S.pc = 0x3c250 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c248] = 2

EsoDoom.AotBlocks[0x3c250] = function(S)
        -- 0x0003c250 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0003c254 JAL
        S.R1 = 0x3c258
        S.pc = 0x43960
        return
end
EsoDoom.AotBlockInsnCounts[0x3c250] = 2

EsoDoom.AotBlocks[0x3c258] = function(S)
        -- 0x0003c258 LUI
        S.R15 = 0x6c000
        -- 0x0003c25c SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003c260 ADDI
        S.R15 = BitAnd((S.R15 + (-1120)), 0xFFFFFFFF)
        -- 0x0003c264 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003c268 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c26c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003c270 SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x0003c274 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003c278 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c258] = 9

EsoDoom.AotBlocks[0x3c27c] = function(S)
        -- 0x0003c27c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003c280 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003c284 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003c288 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c27c] = 4

EsoDoom.AotBlocks[0x3c28c] = function(S)
        -- 0x0003c28c BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3c248 else S.pc = 0x3c290 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c28c] = 1

EsoDoom.AotBlocks[0x3c290] = function(S)
        -- 0x0003c290 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c1c8 else S.pc = 0x3c294 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c290] = 1

EsoDoom.AotBlocks[0x3c294] = function(S)
        -- 0x0003c294 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003c298 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0003c29c JAL
        S.R1 = 0x3c2a0
        S.pc = 0x43960
        return
end
EsoDoom.AotBlockInsnCounts[0x3c294] = 3

EsoDoom.AotBlocks[0x3c2a0] = function(S)
        -- 0x0003c2a0 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003c2a4 LUI
        S.R15 = 0x6c000
        -- 0x0003c2a8 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003c2ac ADDI
        S.R15 = BitAnd((S.R15 + (-1120)), 0xFFFFFFFF)
        -- 0x0003c2b0 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003c2b4 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c2b8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003c2bc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c2a0] = 8

EsoDoom.AotBlocks[0x3c2c0] = function(S)
        -- 0x0003c2c0 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003c2c4 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003c2c8 JAL
        S.R1 = 0x3c2cc
        S.pc = 0x43960
        return
end
EsoDoom.AotBlockInsnCounts[0x3c2c0] = 3

EsoDoom.AotBlocks[0x3c2cc] = function(S)
        -- 0x0003c2cc LUI
        S.R15 = 0x6c000
        -- 0x0003c2d0 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003c2d4 ADDI
        S.R15 = BitAnd((S.R15 + (-1120)), 0xFFFFFFFF)
        -- 0x0003c2d8 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003c2dc LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c2e0 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003c2e4 LUI
        S.R15 = 0x40000000
        -- 0x0003c2e8 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0003c2ec ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003c2f0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c2cc] = 10

EsoDoom.AotBlocks[0x3c2f4] = function(S)
        -- 0x0003c2f4 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003c2f8 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0003c2fc JAL
        S.R1 = 0x3c300
        S.pc = 0x43960
        return
end
EsoDoom.AotBlockInsnCounts[0x3c2f4] = 3

EsoDoom.AotBlocks[0x3c300] = function(S)
        -- 0x0003c300 LUI
        S.R15 = 0x6c000
        -- 0x0003c304 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003c308 ADDI
        S.R15 = BitAnd((S.R15 + (-1120)), 0xFFFFFFFF)
        -- 0x0003c30c ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003c310 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c314 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003c318 LUI
        S.R15 = 0xc0000000
        -- 0x0003c31c ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0003c320 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003c324 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c300] = 10

EsoDoom.AotBlocks[0x3c328] = function(S)
        -- 0x0003c328 SUB
        S.R10 = BitAnd((S.R11 - S.R13), 0xFFFFFFFF)
        -- 0x0003c32c BGE
        do local a = S.R10; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c358 else S.pc = 0x3c330 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c328] = 2

EsoDoom.AotBlocks[0x3c330] = function(S)
        -- 0x0003c330 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003c334 JAL
        S.R1 = 0x3c338
        S.pc = 0x43960
        return
end
EsoDoom.AotBlockInsnCounts[0x3c330] = 2

EsoDoom.AotBlocks[0x3c338] = function(S)
        -- 0x0003c338 LUI
        S.R15 = 0x6c000
        -- 0x0003c33c SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003c340 ADDI
        S.R15 = BitAnd((S.R15 + (-1120)), 0xFFFFFFFF)
        -- 0x0003c344 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003c348 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c34c LUI
        S.R15 = 0x80000000
        -- 0x0003c350 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0003c354 JAL
        S.pc = 0x3c1f4
        return
end
EsoDoom.AotBlockInsnCounts[0x3c338] = 8

EsoDoom.AotBlocks[0x3c358] = function(S)
        -- 0x0003c358 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003c35c ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003c360 JAL
        S.R1 = 0x3c364
        S.pc = 0x43960
        return
end
EsoDoom.AotBlockInsnCounts[0x3c358] = 3

EsoDoom.AotBlocks[0x3c364] = function(S)
        -- 0x0003c364 LUI
        S.R15 = 0x6c000
        -- 0x0003c368 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003c36c ADDI
        S.R15 = BitAnd((S.R15 + (-1120)), 0xFFFFFFFF)
        -- 0x0003c370 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003c374 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c378 LUI
        S.R10 = 0xc0000000
        -- 0x0003c37c ADDI
        S.R10 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x0003c380 SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x0003c384 JAL
        S.pc = 0x3c1f4
        return
end
EsoDoom.AotBlockInsnCounts[0x3c364] = 9

EsoDoom.AotBlocks[0x3c388] = function(S)
        -- 0x0003c388 LW
        S.R14 = S.mem[(S.R3 + (188))] or 0
        -- 0x0003c38c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0003c390 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0003c394 SUB
        S.R15 = BitAnd((S.R10 - S.R14), 0xFFFFFFFF)
        -- 0x0003c398 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c3a0 else S.pc = 0x3c39c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c388] = 5

EsoDoom.AotBlocks[0x3c39c] = function(S)
        -- 0x0003c39c SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x0003c3a0 LW
        S.R12 = S.mem[(S.R3 + (184))] or 0
        -- 0x0003c3a4 ADDI
        S.R13 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003c3a8 SUB
        S.R11 = BitAnd((S.R11 - S.R12), 0xFFFFFFFF)
        -- 0x0003c3ac BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3c414 else S.pc = 0x3c3b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c39c] = 5

EsoDoom.AotBlocks[0x3c3a0] = function(S)
        -- 0x0003c3a0 LW
        S.R12 = S.mem[(S.R3 + (184))] or 0
        -- 0x0003c3a4 ADDI
        S.R13 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003c3a8 SUB
        S.R11 = BitAnd((S.R11 - S.R12), 0xFFFFFFFF)
        -- 0x0003c3ac BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3c414 else S.pc = 0x3c3b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c3a0] = 4

EsoDoom.AotBlocks[0x3c3b0] = function(S)
        -- 0x0003c3b0 BLT
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3c41c else S.pc = 0x3c3b4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c3b0] = 1

EsoDoom.AotBlocks[0x3c3b4] = function(S)
        -- 0x0003c3b4 BEQ
        if S.R14 == S.R10 then S.pc = 0x3c428 else S.pc = 0x3c3b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c3b4] = 1

EsoDoom.AotBlocks[0x3c3b8] = function(S)
        -- 0x0003c3b8 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0003c3bc ADDI
        S.R11 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0003c3c0 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x0003c3c4 JAL
        S.R1 = 0x3c3c8
        S.pc = 0x1cbf4
        return
end
EsoDoom.AotBlockInsnCounts[0x3c3b8] = 4

EsoDoom.AotBlocks[0x3c3c8] = function(S)
        -- 0x0003c3c8 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003c3cc SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 5), 0xFFFFFFFF)
        -- 0x0003c3d0 LUI
        S.R15 = 0x6c000
        -- 0x0003c3d4 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003c3d8 ADDI
        S.R15 = BitAnd((S.R15 + (-1120)), 0xFFFFFFFF)
        -- 0x0003c3dc ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003c3e0 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c3e4 LUI
        S.R12 = 0x40000000
        -- 0x0003c3e8 LUI
        S.R14 = 0x6e000
        -- 0x0003c3ec ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0003c3f0 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 19), 0xFFFFFFFF)
        -- 0x0003c3f4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003c3f8 ADDI
        S.R14 = BitAnd((S.R14 + (-1116)), 0xFFFFFFFF)
        -- 0x0003c3fc ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003c400 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003c404 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c408 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0003c40c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0003c410 JAL
        S.pc = 0x1cbf4
        return
end
EsoDoom.AotBlockInsnCounts[0x3c3c8] = 19

EsoDoom.AotBlocks[0x3c3d0] = function(S)
        -- 0x0003c3d0 LUI
        S.R15 = 0x6c000
        -- 0x0003c3d4 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003c3d8 ADDI
        S.R15 = BitAnd((S.R15 + (-1120)), 0xFFFFFFFF)
        -- 0x0003c3dc ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003c3e0 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c3e4 LUI
        S.R12 = 0x40000000
        -- 0x0003c3e8 LUI
        S.R14 = 0x6e000
        -- 0x0003c3ec ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0003c3f0 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 19), 0xFFFFFFFF)
        -- 0x0003c3f4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003c3f8 ADDI
        S.R14 = BitAnd((S.R14 + (-1116)), 0xFFFFFFFF)
        -- 0x0003c3fc ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003c400 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003c404 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c408 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0003c40c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0003c410 JAL
        S.pc = 0x1cbf4
        return
end
EsoDoom.AotBlockInsnCounts[0x3c3d0] = 17

EsoDoom.AotBlocks[0x3c400] = function(S)
        -- 0x0003c400 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003c404 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c408 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0003c40c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0003c410 JAL
        S.pc = 0x1cbf4
        return
end
EsoDoom.AotBlockInsnCounts[0x3c400] = 5

EsoDoom.AotBlocks[0x3c414] = function(S)
        -- 0x0003c414 SUB
        S.R11 = BitAnd((S.R0 - S.R11), 0xFFFFFFFF)
        -- 0x0003c418 BGE
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c3b4 else S.pc = 0x3c41c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c414] = 2

EsoDoom.AotBlocks[0x3c41c] = function(S)
        -- 0x0003c41c ADDI
        S.R13 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0003c420 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003c424 JAL
        S.pc = 0x3c3b8
        return
end
EsoDoom.AotBlockInsnCounts[0x3c41c] = 3

EsoDoom.AotBlocks[0x3c428] = function(S)
        -- 0x0003c428 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003c42c JAL
        S.pc = 0x3c3d0
        return
end
EsoDoom.AotBlockInsnCounts[0x3c428] = 2

EsoDoom.AotBlocks[0x3c430] = function(S)
        -- 0x0003c430 LW
        S.R15 = S.mem[(S.R3 + (360))] or 0
        -- 0x0003c434 LUI
        S.R14 = 0x40000000
        -- 0x0003c438 LW
        S.R12 = S.mem[(S.R3 + (176))] or 0
        -- 0x0003c43c SUB
        S.R15 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x0003c440 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003c444 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 19), 0xFFFFFFFF)
        -- 0x0003c448 LUI
        S.R13 = 0x6e000
        -- 0x0003c44c SUB
        S.R14 = BitAnd((S.R14 - S.R12), 0xFFFFFFFF)
        -- 0x0003c450 ADDI
        S.R13 = BitAnd((S.R13 + (-1116)), 0xFFFFFFFF)
        -- 0x0003c454 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003c458 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0003c45c ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0003c460 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c464 LW
        S.R10 = S.mem[(S.R3 + (200))] or 0
        -- 0x0003c468 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 19), 0xFFFFFFFF)
        -- 0x0003c46c SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0003c470 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0003c474 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0003c478 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0003c47c SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0003c480 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x0003c484 LW
        S.R9 = S.mem[(S.R13 + (0))] or 0
        -- 0x0003c488 JAL
        S.R1 = 0x3c48c
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x3c430] = 23

EsoDoom.AotBlocks[0x3c48c] = function(S)
        -- 0x0003c48c LW
        S.R15 = S.mem[(S.R3 + (160))] or 0
        -- 0x0003c490 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003c494 LW
        S.R10 = S.mem[(S.R3 + (336))] or 0
        -- 0x0003c498 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003c49c SLL
        S.R8 = BitAnd((S.R8 * 2^(S.R15 % 0x20)), 0xFFFFFFFF)
        -- 0x0003c4a0 JAL
        S.R1 = 0x3c4a4
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x3c48c] = 6

EsoDoom.AotBlocks[0x3c4a4] = function(S)
        -- 0x0003c4a4 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x0003c4a8 BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3c4c4 else S.pc = 0x3c4ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c4a4] = 2

EsoDoom.AotBlocks[0x3c4ac] = function(S)
        -- 0x0003c4ac LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003c4b0 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003c4b4 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003c4b8 LUI
        S.R10 = 0x400000
        -- 0x0003c4bc ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003c4c0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c4ac] = 6

EsoDoom.AotBlocks[0x3c4c4] = function(S)
        -- 0x0003c4c4 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003c4c8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003c4cc JAL
        S.R1 = 0x3c4d0
        S.pc = 0x1cbf4
        return
end
EsoDoom.AotBlockInsnCounts[0x3c4c4] = 3

EsoDoom.AotBlocks[0x3c4d0] = function(S)
        -- 0x0003c4d0 ADDI
        S.R15 = BitAnd((S.R0 + (256)), 0xFFFFFFFF)
        -- 0x0003c4d4 BGE
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c4dc else S.pc = 0x3c4d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c4d0] = 2

EsoDoom.AotBlocks[0x3c4d8] = function(S)
        -- 0x0003c4d8 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003c4dc LUI
        S.R15 = 0x400000
        -- 0x0003c4e0 BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3c4ac else S.pc = 0x3c4e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c4d8] = 3

EsoDoom.AotBlocks[0x3c4dc] = function(S)
        -- 0x0003c4dc LUI
        S.R15 = 0x400000
        -- 0x0003c4e0 BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3c4ac else S.pc = 0x3c4e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c4dc] = 2

EsoDoom.AotBlocks[0x3c4e4] = function(S)
        -- 0x0003c4e4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003c4e8 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003c4ec LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003c4f0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003c4f4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c4e4] = 5

EsoDoom.AotBlocks[0x3c4f8] = function(S)
        -- 0x0003c4f8 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x0003c4fc SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x0003c500 LUI
        S.R18 = 0x78000
        -- 0x0003c504 ADDI
        S.R18 = BitAnd((S.R18 + (-1116)), 0xFFFFFFFF)
        -- 0x0003c508 LUI
        S.R15 = 0x3000
        -- 0x0003c50c ADD
        S.R15 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0003c510 SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x0003c514 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c518 LW
        S.R10 = S.mem[(S.R3 + (208))] or 0
        -- 0x0003c51c SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x0003c520 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x0003c524 SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x0003c528 SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x0003c52c SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x0003c530 SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x0003c534 SW
        S.mem[(S.R2 + (40))] = S.R24
        -- 0x0003c538 SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x0003c53c SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x0003c540 SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x0003c544 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x0003c548 JAL
        S.R1 = 0x3c54c
        S.pc = 0x1cbf4
        return
end
EsoDoom.AotBlockInsnCounts[0x3c4f8] = 21

EsoDoom.AotBlocks[0x3c54c] = function(S)
        -- 0x0003c54c LUI
        S.R15 = 0x4a2000
        -- 0x0003c550 ADDI
        S.R19 = BitAnd((S.R15 + (1864)), 0xFFFFFFFF)
        -- 0x0003c554 LUI
        S.R25 = 0x4000
        -- 0x0003c558 LUI
        S.R23 = 0x10000
        -- 0x0003c55c ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003c560 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0003c564 ADD
        S.R25 = BitAnd((S.R18 + S.R25), 0xFFFFFFFF)
        -- 0x0003c568 ADDI
        S.R9 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0003c56c ADDI
        S.R8 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0003c570 ADDI
        S.R23 = BitAnd((S.R23 + (-1)), 0xFFFFFFFF)
        -- 0x0003c574 LUI
        S.R26 = 0x20000
        -- 0x0003c578 LUI
        S.R27 = 0xfffe0000
        -- 0x0003c57c ADDI
        S.R24 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003c580 JAL
        S.pc = 0x3c5a0
        return
end
EsoDoom.AotBlockInsnCounts[0x3c54c] = 14

EsoDoom.AotBlocks[0x3c584] = function(S)
        -- 0x0003c584 BGE
        do local a = S.R10; local b = S.R27
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c6d8 else S.pc = 0x3c588 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c584] = 1

EsoDoom.AotBlocks[0x3c588] = function(S)
        -- 0x0003c588 LW
        S.R15 = S.mem[(S.R3 + (116))] or 0
        -- 0x0003c58c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003c590 SW
        S.mem[(S.R19 + (0))] = S.R15
        -- 0x0003c594 ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x0003c598 ADDI
        S.R19 = BitAnd((S.R19 + (4)), 0xFFFFFFFF)
        -- 0x0003c59c BEQ
        if S.R9 == S.R25 then S.pc = 0x3c5bc else S.pc = 0x3c5a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c588] = 6

EsoDoom.AotBlocks[0x3c590] = function(S)
        -- 0x0003c590 SW
        S.mem[(S.R19 + (0))] = S.R15
        -- 0x0003c594 ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x0003c598 ADDI
        S.R19 = BitAnd((S.R19 + (4)), 0xFFFFFFFF)
        -- 0x0003c59c BEQ
        if S.R9 == S.R25 then S.pc = 0x3c5bc else S.pc = 0x3c5a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c590] = 4

EsoDoom.AotBlocks[0x3c5a0] = function(S)
        -- 0x0003c5a0 LW
        S.R10 = S.mem[(S.R9 + (0))] or 0
        -- 0x0003c5a4 BGE
        do local a = S.R26; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c584 else S.pc = 0x3c5a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c5a0] = 2

EsoDoom.AotBlocks[0x3c5a8] = function(S)
        -- 0x0003c5a8 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003c5ac SW
        S.mem[(S.R19 + (0))] = S.R15
        -- 0x0003c5b0 ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x0003c5b4 ADDI
        S.R19 = BitAnd((S.R19 + (4)), 0xFFFFFFFF)
        -- 0x0003c5b8 BNE
        if S.R9 ~= S.R25 then S.pc = 0x3c5a0 else S.pc = 0x3c5bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c5a8] = 5

EsoDoom.AotBlocks[0x3c5bc] = function(S)
        -- 0x0003c5bc LW
        S.R6 = S.mem[(S.R3 + (116))] or 0
        -- 0x0003c5c0 BLT
        do local a = S.R6; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3c710 else S.pc = 0x3c5c4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c5bc] = 2

EsoDoom.AotBlocks[0x3c5c4] = function(S)
        -- 0x0003c5c4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003c5c8 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c5cc BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c71c else S.pc = 0x3c5d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c5c4] = 3

EsoDoom.AotBlocks[0x3c5d0] = function(S)
        -- 0x0003c5d0 ADDI
        S.R10 = BitAnd((S.R6 + (1)), 0xFFFFFFFF)
        -- 0x0003c5d4 BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3c708 else S.pc = 0x3c5d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c5d0] = 2

EsoDoom.AotBlocks[0x3c5d8] = function(S)
        -- 0x0003c5d8 LUI
        S.R9 = 0x4a2000
        -- 0x0003c5dc ADDI
        S.R9 = BitAnd((S.R9 + (580)), 0xFFFFFFFF)
        -- 0x0003c5e0 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003c5e4 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003c5e8 LUI
        S.R17 = 0x4a2000
        -- 0x0003c5ec LUI
        S.R16 = 0xc0000000
        -- 0x0003c5f0 ADDI
        S.R15 = BitAnd((S.R17 + (1868)), 0xFFFFFFFF)
        -- 0x0003c5f4 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003c5f8 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c5fc ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003c600 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0003c604 BLT
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3c5f8 else S.pc = 0x3c608 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c5d8] = 12

EsoDoom.AotBlocks[0x3c5f0] = function(S)
        -- 0x0003c5f0 ADDI
        S.R15 = BitAnd((S.R17 + (1868)), 0xFFFFFFFF)
        -- 0x0003c5f4 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003c5f8 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c5fc ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003c600 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0003c604 BLT
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3c5f8 else S.pc = 0x3c608 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c5f0] = 6

EsoDoom.AotBlocks[0x3c5f8] = function(S)
        -- 0x0003c5f8 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c5fc ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003c600 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0003c604 BLT
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3c5f8 else S.pc = 0x3c608 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c5f8] = 4

EsoDoom.AotBlocks[0x3c608] = function(S)
        -- 0x0003c608 SLLI
        S.R14 = BitAnd((S.R14 * 524288), 0xFFFFFFFF)
        -- 0x0003c60c ADD
        S.R14 = BitAnd((S.R14 + S.R16), 0xFFFFFFFF)
        -- 0x0003c610 SW
        S.mem[(S.R11 + (0))] = S.R14
        -- 0x0003c614 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0003c618 ADDI
        S.R11 = BitAnd((S.R11 + (4)), 0xFFFFFFFF)
        -- 0x0003c61c BLT
        do local a = S.R12; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3c5f0 else S.pc = 0x3c620 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c608] = 6

EsoDoom.AotBlocks[0x3c620] = function(S)
        -- 0x0003c620 BLT
        do local a = S.R6; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3c640 else S.pc = 0x3c624 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c620] = 1

EsoDoom.AotBlocks[0x3c624] = function(S)
        -- 0x0003c624 SLLI
        S.R15 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003c628 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x0003c62c LUI
        S.R14 = 0xc0000000
        -- 0x0003c630 SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x0003c634 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0003c638 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003c63c BGE
        do local a = S.R6; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c630 else S.pc = 0x3c640 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c624] = 7

EsoDoom.AotBlocks[0x3c630] = function(S)
        -- 0x0003c630 SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x0003c634 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0003c638 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003c63c BGE
        do local a = S.R6; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c630 else S.pc = 0x3c640 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c630] = 4

EsoDoom.AotBlocks[0x3c640] = function(S)
        -- 0x0003c640 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003c644 LUI
        S.R15 = 0x4000
        -- 0x0003c648 ADDI
        S.R19 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003c64c ADD
        S.R22 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003c650 JAL
        S.pc = 0x3c670
        return
end
EsoDoom.AotBlockInsnCounts[0x3c640] = 5

EsoDoom.AotBlocks[0x3c654] = function(S)
        -- 0x0003c654 LW
        S.R14 = S.mem[(S.R3 + (116))] or 0
        -- 0x0003c658 ADDI
        S.R13 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0003c65c BNE
        if S.R15 ~= S.R13 then S.pc = 0x3c664 else S.pc = 0x3c660 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c654] = 3

EsoDoom.AotBlocks[0x3c660] = function(S)
        -- 0x0003c660 SW
        S.mem[(S.R8 + (0))] = S.R14
        -- 0x0003c664 ADDI
        S.R8 = BitAnd((S.R8 + (4)), 0xFFFFFFFF)
        -- 0x0003c668 ADDI
        S.R18 = BitAnd((S.R18 + (4)), 0xFFFFFFFF)
        -- 0x0003c66c BEQ
        if S.R8 == S.R22 then S.pc = 0x3c694 else S.pc = 0x3c670 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c660] = 4

EsoDoom.AotBlocks[0x3c664] = function(S)
        -- 0x0003c664 ADDI
        S.R8 = BitAnd((S.R8 + (4)), 0xFFFFFFFF)
        -- 0x0003c668 ADDI
        S.R18 = BitAnd((S.R18 + (4)), 0xFFFFFFFF)
        -- 0x0003c66c BEQ
        if S.R8 == S.R22 then S.pc = 0x3c694 else S.pc = 0x3c670 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c664] = 3

EsoDoom.AotBlocks[0x3c670] = function(S)
        -- 0x0003c670 LW
        S.R10 = S.mem[(S.R18 + (0))] or 0
        -- 0x0003c674 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0003c678 JAL
        S.R1 = 0x3c67c
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x3c670] = 3

EsoDoom.AotBlocks[0x3c67c] = function(S)
        -- 0x0003c67c LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x0003c680 BNE
        if S.R15 ~= S.R19 then S.pc = 0x3c654 else S.pc = 0x3c684 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c67c] = 2

EsoDoom.AotBlocks[0x3c684] = function(S)
        -- 0x0003c684 SW
        S.mem[(S.R8 + (0))] = S.R0
        -- 0x0003c688 ADDI
        S.R8 = BitAnd((S.R8 + (4)), 0xFFFFFFFF)
        -- 0x0003c68c ADDI
        S.R18 = BitAnd((S.R18 + (4)), 0xFFFFFFFF)
        -- 0x0003c690 BNE
        if S.R8 ~= S.R22 then S.pc = 0x3c670 else S.pc = 0x3c694 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c684] = 4

EsoDoom.AotBlocks[0x3c694] = function(S)
        -- 0x0003c694 LW
        S.R14 = S.mem[(S.R9 + (0))] or 0
        -- 0x0003c698 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0003c69c LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x0003c6a0 SW
        S.mem[(S.R3 + (156))] = S.R14
        -- 0x0003c6a4 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x0003c6a8 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x0003c6ac LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x0003c6b0 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x0003c6b4 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x0003c6b8 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x0003c6bc LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003c6c0 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x0003c6c4 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x0003c6c8 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x0003c6cc LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003c6d0 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0003c6d4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c694] = 17

EsoDoom.AotBlocks[0x3c6c4] = function(S)
        -- 0x0003c6c4 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x0003c6c8 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x0003c6cc LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003c6d0 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0003c6d4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c6c4] = 5

EsoDoom.AotBlocks[0x3c6d8] = function(S)
        -- 0x0003c6d8 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0003c6dc JAL
        S.R1 = 0x3c6e0
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x3c6d8] = 2

EsoDoom.AotBlocks[0x3c6e0] = function(S)
        -- 0x0003c6e0 LW
        S.R14 = S.mem[(S.R3 + (208))] or 0
        -- 0x0003c6e4 SUB
        S.R14 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x0003c6e8 ADD
        S.R14 = BitAnd((S.R14 + S.R23), 0xFFFFFFFF)
        -- 0x0003c6ec SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x0003c6f0 BLT
        do local a = S.R14; local b = S.R24
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3c5a8 else S.pc = 0x3c6f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c6e0] = 5

EsoDoom.AotBlocks[0x3c6f4] = function(S)
        -- 0x0003c6f4 LW
        S.R15 = S.mem[(S.R3 + (116))] or 0
        -- 0x0003c6f8 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003c6fc BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c590 else S.pc = 0x3c700 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c6f4] = 3

EsoDoom.AotBlocks[0x3c700] = function(S)
        -- 0x0003c700 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0003c704 JAL
        S.pc = 0x3c590
        return
end
EsoDoom.AotBlockInsnCounts[0x3c700] = 2

EsoDoom.AotBlocks[0x3c708] = function(S)
        -- 0x0003c708 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003c70c JAL
        S.pc = 0x3c5d8
        return
end
EsoDoom.AotBlockInsnCounts[0x3c708] = 2

EsoDoom.AotBlocks[0x3c710] = function(S)
        -- 0x0003c710 LUI
        S.R9 = 0x4a2000
        -- 0x0003c714 ADDI
        S.R9 = BitAnd((S.R9 + (580)), 0xFFFFFFFF)
        -- 0x0003c718 JAL
        S.pc = 0x3c640
        return
end
EsoDoom.AotBlockInsnCounts[0x3c710] = 3

EsoDoom.AotBlocks[0x3c71c] = function(S)
        -- 0x0003c71c LUI
        S.R9 = 0x4a2000
        -- 0x0003c720 ADDI
        S.R9 = BitAnd((S.R9 + (580)), 0xFFFFFFFF)
        -- 0x0003c724 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003c728 JAL
        S.pc = 0x3c624
        return
end
EsoDoom.AotBlockInsnCounts[0x3c71c] = 4

EsoDoom.AotBlocks[0x3c72c] = function(S)
        -- 0x0003c72c ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003c730 SW
        S.mem[(S.R3 + (124))] = S.R10
        -- 0x0003c734 SW
        S.mem[(S.R3 + (120))] = S.R11
        -- 0x0003c738 SW
        S.mem[(S.R3 + (128))] = S.R14
        -- 0x0003c73c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c72c] = 5

EsoDoom.AotBlocks[0x3c740] = function(S)
        -- 0x0003c740 LW
        S.R10 = S.mem[(S.R3 + (124))] or 0
        -- 0x0003c744 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0003c748 SW
        S.mem[(S.R3 + (128))] = S.R0
        -- 0x0003c74c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0003c750 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0003c754 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0003c758 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0003c75c SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0003c760 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x0003c764 SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x0003c768 ADDI
        S.R15 = BitAnd((S.R0 + (11)), 0xFFFFFFFF)
        -- 0x0003c76c BEQ
        if S.R10 == S.R15 then S.pc = 0x3cad4 else S.pc = 0x3c770 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c740] = 12

EsoDoom.AotBlocks[0x3c770] = function(S)
        -- 0x0003c770 ADDI
        S.R15 = BitAnd((S.R0 + (168)), 0xFFFFFFFF)
        -- 0x0003c774 MUL
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0003c778 LUI
        S.R11 = 0x66666000
        -- 0x0003c77c ADDI
        S.R11 = BitAnd((S.R11 + (1639)), 0xFFFFFFFF)
        -- 0x0003c780 SLLI
        S.R10 = BitAnd((S.R10 * 32), 0xFFFFFFFF)
        -- 0x0003c784 MULH
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R11 = math.floor(p / 0x100000000) end
        -- 0x0003c788 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x0003c78c SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 2), 0xFFFFFFFF)
        -- 0x0003c790 SUB
        S.R11 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x0003c794 ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0xfffffff8)
        -- 0x0003c798 SRAI
        S.R29 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 1), 0xFFFFFFFF)
        -- 0x0003c79c SLLI
        S.R28 = BitAnd((S.R11 * 32768), 0xFFFFFFFF)
        -- 0x0003c7a0 LW
        S.R13 = S.mem[(S.R3 + (120))] or 0
        -- 0x0003c7a4 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x0003c7a8 SRA
        S.R30 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, S.R13 % 0x20), 0xFFFFFFFF)
        -- 0x0003c7ac ADD
        S.R15 = BitAnd((S.R15 + S.R30), 0xFFFFFFFF)
        -- 0x0003c7b0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x0003c7b4 SW
        S.mem[(S.R3 + (108))] = S.R11
        -- 0x0003c7b8 SW
        S.mem[(S.R3 + (112))] = S.R10
        -- 0x0003c7bc SLLI
        S.R6 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0003c7c0 BEQ
        if S.R13 == S.R0 then S.pc = 0x3cab0 else S.pc = 0x3c7c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c770] = 21

EsoDoom.AotBlocks[0x3c7a0] = function(S)
        -- 0x0003c7a0 LW
        S.R13 = S.mem[(S.R3 + (120))] or 0
        -- 0x0003c7a4 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x0003c7a8 SRA
        S.R30 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, S.R13 % 0x20), 0xFFFFFFFF)
        -- 0x0003c7ac ADD
        S.R15 = BitAnd((S.R15 + S.R30), 0xFFFFFFFF)
        -- 0x0003c7b0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x0003c7b4 SW
        S.mem[(S.R3 + (108))] = S.R11
        -- 0x0003c7b8 SW
        S.mem[(S.R3 + (112))] = S.R10
        -- 0x0003c7bc SLLI
        S.R6 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0003c7c0 BEQ
        if S.R13 == S.R0 then S.pc = 0x3cab0 else S.pc = 0x3c7c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c7a0] = 9

EsoDoom.AotBlocks[0x3c7c4] = function(S)
        -- 0x0003c7c4 LUI
        S.R12 = 0x3b000
        -- 0x0003c7c8 LUI
        S.R17 = 0x3b000
        -- 0x0003c7cc LUI
        S.R16 = 0x3b000
        -- 0x0003c7d0 LUI
        S.R14 = 0x3c000
        -- 0x0003c7d4 ADDI
        S.R12 = BitAnd((S.R12 + (856)), 0xFFFFFFFF)
        -- 0x0003c7d8 ADDI
        S.R17 = BitAnd((S.R17 + (1232)), 0xFFFFFFFF)
        -- 0x0003c7dc ADDI
        S.R16 = BitAnd((S.R16 + (1656)), 0xFFFFFFFF)
        -- 0x0003c7e0 ADDI
        S.R14 = BitAnd((S.R14 + (-1928)), 0xFFFFFFFF)
        -- 0x0003c7e4 SW
        S.mem[(S.R3 + (160))] = S.R13
        -- 0x0003c7e8 SW
        S.mem[(S.R3 + (212))] = S.R29
        -- 0x0003c7ec SW
        S.mem[(S.R3 + (216))] = S.R15
        -- 0x0003c7f0 SW
        S.mem[(S.R3 + (208))] = S.R6
        -- 0x0003c7f4 SW
        S.mem[(S.R3 + (204))] = S.R28
        -- 0x0003c7f8 SW
        S.mem[(S.R3 + (200))] = S.R6
        -- 0x0003c7fc SW
        S.mem[(S.R3 + (116))] = S.R30
        -- 0x0003c800 SW
        S.mem[(S.R3 + (136))] = S.R16
        -- 0x0003c804 SW
        S.mem[(S.R3 + (132))] = S.R14
        -- 0x0003c808 SW
        S.mem[(S.R3 + (144))] = S.R12
        -- 0x0003c80c SW
        S.mem[(S.R3 + (148))] = S.R12
        -- 0x0003c810 SW
        S.mem[(S.R3 + (140))] = S.R17
        -- 0x0003c814 JAL
        S.R1 = 0x3c818
        S.pc = 0x3b96c
        return
end
EsoDoom.AotBlockInsnCounts[0x3c7c4] = 21

EsoDoom.AotBlocks[0x3c7e4] = function(S)
        -- 0x0003c7e4 SW
        S.mem[(S.R3 + (160))] = S.R13
        -- 0x0003c7e8 SW
        S.mem[(S.R3 + (212))] = S.R29
        -- 0x0003c7ec SW
        S.mem[(S.R3 + (216))] = S.R15
        -- 0x0003c7f0 SW
        S.mem[(S.R3 + (208))] = S.R6
        -- 0x0003c7f4 SW
        S.mem[(S.R3 + (204))] = S.R28
        -- 0x0003c7f8 SW
        S.mem[(S.R3 + (200))] = S.R6
        -- 0x0003c7fc SW
        S.mem[(S.R3 + (116))] = S.R30
        -- 0x0003c800 SW
        S.mem[(S.R3 + (136))] = S.R16
        -- 0x0003c804 SW
        S.mem[(S.R3 + (132))] = S.R14
        -- 0x0003c808 SW
        S.mem[(S.R3 + (144))] = S.R12
        -- 0x0003c80c SW
        S.mem[(S.R3 + (148))] = S.R12
        -- 0x0003c810 SW
        S.mem[(S.R3 + (140))] = S.R17
        -- 0x0003c814 JAL
        S.R1 = 0x3c818
        S.pc = 0x3b96c
        return
end
EsoDoom.AotBlockInsnCounts[0x3c7e4] = 13

EsoDoom.AotBlocks[0x3c818] = function(S)
        -- 0x0003c818 JAL
        S.R1 = 0x3c81c
        S.pc = 0x3c4f8
        return
end
EsoDoom.AotBlockInsnCounts[0x3c818] = 1

EsoDoom.AotBlocks[0x3c81c] = function(S)
        -- 0x0003c81c LW
        S.R11 = S.mem[(S.R3 + (116))] or 0
        -- 0x0003c820 LUI
        S.R14 = 0x1400000
        -- 0x0003c824 LUI
        S.R12 = 0x66666000
        -- 0x0003c828 DIV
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
        -- 0x0003c82c SLLI
        S.R15 = BitAnd((S.R11 * 65536), 0xFFFFFFFF)
        -- 0x0003c830 ADDI
        S.R12 = BitAnd((S.R12 + (1639)), 0xFFFFFFFF)
        -- 0x0003c834 SRAI
        S.R16 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x0003c838 LW
        S.R13 = S.mem[(S.R3 + (108))] or 0
        -- 0x0003c83c MULH
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x0003c840 SW
        S.mem[(S.R3 + (444))] = S.R14
        -- 0x0003c844 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 7), 0xFFFFFFFF)
        -- 0x0003c848 SUB
        S.R15 = BitAnd((S.R15 - S.R16), 0xFFFFFFFF)
        -- 0x0003c84c SW
        S.mem[(S.R3 + (448))] = S.R15
        -- 0x0003c850 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3caf0 else S.pc = 0x3c854 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c81c] = 14

EsoDoom.AotBlocks[0x3c854] = function(S)
        -- 0x0003c854 LUI
        S.R12 = 0x4c9000
        -- 0x0003c858 ADDI
        S.R15 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x0003c85c ADDI
        S.R14 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0003c860 ADDI
        S.R17 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0003c864 ADDI
        S.R12 = BitAnd((S.R12 + (1708)), 0xFFFFFFFF)
        -- 0x0003c868 BGEU
        if S.R14 >= S.R15 then S.pc = 0x3caf8 else S.pc = 0x3c86c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c854] = 6

EsoDoom.AotBlocks[0x3c86c] = function(S)
        -- 0x0003c86c SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R12, 1), 0xFFFFFFFF)
        -- 0x0003c870 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x0003c874 BEQ
        if S.R14 == S.R0 then S.pc = 0x3cae8 else S.pc = 0x3c878 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c86c] = 3

EsoDoom.AotBlocks[0x3c878] = function(S)
        -- 0x0003c878 SH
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
        -- 0x0003c87c ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003c880 SUB
        S.R14 = BitAnd((S.R11 - S.R14), 0xFFFFFFFF)
        -- 0x0003c884 SLLI
        S.R10 = BitAnd((S.R17 * 65536), 0xFFFFFFFF)
        -- 0x0003c888 SRLI
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R14, 1), 0xFFFFFFFF)
        -- 0x0003c88c ANDI
        S.R15 = EsoDoom.BitAnd(S.R12, 0x2)
        -- 0x0003c890 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x0003c894 SLLI
        S.R16 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x0003c898 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0003c89c SLLI
        S.R6 = BitAnd((S.R17 * 65536), 0xFFFFFFFF)
        -- 0x0003c8a0 ADD
        S.R16 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x0003c8a4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R6), 0xFFFFFFFF)
        -- 0x0003c8a8 SW
        S.mem[(S.R15 + (0))] = S.R10
        -- 0x0003c8ac ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003c8b0 BNE
        if S.R16 ~= S.R15 then S.pc = 0x3c8a8 else S.pc = 0x3c8b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c878] = 15

EsoDoom.AotBlocks[0x3c880] = function(S)
        -- 0x0003c880 SUB
        S.R14 = BitAnd((S.R11 - S.R14), 0xFFFFFFFF)
        -- 0x0003c884 SLLI
        S.R10 = BitAnd((S.R17 * 65536), 0xFFFFFFFF)
        -- 0x0003c888 SRLI
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R14, 1), 0xFFFFFFFF)
        -- 0x0003c88c ANDI
        S.R15 = EsoDoom.BitAnd(S.R12, 0x2)
        -- 0x0003c890 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x0003c894 SLLI
        S.R16 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x0003c898 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0003c89c SLLI
        S.R6 = BitAnd((S.R17 * 65536), 0xFFFFFFFF)
        -- 0x0003c8a0 ADD
        S.R16 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x0003c8a4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R6), 0xFFFFFFFF)
        -- 0x0003c8a8 SW
        S.mem[(S.R15 + (0))] = S.R10
        -- 0x0003c8ac ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003c8b0 BNE
        if S.R16 ~= S.R15 then S.pc = 0x3c8a8 else S.pc = 0x3c8b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c880] = 13

EsoDoom.AotBlocks[0x3c8a8] = function(S)
        -- 0x0003c8a8 SW
        S.mem[(S.R15 + (0))] = S.R10
        -- 0x0003c8ac ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003c8b0 BNE
        if S.R16 ~= S.R15 then S.pc = 0x3c8a8 else S.pc = 0x3c8b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c8a8] = 3

EsoDoom.AotBlocks[0x3c8b4] = function(S)
        -- 0x0003c8b4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x0003c8b8 BEQ
        if S.R15 == S.R0 then S.pc = 0x3c934 else S.pc = 0x3c8bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c8b4] = 2

EsoDoom.AotBlocks[0x3c8bc] = function(S)
        -- 0x0003c8bc ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xfffffffe)
        -- 0x0003c8c0 ADD
        S.R15 = BitAnd((S.R15 + S.R28), 0xFFFFFFFF)
        -- 0x0003c8c4 SLLI
        S.R14 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003c8c8 ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x0003c8cc SH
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
        -- 0x0003c8d0 ADDI
        S.R14 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003c8d4 BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c934 else S.pc = 0x3c8d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c8bc] = 7

EsoDoom.AotBlocks[0x3c8d8] = function(S)
        -- 0x0003c8d8 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0003c8dc ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x0003c8e0 SH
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
        -- 0x0003c8e4 ADDI
        S.R14 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x0003c8e8 BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c934 else S.pc = 0x3c8ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c8d8] = 5

EsoDoom.AotBlocks[0x3c8ec] = function(S)
        -- 0x0003c8ec SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0003c8f0 ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x0003c8f4 SH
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
        -- 0x0003c8f8 ADDI
        S.R14 = BitAnd((S.R15 + (3)), 0xFFFFFFFF)
        -- 0x0003c8fc BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c934 else S.pc = 0x3c900 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c8ec] = 5

EsoDoom.AotBlocks[0x3c900] = function(S)
        -- 0x0003c900 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0003c904 ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x0003c908 SH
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
        -- 0x0003c90c ADDI
        S.R14 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003c910 BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c934 else S.pc = 0x3c914 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c900] = 5

EsoDoom.AotBlocks[0x3c914] = function(S)
        -- 0x0003c914 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0003c918 ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x0003c91c SH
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
        -- 0x0003c920 ADDI
        S.R15 = BitAnd((S.R15 + (5)), 0xFFFFFFFF)
        -- 0x0003c924 BGE
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c934 else S.pc = 0x3c928 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c914] = 5

EsoDoom.AotBlocks[0x3c928] = function(S)
        -- 0x0003c928 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003c92c ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0003c930 SH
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
        -- 0x0003c934 BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c9a0 else S.pc = 0x3c938 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c928] = 4

EsoDoom.AotBlocks[0x3c934] = function(S)
        -- 0x0003c934 BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c9a0 else S.pc = 0x3c938 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c934] = 1

EsoDoom.AotBlocks[0x3c938] = function(S)
        -- 0x0003c938 LUI
        S.R21 = 0x4a8000
        -- 0x0003c93c ADDI
        S.R21 = BitAnd((S.R21 + (-1848)), 0xFFFFFFFF)
        -- 0x0003c940 ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003c944 LUI
        S.R19 = 0x8000
        -- 0x0003c948 LW
        S.R14 = S.mem[(S.R3 + (160))] or 0
        -- 0x0003c94c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x0003c950 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0003c954 SLL
        S.R14 = BitAnd((S.R11 * 2^(S.R14 % 0x20)), 0xFFFFFFFF)
        -- 0x0003c958 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x0003c95c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x0003c960 SUB
        S.R11 = BitAnd((S.R20 - S.R11), 0xFFFFFFFF)
        -- 0x0003c964 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0003c968 SLLI
        S.R11 = BitAnd((S.R11 * 65536), 0xFFFFFFFF)
        -- 0x0003c96c SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 1), 0xFFFFFFFF)
        -- 0x0003c970 ADD
        S.R11 = BitAnd((S.R11 + S.R19), 0xFFFFFFFF)
        -- 0x0003c974 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x0003c978 BGE
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c980 else S.pc = 0x3c97c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c938] = 17

EsoDoom.AotBlocks[0x3c948] = function(S)
        -- 0x0003c948 LW
        S.R14 = S.mem[(S.R3 + (160))] or 0
        -- 0x0003c94c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x0003c950 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0003c954 SLL
        S.R14 = BitAnd((S.R11 * 2^(S.R14 % 0x20)), 0xFFFFFFFF)
        -- 0x0003c958 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x0003c95c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x0003c960 SUB
        S.R11 = BitAnd((S.R20 - S.R11), 0xFFFFFFFF)
        -- 0x0003c964 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0003c968 SLLI
        S.R11 = BitAnd((S.R11 * 65536), 0xFFFFFFFF)
        -- 0x0003c96c SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 1), 0xFFFFFFFF)
        -- 0x0003c970 ADD
        S.R11 = BitAnd((S.R11 + S.R19), 0xFFFFFFFF)
        -- 0x0003c974 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x0003c978 BGE
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c980 else S.pc = 0x3c97c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c948] = 13

EsoDoom.AotBlocks[0x3c97c] = function(S)
        -- 0x0003c97c SUB
        S.R11 = BitAnd((S.R0 - S.R11), 0xFFFFFFFF)
        -- 0x0003c980 JAL
        S.R1 = 0x3c984
        S.pc = 0x1cbf4
        return
end
EsoDoom.AotBlockInsnCounts[0x3c97c] = 2

EsoDoom.AotBlocks[0x3c980] = function(S)
        -- 0x0003c980 JAL
        S.R1 = 0x3c984
        S.pc = 0x1cbf4
        return
end
EsoDoom.AotBlockInsnCounts[0x3c980] = 1

EsoDoom.AotBlocks[0x3c984] = function(S)
        -- 0x0003c984 LW
        S.R13 = S.mem[(S.R3 + (108))] or 0
        -- 0x0003c988 SW
        S.mem[(S.R21 + (0))] = S.R10
        -- 0x0003c98c ADDI
        S.R20 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x0003c990 LW
        S.R11 = S.mem[(S.R3 + (116))] or 0
        -- 0x0003c994 ADDI
        S.R21 = BitAnd((S.R21 + (4)), 0xFFFFFFFF)
        -- 0x0003c998 BLT
        do local a = S.R20; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3c948 else S.pc = 0x3c99c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c984] = 6

EsoDoom.AotBlocks[0x3c99c] = function(S)
        -- 0x0003c99c BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c9f4 else S.pc = 0x3c9a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c99c] = 1

EsoDoom.AotBlocks[0x3c9a0] = function(S)
        -- 0x0003c9a0 LUI
        S.R19 = 0x4a2000
        -- 0x0003c9a4 LUI
        S.R18 = 0x4a7000
        -- 0x0003c9a8 ADDI
        S.R19 = BitAnd((S.R19 + (580)), 0xFFFFFFFF)
        -- 0x0003c9ac ADDI
        S.R18 = BitAnd((S.R18 + (968)), 0xFFFFFFFF)
        -- 0x0003c9b0 ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003c9b4 LW
        S.R15 = S.mem[(S.R19 + (0))] or 0
        -- 0x0003c9b8 LW
        S.R14 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x0003c9bc LUI
        S.R10 = 0x10000
        -- 0x0003c9c0 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 19), 0xFFFFFFFF)
        -- 0x0003c9c4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003c9c8 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003c9cc LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c9d0 BGE
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c9d8 else S.pc = 0x3c9d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c9a0] = 13

EsoDoom.AotBlocks[0x3c9b4] = function(S)
        -- 0x0003c9b4 LW
        S.R15 = S.mem[(S.R19 + (0))] or 0
        -- 0x0003c9b8 LW
        S.R14 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x0003c9bc LUI
        S.R10 = 0x10000
        -- 0x0003c9c0 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 19), 0xFFFFFFFF)
        -- 0x0003c9c4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003c9c8 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003c9cc LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003c9d0 BGE
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3c9d8 else S.pc = 0x3c9d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c9b4] = 8

EsoDoom.AotBlocks[0x3c9d4] = function(S)
        -- 0x0003c9d4 SUB
        S.R11 = BitAnd((S.R0 - S.R11), 0xFFFFFFFF)
        -- 0x0003c9d8 JAL
        S.R1 = 0x3c9dc
        S.pc = 0x1cbf4
        return
end
EsoDoom.AotBlockInsnCounts[0x3c9d4] = 2

EsoDoom.AotBlocks[0x3c9d8] = function(S)
        -- 0x0003c9d8 JAL
        S.R1 = 0x3c9dc
        S.pc = 0x1cbf4
        return
end
EsoDoom.AotBlockInsnCounts[0x3c9d8] = 1

EsoDoom.AotBlocks[0x3c9dc] = function(S)
        -- 0x0003c9dc LW
        S.R11 = S.mem[(S.R3 + (116))] or 0
        -- 0x0003c9e0 SW
        S.mem[(S.R18 + (0))] = S.R10
        -- 0x0003c9e4 ADDI
        S.R20 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x0003c9e8 ADDI
        S.R19 = BitAnd((S.R19 + (4)), 0xFFFFFFFF)
        -- 0x0003c9ec ADDI
        S.R18 = BitAnd((S.R18 + (4)), 0xFFFFFFFF)
        -- 0x0003c9f0 BLT
        do local a = S.R20; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3c9b4 else S.pc = 0x3c9f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3c9dc] = 6

EsoDoom.AotBlocks[0x3c9f4] = function(S)
        -- 0x0003c9f4 LW
        S.R14 = S.mem[(S.R3 + (160))] or 0
        -- 0x0003c9f8 LUI
        S.R28 = 0x4a1000
        -- 0x0003c9fc ADDI
        S.R28 = BitAnd((S.R28 + (1604)), 0xFFFFFFFF)
        -- 0x0003ca00 LW
        S.R6 = S.mem[(S.R3 + (-64))] or 0
        -- 0x0003ca04 ADDI
        S.R29 = BitAnd((S.R28 + (2047)), 0xFFFFFFFF)
        -- 0x0003ca08 LUI
        S.R16 = 0x4000
        -- 0x0003ca0c SLL
        S.R11 = BitAnd((S.R11 * 2^(S.R14 % 0x20)), 0xFFFFFFFF)
        -- 0x0003ca10 ADDI
        S.R29 = BitAnd((S.R29 + (1025)), 0xFFFFFFFF)
        -- 0x0003ca14 ADDI
        S.R16 = BitAnd((S.R16 + (-1024)), 0xFFFFFFFF)
        -- 0x0003ca18 ADDI
        S.R10 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0003ca1c ADDI
        S.R17 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x0003ca20 ADDI
        S.R13 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0003ca24 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003ca28 JAL
        S.pc = 0x3ca48
        return
end
EsoDoom.AotBlockInsnCounts[0x3c9f4] = 14

EsoDoom.AotBlocks[0x3ca20] = function(S)
        -- 0x0003ca20 ADDI
        S.R13 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0003ca24 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003ca28 JAL
        S.pc = 0x3ca48
        return
end
EsoDoom.AotBlockInsnCounts[0x3ca20] = 3

EsoDoom.AotBlocks[0x3ca2c] = function(S)
        -- 0x0003ca2c ADDI
        S.R15 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x0003ca30 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003ca34 ADD
        S.R15 = BitAnd((S.R6 + S.R15), 0xFFFFFFFF)
        -- 0x0003ca38 SW
        S.mem[(S.R13 + (0))] = S.R15
        -- 0x0003ca3c ADDI
        S.R14 = BitAnd((S.R14 + (320)), 0xFFFFFFFF)
        -- 0x0003ca40 ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x0003ca44 BEQ
        if S.R14 == S.R16 then S.pc = 0x3ca80 else S.pc = 0x3ca48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ca2c] = 7

EsoDoom.AotBlocks[0x3ca30] = function(S)
        -- 0x0003ca30 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003ca34 ADD
        S.R15 = BitAnd((S.R6 + S.R15), 0xFFFFFFFF)
        -- 0x0003ca38 SW
        S.mem[(S.R13 + (0))] = S.R15
        -- 0x0003ca3c ADDI
        S.R14 = BitAnd((S.R14 + (320)), 0xFFFFFFFF)
        -- 0x0003ca40 ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x0003ca44 BEQ
        if S.R14 == S.R16 then S.pc = 0x3ca80 else S.pc = 0x3ca48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ca30] = 6

EsoDoom.AotBlocks[0x3ca48] = function(S)
        -- 0x0003ca48 DIV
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
        -- 0x0003ca4c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x0003ca50 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0003ca54 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x0003ca58 SUB
        S.R15 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x0003ca5c BLT
        do local a = S.R17; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3ca2c else S.pc = 0x3ca60 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ca48] = 6

EsoDoom.AotBlocks[0x3ca60] = function(S)
        -- 0x0003ca60 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3ca30 else S.pc = 0x3ca64 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ca60] = 1

EsoDoom.AotBlocks[0x3ca64] = function(S)
        -- 0x0003ca64 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003ca68 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003ca6c ADD
        S.R15 = BitAnd((S.R6 + S.R15), 0xFFFFFFFF)
        -- 0x0003ca70 SW
        S.mem[(S.R13 + (0))] = S.R15
        -- 0x0003ca74 ADDI
        S.R14 = BitAnd((S.R14 + (320)), 0xFFFFFFFF)
        -- 0x0003ca78 ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x0003ca7c BNE
        if S.R14 ~= S.R16 then S.pc = 0x3ca48 else S.pc = 0x3ca80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ca64] = 7

EsoDoom.AotBlocks[0x3ca80] = function(S)
        -- 0x0003ca80 ADDI
        S.R28 = BitAnd((S.R28 + (192)), 0xFFFFFFFF)
        -- 0x0003ca84 ADDI
        S.R10 = BitAnd((S.R10 + (-4)), 0xFFFFFFFF)
        -- 0x0003ca88 BNE
        if S.R28 ~= S.R29 then S.pc = 0x3ca20 else S.pc = 0x3ca8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ca80] = 3

EsoDoom.AotBlocks[0x3ca8c] = function(S)
        -- 0x0003ca8c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003ca90 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003ca94 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003ca98 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003ca9c LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003caa0 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003caa4 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003caa8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0003caac JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ca8c] = 9

EsoDoom.AotBlocks[0x3cab0] = function(S)
        -- 0x0003cab0 LUI
        S.R12 = 0x3b000
        -- 0x0003cab4 LUI
        S.R17 = 0x3b000
        -- 0x0003cab8 LUI
        S.R16 = 0x3b000
        -- 0x0003cabc LUI
        S.R14 = 0x3b000
        -- 0x0003cac0 ADDI
        S.R12 = BitAnd((S.R12 + (752)), 0xFFFFFFFF)
        -- 0x0003cac4 ADDI
        S.R17 = BitAnd((S.R17 + (1020)), 0xFFFFFFFF)
        -- 0x0003cac8 ADDI
        S.R16 = BitAnd((S.R16 + (1500)), 0xFFFFFFFF)
        -- 0x0003cacc ADDI
        S.R14 = BitAnd((S.R14 + (2036)), 0xFFFFFFFF)
        -- 0x0003cad0 JAL
        S.pc = 0x3c7e4
        return
end
EsoDoom.AotBlockInsnCounts[0x3cab0] = 9

EsoDoom.AotBlocks[0x3cad4] = function(S)
        -- 0x0003cad4 LUI
        S.R28 = 0x640000
        -- 0x0003cad8 ADDI
        S.R29 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x0003cadc ADDI
        S.R11 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x0003cae0 ADDI
        S.R10 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x0003cae4 JAL
        S.pc = 0x3c7a0
        return
end
EsoDoom.AotBlockInsnCounts[0x3cad4] = 5

EsoDoom.AotBlocks[0x3cae8] = function(S)
        -- 0x0003cae8 ADDI
        S.R28 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003caec JAL
        S.pc = 0x3c880
        return
end
EsoDoom.AotBlockInsnCounts[0x3cae8] = 2

EsoDoom.AotBlocks[0x3caf0] = function(S)
        -- 0x0003caf0 BLT
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3c938 else S.pc = 0x3caf4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3caf0] = 1

EsoDoom.AotBlocks[0x3caf4] = function(S)
        -- 0x0003caf4 JAL
        S.pc = 0x3c9f4
        return
end
EsoDoom.AotBlockInsnCounts[0x3caf4] = 1

EsoDoom.AotBlocks[0x3caf8] = function(S)
        -- 0x0003caf8 SH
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
        -- 0x0003cafc ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003cb00 BEQ
        if S.R11 == S.R14 then S.pc = 0x3c934 else S.pc = 0x3cb04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3caf8] = 3

EsoDoom.AotBlocks[0x3cb04] = function(S)
        -- 0x0003cb04 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003cb08 JAL
        S.pc = 0x3c8d8
        return
end
EsoDoom.AotBlockInsnCounts[0x3cb04] = 2

EsoDoom.AotBlocks[0x3cb0c] = function(S)
        -- 0x0003cb0c ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0003cb10 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0003cb14 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0003cb18 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0003cb1c SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0003cb20 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0003cb24 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x0003cb28 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x0003cb2c SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x0003cb30 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0003cb34 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x0003cb38 JAL
        S.R1 = 0x3cb3c
        S.pc = 0x3acd0
        return
end
EsoDoom.AotBlockInsnCounts[0x3cb0c] = 12

EsoDoom.AotBlocks[0x3cb3c] = function(S)
        -- 0x0003cb3c ADDI
        S.R10 = BitAnd((S.R0 + (46)), 0xFFFFFFFF)
        -- 0x0003cb40 JAL
        S.R1 = 0x3cb44
        S.pc = 0x5301c
        return
end
EsoDoom.AotBlockInsnCounts[0x3cb3c] = 2

EsoDoom.AotBlocks[0x3cb44] = function(S)
        -- 0x0003cb44 ADDI
        S.R10 = BitAnd((S.R0 + (46)), 0xFFFFFFFF)
        -- 0x0003cb48 JAL
        S.R1 = 0x3cb4c
        S.pc = 0x5301c
        return
end
EsoDoom.AotBlockInsnCounts[0x3cb44] = 2

EsoDoom.AotBlocks[0x3cb4c] = function(S)
        -- 0x0003cb4c ADDI
        S.R10 = BitAnd((S.R0 + (46)), 0xFFFFFFFF)
        -- 0x0003cb50 JAL
        S.R1 = 0x3cb54
        S.pc = 0x5301c
        return
end
EsoDoom.AotBlockInsnCounts[0x3cb4c] = 2

EsoDoom.AotBlocks[0x3cb54] = function(S)
        -- 0x0003cb54 LW
        S.R13 = S.mem[(S.R3 + (-1404))] or 0
        -- 0x0003cb58 LW
        S.R14 = S.mem[(S.R3 + (-488))] or 0
        -- 0x0003cb5c SW
        S.mem[(S.R3 + (124))] = S.R13
        -- 0x0003cb60 SW
        S.mem[(S.R3 + (120))] = S.R14
        -- 0x0003cb64 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003cb68 SW
        S.mem[(S.R3 + (128))] = S.R14
        -- 0x0003cb6c JAL
        S.R1 = 0x3cb70
        S.pc = 0x3cec0
        return
end
EsoDoom.AotBlockInsnCounts[0x3cb54] = 7

EsoDoom.AotBlocks[0x3cb70] = function(S)
        -- 0x0003cb70 ADDI
        S.R10 = BitAnd((S.R0 + (46)), 0xFFFFFFFF)
        -- 0x0003cb74 LUI
        S.R9 = 0x49f000
        -- 0x0003cb78 JAL
        S.R1 = 0x3cb7c
        S.pc = 0x5301c
        return
end
EsoDoom.AotBlockInsnCounts[0x3cb70] = 3

EsoDoom.AotBlocks[0x3cb7c] = function(S)
        -- 0x0003cb7c ADDI
        S.R9 = BitAnd((S.R9 + (1412)), 0xFFFFFFFF)
        -- 0x0003cb80 ADDI
        S.R23 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0003cb84 ADDI
        S.R20 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x0003cb88 LUI
        S.R19 = 0x100000
        -- 0x0003cb8c LUI
        S.R18 = 0x8100000
        -- 0x0003cb90 ADDI
        S.R21 = BitAnd((S.R0 + (-4)), 0xFFFFFFFF)
        -- 0x0003cb94 ADDI
        S.R22 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003cb98 LUI
        S.R8 = 0x100000
        -- 0x0003cb9c JAL
        S.pc = 0x3cbc0
        return
end
EsoDoom.AotBlockInsnCounts[0x3cb7c] = 9

EsoDoom.AotBlocks[0x3cb94] = function(S)
        -- 0x0003cb94 ADDI
        S.R22 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003cb98 LUI
        S.R8 = 0x100000
        -- 0x0003cb9c JAL
        S.pc = 0x3cbc0
        return
end
EsoDoom.AotBlockInsnCounts[0x3cb94] = 3

EsoDoom.AotBlocks[0x3cba0] = function(S)
        -- 0x0003cba0 ADDI
        S.R15 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x0003cba4 LW
        S.R14 = S.mem[(S.R3 + (-64))] or 0
        -- 0x0003cba8 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003cbac ADD
        S.R8 = BitAnd((S.R8 + S.R19), 0xFFFFFFFF)
        -- 0x0003cbb0 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003cbb4 SW
        S.mem[(S.R22 + (0))] = S.R15
        -- 0x0003cbb8 ADDI
        S.R22 = BitAnd((S.R22 + (4)), 0xFFFFFFFF)
        -- 0x0003cbbc BEQ
        if S.R8 == S.R18 then S.pc = 0x3cc08 else S.pc = 0x3cbc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3cba0] = 8

EsoDoom.AotBlocks[0x3cba4] = function(S)
        -- 0x0003cba4 LW
        S.R14 = S.mem[(S.R3 + (-64))] or 0
        -- 0x0003cba8 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003cbac ADD
        S.R8 = BitAnd((S.R8 + S.R19), 0xFFFFFFFF)
        -- 0x0003cbb0 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003cbb4 SW
        S.mem[(S.R22 + (0))] = S.R15
        -- 0x0003cbb8 ADDI
        S.R22 = BitAnd((S.R22 + (4)), 0xFFFFFFFF)
        -- 0x0003cbbc BEQ
        if S.R8 == S.R18 then S.pc = 0x3cc08 else S.pc = 0x3cbc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3cba4] = 7

EsoDoom.AotBlocks[0x3cbc0] = function(S)
        -- 0x0003cbc0 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003cbc4 LUI
        S.R10 = 0xa00000
        -- 0x0003cbc8 JAL
        S.R1 = 0x3cbcc
        S.pc = 0x1cbf4
        return
end
EsoDoom.AotBlockInsnCounts[0x3cbc0] = 3

EsoDoom.AotBlocks[0x3cbcc] = function(S)
        -- 0x0003cbcc SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 12), 0xFFFFFFFF)
        -- 0x0003cbd0 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x0003cbd4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0003cbd8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x0003cbdc SUB
        S.R15 = BitAnd((S.R23 - S.R15), 0xFFFFFFFF)
        -- 0x0003cbe0 BLT
        do local a = S.R20; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3cba0 else S.pc = 0x3cbe4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3cbcc] = 6

EsoDoom.AotBlocks[0x3cbe4] = function(S)
        -- 0x0003cbe4 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3cba4 else S.pc = 0x3cbe8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3cbe4] = 1

EsoDoom.AotBlocks[0x3cbe8] = function(S)
        -- 0x0003cbe8 LW
        S.R14 = S.mem[(S.R3 + (-64))] or 0
        -- 0x0003cbec ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003cbf0 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003cbf4 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003cbf8 SW
        S.mem[(S.R22 + (0))] = S.R15
        -- 0x0003cbfc ADD
        S.R8 = BitAnd((S.R8 + S.R19), 0xFFFFFFFF)
        -- 0x0003cc00 ADDI
        S.R22 = BitAnd((S.R22 + (4)), 0xFFFFFFFF)
        -- 0x0003cc04 BNE
        if S.R8 ~= S.R18 then S.pc = 0x3cbc0 else S.pc = 0x3cc08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3cbe8] = 8

EsoDoom.AotBlocks[0x3cc08] = function(S)
        -- 0x0003cc08 ADDI
        S.R23 = BitAnd((S.R23 + (-4)), 0xFFFFFFFF)
        -- 0x0003cc0c ADDI
        S.R9 = BitAnd((S.R9 + (512)), 0xFFFFFFFF)
        -- 0x0003cc10 BNE
        if S.R23 ~= S.R21 then S.pc = 0x3cb94 else S.pc = 0x3cc14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3cc08] = 3

EsoDoom.AotBlocks[0x3cc14] = function(S)
        -- 0x0003cc14 ADDI
        S.R10 = BitAnd((S.R0 + (46)), 0xFFFFFFFF)
        -- 0x0003cc18 JAL
        S.R1 = 0x3cc1c
        S.pc = 0x5301c
        return
end
EsoDoom.AotBlockInsnCounts[0x3cc14] = 2

EsoDoom.AotBlocks[0x3cc1c] = function(S)
        -- 0x0003cc1c JAL
        S.R1 = 0x3cc20
        S.pc = 0x3e660
        return
end
EsoDoom.AotBlockInsnCounts[0x3cc1c] = 1

EsoDoom.AotBlocks[0x3cc20] = function(S)
        -- 0x0003cc20 JAL
        S.R1 = 0x3cc24
        S.pc = 0x3b748
        return
end
EsoDoom.AotBlockInsnCounts[0x3cc20] = 1

EsoDoom.AotBlocks[0x3cc24] = function(S)
        -- 0x0003cc24 ADDI
        S.R10 = BitAnd((S.R0 + (46)), 0xFFFFFFFF)
        -- 0x0003cc28 JAL
        S.R1 = 0x3cc2c
        S.pc = 0x5301c
        return
end
EsoDoom.AotBlockInsnCounts[0x3cc24] = 2

EsoDoom.AotBlocks[0x3cc2c] = function(S)
        -- 0x0003cc2c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003cc30 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0003cc34 SW
        S.mem[(S.R3 + (196))] = S.R0
        -- 0x0003cc38 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0003cc3c LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0003cc40 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003cc44 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003cc48 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003cc4c LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003cc50 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003cc54 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003cc58 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0003cc5c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3cc2c] = 13

EsoDoom.AotBlocks[0x3cc60] = function(S)
        -- 0x0003cc60 LW
        S.R15 = S.mem[(S.R3 + (-204))] or 0
        -- 0x0003cc64 BEQ
        if S.R15 == S.R0 then S.pc = 0x3cd90 else S.pc = 0x3cc68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3cc60] = 2

EsoDoom.AotBlocks[0x3cc68] = function(S)
        -- 0x0003cc68 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0003cc6c SLLI
        S.R14 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0003cc70 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3cd98 else S.pc = 0x3cc74 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3cc68] = 3

EsoDoom.AotBlocks[0x3cc74] = function(S)
        -- 0x0003cc74 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0003cc78 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0003cc7c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0003cc80 ADDI
        S.R6 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0003cc84 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003cc88 ADDI
        S.R16 = BitAnd((S.R0 + (52)), 0xFFFFFFFF)
        -- 0x0003cc8c JAL
        S.pc = 0x3ccb4
        return
end
EsoDoom.AotBlockInsnCounts[0x3cc74] = 7

EsoDoom.AotBlocks[0x3cc90] = function(S)
        -- 0x0003cc90 LW
        S.R14 = S.mem[(S.R8 + (0))] or 0
        -- 0x0003cc94 BLT
        do local a = S.R14; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3cd3c else S.pc = 0x3cc98 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3cc90] = 2

EsoDoom.AotBlocks[0x3cc98] = function(S)
        -- 0x0003cc98 SLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = (a < b) and 1 or 0 end
        -- 0x0003cc9c SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003cca0 ADD
        S.R8 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x0003cca4 LHU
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
        -- 0x0003cca8 SLLI
        S.R14 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0003ccac SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x0003ccb0 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3ccf4 else S.pc = 0x3ccb4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3cc98] = 7

EsoDoom.AotBlocks[0x3cc9c] = function(S)
        -- 0x0003cc9c SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003cca0 ADD
        S.R8 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x0003cca4 LHU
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
        -- 0x0003cca8 SLLI
        S.R14 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0003ccac SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x0003ccb0 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3ccf4 else S.pc = 0x3ccb4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3cc9c] = 6

EsoDoom.AotBlocks[0x3ccb4] = function(S)
        -- 0x0003ccb4 MUL
        do local a = S.R15; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0003ccb8 LW
        S.R8 = S.mem[(S.R3 + (-208))] or 0
        -- 0x0003ccbc ADD
        S.R8 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x0003ccc0 LW
        S.R14 = S.mem[(S.R8 + (8))] or 0
        -- 0x0003ccc4 LW
        S.R15 = S.mem[(S.R8 + (12))] or 0
        -- 0x0003ccc8 BEQ
        if S.R14 == S.R0 then S.pc = 0x3cc90 else S.pc = 0x3cccc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ccb4] = 6

EsoDoom.AotBlocks[0x3cccc] = function(S)
        -- 0x0003cccc LW
        S.R13 = S.mem[(S.R8 + (4))] or 0
        -- 0x0003ccd0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x3cd1c else S.pc = 0x3ccd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3cccc] = 2

EsoDoom.AotBlocks[0x3ccd4] = function(S)
        -- 0x0003ccd4 BLT
        do local a = S.R13; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3cd44 else S.pc = 0x3ccd8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ccd4] = 1

EsoDoom.AotBlocks[0x3ccd8] = function(S)
        -- 0x0003ccd8 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x0003ccdc SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003cce0 ADD
        S.R8 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x0003cce4 LHU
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
        -- 0x0003cce8 SLLI
        S.R14 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0003ccec SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x0003ccf0 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3ccb4 else S.pc = 0x3ccf4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ccd8] = 7

EsoDoom.AotBlocks[0x3ccf4] = function(S)
        -- 0x0003ccf4 LUI
        S.R14 = 0xffff8000
        -- 0x0003ccf8 LW
        S.R10 = S.mem[(S.R3 + (-200))] or 0
        -- 0x0003ccfc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003cd00 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003cd04 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0003cd08 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x0003cd0c SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0003cd10 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0003cd14 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0003cd18 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ccf4] = 10

EsoDoom.AotBlocks[0x3cd1c] = function(S)
        -- 0x0003cd1c LW
        S.R11 = S.mem[(S.R8 + (0))] or 0
        -- 0x0003cd20 SUB
        S.R13 = BitAnd((S.R6 - S.R13), 0xFFFFFFFF)
        -- 0x0003cd24 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x0003cd28 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x0003cd2c SUB
        S.R11 = BitAnd((S.R12 - S.R11), 0xFFFFFFFF)
        -- 0x0003cd30 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R11), 0xFFFFFFFF)
        -- 0x0003cd34 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3cd4c else S.pc = 0x3cd38 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3cd1c] = 7

EsoDoom.AotBlocks[0x3cd38] = function(S)
        -- 0x0003cd38 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R11, S.R15), 0xFFFFFFFF)
        -- 0x0003cd3c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x0003cd40 JAL
        S.pc = 0x3cc9c
        return
end
EsoDoom.AotBlockInsnCounts[0x3cd38] = 3

EsoDoom.AotBlocks[0x3cd3c] = function(S)
        -- 0x0003cd3c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x0003cd40 JAL
        S.pc = 0x3cc9c
        return
end
EsoDoom.AotBlockInsnCounts[0x3cd3c] = 2

EsoDoom.AotBlocks[0x3cd44] = function(S)
        -- 0x0003cd44 SLT
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = (a < b) and 1 or 0 end
        -- 0x0003cd48 JAL
        S.pc = 0x3cc9c
        return
end
EsoDoom.AotBlockInsnCounts[0x3cd44] = 2

EsoDoom.AotBlocks[0x3cd4c] = function(S)
        -- 0x0003cd4c SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0003cd50 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0003cd54 SW
        S.mem[(S.R2 + (12))] = S.R6
        -- 0x0003cd58 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x0003cd5c SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x0003cd60 JAL
        S.R1 = 0x3cd64
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x3cd4c] = 6

EsoDoom.AotBlocks[0x3cd64] = function(S)
        -- 0x0003cd64 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003cd68 LH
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
        -- 0x0003cd6c LW
        S.R10 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003cd70 JAL
        S.R1 = 0x3cd74
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x3cd64] = 4

EsoDoom.AotBlocks[0x3cd74] = function(S)
        -- 0x0003cd74 SLT
        do local a = S.R10; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = (a < b) and 1 or 0 end
        -- 0x0003cd78 LW
        S.R6 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003cd7c LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003cd80 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003cd84 SLTIU
        S.R15 = (S.R15 < 0x1) and 1 or 0
        -- 0x0003cd88 ADDI
        S.R16 = BitAnd((S.R0 + (52)), 0xFFFFFFFF)
        -- 0x0003cd8c JAL
        S.pc = 0x3cc9c
        return
end
EsoDoom.AotBlockInsnCounts[0x3cd74] = 7

EsoDoom.AotBlocks[0x3cd90] = function(S)
        -- 0x0003cd90 LW
        S.R10 = S.mem[(S.R3 + (-200))] or 0
        -- 0x0003cd94 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3cd90] = 2

EsoDoom.AotBlocks[0x3cd98] = function(S)
        -- 0x0003cd98 LUI
        S.R14 = 0xffff8000
        -- 0x0003cd9c LW
        S.R10 = S.mem[(S.R3 + (-200))] or 0
        -- 0x0003cda0 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0003cda4 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x0003cda8 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0003cdac ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0003cdb0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3cd98] = 7

EsoDoom.AotBlocks[0x3cdb4] = function(S)
        -- 0x0003cdb4 LW
        S.R12 = S.mem[(S.R10 + (0))] or 0
        -- 0x0003cdb8 LW
        S.R14 = S.mem[(S.R3 + (224))] or 0
        -- 0x0003cdbc LW
        S.R13 = S.mem[(S.R12 + (32))] or 0
        -- 0x0003cdc0 LUI
        S.R15 = 0x6e000
        -- 0x0003cdc4 ADDI
        S.R15 = BitAnd((S.R15 + (-1116)), 0xFFFFFFFF)
        -- 0x0003cdc8 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0003cdcc SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R13, 19), 0xFFFFFFFF)
        -- 0x0003cdd0 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0003cdd4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0003cdd8 LW
        S.R31 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003cddc LW
        S.R29 = S.mem[(S.R12 + (12))] or 0
        -- 0x0003cde0 LW
        S.R15 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x0003cde4 LW
        S.R6 = S.mem[(S.R12 + (16))] or 0
        -- 0x0003cde8 LW
        S.R16 = S.mem[(S.R10 + (240))] or 0
        -- 0x0003cdec LW
        S.R12 = S.mem[(S.R10 + (24))] or 0
        -- 0x0003cdf0 SW
        S.mem[(S.R3 + (176))] = S.R13
        -- 0x0003cdf4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0003cdf8 SW
        S.mem[(S.R3 + (152))] = S.R16
        -- 0x0003cdfc SW
        S.mem[(S.R3 + (180))] = S.R12
        -- 0x0003ce00 SW
        S.mem[(S.R3 + (168))] = S.R31
        -- 0x0003ce04 SW
        S.mem[(S.R3 + (188))] = S.R29
        -- 0x0003ce08 SW
        S.mem[(S.R3 + (184))] = S.R6
        -- 0x0003ce0c LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003ce10 LW
        S.R15 = S.mem[(S.R10 + (244))] or 0
        -- 0x0003ce14 SW
        S.mem[(S.R3 + (164))] = S.R10
        -- 0x0003ce18 SW
        S.mem[(S.R3 + (172))] = S.R12
        -- 0x0003ce1c SW
        S.mem[(S.R3 + (192))] = S.R0
        -- 0x0003ce20 BEQ
        if S.R15 == S.R0 then S.pc = 0x3ce70 else S.pc = 0x3ce24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3cdb4] = 28

EsoDoom.AotBlocks[0x3ce24] = function(S)
        -- 0x0003ce24 LW
        S.R14 = S.mem[(S.R3 + (-64))] or 0
        -- 0x0003ce28 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003ce2c LUI
        S.R13 = 0x4a1000
        -- 0x0003ce30 ADDI
        S.R13 = BitAnd((S.R13 + (1412)), 0xFFFFFFFF)
        -- 0x0003ce34 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003ce38 ADDI
        S.R15 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0003ce3c SW
        S.mem[(S.R3 + (264))] = S.R13
        -- 0x0003ce40 SW
        S.mem[(S.R3 + (220))] = S.R14
        -- 0x0003ce44 ADDI
        S.R13 = BitAnd((S.R13 + (192)), 0xFFFFFFFF)
        -- 0x0003ce48 SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x0003ce4c ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003ce50 BNE
        if S.R15 ~= S.R13 then S.pc = 0x3ce48 else S.pc = 0x3ce54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ce24] = 12

EsoDoom.AotBlocks[0x3ce48] = function(S)
        -- 0x0003ce48 SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x0003ce4c ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003ce50 BNE
        if S.R15 ~= S.R13 then S.pc = 0x3ce48 else S.pc = 0x3ce54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ce48] = 3

EsoDoom.AotBlocks[0x3ce54] = function(S)
        -- 0x0003ce54 LW
        S.R14 = S.mem[(S.R3 + (196))] or 0
        -- 0x0003ce58 LW
        S.R15 = S.mem[(S.R3 + (-1384))] or 0
        -- 0x0003ce5c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0003ce60 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003ce64 SW
        S.mem[(S.R3 + (196))] = S.R14
        -- 0x0003ce68 SW
        S.mem[(S.R3 + (-1384))] = S.R15
        -- 0x0003ce6c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ce54] = 7

EsoDoom.AotBlocks[0x3ce70] = function(S)
        -- 0x0003ce70 SW
        S.mem[(S.R3 + (220))] = S.R0
        -- 0x0003ce74 JAL
        S.pc = 0x3ce54
        return
end
EsoDoom.AotBlockInsnCounts[0x3ce70] = 2

EsoDoom.AotBlocks[0x3ce78] = function(S)
        -- 0x0003ce78 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0003ce7c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0003ce80 JAL
        S.R1 = 0x3ce84
        S.pc = 0x3cdb4
        return
end
EsoDoom.AotBlockInsnCounts[0x3ce78] = 3

EsoDoom.AotBlocks[0x3ce84] = function(S)
        -- 0x0003ce84 JAL
        S.R1 = 0x3ce88
        S.pc = 0x39a78
        return
end
EsoDoom.AotBlockInsnCounts[0x3ce84] = 1

EsoDoom.AotBlocks[0x3ce88] = function(S)
        -- 0x0003ce88 JAL
        S.R1 = 0x3ce8c
        S.pc = 0x39888
        return
end
EsoDoom.AotBlockInsnCounts[0x3ce88] = 1

EsoDoom.AotBlocks[0x3ce8c] = function(S)
        -- 0x0003ce8c JAL
        S.R1 = 0x3ce90
        S.pc = 0x3d0ac
        return
end
EsoDoom.AotBlockInsnCounts[0x3ce8c] = 1

EsoDoom.AotBlocks[0x3ce90] = function(S)
        -- 0x0003ce90 JAL
        S.R1 = 0x3ce94
        S.pc = 0x3ecf0
        return
end
EsoDoom.AotBlockInsnCounts[0x3ce90] = 1

EsoDoom.AotBlocks[0x3ce94] = function(S)
        -- 0x0003ce94 JAL
        S.R1 = 0x3ce98
        S.pc = 0x12b68
        return
end
EsoDoom.AotBlockInsnCounts[0x3ce94] = 1

EsoDoom.AotBlocks[0x3ce98] = function(S)
        -- 0x0003ce98 LW
        S.R10 = S.mem[(S.R3 + (-204))] or 0
        -- 0x0003ce9c ADDI
        S.R10 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x0003cea0 JAL
        S.R1 = 0x3cea4
        S.pc = 0x39efc
        return
end
EsoDoom.AotBlockInsnCounts[0x3ce98] = 3

EsoDoom.AotBlocks[0x3cea4] = function(S)
        -- 0x0003cea4 JAL
        S.R1 = 0x3cea8
        S.pc = 0x12b68
        return
end
EsoDoom.AotBlockInsnCounts[0x3cea4] = 1

EsoDoom.AotBlocks[0x3cea8] = function(S)
        -- 0x0003cea8 JAL
        S.R1 = 0x3ceac
        S.pc = 0x3d4b0
        return
end
EsoDoom.AotBlockInsnCounts[0x3cea8] = 1

EsoDoom.AotBlocks[0x3ceac] = function(S)
        -- 0x0003ceac JAL
        S.R1 = 0x3ceb0
        S.pc = 0x12b68
        return
end
EsoDoom.AotBlockInsnCounts[0x3ceac] = 1

EsoDoom.AotBlocks[0x3ceb0] = function(S)
        -- 0x0003ceb0 JAL
        S.R1 = 0x3ceb4
        S.pc = 0x3f9a4
        return
end
EsoDoom.AotBlockInsnCounts[0x3ceb0] = 1

EsoDoom.AotBlocks[0x3ceb4] = function(S)
        -- 0x0003ceb4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003ceb8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003cebc JAL
        S.pc = 0x12b68
        return
end
EsoDoom.AotBlockInsnCounts[0x3ceb4] = 3

EsoDoom.AotBlocks[0x3cec0] = function(S)
        -- 0x0003cec0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3cec0] = 1

EsoDoom.AotBlocks[0x3cec4] = function(S)
        -- 0x0003cec4 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0003cec8 LUI
        S.R15 = 0x4a7000
        -- 0x0003cecc SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0003ced0 ADDI
        S.R15 = BitAnd((S.R15 + (168)), 0xFFFFFFFF)
        -- 0x0003ced4 SLLI
        S.R8 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003ced8 ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0003cedc SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0003cee0 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003cee4 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003cee8 LW
        S.R10 = S.mem[(S.R3 + (236))] or 0
        -- 0x0003ceec SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0003cef0 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0003cef4 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0003cef8 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0003cefc ADDI
        S.R18 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0003cf00 ADDI
        S.R20 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003cf04 BNE
        if S.R14 ~= S.R10 then S.pc = 0x3d004 else S.pc = 0x3cf08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3cec4] = 17

EsoDoom.AotBlocks[0x3cf08] = function(S)
        -- 0x0003cf08 LUI
        S.R13 = 0x4a7000
        -- 0x0003cf0c ADDI
        S.R13 = BitAnd((S.R13 + (-1432)), 0xFFFFFFFF)
        -- 0x0003cf10 LUI
        S.R14 = 0x4a7000
        -- 0x0003cf14 LUI
        S.R15 = 0x4a6000
        -- 0x0003cf18 ADD
        S.R13 = BitAnd((S.R13 + S.R8), 0xFFFFFFFF)
        -- 0x0003cf1c LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x0003cf20 ADDI
        S.R14 = BitAnd((S.R14 + (-632)), 0xFFFFFFFF)
        -- 0x0003cf24 ADDI
        S.R15 = BitAnd((S.R15 + (1864)), 0xFFFFFFFF)
        -- 0x0003cf28 ADD
        S.R14 = BitAnd((S.R14 + S.R8), 0xFFFFFFFF)
        -- 0x0003cf2c ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0003cf30 LW
        S.R19 = S.mem[(S.R14 + (0))] or 0
        -- 0x0003cf34 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003cf38 SW
        S.mem[(S.R3 + (28))] = S.R13
        -- 0x0003cf3c LUI
        S.R15 = 0x4a7000
        -- 0x0003cf40 SLLI
        S.R8 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x0003cf44 ADDI
        S.R15 = BitAnd((S.R15 + (968)), 0xFFFFFFFF)
        -- 0x0003cf48 ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0003cf4c LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003cf50 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0003cf54 SW
        S.mem[(S.R3 + (24))] = S.R14
        -- 0x0003cf58 JAL
        S.R1 = 0x3cf5c
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x3cf08] = 21

EsoDoom.AotBlocks[0x3cf3c] = function(S)
        -- 0x0003cf3c LUI
        S.R15 = 0x4a7000
        -- 0x0003cf40 SLLI
        S.R8 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x0003cf44 ADDI
        S.R15 = BitAnd((S.R15 + (968)), 0xFFFFFFFF)
        -- 0x0003cf48 ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0003cf4c LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003cf50 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0003cf54 SW
        S.mem[(S.R3 + (24))] = S.R14
        -- 0x0003cf58 JAL
        S.R1 = 0x3cf5c
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x3cf3c] = 8

EsoDoom.AotBlocks[0x3cf5c] = function(S)
        -- 0x0003cf5c LUI
        S.R15 = 0x4a2000
        -- 0x0003cf60 ADDI
        S.R15 = BitAnd((S.R15 + (580)), 0xFFFFFFFF)
        -- 0x0003cf64 ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0003cf68 LW
        S.R8 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003cf6c LW
        S.R14 = S.mem[(S.R3 + (176))] or 0
        -- 0x0003cf70 LW
        S.R15 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x0003cf74 ADD
        S.R8 = BitAnd((S.R8 + S.R14), 0xFFFFFFFF)
        -- 0x0003cf78 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R8, 19), 0xFFFFFFFF)
        -- 0x0003cf7c SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x0003cf80 ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0003cf84 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003cf88 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003cf8c SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0003cf90 JAL
        S.R1 = 0x3cf94
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x3cf5c] = 14

EsoDoom.AotBlocks[0x3cf94] = function(S)
        -- 0x0003cf94 LW
        S.R14 = S.mem[(S.R3 + (188))] or 0
        -- 0x0003cf98 LUI
        S.R15 = 0x6e000
        -- 0x0003cf9c ADDI
        S.R15 = BitAnd((S.R15 + (-1116)), 0xFFFFFFFF)
        -- 0x0003cfa0 ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0003cfa4 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0003cfa8 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003cfac LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003cfb0 LW
        S.R15 = S.mem[(S.R3 + (184))] or 0
        -- 0x0003cfb4 SW
        S.mem[(S.R3 + (36))] = S.R14
        -- 0x0003cfb8 SUB
        S.R8 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x0003cfbc JAL
        S.R1 = 0x3cfc0
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x3cf94] = 11

EsoDoom.AotBlocks[0x3cfc0] = function(S)
        -- 0x0003cfc0 LW
        S.R14 = S.mem[(S.R3 + (220))] or 0
        -- 0x0003cfc4 SUB
        S.R15 = BitAnd((S.R8 - S.R10), 0xFFFFFFFF)
        -- 0x0003cfc8 SW
        S.mem[(S.R3 + (32))] = S.R15
        -- 0x0003cfcc BEQ
        if S.R14 == S.R0 then S.pc = 0x3d074 else S.pc = 0x3cfd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3cfc0] = 4

EsoDoom.AotBlocks[0x3cfd0] = function(S)
        -- 0x0003cfd0 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0003cfd4 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003cfd8 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003cfdc SW
        S.mem[(S.R3 + (52))] = S.R9
        -- 0x0003cfe0 SW
        S.mem[(S.R3 + (48))] = S.R18
        -- 0x0003cfe4 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0003cfe8 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0003cfec SW
        S.mem[(S.R3 + (44))] = S.R20
        -- 0x0003cff0 LW
        S.R15 = S.mem[(S.R3 + (132))] or 0
        -- 0x0003cff4 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003cff8 SW
        S.mem[(S.R3 + (40))] = S.R14
        -- 0x0003cffc ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0003d000 JALR
        do local t = S.R15 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3cfd0] = 13

EsoDoom.AotBlocks[0x3d004] = function(S)
        -- 0x0003d004 SW
        S.mem[(S.R15 + (0))] = S.R10
        -- 0x0003d008 LUI
        S.R15 = 0x4a8000
        -- 0x0003d00c ADDI
        S.R15 = BitAnd((S.R15 + (-1848)), 0xFFFFFFFF)
        -- 0x0003d010 ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0003d014 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003d018 JAL
        S.R1 = 0x3d01c
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x3d004] = 6

EsoDoom.AotBlocks[0x3d01c] = function(S)
        -- 0x0003d01c LW
        S.R11 = S.mem[(S.R3 + (232))] or 0
        -- 0x0003d020 LUI
        S.R15 = 0x4a7000
        -- 0x0003d024 ADDI
        S.R15 = BitAnd((S.R15 + (-632)), 0xFFFFFFFF)
        -- 0x0003d028 ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0003d02c ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003d030 SW
        S.mem[(S.R15 + (0))] = S.R10
        -- 0x0003d034 JAL
        S.R1 = 0x3d038
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x3d01c] = 7

EsoDoom.AotBlocks[0x3d038] = function(S)
        -- 0x0003d038 LW
        S.R11 = S.mem[(S.R3 + (228))] or 0
        -- 0x0003d03c LUI
        S.R15 = 0x4a7000
        -- 0x0003d040 ADDI
        S.R15 = BitAnd((S.R15 + (-1432)), 0xFFFFFFFF)
        -- 0x0003d044 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003d048 ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0003d04c ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0003d050 SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x0003d054 SW
        S.mem[(S.R3 + (28))] = S.R14
        -- 0x0003d058 JAL
        S.R1 = 0x3d05c
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x3d038] = 9

EsoDoom.AotBlocks[0x3d05c] = function(S)
        -- 0x0003d05c LUI
        S.R15 = 0x4a6000
        -- 0x0003d060 ADDI
        S.R15 = BitAnd((S.R15 + (1864)), 0xFFFFFFFF)
        -- 0x0003d064 ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0003d068 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003d06c SW
        S.mem[(S.R15 + (0))] = S.R10
        -- 0x0003d070 JAL
        S.pc = 0x3cf3c
        return
end
EsoDoom.AotBlockInsnCounts[0x3d05c] = 6

EsoDoom.AotBlocks[0x3d074] = function(S)
        -- 0x0003d074 SRAI
        S.R19 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 20), 0xFFFFFFFF)
        -- 0x0003d078 ADDI
        S.R15 = BitAnd((S.R0 + (127)), 0xFFFFFFFF)
        -- 0x0003d07c BLTU
        if S.R15 < S.R19 then S.pc = 0x3d094 else S.pc = 0x3d080 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d074] = 3

EsoDoom.AotBlocks[0x3d080] = function(S)
        -- 0x0003d080 LW
        S.R15 = S.mem[(S.R3 + (240))] or 0
        -- 0x0003d084 SLLI
        S.R19 = BitAnd((S.R19 * 4), 0xFFFFFFFF)
        -- 0x0003d088 ADD
        S.R15 = BitAnd((S.R15 + S.R19), 0xFFFFFFFF)
        -- 0x0003d08c LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003d090 JAL
        S.pc = 0x3cfd0
        return
end
EsoDoom.AotBlockInsnCounts[0x3d080] = 5

EsoDoom.AotBlocks[0x3d094] = function(S)
        -- 0x0003d094 ADDI
        S.R19 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003d098 LW
        S.R15 = S.mem[(S.R3 + (240))] or 0
        -- 0x0003d09c SLLI
        S.R19 = BitAnd((S.R19 * 4), 0xFFFFFFFF)
        -- 0x0003d0a0 ADD
        S.R15 = BitAnd((S.R15 + S.R19), 0xFFFFFFFF)
        -- 0x0003d0a4 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003d0a8 JAL
        S.pc = 0x3cfd0
        return
end
EsoDoom.AotBlockInsnCounts[0x3d094] = 6

EsoDoom.AotBlocks[0x3d0ac] = function(S)
        -- 0x0003d0ac LW
        S.R12 = S.mem[(S.R3 + (116))] or 0
        -- 0x0003d0b0 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0003d0b4 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0003d0b8 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0003d0bc SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x0003d0c0 BGE
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3d12c else S.pc = 0x3d0c4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d0ac] = 6

EsoDoom.AotBlocks[0x3d0c4] = function(S)
        -- 0x0003d0c4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003d0c8 LW
        S.R16 = S.mem[(S.R3 + (108))] or 0
        -- 0x0003d0cc BEQ
        if S.R12 == S.R15 then S.pc = 0x3d1bc else S.pc = 0x3d0d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d0c4] = 3

EsoDoom.AotBlocks[0x3d0d0] = function(S)
        -- 0x0003d0d0 SLLI
        S.R13 = BitAnd((S.R16 * 65536), 0xFFFFFFFF)
        -- 0x0003d0d4 LUI
        S.R11 = 0x4a8000
        -- 0x0003d0d8 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R12, 1), 0xFFFFFFFF)
        -- 0x0003d0dc ADDI
        S.R11 = BitAnd((S.R11 + (392)), 0xFFFFFFFF)
        -- 0x0003d0e0 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x0003d0e4 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0003d0e8 SLLI
        S.R10 = BitAnd((S.R16 * 65536), 0xFFFFFFFF)
        -- 0x0003d0ec ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0003d0f0 ADD
        S.R14 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x0003d0f4 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R10), 0xFFFFFFFF)
        -- 0x0003d0f8 SW
        S.mem[(S.R15 + (0))] = S.R13
        -- 0x0003d0fc ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003d100 BNE
        if S.R14 ~= S.R15 then S.pc = 0x3d0f8 else S.pc = 0x3d104 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d0d0] = 13

EsoDoom.AotBlocks[0x3d0f8] = function(S)
        -- 0x0003d0f8 SW
        S.mem[(S.R15 + (0))] = S.R13
        -- 0x0003d0fc ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003d100 BNE
        if S.R14 ~= S.R15 then S.pc = 0x3d0f8 else S.pc = 0x3d104 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d0f8] = 3

EsoDoom.AotBlocks[0x3d104] = function(S)
        -- 0x0003d104 ANDI
        S.R15 = EsoDoom.BitAnd(S.R12, 0xfffffffe)
        -- 0x0003d108 BEQ
        if S.R12 == S.R15 then S.pc = 0x3d118 else S.pc = 0x3d10c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d104] = 2

EsoDoom.AotBlocks[0x3d10c] = function(S)
        -- 0x0003d10c SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003d110 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0003d114 SH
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
        -- 0x0003d118 LUI
        S.R10 = 0x4a8000
        -- 0x0003d11c SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x0003d120 ADDI
        S.R10 = BitAnd((S.R10 + (-248)), 0xFFFFFFFF)
        -- 0x0003d124 ADDI
        S.R11 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x0003d128 JAL
        S.R1 = 0x3d12c
        S.pc = 0x548a8
        return
end
EsoDoom.AotBlockInsnCounts[0x3d10c] = 8

EsoDoom.AotBlocks[0x3d118] = function(S)
        -- 0x0003d118 LUI
        S.R10 = 0x4a8000
        -- 0x0003d11c SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x0003d120 ADDI
        S.R10 = BitAnd((S.R10 + (-248)), 0xFFFFFFFF)
        -- 0x0003d124 ADDI
        S.R11 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x0003d128 JAL
        S.R1 = 0x3d12c
        S.pc = 0x548a8
        return
end
EsoDoom.AotBlockInsnCounts[0x3d118] = 5

EsoDoom.AotBlocks[0x3d12c] = function(S)
        -- 0x0003d12c LUI
        S.R14 = 0x4b2000
        -- 0x0003d130 LUI
        S.R15 = 0x4a8000
        -- 0x0003d134 LUI
        S.R10 = 0x4a7000
        -- 0x0003d138 ADDI
        S.R14 = BitAnd((S.R14 + (1032)), 0xFFFFFFFF)
        -- 0x0003d13c ADDI
        S.R15 = BitAnd((S.R15 + (1032)), 0xFFFFFFFF)
        -- 0x0003d140 ADDI
        S.R12 = BitAnd((S.R0 + (800)), 0xFFFFFFFF)
        -- 0x0003d144 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003d148 ADDI
        S.R10 = BitAnd((S.R10 + (168)), 0xFFFFFFFF)
        -- 0x0003d14c SW
        S.mem[(S.R3 + (256))] = S.R14
        -- 0x0003d150 SW
        S.mem[(S.R3 + (244))] = S.R15
        -- 0x0003d154 JAL
        S.R1 = 0x3d158
        S.pc = 0x548a8
        return
end
EsoDoom.AotBlockInsnCounts[0x3d12c] = 11

EsoDoom.AotBlocks[0x3d158] = function(S)
        -- 0x0003d158 LW
        S.R8 = S.mem[(S.R3 + (176))] or 0
        -- 0x0003d15c LUI
        S.R14 = 0xc0000000
        -- 0x0003d160 ADD
        S.R8 = BitAnd((S.R8 + S.R14), 0xFFFFFFFF)
        -- 0x0003d164 LW
        S.R15 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x0003d168 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R8, 19), 0xFFFFFFFF)
        -- 0x0003d16c SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x0003d170 ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0003d174 LW
        S.R11 = S.mem[(S.R3 + (208))] or 0
        -- 0x0003d178 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003d17c JAL
        S.R1 = 0x3d180
        S.pc = 0x1cbf4
        return
end
EsoDoom.AotBlockInsnCounts[0x3d158] = 10

EsoDoom.AotBlocks[0x3d180] = function(S)
        -- 0x0003d180 LUI
        S.R15 = 0x6e000
        -- 0x0003d184 ADDI
        S.R15 = BitAnd((S.R15 + (-1116)), 0xFFFFFFFF)
        -- 0x0003d188 ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0003d18c ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003d190 LW
        S.R11 = S.mem[(S.R3 + (208))] or 0
        -- 0x0003d194 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003d198 SW
        S.mem[(S.R3 + (232))] = S.R14
        -- 0x0003d19c JAL
        S.R1 = 0x3d1a0
        S.pc = 0x1cbf4
        return
end
EsoDoom.AotBlockInsnCounts[0x3d180] = 8

EsoDoom.AotBlocks[0x3d1a0] = function(S)
        -- 0x0003d1a0 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003d1a4 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003d1a8 SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x0003d1ac SW
        S.mem[(S.R3 + (228))] = S.R10
        -- 0x0003d1b0 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003d1b4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003d1b8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d1a0] = 7

EsoDoom.AotBlocks[0x3d1bc] = function(S)
        -- 0x0003d1bc LUI
        S.R11 = 0x4a8000
        -- 0x0003d1c0 ADDI
        S.R11 = BitAnd((S.R11 + (392)), 0xFFFFFFFF)
        -- 0x0003d1c4 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003d1c8 JAL
        S.pc = 0x3d10c
        return
end
EsoDoom.AotBlockInsnCounts[0x3d1bc] = 4

EsoDoom.AotBlocks[0x3d1cc] = function(S)
        -- 0x0003d1cc LW
        S.R15 = S.mem[(S.R3 + (400))] or 0
        -- 0x0003d1d0 BEQ
        if S.R15 == S.R11 then S.pc = 0x3d284 else S.pc = 0x3d1d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d1cc] = 2

EsoDoom.AotBlocks[0x3d1d4] = function(S)
        -- 0x0003d1d4 ADDI
        S.R16 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003d1d8 ADDI
        S.R17 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003d1dc LW
        S.R13 = S.mem[(S.R3 + (256))] or 0
        -- 0x0003d1e0 LUI
        S.R10 = 0x4b2000
        -- 0x0003d1e4 ADDI
        S.R10 = BitAnd((S.R10 + (1032)), 0xFFFFFFFF)
        -- 0x0003d1e8 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003d1ec BLTU
        if S.R10 < S.R13 then S.pc = 0x3d1fc else S.pc = 0x3d1f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d1d4] = 7

EsoDoom.AotBlocks[0x3d1dc] = function(S)
        -- 0x0003d1dc LW
        S.R13 = S.mem[(S.R3 + (256))] or 0
        -- 0x0003d1e0 LUI
        S.R10 = 0x4b2000
        -- 0x0003d1e4 ADDI
        S.R10 = BitAnd((S.R10 + (1032)), 0xFFFFFFFF)
        -- 0x0003d1e8 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003d1ec BLTU
        if S.R10 < S.R13 then S.pc = 0x3d1fc else S.pc = 0x3d1f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d1dc] = 5

EsoDoom.AotBlocks[0x3d1f0] = function(S)
        -- 0x0003d1f0 JAL
        S.pc = 0x3d220
        return
end
EsoDoom.AotBlockInsnCounts[0x3d1f0] = 1

EsoDoom.AotBlocks[0x3d1f4] = function(S)
        -- 0x0003d1f4 ADDI
        S.R15 = BitAnd((S.R15 + (664)), 0xFFFFFFFF)
        -- 0x0003d1f8 BGEU
        if S.R15 >= S.R13 then S.pc = 0x3d220 else S.pc = 0x3d1fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d1f4] = 2

EsoDoom.AotBlocks[0x3d1fc] = function(S)
        -- 0x0003d1fc LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003d200 BNE
        if S.R14 ~= S.R16 then S.pc = 0x3d1f4 else S.pc = 0x3d204 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d1fc] = 2

EsoDoom.AotBlocks[0x3d204] = function(S)
        -- 0x0003d204 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x0003d208 BNE
        if S.R14 ~= S.R11 then S.pc = 0x3d1f4 else S.pc = 0x3d20c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d204] = 2

EsoDoom.AotBlocks[0x3d20c] = function(S)
        -- 0x0003d20c LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x0003d210 BNE
        if S.R14 ~= S.R17 then S.pc = 0x3d1f4 else S.pc = 0x3d214 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d20c] = 2

EsoDoom.AotBlocks[0x3d214] = function(S)
        -- 0x0003d214 BGEU
        if S.R15 >= S.R13 then S.pc = 0x3d220 else S.pc = 0x3d218 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d214] = 1

EsoDoom.AotBlocks[0x3d218] = function(S)
        -- 0x0003d218 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003d21c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d218] = 2

EsoDoom.AotBlocks[0x3d220] = function(S)
        -- 0x0003d220 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0003d224 LUI
        S.R12 = 0x15000
        -- 0x0003d228 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0003d22c SUB
        S.R10 = BitAnd((S.R13 - S.R10), 0xFFFFFFFF)
        -- 0x0003d230 ADDI
        S.R12 = BitAnd((S.R12 + (-1024)), 0xFFFFFFFF)
        -- 0x0003d234 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0003d238 BEQ
        if S.R10 == S.R12 then S.pc = 0x3d290 else S.pc = 0x3d23c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d220] = 7

EsoDoom.AotBlocks[0x3d23c] = function(S)
        -- 0x0003d23c ADDI
        S.R13 = BitAnd((S.R13 + (664)), 0xFFFFFFFF)
        -- 0x0003d240 ADDI
        S.R12 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x0003d244 ADDI
        S.R28 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003d248 SW
        S.mem[(S.R3 + (256))] = S.R13
        -- 0x0003d24c ADDI
        S.R10 = BitAnd((S.R15 + (21)), 0xFFFFFFFF)
        -- 0x0003d250 SW
        S.mem[(S.R15 + (0))] = S.R16
        -- 0x0003d254 SW
        S.mem[(S.R15 + (4))] = S.R14
        -- 0x0003d258 SW
        S.mem[(S.R15 + (8))] = S.R17
        -- 0x0003d25c SW
        S.mem[(S.R15 + (12))] = S.R12
        -- 0x0003d260 SW
        S.mem[(S.R15 + (16))] = S.R28
        -- 0x0003d264 ADDI
        S.R11 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x0003d268 SW
        S.mem[(S.R2 + (0))] = S.R15
        -- 0x0003d26c JAL
        S.R1 = 0x3d270
        S.pc = 0x548a8
        return
end
EsoDoom.AotBlockInsnCounts[0x3d23c] = 13

EsoDoom.AotBlocks[0x3d270] = function(S)
        -- 0x0003d270 LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x0003d274 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003d278 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003d27c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0003d280 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d270] = 5

EsoDoom.AotBlocks[0x3d284] = function(S)
        -- 0x0003d284 ADDI
        S.R17 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003d288 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003d28c JAL
        S.pc = 0x3d1dc
        return
end
EsoDoom.AotBlockInsnCounts[0x3d284] = 3

EsoDoom.AotBlocks[0x3d290] = function(S)
        -- 0x0003d290 LUI
        S.R10 = 0x6a000
        -- 0x0003d294 ADDI
        S.R10 = BitAnd((S.R10 + (-680)), 0xFFFFFFFF)
        -- 0x0003d298 SW
        S.mem[(S.R2 + (8))] = S.R17
        -- 0x0003d29c SW
        S.mem[(S.R2 + (4))] = S.R16
        -- 0x0003d2a0 SW
        S.mem[(S.R2 + (0))] = S.R15
        -- 0x0003d2a4 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0003d2a8 JAL
        S.R1 = 0x3d2ac
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x3d290] = 7

EsoDoom.AotBlocks[0x3d2ac] = function(S)
        -- 0x0003d2ac LW
        S.R13 = S.mem[(S.R3 + (256))] or 0
        -- 0x0003d2b0 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003d2b4 LW
        S.R17 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003d2b8 LW
        S.R16 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003d2bc LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x0003d2c0 JAL
        S.pc = 0x3d23c
        return
end
EsoDoom.AotBlockInsnCounts[0x3d2ac] = 6

EsoDoom.AotBlocks[0x3d2c4] = function(S)
        -- 0x0003d2c4 LW
        S.R6 = S.mem[(S.R10 + (12))] or 0
        -- 0x0003d2c8 BGE
        do local a = S.R11; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3d378 else S.pc = 0x3d2cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d2c4] = 2

EsoDoom.AotBlocks[0x3d2cc] = function(S)
        -- 0x0003d2cc ADDI
        S.R15 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x0003d2d0 ADDI
        S.R6 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0003d2d4 LW
        S.R17 = S.mem[(S.R10 + (16))] or 0
        -- 0x0003d2d8 BGE
        do local a = S.R17; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3d370 else S.pc = 0x3d2dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d2cc] = 4

EsoDoom.AotBlocks[0x3d2d4] = function(S)
        -- 0x0003d2d4 LW
        S.R17 = S.mem[(S.R10 + (16))] or 0
        -- 0x0003d2d8 BGE
        do local a = S.R17; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3d370 else S.pc = 0x3d2dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d2d4] = 2

EsoDoom.AotBlocks[0x3d2dc] = function(S)
        -- 0x0003d2dc ADDI
        S.R13 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0003d2e0 ADDI
        S.R17 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003d2e4 BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d364 else S.pc = 0x3d2e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d2dc] = 3

EsoDoom.AotBlocks[0x3d2e4] = function(S)
        -- 0x0003d2e4 BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d364 else S.pc = 0x3d2e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d2e4] = 1

EsoDoom.AotBlocks[0x3d2e8] = function(S)
        -- 0x0003d2e8 ADDI
        S.R16 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x0003d2ec JAL
        S.pc = 0x3d2f8
        return
end
EsoDoom.AotBlockInsnCounts[0x3d2e8] = 2

EsoDoom.AotBlocks[0x3d2f0] = function(S)
        -- 0x0003d2f0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003d2f4 BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d364 else S.pc = 0x3d2f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d2f0] = 2

EsoDoom.AotBlocks[0x3d2f8] = function(S)
        -- 0x0003d2f8 ADD
        S.R14 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0003d2fc LBU
        do local a = S.R14 + (21); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003d300 BEQ
        if S.R14 == S.R16 then S.pc = 0x3d2f0 else S.pc = 0x3d304 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d2f8] = 3

EsoDoom.AotBlocks[0x3d304] = function(S)
        -- 0x0003d304 BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d364 else S.pc = 0x3d308 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d304] = 1

EsoDoom.AotBlocks[0x3d308] = function(S)
        -- 0x0003d308 LW
        S.R15 = S.mem[(S.R3 + (256))] or 0
        -- 0x0003d30c LW
        S.R17 = S.mem[(S.R10 + (0))] or 0
        -- 0x0003d310 LW
        S.R16 = S.mem[(S.R10 + (4))] or 0
        -- 0x0003d314 LW
        S.R10 = S.mem[(S.R10 + (8))] or 0
        -- 0x0003d318 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0003d31c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0003d320 ADDI
        S.R14 = BitAnd((S.R15 + (664)), 0xFFFFFFFF)
        -- 0x0003d324 SW
        S.mem[(S.R15 + (0))] = S.R17
        -- 0x0003d328 SW
        S.mem[(S.R15 + (8))] = S.R10
        -- 0x0003d32c SW
        S.mem[(S.R15 + (12))] = S.R11
        -- 0x0003d330 SW
        S.mem[(S.R15 + (16))] = S.R12
        -- 0x0003d334 SW
        S.mem[(S.R15 + (4))] = S.R16
        -- 0x0003d338 ADDI
        S.R10 = BitAnd((S.R15 + (21)), 0xFFFFFFFF)
        -- 0x0003d33c ADDI
        S.R12 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x0003d340 ADDI
        S.R11 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x0003d344 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0003d348 SW
        S.mem[(S.R3 + (256))] = S.R14
        -- 0x0003d34c JAL
        S.R1 = 0x3d350
        S.pc = 0x548a8
        return
end
EsoDoom.AotBlockInsnCounts[0x3d308] = 18

EsoDoom.AotBlocks[0x3d350] = function(S)
        -- 0x0003d350 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003d354 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003d358 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003d35c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0003d360 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d350] = 5

EsoDoom.AotBlocks[0x3d364] = function(S)
        -- 0x0003d364 SW
        S.mem[(S.R10 + (12))] = S.R6
        -- 0x0003d368 SW
        S.mem[(S.R10 + (16))] = S.R17
        -- 0x0003d36c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d364] = 3

EsoDoom.AotBlocks[0x3d370] = function(S)
        -- 0x0003d370 ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003d374 JAL
        S.pc = 0x3d2e4
        return
end
EsoDoom.AotBlockInsnCounts[0x3d370] = 2

EsoDoom.AotBlocks[0x3d378] = function(S)
        -- 0x0003d378 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0003d37c JAL
        S.pc = 0x3d2d4
        return
end
EsoDoom.AotBlockInsnCounts[0x3d378] = 2

EsoDoom.AotBlocks[0x3d380] = function(S)
        -- 0x0003d380 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0003d384 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0003d388 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0003d38c SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0003d390 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0003d394 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x0003d398 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0003d39c SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0003d3a0 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x0003d3a4 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0003d3a8 ADDI
        S.R18 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0003d3ac ADDI
        S.R9 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003d3b0 ADDI
        S.R19 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0003d3b4 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003d3b8 BGE
        do local a = S.R11; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3d3f0 else S.pc = 0x3d3bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d380] = 15

EsoDoom.AotBlocks[0x3d3bc] = function(S)
        -- 0x0003d3bc LUI
        S.R23 = 0x4a8000
        -- 0x0003d3c0 ADDI
        S.R23 = BitAnd((S.R23 + (-1048)), 0xFFFFFFFF)
        -- 0x0003d3c4 SLLI
        S.R20 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x0003d3c8 ADD
        S.R20 = BitAnd((S.R23 + S.R20), 0xFFFFFFFF)
        -- 0x0003d3cc JAL
        S.pc = 0x3d3e4
        return
end
EsoDoom.AotBlockInsnCounts[0x3d3bc] = 5

EsoDoom.AotBlocks[0x3d3d0] = function(S)
        -- 0x0003d3d0 LW
        S.R11 = S.mem[(S.R20 + (0))] or 0
        -- 0x0003d3d4 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0003d3d8 ADDI
        S.R20 = BitAnd((S.R20 + (4)), 0xFFFFFFFF)
        -- 0x0003d3dc JAL
        S.R1 = 0x3d3e0
        S.pc = 0x3cec4
        return
end
EsoDoom.AotBlockInsnCounts[0x3d3d0] = 4

EsoDoom.AotBlocks[0x3d3e0] = function(S)
        -- 0x0003d3e0 BEQ
        if S.R18 == S.R8 then S.pc = 0x3d4a0 else S.pc = 0x3d3e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d3e0] = 1

EsoDoom.AotBlocks[0x3d3e4] = function(S)
        -- 0x0003d3e4 ADDI
        S.R12 = BitAnd((S.R21 + (-1)), 0xFFFFFFFF)
        -- 0x0003d3e8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003d3ec BGE
        do local a = S.R9; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3d3d0 else S.pc = 0x3d3f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d3e4] = 3

EsoDoom.AotBlocks[0x3d3f0] = function(S)
        -- 0x0003d3f0 BGE
        do local a = S.R19; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3d428 else S.pc = 0x3d3f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d3f0] = 1

EsoDoom.AotBlocks[0x3d3f4] = function(S)
        -- 0x0003d3f4 LUI
        S.R23 = 0x4a8000
        -- 0x0003d3f8 ADDI
        S.R23 = BitAnd((S.R23 + (-1048)), 0xFFFFFFFF)
        -- 0x0003d3fc SLLI
        S.R20 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x0003d400 ADD
        S.R20 = BitAnd((S.R23 + S.R20), 0xFFFFFFFF)
        -- 0x0003d404 JAL
        S.pc = 0x3d41c
        return
end
EsoDoom.AotBlockInsnCounts[0x3d3f4] = 5

EsoDoom.AotBlocks[0x3d3fc] = function(S)
        -- 0x0003d3fc SLLI
        S.R20 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x0003d400 ADD
        S.R20 = BitAnd((S.R23 + S.R20), 0xFFFFFFFF)
        -- 0x0003d404 JAL
        S.pc = 0x3d41c
        return
end
EsoDoom.AotBlockInsnCounts[0x3d3fc] = 3

EsoDoom.AotBlocks[0x3d408] = function(S)
        -- 0x0003d408 LW
        S.R11 = S.mem[(S.R20 + (0))] or 0
        -- 0x0003d40c ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0003d410 ADDI
        S.R20 = BitAnd((S.R20 + (-4)), 0xFFFFFFFF)
        -- 0x0003d414 JAL
        S.R1 = 0x3d418
        S.pc = 0x3cec4
        return
end
EsoDoom.AotBlockInsnCounts[0x3d408] = 4

EsoDoom.AotBlocks[0x3d418] = function(S)
        -- 0x0003d418 BEQ
        if S.R19 == S.R9 then S.pc = 0x3d4a8 else S.pc = 0x3d41c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d418] = 1

EsoDoom.AotBlocks[0x3d41c] = function(S)
        -- 0x0003d41c ADDI
        S.R12 = BitAnd((S.R21 + (-1)), 0xFFFFFFFF)
        -- 0x0003d420 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003d424 BGE
        do local a = S.R9; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3d408 else S.pc = 0x3d428 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d41c] = 3

EsoDoom.AotBlocks[0x3d428] = function(S)
        -- 0x0003d428 BGE
        do local a = S.R18; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3d450 else S.pc = 0x3d42c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d428] = 1

EsoDoom.AotBlocks[0x3d42c] = function(S)
        -- 0x0003d42c LUI
        S.R23 = 0x4a8000
        -- 0x0003d430 ADDI
        S.R23 = BitAnd((S.R23 + (-1048)), 0xFFFFFFFF)
        -- 0x0003d434 SLLI
        S.R15 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x0003d438 ADD
        S.R15 = BitAnd((S.R23 + S.R15), 0xFFFFFFFF)
        -- 0x0003d43c BLT
        do local a = S.R19; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d450 else S.pc = 0x3d440 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d42c] = 5

EsoDoom.AotBlocks[0x3d434] = function(S)
        -- 0x0003d434 SLLI
        S.R15 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x0003d438 ADD
        S.R15 = BitAnd((S.R23 + S.R15), 0xFFFFFFFF)
        -- 0x0003d43c BLT
        do local a = S.R19; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d450 else S.pc = 0x3d440 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d434] = 3

EsoDoom.AotBlocks[0x3d43c] = function(S)
        -- 0x0003d43c BLT
        do local a = S.R19; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d450 else S.pc = 0x3d440 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d43c] = 1

EsoDoom.AotBlocks[0x3d440] = function(S)
        -- 0x0003d440 SW
        S.mem[(S.R15 + (0))] = S.R21
        -- 0x0003d444 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0003d448 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003d44c BNE
        if S.R18 ~= S.R8 then S.pc = 0x3d43c else S.pc = 0x3d450 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d440] = 4

EsoDoom.AotBlocks[0x3d450] = function(S)
        -- 0x0003d450 BGE
        do local a = S.R9; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3d478 else S.pc = 0x3d454 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d450] = 1

EsoDoom.AotBlocks[0x3d454] = function(S)
        -- 0x0003d454 LUI
        S.R14 = 0x4a8000
        -- 0x0003d458 ADDI
        S.R14 = BitAnd((S.R14 + (-1048)), 0xFFFFFFFF)
        -- 0x0003d45c SLLI
        S.R15 = BitAnd((S.R19 * 4), 0xFFFFFFFF)
        -- 0x0003d460 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0003d464 BLT
        do local a = S.R19; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d478 else S.pc = 0x3d468 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d454] = 5

EsoDoom.AotBlocks[0x3d464] = function(S)
        -- 0x0003d464 BLT
        do local a = S.R19; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d478 else S.pc = 0x3d468 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d464] = 1

EsoDoom.AotBlocks[0x3d468] = function(S)
        -- 0x0003d468 SW
        S.mem[(S.R15 + (0))] = S.R21
        -- 0x0003d46c ADDI
        S.R19 = BitAnd((S.R19 + (-1)), 0xFFFFFFFF)
        -- 0x0003d470 ADDI
        S.R15 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x0003d474 BNE
        if S.R19 ~= S.R9 then S.pc = 0x3d464 else S.pc = 0x3d478 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d468] = 4

EsoDoom.AotBlocks[0x3d478] = function(S)
        -- 0x0003d478 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003d47c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0003d480 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0003d484 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0003d488 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003d48c LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003d490 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003d494 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003d498 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0003d49c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d478] = 10

EsoDoom.AotBlocks[0x3d4a0] = function(S)
        -- 0x0003d4a0 BLT
        do local a = S.R19; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d3fc else S.pc = 0x3d4a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d4a0] = 1

EsoDoom.AotBlocks[0x3d4a4] = function(S)
        -- 0x0003d4a4 JAL
        S.pc = 0x3d450
        return
end
EsoDoom.AotBlockInsnCounts[0x3d4a4] = 1

EsoDoom.AotBlocks[0x3d4a8] = function(S)
        -- 0x0003d4a8 BLT
        do local a = S.R18; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d434 else S.pc = 0x3d4ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d4a8] = 1

EsoDoom.AotBlocks[0x3d4ac] = function(S)
        -- 0x0003d4ac JAL
        S.pc = 0x3d478
        return
end
EsoDoom.AotBlockInsnCounts[0x3d4ac] = 1

EsoDoom.AotBlocks[0x3d4b0] = function(S)
        -- 0x0003d4b0 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x0003d4b4 SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x0003d4b8 LW
        S.R15 = S.mem[(S.R3 + (256))] or 0
        -- 0x0003d4bc SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x0003d4c0 LUI
        S.R18 = 0x4b2000
        -- 0x0003d4c4 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x0003d4c8 ADDI
        S.R18 = BitAnd((S.R18 + (1032)), 0xFFFFFFFF)
        -- 0x0003d4cc BGEU
        if S.R18 >= S.R15 then S.pc = 0x3d628 else S.pc = 0x3d4d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d4b0] = 8

EsoDoom.AotBlocks[0x3d4d0] = function(S)
        -- 0x0003d4d0 SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x0003d4d4 LUI
        S.R21 = 0x49f000
        -- 0x0003d4d8 ADDI
        S.R14 = BitAnd((S.R21 + (1412)), 0xFFFFFFFF)
        -- 0x0003d4dc SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x0003d4e0 LUI
        S.R23 = 0x4a2000
        -- 0x0003d4e4 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0003d4e8 ADDI
        S.R14 = BitAnd((S.R23 + (580)), 0xFFFFFFFF)
        -- 0x0003d4ec SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x0003d4f0 SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x0003d4f4 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x0003d4f8 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x0003d4fc SW
        S.mem[(S.R2 + (40))] = S.R24
        -- 0x0003d500 SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x0003d504 SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x0003d508 SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x0003d50c SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0003d510 LW
        S.R8 = S.mem[(S.R18 + (12))] or 0
        -- 0x0003d514 LW
        S.R12 = S.mem[(S.R18 + (16))] or 0
        -- 0x0003d518 BLT
        do local a = S.R12; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d5f8 else S.pc = 0x3d51c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d4d0] = 19

EsoDoom.AotBlocks[0x3d510] = function(S)
        -- 0x0003d510 LW
        S.R8 = S.mem[(S.R18 + (12))] or 0
        -- 0x0003d514 LW
        S.R12 = S.mem[(S.R18 + (16))] or 0
        -- 0x0003d518 BLT
        do local a = S.R12; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d5f8 else S.pc = 0x3d51c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d510] = 3

EsoDoom.AotBlocks[0x3d51c] = function(S)
        -- 0x0003d51c LW
        S.R15 = S.mem[(S.R18 + (4))] or 0
        -- 0x0003d520 LW
        S.R14 = S.mem[(S.R3 + (400))] or 0
        -- 0x0003d524 BEQ
        if S.R15 == S.R14 then S.pc = 0x3d63c else S.pc = 0x3d528 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d51c] = 3

EsoDoom.AotBlocks[0x3d528] = function(S)
        -- 0x0003d528 LW
        S.R14 = S.mem[(S.R3 + (-44))] or 0
        -- 0x0003d52c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003d530 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003d534 LW
        S.R25 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003d538 LW
        S.R15 = S.mem[(S.R3 + (16))] or 0
        -- 0x0003d53c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003d540 ADD
        S.R25 = BitAnd((S.R25 + S.R15), 0xFFFFFFFF)
        -- 0x0003d544 ADDI
        S.R10 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0003d548 JAL
        S.R1 = 0x3d54c
        S.pc = 0x4a6ec
        return
end
EsoDoom.AotBlockInsnCounts[0x3d528] = 9

EsoDoom.AotBlocks[0x3d54c] = function(S)
        -- 0x0003d54c LW
        S.R14 = S.mem[(S.R18 + (0))] or 0
        -- 0x0003d550 LW
        S.R15 = S.mem[(S.R3 + (180))] or 0
        -- 0x0003d554 SW
        S.mem[(S.R3 + (20))] = S.R10
        -- 0x0003d558 SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x0003d55c BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3d564 else S.pc = 0x3d560 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d54c] = 5

EsoDoom.AotBlocks[0x3d560] = function(S)
        -- 0x0003d560 SUB
        S.R14 = BitAnd((S.R0 - S.R14), 0xFFFFFFFF)
        -- 0x0003d564 LW
        S.R15 = S.mem[(S.R18 + (8))] or 0
        -- 0x0003d568 LW
        S.R13 = S.mem[(S.R3 + (152))] or 0
        -- 0x0003d56c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 4), 0xFFFFFFFF)
        -- 0x0003d570 SW
        S.mem[(S.R3 + (236))] = S.R14
        -- 0x0003d574 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0003d578 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3d580 else S.pc = 0x3d57c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d560] = 7

EsoDoom.AotBlocks[0x3d564] = function(S)
        -- 0x0003d564 LW
        S.R15 = S.mem[(S.R18 + (8))] or 0
        -- 0x0003d568 LW
        S.R13 = S.mem[(S.R3 + (152))] or 0
        -- 0x0003d56c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 4), 0xFFFFFFFF)
        -- 0x0003d570 SW
        S.mem[(S.R3 + (236))] = S.R14
        -- 0x0003d574 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0003d578 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3d580 else S.pc = 0x3d57c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d564] = 6

EsoDoom.AotBlocks[0x3d57c] = function(S)
        -- 0x0003d57c ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003d580 ADDI
        S.R14 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0003d584 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3d58c else S.pc = 0x3d588 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d57c] = 3

EsoDoom.AotBlocks[0x3d580] = function(S)
        -- 0x0003d580 ADDI
        S.R14 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0003d584 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3d58c else S.pc = 0x3d588 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d580] = 2

EsoDoom.AotBlocks[0x3d588] = function(S)
        -- 0x0003d588 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0003d58c LW
        S.R24 = S.mem[(S.R18 + (16))] or 0
        -- 0x0003d590 ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003d594 SLLI
        S.R15 = BitAnd((S.R15 * 512), 0xFFFFFFFF)
        -- 0x0003d598 ADDI
        S.R14 = BitAnd((S.R24 + (1)), 0xFFFFFFFF)
        -- 0x0003d59c ADD
        S.R11 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0003d5a0 SB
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
        -- 0x0003d5a4 LW
        S.R9 = S.mem[(S.R18 + (12))] or 0
        -- 0x0003d5a8 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003d5ac ADD
        S.R8 = BitAnd((S.R18 + S.R9), 0xFFFFFFFF)
        -- 0x0003d5b0 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x0003d5b4 SW
        S.mem[(S.R3 + (240))] = S.R15
        -- 0x0003d5b8 SB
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
        -- 0x0003d5bc BLT
        do local a = S.R14; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d5ec else S.pc = 0x3d5c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d588] = 14

EsoDoom.AotBlocks[0x3d58c] = function(S)
        -- 0x0003d58c LW
        S.R24 = S.mem[(S.R18 + (16))] or 0
        -- 0x0003d590 ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003d594 SLLI
        S.R15 = BitAnd((S.R15 * 512), 0xFFFFFFFF)
        -- 0x0003d598 ADDI
        S.R14 = BitAnd((S.R24 + (1)), 0xFFFFFFFF)
        -- 0x0003d59c ADD
        S.R11 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0003d5a0 SB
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
        -- 0x0003d5a4 LW
        S.R9 = S.mem[(S.R18 + (12))] or 0
        -- 0x0003d5a8 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003d5ac ADD
        S.R8 = BitAnd((S.R18 + S.R9), 0xFFFFFFFF)
        -- 0x0003d5b0 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x0003d5b4 SW
        S.mem[(S.R3 + (240))] = S.R15
        -- 0x0003d5b8 SB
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
        -- 0x0003d5bc BLT
        do local a = S.R14; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d5ec else S.pc = 0x3d5c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d58c] = 13

EsoDoom.AotBlocks[0x3d5c0] = function(S)
        -- 0x0003d5c0 ADDI
        S.R8 = BitAnd((S.R8 + (20)), 0xFFFFFFFF)
        -- 0x0003d5c4 LBU
        do local a = S.R8 + (323); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003d5c8 LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003d5cc LBU
        do local a = S.R8 + (322); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003d5d0 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003d5d4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003d5d8 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0003d5dc JAL
        S.R1 = 0x3d5e0
        S.pc = 0x3d380
        return
end
EsoDoom.AotBlockInsnCounts[0x3d5c0] = 8

EsoDoom.AotBlocks[0x3d5c4] = function(S)
        -- 0x0003d5c4 LBU
        do local a = S.R8 + (323); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003d5c8 LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003d5cc LBU
        do local a = S.R8 + (322); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003d5d0 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003d5d4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003d5d8 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0003d5dc JAL
        S.R1 = 0x3d5e0
        S.pc = 0x3d380
        return
end
EsoDoom.AotBlockInsnCounts[0x3d5c4] = 7

EsoDoom.AotBlocks[0x3d5e0] = function(S)
        -- 0x0003d5e0 ADDI
        S.R15 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003d5e4 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0003d5e8 BGE
        do local a = S.R24; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3d5c4 else S.pc = 0x3d5ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d5e0] = 3

EsoDoom.AotBlocks[0x3d5ec] = function(S)
        -- 0x0003d5ec ADDI
        S.R10 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0003d5f0 JAL
        S.R1 = 0x3d5f4
        S.pc = 0x4a9ec
        return
end
EsoDoom.AotBlockInsnCounts[0x3d5ec] = 2

EsoDoom.AotBlocks[0x3d5f4] = function(S)
        -- 0x0003d5f4 LW
        S.R15 = S.mem[(S.R3 + (256))] or 0
        -- 0x0003d5f8 ADDI
        S.R18 = BitAnd((S.R18 + (664)), 0xFFFFFFFF)
        -- 0x0003d5fc BLTU
        if S.R18 < S.R15 then S.pc = 0x3d510 else S.pc = 0x3d600 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d5f4] = 3

EsoDoom.AotBlocks[0x3d5f8] = function(S)
        -- 0x0003d5f8 ADDI
        S.R18 = BitAnd((S.R18 + (664)), 0xFFFFFFFF)
        -- 0x0003d5fc BLTU
        if S.R18 < S.R15 then S.pc = 0x3d510 else S.pc = 0x3d600 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d5f8] = 2

EsoDoom.AotBlocks[0x3d600] = function(S)
        -- 0x0003d600 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x0003d604 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x0003d608 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x0003d60c LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x0003d610 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x0003d614 LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003d618 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x0003d61c LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x0003d620 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x0003d624 LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003d628 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0003d62c LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x0003d630 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x0003d634 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0003d638 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d600] = 15

EsoDoom.AotBlocks[0x3d628] = function(S)
        -- 0x0003d628 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0003d62c LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x0003d630 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x0003d634 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0003d638 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d628] = 5

EsoDoom.AotBlocks[0x3d63c] = function(S)
        -- 0x0003d63c LW
        S.R11 = S.mem[(S.R3 + (160))] or 0
        -- 0x0003d640 LW
        S.R15 = S.mem[(S.R3 + (444))] or 0
        -- 0x0003d644 LW
        S.R13 = S.mem[(S.R3 + (-64))] or 0
        -- 0x0003d648 SRA
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x0003d64c LW
        S.R14 = S.mem[(S.R3 + (392))] or 0
        -- 0x0003d650 SW
        S.mem[(S.R3 + (76))] = S.R15
        -- 0x0003d654 SW
        S.mem[(S.R3 + (92))] = S.R13
        -- 0x0003d658 SW
        S.mem[(S.R3 + (72))] = S.R14
        -- 0x0003d65c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003d660 ADD
        S.R9 = BitAnd((S.R18 + S.R8), 0xFFFFFFFF)
        -- 0x0003d664 SLLI
        S.R13 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x0003d668 ADDI
        S.R9 = BitAnd((S.R9 + (21)), 0xFFFFFFFF)
        -- 0x0003d66c ADD
        S.R25 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0003d670 LBU
        do local a = S.R9 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003d674 LBU
        do local a = S.R9 + (322); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003d678 SW
        S.mem[(S.R3 + (84))] = S.R14
        -- 0x0003d67c SW
        S.mem[(S.R3 + (80))] = S.R15
        -- 0x0003d680 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3d6a8 else S.pc = 0x3d684 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d63c] = 18

EsoDoom.AotBlocks[0x3d684] = function(S)
        -- 0x0003d684 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0003d688 BLT
        do local a = S.R12; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d5f4 else S.pc = 0x3d68c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d684] = 2

EsoDoom.AotBlocks[0x3d68c] = function(S)
        -- 0x0003d68c LBU
        do local a = S.R9 + (1); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003d690 LBU
        do local a = S.R9 + (323); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003d694 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0003d698 SW
        S.mem[(S.R3 + (84))] = S.R14
        -- 0x0003d69c SW
        S.mem[(S.R3 + (80))] = S.R15
        -- 0x0003d6a0 ADDI
        S.R25 = BitAnd((S.R25 + (4)), 0xFFFFFFFF)
        -- 0x0003d6a4 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d684 else S.pc = 0x3d6a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d68c] = 7

EsoDoom.AotBlocks[0x3d6a8] = function(S)
        -- 0x0003d6a8 LW
        S.R15 = S.mem[(S.R3 + (176))] or 0
        -- 0x0003d6ac LW
        S.R11 = S.mem[(S.R25 + (0))] or 0
        -- 0x0003d6b0 LW
        S.R10 = S.mem[(S.R3 + (396))] or 0
        -- 0x0003d6b4 SW
        S.mem[(S.R3 + (88))] = S.R8
        -- 0x0003d6b8 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0003d6bc SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 22), 0xFFFFFFFF)
        -- 0x0003d6c0 JAL
        S.R1 = 0x3d6c4
        S.pc = 0x3a484
        return
end
EsoDoom.AotBlockInsnCounts[0x3d6a8] = 7

EsoDoom.AotBlocks[0x3d6c4] = function(S)
        -- 0x0003d6c4 LW
        S.R15 = S.mem[(S.R3 + (148))] or 0
        -- 0x0003d6c8 SW
        S.mem[(S.R3 + (68))] = S.R10
        -- 0x0003d6cc JALR
        do local t = S.R15 + (0); S.R1 = 0x3d6d0; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d6c4] = 3

EsoDoom.AotBlocks[0x3d6e8] = function(S)
        -- 0x0003d6e8 LW
        S.R13 = S.mem[(S.R10 + (0))] or 0
        -- 0x0003d6ec LW
        S.R17 = S.mem[(S.R3 + (-48))] or 0
        -- 0x0003d6f0 LW
        S.R28 = S.mem[(S.R13 + (16))] or 0
        -- 0x0003d6f4 LW
        S.R16 = S.mem[(S.R13 + (24))] or 0
        -- 0x0003d6f8 LH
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
        -- 0x0003d6fc LW
        S.R7 = S.mem[(S.R3 + (152))] or 0
        -- 0x0003d700 SLLI
        S.R6 = BitAnd((S.R6 * 4), 0xFFFFFFFF)
        -- 0x0003d704 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x0003d708 LW
        S.R31 = S.mem[(S.R13 + (0))] or 0
        -- 0x0003d70c ADD
        S.R17 = BitAnd((S.R17 + S.R6), 0xFFFFFFFF)
        -- 0x0003d710 LW
        S.R30 = S.mem[(S.R13 + (4))] or 0
        -- 0x0003d714 SW
        S.mem[(S.R3 + (-80))] = S.R13
        -- 0x0003d718 SW
        S.mem[(S.R3 + (-92))] = S.R16
        -- 0x0003d71c ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0003d720 LW
        S.R11 = S.mem[(S.R17 + (0))] or 0
        -- 0x0003d724 LH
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
        -- 0x0003d728 LW
        S.R29 = S.mem[(S.R13 + (28))] or 0
        -- 0x0003d72c LW
        S.R5 = S.mem[(S.R31 + (4))] or 0
        -- 0x0003d730 LW
        S.R6 = S.mem[(S.R30 + (4))] or 0
        -- 0x0003d734 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0003d738 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 4), 0xFFFFFFFF)
        -- 0x0003d73c SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x0003d740 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x0003d744 SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x0003d748 SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x0003d74c SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x0003d750 SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x0003d754 SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x0003d758 SW
        S.mem[(S.R3 + (-96))] = S.R29
        -- 0x0003d75c ADD
        S.R14 = BitAnd((S.R14 + S.R7), 0xFFFFFFFF)
        -- 0x0003d760 BEQ
        if S.R5 == S.R6 then S.pc = 0x3d98c else S.pc = 0x3d764 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d6e8] = 31

EsoDoom.AotBlocks[0x3d764] = function(S)
        -- 0x0003d764 LW
        S.R17 = S.mem[(S.R31 + (0))] or 0
        -- 0x0003d768 LW
        S.R11 = S.mem[(S.R30 + (0))] or 0
        -- 0x0003d76c BEQ
        if S.R17 == S.R11 then S.pc = 0x3d924 else S.pc = 0x3d770 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d764] = 3

EsoDoom.AotBlocks[0x3d770] = function(S)
        -- 0x0003d770 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d92c else S.pc = 0x3d774 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d770] = 1

EsoDoom.AotBlocks[0x3d774] = function(S)
        -- 0x0003d774 ADDI
        S.R11 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0003d778 BLT
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d918 else S.pc = 0x3d77c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d774] = 2

EsoDoom.AotBlocks[0x3d77c] = function(S)
        -- 0x0003d77c SLLI
        S.R11 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0003d780 ADD
        S.R11 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x0003d784 LUI
        S.R14 = 0x4a1000
        -- 0x0003d788 SLLI
        S.R11 = BitAnd((S.R11 * 64), 0xFFFFFFFF)
        -- 0x0003d78c ADDI
        S.R14 = BitAnd((S.R14 + (1604)), 0xFFFFFFFF)
        -- 0x0003d790 ADD
        S.R11 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x0003d794 LW
        S.R14 = S.mem[(S.R10 + (4))] or 0
        -- 0x0003d798 LW
        S.R6 = S.mem[(S.R10 + (20))] or 0
        -- 0x0003d79c LW
        S.R13 = S.mem[(S.R13 + (20))] or 0
        -- 0x0003d7a0 SUB
        S.R14 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0003d7a4 MUL
        do local a = S.R14; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0003d7a8 LW
        S.R31 = S.mem[(S.R10 + (40))] or 0
        -- 0x0003d7ac LW
        S.R5 = S.mem[(S.R10 + (12))] or 0
        -- 0x0003d7b0 LW
        S.R30 = S.mem[(S.R10 + (36))] or 0
        -- 0x0003d7b4 LW
        S.R17 = S.mem[(S.R10 + (44))] or 0
        -- 0x0003d7b8 LHU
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
        -- 0x0003d7bc SW
        S.mem[(S.R3 + (416))] = S.R31
        -- 0x0003d7c0 ADD
        S.R14 = BitAnd((S.R14 + S.R5), 0xFFFFFFFF)
        -- 0x0003d7c4 SW
        S.mem[(S.R3 + (412))] = S.R30
        -- 0x0003d7c8 SW
        S.mem[(S.R3 + (264))] = S.R11
        -- 0x0003d7cc ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x10)
        -- 0x0003d7d0 SW
        S.mem[(S.R3 + (408))] = S.R14
        -- 0x0003d7d4 SW
        S.mem[(S.R3 + (328))] = S.R6
        -- 0x0003d7d8 SW
        S.mem[(S.R3 + (260))] = S.R17
        -- 0x0003d7dc LW
        S.R11 = S.mem[(S.R3 + (180))] or 0
        -- 0x0003d7e0 BEQ
        if S.R13 == S.R0 then S.pc = 0x3d974 else S.pc = 0x3d7e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d77c] = 26

EsoDoom.AotBlocks[0x3d794] = function(S)
        -- 0x0003d794 LW
        S.R14 = S.mem[(S.R10 + (4))] or 0
        -- 0x0003d798 LW
        S.R6 = S.mem[(S.R10 + (20))] or 0
        -- 0x0003d79c LW
        S.R13 = S.mem[(S.R13 + (20))] or 0
        -- 0x0003d7a0 SUB
        S.R14 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0003d7a4 MUL
        do local a = S.R14; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0003d7a8 LW
        S.R31 = S.mem[(S.R10 + (40))] or 0
        -- 0x0003d7ac LW
        S.R5 = S.mem[(S.R10 + (12))] or 0
        -- 0x0003d7b0 LW
        S.R30 = S.mem[(S.R10 + (36))] or 0
        -- 0x0003d7b4 LW
        S.R17 = S.mem[(S.R10 + (44))] or 0
        -- 0x0003d7b8 LHU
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
        -- 0x0003d7bc SW
        S.mem[(S.R3 + (416))] = S.R31
        -- 0x0003d7c0 ADD
        S.R14 = BitAnd((S.R14 + S.R5), 0xFFFFFFFF)
        -- 0x0003d7c4 SW
        S.mem[(S.R3 + (412))] = S.R30
        -- 0x0003d7c8 SW
        S.mem[(S.R3 + (264))] = S.R11
        -- 0x0003d7cc ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x10)
        -- 0x0003d7d0 SW
        S.mem[(S.R3 + (408))] = S.R14
        -- 0x0003d7d4 SW
        S.mem[(S.R3 + (328))] = S.R6
        -- 0x0003d7d8 SW
        S.mem[(S.R3 + (260))] = S.R17
        -- 0x0003d7dc LW
        S.R11 = S.mem[(S.R3 + (180))] or 0
        -- 0x0003d7e0 BEQ
        if S.R13 == S.R0 then S.pc = 0x3d974 else S.pc = 0x3d7e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d794] = 20

EsoDoom.AotBlocks[0x3d7e4] = function(S)
        -- 0x0003d7e4 LW
        S.R10 = S.mem[(S.R16 + (0))] or 0
        -- 0x0003d7e8 LW
        S.R13 = S.mem[(S.R29 + (0))] or 0
        -- 0x0003d7ec BGE
        do local a = S.R13; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3d7f4 else S.pc = 0x3d7f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d7e4] = 3

EsoDoom.AotBlocks[0x3d7f0] = function(S)
        -- 0x0003d7f0 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003d7f4 LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003d7f8 LW
        S.R10 = S.mem[(S.R3 + (-24))] or 0
        -- 0x0003d7fc SLLI
        S.R16 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x0003d800 SW
        S.mem[(S.R3 + (72))] = S.R13
        -- 0x0003d804 ADD
        S.R10 = BitAnd((S.R10 + S.R16), 0xFFFFFFFF)
        -- 0x0003d808 LW
        S.R10 = S.mem[(S.R10 + (0))] or 0
        -- 0x0003d80c ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0003d810 SUB
        S.R11 = BitAnd((S.R13 - S.R11), 0xFFFFFFFF)
        -- 0x0003d814 LW
        S.R13 = S.mem[(S.R28 + (4))] or 0
        -- 0x0003d818 LW
        S.R10 = S.mem[(S.R3 + (220))] or 0
        -- 0x0003d81c ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x0003d820 SW
        S.mem[(S.R3 + (72))] = S.R13
        -- 0x0003d824 BEQ
        if S.R10 == S.R0 then S.pc = 0x3d82c else S.pc = 0x3d828 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d7f0] = 14

EsoDoom.AotBlocks[0x3d7f4] = function(S)
        -- 0x0003d7f4 LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003d7f8 LW
        S.R10 = S.mem[(S.R3 + (-24))] or 0
        -- 0x0003d7fc SLLI
        S.R16 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x0003d800 SW
        S.mem[(S.R3 + (72))] = S.R13
        -- 0x0003d804 ADD
        S.R10 = BitAnd((S.R10 + S.R16), 0xFFFFFFFF)
        -- 0x0003d808 LW
        S.R10 = S.mem[(S.R10 + (0))] or 0
        -- 0x0003d80c ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0003d810 SUB
        S.R11 = BitAnd((S.R13 - S.R11), 0xFFFFFFFF)
        -- 0x0003d814 LW
        S.R13 = S.mem[(S.R28 + (4))] or 0
        -- 0x0003d818 LW
        S.R10 = S.mem[(S.R3 + (220))] or 0
        -- 0x0003d81c ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x0003d820 SW
        S.mem[(S.R3 + (72))] = S.R13
        -- 0x0003d824 BEQ
        if S.R10 == S.R0 then S.pc = 0x3d82c else S.pc = 0x3d828 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d7f4] = 13

EsoDoom.AotBlocks[0x3d814] = function(S)
        -- 0x0003d814 LW
        S.R13 = S.mem[(S.R28 + (4))] or 0
        -- 0x0003d818 LW
        S.R10 = S.mem[(S.R3 + (220))] or 0
        -- 0x0003d81c ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x0003d820 SW
        S.mem[(S.R3 + (72))] = S.R13
        -- 0x0003d824 BEQ
        if S.R10 == S.R0 then S.pc = 0x3d82c else S.pc = 0x3d828 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d814] = 5

EsoDoom.AotBlocks[0x3d828] = function(S)
        -- 0x0003d828 SW
        S.mem[(S.R3 + (92))] = S.R10
        -- 0x0003d82c SW
        S.mem[(S.R3 + (88))] = S.R15
        -- 0x0003d830 BLT
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d950 else S.pc = 0x3d834 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d828] = 3

EsoDoom.AotBlocks[0x3d82c] = function(S)
        -- 0x0003d82c SW
        S.mem[(S.R3 + (88))] = S.R15
        -- 0x0003d830 BLT
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d950 else S.pc = 0x3d834 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d82c] = 2

EsoDoom.AotBlocks[0x3d834] = function(S)
        -- 0x0003d834 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x0003d838 ADDI
        S.R9 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003d83c LUI
        S.R12 = 0x8000
        -- 0x0003d840 SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x0003d844 SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x0003d848 SW
        S.mem[(S.R2 + (40))] = S.R24
        -- 0x0003d84c SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x0003d850 SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x0003d854 ADDI
        S.R25 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0003d858 JAL
        S.pc = 0x3d8cc
        return
end
EsoDoom.AotBlockInsnCounts[0x3d834] = 10

EsoDoom.AotBlocks[0x3d85c] = function(S)
        -- 0x0003d85c JAL
        S.R1 = 0x3d860
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x3d85c] = 1

EsoDoom.AotBlocks[0x3d860] = function(S)
        -- 0x0003d860 SUB
        S.R15 = BitAnd((S.R21 - S.R10), 0xFFFFFFFF)
        -- 0x0003d864 SW
        S.mem[(S.R3 + (404))] = S.R15
        -- 0x0003d868 LW
        S.R15 = S.mem[(S.R3 + (408))] or 0
        -- 0x0003d86c ADDI
        S.R12 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003d870 LW
        S.R13 = S.mem[(S.R3 + (88))] or 0
        -- 0x0003d874 DIVU
        do local a = S.R12; local b = S.R15; local r
          if b == 0 then r = 0xFFFFFFFF
          else r = math.floor(a / b) end
          S.R15 = r end
        -- 0x0003d878 LW
        S.R14 = S.mem[(S.R3 + (260))] or 0
        -- 0x0003d87c SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0003d880 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003d884 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003d888 LH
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
        -- 0x0003d88c SW
        S.mem[(S.R3 + (76))] = S.R15
        -- 0x0003d890 JAL
        S.R1 = 0x3d894
        S.pc = 0x3a484
        return
end
EsoDoom.AotBlockInsnCounts[0x3d860] = 13

EsoDoom.AotBlocks[0x3d894] = function(S)
        -- 0x0003d894 ADDI
        S.R10 = BitAnd((S.R10 + (-3)), 0xFFFFFFFF)
        -- 0x0003d898 JAL
        S.R1 = 0x3d89c
        S.pc = 0x3ed00
        return
end
EsoDoom.AotBlockInsnCounts[0x3d894] = 2

EsoDoom.AotBlocks[0x3d89c] = function(S)
        -- 0x0003d89c LW
        S.R15 = S.mem[(S.R3 + (88))] or 0
        -- 0x0003d8a0 LW
        S.R17 = S.mem[(S.R3 + (260))] or 0
        -- 0x0003d8a4 LW
        S.R14 = S.mem[(S.R3 + (408))] or 0
        -- 0x0003d8a8 SLLI
        S.R13 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003d8ac ADD
        S.R13 = BitAnd((S.R17 + S.R13), 0xFFFFFFFF)
        -- 0x0003d8b0 LW
        S.R6 = S.mem[(S.R3 + (328))] or 0
        -- 0x0003d8b4 SH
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
        -- 0x0003d8b8 ADD
        S.R14 = BitAnd((S.R14 + S.R6), 0xFFFFFFFF)
        -- 0x0003d8bc ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003d8c0 SW
        S.mem[(S.R3 + (408))] = S.R14
        -- 0x0003d8c4 SW
        S.mem[(S.R3 + (88))] = S.R15
        -- 0x0003d8c8 BLT
        do local a = S.R9; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d938 else S.pc = 0x3d8cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d89c] = 12

EsoDoom.AotBlocks[0x3d8b8] = function(S)
        -- 0x0003d8b8 ADD
        S.R14 = BitAnd((S.R14 + S.R6), 0xFFFFFFFF)
        -- 0x0003d8bc ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003d8c0 SW
        S.mem[(S.R3 + (408))] = S.R14
        -- 0x0003d8c4 SW
        S.mem[(S.R3 + (88))] = S.R15
        -- 0x0003d8c8 BLT
        do local a = S.R9; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3d938 else S.pc = 0x3d8cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d8b8] = 5

EsoDoom.AotBlocks[0x3d8cc] = function(S)
        -- 0x0003d8cc SLLI
        S.R13 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003d8d0 ADD
        S.R13 = BitAnd((S.R17 + S.R13), 0xFFFFFFFF)
        -- 0x0003d8d4 LH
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
        -- 0x0003d8d8 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0003d8dc BEQ
        if S.R13 == S.R25 then S.pc = 0x3d8b8 else S.pc = 0x3d8e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d8cc] = 5

EsoDoom.AotBlocks[0x3d8e0] = function(S)
        -- 0x0003d8e0 LW
        S.R13 = S.mem[(S.R3 + (220))] or 0
        -- 0x0003d8e4 LW
        S.R10 = S.mem[(S.R3 + (72))] or 0
        -- 0x0003d8e8 LW
        S.R21 = S.mem[(S.R3 + (204))] or 0
        -- 0x0003d8ec BNE
        if S.R13 ~= S.R0 then S.pc = 0x3d85c else S.pc = 0x3d8f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d8e0] = 4

EsoDoom.AotBlocks[0x3d8f0] = function(S)
        -- 0x0003d8f0 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 12), 0xFFFFFFFF)
        -- 0x0003d8f4 ADDI
        S.R17 = BitAnd((S.R0 + (47)), 0xFFFFFFFF)
        -- 0x0003d8f8 LW
        S.R13 = S.mem[(S.R3 + (264))] or 0
        -- 0x0003d8fc BGEU
        if S.R17 >= S.R14 then S.pc = 0x3d904 else S.pc = 0x3d900 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d8f0] = 4

EsoDoom.AotBlocks[0x3d900] = function(S)
        -- 0x0003d900 ADDI
        S.R14 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0003d904 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0003d908 ADD
        S.R14 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0003d90c LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x0003d910 SW
        S.mem[(S.R3 + (92))] = S.R14
        -- 0x0003d914 JAL
        S.pc = 0x3d85c
        return
end
EsoDoom.AotBlockInsnCounts[0x3d900] = 6

EsoDoom.AotBlocks[0x3d904] = function(S)
        -- 0x0003d904 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0003d908 ADD
        S.R14 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0003d90c LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x0003d910 SW
        S.mem[(S.R3 + (92))] = S.R14
        -- 0x0003d914 JAL
        S.pc = 0x3d85c
        return
end
EsoDoom.AotBlockInsnCounts[0x3d904] = 5

EsoDoom.AotBlocks[0x3d910] = function(S)
        -- 0x0003d910 SW
        S.mem[(S.R3 + (92))] = S.R14
        -- 0x0003d914 JAL
        S.pc = 0x3d85c
        return
end
EsoDoom.AotBlockInsnCounts[0x3d910] = 2

EsoDoom.AotBlocks[0x3d918] = function(S)
        -- 0x0003d918 LUI
        S.R11 = 0x4a2000
        -- 0x0003d91c ADDI
        S.R11 = BitAnd((S.R11 + (388)), 0xFFFFFFFF)
        -- 0x0003d920 JAL
        S.pc = 0x3d794
        return
end
EsoDoom.AotBlockInsnCounts[0x3d918] = 3

EsoDoom.AotBlocks[0x3d924] = function(S)
        -- 0x0003d924 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0003d928 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3d774 else S.pc = 0x3d92c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d924] = 2

EsoDoom.AotBlocks[0x3d92c] = function(S)
        -- 0x0003d92c LUI
        S.R11 = 0x4a1000
        -- 0x0003d930 ADDI
        S.R11 = BitAnd((S.R11 + (1604)), 0xFFFFFFFF)
        -- 0x0003d934 JAL
        S.pc = 0x3d794
        return
end
EsoDoom.AotBlockInsnCounts[0x3d92c] = 3

EsoDoom.AotBlocks[0x3d938] = function(S)
        -- 0x0003d938 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x0003d93c LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x0003d940 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x0003d944 LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003d948 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x0003d94c LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x0003d950 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0003d954 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x0003d958 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x0003d95c LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x0003d960 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x0003d964 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x0003d968 LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003d96c ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0003d970 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d938] = 15

EsoDoom.AotBlocks[0x3d950] = function(S)
        -- 0x0003d950 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0003d954 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x0003d958 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x0003d95c LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x0003d960 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x0003d964 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x0003d968 LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003d96c ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0003d970 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d950] = 9

EsoDoom.AotBlocks[0x3d974] = function(S)
        -- 0x0003d974 LW
        S.R10 = S.mem[(S.R16 + (4))] or 0
        -- 0x0003d978 LW
        S.R13 = S.mem[(S.R29 + (4))] or 0
        -- 0x0003d97c BGE
        do local a = S.R10; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3d984 else S.pc = 0x3d980 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d974] = 3

EsoDoom.AotBlocks[0x3d980] = function(S)
        -- 0x0003d980 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003d984 SUB
        S.R11 = BitAnd((S.R13 - S.R11), 0xFFFFFFFF)
        -- 0x0003d988 JAL
        S.pc = 0x3d814
        return
end
EsoDoom.AotBlockInsnCounts[0x3d980] = 3

EsoDoom.AotBlocks[0x3d984] = function(S)
        -- 0x0003d984 SUB
        S.R11 = BitAnd((S.R13 - S.R11), 0xFFFFFFFF)
        -- 0x0003d988 JAL
        S.pc = 0x3d814
        return
end
EsoDoom.AotBlockInsnCounts[0x3d984] = 2

EsoDoom.AotBlocks[0x3d98c] = function(S)
        -- 0x0003d98c ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0003d990 JAL
        S.pc = 0x3d770
        return
end
EsoDoom.AotBlockInsnCounts[0x3d98c] = 2

EsoDoom.AotBlocks[0x3d994] = function(S)
        -- 0x0003d994 LW
        S.R15 = S.mem[(S.R3 + (352))] or 0
        -- 0x0003d998 LW
        S.R14 = S.mem[(S.R3 + (348))] or 0
        -- 0x0003d99c BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3dd54 else S.pc = 0x3d9a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d994] = 3

EsoDoom.AotBlocks[0x3d9a0] = function(S)
        -- 0x0003d9a0 ADDI
        S.R2 = BitAnd((S.R2 + (-96)), 0xFFFFFFFF)
        -- 0x0003d9a4 SW
        S.mem[(S.R2 + (72))] = S.R20
        -- 0x0003d9a8 SW
        S.mem[(S.R2 + (48))] = S.R26
        -- 0x0003d9ac LUI
        S.R20 = 0x1000
        -- 0x0003d9b0 SW
        S.mem[(S.R2 + (44))] = S.R27
        -- 0x0003d9b4 ADDI
        S.R13 = BitAnd((S.R20 + (-1)), 0xFFFFFFFF)
        -- 0x0003d9b8 SW
        S.mem[(S.R2 + (88))] = S.R8
        -- 0x0003d9bc SW
        S.mem[(S.R2 + (84))] = S.R9
        -- 0x0003d9c0 SW
        S.mem[(S.R2 + (64))] = S.R22
        -- 0x0003d9c4 LUI
        S.R14 = 0x4a2000
        -- 0x0003d9c8 LUI
        S.R22 = 0x78000
        -- 0x0003d9cc LW
        S.R8 = S.mem[(S.R3 + (280))] or 0
        -- 0x0003d9d0 LW
        S.R9 = S.mem[(S.R3 + (272))] or 0
        -- 0x0003d9d4 SW
        S.mem[(S.R2 + (80))] = S.R18
        -- 0x0003d9d8 SW
        S.mem[(S.R2 + (76))] = S.R19
        -- 0x0003d9dc LUI
        S.R18 = 0x4a8000
        -- 0x0003d9e0 LUI
        S.R19 = 0x4a8000
        -- 0x0003d9e4 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x0003d9e8 ADDI
        S.R14 = BitAnd((S.R14 + (580)), 0xFFFFFFFF)
        -- 0x0003d9ec ADDI
        S.R13 = BitAnd((S.R22 + (-1116)), 0xFFFFFFFF)
        -- 0x0003d9f0 SW
        S.mem[(S.R2 + (68))] = S.R21
        -- 0x0003d9f4 SW
        S.mem[(S.R2 + (60))] = S.R23
        -- 0x0003d9f8 SW
        S.mem[(S.R2 + (56))] = S.R24
        -- 0x0003d9fc SW
        S.mem[(S.R2 + (52))] = S.R25
        -- 0x0003da00 SW
        S.mem[(S.R2 + (92))] = S.R1
        -- 0x0003da04 ADDI
        S.R19 = BitAnd((S.R19 + (-248)), 0xFFFFFFFF)
        -- 0x0003da08 ADDI
        S.R18 = BitAnd((S.R18 + (392)), 0xFFFFFFFF)
        -- 0x0003da0c SW
        S.mem[(S.R2 + (20))] = S.R13
        -- 0x0003da10 SW
        S.mem[(S.R2 + (24))] = S.R14
        -- 0x0003da14 SLLI
        S.R14 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003da18 ADD
        S.R13 = BitAnd((S.R19 + S.R14), 0xFFFFFFFF)
        -- 0x0003da1c LH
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
        -- 0x0003da20 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003da24 ADD
        S.R8 = BitAnd((S.R8 + S.R13), 0xFFFFFFFF)
        -- 0x0003da28 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 12), 0xFFFFFFFF)
        -- 0x0003da2c BLT
        do local a = S.R11; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3da34 else S.pc = 0x3da30 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3d9a0] = 36

EsoDoom.AotBlocks[0x3da14] = function(S)
        -- 0x0003da14 SLLI
        S.R14 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003da18 ADD
        S.R13 = BitAnd((S.R19 + S.R14), 0xFFFFFFFF)
        -- 0x0003da1c LH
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
        -- 0x0003da20 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003da24 ADD
        S.R8 = BitAnd((S.R8 + S.R13), 0xFFFFFFFF)
        -- 0x0003da28 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 12), 0xFFFFFFFF)
        -- 0x0003da2c BLT
        do local a = S.R11; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3da34 else S.pc = 0x3da30 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3da14] = 7

EsoDoom.AotBlocks[0x3da30] = function(S)
        -- 0x0003da30 ADDI
        S.R8 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0003da34 LW
        S.R13 = S.mem[(S.R3 + (380))] or 0
        -- 0x0003da38 ADD
        S.R14 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0003da3c LH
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
        -- 0x0003da40 BEQ
        if S.R13 == S.R0 then S.pc = 0x3da68 else S.pc = 0x3da44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3da30] = 5

EsoDoom.AotBlocks[0x3da34] = function(S)
        -- 0x0003da34 LW
        S.R13 = S.mem[(S.R3 + (380))] or 0
        -- 0x0003da38 ADD
        S.R14 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0003da3c LH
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
        -- 0x0003da40 BEQ
        if S.R13 == S.R0 then S.pc = 0x3da68 else S.pc = 0x3da44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3da34] = 4

EsoDoom.AotBlocks[0x3da44] = function(S)
        -- 0x0003da44 ADDI
        S.R13 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x0003da48 ADDI
        S.R10 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0003da4c BLT
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3da54 else S.pc = 0x3da50 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3da44] = 3

EsoDoom.AotBlocks[0x3da50] = function(S)
        -- 0x0003da50 ADDI
        S.R13 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0003da54 BLT
        do local a = S.R13; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3da68 else S.pc = 0x3da58 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3da50] = 2

EsoDoom.AotBlocks[0x3da54] = function(S)
        -- 0x0003da54 BLT
        do local a = S.R13; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3da68 else S.pc = 0x3da58 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3da54] = 1

EsoDoom.AotBlocks[0x3da58] = function(S)
        -- 0x0003da58 LW
        S.R16 = S.mem[(S.R3 + (248))] or 0
        -- 0x0003da5c ADD
        S.R16 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x0003da60 SB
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
        -- 0x0003da64 SB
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
        -- 0x0003da68 SRAI
        S.R9 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 12), 0xFFFFFFFF)
        -- 0x0003da6c BLT
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3da74 else S.pc = 0x3da70 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3da58] = 6

EsoDoom.AotBlocks[0x3da68] = function(S)
        -- 0x0003da68 SRAI
        S.R9 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 12), 0xFFFFFFFF)
        -- 0x0003da6c BLT
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3da74 else S.pc = 0x3da70 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3da68] = 2

EsoDoom.AotBlocks[0x3da70] = function(S)
        -- 0x0003da70 ADDI
        S.R9 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0003da74 LW
        S.R13 = S.mem[(S.R3 + (384))] or 0
        -- 0x0003da78 BEQ
        if S.R13 == S.R0 then S.pc = 0x3daa0 else S.pc = 0x3da7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3da70] = 3

EsoDoom.AotBlocks[0x3da74] = function(S)
        -- 0x0003da74 LW
        S.R13 = S.mem[(S.R3 + (384))] or 0
        -- 0x0003da78 BEQ
        if S.R13 == S.R0 then S.pc = 0x3daa0 else S.pc = 0x3da7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3da74] = 2

EsoDoom.AotBlocks[0x3da7c] = function(S)
        -- 0x0003da7c ADDI
        S.R13 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0003da80 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0003da84 BLT
        do local a = S.R11; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3da8c else S.pc = 0x3da88 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3da7c] = 3

EsoDoom.AotBlocks[0x3da88] = function(S)
        -- 0x0003da88 ADDI
        S.R13 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0003da8c BLT
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3daa0 else S.pc = 0x3da90 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3da88] = 2

EsoDoom.AotBlocks[0x3da8c] = function(S)
        -- 0x0003da8c BLT
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3daa0 else S.pc = 0x3da90 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3da8c] = 1

EsoDoom.AotBlocks[0x3da90] = function(S)
        -- 0x0003da90 LW
        S.R11 = S.mem[(S.R3 + (252))] or 0
        -- 0x0003da94 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0003da98 SB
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
        -- 0x0003da9c SB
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
        -- 0x0003daa0 LW
        S.R14 = S.mem[(S.R3 + (388))] or 0
        -- 0x0003daa4 BNE
        if S.R14 ~= S.R0 then S.pc = 0x3dc4c else S.pc = 0x3daa8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3da90] = 6

EsoDoom.AotBlocks[0x3daa0] = function(S)
        -- 0x0003daa0 LW
        S.R14 = S.mem[(S.R3 + (388))] or 0
        -- 0x0003daa4 BNE
        if S.R14 ~= S.R0 then S.pc = 0x3dc4c else S.pc = 0x3daa8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3daa0] = 2

EsoDoom.AotBlocks[0x3daa8] = function(S)
        -- 0x0003daa8 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003daac LW
        S.R10 = S.mem[(S.R3 + (364))] or 0
        -- 0x0003dab0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x3dc08 else S.pc = 0x3dab4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3daa8] = 3

EsoDoom.AotBlocks[0x3daac] = function(S)
        -- 0x0003daac LW
        S.R10 = S.mem[(S.R3 + (364))] or 0
        -- 0x0003dab0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x3dc08 else S.pc = 0x3dab4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3daac] = 2

EsoDoom.AotBlocks[0x3dab4] = function(S)
        -- 0x0003dab4 LW
        S.R10 = S.mem[(S.R3 + (372))] or 0
        -- 0x0003dab8 BEQ
        if S.R10 == S.R0 then S.pc = 0x3dbec else S.pc = 0x3dabc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3dab4] = 2

EsoDoom.AotBlocks[0x3dabc] = function(S)
        -- 0x0003dabc LW
        S.R13 = S.mem[(S.R3 + (296))] or 0
        -- 0x0003dac0 LW
        S.R16 = S.mem[(S.R3 + (288))] or 0
        -- 0x0003dac4 SLLI
        S.R14 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003dac8 ADD
        S.R16 = BitAnd((S.R16 + S.R13), 0xFFFFFFFF)
        -- 0x0003dacc SW
        S.mem[(S.R3 + (296))] = S.R16
        -- 0x0003dad0 ADD
        S.R16 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0003dad4 LH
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
        -- 0x0003dad8 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 12), 0xFFFFFFFF)
        -- 0x0003dadc BLT
        do local a = S.R13; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3dae4 else S.pc = 0x3dae0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3dabc] = 9

EsoDoom.AotBlocks[0x3dae0] = function(S)
        -- 0x0003dae0 ADDI
        S.R13 = BitAnd((S.R16 + (-1)), 0xFFFFFFFF)
        -- 0x0003dae4 BGE
        do local a = S.R13; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3dd10 else S.pc = 0x3dae8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3dae0] = 2

EsoDoom.AotBlocks[0x3dae4] = function(S)
        -- 0x0003dae4 BGE
        do local a = S.R13; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3dd10 else S.pc = 0x3dae8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3dae4] = 1

EsoDoom.AotBlocks[0x3dae8] = function(S)
        -- 0x0003dae8 ADD
        S.R14 = BitAnd((S.R19 + S.R14), 0xFFFFFFFF)
        -- 0x0003daec ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x0003daf0 SH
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
        -- 0x0003daf4 LW
        S.R10 = S.mem[(S.R3 + (368))] or 0
        -- 0x0003daf8 BEQ
        if S.R10 == S.R0 then S.pc = 0x3dbd0 else S.pc = 0x3dafc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3dae8] = 5

EsoDoom.AotBlocks[0x3daf4] = function(S)
        -- 0x0003daf4 LW
        S.R10 = S.mem[(S.R3 + (368))] or 0
        -- 0x0003daf8 BEQ
        if S.R10 == S.R0 then S.pc = 0x3dbd0 else S.pc = 0x3dafc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3daf4] = 2

EsoDoom.AotBlocks[0x3dafc] = function(S)
        -- 0x0003dafc LW
        S.R8 = S.mem[(S.R3 + (292))] or 0
        -- 0x0003db00 LW
        S.R13 = S.mem[(S.R3 + (284))] or 0
        -- 0x0003db04 SLLI
        S.R14 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003db08 ADD
        S.R13 = BitAnd((S.R13 + S.R8), 0xFFFFFFFF)
        -- 0x0003db0c SW
        S.mem[(S.R3 + (292))] = S.R13
        -- 0x0003db10 LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003db14 ADD
        S.R13 = BitAnd((S.R19 + S.R14), 0xFFFFFFFF)
        -- 0x0003db18 LH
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
        -- 0x0003db1c ADD
        S.R8 = BitAnd((S.R8 + S.R16), 0xFFFFFFFF)
        -- 0x0003db20 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 12), 0xFFFFFFFF)
        -- 0x0003db24 BLT
        do local a = S.R13; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3db2c else S.pc = 0x3db28 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3dafc] = 11

EsoDoom.AotBlocks[0x3db28] = function(S)
        -- 0x0003db28 ADDI
        S.R8 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0003db2c BGE
        do local a = S.R9; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3dcd4 else S.pc = 0x3db30 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3db28] = 2

EsoDoom.AotBlocks[0x3db2c] = function(S)
        -- 0x0003db2c BGE
        do local a = S.R9; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3dcd4 else S.pc = 0x3db30 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3db2c] = 1

EsoDoom.AotBlocks[0x3db30] = function(S)
        -- 0x0003db30 ADD
        S.R14 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0003db34 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0003db38 SH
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
        -- 0x0003db3c LW
        S.R14 = S.mem[(S.R3 + (376))] or 0
        -- 0x0003db40 BEQ
        if S.R14 == S.R0 then S.pc = 0x3db54 else S.pc = 0x3db44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3db30] = 5

EsoDoom.AotBlocks[0x3db3c] = function(S)
        -- 0x0003db3c LW
        S.R14 = S.mem[(S.R3 + (376))] or 0
        -- 0x0003db40 BEQ
        if S.R14 == S.R0 then S.pc = 0x3db54 else S.pc = 0x3db44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3db3c] = 2

EsoDoom.AotBlocks[0x3db44] = function(S)
        -- 0x0003db44 LW
        S.R14 = S.mem[(S.R3 + (260))] or 0
        -- 0x0003db48 SLLI
        S.R13 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003db4c ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003db50 SH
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
        -- 0x0003db54 LW
        S.R14 = S.mem[(S.R3 + (332))] or 0
        -- 0x0003db58 LW
        S.R11 = S.mem[(S.R3 + (328))] or 0
        -- 0x0003db5c LW
        S.R8 = S.mem[(S.R3 + (280))] or 0
        -- 0x0003db60 LW
        S.R13 = S.mem[(S.R3 + (276))] or 0
        -- 0x0003db64 LW
        S.R9 = S.mem[(S.R3 + (272))] or 0
        -- 0x0003db68 ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x0003db6c LW
        S.R11 = S.mem[(S.R3 + (268))] or 0
        -- 0x0003db70 ADD
        S.R8 = BitAnd((S.R8 + S.R13), 0xFFFFFFFF)
        -- 0x0003db74 LW
        S.R13 = S.mem[(S.R3 + (348))] or 0
        -- 0x0003db78 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003db7c ADD
        S.R9 = BitAnd((S.R9 + S.R11), 0xFFFFFFFF)
        -- 0x0003db80 SW
        S.mem[(S.R3 + (352))] = S.R15
        -- 0x0003db84 SW
        S.mem[(S.R3 + (332))] = S.R14
        -- 0x0003db88 SW
        S.mem[(S.R3 + (280))] = S.R8
        -- 0x0003db8c SW
        S.mem[(S.R3 + (272))] = S.R9
        -- 0x0003db90 BLT
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3da14 else S.pc = 0x3db94 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3db44] = 20

EsoDoom.AotBlocks[0x3db54] = function(S)
        -- 0x0003db54 LW
        S.R14 = S.mem[(S.R3 + (332))] or 0
        -- 0x0003db58 LW
        S.R11 = S.mem[(S.R3 + (328))] or 0
        -- 0x0003db5c LW
        S.R8 = S.mem[(S.R3 + (280))] or 0
        -- 0x0003db60 LW
        S.R13 = S.mem[(S.R3 + (276))] or 0
        -- 0x0003db64 LW
        S.R9 = S.mem[(S.R3 + (272))] or 0
        -- 0x0003db68 ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x0003db6c LW
        S.R11 = S.mem[(S.R3 + (268))] or 0
        -- 0x0003db70 ADD
        S.R8 = BitAnd((S.R8 + S.R13), 0xFFFFFFFF)
        -- 0x0003db74 LW
        S.R13 = S.mem[(S.R3 + (348))] or 0
        -- 0x0003db78 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003db7c ADD
        S.R9 = BitAnd((S.R9 + S.R11), 0xFFFFFFFF)
        -- 0x0003db80 SW
        S.mem[(S.R3 + (352))] = S.R15
        -- 0x0003db84 SW
        S.mem[(S.R3 + (332))] = S.R14
        -- 0x0003db88 SW
        S.mem[(S.R3 + (280))] = S.R8
        -- 0x0003db8c SW
        S.mem[(S.R3 + (272))] = S.R9
        -- 0x0003db90 BLT
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3da14 else S.pc = 0x3db94 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3db54] = 16

EsoDoom.AotBlocks[0x3db94] = function(S)
        -- 0x0003db94 LW
        S.R1 = S.mem[(S.R2 + (92))] or 0
        -- 0x0003db98 LW
        S.R8 = S.mem[(S.R2 + (88))] or 0
        -- 0x0003db9c LW
        S.R9 = S.mem[(S.R2 + (84))] or 0
        -- 0x0003dba0 LW
        S.R18 = S.mem[(S.R2 + (80))] or 0
        -- 0x0003dba4 LW
        S.R19 = S.mem[(S.R2 + (76))] or 0
        -- 0x0003dba8 LW
        S.R20 = S.mem[(S.R2 + (72))] or 0
        -- 0x0003dbac LW
        S.R21 = S.mem[(S.R2 + (68))] or 0
        -- 0x0003dbb0 LW
        S.R22 = S.mem[(S.R2 + (64))] or 0
        -- 0x0003dbb4 LW
        S.R23 = S.mem[(S.R2 + (60))] or 0
        -- 0x0003dbb8 LW
        S.R24 = S.mem[(S.R2 + (56))] or 0
        -- 0x0003dbbc LW
        S.R25 = S.mem[(S.R2 + (52))] or 0
        -- 0x0003dbc0 LW
        S.R26 = S.mem[(S.R2 + (48))] or 0
        -- 0x0003dbc4 LW
        S.R27 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003dbc8 ADDI
        S.R2 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x0003dbcc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3db94] = 15

EsoDoom.AotBlocks[0x3dbd0] = function(S)
        -- 0x0003dbd0 LW
        S.R14 = S.mem[(S.R3 + (384))] or 0
        -- 0x0003dbd4 BEQ
        if S.R14 == S.R0 then S.pc = 0x3db3c else S.pc = 0x3dbd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3dbd0] = 2

EsoDoom.AotBlocks[0x3dbd8] = function(S)
        -- 0x0003dbd8 SLLI
        S.R14 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003dbdc ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0003dbe0 ADD
        S.R14 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0003dbe4 SH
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
        -- 0x0003dbe8 JAL
        S.pc = 0x3db3c
        return
end
EsoDoom.AotBlockInsnCounts[0x3dbd8] = 5

EsoDoom.AotBlocks[0x3dbec] = function(S)
        -- 0x0003dbec LW
        S.R14 = S.mem[(S.R3 + (380))] or 0
        -- 0x0003dbf0 BEQ
        if S.R14 == S.R0 then S.pc = 0x3daf4 else S.pc = 0x3dbf4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3dbec] = 2

EsoDoom.AotBlocks[0x3dbf4] = function(S)
        -- 0x0003dbf4 SLLI
        S.R14 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003dbf8 ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x0003dbfc ADD
        S.R14 = BitAnd((S.R19 + S.R14), 0xFFFFFFFF)
        -- 0x0003dc00 SH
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
        -- 0x0003dc04 JAL
        S.pc = 0x3daf4
        return
end
EsoDoom.AotBlockInsnCounts[0x3dbf4] = 5

EsoDoom.AotBlocks[0x3dc08] = function(S)
        -- 0x0003dc08 LW
        S.R14 = S.mem[(S.R3 + (324))] or 0
        -- 0x0003dc0c SW
        S.mem[(S.R3 + (72))] = S.R14
        -- 0x0003dc10 SW
        S.mem[(S.R3 + (84))] = S.R8
        -- 0x0003dc14 SW
        S.mem[(S.R3 + (80))] = S.R9
        -- 0x0003dc18 JAL
        S.R1 = 0x3dc1c
        S.pc = 0x3a484
        return
end
EsoDoom.AotBlockInsnCounts[0x3dc08] = 5

EsoDoom.AotBlocks[0x3dc1c] = function(S)
        -- 0x0003dc1c LW
        S.R15 = S.mem[(S.R3 + (148))] or 0
        -- 0x0003dc20 SW
        S.mem[(S.R3 + (68))] = S.R10
        -- 0x0003dc24 JALR
        do local t = S.R15 + (0); S.R1 = 0x3dc28; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3dc1c] = 3

EsoDoom.AotBlocks[0x3dc4c] = function(S)
        -- 0x0003dc4c LW
        S.R14 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003dc50 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003dc54 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003dc58 LW
        S.R14 = S.mem[(S.R3 + (344))] or 0
        -- 0x0003dc5c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003dc60 LW
        S.R11 = S.mem[(S.R3 + (336))] or 0
        -- 0x0003dc64 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0003dc68 LW
        S.R14 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003dc6c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 19), 0xFFFFFFFF)
        -- 0x0003dc70 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003dc74 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003dc78 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003dc7c LW
        S.R15 = S.mem[(S.R3 + (340))] or 0
        -- 0x0003dc80 SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x0003dc84 JAL
        S.R1 = 0x3dc88
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x3dc4c] = 15

EsoDoom.AotBlocks[0x3dc88] = function(S)
        -- 0x0003dc88 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003dc8c ADDI
        S.R14 = BitAnd((S.R0 + (47)), 0xFFFFFFFF)
        -- 0x0003dc90 SUB
        S.R11 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0003dc94 LW
        S.R10 = S.mem[(S.R3 + (332))] or 0
        -- 0x0003dc98 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x0003dc9c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 12), 0xFFFFFFFF)
        -- 0x0003dca0 BGEU
        if S.R14 >= S.R15 then S.pc = 0x3dca8 else S.pc = 0x3dca4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3dc88] = 7

EsoDoom.AotBlocks[0x3dca4] = function(S)
        -- 0x0003dca4 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0003dca8 LW
        S.R13 = S.mem[(S.R3 + (264))] or 0
        -- 0x0003dcac ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003dcb0 DIVU
        do local a = S.R14; local b = S.R10; local r
          if b == 0 then r = 0xFFFFFFFF
          else r = math.floor(a / b) end
          S.R14 = r end
        -- 0x0003dcb4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003dcb8 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0003dcbc LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003dcc0 LW
        S.R15 = S.mem[(S.R3 + (352))] or 0
        -- 0x0003dcc4 SW
        S.mem[(S.R3 + (92))] = S.R10
        -- 0x0003dcc8 SW
        S.mem[(S.R3 + (88))] = S.R15
        -- 0x0003dccc SW
        S.mem[(S.R3 + (76))] = S.R14
        -- 0x0003dcd0 JAL
        S.pc = 0x3daac
        return
end
EsoDoom.AotBlockInsnCounts[0x3dca4] = 12

EsoDoom.AotBlocks[0x3dca8] = function(S)
        -- 0x0003dca8 LW
        S.R13 = S.mem[(S.R3 + (264))] or 0
        -- 0x0003dcac ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003dcb0 DIVU
        do local a = S.R14; local b = S.R10; local r
          if b == 0 then r = 0xFFFFFFFF
          else r = math.floor(a / b) end
          S.R14 = r end
        -- 0x0003dcb4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003dcb8 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0003dcbc LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003dcc0 LW
        S.R15 = S.mem[(S.R3 + (352))] or 0
        -- 0x0003dcc4 SW
        S.mem[(S.R3 + (92))] = S.R10
        -- 0x0003dcc8 SW
        S.mem[(S.R3 + (88))] = S.R15
        -- 0x0003dccc SW
        S.mem[(S.R3 + (76))] = S.R14
        -- 0x0003dcd0 JAL
        S.pc = 0x3daac
        return
end
EsoDoom.AotBlockInsnCounts[0x3dca8] = 11

EsoDoom.AotBlocks[0x3dcd4] = function(S)
        -- 0x0003dcd4 LW
        S.R14 = S.mem[(S.R3 + (316))] or 0
        -- 0x0003dcd8 SW
        S.mem[(S.R2 + (16))] = S.R11
        -- 0x0003dcdc SW
        S.mem[(S.R3 + (72))] = S.R14
        -- 0x0003dce0 SW
        S.mem[(S.R3 + (84))] = S.R8
        -- 0x0003dce4 SW
        S.mem[(S.R3 + (80))] = S.R9
        -- 0x0003dce8 JAL
        S.R1 = 0x3dcec
        S.pc = 0x3a484
        return
end
EsoDoom.AotBlockInsnCounts[0x3dcd4] = 6

EsoDoom.AotBlocks[0x3dcec] = function(S)
        -- 0x0003dcec LW
        S.R15 = S.mem[(S.R3 + (148))] or 0
        -- 0x0003dcf0 SW
        S.mem[(S.R3 + (68))] = S.R10
        -- 0x0003dcf4 JALR
        do local t = S.R15 + (0); S.R1 = 0x3dcf8; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3dcec] = 3

EsoDoom.AotBlocks[0x3dd10] = function(S)
        -- 0x0003dd10 LW
        S.R14 = S.mem[(S.R3 + (320))] or 0
        -- 0x0003dd14 SW
        S.mem[(S.R2 + (28))] = S.R11
        -- 0x0003dd18 SW
        S.mem[(S.R3 + (72))] = S.R14
        -- 0x0003dd1c SW
        S.mem[(S.R3 + (80))] = S.R13
        -- 0x0003dd20 SW
        S.mem[(S.R2 + (16))] = S.R13
        -- 0x0003dd24 SW
        S.mem[(S.R3 + (84))] = S.R8
        -- 0x0003dd28 JAL
        S.R1 = 0x3dd2c
        S.pc = 0x3a484
        return
end
EsoDoom.AotBlockInsnCounts[0x3dd10] = 7

EsoDoom.AotBlocks[0x3dd2c] = function(S)
        -- 0x0003dd2c LW
        S.R15 = S.mem[(S.R3 + (148))] or 0
        -- 0x0003dd30 SW
        S.mem[(S.R3 + (68))] = S.R10
        -- 0x0003dd34 JALR
        do local t = S.R15 + (0); S.R1 = 0x3dd38; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3dd2c] = 3

EsoDoom.AotBlocks[0x3dd54] = function(S)
        -- 0x0003dd54 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3dd54] = 1

EsoDoom.AotBlocks[0x3dd58] = function(S)
        -- 0x0003dd58 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x0003dd5c SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x0003dd60 LW
        S.R14 = S.mem[(S.R3 + (-100))] or 0
        -- 0x0003dd64 LUI
        S.R15 = 0x49d000
        -- 0x0003dd68 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x0003dd6c ADDI
        S.R15 = BitAnd((S.R15 + (1796)), 0xFFFFFFFF)
        -- 0x0003dd70 BEQ
        if S.R14 == S.R15 then S.pc = 0x3e0f4 else S.pc = 0x3dd74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3dd58] = 7

EsoDoom.AotBlocks[0x3dd74] = function(S)
        -- 0x0003dd74 SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x0003dd78 LW
        S.R14 = S.mem[(S.R3 + (-80))] or 0
        -- 0x0003dd7c SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x0003dd80 LW
        S.R13 = S.mem[(S.R14 + (20))] or 0
        -- 0x0003dd84 LW
        S.R15 = S.mem[(S.R14 + (12))] or 0
        -- 0x0003dd88 LW
        S.R17 = S.mem[(S.R14 + (16))] or 0
        -- 0x0003dd8c LHU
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
        -- 0x0003dd90 LW
        S.R16 = S.mem[(S.R3 + (356))] or 0
        -- 0x0003dd94 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x0003dd98 ORI
        S.R12 = BitAnd(EsoDoom.BitOr(S.R12, 0x100), 0xFFFFFFFF)
        -- 0x0003dd9c SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x0003dda0 SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x0003dda4 SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x0003dda8 SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x0003ddac SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x0003ddb0 SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x0003ddb4 SW
        S.mem[(S.R2 + (40))] = S.R24
        -- 0x0003ddb8 SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x0003ddbc LUI
        S.R6 = 0x40000000
        -- 0x0003ddc0 ADD
        S.R15 = BitAnd((S.R15 + S.R6), 0xFFFFFFFF)
        -- 0x0003ddc4 SH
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
        -- 0x0003ddc8 SW
        S.mem[(S.R3 + (-88))] = S.R13
        -- 0x0003ddcc SW
        S.mem[(S.R3 + (360))] = S.R15
        -- 0x0003ddd0 SW
        S.mem[(S.R3 + (-84))] = S.R17
        -- 0x0003ddd4 SUB
        S.R15 = BitAnd((S.R15 - S.R16), 0xFFFFFFFF)
        -- 0x0003ddd8 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3e10c else S.pc = 0x3dddc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3dd74] = 26

EsoDoom.AotBlocks[0x3dddc] = function(S)
        -- 0x0003dddc LUI
        S.R13 = 0x40000000
        -- 0x0003dde0 BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3e104 else S.pc = 0x3dde4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3dddc] = 2

