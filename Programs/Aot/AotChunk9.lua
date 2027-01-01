-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x31704] = function(S)
        -- 0x00031704 LBU
        do local a = S.R8 + (143); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00031708 LBU
        do local a = S.R8 + (142); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003170c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00031710 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00031714 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00031718 SLLI
        S.R22 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0003171c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031720 SRAI
        S.R22 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R22, 16), 0xFFFFFFFF)
        -- 0x00031724 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00031728 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0003172c SB
        do local a = S.R2 + (15)
          local v = S.R22; local m = a % 4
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
        -- 0x00031730 JAL
        S.R1 = 0x31734
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x31704] = 12

EsoDoom.AotBlocks[0x31734] = function(S)
        -- 0x00031734 LW
        S.R14 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00031738 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R14), 0xFFFFFFFF)
        -- 0x0003173c BEQ
        if S.R10 == S.R0 then S.pc = 0x31a84 else S.pc = 0x31740 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31734] = 3

EsoDoom.AotBlocks[0x31740] = function(S)
        -- 0x00031740 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00031744 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031748 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R22, 8), 0xFFFFFFFF)
        -- 0x0003174c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00031750 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00031754 SB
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
        -- 0x00031758 JAL
        S.R1 = 0x3175c
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x31740] = 7

EsoDoom.AotBlocks[0x3175c] = function(S)
        -- 0x0003175c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00031760 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00031764 BEQ
        if S.R10 == S.R0 then S.pc = 0x3196c else S.pc = 0x31768 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3175c] = 3

EsoDoom.AotBlocks[0x31768] = function(S)
        -- 0x00031768 LBU
        do local a = S.R8 + (145); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003176c LBU
        do local a = S.R8 + (144); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00031770 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00031774 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00031778 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x0003177c SLLI
        S.R22 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00031780 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031784 SRAI
        S.R22 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R22, 16), 0xFFFFFFFF)
        -- 0x00031788 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003178c ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00031790 SB
        do local a = S.R2 + (15)
          local v = S.R22; local m = a % 4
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
        -- 0x00031794 JAL
        S.R1 = 0x31798
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x31768] = 12

EsoDoom.AotBlocks[0x31798] = function(S)
        -- 0x00031798 LW
        S.R14 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0003179c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R14), 0xFFFFFFFF)
        -- 0x000317a0 BEQ
        if S.R10 == S.R0 then S.pc = 0x31994 else S.pc = 0x317a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31798] = 3

EsoDoom.AotBlocks[0x317a4] = function(S)
        -- 0x000317a4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000317a8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000317ac SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R22, 8), 0xFFFFFFFF)
        -- 0x000317b0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000317b4 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000317b8 SB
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
        -- 0x000317bc JAL
        S.R1 = 0x317c0
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x317a4] = 7

EsoDoom.AotBlocks[0x317c0] = function(S)
        -- 0x000317c0 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000317c4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000317c8 BEQ
        if S.R10 == S.R0 then S.pc = 0x319bc else S.pc = 0x317cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x317c0] = 3

EsoDoom.AotBlocks[0x317cc] = function(S)
        -- 0x000317cc LBU
        do local a = S.R8 + (147); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000317d0 LBU
        do local a = S.R8 + (146); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000317d4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000317d8 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x000317dc OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x000317e0 SLLI
        S.R22 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000317e4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000317e8 SRAI
        S.R22 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R22, 16), 0xFFFFFFFF)
        -- 0x000317ec ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000317f0 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000317f4 SB
        do local a = S.R2 + (15)
          local v = S.R22; local m = a % 4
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
        -- 0x000317f8 JAL
        S.R1 = 0x317fc
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x317cc] = 12

EsoDoom.AotBlocks[0x317fc] = function(S)
        -- 0x000317fc LW
        S.R14 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00031800 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R14), 0xFFFFFFFF)
        -- 0x00031804 BEQ
        if S.R10 == S.R0 then S.pc = 0x319e4 else S.pc = 0x31808 end
        return
end
EsoDoom.AotBlockInsnCounts[0x317fc] = 3

EsoDoom.AotBlocks[0x31808] = function(S)
        -- 0x00031808 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0003180c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031810 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R22, 8), 0xFFFFFFFF)
        -- 0x00031814 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00031818 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0003181c SB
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
        -- 0x00031820 JAL
        S.R1 = 0x31824
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x31808] = 7

EsoDoom.AotBlocks[0x31824] = function(S)
        -- 0x00031824 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00031828 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0003182c BEQ
        if S.R10 == S.R0 then S.pc = 0x31a0c else S.pc = 0x31830 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31824] = 3

EsoDoom.AotBlocks[0x31830] = function(S)
        -- 0x00031830 LBU
        do local a = S.R8 + (149); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00031834 LBU
        do local a = S.R8 + (148); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00031838 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0003183c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00031840 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00031844 SLLI
        S.R22 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00031848 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003184c SRAI
        S.R22 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R22, 16), 0xFFFFFFFF)
        -- 0x00031850 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00031854 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00031858 SB
        do local a = S.R2 + (15)
          local v = S.R22; local m = a % 4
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
        -- 0x0003185c JAL
        S.R1 = 0x31860
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x31830] = 12

EsoDoom.AotBlocks[0x31860] = function(S)
        -- 0x00031860 LW
        S.R14 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00031864 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R14), 0xFFFFFFFF)
        -- 0x00031868 BEQ
        if S.R10 == S.R0 then S.pc = 0x31a34 else S.pc = 0x3186c end
        return
end
EsoDoom.AotBlockInsnCounts[0x31860] = 3

EsoDoom.AotBlocks[0x3186c] = function(S)
        -- 0x0003186c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00031870 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031874 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R22, 8), 0xFFFFFFFF)
        -- 0x00031878 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003187c ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00031880 SB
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
        -- 0x00031884 JAL
        S.R1 = 0x31888
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x3186c] = 7

EsoDoom.AotBlocks[0x31888] = function(S)
        -- 0x00031888 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0003188c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00031890 BEQ
        if S.R10 == S.R0 then S.pc = 0x31944 else S.pc = 0x31894 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31888] = 3

EsoDoom.AotBlocks[0x31894] = function(S)
        -- 0x00031894 LW
        S.R10 = S.mem[(S.R8 + (152))] or 0
        -- 0x00031898 JAL
        S.R1 = 0x3189c
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x31894] = 2

EsoDoom.AotBlocks[0x3189c] = function(S)
        -- 0x0003189c LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x000318a0 JAL
        S.pc = 0x3143c
        return
end
EsoDoom.AotBlockInsnCounts[0x3189c] = 2

EsoDoom.AotBlocks[0x318a4] = function(S)
        -- 0x000318a4 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000318a8 JAL
        S.R1 = 0x318ac
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x318a4] = 2

EsoDoom.AotBlocks[0x318ac] = function(S)
        -- 0x000318ac JAL
        S.pc = 0x31698
        return
end
EsoDoom.AotBlockInsnCounts[0x318ac] = 1

EsoDoom.AotBlocks[0x318b0] = function(S)
        -- 0x000318b0 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000318b4 LUI
        S.R10 = 0x69000
        -- 0x000318b8 ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x000318bc LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000318c0 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x000318c4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000318c8 JAL
        S.R1 = 0x318cc
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x318b0] = 7

EsoDoom.AotBlocks[0x318cc] = function(S)
        -- 0x000318cc ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000318d0 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x000318d4 JAL
        S.pc = 0x314f0
        return
end
EsoDoom.AotBlockInsnCounts[0x318cc] = 3

EsoDoom.AotBlocks[0x318d8] = function(S)
        -- 0x000318d8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000318dc LUI
        S.R10 = 0x69000
        -- 0x000318e0 ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x000318e4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000318e8 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x000318ec ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000318f0 JAL
        S.R1 = 0x318f4
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x318d8] = 7

EsoDoom.AotBlocks[0x318f4] = function(S)
        -- 0x000318f4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000318f8 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x000318fc JAL
        S.pc = 0x31548
        return
end
EsoDoom.AotBlockInsnCounts[0x318f4] = 3

EsoDoom.AotBlocks[0x31900] = function(S)
        -- 0x00031900 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00031904 LUI
        S.R10 = 0x69000
        -- 0x00031908 ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x0003190c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00031910 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00031914 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031918 JAL
        S.R1 = 0x3191c
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x31900] = 7

EsoDoom.AotBlocks[0x3191c] = function(S)
        -- 0x0003191c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00031920 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00031924 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031928 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0003192c LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00031930 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00031934 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00031938 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003193c ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00031940 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3191c] = 10

EsoDoom.AotBlocks[0x31944] = function(S)
        -- 0x00031944 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00031948 LUI
        S.R10 = 0x69000
        -- 0x0003194c ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x00031950 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00031954 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00031958 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003195c JAL
        S.R1 = 0x31960
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x31944] = 7

EsoDoom.AotBlocks[0x31960] = function(S)
        -- 0x00031960 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031964 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00031968 JAL
        S.pc = 0x31894
        return
end
EsoDoom.AotBlockInsnCounts[0x31960] = 3

EsoDoom.AotBlocks[0x31968] = function(S)
        -- 0x00031968 JAL
        S.pc = 0x31894
        return
end
EsoDoom.AotBlockInsnCounts[0x31968] = 1

EsoDoom.AotBlocks[0x3196c] = function(S)
        -- 0x0003196c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00031970 LUI
        S.R10 = 0x69000
        -- 0x00031974 ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x00031978 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0003197c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00031980 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031984 JAL
        S.R1 = 0x31988
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x3196c] = 7

EsoDoom.AotBlocks[0x31988] = function(S)
        -- 0x00031988 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003198c SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00031990 JAL
        S.pc = 0x31768
        return
end
EsoDoom.AotBlockInsnCounts[0x31988] = 3

EsoDoom.AotBlocks[0x31994] = function(S)
        -- 0x00031994 LW
        S.R14 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00031998 LUI
        S.R10 = 0x69000
        -- 0x0003199c ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x000319a0 LW
        S.R13 = S.mem[(S.R14 + (12))] or 0
        -- 0x000319a4 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x000319a8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000319ac JAL
        S.R1 = 0x319b0
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x31994] = 7

EsoDoom.AotBlocks[0x319b0] = function(S)
        -- 0x000319b0 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000319b4 SW
        S.mem[(S.R3 + (-276))] = S.R14
        -- 0x000319b8 JAL
        S.pc = 0x317a4
        return
end
EsoDoom.AotBlockInsnCounts[0x319b0] = 3

EsoDoom.AotBlocks[0x319bc] = function(S)
        -- 0x000319bc LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000319c0 LUI
        S.R10 = 0x69000
        -- 0x000319c4 ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x000319c8 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000319cc ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x000319d0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000319d4 JAL
        S.R1 = 0x319d8
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x319bc] = 7

EsoDoom.AotBlocks[0x319d8] = function(S)
        -- 0x000319d8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000319dc SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x000319e0 JAL
        S.pc = 0x317cc
        return
end
EsoDoom.AotBlockInsnCounts[0x319d8] = 3

EsoDoom.AotBlocks[0x319e4] = function(S)
        -- 0x000319e4 LW
        S.R14 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000319e8 LUI
        S.R10 = 0x69000
        -- 0x000319ec ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x000319f0 LW
        S.R13 = S.mem[(S.R14 + (12))] or 0
        -- 0x000319f4 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x000319f8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000319fc JAL
        S.R1 = 0x31a00
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x319e4] = 7

EsoDoom.AotBlocks[0x31a00] = function(S)
        -- 0x00031a00 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031a04 SW
        S.mem[(S.R3 + (-276))] = S.R14
        -- 0x00031a08 JAL
        S.pc = 0x31808
        return
end
EsoDoom.AotBlockInsnCounts[0x31a00] = 3

EsoDoom.AotBlocks[0x31a0c] = function(S)
        -- 0x00031a0c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00031a10 LUI
        S.R10 = 0x69000
        -- 0x00031a14 ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x00031a18 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00031a1c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00031a20 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031a24 JAL
        S.R1 = 0x31a28
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x31a0c] = 7

EsoDoom.AotBlocks[0x31a28] = function(S)
        -- 0x00031a28 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031a2c SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00031a30 JAL
        S.pc = 0x31830
        return
end
EsoDoom.AotBlockInsnCounts[0x31a28] = 3

EsoDoom.AotBlocks[0x31a34] = function(S)
        -- 0x00031a34 LW
        S.R14 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00031a38 LUI
        S.R10 = 0x69000
        -- 0x00031a3c ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x00031a40 LW
        S.R13 = S.mem[(S.R14 + (12))] or 0
        -- 0x00031a44 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00031a48 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031a4c JAL
        S.R1 = 0x31a50
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x31a34] = 7

EsoDoom.AotBlocks[0x31a50] = function(S)
        -- 0x00031a50 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031a54 SW
        S.mem[(S.R3 + (-276))] = S.R14
        -- 0x00031a58 JAL
        S.pc = 0x3186c
        return
end
EsoDoom.AotBlockInsnCounts[0x31a50] = 3

EsoDoom.AotBlocks[0x31a5c] = function(S)
        -- 0x00031a5c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00031a60 LUI
        S.R10 = 0x69000
        -- 0x00031a64 ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x00031a68 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00031a6c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00031a70 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031a74 JAL
        S.R1 = 0x31a78
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x31a5c] = 7

EsoDoom.AotBlocks[0x31a78] = function(S)
        -- 0x00031a78 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031a7c SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00031a80 JAL
        S.pc = 0x31704
        return
end
EsoDoom.AotBlockInsnCounts[0x31a78] = 3

EsoDoom.AotBlocks[0x31a84] = function(S)
        -- 0x00031a84 LW
        S.R14 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00031a88 LUI
        S.R10 = 0x69000
        -- 0x00031a8c ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x00031a90 LW
        S.R13 = S.mem[(S.R14 + (12))] or 0
        -- 0x00031a94 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00031a98 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031a9c JAL
        S.R1 = 0x31aa0
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x31a84] = 7

EsoDoom.AotBlocks[0x31aa0] = function(S)
        -- 0x00031aa0 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031aa4 SW
        S.mem[(S.R3 + (-276))] = S.R14
        -- 0x00031aa8 JAL
        S.pc = 0x31740
        return
end
EsoDoom.AotBlockInsnCounts[0x31aa0] = 3

EsoDoom.AotBlocks[0x31aac] = function(S)
        -- 0x00031aac LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00031ab0 LUI
        S.R10 = 0x69000
        -- 0x00031ab4 ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x00031ab8 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00031abc ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00031ac0 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00031ac4 JAL
        S.R1 = 0x31ac8
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x31aac] = 7

EsoDoom.AotBlocks[0x31ac8] = function(S)
        -- 0x00031ac8 SW
        S.mem[(S.R3 + (-276))] = S.R22
        -- 0x00031acc JAL
        S.pc = 0x314b8
        return
end
EsoDoom.AotBlockInsnCounts[0x31ac8] = 2

EsoDoom.AotBlocks[0x31ad0] = function(S)
        -- 0x00031ad0 LW
        S.R14 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00031ad4 LUI
        S.R10 = 0x69000
        -- 0x00031ad8 ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x00031adc LW
        S.R13 = S.mem[(S.R14 + (12))] or 0
        -- 0x00031ae0 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00031ae4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031ae8 JAL
        S.R1 = 0x31aec
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x31ad0] = 7

EsoDoom.AotBlocks[0x31aec] = function(S)
        -- 0x00031aec ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031af0 SW
        S.mem[(S.R3 + (-276))] = S.R14
        -- 0x00031af4 JAL
        S.pc = 0x316dc
        return
end
EsoDoom.AotBlockInsnCounts[0x31aec] = 3

EsoDoom.AotBlocks[0x31af8] = function(S)
        -- 0x00031af8 ADDI
        S.R20 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00031afc JAL
        S.pc = 0x31448
        return
end
EsoDoom.AotBlockInsnCounts[0x31af8] = 2

EsoDoom.AotBlocks[0x31b00] = function(S)
        -- 0x00031b00 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00031b04 LUI
        S.R10 = 0x69000
        -- 0x00031b08 ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x00031b0c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00031b10 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00031b14 JAL
        S.R1 = 0x31b18
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x31b00] = 6

EsoDoom.AotBlocks[0x31b18] = function(S)
        -- 0x00031b18 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031b1c SW
        S.mem[(S.R3 + (-276))] = S.R11
        -- 0x00031b20 JAL
        S.pc = 0x3151c
        return
end
EsoDoom.AotBlockInsnCounts[0x31b18] = 3

EsoDoom.AotBlocks[0x31b24] = function(S)
        -- 0x00031b24 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x00031b28 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x00031b2c LUI
        S.R9 = 0x49a000
        -- 0x00031b30 ADDI
        S.R9 = BitAnd((S.R9 + (1528)), 0xFFFFFFFF)
        -- 0x00031b34 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x00031b38 LW
        S.R8 = S.mem[(S.R9 + (4))] or 0
        -- 0x00031b3c SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x00031b40 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x00031b44 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x00031b48 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x00031b4c SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x00031b50 SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x00031b54 BEQ
        if S.R8 == S.R9 then S.pc = 0x31b78 else S.pc = 0x31b58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31b24] = 13

EsoDoom.AotBlocks[0x31b58] = function(S)
        -- 0x00031b58 LUI
        S.R18 = 0x2b000
        -- 0x00031b5c ADDI
        S.R18 = BitAnd((S.R18 + (-1920)), 0xFFFFFFFF)
        -- 0x00031b60 LW
        S.R15 = S.mem[(S.R8 + (8))] or 0
        -- 0x00031b64 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00031b68 LW
        S.R8 = S.mem[(S.R8 + (4))] or 0
        -- 0x00031b6c BEQ
        if S.R15 == S.R18 then S.pc = 0x31fc0 else S.pc = 0x31b70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31b58] = 6

EsoDoom.AotBlocks[0x31b60] = function(S)
        -- 0x00031b60 LW
        S.R15 = S.mem[(S.R8 + (8))] or 0
        -- 0x00031b64 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00031b68 LW
        S.R8 = S.mem[(S.R8 + (4))] or 0
        -- 0x00031b6c BEQ
        if S.R15 == S.R18 then S.pc = 0x31fc0 else S.pc = 0x31b70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31b60] = 4

EsoDoom.AotBlocks[0x31b70] = function(S)
        -- 0x00031b70 JAL
        S.R1 = 0x31b74
        S.pc = 0x4af28
        return
end
EsoDoom.AotBlockInsnCounts[0x31b70] = 1

EsoDoom.AotBlocks[0x31b74] = function(S)
        -- 0x00031b74 BNE
        if S.R8 ~= S.R9 then S.pc = 0x31b60 else S.pc = 0x31b78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31b74] = 1

EsoDoom.AotBlocks[0x31b78] = function(S)
        -- 0x00031b78 JAL
        S.R1 = 0x31b7c
        S.pc = 0x39000
        return
end
EsoDoom.AotBlockInsnCounts[0x31b78] = 1

EsoDoom.AotBlocks[0x31b7c] = function(S)
        -- 0x00031b7c LUI
        S.R15 = 0x6a000
        -- 0x00031b80 LUI
        S.R21 = 0x488000
        -- 0x00031b84 LUI
        S.R20 = 0x485000
        -- 0x00031b88 ADDI
        S.R23 = BitAnd((S.R15 + (-1872)), 0xFFFFFFFF)
        -- 0x00031b8c ADDI
        S.R21 = BitAnd((S.R21 + (-1456)), 0xFFFFFFFF)
        -- 0x00031b90 ADDI
        S.R20 = BitAnd((S.R20 + (-1772)), 0xFFFFFFFF)
        -- 0x00031b94 ADDI
        S.R19 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031b98 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00031b9c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031ba0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00031ba4 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00031ba8 JAL
        S.R1 = 0x31bac
        S.pc = 0x52848
        return
end
EsoDoom.AotBlockInsnCounts[0x31b7c] = 12

EsoDoom.AotBlocks[0x31b98] = function(S)
        -- 0x00031b98 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00031b9c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031ba0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00031ba4 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00031ba8 JAL
        S.R1 = 0x31bac
        S.pc = 0x52848
        return
end
EsoDoom.AotBlockInsnCounts[0x31b98] = 5

EsoDoom.AotBlocks[0x31bac] = function(S)
        -- 0x00031bac LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00031bb0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00031bb4 BEQ
        if S.R10 == S.R0 then S.pc = 0x32000 else S.pc = 0x31bb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31bac] = 3

EsoDoom.AotBlocks[0x31bb8] = function(S)
        -- 0x00031bb8 LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00031bbc BEQ
        if S.R11 == S.R0 then S.pc = 0x31fd8 else S.pc = 0x31bc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31bb8] = 2

EsoDoom.AotBlocks[0x31bc0] = function(S)
        -- 0x00031bc0 BNE
        if S.R11 ~= S.R19 then S.pc = 0x31fcc else S.pc = 0x31bc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31bc0] = 1

EsoDoom.AotBlocks[0x31bc4] = function(S)
        -- 0x00031bc4 LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00031bc8 SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x00031bcc JAL
        S.R1 = 0x31bd0
        S.pc = 0x52868
        return
end
EsoDoom.AotBlockInsnCounts[0x31bc4] = 3

EsoDoom.AotBlocks[0x31bd0] = function(S)
        -- 0x00031bd0 SUB
        S.R8 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x00031bd4 ANDI
        S.R8 = EsoDoom.BitAnd(S.R8, 0x3)
        -- 0x00031bd8 BEQ
        if S.R8 == S.R0 then S.pc = 0x31c4c else S.pc = 0x31bdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x31bd0] = 3

EsoDoom.AotBlocks[0x31bdc] = function(S)
        -- 0x00031bdc LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00031be0 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00031be4 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00031be8 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00031bec JAL
        S.R1 = 0x31bf0
        S.pc = 0x52848
        return
end
EsoDoom.AotBlockInsnCounts[0x31bdc] = 5

EsoDoom.AotBlocks[0x31bf0] = function(S)
        -- 0x00031bf0 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00031bf4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00031bf8 BEQ
        if S.R10 == S.R0 then S.pc = 0x3220c else S.pc = 0x31bfc end
        return
end
EsoDoom.AotBlockInsnCounts[0x31bf0] = 3

EsoDoom.AotBlocks[0x31bfc] = function(S)
        -- 0x00031bfc ADDI
        S.R22 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031c00 BEQ
        if S.R8 == S.R22 then S.pc = 0x31c4c else S.pc = 0x31c04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31bfc] = 2

EsoDoom.AotBlocks[0x31c04] = function(S)
        -- 0x00031c04 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00031c08 ADDI
        S.R12 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00031c0c ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00031c10 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00031c14 JAL
        S.R1 = 0x31c18
        S.pc = 0x52848
        return
end
EsoDoom.AotBlockInsnCounts[0x31c04] = 5

EsoDoom.AotBlocks[0x31c18] = function(S)
        -- 0x00031c18 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00031c1c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00031c20 BEQ
        if S.R10 == S.R0 then S.pc = 0x32030 else S.pc = 0x31c24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31c18] = 3

EsoDoom.AotBlocks[0x31c24] = function(S)
        -- 0x00031c24 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00031c28 BNE
        if S.R8 ~= S.R15 then S.pc = 0x31c4c else S.pc = 0x31c2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x31c24] = 2

EsoDoom.AotBlocks[0x31c2c] = function(S)
        -- 0x00031c2c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00031c30 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031c34 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00031c38 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00031c3c JAL
        S.R1 = 0x31c40
        S.pc = 0x52848
        return
end
EsoDoom.AotBlockInsnCounts[0x31c2c] = 5

EsoDoom.AotBlocks[0x31c40] = function(S)
        -- 0x00031c40 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00031c44 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00031c48 BEQ
        if S.R10 == S.R0 then S.pc = 0x32054 else S.pc = 0x31c4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x31c40] = 3

EsoDoom.AotBlocks[0x31c4c] = function(S)
        -- 0x00031c4c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00031c50 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00031c54 ADDI
        S.R10 = BitAnd((S.R0 + (156)), 0xFFFFFFFF)
        -- 0x00031c58 JAL
        S.R1 = 0x31c5c
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x31c4c] = 4

EsoDoom.AotBlocks[0x31c5c] = function(S)
        -- 0x00031c5c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00031c60 JAL
        S.R1 = 0x31c64
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x31c5c] = 2

EsoDoom.AotBlocks[0x31c64] = function(S)
        -- 0x00031c64 SW
        S.mem[(S.R8 + (0))] = S.R10
        -- 0x00031c68 JAL
        S.R1 = 0x31c6c
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x31c64] = 2

EsoDoom.AotBlocks[0x31c6c] = function(S)
        -- 0x00031c6c SW
        S.mem[(S.R8 + (4))] = S.R10
        -- 0x00031c70 JAL
        S.R1 = 0x31c74
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x31c6c] = 2

EsoDoom.AotBlocks[0x31c74] = function(S)
        -- 0x00031c74 SW
        S.mem[(S.R8 + (8))] = S.R10
        -- 0x00031c78 JAL
        S.R1 = 0x31c7c
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x31c74] = 2

EsoDoom.AotBlocks[0x31c7c] = function(S)
        -- 0x00031c7c SW
        S.mem[(S.R8 + (12))] = S.R10
        -- 0x00031c80 JAL
        S.R1 = 0x31c84
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x31c7c] = 2

EsoDoom.AotBlocks[0x31c84] = function(S)
        -- 0x00031c84 SW
        S.mem[(S.R8 + (16))] = S.R10
        -- 0x00031c88 JAL
        S.R1 = 0x31c8c
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x31c84] = 2

EsoDoom.AotBlocks[0x31c8c] = function(S)
        -- 0x00031c8c SW
        S.mem[(S.R8 + (20))] = S.R10
        -- 0x00031c90 JAL
        S.R1 = 0x31c94
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x31c8c] = 2

EsoDoom.AotBlocks[0x31c94] = function(S)
        -- 0x00031c94 SW
        S.mem[(S.R8 + (24))] = S.R10
        -- 0x00031c98 JAL
        S.R1 = 0x31c9c
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x31c94] = 2

EsoDoom.AotBlocks[0x31c9c] = function(S)
        -- 0x00031c9c SW
        S.mem[(S.R8 + (28))] = S.R10
        -- 0x00031ca0 JAL
        S.R1 = 0x31ca4
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x31c9c] = 2

EsoDoom.AotBlocks[0x31ca4] = function(S)
        -- 0x00031ca4 SW
        S.mem[(S.R8 + (32))] = S.R10
        -- 0x00031ca8 JAL
        S.R1 = 0x31cac
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x31ca4] = 2

EsoDoom.AotBlocks[0x31cac] = function(S)
        -- 0x00031cac SW
        S.mem[(S.R8 + (36))] = S.R10
        -- 0x00031cb0 JAL
        S.R1 = 0x31cb4
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x31cac] = 2

EsoDoom.AotBlocks[0x31cb4] = function(S)
        -- 0x00031cb4 SW
        S.mem[(S.R8 + (40))] = S.R10
        -- 0x00031cb8 JAL
        S.R1 = 0x31cbc
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x31cb4] = 2

EsoDoom.AotBlocks[0x31cbc] = function(S)
        -- 0x00031cbc SW
        S.mem[(S.R8 + (44))] = S.R10
        -- 0x00031cc0 JAL
        S.R1 = 0x31cc4
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x31cbc] = 2

EsoDoom.AotBlocks[0x31cc4] = function(S)
        -- 0x00031cc4 SW
        S.mem[(S.R8 + (48))] = S.R10
        -- 0x00031cc8 JAL
        S.R1 = 0x31ccc
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x31cc4] = 2

EsoDoom.AotBlocks[0x31ccc] = function(S)
        -- 0x00031ccc SW
        S.mem[(S.R8 + (52))] = S.R10
        -- 0x00031cd0 JAL
        S.R1 = 0x31cd4
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x31ccc] = 2

EsoDoom.AotBlocks[0x31cd4] = function(S)
        -- 0x00031cd4 SW
        S.mem[(S.R8 + (56))] = S.R10
        -- 0x00031cd8 JAL
        S.R1 = 0x31cdc
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x31cd4] = 2

EsoDoom.AotBlocks[0x31cdc] = function(S)
        -- 0x00031cdc SW
        S.mem[(S.R8 + (60))] = S.R10
        -- 0x00031ce0 JAL
        S.R1 = 0x31ce4
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x31cdc] = 2

EsoDoom.AotBlocks[0x31ce4] = function(S)
        -- 0x00031ce4 SW
        S.mem[(S.R8 + (64))] = S.R10
        -- 0x00031ce8 JAL
        S.R1 = 0x31cec
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x31ce4] = 2

EsoDoom.AotBlocks[0x31cec] = function(S)
        -- 0x00031cec SW
        S.mem[(S.R8 + (68))] = S.R10
        -- 0x00031cf0 JAL
        S.R1 = 0x31cf4
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x31cec] = 2

EsoDoom.AotBlocks[0x31cf4] = function(S)
        -- 0x00031cf4 SW
        S.mem[(S.R8 + (72))] = S.R10
        -- 0x00031cf8 JAL
        S.R1 = 0x31cfc
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x31cf4] = 2

EsoDoom.AotBlocks[0x31cfc] = function(S)
        -- 0x00031cfc SW
        S.mem[(S.R8 + (76))] = S.R10
        -- 0x00031d00 JAL
        S.R1 = 0x31d04
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x31cfc] = 2

EsoDoom.AotBlocks[0x31d04] = function(S)
        -- 0x00031d04 SW
        S.mem[(S.R8 + (80))] = S.R10
        -- 0x00031d08 JAL
        S.R1 = 0x31d0c
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x31d04] = 2

EsoDoom.AotBlocks[0x31d0c] = function(S)
        -- 0x00031d0c SW
        S.mem[(S.R8 + (84))] = S.R10
        -- 0x00031d10 JAL
        S.R1 = 0x31d14
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x31d0c] = 2

EsoDoom.AotBlocks[0x31d14] = function(S)
        -- 0x00031d14 SW
        S.mem[(S.R8 + (88))] = S.R10
        -- 0x00031d18 JAL
        S.R1 = 0x31d1c
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x31d14] = 2

EsoDoom.AotBlocks[0x31d1c] = function(S)
        -- 0x00031d1c SW
        S.mem[(S.R8 + (92))] = S.R10
        -- 0x00031d20 JAL
        S.R1 = 0x31d24
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x31d1c] = 2

EsoDoom.AotBlocks[0x31d24] = function(S)
        -- 0x00031d24 SW
        S.mem[(S.R8 + (96))] = S.R10
        -- 0x00031d28 JAL
        S.R1 = 0x31d2c
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x31d24] = 2

EsoDoom.AotBlocks[0x31d2c] = function(S)
        -- 0x00031d2c SLLI
        S.R15 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x00031d30 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00031d34 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00031d38 ADD
        S.R15 = BitAnd((S.R15 + S.R21), 0xFFFFFFFF)
        -- 0x00031d3c SW
        S.mem[(S.R8 + (100))] = S.R15
        -- 0x00031d40 JAL
        S.R1 = 0x31d44
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x31d2c] = 6

EsoDoom.AotBlocks[0x31d44] = function(S)
        -- 0x00031d44 SW
        S.mem[(S.R8 + (104))] = S.R10
        -- 0x00031d48 JAL
        S.R1 = 0x31d4c
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x31d44] = 2

EsoDoom.AotBlocks[0x31d4c] = function(S)
        -- 0x00031d4c SW
        S.mem[(S.R8 + (108))] = S.R10
        -- 0x00031d50 JAL
        S.R1 = 0x31d54
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x31d4c] = 2

EsoDoom.AotBlocks[0x31d54] = function(S)
        -- 0x00031d54 SW
        S.mem[(S.R8 + (112))] = S.R10
        -- 0x00031d58 JAL
        S.R1 = 0x31d5c
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x31d54] = 2

EsoDoom.AotBlocks[0x31d5c] = function(S)
        -- 0x00031d5c SW
        S.mem[(S.R8 + (116))] = S.R10
        -- 0x00031d60 JAL
        S.R1 = 0x31d64
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x31d5c] = 2

EsoDoom.AotBlocks[0x31d64] = function(S)
        -- 0x00031d64 SW
        S.mem[(S.R8 + (120))] = S.R10
        -- 0x00031d68 JAL
        S.R1 = 0x31d6c
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x31d64] = 2

EsoDoom.AotBlocks[0x31d6c] = function(S)
        -- 0x00031d6c SW
        S.mem[(S.R8 + (124))] = S.R10
        -- 0x00031d70 JAL
        S.R1 = 0x31d74
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x31d6c] = 2

EsoDoom.AotBlocks[0x31d74] = function(S)
        -- 0x00031d74 SW
        S.mem[(S.R8 + (128))] = S.R10
        -- 0x00031d78 JAL
        S.R1 = 0x31d7c
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x31d74] = 2

EsoDoom.AotBlocks[0x31d7c] = function(S)
        -- 0x00031d7c BGE
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x32028 else S.pc = 0x31d80 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x31d7c] = 1

EsoDoom.AotBlocks[0x31d80] = function(S)
        -- 0x00031d80 ADDI
        S.R10 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x00031d84 SLLI
        S.R15 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x00031d88 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00031d8c LUI
        S.R14 = 0x498000
        -- 0x00031d90 SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00031d94 ADDI
        S.R14 = BitAnd((S.R14 + (-172)), 0xFFFFFFFF)
        -- 0x00031d98 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00031d9c SW
        S.mem[(S.R8 + (132))] = S.R15
        -- 0x00031da0 SW
        S.mem[(S.R15 + (0))] = S.R8
        -- 0x00031da4 JAL
        S.R1 = 0x31da8
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x31d80] = 10

EsoDoom.AotBlocks[0x31da4] = function(S)
        -- 0x00031da4 JAL
        S.R1 = 0x31da8
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x31da4] = 1

EsoDoom.AotBlocks[0x31da8] = function(S)
        -- 0x00031da8 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00031dac ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031db0 SW
        S.mem[(S.R8 + (136))] = S.R10
        -- 0x00031db4 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00031db8 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00031dbc JAL
        S.R1 = 0x31dc0
        S.pc = 0x52848
        return
end
EsoDoom.AotBlockInsnCounts[0x31da8] = 6

EsoDoom.AotBlocks[0x31dc0] = function(S)
        -- 0x00031dc0 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00031dc4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00031dc8 BEQ
        if S.R10 == S.R0 then S.pc = 0x321e4 else S.pc = 0x31dcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x31dc0] = 3

EsoDoom.AotBlocks[0x31dcc] = function(S)
        -- 0x00031dcc LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00031dd0 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031dd4 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00031dd8 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00031ddc LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R22 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00031de0 JAL
        S.R1 = 0x31de4
        S.pc = 0x52848
        return
end
EsoDoom.AotBlockInsnCounts[0x31dcc] = 6

EsoDoom.AotBlocks[0x31de4] = function(S)
        -- 0x00031de4 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00031de8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00031dec BEQ
        if S.R10 == S.R0 then S.pc = 0x32194 else S.pc = 0x31df0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31de4] = 3

EsoDoom.AotBlocks[0x31df0] = function(S)
        -- 0x00031df0 LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00031df4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00031df8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031dfc SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00031e00 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 8), 0xFFFFFFFF)
        -- 0x00031e04 SB
        do local a = S.R8 + (141)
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
        -- 0x00031e08 SB
        do local a = S.R8 + (140)
          local v = S.R22; local m = a % 4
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
        -- 0x00031e0c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00031e10 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00031e14 JAL
        S.R1 = 0x31e18
        S.pc = 0x52848
        return
end
EsoDoom.AotBlockInsnCounts[0x31df0] = 10

EsoDoom.AotBlocks[0x31e18] = function(S)
        -- 0x00031e18 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00031e1c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00031e20 BEQ
        if S.R10 == S.R0 then S.pc = 0x321bc else S.pc = 0x31e24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31e18] = 3

EsoDoom.AotBlocks[0x31e24] = function(S)
        -- 0x00031e24 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00031e28 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031e2c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00031e30 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00031e34 LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R22 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00031e38 JAL
        S.R1 = 0x31e3c
        S.pc = 0x52848
        return
end
EsoDoom.AotBlockInsnCounts[0x31e24] = 6

EsoDoom.AotBlocks[0x31e3c] = function(S)
        -- 0x00031e3c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00031e40 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00031e44 BEQ
        if S.R10 == S.R0 then S.pc = 0x3207c else S.pc = 0x31e48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31e3c] = 3

EsoDoom.AotBlocks[0x31e48] = function(S)
        -- 0x00031e48 LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00031e4c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00031e50 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031e54 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00031e58 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 8), 0xFFFFFFFF)
        -- 0x00031e5c SB
        do local a = S.R8 + (143)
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
        -- 0x00031e60 SB
        do local a = S.R8 + (142)
          local v = S.R22; local m = a % 4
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
        -- 0x00031e64 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00031e68 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00031e6c JAL
        S.R1 = 0x31e70
        S.pc = 0x52848
        return
end
EsoDoom.AotBlockInsnCounts[0x31e48] = 10

EsoDoom.AotBlocks[0x31e70] = function(S)
        -- 0x00031e70 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00031e74 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00031e78 BEQ
        if S.R10 == S.R0 then S.pc = 0x320a4 else S.pc = 0x31e7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x31e70] = 3

EsoDoom.AotBlocks[0x31e7c] = function(S)
        -- 0x00031e7c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00031e80 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031e84 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00031e88 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00031e8c LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R22 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00031e90 JAL
        S.R1 = 0x31e94
        S.pc = 0x52848
        return
end
EsoDoom.AotBlockInsnCounts[0x31e7c] = 6

EsoDoom.AotBlocks[0x31e80] = function(S)
        -- 0x00031e80 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031e84 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00031e88 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00031e8c LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R22 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00031e90 JAL
        S.R1 = 0x31e94
        S.pc = 0x52848
        return
end
EsoDoom.AotBlockInsnCounts[0x31e80] = 5

EsoDoom.AotBlocks[0x31e94] = function(S)
        -- 0x00031e94 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00031e98 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00031e9c BEQ
        if S.R10 == S.R0 then S.pc = 0x320cc else S.pc = 0x31ea0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31e94] = 3

EsoDoom.AotBlocks[0x31ea0] = function(S)
        -- 0x00031ea0 LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00031ea4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00031ea8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031eac SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00031eb0 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 8), 0xFFFFFFFF)
        -- 0x00031eb4 SB
        do local a = S.R8 + (145)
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
        -- 0x00031eb8 SB
        do local a = S.R8 + (144)
          local v = S.R22; local m = a % 4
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
        -- 0x00031ebc ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00031ec0 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00031ec4 JAL
        S.R1 = 0x31ec8
        S.pc = 0x52848
        return
end
EsoDoom.AotBlockInsnCounts[0x31ea0] = 10

EsoDoom.AotBlocks[0x31ec8] = function(S)
        -- 0x00031ec8 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00031ecc OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00031ed0 BEQ
        if S.R10 == S.R0 then S.pc = 0x320f4 else S.pc = 0x31ed4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31ec8] = 3

EsoDoom.AotBlocks[0x31ed4] = function(S)
        -- 0x00031ed4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00031ed8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031edc ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00031ee0 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00031ee4 LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R22 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00031ee8 JAL
        S.R1 = 0x31eec
        S.pc = 0x52848
        return
end
EsoDoom.AotBlockInsnCounts[0x31ed4] = 6

EsoDoom.AotBlocks[0x31eec] = function(S)
        -- 0x00031eec LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00031ef0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00031ef4 BEQ
        if S.R10 == S.R0 then S.pc = 0x3211c else S.pc = 0x31ef8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31eec] = 3

EsoDoom.AotBlocks[0x31ef8] = function(S)
        -- 0x00031ef8 LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00031efc LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00031f00 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031f04 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00031f08 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 8), 0xFFFFFFFF)
        -- 0x00031f0c SB
        do local a = S.R8 + (147)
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
        -- 0x00031f10 SB
        do local a = S.R8 + (146)
          local v = S.R22; local m = a % 4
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
        -- 0x00031f14 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00031f18 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00031f1c JAL
        S.R1 = 0x31f20
        S.pc = 0x52848
        return
end
EsoDoom.AotBlockInsnCounts[0x31ef8] = 10

EsoDoom.AotBlocks[0x31f20] = function(S)
        -- 0x00031f20 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00031f24 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00031f28 BEQ
        if S.R10 == S.R0 then S.pc = 0x32144 else S.pc = 0x31f2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x31f20] = 3

EsoDoom.AotBlocks[0x31f2c] = function(S)
        -- 0x00031f2c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00031f30 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031f34 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00031f38 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00031f3c LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R22 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00031f40 JAL
        S.R1 = 0x31f44
        S.pc = 0x52848
        return
end
EsoDoom.AotBlockInsnCounts[0x31f2c] = 6

EsoDoom.AotBlocks[0x31f44] = function(S)
        -- 0x00031f44 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00031f48 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00031f4c BEQ
        if S.R10 == S.R0 then S.pc = 0x3216c else S.pc = 0x31f50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31f44] = 3

EsoDoom.AotBlocks[0x31f50] = function(S)
        -- 0x00031f50 LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00031f54 SB
        do local a = S.R8 + (148)
          local v = S.R22; local m = a % 4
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
        -- 0x00031f58 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00031f5c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 8), 0xFFFFFFFF)
        -- 0x00031f60 SB
        do local a = S.R8 + (149)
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
        -- 0x00031f64 JAL
        S.R1 = 0x31f68
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x31f50] = 6

EsoDoom.AotBlocks[0x31f68] = function(S)
        -- 0x00031f68 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00031f6c SW
        S.mem[(S.R8 + (120))] = S.R0
        -- 0x00031f70 SW
        S.mem[(S.R8 + (152))] = S.R0
        -- 0x00031f74 JAL
        S.R1 = 0x31f78
        S.pc = 0x28b60
        return
end
EsoDoom.AotBlockInsnCounts[0x31f68] = 4

EsoDoom.AotBlocks[0x31f78] = function(S)
        -- 0x00031f78 LW
        S.R15 = S.mem[(S.R8 + (88))] or 0
        -- 0x00031f7c ADDI
        S.R14 = BitAnd((S.R0 + (92)), 0xFFFFFFFF)
        -- 0x00031f80 LW
        S.R13 = S.mem[(S.R8 + (52))] or 0
        -- 0x00031f84 MUL
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00031f88 LUI
        S.R14 = 0x2b000
        -- 0x00031f8c LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00031f90 ADDI
        S.R14 = BitAnd((S.R14 + (-1920)), 0xFFFFFFFF)
        -- 0x00031f94 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00031f98 LW
        S.R12 = S.mem[(S.R13 + (0))] or 0
        -- 0x00031f9c LW
        S.R13 = S.mem[(S.R13 + (4))] or 0
        -- 0x00031fa0 SW
        S.mem[(S.R8 + (8))] = S.R14
        -- 0x00031fa4 SW
        S.mem[(S.R8 + (56))] = S.R12
        -- 0x00031fa8 SW
        S.mem[(S.R8 + (60))] = S.R13
        -- 0x00031fac ADD
        S.R15 = BitAnd((S.R15 + S.R20), 0xFFFFFFFF)
        -- 0x00031fb0 SW
        S.mem[(S.R8 + (92))] = S.R15
        -- 0x00031fb4 JAL
        S.R1 = 0x31fb8
        S.pc = 0x39014
        return
end
EsoDoom.AotBlockInsnCounts[0x31f78] = 16

EsoDoom.AotBlocks[0x31fb8] = function(S)
        -- 0x00031fb8 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00031fbc JAL
        S.pc = 0x31b98
        return
end
EsoDoom.AotBlockInsnCounts[0x31fb8] = 2

EsoDoom.AotBlocks[0x31fc0] = function(S)
        -- 0x00031fc0 JAL
        S.R1 = 0x31fc4
        S.pc = 0x29bcc
        return
end
EsoDoom.AotBlockInsnCounts[0x31fc0] = 1

EsoDoom.AotBlocks[0x31fc4] = function(S)
        -- 0x00031fc4 BNE
        if S.R8 ~= S.R9 then S.pc = 0x31b60 else S.pc = 0x31fc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31fc4] = 1

EsoDoom.AotBlocks[0x31fc8] = function(S)
        -- 0x00031fc8 JAL
        S.pc = 0x31b78
        return
end
EsoDoom.AotBlockInsnCounts[0x31fc8] = 1

EsoDoom.AotBlocks[0x31fcc] = function(S)
        -- 0x00031fcc ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00031fd0 JAL
        S.R1 = 0x31fd4
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x31fcc] = 2

EsoDoom.AotBlocks[0x31fd4] = function(S)
        -- 0x00031fd4 JAL
        S.pc = 0x31b98
        return
end
EsoDoom.AotBlockInsnCounts[0x31fd4] = 1

EsoDoom.AotBlocks[0x31fd8] = function(S)
        -- 0x00031fd8 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00031fdc LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00031fe0 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00031fe4 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00031fe8 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00031fec LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00031ff0 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00031ff4 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00031ff8 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00031ffc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31fd8] = 10

EsoDoom.AotBlocks[0x32000] = function(S)
        -- 0x00032000 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032004 LUI
        S.R10 = 0x6a000
        -- 0x00032008 ADDI
        S.R10 = BitAnd((S.R10 + (-2004)), 0xFFFFFFFF)
        -- 0x0003200c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032010 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00032014 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032018 JAL
        S.R1 = 0x3201c
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32000] = 7

EsoDoom.AotBlocks[0x3201c] = function(S)
        -- 0x0003201c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032020 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032024 JAL
        S.pc = 0x31bb8
        return
end
EsoDoom.AotBlockInsnCounts[0x3201c] = 3

EsoDoom.AotBlocks[0x32028] = function(S)
        -- 0x00032028 SW
        S.mem[(S.R8 + (132))] = S.R0
        -- 0x0003202c JAL
        S.pc = 0x31da4
        return
end
EsoDoom.AotBlockInsnCounts[0x32028] = 2

EsoDoom.AotBlocks[0x32030] = function(S)
        -- 0x00032030 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032034 LUI
        S.R10 = 0x6a000
        -- 0x00032038 ADDI
        S.R10 = BitAnd((S.R10 + (-2004)), 0xFFFFFFFF)
        -- 0x0003203c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032040 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00032044 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00032048 JAL
        S.R1 = 0x3204c
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32030] = 7

EsoDoom.AotBlocks[0x3204c] = function(S)
        -- 0x0003204c SW
        S.mem[(S.R3 + (-276))] = S.R22
        -- 0x00032050 JAL
        S.pc = 0x31c24
        return
end
EsoDoom.AotBlockInsnCounts[0x3204c] = 2

EsoDoom.AotBlocks[0x32054] = function(S)
        -- 0x00032054 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032058 LUI
        S.R10 = 0x6a000
        -- 0x0003205c ADDI
        S.R10 = BitAnd((S.R10 + (-2004)), 0xFFFFFFFF)
        -- 0x00032060 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032064 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00032068 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003206c JAL
        S.R1 = 0x32070
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32054] = 7

EsoDoom.AotBlocks[0x32070] = function(S)
        -- 0x00032070 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032074 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032078 JAL
        S.pc = 0x31c4c
        return
end
EsoDoom.AotBlockInsnCounts[0x32070] = 3

EsoDoom.AotBlocks[0x3207c] = function(S)
        -- 0x0003207c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032080 LUI
        S.R10 = 0x6a000
        -- 0x00032084 ADDI
        S.R10 = BitAnd((S.R10 + (-2004)), 0xFFFFFFFF)
        -- 0x00032088 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0003208c ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00032090 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032094 JAL
        S.R1 = 0x32098
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x3207c] = 7

EsoDoom.AotBlocks[0x32098] = function(S)
        -- 0x00032098 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003209c SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x000320a0 JAL
        S.pc = 0x31e48
        return
end
EsoDoom.AotBlockInsnCounts[0x32098] = 3

EsoDoom.AotBlocks[0x3209c] = function(S)
        -- 0x0003209c SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x000320a0 JAL
        S.pc = 0x31e48
        return
end
EsoDoom.AotBlockInsnCounts[0x3209c] = 2

EsoDoom.AotBlocks[0x320a4] = function(S)
        -- 0x000320a4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000320a8 LUI
        S.R10 = 0x6a000
        -- 0x000320ac ADDI
        S.R10 = BitAnd((S.R10 + (-2004)), 0xFFFFFFFF)
        -- 0x000320b0 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000320b4 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x000320b8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000320bc JAL
        S.R1 = 0x320c0
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x320a4] = 7

EsoDoom.AotBlocks[0x320c0] = function(S)
        -- 0x000320c0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000320c4 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x000320c8 JAL
        S.pc = 0x31e7c
        return
end
EsoDoom.AotBlockInsnCounts[0x320c0] = 3

EsoDoom.AotBlocks[0x320cc] = function(S)
        -- 0x000320cc LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000320d0 LUI
        S.R10 = 0x6a000
        -- 0x000320d4 ADDI
        S.R10 = BitAnd((S.R10 + (-2004)), 0xFFFFFFFF)
        -- 0x000320d8 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000320dc ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x000320e0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000320e4 JAL
        S.R1 = 0x320e8
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x320cc] = 7

EsoDoom.AotBlocks[0x320e8] = function(S)
        -- 0x000320e8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000320ec SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x000320f0 JAL
        S.pc = 0x31ea0
        return
end
EsoDoom.AotBlockInsnCounts[0x320e8] = 3

EsoDoom.AotBlocks[0x320f4] = function(S)
        -- 0x000320f4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000320f8 LUI
        S.R10 = 0x6a000
        -- 0x000320fc ADDI
        S.R10 = BitAnd((S.R10 + (-2004)), 0xFFFFFFFF)
        -- 0x00032100 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032104 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00032108 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003210c JAL
        S.R1 = 0x32110
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x320f4] = 7

EsoDoom.AotBlocks[0x32110] = function(S)
        -- 0x00032110 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032114 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032118 JAL
        S.pc = 0x31ed4
        return
end
EsoDoom.AotBlockInsnCounts[0x32110] = 3

EsoDoom.AotBlocks[0x3211c] = function(S)
        -- 0x0003211c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032120 LUI
        S.R10 = 0x6a000
        -- 0x00032124 ADDI
        S.R10 = BitAnd((S.R10 + (-2004)), 0xFFFFFFFF)
        -- 0x00032128 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0003212c ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00032130 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032134 JAL
        S.R1 = 0x32138
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x3211c] = 7

EsoDoom.AotBlocks[0x32138] = function(S)
        -- 0x00032138 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003213c SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032140 JAL
        S.pc = 0x31ef8
        return
end
EsoDoom.AotBlockInsnCounts[0x32138] = 3

EsoDoom.AotBlocks[0x32144] = function(S)
        -- 0x00032144 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032148 LUI
        S.R10 = 0x6a000
        -- 0x0003214c ADDI
        S.R10 = BitAnd((S.R10 + (-2004)), 0xFFFFFFFF)
        -- 0x00032150 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032154 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00032158 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003215c JAL
        S.R1 = 0x32160
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32144] = 7

EsoDoom.AotBlocks[0x32160] = function(S)
        -- 0x00032160 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032164 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032168 JAL
        S.pc = 0x31f2c
        return
end
EsoDoom.AotBlockInsnCounts[0x32160] = 3

EsoDoom.AotBlocks[0x3216c] = function(S)
        -- 0x0003216c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032170 LUI
        S.R10 = 0x6a000
        -- 0x00032174 ADDI
        S.R10 = BitAnd((S.R10 + (-2004)), 0xFFFFFFFF)
        -- 0x00032178 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0003217c ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00032180 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032184 JAL
        S.R1 = 0x32188
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x3216c] = 7

EsoDoom.AotBlocks[0x32188] = function(S)
        -- 0x00032188 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003218c SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032190 JAL
        S.pc = 0x31f50
        return
end
EsoDoom.AotBlockInsnCounts[0x32188] = 3

EsoDoom.AotBlocks[0x32194] = function(S)
        -- 0x00032194 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032198 LUI
        S.R10 = 0x6a000
        -- 0x0003219c ADDI
        S.R10 = BitAnd((S.R10 + (-2004)), 0xFFFFFFFF)
        -- 0x000321a0 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000321a4 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x000321a8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000321ac JAL
        S.R1 = 0x321b0
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32194] = 7

EsoDoom.AotBlocks[0x321b0] = function(S)
        -- 0x000321b0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000321b4 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x000321b8 JAL
        S.pc = 0x31df0
        return
end
EsoDoom.AotBlockInsnCounts[0x321b0] = 3

EsoDoom.AotBlocks[0x321bc] = function(S)
        -- 0x000321bc LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000321c0 LUI
        S.R10 = 0x6a000
        -- 0x000321c4 ADDI
        S.R10 = BitAnd((S.R10 + (-2004)), 0xFFFFFFFF)
        -- 0x000321c8 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000321cc ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x000321d0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000321d4 JAL
        S.R1 = 0x321d8
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x321bc] = 7

EsoDoom.AotBlocks[0x321d8] = function(S)
        -- 0x000321d8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000321dc SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x000321e0 JAL
        S.pc = 0x31e24
        return
end
EsoDoom.AotBlockInsnCounts[0x321d8] = 3

EsoDoom.AotBlocks[0x321e4] = function(S)
        -- 0x000321e4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000321e8 LUI
        S.R10 = 0x6a000
        -- 0x000321ec ADDI
        S.R10 = BitAnd((S.R10 + (-2004)), 0xFFFFFFFF)
        -- 0x000321f0 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000321f4 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x000321f8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000321fc JAL
        S.R1 = 0x32200
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x321e4] = 7

EsoDoom.AotBlocks[0x32200] = function(S)
        -- 0x00032200 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032204 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032208 JAL
        S.pc = 0x31dcc
        return
end
EsoDoom.AotBlockInsnCounts[0x32200] = 3

EsoDoom.AotBlocks[0x3220c] = function(S)
        -- 0x0003220c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032210 LUI
        S.R10 = 0x6a000
        -- 0x00032214 ADDI
        S.R10 = BitAnd((S.R10 + (-2004)), 0xFFFFFFFF)
        -- 0x00032218 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0003221c ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00032220 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00032224 JAL
        S.R1 = 0x32228
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x3220c] = 7

EsoDoom.AotBlocks[0x32228] = function(S)
        -- 0x00032228 SW
        S.mem[(S.R3 + (-276))] = S.R19
        -- 0x0003222c JAL
        S.pc = 0x31bfc
        return
end
EsoDoom.AotBlockInsnCounts[0x32228] = 2

EsoDoom.AotBlocks[0x32230] = function(S)
        -- 0x00032230 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x00032234 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x00032238 LUI
        S.R20 = 0x49a000
        -- 0x0003223c ADDI
        S.R20 = BitAnd((S.R20 + (1528)), 0xFFFFFFFF)
        -- 0x00032240 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x00032244 LW
        S.R8 = S.mem[(S.R20 + (4))] or 0
        -- 0x00032248 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x0003224c SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x00032250 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x00032254 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x00032258 BEQ
        if S.R8 == S.R20 then S.pc = 0x32ce8 else S.pc = 0x3225c end
        return
end
EsoDoom.AotBlockInsnCounts[0x32230] = 11

EsoDoom.AotBlocks[0x3225c] = function(S)
        -- 0x0003225c SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x00032260 SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x00032264 SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x00032268 LUI
        S.R21 = 0x1f000
        -- 0x0003226c LUI
        S.R22 = 0x20000
        -- 0x00032270 LUI
        S.R23 = 0x24000
        -- 0x00032274 SW
        S.mem[(S.R2 + (24))] = S.R24
        -- 0x00032278 SW
        S.mem[(S.R2 + (20))] = S.R25
        -- 0x0003227c ADDI
        S.R21 = BitAnd((S.R21 + (1628)), 0xFFFFFFFF)
        -- 0x00032280 ADDI
        S.R22 = BitAnd((S.R22 + (-1364)), 0xFFFFFFFF)
        -- 0x00032284 ADDI
        S.R23 = BitAnd((S.R23 + (-300)), 0xFFFFFFFF)
        -- 0x00032288 ADDI
        S.R19 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0003228c LUI
        S.R24 = 0x2b000
        -- 0x00032290 LW
        S.R15 = S.mem[(S.R8 + (8))] or 0
        -- 0x00032294 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00032298 BEQ
        if S.R15 == S.R0 then S.pc = 0x32514 else S.pc = 0x3229c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3225c] = 16

EsoDoom.AotBlocks[0x32290] = function(S)
        -- 0x00032290 LW
        S.R15 = S.mem[(S.R8 + (8))] or 0
        -- 0x00032294 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00032298 BEQ
        if S.R15 == S.R0 then S.pc = 0x32514 else S.pc = 0x3229c end
        return
end
EsoDoom.AotBlockInsnCounts[0x32290] = 3

EsoDoom.AotBlocks[0x3229c] = function(S)
        -- 0x0003229c BEQ
        if S.R15 == S.R21 then S.pc = 0x32338 else S.pc = 0x322a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3229c] = 1

EsoDoom.AotBlocks[0x322a0] = function(S)
        -- 0x000322a0 BEQ
        if S.R15 == S.R22 then S.pc = 0x323f4 else S.pc = 0x322a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x322a0] = 1

EsoDoom.AotBlocks[0x322a4] = function(S)
        -- 0x000322a4 BEQ
        if S.R15 == S.R23 then S.pc = 0x32614 else S.pc = 0x322a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x322a4] = 1

EsoDoom.AotBlocks[0x322a8] = function(S)
        -- 0x000322a8 ADDI
        S.R14 = BitAnd((S.R24 + (1968)), 0xFFFFFFFF)
        -- 0x000322ac BEQ
        if S.R15 == S.R14 then S.pc = 0x32784 else S.pc = 0x322b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x322a8] = 2

EsoDoom.AotBlocks[0x322b0] = function(S)
        -- 0x000322b0 LUI
        S.R14 = 0x26000
        -- 0x000322b4 ADDI
        S.R14 = BitAnd((S.R14 + (1504)), 0xFFFFFFFF)
        -- 0x000322b8 BEQ
        if S.R15 == S.R14 then S.pc = 0x328c4 else S.pc = 0x322bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x322b0] = 3

EsoDoom.AotBlocks[0x322bc] = function(S)
        -- 0x000322bc LUI
        S.R14 = 0x26000
        -- 0x000322c0 ADDI
        S.R14 = BitAnd((S.R14 + (1220)), 0xFFFFFFFF)
        -- 0x000322c4 BEQ
        if S.R15 == S.R14 then S.pc = 0x329dc else S.pc = 0x322c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x322bc] = 3

EsoDoom.AotBlocks[0x322c8] = function(S)
        -- 0x000322c8 LUI
        S.R14 = 0x26000
        -- 0x000322cc ADDI
        S.R14 = BitAnd((S.R14 + (1288)), 0xFFFFFFFF)
        -- 0x000322d0 BEQ
        if S.R15 == S.R14 then S.pc = 0x32a28 else S.pc = 0x322d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x322c8] = 3

EsoDoom.AotBlocks[0x322d4] = function(S)
        -- 0x000322d4 LW
        S.R8 = S.mem[(S.R8 + (4))] or 0
        -- 0x000322d8 BNE
        if S.R8 ~= S.R20 then S.pc = 0x32290 else S.pc = 0x322dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x322d4] = 2

EsoDoom.AotBlocks[0x322dc] = function(S)
        -- 0x000322dc LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x000322e0 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x000322e4 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x000322e8 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x000322ec LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x000322f0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000322f4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000322f8 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000322fc ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00032300 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00032304 SB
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
        -- 0x00032308 JAL
        S.R1 = 0x3230c
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x322dc] = 12

EsoDoom.AotBlocks[0x322f0] = function(S)
        -- 0x000322f0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000322f4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000322f8 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000322fc ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00032300 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00032304 SB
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
        -- 0x00032308 JAL
        S.R1 = 0x3230c
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x322f0] = 7

EsoDoom.AotBlocks[0x3230c] = function(S)
        -- 0x0003230c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00032310 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00032314 BEQ
        if S.R10 == S.R0 then S.pc = 0x32c7c else S.pc = 0x32318 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3230c] = 3

EsoDoom.AotBlocks[0x32318] = function(S)
        -- 0x00032318 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0003231c LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00032320 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00032324 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00032328 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003232c LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00032330 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00032334 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x32318] = 8

EsoDoom.AotBlocks[0x32338] = function(S)
        -- 0x00032338 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003233c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00032340 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00032344 SB
        do local a = S.R2 + (15)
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
        -- 0x00032348 JAL
        S.R1 = 0x3234c
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32338] = 5

EsoDoom.AotBlocks[0x3234c] = function(S)
        -- 0x0003234c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00032350 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00032354 BEQ
        if S.R10 == S.R0 then S.pc = 0x32b54 else S.pc = 0x32358 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3234c] = 3

EsoDoom.AotBlocks[0x32358] = function(S)
        -- 0x00032358 LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0003235c JAL
        S.R1 = 0x32360
        S.pc = 0x52868
        return
end
EsoDoom.AotBlockInsnCounts[0x32358] = 2

EsoDoom.AotBlocks[0x32360] = function(S)
        -- 0x00032360 SUB
        S.R25 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x00032364 ANDI
        S.R25 = EsoDoom.BitAnd(S.R25, 0x3)
        -- 0x00032368 BEQ
        if S.R25 == S.R0 then S.pc = 0x323e8 else S.pc = 0x3236c end
        return
end
EsoDoom.AotBlockInsnCounts[0x32360] = 3

EsoDoom.AotBlocks[0x3236c] = function(S)
        -- 0x0003236c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00032370 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032374 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00032378 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0003237c SB
        do local a = S.R2 + (15)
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
        -- 0x00032380 JAL
        S.R1 = 0x32384
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x3236c] = 6

EsoDoom.AotBlocks[0x32384] = function(S)
        -- 0x00032384 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00032388 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0003238c BEQ
        if S.R10 == S.R0 then S.pc = 0x32c2c else S.pc = 0x32390 end
        return
end
EsoDoom.AotBlockInsnCounts[0x32384] = 3

EsoDoom.AotBlocks[0x32390] = function(S)
        -- 0x00032390 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032394 BEQ
        if S.R25 == S.R11 then S.pc = 0x323e8 else S.pc = 0x32398 end
        return
end
EsoDoom.AotBlockInsnCounts[0x32390] = 2

EsoDoom.AotBlocks[0x32398] = function(S)
        -- 0x00032398 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0003239c ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000323a0 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000323a4 SB
        do local a = S.R2 + (15)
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
        -- 0x000323a8 JAL
        S.R1 = 0x323ac
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32398] = 5

EsoDoom.AotBlocks[0x323ac] = function(S)
        -- 0x000323ac LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000323b0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000323b4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000323b8 BEQ
        if S.R10 == S.R0 then S.pc = 0x32d64 else S.pc = 0x323bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x323ac] = 4

EsoDoom.AotBlocks[0x323bc] = function(S)
        -- 0x000323bc ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000323c0 BNE
        if S.R25 ~= S.R15 then S.pc = 0x323e8 else S.pc = 0x323c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x323bc] = 2

EsoDoom.AotBlocks[0x323c4] = function(S)
        -- 0x000323c4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000323c8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000323cc ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000323d0 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000323d4 SB
        do local a = S.R2 + (15)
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
        -- 0x000323d8 JAL
        S.R1 = 0x323dc
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x323c4] = 6

EsoDoom.AotBlocks[0x323dc] = function(S)
        -- 0x000323dc LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000323e0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000323e4 BEQ
        if S.R10 == S.R0 then S.pc = 0x325ec else S.pc = 0x323e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x323dc] = 3

EsoDoom.AotBlocks[0x323e8] = function(S)
        -- 0x000323e8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000323ec JAL
        S.R1 = 0x323f0
        S.pc = 0x2d838
        return
end
EsoDoom.AotBlockInsnCounts[0x323e8] = 2

EsoDoom.AotBlocks[0x323f0] = function(S)
        -- 0x000323f0 JAL
        S.pc = 0x322d4
        return
end
EsoDoom.AotBlockInsnCounts[0x323f0] = 1

EsoDoom.AotBlocks[0x323f4] = function(S)
        -- 0x000323f4 ADDI
        S.R25 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000323f8 ADDI
        S.R12 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x000323fc ADDI
        S.R11 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00032400 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00032404 SB
        do local a = S.R2 + (15)
          local v = S.R25; local m = a % 4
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
        -- 0x00032408 JAL
        S.R1 = 0x3240c
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x323f4] = 6

EsoDoom.AotBlocks[0x3240c] = function(S)
        -- 0x0003240c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00032410 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00032414 BEQ
        if S.R10 == S.R0 then S.pc = 0x32b7c else S.pc = 0x32418 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3240c] = 3

EsoDoom.AotBlocks[0x32418] = function(S)
        -- 0x00032418 LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0003241c JAL
        S.R1 = 0x32420
        S.pc = 0x52868
        return
end
EsoDoom.AotBlockInsnCounts[0x32418] = 2

EsoDoom.AotBlocks[0x32420] = function(S)
        -- 0x00032420 SUB
        S.R25 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x00032424 ANDI
        S.R25 = EsoDoom.BitAnd(S.R25, 0x3)
        -- 0x00032428 BEQ
        if S.R25 == S.R0 then S.pc = 0x324a8 else S.pc = 0x3242c end
        return
end
EsoDoom.AotBlockInsnCounts[0x32420] = 3

EsoDoom.AotBlocks[0x3242c] = function(S)
        -- 0x0003242c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00032430 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032434 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00032438 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0003243c SB
        do local a = S.R2 + (15)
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
        -- 0x00032440 JAL
        S.R1 = 0x32444
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x3242c] = 6

EsoDoom.AotBlocks[0x32444] = function(S)
        -- 0x00032444 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00032448 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0003244c BEQ
        if S.R10 == S.R0 then S.pc = 0x32d14 else S.pc = 0x32450 end
        return
end
EsoDoom.AotBlockInsnCounts[0x32444] = 3

EsoDoom.AotBlocks[0x32450] = function(S)
        -- 0x00032450 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032454 BEQ
        if S.R25 == S.R11 then S.pc = 0x324a8 else S.pc = 0x32458 end
        return
end
EsoDoom.AotBlockInsnCounts[0x32450] = 2

EsoDoom.AotBlocks[0x32458] = function(S)
        -- 0x00032458 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0003245c ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00032460 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00032464 SB
        do local a = S.R2 + (15)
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
        -- 0x00032468 JAL
        S.R1 = 0x3246c
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32458] = 5

EsoDoom.AotBlocks[0x3246c] = function(S)
        -- 0x0003246c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00032470 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032474 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00032478 BEQ
        if S.R10 == S.R0 then S.pc = 0x32e00 else S.pc = 0x3247c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3246c] = 4

EsoDoom.AotBlocks[0x3247c] = function(S)
        -- 0x0003247c ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00032480 BNE
        if S.R25 ~= S.R15 then S.pc = 0x324a8 else S.pc = 0x32484 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3247c] = 2

EsoDoom.AotBlocks[0x32484] = function(S)
        -- 0x00032484 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00032488 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003248c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00032490 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00032494 SB
        do local a = S.R2 + (15)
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
        -- 0x00032498 JAL
        S.R1 = 0x3249c
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32484] = 6

EsoDoom.AotBlocks[0x3249c] = function(S)
        -- 0x0003249c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000324a0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000324a4 BEQ
        if S.R10 == S.R0 then S.pc = 0x32ebc else S.pc = 0x324a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3249c] = 3

EsoDoom.AotBlocks[0x324a8] = function(S)
        -- 0x000324a8 LW
        S.R10 = S.mem[(S.R8 + (0))] or 0
        -- 0x000324ac JAL
        S.R1 = 0x324b0
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x324a8] = 2

EsoDoom.AotBlocks[0x324b0] = function(S)
        -- 0x000324b0 LW
        S.R10 = S.mem[(S.R8 + (4))] or 0
        -- 0x000324b4 JAL
        S.R1 = 0x324b8
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x324b0] = 2

EsoDoom.AotBlocks[0x324b8] = function(S)
        -- 0x000324b8 LW
        S.R10 = S.mem[(S.R8 + (8))] or 0
        -- 0x000324bc JAL
        S.R1 = 0x324c0
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x324b8] = 2

EsoDoom.AotBlocks[0x324c0] = function(S)
        -- 0x000324c0 LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x000324c4 JAL
        S.R1 = 0x324c8
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x324c0] = 2

EsoDoom.AotBlocks[0x324c8] = function(S)
        -- 0x000324c8 LW
        S.R14 = S.mem[(S.R3 + (-192))] or 0
        -- 0x000324cc LW
        S.R15 = S.mem[(S.R8 + (16))] or 0
        -- 0x000324d0 LUI
        S.R10 = 0xba2e9000
        -- 0x000324d4 ADDI
        S.R10 = BitAnd((S.R10 + (-1117)), 0xFFFFFFFF)
        -- 0x000324d8 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x000324dc SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x000324e0 MUL
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000324e4 JAL
        S.R1 = 0x324e8
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x324c8] = 8

EsoDoom.AotBlocks[0x324e8] = function(S)
        -- 0x000324e8 LW
        S.R10 = S.mem[(S.R8 + (20))] or 0
        -- 0x000324ec JAL
        S.R1 = 0x324f0
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x324e8] = 2

EsoDoom.AotBlocks[0x324f0] = function(S)
        -- 0x000324f0 LW
        S.R10 = S.mem[(S.R8 + (24))] or 0
        -- 0x000324f4 JAL
        S.R1 = 0x324f8
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x324f0] = 2

EsoDoom.AotBlocks[0x324f8] = function(S)
        -- 0x000324f8 LW
        S.R10 = S.mem[(S.R8 + (28))] or 0
        -- 0x000324fc JAL
        S.R1 = 0x32500
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x324f8] = 2

EsoDoom.AotBlocks[0x32500] = function(S)
        -- 0x00032500 LW
        S.R10 = S.mem[(S.R8 + (32))] or 0
        -- 0x00032504 JAL
        S.R1 = 0x32508
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x32500] = 2

EsoDoom.AotBlocks[0x32508] = function(S)
        -- 0x00032508 LW
        S.R10 = S.mem[(S.R8 + (36))] or 0
        -- 0x0003250c JAL
        S.R1 = 0x32510
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x32508] = 2

EsoDoom.AotBlocks[0x32510] = function(S)
        -- 0x00032510 JAL
        S.pc = 0x322d4
        return
end
EsoDoom.AotBlockInsnCounts[0x32510] = 1

EsoDoom.AotBlocks[0x32514] = function(S)
        -- 0x00032514 LUI
        S.R15 = 0x499000
        -- 0x00032518 ADDI
        S.R15 = BitAnd((S.R15 + (-932)), 0xFFFFFFFF)
        -- 0x0003251c ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00032520 ADDI
        S.R11 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x00032524 JAL
        S.pc = 0x3252c
        return
end
EsoDoom.AotBlockInsnCounts[0x32514] = 5

EsoDoom.AotBlocks[0x32528] = function(S)
        -- 0x00032528 BEQ
        if S.R14 == S.R11 then S.pc = 0x322d4 else S.pc = 0x3252c end
        return
end
EsoDoom.AotBlockInsnCounts[0x32528] = 1

EsoDoom.AotBlocks[0x3252c] = function(S)
        -- 0x0003252c LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00032530 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00032534 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00032538 BNE
        if S.R12 ~= S.R8 then S.pc = 0x32528 else S.pc = 0x3253c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3252c] = 4

EsoDoom.AotBlocks[0x3253c] = function(S)
        -- 0x0003253c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032540 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00032544 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00032548 SB
        do local a = S.R2 + (15)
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
        -- 0x0003254c JAL
        S.R1 = 0x32550
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x3253c] = 5

EsoDoom.AotBlocks[0x32550] = function(S)
        -- 0x00032550 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00032554 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00032558 BEQ
        if S.R10 == S.R0 then S.pc = 0x32e94 else S.pc = 0x3255c end
        return
end
EsoDoom.AotBlockInsnCounts[0x32550] = 3

EsoDoom.AotBlocks[0x3255c] = function(S)
        -- 0x0003255c LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00032560 JAL
        S.R1 = 0x32564
        S.pc = 0x52868
        return
end
EsoDoom.AotBlockInsnCounts[0x3255c] = 2

EsoDoom.AotBlocks[0x32564] = function(S)
        -- 0x00032564 SUB
        S.R25 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x00032568 ANDI
        S.R25 = EsoDoom.BitAnd(S.R25, 0x3)
        -- 0x0003256c BEQ
        if S.R25 == S.R0 then S.pc = 0x323e8 else S.pc = 0x32570 end
        return
end
EsoDoom.AotBlockInsnCounts[0x32564] = 3

EsoDoom.AotBlocks[0x32570] = function(S)
        -- 0x00032570 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00032574 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032578 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003257c ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00032580 SB
        do local a = S.R2 + (15)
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
        -- 0x00032584 JAL
        S.R1 = 0x32588
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32570] = 6

EsoDoom.AotBlocks[0x32588] = function(S)
        -- 0x00032588 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0003258c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00032590 BEQ
        if S.R10 == S.R0 then S.pc = 0x32f58 else S.pc = 0x32594 end
        return
end
EsoDoom.AotBlockInsnCounts[0x32588] = 3

EsoDoom.AotBlocks[0x32594] = function(S)
        -- 0x00032594 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032598 BEQ
        if S.R25 == S.R11 then S.pc = 0x323e8 else S.pc = 0x3259c end
        return
end
EsoDoom.AotBlockInsnCounts[0x32594] = 2

EsoDoom.AotBlocks[0x3259c] = function(S)
        -- 0x0003259c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000325a0 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000325a4 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000325a8 SB
        do local a = S.R2 + (15)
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
        -- 0x000325ac JAL
        S.R1 = 0x325b0
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x3259c] = 5

EsoDoom.AotBlocks[0x325b0] = function(S)
        -- 0x000325b0 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000325b4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000325b8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000325bc BEQ
        if S.R10 == S.R0 then S.pc = 0x32f80 else S.pc = 0x325c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x325b0] = 4

EsoDoom.AotBlocks[0x325c0] = function(S)
        -- 0x000325c0 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000325c4 BNE
        if S.R25 ~= S.R15 then S.pc = 0x323e8 else S.pc = 0x325c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x325c0] = 2

EsoDoom.AotBlocks[0x325c8] = function(S)
        -- 0x000325c8 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000325cc ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000325d0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000325d4 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000325d8 SB
        do local a = S.R2 + (15)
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
        -- 0x000325dc JAL
        S.R1 = 0x325e0
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x325c8] = 6

EsoDoom.AotBlocks[0x325e0] = function(S)
        -- 0x000325e0 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000325e4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000325e8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x323e8 else S.pc = 0x325ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x325e0] = 3

EsoDoom.AotBlocks[0x325ec] = function(S)
        -- 0x000325ec LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000325f0 LUI
        S.R10 = 0x69000
        -- 0x000325f4 ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x000325f8 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000325fc ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032600 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032604 JAL
        S.R1 = 0x32608
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x325ec] = 7

EsoDoom.AotBlocks[0x32608] = function(S)
        -- 0x00032608 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003260c SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032610 JAL
        S.pc = 0x323e8
        return
end
EsoDoom.AotBlockInsnCounts[0x32608] = 3

EsoDoom.AotBlocks[0x32614] = function(S)
        -- 0x00032614 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032618 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0003261c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00032620 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00032624 SB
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
        -- 0x00032628 JAL
        S.R1 = 0x3262c
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32614] = 6

EsoDoom.AotBlocks[0x3262c] = function(S)
        -- 0x0003262c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00032630 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00032634 BEQ
        if S.R10 == S.R0 then S.pc = 0x32c04 else S.pc = 0x32638 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3262c] = 3

EsoDoom.AotBlocks[0x32638] = function(S)
        -- 0x00032638 LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0003263c JAL
        S.R1 = 0x32640
        S.pc = 0x52868
        return
end
EsoDoom.AotBlockInsnCounts[0x32638] = 2

EsoDoom.AotBlocks[0x32640] = function(S)
        -- 0x00032640 SUB
        S.R25 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x00032644 ANDI
        S.R25 = EsoDoom.BitAnd(S.R25, 0x3)
        -- 0x00032648 BEQ
        if S.R25 == S.R0 then S.pc = 0x326c8 else S.pc = 0x3264c end
        return
end
EsoDoom.AotBlockInsnCounts[0x32640] = 3

EsoDoom.AotBlocks[0x3264c] = function(S)
        -- 0x0003264c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00032650 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032654 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00032658 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0003265c SB
        do local a = S.R2 + (15)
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
        -- 0x00032660 JAL
        S.R1 = 0x32664
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x3264c] = 6

EsoDoom.AotBlocks[0x32664] = function(S)
        -- 0x00032664 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00032668 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0003266c BEQ
        if S.R10 == S.R0 then S.pc = 0x32d3c else S.pc = 0x32670 end
        return
end
EsoDoom.AotBlockInsnCounts[0x32664] = 3

EsoDoom.AotBlocks[0x32670] = function(S)
        -- 0x00032670 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032674 BEQ
        if S.R25 == S.R11 then S.pc = 0x326c8 else S.pc = 0x32678 end
        return
end
EsoDoom.AotBlockInsnCounts[0x32670] = 2

EsoDoom.AotBlocks[0x32678] = function(S)
        -- 0x00032678 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0003267c ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00032680 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00032684 SB
        do local a = S.R2 + (15)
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
        -- 0x00032688 JAL
        S.R1 = 0x3268c
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32678] = 5

EsoDoom.AotBlocks[0x3268c] = function(S)
        -- 0x0003268c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00032690 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032694 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00032698 BEQ
        if S.R10 == S.R0 then S.pc = 0x32e24 else S.pc = 0x3269c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3268c] = 4

EsoDoom.AotBlocks[0x3269c] = function(S)
        -- 0x0003269c ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000326a0 BNE
        if S.R25 ~= S.R15 then S.pc = 0x326c8 else S.pc = 0x326a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3269c] = 2

EsoDoom.AotBlocks[0x326a4] = function(S)
        -- 0x000326a4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000326a8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000326ac ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000326b0 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000326b4 SB
        do local a = S.R2 + (15)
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
        -- 0x000326b8 JAL
        S.R1 = 0x326bc
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x326a4] = 6

EsoDoom.AotBlocks[0x326bc] = function(S)
        -- 0x000326bc LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000326c0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000326c4 BEQ
        if S.R10 == S.R0 then S.pc = 0x32ee4 else S.pc = 0x326c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x326bc] = 3

EsoDoom.AotBlocks[0x326c8] = function(S)
        -- 0x000326c8 LW
        S.R10 = S.mem[(S.R8 + (0))] or 0
        -- 0x000326cc JAL
        S.R1 = 0x326d0
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x326c8] = 2

EsoDoom.AotBlocks[0x326d0] = function(S)
        -- 0x000326d0 LW
        S.R10 = S.mem[(S.R8 + (4))] or 0
        -- 0x000326d4 JAL
        S.R1 = 0x326d8
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x326d0] = 2

EsoDoom.AotBlocks[0x326d8] = function(S)
        -- 0x000326d8 LW
        S.R10 = S.mem[(S.R8 + (8))] or 0
        -- 0x000326dc JAL
        S.R1 = 0x326e0
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x326d8] = 2

EsoDoom.AotBlocks[0x326e0] = function(S)
        -- 0x000326e0 LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x000326e4 JAL
        S.R1 = 0x326e8
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x326e0] = 2

EsoDoom.AotBlocks[0x326e8] = function(S)
        -- 0x000326e8 LW
        S.R10 = S.mem[(S.R8 + (16))] or 0
        -- 0x000326ec JAL
        S.R1 = 0x326f0
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x326e8] = 2

EsoDoom.AotBlocks[0x326f0] = function(S)
        -- 0x000326f0 LW
        S.R14 = S.mem[(S.R3 + (-192))] or 0
        -- 0x000326f4 LW
        S.R15 = S.mem[(S.R8 + (20))] or 0
        -- 0x000326f8 LUI
        S.R10 = 0xba2e9000
        -- 0x000326fc ADDI
        S.R10 = BitAnd((S.R10 + (-1117)), 0xFFFFFFFF)
        -- 0x00032700 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00032704 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x00032708 MUL
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0003270c JAL
        S.R1 = 0x32710
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x326f0] = 8

EsoDoom.AotBlocks[0x32710] = function(S)
        -- 0x00032710 LW
        S.R10 = S.mem[(S.R8 + (24))] or 0
        -- 0x00032714 JAL
        S.R1 = 0x32718
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x32710] = 2

EsoDoom.AotBlocks[0x32718] = function(S)
        -- 0x00032718 LW
        S.R10 = S.mem[(S.R8 + (28))] or 0
        -- 0x0003271c JAL
        S.R1 = 0x32720
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x32718] = 2

EsoDoom.AotBlocks[0x32720] = function(S)
        -- 0x00032720 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00032724 LH
        do local a = S.R8 + (32); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R25 = h end
        -- 0x00032728 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003272c ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00032730 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00032734 SB
        do local a = S.R2 + (15)
          local v = S.R25; local m = a % 4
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
        -- 0x00032738 JAL
        S.R1 = 0x3273c
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32720] = 7

EsoDoom.AotBlocks[0x3273c] = function(S)
        -- 0x0003273c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00032740 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00032744 BEQ
        if S.R10 == S.R0 then S.pc = 0x32bdc else S.pc = 0x32748 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3273c] = 3

EsoDoom.AotBlocks[0x32748] = function(S)
        -- 0x00032748 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0003274c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032750 SRAI
        S.R25 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R25, 8), 0xFFFFFFFF)
        -- 0x00032754 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00032758 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0003275c SB
        do local a = S.R2 + (15)
          local v = S.R25; local m = a % 4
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
        -- 0x00032760 JAL
        S.R1 = 0x32764
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32748] = 7

EsoDoom.AotBlocks[0x32764] = function(S)
        -- 0x00032764 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00032768 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0003276c BEQ
        if S.R10 == S.R0 then S.pc = 0x32bb4 else S.pc = 0x32770 end
        return
end
EsoDoom.AotBlockInsnCounts[0x32764] = 3

EsoDoom.AotBlocks[0x32770] = function(S)
        -- 0x00032770 LW
        S.R10 = S.mem[(S.R8 + (36))] or 0
        -- 0x00032774 JAL
        S.R1 = 0x32778
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x32770] = 2

EsoDoom.AotBlocks[0x32778] = function(S)
        -- 0x00032778 LW
        S.R10 = S.mem[(S.R8 + (40))] or 0
        -- 0x0003277c JAL
        S.R1 = 0x32780
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x32778] = 2

EsoDoom.AotBlocks[0x32780] = function(S)
        -- 0x00032780 JAL
        S.pc = 0x322d4
        return
end
EsoDoom.AotBlockInsnCounts[0x32780] = 1

EsoDoom.AotBlocks[0x32784] = function(S)
        -- 0x00032784 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032788 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0003278c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00032790 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00032794 SB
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
        -- 0x00032798 JAL
        S.R1 = 0x3279c
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32784] = 6

EsoDoom.AotBlocks[0x3279c] = function(S)
        -- 0x0003279c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000327a0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000327a4 BEQ
        if S.R10 == S.R0 then S.pc = 0x32c54 else S.pc = 0x327a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3279c] = 3

EsoDoom.AotBlocks[0x327a8] = function(S)
        -- 0x000327a8 LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000327ac JAL
        S.R1 = 0x327b0
        S.pc = 0x52868
        return
end
EsoDoom.AotBlockInsnCounts[0x327a8] = 2

EsoDoom.AotBlocks[0x327b0] = function(S)
        -- 0x000327b0 SUB
        S.R25 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x000327b4 ANDI
        S.R25 = EsoDoom.BitAnd(S.R25, 0x3)
        -- 0x000327b8 BEQ
        if S.R25 == S.R0 then S.pc = 0x32838 else S.pc = 0x327bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x327b0] = 3

EsoDoom.AotBlocks[0x327bc] = function(S)
        -- 0x000327bc LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000327c0 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000327c4 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000327c8 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000327cc SB
        do local a = S.R2 + (15)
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
        -- 0x000327d0 JAL
        S.R1 = 0x327d4
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x327bc] = 6

EsoDoom.AotBlocks[0x327d4] = function(S)
        -- 0x000327d4 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000327d8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000327dc BEQ
        if S.R10 == S.R0 then S.pc = 0x32d88 else S.pc = 0x327e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x327d4] = 3

EsoDoom.AotBlocks[0x327e0] = function(S)
        -- 0x000327e0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000327e4 BEQ
        if S.R25 == S.R11 then S.pc = 0x32838 else S.pc = 0x327e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x327e0] = 2

EsoDoom.AotBlocks[0x327e8] = function(S)
        -- 0x000327e8 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000327ec ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000327f0 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000327f4 SB
        do local a = S.R2 + (15)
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
        -- 0x000327f8 JAL
        S.R1 = 0x327fc
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x327e8] = 5

EsoDoom.AotBlocks[0x327fc] = function(S)
        -- 0x000327fc LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00032800 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032804 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00032808 BEQ
        if S.R10 == S.R0 then S.pc = 0x32e48 else S.pc = 0x3280c end
        return
end
EsoDoom.AotBlockInsnCounts[0x327fc] = 4

EsoDoom.AotBlocks[0x3280c] = function(S)
        -- 0x0003280c ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00032810 BNE
        if S.R25 ~= S.R15 then S.pc = 0x32838 else S.pc = 0x32814 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3280c] = 2

EsoDoom.AotBlocks[0x32814] = function(S)
        -- 0x00032814 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00032818 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003281c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00032820 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00032824 SB
        do local a = S.R2 + (15)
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
        -- 0x00032828 JAL
        S.R1 = 0x3282c
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32814] = 6

EsoDoom.AotBlocks[0x3282c] = function(S)
        -- 0x0003282c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00032830 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00032834 BEQ
        if S.R10 == S.R0 then S.pc = 0x32f30 else S.pc = 0x32838 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3282c] = 3

EsoDoom.AotBlocks[0x32838] = function(S)
        -- 0x00032838 LW
        S.R10 = S.mem[(S.R8 + (0))] or 0
        -- 0x0003283c JAL
        S.R1 = 0x32840
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x32838] = 2

EsoDoom.AotBlocks[0x32840] = function(S)
        -- 0x00032840 LW
        S.R10 = S.mem[(S.R8 + (4))] or 0
        -- 0x00032844 JAL
        S.R1 = 0x32848
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x32840] = 2

EsoDoom.AotBlocks[0x32848] = function(S)
        -- 0x00032848 LW
        S.R10 = S.mem[(S.R8 + (8))] or 0
        -- 0x0003284c JAL
        S.R1 = 0x32850
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x32848] = 2

EsoDoom.AotBlocks[0x32850] = function(S)
        -- 0x00032850 LW
        S.R14 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00032854 LW
        S.R15 = S.mem[(S.R8 + (12))] or 0
        -- 0x00032858 LUI
        S.R10 = 0xba2e9000
        -- 0x0003285c ADDI
        S.R10 = BitAnd((S.R10 + (-1117)), 0xFFFFFFFF)
        -- 0x00032860 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00032864 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x00032868 MUL
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0003286c JAL
        S.R1 = 0x32870
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x32850] = 8

EsoDoom.AotBlocks[0x32870] = function(S)
        -- 0x00032870 LW
        S.R10 = S.mem[(S.R8 + (16))] or 0
        -- 0x00032874 JAL
        S.R1 = 0x32878
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x32870] = 2

EsoDoom.AotBlocks[0x32878] = function(S)
        -- 0x00032878 LW
        S.R10 = S.mem[(S.R8 + (20))] or 0
        -- 0x0003287c JAL
        S.R1 = 0x32880
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x32878] = 2

EsoDoom.AotBlocks[0x32880] = function(S)
        -- 0x00032880 LW
        S.R10 = S.mem[(S.R8 + (24))] or 0
        -- 0x00032884 JAL
        S.R1 = 0x32888
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x32880] = 2

EsoDoom.AotBlocks[0x32888] = function(S)
        -- 0x00032888 LW
        S.R10 = S.mem[(S.R8 + (28))] or 0
        -- 0x0003288c JAL
        S.R1 = 0x32890
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x32888] = 2

EsoDoom.AotBlocks[0x32890] = function(S)
        -- 0x00032890 LW
        S.R10 = S.mem[(S.R8 + (32))] or 0
        -- 0x00032894 JAL
        S.R1 = 0x32898
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x32890] = 2

EsoDoom.AotBlocks[0x32898] = function(S)
        -- 0x00032898 LW
        S.R10 = S.mem[(S.R8 + (36))] or 0
        -- 0x0003289c JAL
        S.R1 = 0x328a0
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x32898] = 2

EsoDoom.AotBlocks[0x328a0] = function(S)
        -- 0x000328a0 LW
        S.R10 = S.mem[(S.R8 + (40))] or 0
        -- 0x000328a4 JAL
        S.R1 = 0x328a8
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x328a0] = 2

EsoDoom.AotBlocks[0x328a8] = function(S)
        -- 0x000328a8 LW
        S.R10 = S.mem[(S.R8 + (44))] or 0
        -- 0x000328ac JAL
        S.R1 = 0x328b0
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x328a8] = 2

EsoDoom.AotBlocks[0x328b0] = function(S)
        -- 0x000328b0 LW
        S.R10 = S.mem[(S.R8 + (48))] or 0
        -- 0x000328b4 JAL
        S.R1 = 0x328b8
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x328b0] = 2

EsoDoom.AotBlocks[0x328b8] = function(S)
        -- 0x000328b8 LW
        S.R10 = S.mem[(S.R8 + (52))] or 0
        -- 0x000328bc JAL
        S.R1 = 0x328c0
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x328b8] = 2

EsoDoom.AotBlocks[0x328c0] = function(S)
        -- 0x000328c0 JAL
        S.pc = 0x322d4
        return
end
EsoDoom.AotBlockInsnCounts[0x328c0] = 1

EsoDoom.AotBlocks[0x328c4] = function(S)
        -- 0x000328c4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000328c8 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000328cc ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000328d0 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000328d4 SB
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
        -- 0x000328d8 JAL
        S.R1 = 0x328dc
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x328c4] = 6

EsoDoom.AotBlocks[0x328dc] = function(S)
        -- 0x000328dc LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000328e0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000328e4 BEQ
        if S.R10 == S.R0 then S.pc = 0x32a00 else S.pc = 0x328e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x328dc] = 3

EsoDoom.AotBlocks[0x328e8] = function(S)
        -- 0x000328e8 LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000328ec JAL
        S.R1 = 0x328f0
        S.pc = 0x52868
        return
end
EsoDoom.AotBlockInsnCounts[0x328e8] = 2

EsoDoom.AotBlocks[0x328f0] = function(S)
        -- 0x000328f0 SUB
        S.R25 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x000328f4 ANDI
        S.R25 = EsoDoom.BitAnd(S.R25, 0x3)
        -- 0x000328f8 BEQ
        if S.R25 == S.R0 then S.pc = 0x32978 else S.pc = 0x328fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x328f0] = 3

EsoDoom.AotBlocks[0x328fc] = function(S)
        -- 0x000328fc LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00032900 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032904 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00032908 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0003290c SB
        do local a = S.R2 + (15)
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
        -- 0x00032910 JAL
        S.R1 = 0x32914
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x328fc] = 6

EsoDoom.AotBlocks[0x32914] = function(S)
        -- 0x00032914 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00032918 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0003291c BEQ
        if S.R10 == S.R0 then S.pc = 0x32cc0 else S.pc = 0x32920 end
        return
end
EsoDoom.AotBlockInsnCounts[0x32914] = 3

EsoDoom.AotBlocks[0x32920] = function(S)
        -- 0x00032920 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032924 BEQ
        if S.R25 == S.R11 then S.pc = 0x32978 else S.pc = 0x32928 end
        return
end
EsoDoom.AotBlockInsnCounts[0x32920] = 2

EsoDoom.AotBlocks[0x32928] = function(S)
        -- 0x00032928 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0003292c ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00032930 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00032934 SB
        do local a = S.R2 + (15)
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
        -- 0x00032938 JAL
        S.R1 = 0x3293c
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32928] = 5

EsoDoom.AotBlocks[0x3293c] = function(S)
        -- 0x0003293c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00032940 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032944 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00032948 BEQ
        if S.R10 == S.R0 then S.pc = 0x32cf0 else S.pc = 0x3294c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3293c] = 4

EsoDoom.AotBlocks[0x3294c] = function(S)
        -- 0x0003294c ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00032950 BNE
        if S.R25 ~= S.R15 then S.pc = 0x32978 else S.pc = 0x32954 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3294c] = 2

EsoDoom.AotBlocks[0x32954] = function(S)
        -- 0x00032954 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00032958 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003295c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00032960 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00032964 SB
        do local a = S.R2 + (15)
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
        -- 0x00032968 JAL
        S.R1 = 0x3296c
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32954] = 6

EsoDoom.AotBlocks[0x3296c] = function(S)
        -- 0x0003296c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00032970 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00032974 BEQ
        if S.R10 == S.R0 then S.pc = 0x32dd8 else S.pc = 0x32978 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3296c] = 3

EsoDoom.AotBlocks[0x32978] = function(S)
        -- 0x00032978 LW
        S.R10 = S.mem[(S.R8 + (0))] or 0
        -- 0x0003297c JAL
        S.R1 = 0x32980
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x32978] = 2

EsoDoom.AotBlocks[0x32980] = function(S)
        -- 0x00032980 LW
        S.R10 = S.mem[(S.R8 + (4))] or 0
        -- 0x00032984 JAL
        S.R1 = 0x32988
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x32980] = 2

EsoDoom.AotBlocks[0x32988] = function(S)
        -- 0x00032988 LW
        S.R10 = S.mem[(S.R8 + (8))] or 0
        -- 0x0003298c JAL
        S.R1 = 0x32990
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x32988] = 2

EsoDoom.AotBlocks[0x32990] = function(S)
        -- 0x00032990 LW
        S.R14 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00032994 LW
        S.R15 = S.mem[(S.R8 + (12))] or 0
        -- 0x00032998 LUI
        S.R10 = 0xba2e9000
        -- 0x0003299c ADDI
        S.R10 = BitAnd((S.R10 + (-1117)), 0xFFFFFFFF)
        -- 0x000329a0 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x000329a4 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x000329a8 MUL
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000329ac JAL
        S.R1 = 0x329b0
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x32990] = 8

EsoDoom.AotBlocks[0x329b0] = function(S)
        -- 0x000329b0 LW
        S.R10 = S.mem[(S.R8 + (16))] or 0
        -- 0x000329b4 JAL
        S.R1 = 0x329b8
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x329b0] = 2

EsoDoom.AotBlocks[0x329b8] = function(S)
        -- 0x000329b8 LW
        S.R10 = S.mem[(S.R8 + (20))] or 0
        -- 0x000329bc JAL
        S.R1 = 0x329c0
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x329b8] = 2

EsoDoom.AotBlocks[0x329c0] = function(S)
        -- 0x000329c0 LW
        S.R10 = S.mem[(S.R8 + (24))] or 0
        -- 0x000329c4 JAL
        S.R1 = 0x329c8
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x329c0] = 2

EsoDoom.AotBlocks[0x329c8] = function(S)
        -- 0x000329c8 LW
        S.R10 = S.mem[(S.R8 + (28))] or 0
        -- 0x000329cc JAL
        S.R1 = 0x329d0
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x329c8] = 2

EsoDoom.AotBlocks[0x329d0] = function(S)
        -- 0x000329d0 LW
        S.R10 = S.mem[(S.R8 + (32))] or 0
        -- 0x000329d4 JAL
        S.R1 = 0x329d8
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x329d0] = 2

EsoDoom.AotBlocks[0x329d8] = function(S)
        -- 0x000329d8 JAL
        S.pc = 0x322d4
        return
end
EsoDoom.AotBlockInsnCounts[0x329d8] = 1

EsoDoom.AotBlocks[0x329dc] = function(S)
        -- 0x000329dc ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000329e0 ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000329e4 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000329e8 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000329ec SB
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
        -- 0x000329f0 JAL
        S.R1 = 0x329f4
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x329dc] = 6

EsoDoom.AotBlocks[0x329f4] = function(S)
        -- 0x000329f4 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000329f8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000329fc BNE
        if S.R10 ~= S.R0 then S.pc = 0x328e8 else S.pc = 0x32a00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x329f4] = 3

EsoDoom.AotBlocks[0x32a00] = function(S)
        -- 0x00032a00 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032a04 LUI
        S.R10 = 0x69000
        -- 0x00032a08 ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x00032a0c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032a10 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032a14 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032a18 JAL
        S.R1 = 0x32a1c
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32a00] = 7

EsoDoom.AotBlocks[0x32a1c] = function(S)
        -- 0x00032a1c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032a20 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032a24 JAL
        S.pc = 0x328e8
        return
end
EsoDoom.AotBlockInsnCounts[0x32a1c] = 3

EsoDoom.AotBlocks[0x32a28] = function(S)
        -- 0x00032a28 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032a2c ADDI
        S.R15 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00032a30 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00032a34 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00032a38 SB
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
        -- 0x00032a3c JAL
        S.R1 = 0x32a40
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32a28] = 6

EsoDoom.AotBlocks[0x32a40] = function(S)
        -- 0x00032a40 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00032a44 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00032a48 BEQ
        if S.R10 == S.R0 then S.pc = 0x32db0 else S.pc = 0x32a4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x32a40] = 3

EsoDoom.AotBlocks[0x32a4c] = function(S)
        -- 0x00032a4c LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00032a50 JAL
        S.R1 = 0x32a54
        S.pc = 0x52868
        return
end
EsoDoom.AotBlockInsnCounts[0x32a4c] = 2

EsoDoom.AotBlocks[0x32a54] = function(S)
        -- 0x00032a54 SUB
        S.R25 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x00032a58 ANDI
        S.R25 = EsoDoom.BitAnd(S.R25, 0x3)
        -- 0x00032a5c BEQ
        if S.R25 == S.R0 then S.pc = 0x32b00 else S.pc = 0x32a60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x32a54] = 3

EsoDoom.AotBlocks[0x32a60] = function(S)
        -- 0x00032a60 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00032a64 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032a68 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00032a6c ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00032a70 SB
        do local a = S.R2 + (15)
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
        -- 0x00032a74 JAL
        S.R1 = 0x32a78
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32a60] = 6

EsoDoom.AotBlocks[0x32a78] = function(S)
        -- 0x00032a78 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00032a7c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00032a80 BEQ
        if S.R10 == S.R0 then S.pc = 0x32e6c else S.pc = 0x32a84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x32a78] = 3

EsoDoom.AotBlocks[0x32a84] = function(S)
        -- 0x00032a84 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032a88 BEQ
        if S.R25 == S.R11 then S.pc = 0x32b00 else S.pc = 0x32a8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x32a84] = 2

EsoDoom.AotBlocks[0x32a8c] = function(S)
        -- 0x00032a8c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00032a90 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00032a94 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00032a98 SB
        do local a = S.R2 + (15)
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
        -- 0x00032a9c JAL
        S.R1 = 0x32aa0
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32a8c] = 5

EsoDoom.AotBlocks[0x32aa0] = function(S)
        -- 0x00032aa0 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00032aa4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032aa8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00032aac BEQ
        if S.R10 == S.R0 then S.pc = 0x32f0c else S.pc = 0x32ab0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x32aa0] = 4

EsoDoom.AotBlocks[0x32ab0] = function(S)
        -- 0x00032ab0 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00032ab4 BNE
        if S.R25 ~= S.R15 then S.pc = 0x32b00 else S.pc = 0x32ab8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x32ab0] = 2

EsoDoom.AotBlocks[0x32ab8] = function(S)
        -- 0x00032ab8 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00032abc ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032ac0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00032ac4 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00032ac8 SB
        do local a = S.R2 + (15)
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
        -- 0x00032acc JAL
        S.R1 = 0x32ad0
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32ab8] = 6

EsoDoom.AotBlocks[0x32ad0] = function(S)
        -- 0x00032ad0 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00032ad4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00032ad8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x32b00 else S.pc = 0x32adc end
        return
end
EsoDoom.AotBlockInsnCounts[0x32ad0] = 3

EsoDoom.AotBlocks[0x32adc] = function(S)
        -- 0x00032adc LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032ae0 LUI
        S.R10 = 0x69000
        -- 0x00032ae4 ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x00032ae8 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032aec ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032af0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032af4 JAL
        S.R1 = 0x32af8
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32adc] = 7

EsoDoom.AotBlocks[0x32af8] = function(S)
        -- 0x00032af8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032afc SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032b00 LW
        S.R10 = S.mem[(S.R8 + (0))] or 0
        -- 0x00032b04 JAL
        S.R1 = 0x32b08
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x32af8] = 4

EsoDoom.AotBlocks[0x32b00] = function(S)
        -- 0x00032b00 LW
        S.R10 = S.mem[(S.R8 + (0))] or 0
        -- 0x00032b04 JAL
        S.R1 = 0x32b08
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x32b00] = 2

EsoDoom.AotBlocks[0x32b08] = function(S)
        -- 0x00032b08 LW
        S.R10 = S.mem[(S.R8 + (4))] or 0
        -- 0x00032b0c JAL
        S.R1 = 0x32b10
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x32b08] = 2

EsoDoom.AotBlocks[0x32b10] = function(S)
        -- 0x00032b10 LW
        S.R10 = S.mem[(S.R8 + (8))] or 0
        -- 0x00032b14 JAL
        S.R1 = 0x32b18
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x32b10] = 2

EsoDoom.AotBlocks[0x32b18] = function(S)
        -- 0x00032b18 LW
        S.R14 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00032b1c LW
        S.R15 = S.mem[(S.R8 + (12))] or 0
        -- 0x00032b20 LUI
        S.R10 = 0xba2e9000
        -- 0x00032b24 ADDI
        S.R10 = BitAnd((S.R10 + (-1117)), 0xFFFFFFFF)
        -- 0x00032b28 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00032b2c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x00032b30 MUL
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00032b34 JAL
        S.R1 = 0x32b38
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x32b18] = 8

EsoDoom.AotBlocks[0x32b38] = function(S)
        -- 0x00032b38 LW
        S.R10 = S.mem[(S.R8 + (16))] or 0
        -- 0x00032b3c JAL
        S.R1 = 0x32b40
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x32b38] = 2

EsoDoom.AotBlocks[0x32b40] = function(S)
        -- 0x00032b40 LW
        S.R10 = S.mem[(S.R8 + (20))] or 0
        -- 0x00032b44 JAL
        S.R1 = 0x32b48
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x32b40] = 2

EsoDoom.AotBlocks[0x32b48] = function(S)
        -- 0x00032b48 LW
        S.R10 = S.mem[(S.R8 + (24))] or 0
        -- 0x00032b4c JAL
        S.R1 = 0x32b50
        S.pc = 0x2d534
        return
end
EsoDoom.AotBlockInsnCounts[0x32b48] = 2

EsoDoom.AotBlocks[0x32b50] = function(S)
        -- 0x00032b50 JAL
        S.pc = 0x322d4
        return
end
EsoDoom.AotBlockInsnCounts[0x32b50] = 1

EsoDoom.AotBlocks[0x32b54] = function(S)
        -- 0x00032b54 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032b58 LUI
        S.R10 = 0x69000
        -- 0x00032b5c ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x00032b60 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032b64 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032b68 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032b6c JAL
        S.R1 = 0x32b70
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32b54] = 7

EsoDoom.AotBlocks[0x32b70] = function(S)
        -- 0x00032b70 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032b74 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032b78 JAL
        S.pc = 0x32358
        return
end
EsoDoom.AotBlockInsnCounts[0x32b70] = 3

EsoDoom.AotBlocks[0x32b7c] = function(S)
        -- 0x00032b7c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032b80 LUI
        S.R10 = 0x69000
        -- 0x00032b84 ADDI
        S.R11 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00032b88 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032b8c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032b90 ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x00032b94 JAL
        S.R1 = 0x32b98
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32b7c] = 7

EsoDoom.AotBlocks[0x32b98] = function(S)
        -- 0x00032b98 LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00032b9c SW
        S.mem[(S.R3 + (-276))] = S.R25
        -- 0x00032ba0 JAL
        S.R1 = 0x32ba4
        S.pc = 0x52868
        return
end
EsoDoom.AotBlockInsnCounts[0x32b98] = 3

EsoDoom.AotBlocks[0x32ba4] = function(S)
        -- 0x00032ba4 SUB
        S.R25 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x00032ba8 ANDI
        S.R25 = EsoDoom.BitAnd(S.R25, 0x3)
        -- 0x00032bac BNE
        if S.R25 ~= S.R0 then S.pc = 0x3242c else S.pc = 0x32bb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x32ba4] = 3

EsoDoom.AotBlocks[0x32bb0] = function(S)
        -- 0x00032bb0 JAL
        S.pc = 0x324a8
        return
end
EsoDoom.AotBlockInsnCounts[0x32bb0] = 1

EsoDoom.AotBlocks[0x32bb4] = function(S)
        -- 0x00032bb4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032bb8 LUI
        S.R10 = 0x69000
        -- 0x00032bbc ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x00032bc0 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032bc4 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032bc8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032bcc JAL
        S.R1 = 0x32bd0
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32bb4] = 7

EsoDoom.AotBlocks[0x32bd0] = function(S)
        -- 0x00032bd0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032bd4 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032bd8 JAL
        S.pc = 0x32770
        return
end
EsoDoom.AotBlockInsnCounts[0x32bd0] = 3

EsoDoom.AotBlocks[0x32bdc] = function(S)
        -- 0x00032bdc LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032be0 LUI
        S.R10 = 0x69000
        -- 0x00032be4 ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x00032be8 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032bec ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032bf0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032bf4 JAL
        S.R1 = 0x32bf8
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32bdc] = 7

EsoDoom.AotBlocks[0x32bf8] = function(S)
        -- 0x00032bf8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032bfc SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032c00 JAL
        S.pc = 0x32748
        return
end
EsoDoom.AotBlockInsnCounts[0x32bf8] = 3

EsoDoom.AotBlocks[0x32c04] = function(S)
        -- 0x00032c04 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032c08 LUI
        S.R10 = 0x69000
        -- 0x00032c0c ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x00032c10 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032c14 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032c18 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032c1c JAL
        S.R1 = 0x32c20
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32c04] = 7

EsoDoom.AotBlocks[0x32c20] = function(S)
        -- 0x00032c20 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032c24 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032c28 JAL
        S.pc = 0x32638
        return
end
EsoDoom.AotBlockInsnCounts[0x32c20] = 3

EsoDoom.AotBlocks[0x32c2c] = function(S)
        -- 0x00032c2c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032c30 LUI
        S.R10 = 0x69000
        -- 0x00032c34 ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x00032c38 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032c3c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032c40 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032c44 JAL
        S.R1 = 0x32c48
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32c2c] = 7

EsoDoom.AotBlocks[0x32c48] = function(S)
        -- 0x00032c48 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032c4c SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032c50 JAL
        S.pc = 0x32390
        return
end
EsoDoom.AotBlockInsnCounts[0x32c48] = 3

EsoDoom.AotBlocks[0x32c54] = function(S)
        -- 0x00032c54 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032c58 LUI
        S.R10 = 0x69000
        -- 0x00032c5c ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x00032c60 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032c64 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032c68 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032c6c JAL
        S.R1 = 0x32c70
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32c54] = 7

EsoDoom.AotBlocks[0x32c70] = function(S)
        -- 0x00032c70 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032c74 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032c78 JAL
        S.pc = 0x327a8
        return
end
EsoDoom.AotBlockInsnCounts[0x32c70] = 3

EsoDoom.AotBlocks[0x32c7c] = function(S)
        -- 0x00032c7c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032c80 LUI
        S.R10 = 0x69000
        -- 0x00032c84 ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x00032c88 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032c8c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032c90 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032c94 JAL
        S.R1 = 0x32c98
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32c7c] = 7

EsoDoom.AotBlocks[0x32c98] = function(S)
        -- 0x00032c98 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00032c9c LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00032ca0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032ca4 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032ca8 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00032cac LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00032cb0 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00032cb4 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00032cb8 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00032cbc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x32c98] = 10

EsoDoom.AotBlocks[0x32cc0] = function(S)
        -- 0x00032cc0 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032cc4 LUI
        S.R10 = 0x69000
        -- 0x00032cc8 ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x00032ccc LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032cd0 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032cd4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032cd8 JAL
        S.R1 = 0x32cdc
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32cc0] = 7

EsoDoom.AotBlocks[0x32cdc] = function(S)
        -- 0x00032cdc ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032ce0 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032ce4 JAL
        S.pc = 0x32920
        return
end
EsoDoom.AotBlockInsnCounts[0x32cdc] = 3

EsoDoom.AotBlocks[0x32ce8] = function(S)
        -- 0x00032ce8 ADDI
        S.R19 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00032cec JAL
        S.pc = 0x322f0
        return
end
EsoDoom.AotBlockInsnCounts[0x32ce8] = 2

EsoDoom.AotBlocks[0x32cf0] = function(S)
        -- 0x00032cf0 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032cf4 LUI
        S.R10 = 0x69000
        -- 0x00032cf8 ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x00032cfc LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032d00 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032d04 JAL
        S.R1 = 0x32d08
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32cf0] = 6

EsoDoom.AotBlocks[0x32d08] = function(S)
        -- 0x00032d08 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032d0c SW
        S.mem[(S.R3 + (-276))] = S.R11
        -- 0x00032d10 JAL
        S.pc = 0x3294c
        return
end
EsoDoom.AotBlockInsnCounts[0x32d08] = 3

EsoDoom.AotBlocks[0x32d14] = function(S)
        -- 0x00032d14 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032d18 LUI
        S.R10 = 0x69000
        -- 0x00032d1c ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x00032d20 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032d24 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032d28 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032d2c JAL
        S.R1 = 0x32d30
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32d14] = 7

EsoDoom.AotBlocks[0x32d30] = function(S)
        -- 0x00032d30 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032d34 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032d38 JAL
        S.pc = 0x32450
        return
end
EsoDoom.AotBlockInsnCounts[0x32d30] = 3

EsoDoom.AotBlocks[0x32d3c] = function(S)
        -- 0x00032d3c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032d40 LUI
        S.R10 = 0x69000
        -- 0x00032d44 ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x00032d48 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032d4c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032d50 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032d54 JAL
        S.R1 = 0x32d58
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32d3c] = 7

EsoDoom.AotBlocks[0x32d58] = function(S)
        -- 0x00032d58 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032d5c SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032d60 JAL
        S.pc = 0x32670
        return
end
EsoDoom.AotBlockInsnCounts[0x32d58] = 3

EsoDoom.AotBlocks[0x32d64] = function(S)
        -- 0x00032d64 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032d68 LUI
        S.R10 = 0x69000
        -- 0x00032d6c ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x00032d70 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032d74 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032d78 JAL
        S.R1 = 0x32d7c
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32d64] = 6

EsoDoom.AotBlocks[0x32d7c] = function(S)
        -- 0x00032d7c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032d80 SW
        S.mem[(S.R3 + (-276))] = S.R11
        -- 0x00032d84 JAL
        S.pc = 0x323bc
        return
end
EsoDoom.AotBlockInsnCounts[0x32d7c] = 3

EsoDoom.AotBlocks[0x32d88] = function(S)
        -- 0x00032d88 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032d8c LUI
        S.R10 = 0x69000
        -- 0x00032d90 ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x00032d94 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032d98 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032d9c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032da0 JAL
        S.R1 = 0x32da4
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32d88] = 7

EsoDoom.AotBlocks[0x32da4] = function(S)
        -- 0x00032da4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032da8 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032dac JAL
        S.pc = 0x327e0
        return
end
EsoDoom.AotBlockInsnCounts[0x32da4] = 3

EsoDoom.AotBlocks[0x32db0] = function(S)
        -- 0x00032db0 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032db4 LUI
        S.R10 = 0x69000
        -- 0x00032db8 ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x00032dbc LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032dc0 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032dc4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032dc8 JAL
        S.R1 = 0x32dcc
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32db0] = 7

EsoDoom.AotBlocks[0x32dcc] = function(S)
        -- 0x00032dcc ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032dd0 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032dd4 JAL
        S.pc = 0x32a4c
        return
end
EsoDoom.AotBlockInsnCounts[0x32dcc] = 3

EsoDoom.AotBlocks[0x32dd8] = function(S)
        -- 0x00032dd8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032ddc LUI
        S.R10 = 0x69000
        -- 0x00032de0 ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x00032de4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032de8 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032dec ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032df0 JAL
        S.R1 = 0x32df4
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32dd8] = 7

EsoDoom.AotBlocks[0x32df4] = function(S)
        -- 0x00032df4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032df8 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032dfc JAL
        S.pc = 0x32978
        return
end
EsoDoom.AotBlockInsnCounts[0x32df4] = 3

EsoDoom.AotBlocks[0x32e00] = function(S)
        -- 0x00032e00 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032e04 LUI
        S.R10 = 0x69000
        -- 0x00032e08 ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x00032e0c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032e10 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032e14 JAL
        S.R1 = 0x32e18
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32e00] = 6

EsoDoom.AotBlocks[0x32e18] = function(S)
        -- 0x00032e18 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032e1c SW
        S.mem[(S.R3 + (-276))] = S.R11
        -- 0x00032e20 JAL
        S.pc = 0x3247c
        return
end
EsoDoom.AotBlockInsnCounts[0x32e18] = 3

EsoDoom.AotBlocks[0x32e24] = function(S)
        -- 0x00032e24 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032e28 LUI
        S.R10 = 0x69000
        -- 0x00032e2c ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x00032e30 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032e34 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032e38 JAL
        S.R1 = 0x32e3c
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32e24] = 6

EsoDoom.AotBlocks[0x32e3c] = function(S)
        -- 0x00032e3c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032e40 SW
        S.mem[(S.R3 + (-276))] = S.R11
        -- 0x00032e44 JAL
        S.pc = 0x3269c
        return
end
EsoDoom.AotBlockInsnCounts[0x32e3c] = 3

EsoDoom.AotBlocks[0x32e48] = function(S)
        -- 0x00032e48 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032e4c LUI
        S.R10 = 0x69000
        -- 0x00032e50 ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x00032e54 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032e58 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032e5c JAL
        S.R1 = 0x32e60
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32e48] = 6

EsoDoom.AotBlocks[0x32e60] = function(S)
        -- 0x00032e60 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032e64 SW
        S.mem[(S.R3 + (-276))] = S.R11
        -- 0x00032e68 JAL
        S.pc = 0x3280c
        return
end
EsoDoom.AotBlockInsnCounts[0x32e60] = 3

EsoDoom.AotBlocks[0x32e6c] = function(S)
        -- 0x00032e6c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032e70 LUI
        S.R10 = 0x69000
        -- 0x00032e74 ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x00032e78 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032e7c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032e80 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032e84 JAL
        S.R1 = 0x32e88
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32e6c] = 7

EsoDoom.AotBlocks[0x32e88] = function(S)
        -- 0x00032e88 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032e8c SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032e90 JAL
        S.pc = 0x32a84
        return
end
EsoDoom.AotBlockInsnCounts[0x32e88] = 3

EsoDoom.AotBlocks[0x32e94] = function(S)
        -- 0x00032e94 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032e98 LUI
        S.R10 = 0x69000
        -- 0x00032e9c ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x00032ea0 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032ea4 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032ea8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032eac JAL
        S.R1 = 0x32eb0
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32e94] = 7

EsoDoom.AotBlocks[0x32eb0] = function(S)
        -- 0x00032eb0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032eb4 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032eb8 JAL
        S.pc = 0x3255c
        return
end
EsoDoom.AotBlockInsnCounts[0x32eb0] = 3

EsoDoom.AotBlocks[0x32ebc] = function(S)
        -- 0x00032ebc LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032ec0 LUI
        S.R10 = 0x69000
        -- 0x00032ec4 ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x00032ec8 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032ecc ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032ed0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032ed4 JAL
        S.R1 = 0x32ed8
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32ebc] = 7

EsoDoom.AotBlocks[0x32ed8] = function(S)
        -- 0x00032ed8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032edc SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032ee0 JAL
        S.pc = 0x324a8
        return
end
EsoDoom.AotBlockInsnCounts[0x32ed8] = 3

EsoDoom.AotBlocks[0x32ee4] = function(S)
        -- 0x00032ee4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032ee8 LUI
        S.R10 = 0x69000
        -- 0x00032eec ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x00032ef0 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032ef4 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032ef8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032efc JAL
        S.R1 = 0x32f00
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32ee4] = 7

EsoDoom.AotBlocks[0x32f00] = function(S)
        -- 0x00032f00 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032f04 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032f08 JAL
        S.pc = 0x326c8
        return
end
EsoDoom.AotBlockInsnCounts[0x32f00] = 3

EsoDoom.AotBlocks[0x32f0c] = function(S)
        -- 0x00032f0c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032f10 LUI
        S.R10 = 0x69000
        -- 0x00032f14 ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x00032f18 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032f1c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032f20 JAL
        S.R1 = 0x32f24
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32f0c] = 6

EsoDoom.AotBlocks[0x32f24] = function(S)
        -- 0x00032f24 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032f28 SW
        S.mem[(S.R3 + (-276))] = S.R11
        -- 0x00032f2c JAL
        S.pc = 0x32ab0
        return
end
EsoDoom.AotBlockInsnCounts[0x32f24] = 3

EsoDoom.AotBlocks[0x32f30] = function(S)
        -- 0x00032f30 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032f34 LUI
        S.R10 = 0x69000
        -- 0x00032f38 ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x00032f3c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032f40 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032f44 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032f48 JAL
        S.R1 = 0x32f4c
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32f30] = 7

EsoDoom.AotBlocks[0x32f4c] = function(S)
        -- 0x00032f4c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032f50 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032f54 JAL
        S.pc = 0x32838
        return
end
EsoDoom.AotBlockInsnCounts[0x32f4c] = 3

EsoDoom.AotBlocks[0x32f58] = function(S)
        -- 0x00032f58 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032f5c LUI
        S.R10 = 0x69000
        -- 0x00032f60 ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x00032f64 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032f68 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032f6c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032f70 JAL
        S.R1 = 0x32f74
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32f58] = 7

EsoDoom.AotBlocks[0x32f74] = function(S)
        -- 0x00032f74 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032f78 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032f7c JAL
        S.pc = 0x32594
        return
end
EsoDoom.AotBlockInsnCounts[0x32f74] = 3

EsoDoom.AotBlocks[0x32f80] = function(S)
        -- 0x00032f80 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032f84 LUI
        S.R10 = 0x69000
        -- 0x00032f88 ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x00032f8c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032f90 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032f94 JAL
        S.R1 = 0x32f98
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x32f80] = 6

EsoDoom.AotBlocks[0x32f98] = function(S)
        -- 0x00032f98 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032f9c SW
        S.mem[(S.R3 + (-276))] = S.R11
        -- 0x00032fa0 JAL
        S.pc = 0x325c0
        return
end
EsoDoom.AotBlockInsnCounts[0x32f98] = 3

EsoDoom.AotBlocks[0x32fa4] = function(S)
        -- 0x00032fa4 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x00032fa8 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x00032fac SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x00032fb0 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x00032fb4 LUI
        S.R18 = 0x6b000
        -- 0x00032fb8 LUI
        S.R19 = 0x6a000
        -- 0x00032fbc LUI
        S.R15 = 0x6a000
        -- 0x00032fc0 LUI
        S.R20 = 0x26000
        -- 0x00032fc4 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x00032fc8 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x00032fcc SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x00032fd0 SW
        S.mem[(S.R2 + (24))] = S.R24
        -- 0x00032fd4 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x00032fd8 SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x00032fdc SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x00032fe0 ADDI
        S.R18 = BitAnd((S.R18 + (516)), 0xFFFFFFFF)
        -- 0x00032fe4 ADDI
        S.R19 = BitAnd((S.R19 + (-2004)), 0xFFFFFFFF)
        -- 0x00032fe8 ADDI
        S.R24 = BitAnd((S.R15 + (-1892)), 0xFFFFFFFF)
        -- 0x00032fec ADDI
        S.R20 = BitAnd((S.R20 + (1288)), 0xFFFFFFFF)
        -- 0x00032ff0 ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032ff4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00032ff8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032ffc ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00033000 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00033004 JAL
        S.R1 = 0x33008
        S.pc = 0x52848
        return
end
EsoDoom.AotBlockInsnCounts[0x32fa4] = 25

EsoDoom.AotBlocks[0x32ff4] = function(S)
        -- 0x00032ff4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00032ff8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032ffc ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00033000 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00033004 JAL
        S.R1 = 0x33008
        S.pc = 0x52848
        return
end
EsoDoom.AotBlockInsnCounts[0x32ff4] = 5

EsoDoom.AotBlocks[0x33008] = function(S)
        -- 0x00033008 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0003300c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00033010 BEQ
        if S.R10 == S.R0 then S.pc = 0x33864 else S.pc = 0x33014 end
        return
end
EsoDoom.AotBlockInsnCounts[0x33008] = 3

EsoDoom.AotBlocks[0x33014] = function(S)
        -- 0x00033014 LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033018 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0003301c BLTU
        if S.R15 < S.R11 then S.pc = 0x33884 else S.pc = 0x33020 end
        return
end
EsoDoom.AotBlockInsnCounts[0x33014] = 3

EsoDoom.AotBlocks[0x33020] = function(S)
        -- 0x00033020 SLLI
        S.R11 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x00033024 ADD
        S.R11 = BitAnd((S.R18 + S.R11), 0xFFFFFFFF)
        -- 0x00033028 LW
        S.R15 = S.mem[(S.R11 + (0))] or 0
        -- 0x0003302c JALR
        do local t = S.R15 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x33020] = 4

EsoDoom.AotBlocks[0x33028] = function(S)
        -- 0x00033028 LW
        S.R15 = S.mem[(S.R11 + (0))] or 0
        -- 0x0003302c JALR
        do local t = S.R15 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x33028] = 2

EsoDoom.AotBlocks[0x33030] = function(S)
        -- 0x00033030 LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00033034 JAL
        S.R1 = 0x33038
        S.pc = 0x52868
        return
end
EsoDoom.AotBlockInsnCounts[0x33030] = 2

EsoDoom.AotBlocks[0x33038] = function(S)
        -- 0x00033038 SUB
        S.R22 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x0003303c ANDI
        S.R22 = EsoDoom.BitAnd(S.R22, 0x3)
        -- 0x00033040 BEQ
        if S.R22 == S.R0 then S.pc = 0x330b4 else S.pc = 0x33044 end
        return
end
EsoDoom.AotBlockInsnCounts[0x33038] = 3

EsoDoom.AotBlocks[0x33044] = function(S)
        -- 0x00033044 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00033048 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003304c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00033050 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00033054 JAL
        S.R1 = 0x33058
        S.pc = 0x52848
        return
end
EsoDoom.AotBlockInsnCounts[0x33044] = 5

EsoDoom.AotBlocks[0x33058] = function(S)
        -- 0x00033058 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0003305c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00033060 BEQ
        if S.R10 == S.R0 then S.pc = 0x33be4 else S.pc = 0x33064 end
        return
end
EsoDoom.AotBlockInsnCounts[0x33058] = 3

EsoDoom.AotBlocks[0x33064] = function(S)
        -- 0x00033064 ADDI
        S.R23 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033068 BEQ
        if S.R22 == S.R23 then S.pc = 0x330b4 else S.pc = 0x3306c end
        return
end
EsoDoom.AotBlockInsnCounts[0x33064] = 2

EsoDoom.AotBlocks[0x3306c] = function(S)
        -- 0x0003306c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00033070 ADDI
        S.R12 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00033074 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00033078 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0003307c JAL
        S.R1 = 0x33080
        S.pc = 0x52848
        return
end
EsoDoom.AotBlockInsnCounts[0x3306c] = 5

EsoDoom.AotBlocks[0x33080] = function(S)
        -- 0x00033080 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00033084 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00033088 BEQ
        if S.R10 == S.R0 then S.pc = 0x338b4 else S.pc = 0x3308c end
        return
end
EsoDoom.AotBlockInsnCounts[0x33080] = 3

EsoDoom.AotBlocks[0x3308c] = function(S)
        -- 0x0003308c ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00033090 BNE
        if S.R22 ~= S.R15 then S.pc = 0x330b4 else S.pc = 0x33094 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3308c] = 2

EsoDoom.AotBlocks[0x33094] = function(S)
        -- 0x00033094 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00033098 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003309c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000330a0 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x000330a4 JAL
        S.R1 = 0x330a8
        S.pc = 0x52848
        return
end
EsoDoom.AotBlockInsnCounts[0x33094] = 5

EsoDoom.AotBlocks[0x330a8] = function(S)
        -- 0x000330a8 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000330ac OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000330b0 BEQ
        if S.R10 == S.R0 then S.pc = 0x339b4 else S.pc = 0x330b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x330a8] = 3

EsoDoom.AotBlocks[0x330b4] = function(S)
        -- 0x000330b4 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000330b8 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000330bc ADDI
        S.R10 = BitAnd((S.R0 + (28)), 0xFFFFFFFF)
        -- 0x000330c0 JAL
        S.R1 = 0x330c4
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x330b4] = 4

EsoDoom.AotBlocks[0x330c4] = function(S)
        -- 0x000330c4 ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000330c8 JAL
        S.R1 = 0x330cc
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x330c4] = 2

EsoDoom.AotBlocks[0x330cc] = function(S)
        -- 0x000330cc SW
        S.mem[(S.R22 + (0))] = S.R10
        -- 0x000330d0 JAL
        S.R1 = 0x330d4
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x330cc] = 2

EsoDoom.AotBlocks[0x330d4] = function(S)
        -- 0x000330d4 SW
        S.mem[(S.R22 + (4))] = S.R10
        -- 0x000330d8 JAL
        S.R1 = 0x330dc
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x330d4] = 2

EsoDoom.AotBlocks[0x330dc] = function(S)
        -- 0x000330dc SW
        S.mem[(S.R22 + (8))] = S.R10
        -- 0x000330e0 JAL
        S.R1 = 0x330e4
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x330dc] = 2

EsoDoom.AotBlocks[0x330e4] = function(S)
        -- 0x000330e4 ADDI
        S.R15 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x000330e8 MUL
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000330ec LW
        S.R15 = S.mem[(S.R3 + (-192))] or 0
        -- 0x000330f0 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x000330f4 SW
        S.mem[(S.R22 + (12))] = S.R15
        -- 0x000330f8 JAL
        S.R1 = 0x330fc
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x330e4] = 6

EsoDoom.AotBlocks[0x330fc] = function(S)
        -- 0x000330fc SW
        S.mem[(S.R22 + (16))] = S.R10
        -- 0x00033100 JAL
        S.R1 = 0x33104
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x330fc] = 2

EsoDoom.AotBlocks[0x33104] = function(S)
        -- 0x00033104 SW
        S.mem[(S.R22 + (20))] = S.R10
        -- 0x00033108 JAL
        S.R1 = 0x3310c
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x33104] = 2

EsoDoom.AotBlocks[0x3310c] = function(S)
        -- 0x0003310c SW
        S.mem[(S.R22 + (24))] = S.R10
        -- 0x00033110 SW
        S.mem[(S.R22 + (8))] = S.R20
        -- 0x00033114 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00033118 JAL
        S.R1 = 0x3311c
        S.pc = 0x39014
        return
end
EsoDoom.AotBlockInsnCounts[0x3310c] = 4

EsoDoom.AotBlocks[0x3311c] = function(S)
        -- 0x0003311c JAL
        S.pc = 0x32ff4
        return
end
EsoDoom.AotBlockInsnCounts[0x3311c] = 1

EsoDoom.AotBlocks[0x33120] = function(S)
        -- 0x00033120 LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00033124 JAL
        S.R1 = 0x33128
        S.pc = 0x52868
        return
end
EsoDoom.AotBlockInsnCounts[0x33120] = 2

EsoDoom.AotBlocks[0x33128] = function(S)
        -- 0x00033128 SUB
        S.R22 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x0003312c ANDI
        S.R22 = EsoDoom.BitAnd(S.R22, 0x3)
        -- 0x00033130 BEQ
        if S.R22 == S.R0 then S.pc = 0x331a4 else S.pc = 0x33134 end
        return
end
EsoDoom.AotBlockInsnCounts[0x33128] = 3

EsoDoom.AotBlocks[0x33134] = function(S)
        -- 0x00033134 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00033138 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003313c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00033140 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00033144 JAL
        S.R1 = 0x33148
        S.pc = 0x52848
        return
end
EsoDoom.AotBlockInsnCounts[0x33134] = 5

EsoDoom.AotBlocks[0x33148] = function(S)
        -- 0x00033148 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0003314c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00033150 BEQ
        if S.R10 == S.R0 then S.pc = 0x33b94 else S.pc = 0x33154 end
        return
end
EsoDoom.AotBlockInsnCounts[0x33148] = 3

EsoDoom.AotBlocks[0x33154] = function(S)
        -- 0x00033154 ADDI
        S.R23 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033158 BEQ
        if S.R22 == S.R23 then S.pc = 0x331a4 else S.pc = 0x3315c end
        return
end
EsoDoom.AotBlockInsnCounts[0x33154] = 2

EsoDoom.AotBlocks[0x3315c] = function(S)
        -- 0x0003315c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00033160 ADDI
        S.R12 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00033164 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00033168 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0003316c JAL
        S.R1 = 0x33170
        S.pc = 0x52848
        return
end
EsoDoom.AotBlockInsnCounts[0x3315c] = 5

EsoDoom.AotBlocks[0x33170] = function(S)
        -- 0x00033170 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00033174 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00033178 BEQ
        if S.R10 == S.R0 then S.pc = 0x338d8 else S.pc = 0x3317c end
        return
end
EsoDoom.AotBlockInsnCounts[0x33170] = 3

EsoDoom.AotBlocks[0x3317c] = function(S)
        -- 0x0003317c ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00033180 BNE
        if S.R22 ~= S.R15 then S.pc = 0x331a4 else S.pc = 0x33184 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3317c] = 2

EsoDoom.AotBlocks[0x33184] = function(S)
        -- 0x00033184 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00033188 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003318c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00033190 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00033194 JAL
        S.R1 = 0x33198
        S.pc = 0x52848
        return
end
EsoDoom.AotBlockInsnCounts[0x33184] = 5

EsoDoom.AotBlocks[0x33198] = function(S)
        -- 0x00033198 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0003319c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000331a0 BEQ
        if S.R10 == S.R0 then S.pc = 0x33a7c else S.pc = 0x331a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x33198] = 3

EsoDoom.AotBlocks[0x331a4] = function(S)
        -- 0x000331a4 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000331a8 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000331ac ADDI
        S.R10 = BitAnd((S.R0 + (36)), 0xFFFFFFFF)
        -- 0x000331b0 JAL
        S.R1 = 0x331b4
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x331a4] = 4

EsoDoom.AotBlocks[0x331b4] = function(S)
        -- 0x000331b4 ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000331b8 JAL
        S.R1 = 0x331bc
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x331b4] = 2

EsoDoom.AotBlocks[0x331bc] = function(S)
        -- 0x000331bc SW
        S.mem[(S.R22 + (0))] = S.R10
        -- 0x000331c0 JAL
        S.R1 = 0x331c4
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x331bc] = 2

EsoDoom.AotBlocks[0x331c4] = function(S)
        -- 0x000331c4 SW
        S.mem[(S.R22 + (4))] = S.R10
        -- 0x000331c8 JAL
        S.R1 = 0x331cc
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x331c4] = 2

EsoDoom.AotBlocks[0x331cc] = function(S)
        -- 0x000331cc SW
        S.mem[(S.R22 + (8))] = S.R10
        -- 0x000331d0 JAL
        S.R1 = 0x331d4
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x331cc] = 2

EsoDoom.AotBlocks[0x331d4] = function(S)
        -- 0x000331d4 ADDI
        S.R15 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x000331d8 MUL
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000331dc LW
        S.R15 = S.mem[(S.R3 + (-192))] or 0
        -- 0x000331e0 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x000331e4 SW
        S.mem[(S.R22 + (12))] = S.R15
        -- 0x000331e8 JAL
        S.R1 = 0x331ec
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x331d4] = 6

EsoDoom.AotBlocks[0x331e0] = function(S)
        -- 0x000331e0 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x000331e4 SW
        S.mem[(S.R22 + (12))] = S.R15
        -- 0x000331e8 JAL
        S.R1 = 0x331ec
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x331e0] = 3

EsoDoom.AotBlocks[0x331ec] = function(S)
        -- 0x000331ec SW
        S.mem[(S.R22 + (16))] = S.R10
        -- 0x000331f0 JAL
        S.R1 = 0x331f4
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x331ec] = 2

EsoDoom.AotBlocks[0x331f4] = function(S)
        -- 0x000331f4 SW
        S.mem[(S.R22 + (20))] = S.R10
        -- 0x000331f8 JAL
        S.R1 = 0x331fc
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x331f4] = 2

EsoDoom.AotBlocks[0x331fc] = function(S)
        -- 0x000331fc SW
        S.mem[(S.R22 + (24))] = S.R10
        -- 0x00033200 JAL
        S.R1 = 0x33204
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x331fc] = 2

EsoDoom.AotBlocks[0x33204] = function(S)
        -- 0x00033204 SW
        S.mem[(S.R22 + (28))] = S.R10
        -- 0x00033208 JAL
        S.R1 = 0x3320c
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x33204] = 2

EsoDoom.AotBlocks[0x3320c] = function(S)
        -- 0x0003320c LUI
        S.R15 = 0x26000
        -- 0x00033210 ADDI
        S.R15 = BitAnd((S.R15 + (1220)), 0xFFFFFFFF)
        -- 0x00033214 SW
        S.mem[(S.R22 + (32))] = S.R10
        -- 0x00033218 SW
        S.mem[(S.R22 + (8))] = S.R15
        -- 0x0003321c ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00033220 JAL
        S.R1 = 0x33224
        S.pc = 0x39014
        return
end
EsoDoom.AotBlockInsnCounts[0x3320c] = 6

EsoDoom.AotBlocks[0x33224] = function(S)
        -- 0x00033224 JAL
        S.pc = 0x32ff4
        return
end
EsoDoom.AotBlockInsnCounts[0x33224] = 1

EsoDoom.AotBlocks[0x33228] = function(S)
        -- 0x00033228 LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0003322c JAL
        S.R1 = 0x33230
        S.pc = 0x52868
        return
end
EsoDoom.AotBlockInsnCounts[0x33228] = 2

EsoDoom.AotBlocks[0x33230] = function(S)
        -- 0x00033230 SUB
        S.R22 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x00033234 ANDI
        S.R22 = EsoDoom.BitAnd(S.R22, 0x3)
        -- 0x00033238 BEQ
        if S.R22 == S.R0 then S.pc = 0x332ac else S.pc = 0x3323c end
        return
end
EsoDoom.AotBlockInsnCounts[0x33230] = 3

EsoDoom.AotBlocks[0x3323c] = function(S)
        -- 0x0003323c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00033240 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033244 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00033248 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0003324c JAL
        S.R1 = 0x33250
        S.pc = 0x52848
        return
end
EsoDoom.AotBlockInsnCounts[0x3323c] = 5

EsoDoom.AotBlocks[0x33250] = function(S)
        -- 0x00033250 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00033254 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00033258 BEQ
        if S.R10 == S.R0 then S.pc = 0x33bbc else S.pc = 0x3325c end
        return
end
EsoDoom.AotBlockInsnCounts[0x33250] = 3

EsoDoom.AotBlocks[0x3325c] = function(S)
        -- 0x0003325c ADDI
        S.R23 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033260 BEQ
        if S.R22 == S.R23 then S.pc = 0x332ac else S.pc = 0x33264 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3325c] = 2

EsoDoom.AotBlocks[0x33264] = function(S)
        -- 0x00033264 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00033268 ADDI
        S.R12 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0003326c ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00033270 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00033274 JAL
        S.R1 = 0x33278
        S.pc = 0x52848
        return
end
EsoDoom.AotBlockInsnCounts[0x33264] = 5

EsoDoom.AotBlocks[0x33278] = function(S)
        -- 0x00033278 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0003327c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00033280 BEQ
        if S.R10 == S.R0 then S.pc = 0x338fc else S.pc = 0x33284 end
        return
end
EsoDoom.AotBlockInsnCounts[0x33278] = 3

EsoDoom.AotBlocks[0x33284] = function(S)
        -- 0x00033284 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00033288 BNE
        if S.R22 ~= S.R15 then S.pc = 0x332ac else S.pc = 0x3328c end
        return
end
EsoDoom.AotBlockInsnCounts[0x33284] = 2

EsoDoom.AotBlocks[0x3328c] = function(S)
        -- 0x0003328c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00033290 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033294 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00033298 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0003329c JAL
        S.R1 = 0x332a0
        S.pc = 0x52848
        return
end
EsoDoom.AotBlockInsnCounts[0x3328c] = 5

EsoDoom.AotBlocks[0x332a0] = function(S)
        -- 0x000332a0 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000332a4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000332a8 BEQ
        if S.R10 == S.R0 then S.pc = 0x3398c else S.pc = 0x332ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x332a0] = 3

EsoDoom.AotBlocks[0x332ac] = function(S)
        -- 0x000332ac ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000332b0 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000332b4 ADDI
        S.R10 = BitAnd((S.R0 + (36)), 0xFFFFFFFF)
        -- 0x000332b8 JAL
        S.R1 = 0x332bc
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x332ac] = 4

EsoDoom.AotBlocks[0x332bc] = function(S)
        -- 0x000332bc ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000332c0 JAL
        S.R1 = 0x332c4
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x332bc] = 2

EsoDoom.AotBlocks[0x332c4] = function(S)
        -- 0x000332c4 SW
        S.mem[(S.R22 + (0))] = S.R10
        -- 0x000332c8 JAL
        S.R1 = 0x332cc
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x332c4] = 2

EsoDoom.AotBlocks[0x332cc] = function(S)
        -- 0x000332cc SW
        S.mem[(S.R22 + (4))] = S.R10
        -- 0x000332d0 JAL
        S.R1 = 0x332d4
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x332cc] = 2

EsoDoom.AotBlocks[0x332d4] = function(S)
        -- 0x000332d4 SW
        S.mem[(S.R22 + (8))] = S.R10
        -- 0x000332d8 JAL
        S.R1 = 0x332dc
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x332d4] = 2

EsoDoom.AotBlocks[0x332dc] = function(S)
        -- 0x000332dc ADDI
        S.R15 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x000332e0 MUL
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000332e4 LW
        S.R15 = S.mem[(S.R3 + (-192))] or 0
        -- 0x000332e8 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x000332ec SW
        S.mem[(S.R22 + (12))] = S.R15
        -- 0x000332f0 JAL
        S.R1 = 0x332f4
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x332dc] = 6

EsoDoom.AotBlocks[0x332f4] = function(S)
        -- 0x000332f4 SW
        S.mem[(S.R22 + (16))] = S.R10
        -- 0x000332f8 JAL
        S.R1 = 0x332fc
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x332f4] = 2

EsoDoom.AotBlocks[0x332fc] = function(S)
        -- 0x000332fc SW
        S.mem[(S.R22 + (20))] = S.R10
        -- 0x00033300 JAL
        S.R1 = 0x33304
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x332fc] = 2

EsoDoom.AotBlocks[0x33304] = function(S)
        -- 0x00033304 SW
        S.mem[(S.R22 + (24))] = S.R10
        -- 0x00033308 JAL
        S.R1 = 0x3330c
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x33304] = 2

EsoDoom.AotBlocks[0x3330c] = function(S)
        -- 0x0003330c SW
        S.mem[(S.R22 + (28))] = S.R10
        -- 0x00033310 JAL
        S.R1 = 0x33314
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x3330c] = 2

EsoDoom.AotBlocks[0x33314] = function(S)
        -- 0x00033314 LUI
        S.R15 = 0x26000
        -- 0x00033318 ADDI
        S.R15 = BitAnd((S.R15 + (1504)), 0xFFFFFFFF)
        -- 0x0003331c SW
        S.mem[(S.R22 + (32))] = S.R10
        -- 0x00033320 SW
        S.mem[(S.R22 + (8))] = S.R15
        -- 0x00033324 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00033328 JAL
        S.R1 = 0x3332c
        S.pc = 0x39014
        return
end
EsoDoom.AotBlockInsnCounts[0x33314] = 6

EsoDoom.AotBlocks[0x3332c] = function(S)
        -- 0x0003332c JAL
        S.pc = 0x32ff4
        return
end
EsoDoom.AotBlockInsnCounts[0x3332c] = 1

EsoDoom.AotBlocks[0x33330] = function(S)
        -- 0x00033330 LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00033334 JAL
        S.R1 = 0x33338
        S.pc = 0x52868
        return
end
EsoDoom.AotBlockInsnCounts[0x33330] = 2

EsoDoom.AotBlocks[0x33338] = function(S)
        -- 0x00033338 SUB
        S.R22 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x0003333c ANDI
        S.R22 = EsoDoom.BitAnd(S.R22, 0x3)
        -- 0x00033340 BEQ
        if S.R22 == S.R0 then S.pc = 0x333b4 else S.pc = 0x33344 end
        return
end
EsoDoom.AotBlockInsnCounts[0x33338] = 3

EsoDoom.AotBlocks[0x33344] = function(S)
        -- 0x00033344 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00033348 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003334c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00033350 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00033354 JAL
        S.R1 = 0x33358
        S.pc = 0x52848
        return
end
EsoDoom.AotBlockInsnCounts[0x33344] = 5

EsoDoom.AotBlocks[0x33358] = function(S)
        -- 0x00033358 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0003335c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00033360 BEQ
        if S.R10 == S.R0 then S.pc = 0x33b44 else S.pc = 0x33364 end
        return
end
EsoDoom.AotBlockInsnCounts[0x33358] = 3

EsoDoom.AotBlocks[0x33364] = function(S)
        -- 0x00033364 ADDI
        S.R23 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033368 BEQ
        if S.R22 == S.R23 then S.pc = 0x333b4 else S.pc = 0x3336c end
        return
end
EsoDoom.AotBlockInsnCounts[0x33364] = 2

EsoDoom.AotBlocks[0x3336c] = function(S)
        -- 0x0003336c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00033370 ADDI
        S.R12 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00033374 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00033378 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0003337c JAL
        S.R1 = 0x33380
        S.pc = 0x52848
        return
end
EsoDoom.AotBlockInsnCounts[0x3336c] = 5

EsoDoom.AotBlocks[0x33380] = function(S)
        -- 0x00033380 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00033384 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00033388 BEQ
        if S.R10 == S.R0 then S.pc = 0x33920 else S.pc = 0x3338c end
        return
end
EsoDoom.AotBlockInsnCounts[0x33380] = 3

EsoDoom.AotBlocks[0x3338c] = function(S)
        -- 0x0003338c ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00033390 BNE
        if S.R22 ~= S.R15 then S.pc = 0x333b4 else S.pc = 0x33394 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3338c] = 2

EsoDoom.AotBlocks[0x33394] = function(S)
        -- 0x00033394 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00033398 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003339c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000333a0 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x000333a4 JAL
        S.R1 = 0x333a8
        S.pc = 0x52848
        return
end
EsoDoom.AotBlockInsnCounts[0x33394] = 5

EsoDoom.AotBlocks[0x333a8] = function(S)
        -- 0x000333a8 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000333ac OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000333b0 BEQ
        if S.R10 == S.R0 then S.pc = 0x33a04 else S.pc = 0x333b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x333a8] = 3

EsoDoom.AotBlocks[0x333b4] = function(S)
        -- 0x000333b4 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000333b8 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000333bc ADDI
        S.R10 = BitAnd((S.R0 + (56)), 0xFFFFFFFF)
        -- 0x000333c0 JAL
        S.R1 = 0x333c4
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x333b4] = 4

EsoDoom.AotBlocks[0x333c4] = function(S)
        -- 0x000333c4 ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000333c8 JAL
        S.R1 = 0x333cc
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x333c4] = 2

EsoDoom.AotBlocks[0x333cc] = function(S)
        -- 0x000333cc SW
        S.mem[(S.R22 + (0))] = S.R10
        -- 0x000333d0 JAL
        S.R1 = 0x333d4
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x333cc] = 2

EsoDoom.AotBlocks[0x333d4] = function(S)
        -- 0x000333d4 SW
        S.mem[(S.R22 + (4))] = S.R10
        -- 0x000333d8 JAL
        S.R1 = 0x333dc
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x333d4] = 2

EsoDoom.AotBlocks[0x333dc] = function(S)
        -- 0x000333dc SW
        S.mem[(S.R22 + (8))] = S.R10
        -- 0x000333e0 JAL
        S.R1 = 0x333e4
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x333dc] = 2

EsoDoom.AotBlocks[0x333e4] = function(S)
        -- 0x000333e4 ADDI
        S.R15 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x000333e8 MUL
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000333ec LW
        S.R15 = S.mem[(S.R3 + (-192))] or 0
        -- 0x000333f0 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x000333f4 SW
        S.mem[(S.R22 + (12))] = S.R15
        -- 0x000333f8 JAL
        S.R1 = 0x333fc
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x333e4] = 6

EsoDoom.AotBlocks[0x333fc] = function(S)
        -- 0x000333fc SW
        S.mem[(S.R22 + (16))] = S.R10
        -- 0x00033400 JAL
        S.R1 = 0x33404
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x333fc] = 2

EsoDoom.AotBlocks[0x33404] = function(S)
        -- 0x00033404 SW
        S.mem[(S.R22 + (20))] = S.R10
        -- 0x00033408 JAL
        S.R1 = 0x3340c
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x33404] = 2

EsoDoom.AotBlocks[0x3340c] = function(S)
        -- 0x0003340c SW
        S.mem[(S.R22 + (24))] = S.R10
        -- 0x00033410 JAL
        S.R1 = 0x33414
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x3340c] = 2

EsoDoom.AotBlocks[0x33414] = function(S)
        -- 0x00033414 SW
        S.mem[(S.R22 + (28))] = S.R10
        -- 0x00033418 JAL
        S.R1 = 0x3341c
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x33414] = 2

EsoDoom.AotBlocks[0x3341c] = function(S)
        -- 0x0003341c SW
        S.mem[(S.R22 + (32))] = S.R10
        -- 0x00033420 JAL
        S.R1 = 0x33424
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x3341c] = 2

EsoDoom.AotBlocks[0x33424] = function(S)
        -- 0x00033424 SW
        S.mem[(S.R22 + (36))] = S.R10
        -- 0x00033428 JAL
        S.R1 = 0x3342c
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x33424] = 2

EsoDoom.AotBlocks[0x3342c] = function(S)
        -- 0x0003342c SW
        S.mem[(S.R22 + (40))] = S.R10
        -- 0x00033430 JAL
        S.R1 = 0x33434
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x3342c] = 2

EsoDoom.AotBlocks[0x33434] = function(S)
        -- 0x00033434 SW
        S.mem[(S.R22 + (44))] = S.R10
        -- 0x00033438 JAL
        S.R1 = 0x3343c
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x33434] = 2

EsoDoom.AotBlocks[0x3343c] = function(S)
        -- 0x0003343c SW
        S.mem[(S.R22 + (48))] = S.R10
        -- 0x00033440 JAL
        S.R1 = 0x33444
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x3343c] = 2

EsoDoom.AotBlocks[0x33444] = function(S)
        -- 0x00033444 LW
        S.R14 = S.mem[(S.R22 + (12))] or 0
        -- 0x00033448 LW
        S.R15 = S.mem[(S.R22 + (8))] or 0
        -- 0x0003344c SW
        S.mem[(S.R22 + (52))] = S.R10
        -- 0x00033450 SW
        S.mem[(S.R14 + (76))] = S.R22
        -- 0x00033454 BEQ
        if S.R15 == S.R0 then S.pc = 0x33464 else S.pc = 0x33458 end
        return
end
EsoDoom.AotBlockInsnCounts[0x33444] = 5

EsoDoom.AotBlocks[0x3344c] = function(S)
        -- 0x0003344c SW
        S.mem[(S.R22 + (52))] = S.R10
        -- 0x00033450 SW
        S.mem[(S.R14 + (76))] = S.R22
        -- 0x00033454 BEQ
        if S.R15 == S.R0 then S.pc = 0x33464 else S.pc = 0x33458 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3344c] = 3

EsoDoom.AotBlocks[0x33458] = function(S)
        -- 0x00033458 LUI
        S.R15 = 0x2b000
        -- 0x0003345c ADDI
        S.R15 = BitAnd((S.R15 + (1968)), 0xFFFFFFFF)
        -- 0x00033460 SW
        S.mem[(S.R22 + (8))] = S.R15
        -- 0x00033464 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00033468 JAL
        S.R1 = 0x3346c
        S.pc = 0x39014
        return
end
EsoDoom.AotBlockInsnCounts[0x33458] = 5

EsoDoom.AotBlocks[0x33464] = function(S)
        -- 0x00033464 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00033468 JAL
        S.R1 = 0x3346c
        S.pc = 0x39014
        return
end
EsoDoom.AotBlockInsnCounts[0x33464] = 2

EsoDoom.AotBlocks[0x3346c] = function(S)
        -- 0x0003346c ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00033470 JAL
        S.R1 = 0x33474
        S.pc = 0x2bc70
        return
end
EsoDoom.AotBlockInsnCounts[0x3346c] = 2

EsoDoom.AotBlocks[0x33474] = function(S)
        -- 0x00033474 JAL
        S.pc = 0x32ff4
        return
end
EsoDoom.AotBlockInsnCounts[0x33474] = 1

EsoDoom.AotBlocks[0x33478] = function(S)
        -- 0x00033478 LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0003347c JAL
        S.R1 = 0x33480
        S.pc = 0x52868
        return
end
EsoDoom.AotBlockInsnCounts[0x33478] = 2

EsoDoom.AotBlocks[0x33480] = function(S)
        -- 0x00033480 SUB
        S.R22 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x00033484 ANDI
        S.R22 = EsoDoom.BitAnd(S.R22, 0x3)
        -- 0x00033488 BEQ
        if S.R22 == S.R0 then S.pc = 0x334fc else S.pc = 0x3348c end
        return
end
EsoDoom.AotBlockInsnCounts[0x33480] = 3

EsoDoom.AotBlocks[0x3348c] = function(S)
        -- 0x0003348c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00033490 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033494 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00033498 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0003349c JAL
        S.R1 = 0x334a0
        S.pc = 0x52848
        return
end
EsoDoom.AotBlockInsnCounts[0x3348c] = 5

EsoDoom.AotBlocks[0x334a0] = function(S)
        -- 0x000334a0 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000334a4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000334a8 BEQ
        if S.R10 == S.R0 then S.pc = 0x33b6c else S.pc = 0x334ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x334a0] = 3

EsoDoom.AotBlocks[0x334ac] = function(S)
        -- 0x000334ac ADDI
        S.R23 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000334b0 BEQ
        if S.R22 == S.R23 then S.pc = 0x334fc else S.pc = 0x334b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x334ac] = 2

EsoDoom.AotBlocks[0x334b4] = function(S)
        -- 0x000334b4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000334b8 ADDI
        S.R12 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000334bc ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000334c0 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x000334c4 JAL
        S.R1 = 0x334c8
        S.pc = 0x52848
        return
end
EsoDoom.AotBlockInsnCounts[0x334b4] = 5

EsoDoom.AotBlocks[0x334c8] = function(S)
        -- 0x000334c8 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000334cc OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000334d0 BEQ
        if S.R10 == S.R0 then S.pc = 0x33944 else S.pc = 0x334d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x334c8] = 3

EsoDoom.AotBlocks[0x334d4] = function(S)
        -- 0x000334d4 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000334d8 BNE
        if S.R22 ~= S.R15 then S.pc = 0x334fc else S.pc = 0x334dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x334d4] = 2

EsoDoom.AotBlocks[0x334dc] = function(S)
        -- 0x000334dc LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000334e0 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000334e4 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000334e8 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x000334ec JAL
        S.R1 = 0x334f0
        S.pc = 0x52848
        return
end
EsoDoom.AotBlockInsnCounts[0x334dc] = 5

EsoDoom.AotBlocks[0x334f0] = function(S)
        -- 0x000334f0 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000334f4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000334f8 BEQ
        if S.R10 == S.R0 then S.pc = 0x339dc else S.pc = 0x334fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x334f0] = 3

EsoDoom.AotBlocks[0x334fc] = function(S)
        -- 0x000334fc ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00033500 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00033504 ADDI
        S.R10 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x00033508 JAL
        S.R1 = 0x3350c
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x334fc] = 4

EsoDoom.AotBlocks[0x3350c] = function(S)
        -- 0x0003350c ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00033510 JAL
        S.R1 = 0x33514
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x3350c] = 2

EsoDoom.AotBlocks[0x33514] = function(S)
        -- 0x00033514 SW
        S.mem[(S.R22 + (0))] = S.R10
        -- 0x00033518 JAL
        S.R1 = 0x3351c
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x33514] = 2

EsoDoom.AotBlocks[0x3351c] = function(S)
        -- 0x0003351c SW
        S.mem[(S.R22 + (4))] = S.R10
        -- 0x00033520 JAL
        S.R1 = 0x33524
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x3351c] = 2

EsoDoom.AotBlocks[0x33524] = function(S)
        -- 0x00033524 SW
        S.mem[(S.R22 + (8))] = S.R10
        -- 0x00033528 JAL
        S.R1 = 0x3352c
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x33524] = 2

EsoDoom.AotBlocks[0x3352c] = function(S)
        -- 0x0003352c SW
        S.mem[(S.R22 + (12))] = S.R10
        -- 0x00033530 JAL
        S.R1 = 0x33534
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x3352c] = 2

EsoDoom.AotBlocks[0x33534] = function(S)
        -- 0x00033534 ADDI
        S.R15 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x00033538 MUL
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0003353c LW
        S.R15 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00033540 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00033544 SW
        S.mem[(S.R22 + (16))] = S.R15
        -- 0x00033548 JAL
        S.R1 = 0x3354c
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x33534] = 6

EsoDoom.AotBlocks[0x3354c] = function(S)
        -- 0x0003354c SW
        S.mem[(S.R22 + (20))] = S.R10
        -- 0x00033550 JAL
        S.R1 = 0x33554
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x3354c] = 2

EsoDoom.AotBlocks[0x33554] = function(S)
        -- 0x00033554 SW
        S.mem[(S.R22 + (24))] = S.R10
        -- 0x00033558 JAL
        S.R1 = 0x3355c
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x33554] = 2

EsoDoom.AotBlocks[0x3355c] = function(S)
        -- 0x0003355c SW
        S.mem[(S.R22 + (28))] = S.R10
        -- 0x00033560 JAL
        S.R1 = 0x33564
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x3355c] = 2

EsoDoom.AotBlocks[0x33564] = function(S)
        -- 0x00033564 SW
        S.mem[(S.R22 + (32))] = S.R10
        -- 0x00033568 JAL
        S.R1 = 0x3356c
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x33564] = 2

EsoDoom.AotBlocks[0x3356c] = function(S)
        -- 0x0003356c SW
        S.mem[(S.R22 + (36))] = S.R10
        -- 0x00033570 JAL
        S.R1 = 0x33574
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x3356c] = 2

EsoDoom.AotBlocks[0x33574] = function(S)
        -- 0x00033574 SW
        S.mem[(S.R22 + (40))] = S.R10
        -- 0x00033578 JAL
        S.R1 = 0x3357c
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x33574] = 2

EsoDoom.AotBlocks[0x3357c] = function(S)
        -- 0x0003357c LW
        S.R14 = S.mem[(S.R22 + (16))] or 0
        -- 0x00033580 LW
        S.R15 = S.mem[(S.R22 + (8))] or 0
        -- 0x00033584 SW
        S.mem[(S.R22 + (44))] = S.R10
        -- 0x00033588 SW
        S.mem[(S.R14 + (76))] = S.R22
        -- 0x0003358c BEQ
        if S.R15 == S.R0 then S.pc = 0x3359c else S.pc = 0x33590 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3357c] = 5

EsoDoom.AotBlocks[0x33590] = function(S)
        -- 0x00033590 LUI
        S.R15 = 0x1f000
        -- 0x00033594 ADDI
        S.R15 = BitAnd((S.R15 + (1628)), 0xFFFFFFFF)
        -- 0x00033598 SW
        S.mem[(S.R22 + (8))] = S.R15
        -- 0x0003359c ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000335a0 JAL
        S.R1 = 0x335a4
        S.pc = 0x39014
        return
end
EsoDoom.AotBlockInsnCounts[0x33590] = 5

EsoDoom.AotBlocks[0x3359c] = function(S)
        -- 0x0003359c ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000335a0 JAL
        S.R1 = 0x335a4
        S.pc = 0x39014
        return
end
EsoDoom.AotBlockInsnCounts[0x3359c] = 2

EsoDoom.AotBlocks[0x335a4] = function(S)
        -- 0x000335a4 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000335a8 JAL
        S.R1 = 0x335ac
        S.pc = 0x1fa18
        return
end
EsoDoom.AotBlockInsnCounts[0x335a4] = 2

EsoDoom.AotBlocks[0x335ac] = function(S)
        -- 0x000335ac JAL
        S.pc = 0x32ff4
        return
end
EsoDoom.AotBlockInsnCounts[0x335ac] = 1

EsoDoom.AotBlocks[0x335b0] = function(S)
        -- 0x000335b0 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x000335b4 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x000335b8 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x000335bc LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x000335c0 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x000335c4 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x000335c8 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x000335cc LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x000335d0 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x000335d4 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x000335d8 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x000335dc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x335b0] = 12

EsoDoom.AotBlocks[0x335e0] = function(S)
        -- 0x000335e0 LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000335e4 JAL
        S.R1 = 0x335e8
        S.pc = 0x52868
        return
end
EsoDoom.AotBlockInsnCounts[0x335e0] = 2

EsoDoom.AotBlocks[0x335e8] = function(S)
        -- 0x000335e8 SUB
        S.R22 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x000335ec ANDI
        S.R22 = EsoDoom.BitAnd(S.R22, 0x3)
        -- 0x000335f0 BEQ
        if S.R22 == S.R0 then S.pc = 0x33664 else S.pc = 0x335f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x335e8] = 3

EsoDoom.AotBlocks[0x335f4] = function(S)
        -- 0x000335f4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000335f8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000335fc ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00033600 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00033604 JAL
        S.R1 = 0x33608
        S.pc = 0x52848
        return
end
EsoDoom.AotBlockInsnCounts[0x335f4] = 5

EsoDoom.AotBlocks[0x33608] = function(S)
        -- 0x00033608 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0003360c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00033610 BEQ
        if S.R10 == S.R0 then S.pc = 0x33af4 else S.pc = 0x33614 end
        return
end
EsoDoom.AotBlockInsnCounts[0x33608] = 3

EsoDoom.AotBlocks[0x33614] = function(S)
        -- 0x00033614 ADDI
        S.R23 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033618 BEQ
        if S.R22 == S.R23 then S.pc = 0x33664 else S.pc = 0x3361c end
        return
end
EsoDoom.AotBlockInsnCounts[0x33614] = 2

EsoDoom.AotBlocks[0x3361c] = function(S)
        -- 0x0003361c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00033620 ADDI
        S.R12 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00033624 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00033628 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0003362c JAL
        S.R1 = 0x33630
        S.pc = 0x52848
        return
end
EsoDoom.AotBlockInsnCounts[0x3361c] = 5

EsoDoom.AotBlocks[0x33630] = function(S)
        -- 0x00033630 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00033634 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00033638 BEQ
        if S.R10 == S.R0 then S.pc = 0x33968 else S.pc = 0x3363c end
        return
end
EsoDoom.AotBlockInsnCounts[0x33630] = 3

EsoDoom.AotBlocks[0x3363c] = function(S)
        -- 0x0003363c ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00033640 BNE
        if S.R22 ~= S.R15 then S.pc = 0x33664 else S.pc = 0x33644 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3363c] = 2

EsoDoom.AotBlocks[0x33644] = function(S)
        -- 0x00033644 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00033648 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003364c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00033650 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00033654 JAL
        S.R1 = 0x33658
        S.pc = 0x52848
        return
end
EsoDoom.AotBlockInsnCounts[0x33644] = 5

EsoDoom.AotBlocks[0x33658] = function(S)
        -- 0x00033658 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0003365c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00033660 BEQ
        if S.R10 == S.R0 then S.pc = 0x33a54 else S.pc = 0x33664 end
        return
end
EsoDoom.AotBlockInsnCounts[0x33658] = 3

EsoDoom.AotBlocks[0x33664] = function(S)
        -- 0x00033664 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00033668 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0003366c ADDI
        S.R10 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00033670 JAL
        S.R1 = 0x33674
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x33664] = 4

EsoDoom.AotBlocks[0x33674] = function(S)
        -- 0x00033674 ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00033678 JAL
        S.R1 = 0x3367c
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x33674] = 2

EsoDoom.AotBlocks[0x3367c] = function(S)
        -- 0x0003367c SW
        S.mem[(S.R22 + (0))] = S.R10
        -- 0x00033680 JAL
        S.R1 = 0x33684
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x3367c] = 2

EsoDoom.AotBlocks[0x33684] = function(S)
        -- 0x00033684 SW
        S.mem[(S.R22 + (4))] = S.R10
        -- 0x00033688 JAL
        S.R1 = 0x3368c
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x33684] = 2

EsoDoom.AotBlocks[0x3368c] = function(S)
        -- 0x0003368c SW
        S.mem[(S.R22 + (8))] = S.R10
        -- 0x00033690 JAL
        S.R1 = 0x33694
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x3368c] = 2

EsoDoom.AotBlocks[0x33694] = function(S)
        -- 0x00033694 SW
        S.mem[(S.R22 + (12))] = S.R10
        -- 0x00033698 JAL
        S.R1 = 0x3369c
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x33694] = 2

EsoDoom.AotBlocks[0x3369c] = function(S)
        -- 0x0003369c SW
        S.mem[(S.R22 + (16))] = S.R10
        -- 0x000336a0 JAL
        S.R1 = 0x336a4
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x3369c] = 2

EsoDoom.AotBlocks[0x336a4] = function(S)
        -- 0x000336a4 ADDI
        S.R15 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x000336a8 MUL
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000336ac LW
        S.R15 = S.mem[(S.R3 + (-192))] or 0
        -- 0x000336b0 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x000336b4 SW
        S.mem[(S.R22 + (20))] = S.R15
        -- 0x000336b8 JAL
        S.R1 = 0x336bc
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x336a4] = 6

EsoDoom.AotBlocks[0x336bc] = function(S)
        -- 0x000336bc SW
        S.mem[(S.R22 + (24))] = S.R10
        -- 0x000336c0 JAL
        S.R1 = 0x336c4
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x336bc] = 2

EsoDoom.AotBlocks[0x336c4] = function(S)
        -- 0x000336c4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000336c8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000336cc SW
        S.mem[(S.R22 + (28))] = S.R10
        -- 0x000336d0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000336d4 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x000336d8 JAL
        S.R1 = 0x336dc
        S.pc = 0x52848
        return
end
EsoDoom.AotBlockInsnCounts[0x336c4] = 6

EsoDoom.AotBlocks[0x336dc] = function(S)
        -- 0x000336dc LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000336e0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000336e4 BEQ
        if S.R10 == S.R0 then S.pc = 0x33aa4 else S.pc = 0x336e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x336dc] = 3

EsoDoom.AotBlocks[0x336e8] = function(S)
        -- 0x000336e8 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000336ec ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000336f0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000336f4 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x000336f8 LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R23 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000336fc JAL
        S.R1 = 0x33700
        S.pc = 0x52848
        return
end
EsoDoom.AotBlockInsnCounts[0x336e8] = 6

EsoDoom.AotBlocks[0x33700] = function(S)
        -- 0x00033700 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00033704 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00033708 BEQ
        if S.R10 == S.R0 then S.pc = 0x33acc else S.pc = 0x3370c end
        return
end
EsoDoom.AotBlockInsnCounts[0x33700] = 3

EsoDoom.AotBlocks[0x3370c] = function(S)
        -- 0x0003370c LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033710 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00033714 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R23), 0xFFFFFFFF)
        -- 0x00033718 SH
        do local a = S.R22 + (32)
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
        -- 0x0003371c JAL
        S.R1 = 0x33720
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x3370c] = 5

EsoDoom.AotBlocks[0x33720] = function(S)
        -- 0x00033720 SW
        S.mem[(S.R22 + (36))] = S.R10
        -- 0x00033724 JAL
        S.R1 = 0x33728
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x33720] = 2

EsoDoom.AotBlocks[0x33728] = function(S)
        -- 0x00033728 LW
        S.R14 = S.mem[(S.R22 + (20))] or 0
        -- 0x0003372c SW
        S.mem[(S.R22 + (40))] = S.R10
        -- 0x00033730 LUI
        S.R15 = 0x24000
        -- 0x00033734 SW
        S.mem[(S.R14 + (76))] = S.R22
        -- 0x00033738 ADDI
        S.R15 = BitAnd((S.R15 + (-300)), 0xFFFFFFFF)
        -- 0x0003373c SW
        S.mem[(S.R22 + (8))] = S.R15
        -- 0x00033740 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00033744 JAL
        S.R1 = 0x33748
        S.pc = 0x39014
        return
end
EsoDoom.AotBlockInsnCounts[0x33728] = 8

EsoDoom.AotBlocks[0x33748] = function(S)
        -- 0x00033748 JAL
        S.pc = 0x32ff4
        return
end
EsoDoom.AotBlockInsnCounts[0x33748] = 1

EsoDoom.AotBlocks[0x3374c] = function(S)
        -- 0x0003374c LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00033750 JAL
        S.R1 = 0x33754
        S.pc = 0x52868
        return
end
EsoDoom.AotBlockInsnCounts[0x3374c] = 2

EsoDoom.AotBlocks[0x33754] = function(S)
        -- 0x00033754 SUB
        S.R22 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x00033758 ANDI
        S.R22 = EsoDoom.BitAnd(S.R22, 0x3)
        -- 0x0003375c BEQ
        if S.R22 == S.R0 then S.pc = 0x337d0 else S.pc = 0x33760 end
        return
end
EsoDoom.AotBlockInsnCounts[0x33754] = 3

EsoDoom.AotBlocks[0x33760] = function(S)
        -- 0x00033760 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00033764 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033768 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003376c ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00033770 JAL
        S.R1 = 0x33774
        S.pc = 0x52848
        return
end
EsoDoom.AotBlockInsnCounts[0x33760] = 5

EsoDoom.AotBlocks[0x33774] = function(S)
        -- 0x00033774 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00033778 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0003377c BEQ
        if S.R10 == S.R0 then S.pc = 0x33b1c else S.pc = 0x33780 end
        return
end
EsoDoom.AotBlockInsnCounts[0x33774] = 3

EsoDoom.AotBlocks[0x33780] = function(S)
        -- 0x00033780 ADDI
        S.R23 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033784 BEQ
        if S.R22 == S.R23 then S.pc = 0x337d0 else S.pc = 0x33788 end
        return
end
EsoDoom.AotBlockInsnCounts[0x33780] = 2

EsoDoom.AotBlocks[0x33788] = function(S)
        -- 0x00033788 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0003378c ADDI
        S.R12 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00033790 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00033794 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00033798 JAL
        S.R1 = 0x3379c
        S.pc = 0x52848
        return
end
EsoDoom.AotBlockInsnCounts[0x33788] = 5

EsoDoom.AotBlocks[0x3379c] = function(S)
        -- 0x0003379c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000337a0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000337a4 BEQ
        if S.R10 == S.R0 then S.pc = 0x33890 else S.pc = 0x337a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3379c] = 3

EsoDoom.AotBlocks[0x337a8] = function(S)
        -- 0x000337a8 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000337ac BNE
        if S.R22 ~= S.R15 then S.pc = 0x337d0 else S.pc = 0x337b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x337a8] = 2

EsoDoom.AotBlocks[0x337b0] = function(S)
        -- 0x000337b0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000337b4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000337b8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000337bc ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x000337c0 JAL
        S.R1 = 0x337c4
        S.pc = 0x52848
        return
end
EsoDoom.AotBlockInsnCounts[0x337b0] = 5

EsoDoom.AotBlocks[0x337c4] = function(S)
        -- 0x000337c4 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000337c8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000337cc BEQ
        if S.R10 == S.R0 then S.pc = 0x33a2c else S.pc = 0x337d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x337c4] = 3

EsoDoom.AotBlocks[0x337d0] = function(S)
        -- 0x000337d0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000337d4 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000337d8 ADDI
        S.R10 = BitAnd((S.R0 + (40)), 0xFFFFFFFF)
        -- 0x000337dc JAL
        S.R1 = 0x337e0
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x337d0] = 4

EsoDoom.AotBlocks[0x337e0] = function(S)
        -- 0x000337e0 ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000337e4 JAL
        S.R1 = 0x337e8
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x337e0] = 2

EsoDoom.AotBlocks[0x337e8] = function(S)
        -- 0x000337e8 SW
        S.mem[(S.R22 + (0))] = S.R10
        -- 0x000337ec JAL
        S.R1 = 0x337f0
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x337e8] = 2

EsoDoom.AotBlocks[0x337f0] = function(S)
        -- 0x000337f0 SW
        S.mem[(S.R22 + (4))] = S.R10
        -- 0x000337f4 JAL
        S.R1 = 0x337f8
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x337f0] = 2

EsoDoom.AotBlocks[0x337f8] = function(S)
        -- 0x000337f8 SW
        S.mem[(S.R22 + (8))] = S.R10
        -- 0x000337fc JAL
        S.R1 = 0x33800
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x337f8] = 2

EsoDoom.AotBlocks[0x33800] = function(S)
        -- 0x00033800 SW
        S.mem[(S.R22 + (12))] = S.R10
        -- 0x00033804 JAL
        S.R1 = 0x33808
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x33800] = 2

EsoDoom.AotBlocks[0x33808] = function(S)
        -- 0x00033808 ADDI
        S.R15 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x0003380c MUL
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00033810 LW
        S.R15 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00033814 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00033818 SW
        S.mem[(S.R22 + (16))] = S.R15
        -- 0x0003381c JAL
        S.R1 = 0x33820
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x33808] = 6

EsoDoom.AotBlocks[0x33820] = function(S)
        -- 0x00033820 SW
        S.mem[(S.R22 + (20))] = S.R10
        -- 0x00033824 JAL
        S.R1 = 0x33828
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x33820] = 2

EsoDoom.AotBlocks[0x33828] = function(S)
        -- 0x00033828 SW
        S.mem[(S.R22 + (24))] = S.R10
        -- 0x0003382c JAL
        S.R1 = 0x33830
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x33828] = 2

EsoDoom.AotBlocks[0x33830] = function(S)
        -- 0x00033830 SW
        S.mem[(S.R22 + (28))] = S.R10
        -- 0x00033834 JAL
        S.R1 = 0x33838
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x33830] = 2

EsoDoom.AotBlocks[0x33838] = function(S)
        -- 0x00033838 SW
        S.mem[(S.R22 + (32))] = S.R10
        -- 0x0003383c JAL
        S.R1 = 0x33840
        S.pc = 0x2d6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x33838] = 2

EsoDoom.AotBlocks[0x33840] = function(S)
        -- 0x00033840 LW
        S.R14 = S.mem[(S.R22 + (16))] or 0
        -- 0x00033844 SW
        S.mem[(S.R22 + (36))] = S.R10
        -- 0x00033848 LUI
        S.R15 = 0x20000
        -- 0x0003384c SW
        S.mem[(S.R14 + (76))] = S.R22
        -- 0x00033850 ADDI
        S.R15 = BitAnd((S.R15 + (-1364)), 0xFFFFFFFF)
        -- 0x00033854 SW
        S.mem[(S.R22 + (8))] = S.R15
        -- 0x00033858 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0003385c JAL
        S.R1 = 0x33860
        S.pc = 0x39014
        return
end
EsoDoom.AotBlockInsnCounts[0x33840] = 8

EsoDoom.AotBlocks[0x33860] = function(S)
        -- 0x00033860 JAL
        S.pc = 0x32ff4
        return
end
EsoDoom.AotBlockInsnCounts[0x33860] = 1

EsoDoom.AotBlocks[0x33864] = function(S)
        -- 0x00033864 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00033868 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0003386c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033870 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00033874 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00033878 JAL
        S.R1 = 0x3387c
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x33864] = 6

EsoDoom.AotBlocks[0x3387c] = function(S)
        -- 0x0003387c SW
        S.mem[(S.R3 + (-276))] = S.R21
        -- 0x00033880 JAL
        S.pc = 0x33014
        return
end
EsoDoom.AotBlockInsnCounts[0x3387c] = 2

EsoDoom.AotBlocks[0x33884] = function(S)
        -- 0x00033884 ADDI
        S.R10 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00033888 JAL
        S.R1 = 0x3388c
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x33884] = 2

EsoDoom.AotBlocks[0x3388c] = function(S)
        -- 0x0003388c JAL
        S.pc = 0x32ff4
        return
end
EsoDoom.AotBlockInsnCounts[0x3388c] = 1

EsoDoom.AotBlocks[0x33890] = function(S)
        -- 0x00033890 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00033894 LUI
        S.R10 = 0x6a000
        -- 0x00033898 ADDI
        S.R10 = BitAnd((S.R10 + (-2004)), 0xFFFFFFFF)
        -- 0x0003389c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000338a0 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x000338a4 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000338a8 JAL
        S.R1 = 0x338ac
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x33890] = 7

EsoDoom.AotBlocks[0x338ac] = function(S)
        -- 0x000338ac SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x000338b0 JAL
        S.pc = 0x337a8
        return
end
EsoDoom.AotBlockInsnCounts[0x338ac] = 2

EsoDoom.AotBlocks[0x338b4] = function(S)
        -- 0x000338b4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000338b8 LUI
        S.R10 = 0x6a000
        -- 0x000338bc ADDI
        S.R10 = BitAnd((S.R10 + (-2004)), 0xFFFFFFFF)
        -- 0x000338c0 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000338c4 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x000338c8 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000338cc JAL
        S.R1 = 0x338d0
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x338b4] = 7

EsoDoom.AotBlocks[0x338d0] = function(S)
        -- 0x000338d0 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x000338d4 JAL
        S.pc = 0x3308c
        return
end
EsoDoom.AotBlockInsnCounts[0x338d0] = 2

EsoDoom.AotBlocks[0x338d8] = function(S)
        -- 0x000338d8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000338dc LUI
        S.R10 = 0x6a000
        -- 0x000338e0 ADDI
        S.R10 = BitAnd((S.R10 + (-2004)), 0xFFFFFFFF)
        -- 0x000338e4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000338e8 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x000338ec ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000338f0 JAL
        S.R1 = 0x338f4
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x338d8] = 7

EsoDoom.AotBlocks[0x338f4] = function(S)
        -- 0x000338f4 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x000338f8 JAL
        S.pc = 0x3317c
        return
end
EsoDoom.AotBlockInsnCounts[0x338f4] = 2

EsoDoom.AotBlocks[0x338fc] = function(S)
        -- 0x000338fc LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00033900 LUI
        S.R10 = 0x6a000
        -- 0x00033904 ADDI
        S.R10 = BitAnd((S.R10 + (-2004)), 0xFFFFFFFF)
        -- 0x00033908 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0003390c ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00033910 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00033914 JAL
        S.R1 = 0x33918
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x338fc] = 7

EsoDoom.AotBlocks[0x33918] = function(S)
        -- 0x00033918 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x0003391c JAL
        S.pc = 0x33284
        return
end
EsoDoom.AotBlockInsnCounts[0x33918] = 2

EsoDoom.AotBlocks[0x33920] = function(S)
        -- 0x00033920 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00033924 LUI
        S.R10 = 0x6a000
        -- 0x00033928 ADDI
        S.R10 = BitAnd((S.R10 + (-2004)), 0xFFFFFFFF)
        -- 0x0003392c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00033930 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00033934 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00033938 JAL
        S.R1 = 0x3393c
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x33920] = 7

EsoDoom.AotBlocks[0x3393c] = function(S)
        -- 0x0003393c SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x00033940 JAL
        S.pc = 0x3338c
        return
end
EsoDoom.AotBlockInsnCounts[0x3393c] = 2

EsoDoom.AotBlocks[0x33944] = function(S)
        -- 0x00033944 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00033948 LUI
        S.R10 = 0x6a000
        -- 0x0003394c ADDI
        S.R10 = BitAnd((S.R10 + (-2004)), 0xFFFFFFFF)
        -- 0x00033950 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00033954 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00033958 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0003395c JAL
        S.R1 = 0x33960
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x33944] = 7

EsoDoom.AotBlocks[0x33960] = function(S)
        -- 0x00033960 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x00033964 JAL
        S.pc = 0x334d4
        return
end
EsoDoom.AotBlockInsnCounts[0x33960] = 2

EsoDoom.AotBlocks[0x33968] = function(S)
        -- 0x00033968 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0003396c LUI
        S.R10 = 0x6a000
        -- 0x00033970 ADDI
        S.R10 = BitAnd((S.R10 + (-2004)), 0xFFFFFFFF)
        -- 0x00033974 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00033978 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0003397c ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00033980 JAL
        S.R1 = 0x33984
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x33968] = 7

EsoDoom.AotBlocks[0x33984] = function(S)
        -- 0x00033984 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x00033988 JAL
        S.pc = 0x3363c
        return
end
EsoDoom.AotBlockInsnCounts[0x33984] = 2

EsoDoom.AotBlocks[0x3398c] = function(S)
        -- 0x0003398c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00033990 LUI
        S.R10 = 0x6a000
        -- 0x00033994 ADDI
        S.R10 = BitAnd((S.R10 + (-2004)), 0xFFFFFFFF)
        -- 0x00033998 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0003399c ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x000339a0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000339a4 JAL
        S.R1 = 0x339a8
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x3398c] = 7

EsoDoom.AotBlocks[0x339a8] = function(S)
        -- 0x000339a8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000339ac SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x000339b0 JAL
        S.pc = 0x332ac
        return
end
EsoDoom.AotBlockInsnCounts[0x339a8] = 3

EsoDoom.AotBlocks[0x339b4] = function(S)
        -- 0x000339b4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000339b8 LUI
        S.R10 = 0x6a000
        -- 0x000339bc ADDI
        S.R10 = BitAnd((S.R10 + (-2004)), 0xFFFFFFFF)
        -- 0x000339c0 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000339c4 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x000339c8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000339cc JAL
        S.R1 = 0x339d0
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x339b4] = 7

EsoDoom.AotBlocks[0x339d0] = function(S)
        -- 0x000339d0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000339d4 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x000339d8 JAL
        S.pc = 0x330b4
        return
end
EsoDoom.AotBlockInsnCounts[0x339d0] = 3

EsoDoom.AotBlocks[0x339dc] = function(S)
        -- 0x000339dc LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000339e0 LUI
        S.R10 = 0x6a000
        -- 0x000339e4 ADDI
        S.R10 = BitAnd((S.R10 + (-2004)), 0xFFFFFFFF)
        -- 0x000339e8 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000339ec ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x000339f0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000339f4 JAL
        S.R1 = 0x339f8
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x339dc] = 7

EsoDoom.AotBlocks[0x339f8] = function(S)
        -- 0x000339f8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000339fc SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00033a00 JAL
        S.pc = 0x334fc
        return
end
EsoDoom.AotBlockInsnCounts[0x339f8] = 3

EsoDoom.AotBlocks[0x33a04] = function(S)
        -- 0x00033a04 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00033a08 LUI
        S.R10 = 0x6a000
        -- 0x00033a0c ADDI
        S.R10 = BitAnd((S.R10 + (-2004)), 0xFFFFFFFF)
        -- 0x00033a10 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00033a14 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00033a18 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033a1c JAL
        S.R1 = 0x33a20
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x33a04] = 7

EsoDoom.AotBlocks[0x33a20] = function(S)
        -- 0x00033a20 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033a24 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00033a28 JAL
        S.pc = 0x333b4
        return
end
EsoDoom.AotBlockInsnCounts[0x33a20] = 3

EsoDoom.AotBlocks[0x33a2c] = function(S)
        -- 0x00033a2c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00033a30 LUI
        S.R10 = 0x6a000
        -- 0x00033a34 ADDI
        S.R10 = BitAnd((S.R10 + (-2004)), 0xFFFFFFFF)
        -- 0x00033a38 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00033a3c ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00033a40 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033a44 JAL
        S.R1 = 0x33a48
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x33a2c] = 7

EsoDoom.AotBlocks[0x33a48] = function(S)
        -- 0x00033a48 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033a4c SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00033a50 JAL
        S.pc = 0x337d0
        return
end
EsoDoom.AotBlockInsnCounts[0x33a48] = 3

EsoDoom.AotBlocks[0x33a54] = function(S)
        -- 0x00033a54 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00033a58 LUI
        S.R10 = 0x6a000
        -- 0x00033a5c ADDI
        S.R10 = BitAnd((S.R10 + (-2004)), 0xFFFFFFFF)
        -- 0x00033a60 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00033a64 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00033a68 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033a6c JAL
        S.R1 = 0x33a70
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x33a54] = 7

EsoDoom.AotBlocks[0x33a70] = function(S)
        -- 0x00033a70 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033a74 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00033a78 JAL
        S.pc = 0x33664
        return
end
EsoDoom.AotBlockInsnCounts[0x33a70] = 3

EsoDoom.AotBlocks[0x33a7c] = function(S)
        -- 0x00033a7c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00033a80 LUI
        S.R10 = 0x6a000
        -- 0x00033a84 ADDI
        S.R10 = BitAnd((S.R10 + (-2004)), 0xFFFFFFFF)
        -- 0x00033a88 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00033a8c ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00033a90 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033a94 JAL
        S.R1 = 0x33a98
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x33a7c] = 7

EsoDoom.AotBlocks[0x33a98] = function(S)
        -- 0x00033a98 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033a9c SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00033aa0 JAL
        S.pc = 0x331a4
        return
end
EsoDoom.AotBlockInsnCounts[0x33a98] = 3

EsoDoom.AotBlocks[0x33aa4] = function(S)
        -- 0x00033aa4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00033aa8 LUI
        S.R10 = 0x6a000
        -- 0x00033aac ADDI
        S.R10 = BitAnd((S.R10 + (-2004)), 0xFFFFFFFF)
        -- 0x00033ab0 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00033ab4 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00033ab8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033abc JAL
        S.R1 = 0x33ac0
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x33aa4] = 7

EsoDoom.AotBlocks[0x33ac0] = function(S)
        -- 0x00033ac0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033ac4 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00033ac8 JAL
        S.pc = 0x336e8
        return
end
EsoDoom.AotBlockInsnCounts[0x33ac0] = 3

EsoDoom.AotBlocks[0x33ac4] = function(S)
        -- 0x00033ac4 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00033ac8 JAL
        S.pc = 0x336e8
        return
end
EsoDoom.AotBlockInsnCounts[0x33ac4] = 2

EsoDoom.AotBlocks[0x33acc] = function(S)
        -- 0x00033acc LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00033ad0 LUI
        S.R10 = 0x6a000
        -- 0x00033ad4 ADDI
        S.R10 = BitAnd((S.R10 + (-2004)), 0xFFFFFFFF)
        -- 0x00033ad8 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00033adc ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00033ae0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033ae4 JAL
        S.R1 = 0x33ae8
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x33acc] = 7

EsoDoom.AotBlocks[0x33ae8] = function(S)
        -- 0x00033ae8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033aec SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00033af0 JAL
        S.pc = 0x3370c
        return
end
EsoDoom.AotBlockInsnCounts[0x33ae8] = 3

EsoDoom.AotBlocks[0x33af4] = function(S)
        -- 0x00033af4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00033af8 LUI
        S.R10 = 0x6a000
        -- 0x00033afc ADDI
        S.R10 = BitAnd((S.R10 + (-2004)), 0xFFFFFFFF)
        -- 0x00033b00 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00033b04 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00033b08 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033b0c JAL
        S.R1 = 0x33b10
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x33af4] = 7

EsoDoom.AotBlocks[0x33b10] = function(S)
        -- 0x00033b10 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033b14 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00033b18 JAL
        S.pc = 0x33614
        return
end
EsoDoom.AotBlockInsnCounts[0x33b10] = 3

EsoDoom.AotBlocks[0x33b1c] = function(S)
        -- 0x00033b1c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00033b20 LUI
        S.R10 = 0x6a000
        -- 0x00033b24 ADDI
        S.R10 = BitAnd((S.R10 + (-2004)), 0xFFFFFFFF)
        -- 0x00033b28 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00033b2c ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00033b30 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033b34 JAL
        S.R1 = 0x33b38
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x33b1c] = 7

EsoDoom.AotBlocks[0x33b38] = function(S)
        -- 0x00033b38 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033b3c SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00033b40 JAL
        S.pc = 0x33780
        return
end
EsoDoom.AotBlockInsnCounts[0x33b38] = 3

EsoDoom.AotBlocks[0x33b44] = function(S)
        -- 0x00033b44 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00033b48 LUI
        S.R10 = 0x6a000
        -- 0x00033b4c ADDI
        S.R10 = BitAnd((S.R10 + (-2004)), 0xFFFFFFFF)
        -- 0x00033b50 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00033b54 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00033b58 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033b5c JAL
        S.R1 = 0x33b60
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x33b44] = 7

EsoDoom.AotBlocks[0x33b60] = function(S)
        -- 0x00033b60 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033b64 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00033b68 JAL
        S.pc = 0x33364
        return
end
EsoDoom.AotBlockInsnCounts[0x33b60] = 3

EsoDoom.AotBlocks[0x33b6c] = function(S)
        -- 0x00033b6c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00033b70 LUI
        S.R10 = 0x6a000
        -- 0x00033b74 ADDI
        S.R10 = BitAnd((S.R10 + (-2004)), 0xFFFFFFFF)
        -- 0x00033b78 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00033b7c ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00033b80 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033b84 JAL
        S.R1 = 0x33b88
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x33b6c] = 7

EsoDoom.AotBlocks[0x33b88] = function(S)
        -- 0x00033b88 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033b8c SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00033b90 JAL
        S.pc = 0x334ac
        return
end
EsoDoom.AotBlockInsnCounts[0x33b88] = 3

EsoDoom.AotBlocks[0x33b94] = function(S)
        -- 0x00033b94 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00033b98 LUI
        S.R10 = 0x6a000
        -- 0x00033b9c ADDI
        S.R10 = BitAnd((S.R10 + (-2004)), 0xFFFFFFFF)
        -- 0x00033ba0 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00033ba4 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00033ba8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033bac JAL
        S.R1 = 0x33bb0
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x33b94] = 7

EsoDoom.AotBlocks[0x33bb0] = function(S)
        -- 0x00033bb0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033bb4 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00033bb8 JAL
        S.pc = 0x33154
        return
end
EsoDoom.AotBlockInsnCounts[0x33bb0] = 3

EsoDoom.AotBlocks[0x33bbc] = function(S)
        -- 0x00033bbc LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00033bc0 LUI
        S.R10 = 0x6a000
        -- 0x00033bc4 ADDI
        S.R10 = BitAnd((S.R10 + (-2004)), 0xFFFFFFFF)
        -- 0x00033bc8 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00033bcc ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00033bd0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033bd4 JAL
        S.R1 = 0x33bd8
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x33bbc] = 7

EsoDoom.AotBlocks[0x33bd8] = function(S)
        -- 0x00033bd8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033bdc SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00033be0 JAL
        S.pc = 0x3325c
        return
end
EsoDoom.AotBlockInsnCounts[0x33bd8] = 3

EsoDoom.AotBlocks[0x33be4] = function(S)
        -- 0x00033be4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00033be8 LUI
        S.R10 = 0x6a000
        -- 0x00033bec ADDI
        S.R10 = BitAnd((S.R10 + (-2004)), 0xFFFFFFFF)
        -- 0x00033bf0 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00033bf4 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00033bf8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033bfc JAL
        S.R1 = 0x33c00
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x33be4] = 7

EsoDoom.AotBlocks[0x33c00] = function(S)
        -- 0x00033c00 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033c04 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00033c08 JAL
        S.pc = 0x33064
        return
end
EsoDoom.AotBlockInsnCounts[0x33c00] = 3

EsoDoom.AotBlocks[0x33c0c] = function(S)
        -- 0x00033c0c ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x00033c10 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x00033c14 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x00033c18 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x00033c1c SW
        S.mem[(S.R2 + (20))] = S.R25
        -- 0x00033c20 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00033c24 JAL
        S.R1 = 0x33c28
        S.pc = 0x4a600
        return
end
EsoDoom.AotBlockInsnCounts[0x33c0c] = 7

EsoDoom.AotBlocks[0x33c28] = function(S)
        -- 0x00033c28 LUI
        S.R15 = 0xaaaab000
        -- 0x00033c2c ADDI
        S.R15 = BitAnd((S.R15 + (-1365)), 0xFFFFFFFF)
        -- 0x00033c30 MULHU
        S.R15 = math.floor((S.R10 * S.R15) / 0x100000000)
        -- 0x00033c34 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00033c38 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00033c3c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x00033c40 SLLI
        S.R10 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00033c44 SW
        S.mem[(S.R3 + (-180))] = S.R15
        -- 0x00033c48 JAL
        S.R1 = 0x33c4c
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x33c28] = 9

EsoDoom.AotBlocks[0x33c4c] = function(S)
        -- 0x00033c4c LW
        S.R12 = S.mem[(S.R3 + (-180))] or 0
        -- 0x00033c50 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00033c54 SW
        S.mem[(S.R3 + (-184))] = S.R10
        -- 0x00033c58 SLLI
        S.R12 = BitAnd((S.R12 * 32), 0xFFFFFFFF)
        -- 0x00033c5c JAL
        S.R1 = 0x33c60
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x33c4c] = 5

EsoDoom.AotBlocks[0x33c60] = function(S)
        -- 0x00033c60 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00033c64 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033c68 JAL
        S.R1 = 0x33c6c
        S.pc = 0x4a6ec
        return
end
EsoDoom.AotBlockInsnCounts[0x33c60] = 3

EsoDoom.AotBlocks[0x33c6c] = function(S)
        -- 0x00033c6c LW
        S.R13 = S.mem[(S.R3 + (-180))] or 0
        -- 0x00033c70 BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x33e40 else S.pc = 0x33c74 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x33c6c] = 2

EsoDoom.AotBlocks[0x33c74] = function(S)
        -- 0x00033c74 SW
        S.mem[(S.R2 + (24))] = S.R24
        -- 0x00033c78 LUI
        S.R15 = 0x49a000
        -- 0x00033c7c LUI
        S.R24 = 0x49a000
        -- 0x00033c80 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x00033c84 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x00033c88 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x00033c8c LW
        S.R19 = S.mem[(S.R3 + (-184))] or 0
        -- 0x00033c90 SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x00033c94 SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x00033c98 SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x00033c9c SW
        S.mem[(S.R2 + (16))] = S.R26
        -- 0x00033ca0 SW
        S.mem[(S.R2 + (12))] = S.R27
        -- 0x00033ca4 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00033ca8 ADDI
        S.R24 = BitAnd((S.R24 + (-332)), 0xFFFFFFFF)
        -- 0x00033cac ADDI
        S.R27 = BitAnd((S.R15 + (-328)), 0xFFFFFFFF)
        -- 0x00033cb0 ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00033cb4 ADDI
        S.R18 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033cb8 JAL
        S.pc = 0x33cec
        return
end
EsoDoom.AotBlockInsnCounts[0x33c74] = 18

EsoDoom.AotBlocks[0x33cbc] = function(S)
        -- 0x00033cbc SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00033cc0 LW
        S.R11 = S.mem[(S.R3 + (-220))] or 0
        -- 0x00033cc4 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00033cc8 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00033ccc ADD
        S.R12 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x00033cd0 BGE
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x33dfc else S.pc = 0x33cd4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x33cbc] = 6

EsoDoom.AotBlocks[0x33cd4] = function(S)
        -- 0x00033cd4 LW
        S.R11 = S.mem[(S.R12 + (16))] or 0
        -- 0x00033cd8 SW
        S.mem[(S.R19 + (28))] = S.R11
        -- 0x00033cdc ADDI
        S.R20 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x00033ce0 ADDI
        S.R19 = BitAnd((S.R19 + (32)), 0xFFFFFFFF)
        -- 0x00033ce4 ADDI
        S.R8 = BitAnd((S.R8 + (12)), 0xFFFFFFFF)
        -- 0x00033ce8 BGE
        do local a = S.R20; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x33e1c else S.pc = 0x33cec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x33cd4] = 6

EsoDoom.AotBlocks[0x33cd8] = function(S)
        -- 0x00033cd8 SW
        S.mem[(S.R19 + (28))] = S.R11
        -- 0x00033cdc ADDI
        S.R20 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x00033ce0 ADDI
        S.R19 = BitAnd((S.R19 + (32)), 0xFFFFFFFF)
        -- 0x00033ce4 ADDI
        S.R8 = BitAnd((S.R8 + (12)), 0xFFFFFFFF)
        -- 0x00033ce8 BGE
        do local a = S.R20; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x33e1c else S.pc = 0x33cec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x33cd8] = 5

EsoDoom.AotBlocks[0x33ce4] = function(S)
        -- 0x00033ce4 ADDI
        S.R8 = BitAnd((S.R8 + (12)), 0xFFFFFFFF)
        -- 0x00033ce8 BGE
        do local a = S.R20; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x33e1c else S.pc = 0x33cec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x33ce4] = 2

EsoDoom.AotBlocks[0x33cec] = function(S)
        -- 0x00033cec LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033cf0 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033cf4 LW
        S.R10 = S.mem[(S.R3 + (-176))] or 0
        -- 0x00033cf8 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00033cfc OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00033d00 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00033d04 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00033d08 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00033d0c ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00033d10 LW
        S.R14 = S.mem[(S.R3 + (-216))] or 0
        -- 0x00033d14 LW
        S.R12 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00033d18 SW
        S.mem[(S.R19 + (0))] = S.R15
        -- 0x00033d1c LBU
        do local a = S.R8 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033d20 LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R16 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033d24 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00033d28 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00033d2c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R16), 0xFFFFFFFF)
        -- 0x00033d30 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00033d34 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00033d38 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00033d3c ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00033d40 SW
        S.mem[(S.R19 + (4))] = S.R10
        -- 0x00033d44 LBU
        do local a = S.R8 + (5); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033d48 LBU
        do local a = S.R8 + (4); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033d4c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00033d50 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x00033d54 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00033d58 SW
        S.mem[(S.R19 + (12))] = S.R15
        -- 0x00033d5c LBU
        do local a = S.R8 + (11); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033d60 LBU
        do local a = S.R8 + (10); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033d64 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00033d68 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x00033d6c SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00033d70 SW
        S.mem[(S.R19 + (8))] = S.R15
        -- 0x00033d74 LBU
        do local a = S.R8 + (7); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033d78 LBU
        do local a = S.R8 + (6); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033d7c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00033d80 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x00033d84 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00033d88 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00033d8c SLLI
        S.R15 = BitAnd((S.R15 * 64), 0xFFFFFFFF)
        -- 0x00033d90 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00033d94 SW
        S.mem[(S.R19 + (20))] = S.R15
        -- 0x00033d98 LBU
        do local a = S.R8 + (9); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033d9c LBU
        do local a = S.R8 + (8); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033da0 LHU
        do local a = S.R15 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R16 = h end
        -- 0x00033da4 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00033da8 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R10), 0xFFFFFFFF)
        -- 0x00033dac SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00033db0 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00033db4 SLLI
        S.R10 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00033db8 ADD
        S.R10 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00033dbc LH
        do local a = S.R10 + (22); local m = a % 4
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
        -- 0x00033dc0 XORI
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, 0x1), 0xFFFFFFFF)
        -- 0x00033dc4 ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x00033dc8 SLLI
        S.R10 = BitAnd((S.R17 * 4), 0xFFFFFFFF)
        -- 0x00033dcc ADD
        S.R10 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x00033dd0 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x00033dd4 ADD
        S.R10 = BitAnd((S.R12 + S.R10), 0xFFFFFFFF)
        -- 0x00033dd8 LW
        S.R17 = S.mem[(S.R10 + (16))] or 0
        -- 0x00033ddc SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00033de0 ANDI
        S.R16 = EsoDoom.BitAnd(S.R16, 0x4)
        -- 0x00033de4 SW
        S.mem[(S.R19 + (16))] = S.R10
        -- 0x00033de8 SW
        S.mem[(S.R19 + (24))] = S.R17
        -- 0x00033dec ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00033df0 BEQ
        if S.R16 == S.R0 then S.pc = 0x33cd8 else S.pc = 0x33df4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x33cec] = 66

EsoDoom.AotBlocks[0x33d04] = function(S)
        -- 0x00033d04 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00033d08 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00033d0c ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00033d10 LW
        S.R14 = S.mem[(S.R3 + (-216))] or 0
        -- 0x00033d14 LW
        S.R12 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00033d18 SW
        S.mem[(S.R19 + (0))] = S.R15
        -- 0x00033d1c LBU
        do local a = S.R8 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033d20 LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R16 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033d24 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00033d28 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00033d2c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R16), 0xFFFFFFFF)
        -- 0x00033d30 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00033d34 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00033d38 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00033d3c ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00033d40 SW
        S.mem[(S.R19 + (4))] = S.R10
        -- 0x00033d44 LBU
        do local a = S.R8 + (5); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033d48 LBU
        do local a = S.R8 + (4); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033d4c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00033d50 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x00033d54 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00033d58 SW
        S.mem[(S.R19 + (12))] = S.R15
        -- 0x00033d5c LBU
        do local a = S.R8 + (11); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033d60 LBU
        do local a = S.R8 + (10); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033d64 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00033d68 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x00033d6c SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00033d70 SW
        S.mem[(S.R19 + (8))] = S.R15
        -- 0x00033d74 LBU
        do local a = S.R8 + (7); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033d78 LBU
        do local a = S.R8 + (6); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033d7c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00033d80 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x00033d84 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00033d88 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00033d8c SLLI
        S.R15 = BitAnd((S.R15 * 64), 0xFFFFFFFF)
        -- 0x00033d90 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00033d94 SW
        S.mem[(S.R19 + (20))] = S.R15
        -- 0x00033d98 LBU
        do local a = S.R8 + (9); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033d9c LBU
        do local a = S.R8 + (8); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033da0 LHU
        do local a = S.R15 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R16 = h end
        -- 0x00033da4 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00033da8 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R10), 0xFFFFFFFF)
        -- 0x00033dac SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00033db0 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00033db4 SLLI
        S.R10 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00033db8 ADD
        S.R10 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00033dbc LH
        do local a = S.R10 + (22); local m = a % 4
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
        -- 0x00033dc0 XORI
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, 0x1), 0xFFFFFFFF)
        -- 0x00033dc4 ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x00033dc8 SLLI
        S.R10 = BitAnd((S.R17 * 4), 0xFFFFFFFF)
        -- 0x00033dcc ADD
        S.R10 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x00033dd0 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x00033dd4 ADD
        S.R10 = BitAnd((S.R12 + S.R10), 0xFFFFFFFF)
        -- 0x00033dd8 LW
        S.R17 = S.mem[(S.R10 + (16))] or 0
        -- 0x00033ddc SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00033de0 ANDI
        S.R16 = EsoDoom.BitAnd(S.R16, 0x4)
        -- 0x00033de4 SW
        S.mem[(S.R19 + (16))] = S.R10
        -- 0x00033de8 SW
        S.mem[(S.R19 + (24))] = S.R17
        -- 0x00033dec ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00033df0 BEQ
        if S.R16 == S.R0 then S.pc = 0x33cd8 else S.pc = 0x33df4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x33d04] = 60

EsoDoom.AotBlocks[0x33df4] = function(S)
        -- 0x00033df4 LH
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
          S.R15 = h end
        -- 0x00033df8 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x33cbc else S.pc = 0x33dfc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x33df4] = 2

EsoDoom.AotBlocks[0x33dfc] = function(S)
        -- 0x00033dfc LW
        S.R15 = S.mem[(S.R3 + (-268))] or 0
        -- 0x00033e00 BEQ
        if S.R15 == S.R0 then S.pc = 0x33e5c else S.pc = 0x33e04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x33dfc] = 2

EsoDoom.AotBlocks[0x33e04] = function(S)
        -- 0x00033e04 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00033e08 SW
        S.mem[(S.R19 + (28))] = S.R11
        -- 0x00033e0c ADDI
        S.R20 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x00033e10 ADDI
        S.R19 = BitAnd((S.R19 + (32)), 0xFFFFFFFF)
        -- 0x00033e14 ADDI
        S.R8 = BitAnd((S.R8 + (12)), 0xFFFFFFFF)
        -- 0x00033e18 BLT
        do local a = S.R20; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x33cec else S.pc = 0x33e1c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x33e04] = 6

EsoDoom.AotBlocks[0x33e08] = function(S)
        -- 0x00033e08 SW
        S.mem[(S.R19 + (28))] = S.R11
        -- 0x00033e0c ADDI
        S.R20 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x00033e10 ADDI
        S.R19 = BitAnd((S.R19 + (32)), 0xFFFFFFFF)
        -- 0x00033e14 ADDI
        S.R8 = BitAnd((S.R8 + (12)), 0xFFFFFFFF)
        -- 0x00033e18 BLT
        do local a = S.R20; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x33cec else S.pc = 0x33e1c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x33e08] = 5

EsoDoom.AotBlocks[0x33e1c] = function(S)
        -- 0x00033e1c LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00033e20 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00033e24 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00033e28 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00033e2c LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00033e30 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00033e34 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x00033e38 LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x00033e3c LW
        S.R27 = S.mem[(S.R2 + (12))] or 0
        -- 0x00033e40 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00033e44 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00033e48 LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x00033e4c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00033e50 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00033e54 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00033e58 JAL
        S.pc = 0x4a9ec
        return
end
EsoDoom.AotBlockInsnCounts[0x33e1c] = 16

EsoDoom.AotBlocks[0x33e40] = function(S)
        -- 0x00033e40 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00033e44 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00033e48 LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x00033e4c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00033e50 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00033e54 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00033e58 JAL
        S.pc = 0x4a9ec
        return
end
EsoDoom.AotBlockInsnCounts[0x33e40] = 7

EsoDoom.AotBlocks[0x33e5c] = function(S)
        -- 0x00033e5c ADDI
        S.R12 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x00033e60 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00033e64 ADDI
        S.R10 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00033e68 JAL
        S.R1 = 0x33e6c
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x33e5c] = 4

EsoDoom.AotBlocks[0x33e6c] = function(S)
        -- 0x00033e6c ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00033e70 ADDI
        S.R12 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00033e74 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00033e78 JAL
        S.R1 = 0x33e7c
        S.pc = 0x1be24
        return
end
EsoDoom.AotBlockInsnCounts[0x33e6c] = 4

EsoDoom.AotBlocks[0x33e7c] = function(S)
        -- 0x00033e7c ADDI
        S.R12 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00033e80 ADDI
        S.R11 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00033e84 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00033e88 JAL
        S.R1 = 0x33e8c
        S.pc = 0x1be24
        return
end
EsoDoom.AotBlockInsnCounts[0x33e7c] = 4

EsoDoom.AotBlocks[0x33e8c] = function(S)
        -- 0x00033e8c LW
        S.R13 = S.mem[(S.R3 + (-180))] or 0
        -- 0x00033e90 SW
        S.mem[(S.R3 + (-268))] = S.R18
        -- 0x00033e94 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00033e98 JAL
        S.pc = 0x33e08
        return
end
EsoDoom.AotBlockInsnCounts[0x33e8c] = 4

EsoDoom.AotBlocks[0x33e9c] = function(S)
        -- 0x00033e9c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00033ea0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00033ea4 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00033ea8 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00033eac SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00033eb0 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00033eb4 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00033eb8 JAL
        S.R1 = 0x33ebc
        S.pc = 0x4a600
        return
end
EsoDoom.AotBlockInsnCounts[0x33e9c] = 8

EsoDoom.AotBlocks[0x33ebc] = function(S)
        -- 0x00033ebc SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R10, 2), 0xFFFFFFFF)
        -- 0x00033ec0 SLLI
        S.R10 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00033ec4 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00033ec8 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00033ecc SW
        S.mem[(S.R3 + (-196))] = S.R15
        -- 0x00033ed0 JAL
        S.R1 = 0x33ed4
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x33ebc] = 6

EsoDoom.AotBlocks[0x33ed4] = function(S)
        -- 0x00033ed4 SW
        S.mem[(S.R3 + (-200))] = S.R10
        -- 0x00033ed8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033edc ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00033ee0 JAL
        S.R1 = 0x33ee4
        S.pc = 0x4a6ec
        return
end
EsoDoom.AotBlockInsnCounts[0x33ed4] = 4

EsoDoom.AotBlocks[0x33ee4] = function(S)
        -- 0x00033ee4 LW
        S.R12 = S.mem[(S.R3 + (-196))] or 0
        -- 0x00033ee8 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00033eec LW
        S.R10 = S.mem[(S.R3 + (-200))] or 0
        -- 0x00033ef0 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00033ef4 SLLI
        S.R12 = BitAnd((S.R12 * 8), 0xFFFFFFFF)
        -- 0x00033ef8 JAL
        S.R1 = 0x33efc
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x33ee4] = 6

EsoDoom.AotBlocks[0x33efc] = function(S)
        -- 0x00033efc LW
        S.R11 = S.mem[(S.R3 + (-196))] or 0
        -- 0x00033f00 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x33f44 else S.pc = 0x33f04 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x33efc] = 2

EsoDoom.AotBlocks[0x33f04] = function(S)
        -- 0x00033f04 LW
        S.R14 = S.mem[(S.R3 + (-200))] or 0
        -- 0x00033f08 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00033f0c LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033f10 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033f14 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00033f18 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00033f1c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00033f20 SH
        do local a = S.R14 + (4)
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
        -- 0x00033f24 LBU
        do local a = S.R8 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033f28 LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033f2c ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x00033f30 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00033f34 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00033f38 SH
        do local a = S.R14 + (-2)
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
        -- 0x00033f3c ADDI
        S.R8 = BitAnd((S.R8 + (4)), 0xFFFFFFFF)
        -- 0x00033f40 BNE
        if S.R13 ~= S.R11 then S.pc = 0x33f0c else S.pc = 0x33f44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x33f04] = 16

EsoDoom.AotBlocks[0x33f0c] = function(S)
        -- 0x00033f0c LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033f10 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033f14 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00033f18 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00033f1c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00033f20 SH
        do local a = S.R14 + (4)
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
        -- 0x00033f24 LBU
        do local a = S.R8 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033f28 LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033f2c ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x00033f30 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00033f34 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00033f38 SH
        do local a = S.R14 + (-2)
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
        -- 0x00033f3c ADDI
        S.R8 = BitAnd((S.R8 + (4)), 0xFFFFFFFF)
        -- 0x00033f40 BNE
        if S.R13 ~= S.R11 then S.pc = 0x33f0c else S.pc = 0x33f44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x33f0c] = 14

EsoDoom.AotBlocks[0x33f44] = function(S)
        -- 0x00033f44 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00033f48 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00033f4c LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00033f50 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00033f54 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00033f58 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00033f5c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00033f60 JAL
        S.pc = 0x4a9ec
        return
end
EsoDoom.AotBlockInsnCounts[0x33f44] = 8

EsoDoom.AotBlocks[0x33f64] = function(S)
        -- 0x00033f64 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00033f68 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00033f6c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00033f70 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00033f74 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00033f78 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00033f7c ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00033f80 JAL
        S.R1 = 0x33f84
        S.pc = 0x4a600
        return
end
EsoDoom.AotBlockInsnCounts[0x33f64] = 8

EsoDoom.AotBlocks[0x33f84] = function(S)
        -- 0x00033f84 LUI
        S.R15 = 0x4ec4f000
        -- 0x00033f88 ADDI
        S.R15 = BitAnd((S.R15 + (-945)), 0xFFFFFFFF)
        -- 0x00033f8c MULHU
        S.R15 = math.floor((S.R10 * S.R15) / 0x100000000)
        -- 0x00033f90 ADDI
        S.R8 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x00033f94 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00033f98 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00033f9c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x00033fa0 MUL
        do local a = S.R15; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00033fa4 SW
        S.mem[(S.R3 + (-188))] = S.R15
        -- 0x00033fa8 JAL
        S.R1 = 0x33fac
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x33f84] = 10

EsoDoom.AotBlocks[0x33fac] = function(S)
        -- 0x00033fac LW
        S.R12 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00033fb0 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00033fb4 SW
        S.mem[(S.R3 + (-192))] = S.R10
        -- 0x00033fb8 MUL
        do local a = S.R12; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00033fbc JAL
        S.R1 = 0x33fc0
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x33fac] = 5

EsoDoom.AotBlocks[0x33fc0] = function(S)
        -- 0x00033fc0 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00033fc4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033fc8 JAL
        S.R1 = 0x33fcc
        S.pc = 0x4a6ec
        return
end
EsoDoom.AotBlockInsnCounts[0x33fc0] = 3

EsoDoom.AotBlocks[0x33fcc] = function(S)
        -- 0x00033fcc LW
        S.R15 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00033fd0 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x34084 else S.pc = 0x33fd4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x33fcc] = 2

EsoDoom.AotBlocks[0x33fd4] = function(S)
        -- 0x00033fd4 LW
        S.R9 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00033fd8 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x00033fdc ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00033fe0 ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00033fe4 LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033fe8 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033fec ADDI
        S.R10 = BitAnd((S.R8 + (4)), 0xFFFFFFFF)
        -- 0x00033ff0 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00033ff4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00033ff8 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00033ffc SW
        S.mem[(S.R9 + (0))] = S.R15
        -- 0x00034000 LBU
        do local a = S.R8 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034004 LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034008 ADDI
        S.R20 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x0003400c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00034010 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00034014 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00034018 SW
        S.mem[(S.R9 + (4))] = S.R15
        -- 0x0003401c JAL
        S.R1 = 0x34020
        S.pc = 0x3ad94
        return
end
EsoDoom.AotBlockInsnCounts[0x33fd4] = 19

EsoDoom.AotBlocks[0x33fe4] = function(S)
        -- 0x00033fe4 LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033fe8 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033fec ADDI
        S.R10 = BitAnd((S.R8 + (4)), 0xFFFFFFFF)
        -- 0x00033ff0 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00033ff4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00033ff8 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00033ffc SW
        S.mem[(S.R9 + (0))] = S.R15
        -- 0x00034000 LBU
        do local a = S.R8 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034004 LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034008 ADDI
        S.R20 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x0003400c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00034010 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00034014 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00034018 SW
        S.mem[(S.R9 + (4))] = S.R15
        -- 0x0003401c JAL
        S.R1 = 0x34020
        S.pc = 0x3ad94
        return
end
EsoDoom.AotBlockInsnCounts[0x33fe4] = 15

EsoDoom.AotBlocks[0x34000] = function(S)
        -- 0x00034000 LBU
        do local a = S.R8 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034004 LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034008 ADDI
        S.R20 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x0003400c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00034010 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00034014 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00034018 SW
        S.mem[(S.R9 + (4))] = S.R15
        -- 0x0003401c JAL
        S.R1 = 0x34020
        S.pc = 0x3ad94
        return
end
EsoDoom.AotBlockInsnCounts[0x34000] = 8

EsoDoom.AotBlocks[0x34020] = function(S)
        -- 0x00034020 SH
        do local a = S.R9 + (8)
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
        -- 0x00034024 ADDI
        S.R10 = BitAnd((S.R8 + (12)), 0xFFFFFFFF)
        -- 0x00034028 JAL
        S.R1 = 0x3402c
        S.pc = 0x3ad94
        return
end
EsoDoom.AotBlockInsnCounts[0x34020] = 3

EsoDoom.AotBlocks[0x3402c] = function(S)
        -- 0x0003402c SH
        do local a = S.R9 + (10)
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
        -- 0x00034030 LBU
        do local a = S.R8 + (21); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034034 LBU
        do local a = S.R8 + (20); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034038 LW
        S.R14 = S.mem[(S.R3 + (-188))] or 0
        -- 0x0003403c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00034040 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00034044 SH
        do local a = S.R9 + (12)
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
        -- 0x00034048 LBU
        do local a = S.R8 + (23); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003404c LBU
        do local a = S.R8 + (22); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034050 ADDI
        S.R9 = BitAnd((S.R9 + (88)), 0xFFFFFFFF)
        -- 0x00034054 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00034058 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0003405c SH
        do local a = S.R9 + (-74)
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
        -- 0x00034060 LBU
        do local a = S.R8 + (25); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034064 LBU
        do local a = S.R8 + (24); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034068 SW
        S.mem[(S.R9 + (-16))] = S.R0
        -- 0x0003406c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00034070 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00034074 SH
        do local a = S.R9 + (-72)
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
        -- 0x00034078 ADDI
        S.R8 = BitAnd((S.R8 + (26)), 0xFFFFFFFF)
        -- 0x0003407c BLT
        do local a = S.R20; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x33fe4 else S.pc = 0x34080 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3402c] = 21

EsoDoom.AotBlocks[0x34080] = function(S)
        -- 0x00034080 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00034084 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00034088 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003408c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00034090 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00034094 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00034098 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003409c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000340a0 JAL
        S.pc = 0x4a9ec
        return
end
EsoDoom.AotBlockInsnCounts[0x34080] = 9

EsoDoom.AotBlocks[0x34084] = function(S)
        -- 0x00034084 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00034088 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003408c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00034090 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00034094 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00034098 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003409c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000340a0 JAL
        S.pc = 0x4a9ec
        return
end
EsoDoom.AotBlockInsnCounts[0x34084] = 8

EsoDoom.AotBlocks[0x340a4] = function(S)
        -- 0x000340a4 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000340a8 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000340ac SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x000340b0 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x000340b4 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x000340b8 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000340bc JAL
        S.R1 = 0x340c0
        S.pc = 0x4a600
        return
end
EsoDoom.AotBlockInsnCounts[0x340a4] = 7

EsoDoom.AotBlocks[0x340c0] = function(S)
        -- 0x000340c0 LUI
        S.R14 = 0x24925000
        -- 0x000340c4 ADDI
        S.R14 = BitAnd((S.R14 + (-1755)), 0xFFFFFFFF)
        -- 0x000340c8 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R10, 2), 0xFFFFFFFF)
        -- 0x000340cc MULHU
        S.R15 = math.floor((S.R15 * S.R14) / 0x100000000)
        -- 0x000340d0 ADDI
        S.R10 = BitAnd((S.R0 + (52)), 0xFFFFFFFF)
        -- 0x000340d4 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000340d8 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000340dc MUL
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000340e0 SW
        S.mem[(S.R3 + (-204))] = S.R15
        -- 0x000340e4 JAL
        S.R1 = 0x340e8
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x340c0] = 10

EsoDoom.AotBlocks[0x340e8] = function(S)
        -- 0x000340e8 SW
        S.mem[(S.R3 + (-208))] = S.R10
        -- 0x000340ec ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000340f0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000340f4 JAL
        S.R1 = 0x340f8
        S.pc = 0x4a6ec
        return
end
EsoDoom.AotBlockInsnCounts[0x340e8] = 4

EsoDoom.AotBlocks[0x340f8] = function(S)
        -- 0x000340f8 LW
        S.R15 = S.mem[(S.R3 + (-204))] or 0
        -- 0x000340fc BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x34264 else S.pc = 0x34100 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x340f8] = 2

EsoDoom.AotBlocks[0x34100] = function(S)
        -- 0x00034100 LW
        S.R15 = S.mem[(S.R3 + (-208))] or 0
        -- 0x00034104 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00034108 LBU
        do local a = S.R10 + (1); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003410c LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034110 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00034114 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00034118 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x0003411c SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00034120 SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x00034124 LBU
        do local a = S.R10 + (3); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034128 LBU
        do local a = S.R10 + (2); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003412c ADDI
        S.R15 = BitAnd((S.R15 + (52)), 0xFFFFFFFF)
        -- 0x00034130 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00034134 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00034138 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x0003413c SW
        S.mem[(S.R15 + (-48))] = S.R14
        -- 0x00034140 LBU
        do local a = S.R10 + (5); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034144 LBU
        do local a = S.R10 + (4); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034148 ADDI
        S.R10 = BitAnd((S.R10 + (28)), 0xFFFFFFFF)
        -- 0x0003414c SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00034150 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00034154 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00034158 SW
        S.mem[(S.R15 + (-44))] = S.R14
        -- 0x0003415c LBU
        do local a = S.R10 + (-21); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034160 LBU
        do local a = S.R10 + (-22); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034164 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00034168 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x0003416c SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00034170 SW
        S.mem[(S.R15 + (-40))] = S.R14
        -- 0x00034174 LBU
        do local a = S.R10 + (-3); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034178 LBU
        do local a = S.R10 + (-4); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003417c SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00034180 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00034184 SH
        do local a = S.R15 + (-4)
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
        -- 0x00034188 LBU
        do local a = S.R10 + (-19); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003418c LBU
        do local a = S.R10 + (-20); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034190 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00034194 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00034198 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x0003419c SW
        S.mem[(S.R15 + (-36))] = S.R14
        -- 0x000341a0 LBU
        do local a = S.R10 + (-17); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000341a4 LBU
        do local a = S.R10 + (-18); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000341a8 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x000341ac OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x000341b0 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x000341b4 SW
        S.mem[(S.R15 + (-32))] = S.R14
        -- 0x000341b8 LBU
        do local a = S.R10 + (-15); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000341bc LBU
        do local a = S.R10 + (-16); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000341c0 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x000341c4 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x000341c8 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x000341cc SW
        S.mem[(S.R15 + (-28))] = S.R14
        -- 0x000341d0 LBU
        do local a = S.R10 + (-13); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000341d4 LBU
        do local a = S.R10 + (-14); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000341d8 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x000341dc OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x000341e0 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x000341e4 SW
        S.mem[(S.R15 + (-24))] = S.R14
        -- 0x000341e8 LBU
        do local a = S.R10 + (-1); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000341ec LBU
        do local a = S.R10 + (-2); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000341f0 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x000341f4 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x000341f8 SH
        do local a = S.R15 + (-2)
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
        -- 0x000341fc LBU
        do local a = S.R10 + (-11); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034200 LBU
        do local a = S.R10 + (-12); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034204 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00034208 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x0003420c SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00034210 SW
        S.mem[(S.R15 + (-20))] = S.R14
        -- 0x00034214 LBU
        do local a = S.R10 + (-9); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034218 LBU
        do local a = S.R10 + (-10); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003421c SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00034220 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00034224 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00034228 SW
        S.mem[(S.R15 + (-16))] = S.R14
        -- 0x0003422c LBU
        do local a = S.R10 + (-7); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034230 LBU
        do local a = S.R10 + (-8); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034234 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00034238 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x0003423c SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00034240 SW
        S.mem[(S.R15 + (-12))] = S.R14
        -- 0x00034244 LBU
        do local a = S.R10 + (-5); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034248 LBU
        do local a = S.R10 + (-6); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003424c SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00034250 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00034254 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00034258 SW
        S.mem[(S.R15 + (-8))] = S.R14
        -- 0x0003425c LW
        S.R14 = S.mem[(S.R3 + (-204))] or 0
        -- 0x00034260 BLT
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x34108 else S.pc = 0x34264 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34100] = 89

EsoDoom.AotBlocks[0x34108] = function(S)
        -- 0x00034108 LBU
        do local a = S.R10 + (1); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003410c LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034110 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00034114 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00034118 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x0003411c SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00034120 SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x00034124 LBU
        do local a = S.R10 + (3); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034128 LBU
        do local a = S.R10 + (2); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003412c ADDI
        S.R15 = BitAnd((S.R15 + (52)), 0xFFFFFFFF)
        -- 0x00034130 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00034134 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00034138 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x0003413c SW
        S.mem[(S.R15 + (-48))] = S.R14
        -- 0x00034140 LBU
        do local a = S.R10 + (5); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034144 LBU
        do local a = S.R10 + (4); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034148 ADDI
        S.R10 = BitAnd((S.R10 + (28)), 0xFFFFFFFF)
        -- 0x0003414c SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00034150 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00034154 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00034158 SW
        S.mem[(S.R15 + (-44))] = S.R14
        -- 0x0003415c LBU
        do local a = S.R10 + (-21); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034160 LBU
        do local a = S.R10 + (-22); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034164 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00034168 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x0003416c SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00034170 SW
        S.mem[(S.R15 + (-40))] = S.R14
        -- 0x00034174 LBU
        do local a = S.R10 + (-3); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034178 LBU
        do local a = S.R10 + (-4); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003417c SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00034180 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00034184 SH
        do local a = S.R15 + (-4)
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
        -- 0x00034188 LBU
        do local a = S.R10 + (-19); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003418c LBU
        do local a = S.R10 + (-20); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034190 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00034194 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00034198 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x0003419c SW
        S.mem[(S.R15 + (-36))] = S.R14
        -- 0x000341a0 LBU
        do local a = S.R10 + (-17); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000341a4 LBU
        do local a = S.R10 + (-18); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000341a8 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x000341ac OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x000341b0 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x000341b4 SW
        S.mem[(S.R15 + (-32))] = S.R14
        -- 0x000341b8 LBU
        do local a = S.R10 + (-15); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000341bc LBU
        do local a = S.R10 + (-16); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000341c0 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x000341c4 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x000341c8 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x000341cc SW
        S.mem[(S.R15 + (-28))] = S.R14
        -- 0x000341d0 LBU
        do local a = S.R10 + (-13); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000341d4 LBU
        do local a = S.R10 + (-14); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000341d8 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x000341dc OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x000341e0 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x000341e4 SW
        S.mem[(S.R15 + (-24))] = S.R14
        -- 0x000341e8 LBU
        do local a = S.R10 + (-1); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000341ec LBU
        do local a = S.R10 + (-2); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000341f0 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x000341f4 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x000341f8 SH
        do local a = S.R15 + (-2)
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
        -- 0x000341fc LBU
        do local a = S.R10 + (-11); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034200 LBU
        do local a = S.R10 + (-12); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034204 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00034208 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x0003420c SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00034210 SW
        S.mem[(S.R15 + (-20))] = S.R14
        -- 0x00034214 LBU
        do local a = S.R10 + (-9); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034218 LBU
        do local a = S.R10 + (-10); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003421c SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00034220 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00034224 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00034228 SW
        S.mem[(S.R15 + (-16))] = S.R14
        -- 0x0003422c LBU
        do local a = S.R10 + (-7); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034230 LBU
        do local a = S.R10 + (-8); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034234 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00034238 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x0003423c SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00034240 SW
        S.mem[(S.R15 + (-12))] = S.R14
        -- 0x00034244 LBU
        do local a = S.R10 + (-5); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034248 LBU
        do local a = S.R10 + (-6); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003424c SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00034250 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00034254 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00034258 SW
        S.mem[(S.R15 + (-8))] = S.R14
        -- 0x0003425c LW
        S.R14 = S.mem[(S.R3 + (-204))] or 0
        -- 0x00034260 BLT
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x34108 else S.pc = 0x34264 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34108] = 87

EsoDoom.AotBlocks[0x34134] = function(S)
        -- 0x00034134 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00034138 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x0003413c SW
        S.mem[(S.R15 + (-48))] = S.R14
        -- 0x00034140 LBU
        do local a = S.R10 + (5); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034144 LBU
        do local a = S.R10 + (4); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034148 ADDI
        S.R10 = BitAnd((S.R10 + (28)), 0xFFFFFFFF)
        -- 0x0003414c SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00034150 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00034154 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00034158 SW
        S.mem[(S.R15 + (-44))] = S.R14
        -- 0x0003415c LBU
        do local a = S.R10 + (-21); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034160 LBU
        do local a = S.R10 + (-22); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034164 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00034168 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x0003416c SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00034170 SW
        S.mem[(S.R15 + (-40))] = S.R14
        -- 0x00034174 LBU
        do local a = S.R10 + (-3); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034178 LBU
        do local a = S.R10 + (-4); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003417c SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00034180 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00034184 SH
        do local a = S.R15 + (-4)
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
        -- 0x00034188 LBU
        do local a = S.R10 + (-19); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003418c LBU
        do local a = S.R10 + (-20); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034190 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00034194 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00034198 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x0003419c SW
        S.mem[(S.R15 + (-36))] = S.R14
        -- 0x000341a0 LBU
        do local a = S.R10 + (-17); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000341a4 LBU
        do local a = S.R10 + (-18); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000341a8 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x000341ac OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x000341b0 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x000341b4 SW
        S.mem[(S.R15 + (-32))] = S.R14
        -- 0x000341b8 LBU
        do local a = S.R10 + (-15); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000341bc LBU
        do local a = S.R10 + (-16); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000341c0 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x000341c4 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x000341c8 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x000341cc SW
        S.mem[(S.R15 + (-28))] = S.R14
        -- 0x000341d0 LBU
        do local a = S.R10 + (-13); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000341d4 LBU
        do local a = S.R10 + (-14); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000341d8 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x000341dc OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x000341e0 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x000341e4 SW
        S.mem[(S.R15 + (-24))] = S.R14
        -- 0x000341e8 LBU
        do local a = S.R10 + (-1); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000341ec LBU
        do local a = S.R10 + (-2); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000341f0 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x000341f4 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x000341f8 SH
        do local a = S.R15 + (-2)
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
        -- 0x000341fc LBU
        do local a = S.R10 + (-11); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034200 LBU
        do local a = S.R10 + (-12); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034204 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00034208 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x0003420c SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00034210 SW
        S.mem[(S.R15 + (-20))] = S.R14
        -- 0x00034214 LBU
        do local a = S.R10 + (-9); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034218 LBU
        do local a = S.R10 + (-10); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003421c SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00034220 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00034224 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00034228 SW
        S.mem[(S.R15 + (-16))] = S.R14
        -- 0x0003422c LBU
        do local a = S.R10 + (-7); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034230 LBU
        do local a = S.R10 + (-8); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034234 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00034238 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x0003423c SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00034240 SW
        S.mem[(S.R15 + (-12))] = S.R14
        -- 0x00034244 LBU
        do local a = S.R10 + (-5); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034248 LBU
        do local a = S.R10 + (-6); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003424c SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00034250 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00034254 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00034258 SW
        S.mem[(S.R15 + (-8))] = S.R14
        -- 0x0003425c LW
        S.R14 = S.mem[(S.R3 + (-204))] or 0
        -- 0x00034260 BLT
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x34108 else S.pc = 0x34264 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34134] = 76

EsoDoom.AotBlocks[0x34264] = function(S)
        -- 0x00034264 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00034268 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003426c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00034270 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00034274 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x00034278 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003427c JAL
        S.pc = 0x4a9ec
        return
end
EsoDoom.AotBlockInsnCounts[0x34264] = 7

EsoDoom.AotBlocks[0x34280] = function(S)
        -- 0x00034280 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00034284 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00034288 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0003428c SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00034290 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00034294 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00034298 JAL
        S.R1 = 0x3429c
        S.pc = 0x4a6ec
        return
end
EsoDoom.AotBlockInsnCounts[0x34280] = 7

EsoDoom.AotBlocks[0x3429c] = function(S)
        -- 0x0003429c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000342a0 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000342a4 JAL
        S.R1 = 0x342a8
        S.pc = 0x4a600
        return
end
EsoDoom.AotBlockInsnCounts[0x3429c] = 3

EsoDoom.AotBlocks[0x342a8] = function(S)
        -- 0x000342a8 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000342ac BGEU
        if S.R15 >= S.R10 then S.pc = 0x343a8 else S.pc = 0x342b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x342a8] = 2

EsoDoom.AotBlocks[0x342b0] = function(S)
        -- 0x000342b0 LUI
        S.R15 = 0xccccd000
        -- 0x000342b4 ADDI
        S.R15 = BitAnd((S.R15 + (-819)), 0xFFFFFFFF)
        -- 0x000342b8 MULHU
        S.R10 = math.floor((S.R10 * S.R15) / 0x100000000)
        -- 0x000342bc SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x000342c0 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x000342c4 LUI
        S.R19 = 0x3100000
        -- 0x000342c8 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x000342cc SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x000342d0 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x000342d4 ADDI
        S.R19 = BitAnd((S.R19 + (191)), 0xFFFFFFFF)
        -- 0x000342d8 ADDI
        S.R18 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000342dc SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 3), 0xFFFFFFFF)
        -- 0x000342e0 SLLI
        S.R9 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x000342e4 ADD
        S.R9 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x000342e8 SLLI
        S.R9 = BitAnd((S.R9 * 2), 0xFFFFFFFF)
        -- 0x000342ec ADDI
        S.R20 = BitAnd((S.R0 + (25)), 0xFFFFFFFF)
        -- 0x000342f0 ADD
        S.R9 = BitAnd((S.R8 + S.R9), 0xFFFFFFFF)
        -- 0x000342f4 LBU
        do local a = S.R8 + (7); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000342f8 LBU
        do local a = S.R8 + (6); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000342fc LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00034300 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00034304 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00034308 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0003430c ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x00034310 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00034314 BEQ
        if S.R14 == S.R18 then S.pc = 0x34334 else S.pc = 0x34318 end
        return
end
EsoDoom.AotBlockInsnCounts[0x342b0] = 26

EsoDoom.AotBlocks[0x342f4] = function(S)
        -- 0x000342f4 LBU
        do local a = S.R8 + (7); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000342f8 LBU
        do local a = S.R8 + (6); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000342fc LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00034300 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00034304 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00034308 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0003430c ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x00034310 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00034314 BEQ
        if S.R14 == S.R18 then S.pc = 0x34334 else S.pc = 0x34318 end
        return
end
EsoDoom.AotBlockInsnCounts[0x342f4] = 9

EsoDoom.AotBlocks[0x34300] = function(S)
        -- 0x00034300 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00034304 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00034308 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0003430c ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x00034310 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00034314 BEQ
        if S.R14 == S.R18 then S.pc = 0x34334 else S.pc = 0x34318 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34300] = 6

EsoDoom.AotBlocks[0x34318] = function(S)
        -- 0x00034318 ADDI
        S.R14 = BitAnd((S.R15 + (-64)), 0xFFFFFFFF)
        -- 0x0003431c SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00034320 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00034324 SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R19, S.R14 % 0x20), 0xFFFFFFFF)
        -- 0x00034328 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x1)
        -- 0x0003432c BLTU
        if S.R20 < S.R14 then S.pc = 0x34334 else S.pc = 0x34330 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34318] = 6

EsoDoom.AotBlocks[0x34330] = function(S)
        -- 0x00034330 BNE
        if S.R13 ~= S.R0 then S.pc = 0x34394 else S.pc = 0x34334 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34330] = 1

EsoDoom.AotBlocks[0x34334] = function(S)
        -- 0x00034334 LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034338 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003433c ADDI
        S.R8 = BitAnd((S.R8 + (10)), 0xFFFFFFFF)
        -- 0x00034340 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00034344 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x00034348 SH
        do local a = S.R2 + (4)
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
        -- 0x0003434c LBU
        do local a = S.R8 + (-7); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034350 LBU
        do local a = S.R8 + (-8); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034354 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00034358 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x0003435c SH
        do local a = S.R2 + (6)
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
        -- 0x00034360 LBU
        do local a = S.R8 + (-5); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034364 LBU
        do local a = S.R8 + (-6); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034368 SH
        do local a = S.R2 + (10)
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
        -- 0x0003436c SLLI
        S.R15 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00034370 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00034374 SH
        do local a = S.R2 + (8)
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
        -- 0x00034378 LBU
        do local a = S.R8 + (-1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003437c LBU
        do local a = S.R8 + (-2); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034380 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00034384 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00034388 SH
        do local a = S.R2 + (12)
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
        -- 0x0003438c JAL
        S.R1 = 0x34390
        S.pc = 0x2adb4
        return
end
EsoDoom.AotBlockInsnCounts[0x34334] = 23

EsoDoom.AotBlocks[0x34390] = function(S)
        -- 0x00034390 BNE
        if S.R9 ~= S.R8 then S.pc = 0x342f4 else S.pc = 0x34394 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34390] = 1

EsoDoom.AotBlocks[0x34394] = function(S)
        -- 0x00034394 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00034398 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0003439c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x000343a0 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x000343a4 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x000343a8 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000343ac JAL
        S.R1 = 0x343b0
        S.pc = 0x4a9ec
        return
end
EsoDoom.AotBlockInsnCounts[0x34394] = 7

EsoDoom.AotBlocks[0x343a8] = function(S)
        -- 0x000343a8 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000343ac JAL
        S.R1 = 0x343b0
        S.pc = 0x4a9ec
        return
end
EsoDoom.AotBlockInsnCounts[0x343a8] = 2

EsoDoom.AotBlocks[0x343b0] = function(S)
        -- 0x000343b0 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x000343b4 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x000343b8 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x000343bc ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x000343c0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x343b0] = 5

EsoDoom.AotBlocks[0x343c4] = function(S)
        -- 0x000343c4 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x000343c8 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x000343cc SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x000343d0 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x000343d4 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x000343d8 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000343dc JAL
        S.R1 = 0x343e0
        S.pc = 0x4a600
        return
end
EsoDoom.AotBlockInsnCounts[0x343c4] = 7

EsoDoom.AotBlocks[0x343e0] = function(S)
        -- 0x000343e0 LUI
        S.R14 = 0x92492000
        -- 0x000343e4 ADDI
        S.R14 = BitAnd((S.R14 + (1171)), 0xFFFFFFFF)
        -- 0x000343e8 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R10, 1), 0xFFFFFFFF)
        -- 0x000343ec MULHU
        S.R15 = math.floor((S.R15 * S.R14) / 0x100000000)
        -- 0x000343f0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000343f4 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000343f8 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x000343fc SLLI
        S.R10 = BitAnd((S.R15 * 64), 0xFFFFFFFF)
        -- 0x00034400 SW
        S.mem[(S.R3 + (-212))] = S.R15
        -- 0x00034404 JAL
        S.R1 = 0x34408
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x343e0] = 10

EsoDoom.AotBlocks[0x343e8] = function(S)
        -- 0x000343e8 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R10, 1), 0xFFFFFFFF)
        -- 0x000343ec MULHU
        S.R15 = math.floor((S.R15 * S.R14) / 0x100000000)
        -- 0x000343f0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000343f4 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000343f8 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x000343fc SLLI
        S.R10 = BitAnd((S.R15 * 64), 0xFFFFFFFF)
        -- 0x00034400 SW
        S.mem[(S.R3 + (-212))] = S.R15
        -- 0x00034404 JAL
        S.R1 = 0x34408
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x343e8] = 8

EsoDoom.AotBlocks[0x34408] = function(S)
        -- 0x00034408 LW
        S.R12 = S.mem[(S.R3 + (-212))] or 0
        -- 0x0003440c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00034410 SW
        S.mem[(S.R3 + (-216))] = S.R10
        -- 0x00034414 SLLI
        S.R12 = BitAnd((S.R12 * 64), 0xFFFFFFFF)
        -- 0x00034418 JAL
        S.R1 = 0x3441c
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x34408] = 5

EsoDoom.AotBlocks[0x3441c] = function(S)
        -- 0x0003441c ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00034420 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00034424 JAL
        S.R1 = 0x34428
        S.pc = 0x4a6ec
        return
end
EsoDoom.AotBlockInsnCounts[0x3441c] = 3

EsoDoom.AotBlocks[0x34428] = function(S)
        -- 0x00034428 LW
        S.R13 = S.mem[(S.R3 + (-212))] or 0
        -- 0x0003442c BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x34608 else S.pc = 0x34430 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34428] = 2

EsoDoom.AotBlocks[0x34430] = function(S)
        -- 0x00034430 LW
        S.R8 = S.mem[(S.R3 + (-216))] or 0
        -- 0x00034434 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00034438 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x0003443c SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00034440 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x00034444 SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x00034448 SW
        S.mem[(S.R2 + (4))] = S.R25
        -- 0x0003444c SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00034450 SW
        S.mem[(S.R2 + (0))] = S.R26
        -- 0x00034454 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00034458 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003445c ADDI
        S.R25 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00034460 ADDI
        S.R22 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00034464 LBU
        do local a = S.R9 + (5); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034468 LBU
        do local a = S.R9 + (4); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003446c LW
        S.R26 = S.mem[(S.R3 + (-176))] or 0
        -- 0x00034470 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00034474 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00034478 SH
        do local a = S.R8 + (16)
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
        -- 0x0003447c LBU
        do local a = S.R9 + (7); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034480 LBU
        do local a = S.R9 + (6); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034484 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00034488 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x0003448c SH
        do local a = S.R8 + (18)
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
        -- 0x00034490 LBU
        do local a = S.R9 + (9); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034494 LBU
        do local a = S.R9 + (8); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034498 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003449c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x000344a0 SH
        do local a = S.R8 + (20)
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
        -- 0x000344a4 LBU
        do local a = S.R9 + (1); local m = a % 4
          S.R18 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000344a8 LBU
        do local a = S.R9 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000344ac SLLI
        S.R18 = BitAnd((S.R18 * 256), 0xFFFFFFFF)
        -- 0x000344b0 OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R18, S.R15), 0xFFFFFFFF)
        -- 0x000344b4 SLLI
        S.R18 = BitAnd((S.R18 * 65536), 0xFFFFFFFF)
        -- 0x000344b8 SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 16), 0xFFFFFFFF)
        -- 0x000344bc SLLI
        S.R18 = BitAnd((S.R18 * 8), 0xFFFFFFFF)
        -- 0x000344c0 ADD
        S.R18 = BitAnd((S.R26 + S.R18), 0xFFFFFFFF)
        -- 0x000344c4 SW
        S.mem[(S.R8 + (0))] = S.R18
        -- 0x000344c8 LBU
        do local a = S.R9 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000344cc LBU
        do local a = S.R9 + (2); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000344d0 LW
        S.R16 = S.mem[(S.R18 + (0))] or 0
        -- 0x000344d4 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x000344d8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x000344dc SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000344e0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000344e4 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x000344e8 ADD
        S.R26 = BitAnd((S.R26 + S.R15), 0xFFFFFFFF)
        -- 0x000344ec LW
        S.R12 = S.mem[(S.R26 + (0))] or 0
        -- 0x000344f0 SW
        S.mem[(S.R8 + (4))] = S.R26
        -- 0x000344f4 SUB
        S.R11 = BitAnd((S.R12 - S.R16), 0xFFFFFFFF)
        -- 0x000344f8 SW
        S.mem[(S.R8 + (8))] = S.R11
        -- 0x000344fc LW
        S.R15 = S.mem[(S.R26 + (4))] or 0
        -- 0x00034500 LW
        S.R14 = S.mem[(S.R18 + (4))] or 0
        -- 0x00034504 SUB
        S.R10 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00034508 SW
        S.mem[(S.R8 + (12))] = S.R10
        -- 0x0003450c BNE
        if S.R11 ~= S.R0 then S.pc = 0x345d0 else S.pc = 0x34510 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34430] = 56

EsoDoom.AotBlocks[0x34464] = function(S)
        -- 0x00034464 LBU
        do local a = S.R9 + (5); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034468 LBU
        do local a = S.R9 + (4); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003446c LW
        S.R26 = S.mem[(S.R3 + (-176))] or 0
        -- 0x00034470 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00034474 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00034478 SH
        do local a = S.R8 + (16)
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
        -- 0x0003447c LBU
        do local a = S.R9 + (7); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034480 LBU
        do local a = S.R9 + (6); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034484 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00034488 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x0003448c SH
        do local a = S.R8 + (18)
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
        -- 0x00034490 LBU
        do local a = S.R9 + (9); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034494 LBU
        do local a = S.R9 + (8); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034498 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003449c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x000344a0 SH
        do local a = S.R8 + (20)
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
        -- 0x000344a4 LBU
        do local a = S.R9 + (1); local m = a % 4
          S.R18 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000344a8 LBU
        do local a = S.R9 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000344ac SLLI
        S.R18 = BitAnd((S.R18 * 256), 0xFFFFFFFF)
        -- 0x000344b0 OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R18, S.R15), 0xFFFFFFFF)
        -- 0x000344b4 SLLI
        S.R18 = BitAnd((S.R18 * 65536), 0xFFFFFFFF)
        -- 0x000344b8 SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 16), 0xFFFFFFFF)
        -- 0x000344bc SLLI
        S.R18 = BitAnd((S.R18 * 8), 0xFFFFFFFF)
        -- 0x000344c0 ADD
        S.R18 = BitAnd((S.R26 + S.R18), 0xFFFFFFFF)
        -- 0x000344c4 SW
        S.mem[(S.R8 + (0))] = S.R18
        -- 0x000344c8 LBU
        do local a = S.R9 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000344cc LBU
        do local a = S.R9 + (2); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000344d0 LW
        S.R16 = S.mem[(S.R18 + (0))] or 0
        -- 0x000344d4 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x000344d8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x000344dc SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000344e0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000344e4 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x000344e8 ADD
        S.R26 = BitAnd((S.R26 + S.R15), 0xFFFFFFFF)
        -- 0x000344ec LW
        S.R12 = S.mem[(S.R26 + (0))] or 0
        -- 0x000344f0 SW
        S.mem[(S.R8 + (4))] = S.R26
        -- 0x000344f4 SUB
        S.R11 = BitAnd((S.R12 - S.R16), 0xFFFFFFFF)
        -- 0x000344f8 SW
        S.mem[(S.R8 + (8))] = S.R11
        -- 0x000344fc LW
        S.R15 = S.mem[(S.R26 + (4))] or 0
        -- 0x00034500 LW
        S.R14 = S.mem[(S.R18 + (4))] or 0
        -- 0x00034504 SUB
        S.R10 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00034508 SW
        S.mem[(S.R8 + (12))] = S.R10
        -- 0x0003450c BNE
        if S.R11 ~= S.R0 then S.pc = 0x345d0 else S.pc = 0x34510 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34464] = 43

EsoDoom.AotBlocks[0x34510] = function(S)
        -- 0x00034510 SW
        S.mem[(S.R8 + (44))] = S.R25
        -- 0x00034514 BGE
        do local a = S.R16; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x34524 else S.pc = 0x34518 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34510] = 2

EsoDoom.AotBlocks[0x34514] = function(S)
        -- 0x00034514 BGE
        do local a = S.R16; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x34524 else S.pc = 0x34518 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34514] = 1

EsoDoom.AotBlocks[0x34518] = function(S)
        -- 0x00034518 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003451c ADDI
        S.R12 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00034520 ADDI
        S.R16 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00034524 SW
        S.mem[(S.R8 + (40))] = S.R16
        -- 0x00034528 SW
        S.mem[(S.R8 + (36))] = S.R12
        -- 0x0003452c BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3453c else S.pc = 0x34530 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34518] = 6

EsoDoom.AotBlocks[0x34524] = function(S)
        -- 0x00034524 SW
        S.mem[(S.R8 + (40))] = S.R16
        -- 0x00034528 SW
        S.mem[(S.R8 + (36))] = S.R12
        -- 0x0003452c BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3453c else S.pc = 0x34530 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34524] = 3

EsoDoom.AotBlocks[0x34530] = function(S)
        -- 0x00034530 ADDI
        S.R12 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00034534 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00034538 ADDI
        S.R14 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003453c SW
        S.mem[(S.R8 + (28))] = S.R14
        -- 0x00034540 SW
        S.mem[(S.R8 + (32))] = S.R15
        -- 0x00034544 LBU
        do local a = S.R9 + (11); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034548 LBU
        do local a = S.R9 + (10); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003454c SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00034550 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00034554 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00034558 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x0003455c SH
        do local a = S.R8 + (22)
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
        -- 0x00034560 LBU
        do local a = S.R9 + (13); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034564 LBU
        do local a = S.R9 + (12); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034568 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003456c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00034570 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00034574 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00034578 SH
        do local a = S.R8 + (24)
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
        -- 0x0003457c BEQ
        if S.R14 == S.R22 then S.pc = 0x34624 else S.pc = 0x34580 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34530] = 20

EsoDoom.AotBlocks[0x3453c] = function(S)
        -- 0x0003453c SW
        S.mem[(S.R8 + (28))] = S.R14
        -- 0x00034540 SW
        S.mem[(S.R8 + (32))] = S.R15
        -- 0x00034544 LBU
        do local a = S.R9 + (11); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034548 LBU
        do local a = S.R9 + (10); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003454c SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00034550 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00034554 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00034558 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x0003455c SH
        do local a = S.R8 + (22)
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
        -- 0x00034560 LBU
        do local a = S.R9 + (13); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034564 LBU
        do local a = S.R9 + (12); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034568 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003456c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00034570 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00034574 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00034578 SH
        do local a = S.R8 + (24)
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
        -- 0x0003457c BEQ
        if S.R14 == S.R22 then S.pc = 0x34624 else S.pc = 0x34580 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3453c] = 17

EsoDoom.AotBlocks[0x34580] = function(S)
        -- 0x00034580 LW
        S.R11 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00034584 SLLI
        S.R12 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00034588 ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x0003458c SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00034590 ADD
        S.R14 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x00034594 LW
        S.R14 = S.mem[(S.R14 + (16))] or 0
        -- 0x00034598 SW
        S.mem[(S.R8 + (48))] = S.R14
        -- 0x0003459c BEQ
        if S.R15 == S.R22 then S.pc = 0x345dc else S.pc = 0x345a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34580] = 8

EsoDoom.AotBlocks[0x34598] = function(S)
        -- 0x00034598 SW
        S.mem[(S.R8 + (48))] = S.R14
        -- 0x0003459c BEQ
        if S.R15 == S.R22 then S.pc = 0x345dc else S.pc = 0x345a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34598] = 2

EsoDoom.AotBlocks[0x345a0] = function(S)
        -- 0x000345a0 LW
        S.R12 = S.mem[(S.R3 + (-224))] or 0
        -- 0x000345a4 SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000345a8 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000345ac SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000345b0 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x000345b4 LW
        S.R15 = S.mem[(S.R15 + (16))] or 0
        -- 0x000345b8 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x000345bc SW
        S.mem[(S.R8 + (52))] = S.R15
        -- 0x000345c0 BGE
        do local a = S.R21; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x345e8 else S.pc = 0x345c4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x345a0] = 9

EsoDoom.AotBlocks[0x345c4] = function(S)
        -- 0x000345c4 ADDI
        S.R9 = BitAnd((S.R9 + (14)), 0xFFFFFFFF)
        -- 0x000345c8 ADDI
        S.R8 = BitAnd((S.R8 + (64)), 0xFFFFFFFF)
        -- 0x000345cc JAL
        S.pc = 0x34464
        return
end
EsoDoom.AotBlockInsnCounts[0x345c4] = 3

EsoDoom.AotBlocks[0x345d0] = function(S)
        -- 0x000345d0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x3462c else S.pc = 0x345d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x345d0] = 1

EsoDoom.AotBlocks[0x345d4] = function(S)
        -- 0x000345d4 SW
        S.mem[(S.R8 + (44))] = S.R0
        -- 0x000345d8 JAL
        S.pc = 0x34514
        return
end
EsoDoom.AotBlockInsnCounts[0x345d4] = 2

EsoDoom.AotBlocks[0x345dc] = function(S)
        -- 0x000345dc SW
        S.mem[(S.R8 + (52))] = S.R0
        -- 0x000345e0 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x000345e4 BLT
        do local a = S.R21; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x345c4 else S.pc = 0x345e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x345dc] = 3

EsoDoom.AotBlocks[0x345e8] = function(S)
        -- 0x000345e8 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x000345ec LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x000345f0 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x000345f4 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x000345f8 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x000345fc LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x00034600 LW
        S.R25 = S.mem[(S.R2 + (4))] or 0
        -- 0x00034604 LW
        S.R26 = S.mem[(S.R2 + (0))] or 0
        -- 0x00034608 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0003460c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00034610 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00034614 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00034618 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003461c ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00034620 JAL
        S.pc = 0x4a9ec
        return
end
EsoDoom.AotBlockInsnCounts[0x345e8] = 15

EsoDoom.AotBlocks[0x34608] = function(S)
        -- 0x00034608 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0003460c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00034610 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00034614 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00034618 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003461c ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00034620 JAL
        S.pc = 0x4a9ec
        return
end
EsoDoom.AotBlockInsnCounts[0x34608] = 7

EsoDoom.AotBlocks[0x34624] = function(S)
        -- 0x00034624 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00034628 JAL
        S.pc = 0x34598
        return
end
EsoDoom.AotBlockInsnCounts[0x34624] = 2

EsoDoom.AotBlocks[0x3462c] = function(S)
        -- 0x0003462c JAL
        S.R1 = 0x34630
        S.pc = 0x1cbf4
        return
end
EsoDoom.AotBlockInsnCounts[0x3462c] = 1

EsoDoom.AotBlocks[0x34630] = function(S)
        -- 0x00034630 BGE
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x34654 else S.pc = 0x34634 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34630] = 1

EsoDoom.AotBlocks[0x34634] = function(S)
        -- 0x00034634 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00034638 SW
        S.mem[(S.R8 + (44))] = S.R15
        -- 0x0003463c LW
        S.R16 = S.mem[(S.R18 + (0))] or 0
        -- 0x00034640 LW
        S.R14 = S.mem[(S.R18 + (4))] or 0
        -- 0x00034644 LW
        S.R12 = S.mem[(S.R26 + (0))] or 0
        -- 0x00034648 LW
        S.R15 = S.mem[(S.R26 + (4))] or 0
        -- 0x0003464c LW
        S.R13 = S.mem[(S.R3 + (-212))] or 0
        -- 0x00034650 JAL
        S.pc = 0x34514
        return
end
EsoDoom.AotBlockInsnCounts[0x34634] = 8

EsoDoom.AotBlocks[0x34638] = function(S)
        -- 0x00034638 SW
        S.mem[(S.R8 + (44))] = S.R15
        -- 0x0003463c LW
        S.R16 = S.mem[(S.R18 + (0))] or 0
        -- 0x00034640 LW
        S.R14 = S.mem[(S.R18 + (4))] or 0
        -- 0x00034644 LW
        S.R12 = S.mem[(S.R26 + (0))] or 0
        -- 0x00034648 LW
        S.R15 = S.mem[(S.R26 + (4))] or 0
        -- 0x0003464c LW
        S.R13 = S.mem[(S.R3 + (-212))] or 0
        -- 0x00034650 JAL
        S.pc = 0x34514
        return
end
EsoDoom.AotBlockInsnCounts[0x34638] = 7

EsoDoom.AotBlocks[0x34654] = function(S)
        -- 0x00034654 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00034658 JAL
        S.pc = 0x34638
        return
end
EsoDoom.AotBlockInsnCounts[0x34654] = 2

EsoDoom.AotBlocks[0x3465c] = function(S)
        -- 0x0003465c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00034660 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00034664 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00034668 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0003466c SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x00034670 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00034674 JAL
        S.R1 = 0x34678
        S.pc = 0x4a600
        return
end
EsoDoom.AotBlockInsnCounts[0x3465c] = 7

EsoDoom.AotBlocks[0x34678] = function(S)
        -- 0x00034678 LUI
        S.R15 = 0x88889000
        -- 0x0003467c ADDI
        S.R15 = BitAnd((S.R15 + (-1911)), 0xFFFFFFFF)
        -- 0x00034680 MULHU
        S.R15 = math.floor((S.R10 * S.R15) / 0x100000000)
        -- 0x00034684 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00034688 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0003468c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 4), 0xFFFFFFFF)
        -- 0x00034690 SLLI
        S.R10 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00034694 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00034698 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003469c SW
        S.mem[(S.R3 + (-220))] = S.R15
        -- 0x000346a0 JAL
        S.R1 = 0x346a4
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x34678] = 11

EsoDoom.AotBlocks[0x346a4] = function(S)
        -- 0x000346a4 LW
        S.R15 = S.mem[(S.R3 + (-220))] or 0
        -- 0x000346a8 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000346ac SW
        S.mem[(S.R3 + (-224))] = S.R10
        -- 0x000346b0 SLLI
        S.R12 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000346b4 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x000346b8 SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x000346bc JAL
        S.R1 = 0x346c0
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x346a4] = 7

EsoDoom.AotBlocks[0x346c0] = function(S)
        -- 0x000346c0 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000346c4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000346c8 JAL
        S.R1 = 0x346cc
        S.pc = 0x4a6ec
        return
end
EsoDoom.AotBlockInsnCounts[0x346c0] = 3

EsoDoom.AotBlocks[0x346cc] = function(S)
        -- 0x000346cc LW
        S.R15 = S.mem[(S.R3 + (-220))] or 0
        -- 0x000346d0 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x34794 else S.pc = 0x346d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x346cc] = 2

EsoDoom.AotBlocks[0x346d4] = function(S)
        -- 0x000346d4 LW
        S.R9 = S.mem[(S.R3 + (-224))] or 0
        -- 0x000346d8 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x000346dc SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x000346e0 SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x000346e4 SW
        S.mem[(S.R2 + (0))] = S.R22
        -- 0x000346e8 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000346ec ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000346f0 ADDI
        S.R19 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x000346f4 LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000346f8 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000346fc ADDI
        S.R10 = BitAnd((S.R8 + (4)), 0xFFFFFFFF)
        -- 0x00034700 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00034704 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00034708 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0003470c SW
        S.mem[(S.R9 + (0))] = S.R15
        -- 0x00034710 LBU
        do local a = S.R8 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034714 LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034718 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x0003471c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00034720 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00034724 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00034728 SW
        S.mem[(S.R9 + (4))] = S.R15
        -- 0x0003472c JAL
        S.R1 = 0x34730
        S.pc = 0x3aea8
        return
end
EsoDoom.AotBlockInsnCounts[0x346d4] = 23

EsoDoom.AotBlocks[0x346f4] = function(S)
        -- 0x000346f4 LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000346f8 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000346fc ADDI
        S.R10 = BitAnd((S.R8 + (4)), 0xFFFFFFFF)
        -- 0x00034700 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00034704 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00034708 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0003470c SW
        S.mem[(S.R9 + (0))] = S.R15
        -- 0x00034710 LBU
        do local a = S.R8 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034714 LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034718 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x0003471c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00034720 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00034724 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00034728 SW
        S.mem[(S.R9 + (4))] = S.R15
        -- 0x0003472c JAL
        S.R1 = 0x34730
        S.pc = 0x3aea8
        return
end
EsoDoom.AotBlockInsnCounts[0x346f4] = 15

EsoDoom.AotBlocks[0x34730] = function(S)
        -- 0x00034730 SH
        do local a = S.R9 + (8)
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
        -- 0x00034734 ADDI
        S.R10 = BitAnd((S.R8 + (12)), 0xFFFFFFFF)
        -- 0x00034738 JAL
        S.R1 = 0x3473c
        S.pc = 0x3aea8
        return
end
EsoDoom.AotBlockInsnCounts[0x34730] = 3

EsoDoom.AotBlocks[0x3473c] = function(S)
        -- 0x0003473c SH
        do local a = S.R9 + (10)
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
        -- 0x00034740 ADDI
        S.R10 = BitAnd((S.R8 + (20)), 0xFFFFFFFF)
        -- 0x00034744 JAL
        S.R1 = 0x34748
        S.pc = 0x3aea8
        return
end
EsoDoom.AotBlockInsnCounts[0x3473c] = 3

EsoDoom.AotBlocks[0x34748] = function(S)
        -- 0x00034748 SH
        do local a = S.R9 + (12)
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
        -- 0x0003474c LBU
        do local a = S.R8 + (29); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034750 LBU
        do local a = S.R8 + (28); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034754 LW
        S.R14 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00034758 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003475c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00034760 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00034764 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00034768 MUL
        do local a = S.R15; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0003476c LW
        S.R13 = S.mem[(S.R3 + (-220))] or 0
        -- 0x00034770 ADDI
        S.R8 = BitAnd((S.R8 + (30)), 0xFFFFFFFF)
        -- 0x00034774 ADDI
        S.R9 = BitAnd((S.R9 + (20)), 0xFFFFFFFF)
        -- 0x00034778 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003477c SW
        S.mem[(S.R9 + (-4))] = S.R15
        -- 0x00034780 BLT
        do local a = S.R21; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x346f4 else S.pc = 0x34784 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34748] = 15

EsoDoom.AotBlocks[0x34784] = function(S)
        -- 0x00034784 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00034788 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003478c LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x00034790 LW
        S.R22 = S.mem[(S.R2 + (0))] or 0
        -- 0x00034794 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00034798 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003479c LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x000347a0 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000347a4 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x000347a8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000347ac JAL
        S.pc = 0x4a9ec
        return
end
EsoDoom.AotBlockInsnCounts[0x34784] = 11

EsoDoom.AotBlocks[0x34794] = function(S)
        -- 0x00034794 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00034798 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003479c LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x000347a0 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000347a4 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x000347a8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000347ac JAL
        S.pc = 0x4a9ec
        return
end
EsoDoom.AotBlockInsnCounts[0x34794] = 7

EsoDoom.AotBlocks[0x347b0] = function(S)
        -- 0x000347b0 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000347b4 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000347b8 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x000347bc ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000347c0 JAL
        S.R1 = 0x347c4
        S.pc = 0x4a600
        return
end
EsoDoom.AotBlockInsnCounts[0x347b0] = 5

EsoDoom.AotBlocks[0x347c4] = function(S)
        -- 0x000347c4 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000347c8 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000347cc JAL
        S.R1 = 0x347d0
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x347c4] = 3

EsoDoom.AotBlocks[0x347d0] = function(S)
        -- 0x000347d0 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000347d4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000347d8 SW
        S.mem[(S.R3 + (-244))] = S.R11
        -- 0x000347dc JAL
        S.R1 = 0x347e0
        S.pc = 0x4a668
        return
end
EsoDoom.AotBlockInsnCounts[0x347d0] = 4

EsoDoom.AotBlocks[0x347e0] = function(S)
        -- 0x000347e0 LW
        S.R15 = S.mem[(S.R3 + (-244))] or 0
        -- 0x000347e4 LH
        do local a = S.R15 + (4); local m = a % 4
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
        -- 0x000347e8 LH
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
          S.R16 = h end
        -- 0x000347ec LH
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
          S.R13 = h end
        -- 0x000347f0 LH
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
          S.R14 = h end
        -- 0x000347f4 MUL
        do local a = S.R10; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R8 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000347f8 ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x000347fc SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00034800 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00034804 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00034808 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0003480c SW
        S.mem[(S.R3 + (-232))] = S.R10
        -- 0x00034810 SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x00034814 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00034818 SW
        S.mem[(S.R3 + (-240))] = S.R15
        -- 0x0003481c SW
        S.mem[(S.R3 + (-248))] = S.R13
        -- 0x00034820 SW
        S.mem[(S.R3 + (-252))] = S.R14
        -- 0x00034824 SW
        S.mem[(S.R3 + (-236))] = S.R16
        -- 0x00034828 JAL
        S.R1 = 0x3482c
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x347e0] = 19

EsoDoom.AotBlocks[0x3482c] = function(S)
        -- 0x0003482c ADDI
        S.R12 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00034830 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00034834 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00034838 SW
        S.mem[(S.R3 + (-256))] = S.R10
        -- 0x0003483c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00034840 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00034844 JAL
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x3482c] = 7

EsoDoom.AotBlocks[0x34848] = function(S)
        -- 0x00034848 LW
        S.R12 = S.mem[(S.R3 + (-196))] or 0
        -- 0x0003484c ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x00034850 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x00034854 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x00034858 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x0003485c SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x00034860 BGE
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x34894 else S.pc = 0x34864 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34848] = 7

EsoDoom.AotBlocks[0x34864] = function(S)
        -- 0x00034864 LW
        S.R14 = S.mem[(S.R3 + (-200))] or 0
        -- 0x00034868 LW
        S.R11 = S.mem[(S.R3 + (-184))] or 0
        -- 0x0003486c ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00034870 LH
        do local a = S.R14 + (6); local m = a % 4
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
        -- 0x00034874 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00034878 ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x0003487c SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00034880 ADD
        S.R15 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x00034884 LW
        S.R15 = S.mem[(S.R15 + (16))] or 0
        -- 0x00034888 LW
        S.R15 = S.mem[(S.R15 + (16))] or 0
        -- 0x0003488c SW
        S.mem[(S.R14 + (-8))] = S.R15
        -- 0x00034890 BNE
        if S.R13 ~= S.R12 then S.pc = 0x34870 else S.pc = 0x34894 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34864] = 12

EsoDoom.AotBlocks[0x34870] = function(S)
        -- 0x00034870 LH
        do local a = S.R14 + (6); local m = a % 4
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
        -- 0x00034874 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00034878 ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x0003487c SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00034880 ADD
        S.R15 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x00034884 LW
        S.R15 = S.mem[(S.R15 + (16))] or 0
        -- 0x00034888 LW
        S.R15 = S.mem[(S.R15 + (16))] or 0
        -- 0x0003488c SW
        S.mem[(S.R14 + (-8))] = S.R15
        -- 0x00034890 BNE
        if S.R13 ~= S.R12 then S.pc = 0x34870 else S.pc = 0x34894 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34870] = 9

EsoDoom.AotBlocks[0x34894] = function(S)
        -- 0x00034894 LW
        S.R17 = S.mem[(S.R3 + (-212))] or 0
        -- 0x00034898 SW
        S.mem[(S.R3 + (-228))] = S.R0
        -- 0x0003489c LW
        S.R15 = S.mem[(S.R3 + (-216))] or 0
        -- 0x000348a0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000348a4 BGE
        do local a = S.R0; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x34908 else S.pc = 0x348a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34894] = 5

EsoDoom.AotBlocks[0x348a8] = function(S)
        -- 0x000348a8 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000348ac ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000348b0 JAL
        S.pc = 0x348d0
        return
end
EsoDoom.AotBlockInsnCounts[0x348a8] = 3

EsoDoom.AotBlocks[0x348b4] = function(S)
        -- 0x000348b4 BEQ
        if S.R12 == S.R11 then S.pc = 0x348f0 else S.pc = 0x348b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x348b4] = 1

EsoDoom.AotBlocks[0x348b8] = function(S)
        -- 0x000348b8 LW
        S.R13 = S.mem[(S.R11 + (80))] or 0
        -- 0x000348bc ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x000348c0 ADDI
        S.R15 = BitAnd((S.R15 + (64)), 0xFFFFFFFF)
        -- 0x000348c4 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x000348c8 SW
        S.mem[(S.R11 + (80))] = S.R13
        -- 0x000348cc BEQ
        if S.R10 == S.R17 then S.pc = 0x34900 else S.pc = 0x348d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x348b8] = 6

EsoDoom.AotBlocks[0x348d0] = function(S)
        -- 0x000348d0 LW
        S.R12 = S.mem[(S.R15 + (48))] or 0
        -- 0x000348d4 LW
        S.R11 = S.mem[(S.R15 + (52))] or 0
        -- 0x000348d8 ADDI
        S.R16 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000348dc LW
        S.R13 = S.mem[(S.R12 + (80))] or 0
        -- 0x000348e0 ADDI
        S.R14 = BitAnd((S.R14 + (2)), 0xFFFFFFFF)
        -- 0x000348e4 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x000348e8 SW
        S.mem[(S.R12 + (80))] = S.R13
        -- 0x000348ec BNE
        if S.R11 ~= S.R0 then S.pc = 0x348b4 else S.pc = 0x348f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x348d0] = 8

EsoDoom.AotBlocks[0x348f0] = function(S)
        -- 0x000348f0 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x000348f4 ADDI
        S.R14 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x000348f8 ADDI
        S.R15 = BitAnd((S.R15 + (64)), 0xFFFFFFFF)
        -- 0x000348fc BNE
        if S.R10 ~= S.R17 then S.pc = 0x348d0 else S.pc = 0x34900 end
        return
end
EsoDoom.AotBlockInsnCounts[0x348f0] = 4

EsoDoom.AotBlocks[0x34900] = function(S)
        -- 0x00034900 SW
        S.mem[(S.R3 + (-228))] = S.R14
        -- 0x00034904 SLLI
        S.R10 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00034908 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003490c ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00034910 JAL
        S.R1 = 0x34914
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x34900] = 5

EsoDoom.AotBlocks[0x34908] = function(S)
        -- 0x00034908 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003490c ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00034910 JAL
        S.R1 = 0x34914
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x34908] = 3

EsoDoom.AotBlocks[0x34914] = function(S)
        -- 0x00034914 LW
        S.R17 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00034918 LW
        S.R16 = S.mem[(S.R3 + (-212))] or 0
        -- 0x0003491c BGE
        do local a = S.R0; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x34b40 else S.pc = 0x34920 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34914] = 3

EsoDoom.AotBlocks[0x34920] = function(S)
        -- 0x00034920 ADDI
        S.R13 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x00034924 MUL
        do local a = S.R17; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00034928 LW
        S.R9 = S.mem[(S.R3 + (-192))] or 0
        -- 0x0003492c ADDI
        S.R15 = BitAnd((S.R9 + (80)), 0xFFFFFFFF)
        -- 0x00034930 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00034934 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00034938 SW
        S.mem[(S.R15 + (4))] = S.R10
        -- 0x0003493c SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x00034940 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00034944 ADDI
        S.R15 = BitAnd((S.R15 + (88)), 0xFFFFFFFF)
        -- 0x00034948 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0003494c BNE
        if S.R15 ~= S.R13 then S.pc = 0x34934 else S.pc = 0x34950 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34920] = 12

EsoDoom.AotBlocks[0x34934] = function(S)
        -- 0x00034934 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00034938 SW
        S.mem[(S.R15 + (4))] = S.R10
        -- 0x0003493c SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x00034940 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00034944 ADDI
        S.R15 = BitAnd((S.R15 + (88)), 0xFFFFFFFF)
        -- 0x00034948 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0003494c BNE
        if S.R15 ~= S.R13 then S.pc = 0x34934 else S.pc = 0x34950 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34934] = 7

EsoDoom.AotBlocks[0x34950] = function(S)
        -- 0x00034950 BGE
        do local a = S.R0; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x349cc else S.pc = 0x34954 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34950] = 1

EsoDoom.AotBlocks[0x34954] = function(S)
        -- 0x00034954 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00034958 JAL
        S.pc = 0x349a4
        return
end
EsoDoom.AotBlockInsnCounts[0x34954] = 2

EsoDoom.AotBlocks[0x3495c] = function(S)
        -- 0x0003495c LW
        S.R11 = S.mem[(S.R14 + (80))] or 0
        -- 0x00034960 LW
        S.R10 = S.mem[(S.R14 + (84))] or 0
        -- 0x00034964 SLLI
        S.R6 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x00034968 ADD
        S.R10 = BitAnd((S.R10 + S.R6), 0xFFFFFFFF)
        -- 0x0003496c ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00034970 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x00034974 SW
        S.mem[(S.R14 + (80))] = S.R11
        -- 0x00034978 BEQ
        if S.R12 == S.R0 then S.pc = 0x3499c else S.pc = 0x3497c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3495c] = 8

EsoDoom.AotBlocks[0x3497c] = function(S)
        -- 0x0003497c BEQ
        if S.R14 == S.R12 then S.pc = 0x3499c else S.pc = 0x34980 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3497c] = 1

EsoDoom.AotBlocks[0x34980] = function(S)
        -- 0x00034980 LW
        S.R14 = S.mem[(S.R12 + (80))] or 0
        -- 0x00034984 LW
        S.R11 = S.mem[(S.R12 + (84))] or 0
        -- 0x00034988 SLLI
        S.R10 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0003498c ADD
        S.R11 = BitAnd((S.R11 + S.R10), 0xFFFFFFFF)
        -- 0x00034990 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00034994 SW
        S.mem[(S.R11 + (0))] = S.R15
        -- 0x00034998 SW
        S.mem[(S.R12 + (80))] = S.R14
        -- 0x0003499c ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x000349a0 BGE
        do local a = S.R13; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x349c8 else S.pc = 0x349a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34980] = 9

EsoDoom.AotBlocks[0x3499c] = function(S)
        -- 0x0003499c ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x000349a0 BGE
        do local a = S.R13; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x349c8 else S.pc = 0x349a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3499c] = 2

EsoDoom.AotBlocks[0x349a4] = function(S)
        -- 0x000349a4 LW
        S.R15 = S.mem[(S.R3 + (-216))] or 0
        -- 0x000349a8 SLLI
        S.R14 = BitAnd((S.R13 * 64), 0xFFFFFFFF)
        -- 0x000349ac ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000349b0 LW
        S.R14 = S.mem[(S.R15 + (48))] or 0
        -- 0x000349b4 LW
        S.R12 = S.mem[(S.R15 + (52))] or 0
        -- 0x000349b8 BNE
        if S.R14 ~= S.R0 then S.pc = 0x3495c else S.pc = 0x349bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x349a4] = 6

EsoDoom.AotBlocks[0x349bc] = function(S)
        -- 0x000349bc BNE
        if S.R12 ~= S.R0 then S.pc = 0x34980 else S.pc = 0x349c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x349bc] = 1

EsoDoom.AotBlocks[0x349c0] = function(S)
        -- 0x000349c0 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x000349c4 BLT
        do local a = S.R13; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x349a4 else S.pc = 0x349c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x349c0] = 2

EsoDoom.AotBlocks[0x349c8] = function(S)
        -- 0x000349c8 BGE
        do local a = S.R0; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x34b28 else S.pc = 0x349cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x349c8] = 1

EsoDoom.AotBlocks[0x349cc] = function(S)
        -- 0x000349cc SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x000349d0 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x000349d4 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x000349d8 SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x000349dc SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x000349e0 SW
        S.mem[(S.R2 + (24))] = S.R24
        -- 0x000349e4 SW
        S.mem[(S.R2 + (20))] = S.R25
        -- 0x000349e8 SW
        S.mem[(S.R2 + (16))] = S.R26
        -- 0x000349ec ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000349f0 LUI
        S.R20 = 0x200000
        -- 0x000349f4 LUI
        S.R19 = 0xffe00000
        -- 0x000349f8 ADDI
        S.R10 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x000349fc JAL
        S.R1 = 0x34a00
        S.pc = 0x1c2e4
        return
end
EsoDoom.AotBlockInsnCounts[0x349cc] = 13

EsoDoom.AotBlocks[0x349f8] = function(S)
        -- 0x000349f8 ADDI
        S.R10 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x000349fc JAL
        S.R1 = 0x34a00
        S.pc = 0x1c2e4
        return
end
EsoDoom.AotBlockInsnCounts[0x349f8] = 2

EsoDoom.AotBlocks[0x34a00] = function(S)
        -- 0x00034a00 LW
        S.R15 = S.mem[(S.R9 + (80))] or 0
        -- 0x00034a04 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00034a08 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x34a50 else S.pc = 0x34a0c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34a00] = 3

EsoDoom.AotBlocks[0x34a0c] = function(S)
        -- 0x00034a0c LW
        S.R15 = S.mem[(S.R9 + (84))] or 0
        -- 0x00034a10 SLLI
        S.R14 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x00034a14 ADDI
        S.R10 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x00034a18 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00034a1c LW
        S.R26 = S.mem[(S.R15 + (0))] or 0
        -- 0x00034a20 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00034a24 LW
        S.R15 = S.mem[(S.R26 + (0))] or 0
        -- 0x00034a28 LW
        S.R12 = S.mem[(S.R15 + (4))] or 0
        -- 0x00034a2c LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00034a30 JAL
        S.R1 = 0x34a34
        S.pc = 0x1c300
        return
end
EsoDoom.AotBlockInsnCounts[0x34a0c] = 10

EsoDoom.AotBlocks[0x34a34] = function(S)
        -- 0x00034a34 LW
        S.R15 = S.mem[(S.R26 + (4))] or 0
        -- 0x00034a38 ADDI
        S.R10 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x00034a3c LW
        S.R12 = S.mem[(S.R15 + (4))] or 0
        -- 0x00034a40 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00034a44 JAL
        S.R1 = 0x34a48
        S.pc = 0x1c300
        return
end
EsoDoom.AotBlockInsnCounts[0x34a34] = 5

EsoDoom.AotBlocks[0x34a48] = function(S)
        -- 0x00034a48 LW
        S.R15 = S.mem[(S.R9 + (80))] or 0
        -- 0x00034a4c BLT
        do local a = S.R8; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x34a0c else S.pc = 0x34a50 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34a48] = 2

EsoDoom.AotBlocks[0x34a4c] = function(S)
        -- 0x00034a4c BLT
        do local a = S.R8; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x34a0c else S.pc = 0x34a50 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34a4c] = 1

EsoDoom.AotBlocks[0x34a50] = function(S)
        -- 0x00034a50 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00034a54 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00034a58 ADD
        S.R12 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00034a5c SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x00034a60 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00034a64 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 1), 0xFFFFFFFF)
        -- 0x00034a68 SW
        S.mem[(S.R9 + (56))] = S.R14
        -- 0x00034a6c LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x00034a70 LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x00034a74 ADD
        S.R10 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00034a78 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x00034a7c ADD
        S.R11 = BitAnd((S.R11 + S.R10), 0xFFFFFFFF)
        -- 0x00034a80 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 1), 0xFFFFFFFF)
        -- 0x00034a84 SW
        S.mem[(S.R9 + (60))] = S.R11
        -- 0x00034a88 LW
        S.R11 = S.mem[(S.R3 + (-252))] or 0
        -- 0x00034a8c LW
        S.R10 = S.mem[(S.R3 + (-236))] or 0
        -- 0x00034a90 SUB
        S.R14 = BitAnd((S.R14 - S.R11), 0xFFFFFFFF)
        -- 0x00034a94 ADD
        S.R14 = BitAnd((S.R14 + S.R20), 0xFFFFFFFF)
        -- 0x00034a98 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 23), 0xFFFFFFFF)
        -- 0x00034a9c BLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x34aa4 else S.pc = 0x34aa0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34a50] = 20

EsoDoom.AotBlocks[0x34aa0] = function(S)
        -- 0x00034aa0 ADDI
        S.R14 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x00034aa4 SUB
        S.R12 = BitAnd((S.R12 - S.R11), 0xFFFFFFFF)
        -- 0x00034aa8 ADD
        S.R12 = BitAnd((S.R12 + S.R19), 0xFFFFFFFF)
        -- 0x00034aac SW
        S.mem[(S.R9 + (28))] = S.R14
        -- 0x00034ab0 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 23), 0xFFFFFFFF)
        -- 0x00034ab4 BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x34abc else S.pc = 0x34ab8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34aa0] = 6

EsoDoom.AotBlocks[0x34aa4] = function(S)
        -- 0x00034aa4 SUB
        S.R12 = BitAnd((S.R12 - S.R11), 0xFFFFFFFF)
        -- 0x00034aa8 ADD
        S.R12 = BitAnd((S.R12 + S.R19), 0xFFFFFFFF)
        -- 0x00034aac SW
        S.mem[(S.R9 + (28))] = S.R14
        -- 0x00034ab0 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 23), 0xFFFFFFFF)
        -- 0x00034ab4 BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x34abc else S.pc = 0x34ab8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34aa4] = 5

EsoDoom.AotBlocks[0x34ab8] = function(S)
        -- 0x00034ab8 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00034abc SW
        S.mem[(S.R9 + (32))] = S.R14
        -- 0x00034ac0 LW
        S.R14 = S.mem[(S.R3 + (-248))] or 0
        -- 0x00034ac4 LW
        S.R12 = S.mem[(S.R3 + (-232))] or 0
        -- 0x00034ac8 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00034acc ADD
        S.R15 = BitAnd((S.R15 + S.R20), 0xFFFFFFFF)
        -- 0x00034ad0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 23), 0xFFFFFFFF)
        -- 0x00034ad4 BLT
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x34adc else S.pc = 0x34ad8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34ab8] = 8

EsoDoom.AotBlocks[0x34abc] = function(S)
        -- 0x00034abc SW
        S.mem[(S.R9 + (32))] = S.R14
        -- 0x00034ac0 LW
        S.R14 = S.mem[(S.R3 + (-248))] or 0
        -- 0x00034ac4 LW
        S.R12 = S.mem[(S.R3 + (-232))] or 0
        -- 0x00034ac8 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00034acc ADD
        S.R15 = BitAnd((S.R15 + S.R20), 0xFFFFFFFF)
        -- 0x00034ad0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 23), 0xFFFFFFFF)
        -- 0x00034ad4 BLT
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x34adc else S.pc = 0x34ad8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34abc] = 7

EsoDoom.AotBlocks[0x34ad8] = function(S)
        -- 0x00034ad8 ADDI
        S.R15 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00034adc SUB
        S.R14 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x00034ae0 ADD
        S.R14 = BitAnd((S.R14 + S.R19), 0xFFFFFFFF)
        -- 0x00034ae4 SW
        S.mem[(S.R9 + (40))] = S.R15
        -- 0x00034ae8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 23), 0xFFFFFFFF)
        -- 0x00034aec BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x34af4 else S.pc = 0x34af0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34ad8] = 6

EsoDoom.AotBlocks[0x34adc] = function(S)
        -- 0x00034adc SUB
        S.R14 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x00034ae0 ADD
        S.R14 = BitAnd((S.R14 + S.R19), 0xFFFFFFFF)
        -- 0x00034ae4 SW
        S.mem[(S.R9 + (40))] = S.R15
        -- 0x00034ae8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 23), 0xFFFFFFFF)
        -- 0x00034aec BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x34af4 else S.pc = 0x34af0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34adc] = 5

EsoDoom.AotBlocks[0x34af0] = function(S)
        -- 0x00034af0 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00034af4 SW
        S.mem[(S.R9 + (36))] = S.R15
        -- 0x00034af8 LW
        S.R15 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00034afc ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x00034b00 ADDI
        S.R9 = BitAnd((S.R9 + (88)), 0xFFFFFFFF)
        -- 0x00034b04 BLT
        do local a = S.R18; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x349f8 else S.pc = 0x34b08 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34af0] = 6

EsoDoom.AotBlocks[0x34af4] = function(S)
        -- 0x00034af4 SW
        S.mem[(S.R9 + (36))] = S.R15
        -- 0x00034af8 LW
        S.R15 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00034afc ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x00034b00 ADDI
        S.R9 = BitAnd((S.R9 + (88)), 0xFFFFFFFF)
        -- 0x00034b04 BLT
        do local a = S.R18; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x349f8 else S.pc = 0x34b08 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34af4] = 5

EsoDoom.AotBlocks[0x34b08] = function(S)
        -- 0x00034b08 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00034b0c LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00034b10 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00034b14 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00034b18 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00034b1c LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x00034b20 LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x00034b24 LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x00034b28 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00034b2c LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00034b30 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00034b34 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00034b38 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00034b3c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34b08] = 14

EsoDoom.AotBlocks[0x34b28] = function(S)
        -- 0x00034b28 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00034b2c LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00034b30 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00034b34 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00034b38 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00034b3c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34b28] = 6

EsoDoom.AotBlocks[0x34b40] = function(S)
        -- 0x00034b40 BGE
        do local a = S.R0; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x34b28 else S.pc = 0x34b44 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34b40] = 1

EsoDoom.AotBlocks[0x34b44] = function(S)
        -- 0x00034b44 LW
        S.R9 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00034b48 JAL
        S.pc = 0x34954
        return
end
EsoDoom.AotBlockInsnCounts[0x34b44] = 2

EsoDoom.AotBlocks[0x34b4c] = function(S)
        -- 0x00034b4c LW
        S.R14 = S.mem[(S.R3 + (-776))] or 0
        -- 0x00034b50 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x00034b54 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x00034b58 SLLI
        S.R15 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x00034b5c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00034b60 LUI
        S.R18 = 0x498000
        -- 0x00034b64 ADDI
        S.R18 = BitAnd((S.R18 + (-172)), 0xFFFFFFFF)
        -- 0x00034b68 SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00034b6c LUI
        S.R14 = 0x498000
        -- 0x00034b70 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x00034b74 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x00034b78 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x00034b7c SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x00034b80 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x00034b84 ADDI
        S.R14 = BitAnd((S.R14 + (-388)), 0xFFFFFFFF)
        -- 0x00034b88 ADD
        S.R15 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x00034b8c ADDI
        S.R6 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00034b90 ADDI
        S.R17 = BitAnd((S.R0 + (180)), 0xFFFFFFFF)
        -- 0x00034b94 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00034b98 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00034b9c ADDI
        S.R10 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00034ba0 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00034ba4 SW
        S.mem[(S.R15 + (24))] = S.R6
        -- 0x00034ba8 SW
        S.mem[(S.R14 + (28))] = S.R0
        -- 0x00034bac SW
        S.mem[(S.R14 + (32))] = S.R17
        -- 0x00034bb0 SW
        S.mem[(S.R3 + (-796))] = S.R0
        -- 0x00034bb4 SW
        S.mem[(S.R3 + (-792))] = S.R0
        -- 0x00034bb8 SW
        S.mem[(S.R3 + (-788))] = S.R0
        -- 0x00034bbc SW
        S.mem[(S.R18 + (216))] = S.R0
        -- 0x00034bc0 SW
        S.mem[(S.R18 + (220))] = S.R0
        -- 0x00034bc4 SW
        S.mem[(S.R18 + (212))] = S.R0
        -- 0x00034bc8 SW
        S.mem[(S.R18 + (504))] = S.R0
        -- 0x00034bcc SW
        S.mem[(S.R18 + (508))] = S.R0
        -- 0x00034bd0 SW
        S.mem[(S.R18 + (500))] = S.R0
        -- 0x00034bd4 SW
        S.mem[(S.R18 + (792))] = S.R0
        -- 0x00034bd8 SW
        S.mem[(S.R18 + (796))] = S.R0
        -- 0x00034bdc SW
        S.mem[(S.R18 + (788))] = S.R0
        -- 0x00034be0 SW
        S.mem[(S.R18 + (1080))] = S.R0
        -- 0x00034be4 SW
        S.mem[(S.R18 + (1084))] = S.R0
        -- 0x00034be8 SW
        S.mem[(S.R18 + (1076))] = S.R0
        -- 0x00034bec JAL
        S.R1 = 0x34bf0
        S.pc = 0x4b1bc
        return
end
EsoDoom.AotBlockInsnCounts[0x34b4c] = 41

EsoDoom.AotBlocks[0x34bf0] = function(S)
        -- 0x00034bf0 JAL
        S.R1 = 0x34bf4
        S.pc = 0x39000
        return
end
EsoDoom.AotBlockInsnCounts[0x34bf0] = 1

EsoDoom.AotBlocks[0x34bf4] = function(S)
        -- 0x00034bf4 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00034bf8 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00034bfc BEQ
        if S.R14 == S.R15 then S.pc = 0x34f04 else S.pc = 0x34c00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34bf4] = 3

EsoDoom.AotBlocks[0x34c00] = function(S)
        -- 0x00034c00 ADDI
        S.R9 = BitAnd((S.R9 + (48)), 0xFFFFFFFF)
        -- 0x00034c04 ADDI
        S.R8 = BitAnd((S.R8 + (48)), 0xFFFFFFFF)
        -- 0x00034c08 ADDI
        S.R14 = BitAnd((S.R0 + (69)), 0xFFFFFFFF)
        -- 0x00034c0c ADDI
        S.R15 = BitAnd((S.R0 + (77)), 0xFFFFFFFF)
        -- 0x00034c10 SB
        do local a = S.R2 + (21)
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
        -- 0x00034c14 SB
        do local a = S.R2 + (23)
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
        -- 0x00034c18 SB
        do local a = S.R2 + (24)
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
        -- 0x00034c1c SB
        do local a = S.R2 + (20)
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
        -- 0x00034c20 SB
        do local a = S.R2 + (22)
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
        -- 0x00034c24 ADDI
        S.R9 = BitAnd((S.R2 + (20)), 0xFFFFFFFF)
        -- 0x00034c28 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00034c2c JAL
        S.R1 = 0x34c30
        S.pc = 0x4a5a4
        return
end
EsoDoom.AotBlockInsnCounts[0x34c00] = 12

EsoDoom.AotBlocks[0x34c28] = function(S)
        -- 0x00034c28 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00034c2c JAL
        S.R1 = 0x34c30
        S.pc = 0x4a5a4
        return
end
EsoDoom.AotBlockInsnCounts[0x34c28] = 2

EsoDoom.AotBlocks[0x34c30] = function(S)
        -- 0x00034c30 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00034c34 ADDI
        S.R10 = BitAnd((S.R10 + (10)), 0xFFFFFFFF)
        -- 0x00034c38 SW
        S.mem[(S.R3 + (-112))] = S.R0
        -- 0x00034c3c ADDI
        S.R9 = BitAnd((S.R8 + (4)), 0xFFFFFFFF)
        -- 0x00034c40 JAL
        S.R1 = 0x34c44
        S.pc = 0x347b0
        return
end
EsoDoom.AotBlockInsnCounts[0x34c30] = 5

EsoDoom.AotBlocks[0x34c44] = function(S)
        -- 0x00034c44 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00034c48 JAL
        S.R1 = 0x34c4c
        S.pc = 0x4a600
        return
end
EsoDoom.AotBlockInsnCounts[0x34c44] = 2

EsoDoom.AotBlocks[0x34c4c] = function(S)
        -- 0x00034c4c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R10, 2), 0xFFFFFFFF)
        -- 0x00034c50 SLLI
        S.R10 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00034c54 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00034c58 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00034c5c SW
        S.mem[(S.R3 + (-172))] = S.R15
        -- 0x00034c60 JAL
        S.R1 = 0x34c64
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x34c4c] = 6

EsoDoom.AotBlocks[0x34c64] = function(S)
        -- 0x00034c64 SW
        S.mem[(S.R3 + (-176))] = S.R10
        -- 0x00034c68 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00034c6c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00034c70 JAL
        S.R1 = 0x34c74
        S.pc = 0x4a6ec
        return
end
EsoDoom.AotBlockInsnCounts[0x34c64] = 4

EsoDoom.AotBlocks[0x34c74] = function(S)
        -- 0x00034c74 LW
        S.R11 = S.mem[(S.R3 + (-172))] or 0
        -- 0x00034c78 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x34cc4 else S.pc = 0x34c7c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34c74] = 2

EsoDoom.AotBlocks[0x34c7c] = function(S)
        -- 0x00034c7c LW
        S.R14 = S.mem[(S.R3 + (-176))] or 0
        -- 0x00034c80 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00034c84 LBU
        do local a = S.R10 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034c88 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034c8c ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00034c90 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00034c94 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00034c98 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00034c9c SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x00034ca0 LBU
        do local a = S.R10 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034ca4 LBU
        do local a = S.R10 + (2); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034ca8 ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x00034cac SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00034cb0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00034cb4 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00034cb8 SW
        S.mem[(S.R14 + (-4))] = S.R15
        -- 0x00034cbc ADDI
        S.R10 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x00034cc0 BNE
        if S.R13 ~= S.R11 then S.pc = 0x34c84 else S.pc = 0x34cc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34c7c] = 18

EsoDoom.AotBlocks[0x34c84] = function(S)
        -- 0x00034c84 LBU
        do local a = S.R10 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034c88 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034c8c ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00034c90 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00034c94 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00034c98 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00034c9c SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x00034ca0 LBU
        do local a = S.R10 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034ca4 LBU
        do local a = S.R10 + (2); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034ca8 ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x00034cac SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00034cb0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00034cb4 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00034cb8 SW
        S.mem[(S.R14 + (-4))] = S.R15
        -- 0x00034cbc ADDI
        S.R10 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x00034cc0 BNE
        if S.R13 ~= S.R11 then S.pc = 0x34c84 else S.pc = 0x34cc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34c84] = 16

EsoDoom.AotBlocks[0x34cc4] = function(S)
        -- 0x00034cc4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00034cc8 JAL
        S.R1 = 0x34ccc
        S.pc = 0x4a9ec
        return
end
EsoDoom.AotBlockInsnCounts[0x34cc4] = 2

EsoDoom.AotBlocks[0x34ccc] = function(S)
        -- 0x00034ccc ADDI
        S.R10 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00034cd0 JAL
        S.R1 = 0x34cd4
        S.pc = 0x33f64
        return
end
EsoDoom.AotBlockInsnCounts[0x34ccc] = 2

EsoDoom.AotBlocks[0x34cd4] = function(S)
        -- 0x00034cd4 ADDI
        S.R10 = BitAnd((S.R8 + (3)), 0xFFFFFFFF)
        -- 0x00034cd8 JAL
        S.R1 = 0x34cdc
        S.pc = 0x3465c
        return
end
EsoDoom.AotBlockInsnCounts[0x34cd4] = 2

EsoDoom.AotBlocks[0x34cdc] = function(S)
        -- 0x00034cdc ADDI
        S.R10 = BitAnd((S.R8 + (2)), 0xFFFFFFFF)
        -- 0x00034ce0 JAL
        S.R1 = 0x34ce4
        S.pc = 0x343c4
        return
end
EsoDoom.AotBlockInsnCounts[0x34cdc] = 2

EsoDoom.AotBlocks[0x34ce4] = function(S)
        -- 0x00034ce4 ADDI
        S.R10 = BitAnd((S.R8 + (6)), 0xFFFFFFFF)
        -- 0x00034ce8 JAL
        S.R1 = 0x34cec
        S.pc = 0x33e9c
        return
end
EsoDoom.AotBlockInsnCounts[0x34ce4] = 2

EsoDoom.AotBlocks[0x34cec] = function(S)
        -- 0x00034cec ADDI
        S.R10 = BitAnd((S.R8 + (7)), 0xFFFFFFFF)
        -- 0x00034cf0 JAL
        S.R1 = 0x34cf4
        S.pc = 0x340a4
        return
end
EsoDoom.AotBlockInsnCounts[0x34cec] = 2

EsoDoom.AotBlocks[0x34cf4] = function(S)
        -- 0x00034cf4 ADDI
        S.R10 = BitAnd((S.R8 + (5)), 0xFFFFFFFF)
        -- 0x00034cf8 JAL
        S.R1 = 0x34cfc
        S.pc = 0x33c0c
        return
end
EsoDoom.AotBlockInsnCounts[0x34cf4] = 2

EsoDoom.AotBlocks[0x34cfc] = function(S)
        -- 0x00034cfc JAL
        S.R1 = 0x34d00
        S.pc = 0x34848
        return
end
EsoDoom.AotBlockInsnCounts[0x34cfc] = 1

EsoDoom.AotBlocks[0x34d00] = function(S)
        -- 0x00034d00 LW
        S.R9 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00034d04 ADDI
        S.R10 = BitAnd((S.R8 + (9)), 0xFFFFFFFF)
        -- 0x00034d08 MUL
        do local a = S.R9; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R9 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00034d0c ADDI
        S.R9 = BitAnd((S.R9 + (7)), 0xFFFFFFFF)
        -- 0x00034d10 SRAI
        S.R9 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 3), 0xFFFFFFFF)
        -- 0x00034d14 JAL
        S.R1 = 0x34d18
        S.pc = 0x4a600
        return
end
EsoDoom.AotBlockInsnCounts[0x34d00] = 6

EsoDoom.AotBlocks[0x34d18] = function(S)
        -- 0x00034d18 BLT
        do local a = S.R10; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x34da8 else S.pc = 0x34d1c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34d18] = 1

EsoDoom.AotBlocks[0x34d1c] = function(S)
        -- 0x00034d1c ADDI
        S.R10 = BitAnd((S.R8 + (9)), 0xFFFFFFFF)
        -- 0x00034d20 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00034d24 JAL
        S.R1 = 0x34d28
        S.pc = 0x4a6ec
        return
end
EsoDoom.AotBlockInsnCounts[0x34d1c] = 3

EsoDoom.AotBlocks[0x34d28] = function(S)
        -- 0x00034d28 SW
        S.mem[(S.R3 + (-260))] = S.R10
        -- 0x00034d2c LUI
        S.R15 = 0x49a000
        -- 0x00034d30 ADDI
        S.R15 = BitAnd((S.R15 + (-204)), 0xFFFFFFFF)
        -- 0x00034d34 ADDI
        S.R10 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00034d38 SW
        S.mem[(S.R3 + (-264))] = S.R15
        -- 0x00034d3c SW
        S.mem[(S.R3 + (-904))] = S.R0
        -- 0x00034d40 JAL
        S.R1 = 0x34d44
        S.pc = 0x34280
        return
end
EsoDoom.AotBlockInsnCounts[0x34d28] = 7

EsoDoom.AotBlocks[0x34d2c] = function(S)
        -- 0x00034d2c LUI
        S.R15 = 0x49a000
        -- 0x00034d30 ADDI
        S.R15 = BitAnd((S.R15 + (-204)), 0xFFFFFFFF)
        -- 0x00034d34 ADDI
        S.R10 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00034d38 SW
        S.mem[(S.R3 + (-264))] = S.R15
        -- 0x00034d3c SW
        S.mem[(S.R3 + (-904))] = S.R0
        -- 0x00034d40 JAL
        S.R1 = 0x34d44
        S.pc = 0x34280
        return
end
EsoDoom.AotBlockInsnCounts[0x34d2c] = 6

EsoDoom.AotBlocks[0x34d44] = function(S)
        -- 0x00034d44 LW
        S.R15 = S.mem[(S.R3 + (-768))] or 0
        -- 0x00034d48 BEQ
        if S.R15 == S.R0 then S.pc = 0x34d74 else S.pc = 0x34d4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x34d44] = 2

EsoDoom.AotBlocks[0x34d4c] = function(S)
        -- 0x00034d4c LUI
        S.R8 = 0x498000
        -- 0x00034d50 ADDI
        S.R8 = BitAnd((S.R8 + (980)), 0xFFFFFFFF)
        -- 0x00034d54 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x00034d58 BNE
        if S.R15 ~= S.R0 then S.pc = 0x34f64 else S.pc = 0x34d5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x34d4c] = 4

EsoDoom.AotBlocks[0x34d5c] = function(S)
        -- 0x00034d5c LW
        S.R15 = S.mem[(S.R8 + (4))] or 0
        -- 0x00034d60 BNE
        if S.R15 ~= S.R0 then S.pc = 0x34f78 else S.pc = 0x34d64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34d5c] = 2

EsoDoom.AotBlocks[0x34d64] = function(S)
        -- 0x00034d64 LW
        S.R15 = S.mem[(S.R8 + (8))] or 0
        -- 0x00034d68 BNE
        if S.R15 ~= S.R0 then S.pc = 0x34f8c else S.pc = 0x34d6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x34d64] = 2

EsoDoom.AotBlocks[0x34d6c] = function(S)
        -- 0x00034d6c LW
        S.R15 = S.mem[(S.R8 + (12))] or 0
        -- 0x00034d70 BNE
        if S.R15 ~= S.R0 then S.pc = 0x34fa0 else S.pc = 0x34d74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34d6c] = 2

EsoDoom.AotBlocks[0x34d74] = function(S)
        -- 0x00034d74 SW
        S.mem[(S.R3 + (-296))] = S.R0
        -- 0x00034d78 SW
        S.mem[(S.R3 + (-300))] = S.R0
        -- 0x00034d7c JAL
        S.R1 = 0x34d80
        S.pc = 0x368fc
        return
end
EsoDoom.AotBlockInsnCounts[0x34d74] = 3

EsoDoom.AotBlocks[0x34d80] = function(S)
        -- 0x00034d80 LW
        S.R15 = S.mem[(S.R3 + (-1732))] or 0
        -- 0x00034d84 BNE
        if S.R15 ~= S.R0 then S.pc = 0x34f28 else S.pc = 0x34d88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34d80] = 2

EsoDoom.AotBlocks[0x34d88] = function(S)
        -- 0x00034d88 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00034d8c LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00034d90 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00034d94 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00034d98 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00034d9c LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00034da0 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00034da4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34d88] = 8

EsoDoom.AotBlocks[0x34da8] = function(S)
        -- 0x00034da8 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00034dac ADDI
        S.R12 = BitAnd((S.R3 + (-260)), 0xFFFFFFFF)
        -- 0x00034db0 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00034db4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00034db8 JAL
        S.R1 = 0x34dbc
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x34da8] = 5

EsoDoom.AotBlocks[0x34dbc] = function(S)
        -- 0x00034dbc ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00034dc0 ADDI
        S.R10 = BitAnd((S.R8 + (9)), 0xFFFFFFFF)
        -- 0x00034dc4 SW
        S.mem[(S.R3 + (-260))] = S.R11
        -- 0x00034dc8 JAL
        S.R1 = 0x34dcc
        S.pc = 0x4a668
        return
end
EsoDoom.AotBlockInsnCounts[0x34dbc] = 4

EsoDoom.AotBlocks[0x34dcc] = function(S)
        -- 0x00034dcc LW
        S.R14 = S.mem[(S.R3 + (-228))] or 0
        -- 0x00034dd0 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00034dd4 LW
        S.R15 = S.mem[(S.R3 + (-260))] or 0
        -- 0x00034dd8 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00034ddc ADDI
        S.R14 = BitAnd((S.R14 + (24)), 0xFFFFFFFF)
        -- 0x00034de0 ADD
        S.R19 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00034de4 SUB
        S.R9 = BitAnd((S.R9 - S.R13), 0xFFFFFFFF)
        -- 0x00034de8 SB
        do local a = S.R19 + (0)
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
        -- 0x00034dec ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00034df0 BEQ
        if S.R9 == S.R13 then S.pc = 0x34d2c else S.pc = 0x34df4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34dcc] = 10

EsoDoom.AotBlocks[0x34dd0] = function(S)
        -- 0x00034dd0 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00034dd4 LW
        S.R15 = S.mem[(S.R3 + (-260))] or 0
        -- 0x00034dd8 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00034ddc ADDI
        S.R14 = BitAnd((S.R14 + (24)), 0xFFFFFFFF)
        -- 0x00034de0 ADD
        S.R19 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00034de4 SUB
        S.R9 = BitAnd((S.R9 - S.R13), 0xFFFFFFFF)
        -- 0x00034de8 SB
        do local a = S.R19 + (0)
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
        -- 0x00034dec ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00034df0 BEQ
        if S.R9 == S.R13 then S.pc = 0x34d2c else S.pc = 0x34df4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34dd0] = 9

EsoDoom.AotBlocks[0x34df4] = function(S)
        -- 0x00034df4 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R14, 8), 0xFFFFFFFF)
        -- 0x00034df8 SB
        do local a = S.R19 + (1)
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
        -- 0x00034dfc ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00034e00 BEQ
        if S.R9 == S.R13 then S.pc = 0x34d2c else S.pc = 0x34e04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34df4] = 4

EsoDoom.AotBlocks[0x34e04] = function(S)
        -- 0x00034e04 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00034e08 SB
        do local a = S.R19 + (2)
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
        -- 0x00034e0c ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00034e10 BEQ
        if S.R9 == S.R13 then S.pc = 0x34d2c else S.pc = 0x34e14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34e04] = 4

EsoDoom.AotBlocks[0x34e14] = function(S)
        -- 0x00034e14 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 24), 0xFFFFFFFF)
        -- 0x00034e18 SB
        do local a = S.R19 + (3)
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
        -- 0x00034e1c ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00034e20 BEQ
        if S.R9 == S.R14 then S.pc = 0x34d2c else S.pc = 0x34e24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34e14] = 4

EsoDoom.AotBlocks[0x34e24] = function(S)
        -- 0x00034e24 SB
        do local a = S.R19 + (4)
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
        -- 0x00034e28 ADDI
        S.R14 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00034e2c BEQ
        if S.R9 == S.R14 then S.pc = 0x34d2c else S.pc = 0x34e30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34e24] = 3

EsoDoom.AotBlocks[0x34e30] = function(S)
        -- 0x00034e30 SB
        do local a = S.R19 + (5)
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
        -- 0x00034e34 ADDI
        S.R14 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00034e38 BEQ
        if S.R9 == S.R14 then S.pc = 0x34d2c else S.pc = 0x34e3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x34e30] = 3

EsoDoom.AotBlocks[0x34e3c] = function(S)
        -- 0x00034e3c SB
        do local a = S.R19 + (6)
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
        -- 0x00034e40 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00034e44 BEQ
        if S.R9 == S.R14 then S.pc = 0x34d2c else S.pc = 0x34e48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34e3c] = 3

EsoDoom.AotBlocks[0x34e48] = function(S)
        -- 0x00034e48 SB
        do local a = S.R19 + (7)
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
        -- 0x00034e4c ADDI
        S.R14 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00034e50 BEQ
        if S.R9 == S.R14 then S.pc = 0x34d2c else S.pc = 0x34e54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34e48] = 3

EsoDoom.AotBlocks[0x34e54] = function(S)
        -- 0x00034e54 ADDI
        S.R14 = BitAnd((S.R0 + (50)), 0xFFFFFFFF)
        -- 0x00034e58 SB
        do local a = S.R19 + (8)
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
        -- 0x00034e5c ADDI
        S.R14 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00034e60 BEQ
        if S.R9 == S.R14 then S.pc = 0x34d2c else S.pc = 0x34e64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34e54] = 4

EsoDoom.AotBlocks[0x34e64] = function(S)
        -- 0x00034e64 SB
        do local a = S.R19 + (9)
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
        -- 0x00034e68 ADDI
        S.R14 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00034e6c BEQ
        if S.R9 == S.R14 then S.pc = 0x34d2c else S.pc = 0x34e70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34e64] = 3

EsoDoom.AotBlocks[0x34e70] = function(S)
        -- 0x00034e70 SB
        do local a = S.R19 + (10)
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
        -- 0x00034e74 ADDI
        S.R14 = BitAnd((S.R0 + (11)), 0xFFFFFFFF)
        -- 0x00034e78 BEQ
        if S.R9 == S.R14 then S.pc = 0x34d2c else S.pc = 0x34e7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x34e70] = 3

EsoDoom.AotBlocks[0x34e7c] = function(S)
        -- 0x00034e7c SB
        do local a = S.R19 + (11)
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
        -- 0x00034e80 ADDI
        S.R14 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x00034e84 BEQ
        if S.R9 == S.R14 then S.pc = 0x34d2c else S.pc = 0x34e88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34e7c] = 3

