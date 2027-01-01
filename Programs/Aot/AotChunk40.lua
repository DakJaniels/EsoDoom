-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x546dc] = function(S)
        -- 0x000546dc BEQ
        if S.R12 == S.R0 then S.pc = 0x5472c else S.pc = 0x546e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x546dc] = 1

EsoDoom.AotBlocks[0x546e0] = function(S)
        -- 0x000546e0 ADD
        S.R12 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x000546e4 LBU
        do local a = S.R15 + (-1); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000546e8 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x000546ec ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x000546f0 SB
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
        -- 0x000546f4 BNE
        if S.R10 ~= S.R12 then S.pc = 0x546e4 else S.pc = 0x546f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x546e0] = 6

EsoDoom.AotBlocks[0x546e4] = function(S)
        -- 0x000546e4 LBU
        do local a = S.R15 + (-1); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000546e8 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x000546ec ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x000546f0 SB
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
        -- 0x000546f4 BNE
        if S.R10 ~= S.R12 then S.pc = 0x546e4 else S.pc = 0x546f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x546e4] = 5

EsoDoom.AotBlocks[0x546f8] = function(S)
        -- 0x000546f8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x546f8] = 1

EsoDoom.AotBlocks[0x546fc] = function(S)
        -- 0x000546fc ADDI
        S.R15 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x00054700 BLTU
        if S.R15 < S.R12 then S.pc = 0x54730 else S.pc = 0x54704 end
        return
end
EsoDoom.AotBlockInsnCounts[0x546fc] = 2

EsoDoom.AotBlocks[0x54704] = function(S)
        -- 0x00054704 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00054708 ADDI
        S.R13 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0005470c BEQ
        if S.R12 == S.R0 then S.pc = 0x547ec else S.pc = 0x54710 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54704] = 3

EsoDoom.AotBlocks[0x54708] = function(S)
        -- 0x00054708 ADDI
        S.R13 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0005470c BEQ
        if S.R12 == S.R0 then S.pc = 0x547ec else S.pc = 0x54710 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54708] = 2

EsoDoom.AotBlocks[0x54710] = function(S)
        -- 0x00054710 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00054714 ADD
        S.R13 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00054718 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005471c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00054720 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00054724 SB
        do local a = S.R15 + (-1)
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
        -- 0x00054728 BNE
        if S.R15 ~= S.R13 then S.pc = 0x54718 else S.pc = 0x5472c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54710] = 7

EsoDoom.AotBlocks[0x54718] = function(S)
        -- 0x00054718 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005471c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00054720 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00054724 SB
        do local a = S.R15 + (-1)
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
        -- 0x00054728 BNE
        if S.R15 ~= S.R13 then S.pc = 0x54718 else S.pc = 0x5472c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54718] = 5

EsoDoom.AotBlocks[0x5472c] = function(S)
        -- 0x0005472c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5472c] = 1

EsoDoom.AotBlocks[0x54730] = function(S)
        -- 0x00054730 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R10, S.R11), 0xFFFFFFFF)
        -- 0x00054734 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x3)
        -- 0x00054738 ADDI
        S.R17 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005473c BNE
        if S.R15 ~= S.R0 then S.pc = 0x547e0 else S.pc = 0x54740 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54730] = 4

EsoDoom.AotBlocks[0x54740] = function(S)
        -- 0x00054740 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R12, 4), 0xFFFFFFFF)
        -- 0x00054744 SLLI
        S.R16 = BitAnd((S.R15 * 16), 0xFFFFFFFF)
        -- 0x00054748 ADD
        S.R16 = BitAnd((S.R10 + S.R16), 0xFFFFFFFF)
        -- 0x0005474c ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00054750 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00054754 LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x00054758 ADDI
        S.R11 = BitAnd((S.R11 + (16)), 0xFFFFFFFF)
        -- 0x0005475c ADDI
        S.R14 = BitAnd((S.R14 + (16)), 0xFFFFFFFF)
        -- 0x00054760 SW
        S.mem[(S.R14 + (-16))] = S.R13
        -- 0x00054764 LW
        S.R13 = S.mem[(S.R11 + (-12))] or 0
        -- 0x00054768 SW
        S.mem[(S.R14 + (-12))] = S.R13
        -- 0x0005476c LW
        S.R13 = S.mem[(S.R11 + (-8))] or 0
        -- 0x00054770 SW
        S.mem[(S.R14 + (-8))] = S.R13
        -- 0x00054774 LW
        S.R13 = S.mem[(S.R11 + (-4))] or 0
        -- 0x00054778 SW
        S.mem[(S.R14 + (-4))] = S.R13
        -- 0x0005477c BNE
        if S.R14 ~= S.R16 then S.pc = 0x54754 else S.pc = 0x54780 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54740] = 16

EsoDoom.AotBlocks[0x54754] = function(S)
        -- 0x00054754 LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x00054758 ADDI
        S.R11 = BitAnd((S.R11 + (16)), 0xFFFFFFFF)
        -- 0x0005475c ADDI
        S.R14 = BitAnd((S.R14 + (16)), 0xFFFFFFFF)
        -- 0x00054760 SW
        S.mem[(S.R14 + (-16))] = S.R13
        -- 0x00054764 LW
        S.R13 = S.mem[(S.R11 + (-12))] or 0
        -- 0x00054768 SW
        S.mem[(S.R14 + (-12))] = S.R13
        -- 0x0005476c LW
        S.R13 = S.mem[(S.R11 + (-8))] or 0
        -- 0x00054770 SW
        S.mem[(S.R14 + (-8))] = S.R13
        -- 0x00054774 LW
        S.R13 = S.mem[(S.R11 + (-4))] or 0
        -- 0x00054778 SW
        S.mem[(S.R14 + (-4))] = S.R13
        -- 0x0005477c BNE
        if S.R14 ~= S.R16 then S.pc = 0x54754 else S.pc = 0x54780 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54754] = 11

EsoDoom.AotBlocks[0x54780] = function(S)
        -- 0x00054780 SLLI
        S.R15 = BitAnd((S.R15 * 16), 0xFFFFFFFF)
        -- 0x00054784 ADD
        S.R14 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x00054788 ADDI
        S.R11 = BitAnd((S.R14 + (16)), 0xFFFFFFFF)
        -- 0x0005478c ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00054790 ANDI
        S.R16 = EsoDoom.BitAnd(S.R12, 0xc)
        -- 0x00054794 ADDI
        S.R15 = BitAnd((S.R15 + (16)), 0xFFFFFFFF)
        -- 0x00054798 ADDI
        S.R28 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005479c ANDI
        S.R13 = EsoDoom.BitAnd(S.R12, 0xf)
        -- 0x000547a0 BEQ
        if S.R16 == S.R0 then S.pc = 0x547f0 else S.pc = 0x547a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54780] = 9

EsoDoom.AotBlocks[0x547a4] = function(S)
        -- 0x000547a4 ADDI
        S.R13 = BitAnd((S.R13 + (-4)), 0xFFFFFFFF)
        -- 0x000547a8 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0xfffffffc)
        -- 0x000547ac ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x000547b0 ADDI
        S.R14 = BitAnd((S.R14 + (20)), 0xFFFFFFFF)
        -- 0x000547b4 SUB
        S.R16 = BitAnd((S.R10 - S.R17), 0xFFFFFFFF)
        -- 0x000547b8 LW
        S.R6 = S.mem[(S.R11 + (0))] or 0
        -- 0x000547bc ADD
        S.R17 = BitAnd((S.R11 + S.R16), 0xFFFFFFFF)
        -- 0x000547c0 ADDI
        S.R11 = BitAnd((S.R11 + (4)), 0xFFFFFFFF)
        -- 0x000547c4 SW
        S.mem[(S.R17 + (0))] = S.R6
        -- 0x000547c8 BNE
        if S.R11 ~= S.R14 then S.pc = 0x547b8 else S.pc = 0x547cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x547a4] = 10

EsoDoom.AotBlocks[0x547b8] = function(S)
        -- 0x000547b8 LW
        S.R6 = S.mem[(S.R11 + (0))] or 0
        -- 0x000547bc ADD
        S.R17 = BitAnd((S.R11 + S.R16), 0xFFFFFFFF)
        -- 0x000547c0 ADDI
        S.R11 = BitAnd((S.R11 + (4)), 0xFFFFFFFF)
        -- 0x000547c4 SW
        S.mem[(S.R17 + (0))] = S.R6
        -- 0x000547c8 BNE
        if S.R11 ~= S.R14 then S.pc = 0x547b8 else S.pc = 0x547cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x547b8] = 5

EsoDoom.AotBlocks[0x547cc] = function(S)
        -- 0x000547cc ADDI
        S.R14 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x000547d0 ADD
        S.R11 = BitAnd((S.R14 + S.R28), 0xFFFFFFFF)
        -- 0x000547d4 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000547d8 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x3)
        -- 0x000547dc JAL
        S.pc = 0x54708
        return
end
EsoDoom.AotBlockInsnCounts[0x547cc] = 5

EsoDoom.AotBlocks[0x547e0] = function(S)
        -- 0x000547e0 ADDI
        S.R13 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x000547e4 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000547e8 JAL
        S.pc = 0x54710
        return
end
EsoDoom.AotBlockInsnCounts[0x547e0] = 3

EsoDoom.AotBlocks[0x547ec] = function(S)
        -- 0x000547ec JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x547ec] = 1

EsoDoom.AotBlocks[0x547f0] = function(S)
        -- 0x000547f0 ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000547f4 JAL
        S.pc = 0x54708
        return
end
EsoDoom.AotBlockInsnCounts[0x547f0] = 2

EsoDoom.AotBlocks[0x547f8] = function(S)
        -- 0x000547f8 ADDI
        S.R6 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x000547fc ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00054800 BGEU
        if S.R6 >= S.R12 then S.pc = 0x5483c else S.pc = 0x54804 end
        return
end
EsoDoom.AotBlockInsnCounts[0x547f8] = 3

EsoDoom.AotBlocks[0x54804] = function(S)
        -- 0x00054804 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xf)
        -- 0x00054808 BNE
        if S.R15 ~= S.R0 then S.pc = 0x548a8 else S.pc = 0x5480c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54804] = 2

EsoDoom.AotBlocks[0x5480c] = function(S)
        -- 0x0005480c BNE
        if S.R11 ~= S.R0 then S.pc = 0x54890 else S.pc = 0x54810 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5480c] = 1

EsoDoom.AotBlocks[0x54810] = function(S)
        -- 0x00054810 ANDI
        S.R13 = EsoDoom.BitAnd(S.R12, 0xfffffff0)
        -- 0x00054814 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xf)
        -- 0x00054818 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0005481c SW
        S.mem[(S.R14 + (0))] = S.R11
        -- 0x00054820 SW
        S.mem[(S.R14 + (4))] = S.R11
        -- 0x00054824 SW
        S.mem[(S.R14 + (8))] = S.R11
        -- 0x00054828 SW
        S.mem[(S.R14 + (12))] = S.R11
        -- 0x0005482c ADDI
        S.R14 = BitAnd((S.R14 + (16)), 0xFFFFFFFF)
        -- 0x00054830 BLTU
        if S.R14 < S.R13 then S.pc = 0x5481c else S.pc = 0x54834 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54810] = 9

EsoDoom.AotBlocks[0x5481c] = function(S)
        -- 0x0005481c SW
        S.mem[(S.R14 + (0))] = S.R11
        -- 0x00054820 SW
        S.mem[(S.R14 + (4))] = S.R11
        -- 0x00054824 SW
        S.mem[(S.R14 + (8))] = S.R11
        -- 0x00054828 SW
        S.mem[(S.R14 + (12))] = S.R11
        -- 0x0005482c ADDI
        S.R14 = BitAnd((S.R14 + (16)), 0xFFFFFFFF)
        -- 0x00054830 BLTU
        if S.R14 < S.R13 then S.pc = 0x5481c else S.pc = 0x54834 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5481c] = 6

EsoDoom.AotBlocks[0x54834] = function(S)
        -- 0x00054834 BNE
        if S.R12 ~= S.R0 then S.pc = 0x5483c else S.pc = 0x54838 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54834] = 1

EsoDoom.AotBlocks[0x54838] = function(S)
        -- 0x00054838 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54838] = 1

EsoDoom.AotBlocks[0x5483c] = function(S)
        -- 0x0005483c SUB
        S.R13 = BitAnd((S.R6 - S.R12), 0xFFFFFFFF)
        -- 0x00054840 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00054844 AUIPC
        S.R5 = 0x54844
        -- 0x00054848 ADD
        S.R13 = BitAnd((S.R13 + S.R5), 0xFFFFFFFF)
        -- 0x0005484c JALR
        do local t = S.R13 + (12); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5483c] = 5

EsoDoom.AotBlocks[0x54890] = function(S)
        -- 0x00054890 ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0xff)
        -- 0x00054894 SLLI
        S.R13 = BitAnd((S.R11 * 256), 0xFFFFFFFF)
        -- 0x00054898 OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R11, S.R13), 0xFFFFFFFF)
        -- 0x0005489c SLLI
        S.R13 = BitAnd((S.R11 * 65536), 0xFFFFFFFF)
        -- 0x000548a0 OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R11, S.R13), 0xFFFFFFFF)
        -- 0x000548a4 JAL
        S.pc = 0x54810
        return
end
EsoDoom.AotBlockInsnCounts[0x54890] = 6

EsoDoom.AotBlocks[0x548a8] = function(S)
        -- 0x000548a8 SLLI
        S.R13 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000548ac AUIPC
        S.R5 = 0x548ac
        -- 0x000548b0 ADD
        S.R13 = BitAnd((S.R13 + S.R5), 0xFFFFFFFF)
        -- 0x000548b4 ADDI
        S.R5 = BitAnd((S.R1 + (0)), 0xFFFFFFFF)
        -- 0x000548b8 JALR
        do local t = S.R13 + (-96); S.R1 = 0x548bc; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x548a8] = 5

EsoDoom.AotBlocks[0x548d4] = function(S)
        -- 0x000548d4 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x000548d8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x3)
        -- 0x000548dc ADD
        S.R17 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x000548e0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5494c else S.pc = 0x548e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x548d4] = 4

EsoDoom.AotBlocks[0x548e4] = function(S)
        -- 0x000548e4 SLTIU
        S.R12 = (S.R12 < 0x4) and 1 or 0
        -- 0x000548e8 BNE
        if S.R12 ~= S.R0 then S.pc = 0x5494c else S.pc = 0x548ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x548e4] = 2

EsoDoom.AotBlocks[0x548ec] = function(S)
        -- 0x000548ec ANDI
        S.R15 = EsoDoom.BitAnd(S.R10, 0x3)
        -- 0x000548f0 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000548f4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x549c8 else S.pc = 0x548f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x548ec] = 3

EsoDoom.AotBlocks[0x548f8] = function(S)
        -- 0x000548f8 ANDI
        S.R12 = EsoDoom.BitAnd(S.R17, 0xfffffffc)
        -- 0x000548fc SUB
        S.R13 = BitAnd((S.R12 - S.R14), 0xFFFFFFFF)
        -- 0x00054900 ADDI
        S.R15 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00054904 BLT
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5496c else S.pc = 0x54908 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x548f8] = 4

EsoDoom.AotBlocks[0x54908] = function(S)
        -- 0x00054908 ADDI
        S.R13 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005490c ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00054910 BGEU
        if S.R14 >= S.R12 then S.pc = 0x54944 else S.pc = 0x54914 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54908] = 3

EsoDoom.AotBlocks[0x54914] = function(S)
        -- 0x00054914 LW
        S.R16 = S.mem[(S.R13 + (0))] or 0
        -- 0x00054918 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0005491c ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x00054920 SW
        S.mem[(S.R15 + (-4))] = S.R16
        -- 0x00054924 BLTU
        if S.R15 < S.R12 then S.pc = 0x54914 else S.pc = 0x54928 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54914] = 5

EsoDoom.AotBlocks[0x54928] = function(S)
        -- 0x00054928 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0005492c SUB
        S.R12 = BitAnd((S.R12 - S.R14), 0xFFFFFFFF)
        -- 0x00054930 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xfffffffc)
        -- 0x00054934 ADDI
        S.R11 = BitAnd((S.R11 + (4)), 0xFFFFFFFF)
        -- 0x00054938 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x0005493c ADD
        S.R11 = BitAnd((S.R11 + S.R12), 0xFFFFFFFF)
        -- 0x00054940 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00054944 BLTU
        if S.R14 < S.R17 then S.pc = 0x54954 else S.pc = 0x54948 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54928] = 8

EsoDoom.AotBlocks[0x54944] = function(S)
        -- 0x00054944 BLTU
        if S.R14 < S.R17 then S.pc = 0x54954 else S.pc = 0x54948 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54944] = 1

EsoDoom.AotBlocks[0x54948] = function(S)
        -- 0x00054948 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54948] = 1

EsoDoom.AotBlocks[0x5494c] = function(S)
        -- 0x0005494c ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00054950 BGEU
        if S.R10 >= S.R17 then S.pc = 0x54948 else S.pc = 0x54954 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5494c] = 2

EsoDoom.AotBlocks[0x54954] = function(S)
        -- 0x00054954 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054958 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005495c ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00054960 SB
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
        -- 0x00054964 BNE
        if S.R17 ~= S.R14 then S.pc = 0x54954 else S.pc = 0x54968 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54954] = 5

EsoDoom.AotBlocks[0x54968] = function(S)
        -- 0x00054968 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54968] = 1

EsoDoom.AotBlocks[0x5496c] = function(S)
        -- 0x0005496c LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x00054970 LW
        S.R5 = S.mem[(S.R11 + (4))] or 0
        -- 0x00054974 LW
        S.R31 = S.mem[(S.R11 + (8))] or 0
        -- 0x00054978 LW
        S.R30 = S.mem[(S.R11 + (12))] or 0
        -- 0x0005497c LW
        S.R29 = S.mem[(S.R11 + (16))] or 0
        -- 0x00054980 LW
        S.R28 = S.mem[(S.R11 + (20))] or 0
        -- 0x00054984 LW
        S.R6 = S.mem[(S.R11 + (24))] or 0
        -- 0x00054988 LW
        S.R16 = S.mem[(S.R11 + (28))] or 0
        -- 0x0005498c SW
        S.mem[(S.R14 + (0))] = S.R13
        -- 0x00054990 LW
        S.R13 = S.mem[(S.R11 + (32))] or 0
        -- 0x00054994 ADDI
        S.R14 = BitAnd((S.R14 + (36)), 0xFFFFFFFF)
        -- 0x00054998 SW
        S.mem[(S.R14 + (-32))] = S.R5
        -- 0x0005499c SW
        S.mem[(S.R14 + (-4))] = S.R13
        -- 0x000549a0 SW
        S.mem[(S.R14 + (-28))] = S.R31
        -- 0x000549a4 SUB
        S.R13 = BitAnd((S.R12 - S.R14), 0xFFFFFFFF)
        -- 0x000549a8 SW
        S.mem[(S.R14 + (-24))] = S.R30
        -- 0x000549ac SW
        S.mem[(S.R14 + (-20))] = S.R29
        -- 0x000549b0 SW
        S.mem[(S.R14 + (-16))] = S.R28
        -- 0x000549b4 SW
        S.mem[(S.R14 + (-12))] = S.R6
        -- 0x000549b8 SW
        S.mem[(S.R14 + (-8))] = S.R16
        -- 0x000549bc ADDI
        S.R11 = BitAnd((S.R11 + (36)), 0xFFFFFFFF)
        -- 0x000549c0 BLT
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5496c else S.pc = 0x549c4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5496c] = 22

EsoDoom.AotBlocks[0x549c4] = function(S)
        -- 0x000549c4 JAL
        S.pc = 0x54908
        return
end
EsoDoom.AotBlockInsnCounts[0x549c4] = 1

EsoDoom.AotBlocks[0x549c8] = function(S)
        -- 0x000549c8 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000549cc ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000549d0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x000549d4 SB
        do local a = S.R14 + (-1)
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
        -- 0x000549d8 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x000549dc BEQ
        if S.R15 == S.R0 then S.pc = 0x548f8 else S.pc = 0x549e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x549c8] = 6

EsoDoom.AotBlocks[0x549e0] = function(S)
        -- 0x000549e0 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000549e4 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000549e8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x000549ec SB
        do local a = S.R14 + (-1)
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
        -- 0x000549f0 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x000549f4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x549c8 else S.pc = 0x549f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x549e0] = 6

EsoDoom.AotBlocks[0x549f8] = function(S)
        -- 0x000549f8 JAL
        S.pc = 0x548f8
        return
end
EsoDoom.AotBlockInsnCounts[0x549f8] = 1

EsoDoom.AotBlocks[0x549fc] = function(S)
        -- 0x000549fc ANDI
        S.R15 = EsoDoom.BitAnd(S.R10, 0x3)
        -- 0x00054a00 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00054a04 BNE
        if S.R15 ~= S.R0 then S.pc = 0x54a5c else S.pc = 0x54a08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x549fc] = 3

EsoDoom.AotBlocks[0x54a08] = function(S)
        -- 0x00054a08 LUI
        S.R13 = 0x7f7f8000
        -- 0x00054a0c ADDI
        S.R13 = BitAnd((S.R13 + (-129)), 0xFFFFFFFF)
        -- 0x00054a10 ADDI
        S.R11 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00054a14 LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x00054a18 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00054a1c AND
        S.R15 = EsoDoom.BitAnd(S.R12, S.R13)
        -- 0x00054a20 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00054a24 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00054a28 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00054a2c BEQ
        if S.R15 == S.R11 then S.pc = 0x54a14 else S.pc = 0x54a30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54a08] = 10

EsoDoom.AotBlocks[0x54a14] = function(S)
        -- 0x00054a14 LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x00054a18 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00054a1c AND
        S.R15 = EsoDoom.BitAnd(S.R12, S.R13)
        -- 0x00054a20 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00054a24 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00054a28 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00054a2c BEQ
        if S.R15 == S.R11 then S.pc = 0x54a14 else S.pc = 0x54a30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54a14] = 7

EsoDoom.AotBlocks[0x54a30] = function(S)
        -- 0x00054a30 LBU
        do local a = S.R14 + (-4); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054a34 SUB
        S.R15 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x00054a38 BEQ
        if S.R13 == S.R0 then S.pc = 0x54a80 else S.pc = 0x54a3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54a30] = 3

EsoDoom.AotBlocks[0x54a3c] = function(S)
        -- 0x00054a3c LBU
        do local a = S.R14 + (-3); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054a40 BEQ
        if S.R13 == S.R0 then S.pc = 0x54a78 else S.pc = 0x54a44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54a3c] = 2

EsoDoom.AotBlocks[0x54a44] = function(S)
        -- 0x00054a44 LBU
        do local a = S.R14 + (-2); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054a48 SLTU
        S.R10 = (S.R0 < S.R10) and 1 or 0
        -- 0x00054a4c ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00054a50 ADDI
        S.R10 = BitAnd((S.R10 + (-2)), 0xFFFFFFFF)
        -- 0x00054a54 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54a44] = 5

EsoDoom.AotBlocks[0x54a58] = function(S)
        -- 0x00054a58 BEQ
        if S.R13 == S.R0 then S.pc = 0x54a08 else S.pc = 0x54a5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54a58] = 1

EsoDoom.AotBlocks[0x54a5c] = function(S)
        -- 0x00054a5c LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054a60 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00054a64 ANDI
        S.R13 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x00054a68 BNE
        if S.R15 ~= S.R0 then S.pc = 0x54a58 else S.pc = 0x54a6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54a5c] = 4

EsoDoom.AotBlocks[0x54a6c] = function(S)
        -- 0x00054a6c SUB
        S.R14 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x00054a70 ADDI
        S.R10 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00054a74 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54a6c] = 3

EsoDoom.AotBlocks[0x54a78] = function(S)
        -- 0x00054a78 ADDI
        S.R10 = BitAnd((S.R15 + (-3)), 0xFFFFFFFF)
        -- 0x00054a7c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54a78] = 2

EsoDoom.AotBlocks[0x54a80] = function(S)
        -- 0x00054a80 ADDI
        S.R10 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x00054a84 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54a80] = 2

EsoDoom.AotBlocks[0x54a88] = function(S)
        -- 0x00054a88 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R10, S.R11), 0xFFFFFFFF)
        -- 0x00054a8c ADDI
        S.R7 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00054a90 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x00054a94 BNE
        if S.R14 ~= S.R0 then S.pc = 0x54b94 else S.pc = 0x54a98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54a88] = 4

EsoDoom.AotBlocks[0x54a98] = function(S)
        -- 0x00054a98 LUI
        S.R15 = 0x7f7f8000
        -- 0x00054a9c ADDI
        S.R15 = BitAnd((S.R15 + (-129)), 0xFFFFFFFF)
        -- 0x00054aa0 LW
        S.R12 = S.mem[(S.R10 + (0))] or 0
        -- 0x00054aa4 LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x00054aa8 AND
        S.R5 = EsoDoom.BitAnd(S.R12, S.R15)
        -- 0x00054aac OR
        S.R6 = BitAnd(EsoDoom.BitOr(S.R12, S.R15), 0xFFFFFFFF)
        -- 0x00054ab0 ADD
        S.R5 = BitAnd((S.R5 + S.R15), 0xFFFFFFFF)
        -- 0x00054ab4 OR
        S.R5 = BitAnd(EsoDoom.BitOr(S.R5, S.R6), 0xFFFFFFFF)
        -- 0x00054ab8 BNE
        if S.R5 ~= S.R7 then S.pc = 0x54bbc else S.pc = 0x54abc end
        return
end
EsoDoom.AotBlockInsnCounts[0x54a98] = 9

EsoDoom.AotBlocks[0x54aa0] = function(S)
        -- 0x00054aa0 LW
        S.R12 = S.mem[(S.R10 + (0))] or 0
        -- 0x00054aa4 LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x00054aa8 AND
        S.R5 = EsoDoom.BitAnd(S.R12, S.R15)
        -- 0x00054aac OR
        S.R6 = BitAnd(EsoDoom.BitOr(S.R12, S.R15), 0xFFFFFFFF)
        -- 0x00054ab0 ADD
        S.R5 = BitAnd((S.R5 + S.R15), 0xFFFFFFFF)
        -- 0x00054ab4 OR
        S.R5 = BitAnd(EsoDoom.BitOr(S.R5, S.R6), 0xFFFFFFFF)
        -- 0x00054ab8 BNE
        if S.R5 ~= S.R7 then S.pc = 0x54bbc else S.pc = 0x54abc end
        return
end
EsoDoom.AotBlockInsnCounts[0x54aa0] = 7

EsoDoom.AotBlocks[0x54abc] = function(S)
        -- 0x00054abc BNE
        if S.R12 ~= S.R13 then S.pc = 0x54b48 else S.pc = 0x54ac0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54abc] = 1

EsoDoom.AotBlocks[0x54ac0] = function(S)
        -- 0x00054ac0 LW
        S.R12 = S.mem[(S.R10 + (4))] or 0
        -- 0x00054ac4 LW
        S.R13 = S.mem[(S.R11 + (4))] or 0
        -- 0x00054ac8 AND
        S.R5 = EsoDoom.BitAnd(S.R12, S.R15)
        -- 0x00054acc OR
        S.R6 = BitAnd(EsoDoom.BitOr(S.R12, S.R15), 0xFFFFFFFF)
        -- 0x00054ad0 ADD
        S.R5 = BitAnd((S.R5 + S.R15), 0xFFFFFFFF)
        -- 0x00054ad4 OR
        S.R5 = BitAnd(EsoDoom.BitOr(S.R5, S.R6), 0xFFFFFFFF)
        -- 0x00054ad8 BNE
        if S.R5 ~= S.R7 then S.pc = 0x54bb4 else S.pc = 0x54adc end
        return
end
EsoDoom.AotBlockInsnCounts[0x54ac0] = 7

EsoDoom.AotBlocks[0x54adc] = function(S)
        -- 0x00054adc BNE
        if S.R12 ~= S.R13 then S.pc = 0x54b48 else S.pc = 0x54ae0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54adc] = 1

EsoDoom.AotBlocks[0x54ae0] = function(S)
        -- 0x00054ae0 LW
        S.R12 = S.mem[(S.R10 + (8))] or 0
        -- 0x00054ae4 LW
        S.R13 = S.mem[(S.R11 + (8))] or 0
        -- 0x00054ae8 AND
        S.R5 = EsoDoom.BitAnd(S.R12, S.R15)
        -- 0x00054aec OR
        S.R6 = BitAnd(EsoDoom.BitOr(S.R12, S.R15), 0xFFFFFFFF)
        -- 0x00054af0 ADD
        S.R5 = BitAnd((S.R5 + S.R15), 0xFFFFFFFF)
        -- 0x00054af4 OR
        S.R5 = BitAnd(EsoDoom.BitOr(S.R5, S.R6), 0xFFFFFFFF)
        -- 0x00054af8 BNE
        if S.R5 ~= S.R7 then S.pc = 0x54bc8 else S.pc = 0x54afc end
        return
end
EsoDoom.AotBlockInsnCounts[0x54ae0] = 7

EsoDoom.AotBlocks[0x54afc] = function(S)
        -- 0x00054afc BNE
        if S.R12 ~= S.R13 then S.pc = 0x54b48 else S.pc = 0x54b00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54afc] = 1

EsoDoom.AotBlocks[0x54b00] = function(S)
        -- 0x00054b00 LW
        S.R12 = S.mem[(S.R10 + (12))] or 0
        -- 0x00054b04 LW
        S.R13 = S.mem[(S.R11 + (12))] or 0
        -- 0x00054b08 AND
        S.R5 = EsoDoom.BitAnd(S.R12, S.R15)
        -- 0x00054b0c OR
        S.R6 = BitAnd(EsoDoom.BitOr(S.R12, S.R15), 0xFFFFFFFF)
        -- 0x00054b10 ADD
        S.R5 = BitAnd((S.R5 + S.R15), 0xFFFFFFFF)
        -- 0x00054b14 OR
        S.R5 = BitAnd(EsoDoom.BitOr(S.R5, S.R6), 0xFFFFFFFF)
        -- 0x00054b18 BNE
        if S.R5 ~= S.R7 then S.pc = 0x54bdc else S.pc = 0x54b1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54b00] = 7

EsoDoom.AotBlocks[0x54b1c] = function(S)
        -- 0x00054b1c BNE
        if S.R12 ~= S.R13 then S.pc = 0x54b48 else S.pc = 0x54b20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54b1c] = 1

EsoDoom.AotBlocks[0x54b20] = function(S)
        -- 0x00054b20 LW
        S.R12 = S.mem[(S.R10 + (16))] or 0
        -- 0x00054b24 LW
        S.R13 = S.mem[(S.R11 + (16))] or 0
        -- 0x00054b28 AND
        S.R5 = EsoDoom.BitAnd(S.R12, S.R15)
        -- 0x00054b2c OR
        S.R6 = BitAnd(EsoDoom.BitOr(S.R12, S.R15), 0xFFFFFFFF)
        -- 0x00054b30 ADD
        S.R5 = BitAnd((S.R5 + S.R15), 0xFFFFFFFF)
        -- 0x00054b34 OR
        S.R5 = BitAnd(EsoDoom.BitOr(S.R5, S.R6), 0xFFFFFFFF)
        -- 0x00054b38 BNE
        if S.R5 ~= S.R7 then S.pc = 0x54bf0 else S.pc = 0x54b3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54b20] = 7

EsoDoom.AotBlocks[0x54b3c] = function(S)
        -- 0x00054b3c ADDI
        S.R10 = BitAnd((S.R10 + (20)), 0xFFFFFFFF)
        -- 0x00054b40 ADDI
        S.R11 = BitAnd((S.R11 + (20)), 0xFFFFFFFF)
        -- 0x00054b44 BEQ
        if S.R12 == S.R13 then S.pc = 0x54aa0 else S.pc = 0x54b48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54b3c] = 3

EsoDoom.AotBlocks[0x54b48] = function(S)
        -- 0x00054b48 SLLI
        S.R14 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x00054b4c SLLI
        S.R15 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00054b50 BNE
        if S.R14 ~= S.R15 then S.pc = 0x54b6c else S.pc = 0x54b54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54b48] = 3

EsoDoom.AotBlocks[0x54b54] = function(S)
        -- 0x00054b54 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x00054b58 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00054b5c SUB
        S.R10 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00054b60 ANDI
        S.R11 = EsoDoom.BitAnd(S.R10, 0xff)
        -- 0x00054b64 BNE
        if S.R11 ~= S.R0 then S.pc = 0x54b84 else S.pc = 0x54b68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54b54] = 5

EsoDoom.AotBlocks[0x54b68] = function(S)
        -- 0x00054b68 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54b68] = 1

EsoDoom.AotBlocks[0x54b6c] = function(S)
        -- 0x00054b6c SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00054b70 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00054b74 SUB
        S.R10 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00054b78 ANDI
        S.R11 = EsoDoom.BitAnd(S.R10, 0xff)
        -- 0x00054b7c BNE
        if S.R11 ~= S.R0 then S.pc = 0x54b84 else S.pc = 0x54b80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54b6c] = 5

EsoDoom.AotBlocks[0x54b80] = function(S)
        -- 0x00054b80 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54b80] = 1

EsoDoom.AotBlocks[0x54b84] = function(S)
        -- 0x00054b84 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xff)
        -- 0x00054b88 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x00054b8c SUB
        S.R10 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00054b90 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54b84] = 4

EsoDoom.AotBlocks[0x54b94] = function(S)
        -- 0x00054b94 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054b98 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054b9c ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00054ba0 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00054ba4 BNE
        if S.R12 ~= S.R13 then S.pc = 0x54bac else S.pc = 0x54ba8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54b94] = 5

EsoDoom.AotBlocks[0x54ba8] = function(S)
        -- 0x00054ba8 BNE
        if S.R12 ~= S.R0 then S.pc = 0x54b94 else S.pc = 0x54bac end
        return
end
EsoDoom.AotBlockInsnCounts[0x54ba8] = 1

EsoDoom.AotBlocks[0x54bac] = function(S)
        -- 0x00054bac SUB
        S.R10 = BitAnd((S.R12 - S.R13), 0xFFFFFFFF)
        -- 0x00054bb0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54bac] = 2

EsoDoom.AotBlocks[0x54bb4] = function(S)
        -- 0x00054bb4 ADDI
        S.R10 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x00054bb8 ADDI
        S.R11 = BitAnd((S.R11 + (4)), 0xFFFFFFFF)
        -- 0x00054bbc BNE
        if S.R12 ~= S.R13 then S.pc = 0x54b94 else S.pc = 0x54bc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54bb4] = 3

EsoDoom.AotBlocks[0x54bbc] = function(S)
        -- 0x00054bbc BNE
        if S.R12 ~= S.R13 then S.pc = 0x54b94 else S.pc = 0x54bc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54bbc] = 1

EsoDoom.AotBlocks[0x54bc0] = function(S)
        -- 0x00054bc0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00054bc4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54bc0] = 2

EsoDoom.AotBlocks[0x54bc8] = function(S)
        -- 0x00054bc8 ADDI
        S.R10 = BitAnd((S.R10 + (8)), 0xFFFFFFFF)
        -- 0x00054bcc ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x00054bd0 BNE
        if S.R12 ~= S.R13 then S.pc = 0x54b94 else S.pc = 0x54bd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54bc8] = 3

EsoDoom.AotBlocks[0x54bd4] = function(S)
        -- 0x00054bd4 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00054bd8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54bd4] = 2

EsoDoom.AotBlocks[0x54bdc] = function(S)
        -- 0x00054bdc ADDI
        S.R10 = BitAnd((S.R10 + (12)), 0xFFFFFFFF)
        -- 0x00054be0 ADDI
        S.R11 = BitAnd((S.R11 + (12)), 0xFFFFFFFF)
        -- 0x00054be4 BNE
        if S.R12 ~= S.R13 then S.pc = 0x54b94 else S.pc = 0x54be8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54bdc] = 3

EsoDoom.AotBlocks[0x54be8] = function(S)
        -- 0x00054be8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00054bec JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54be8] = 2

EsoDoom.AotBlocks[0x54bf0] = function(S)
        -- 0x00054bf0 ADDI
        S.R10 = BitAnd((S.R10 + (16)), 0xFFFFFFFF)
        -- 0x00054bf4 ADDI
        S.R11 = BitAnd((S.R11 + (16)), 0xFFFFFFFF)
        -- 0x00054bf8 BNE
        if S.R12 ~= S.R13 then S.pc = 0x54b94 else S.pc = 0x54bfc end
        return
end
EsoDoom.AotBlockInsnCounts[0x54bf0] = 3

EsoDoom.AotBlocks[0x54bfc] = function(S)
        -- 0x00054bfc ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00054c00 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54bfc] = 2

EsoDoom.AotBlocks[0x54c04] = function(S)
        -- 0x00054c04 AUIPC
        S.R15 = 0x491c04
        -- 0x00054c08 FLD
        S.fpu.fld(10, S.R15 + (-1796))
        -- 0x00054c0c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54c04] = 3

EsoDoom.AotBlocks[0x54c10] = function(S)
        -- 0x00054c10 AUIPC
        S.R15 = 0x491c10
        -- 0x00054c14 FLW
        S.fpu.flw(10, S.R15 + (-1696))
        -- 0x00054c18 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54c10] = 3

EsoDoom.AotBlocks[0x54c1c] = function(S)
        -- 0x00054c1c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00054c20 FSD
        S.fpu.fsd(10, S.R2 + (8))
        -- 0x00054c24 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00054c28 LUI
        S.R12 = 0x80000000
        -- 0x00054c2c ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00054c30 SW
        S.mem[(S.R10 + (0))] = S.R0
        -- 0x00054c34 AND
        S.R13 = EsoDoom.BitAnd(S.R12, S.R15)
        -- 0x00054c38 LUI
        S.R16 = 0x7ff00000
        -- 0x00054c3c LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00054c40 BGEU
        if S.R13 >= S.R16 then S.pc = 0x54ca8 else S.pc = 0x54c44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54c1c] = 10

EsoDoom.AotBlocks[0x54c44] = function(S)
        -- 0x00054c44 OR
        S.R16 = BitAnd(EsoDoom.BitOr(S.R13, S.R14), 0xFFFFFFFF)
        -- 0x00054c48 BEQ
        if S.R16 == S.R0 then S.pc = 0x54ca8 else S.pc = 0x54c4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54c44] = 2

EsoDoom.AotBlocks[0x54c4c] = function(S)
        -- 0x00054c4c SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R15, 20), 0xFFFFFFFF)
        -- 0x00054c50 ANDI
        S.R17 = EsoDoom.BitAnd(S.R17, 0x7ff)
        -- 0x00054c54 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00054c58 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00054c5c BNE
        if S.R17 ~= S.R0 then S.pc = 0x54c84 else S.pc = 0x54c60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54c4c] = 5

EsoDoom.AotBlocks[0x54c60] = function(S)
        -- 0x00054c60 AUIPC
        S.R13 = 0x491c60
        -- 0x00054c64 FLD
        S.fpu.fld(15, S.R13 + (-1880))
        -- 0x00054c68 ADDI
        S.R16 = BitAnd((S.R0 + (-54)), 0xFFFFFFFF)
        -- 0x00054c6c OP_FP
        S.fpu.op_fp(15, 7, 10, 15, 9)
        -- 0x00054c70 FSD
        S.fpu.fsd(15, S.R2 + (8))
        -- 0x00054c74 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00054c78 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00054c7c AND
        S.R13 = EsoDoom.BitAnd(S.R12, S.R15)
        -- 0x00054c80 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00054c84 LUI
        S.R12 = 0x80100000
        -- 0x00054c88 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 20), 0xFFFFFFFF)
        -- 0x00054c8c ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00054c90 ADDI
        S.R13 = BitAnd((S.R13 + (-1022)), 0xFFFFFFFF)
        -- 0x00054c94 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R12)
        -- 0x00054c98 ADD
        S.R13 = BitAnd((S.R13 + S.R16), 0xFFFFFFFF)
        -- 0x00054c9c LUI
        S.R12 = 0x3fe00000
        -- 0x00054ca0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R11, S.R12), 0xFFFFFFFF)
        -- 0x00054ca4 SW
        S.mem[(S.R10 + (0))] = S.R13
        -- 0x00054ca8 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00054cac SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00054cb0 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00054cb4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00054cb8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54c60] = 23

EsoDoom.AotBlocks[0x54c84] = function(S)
        -- 0x00054c84 LUI
        S.R12 = 0x80100000
        -- 0x00054c88 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 20), 0xFFFFFFFF)
        -- 0x00054c8c ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00054c90 ADDI
        S.R13 = BitAnd((S.R13 + (-1022)), 0xFFFFFFFF)
        -- 0x00054c94 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R12)
        -- 0x00054c98 ADD
        S.R13 = BitAnd((S.R13 + S.R16), 0xFFFFFFFF)
        -- 0x00054c9c LUI
        S.R12 = 0x3fe00000
        -- 0x00054ca0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R11, S.R12), 0xFFFFFFFF)
        -- 0x00054ca4 SW
        S.mem[(S.R10 + (0))] = S.R13
        -- 0x00054ca8 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00054cac SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00054cb0 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00054cb4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00054cb8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54c84] = 14

EsoDoom.AotBlocks[0x54ca8] = function(S)
        -- 0x00054ca8 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00054cac SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00054cb0 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00054cb4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00054cb8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54ca8] = 5

EsoDoom.AotBlocks[0x54cbc] = function(S)
        -- 0x00054cbc ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00054cc0 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00054cc4 ADDI
        S.R8 = BitAnd((S.R3 + (-1328)), 0xFFFFFFFF)
        -- 0x00054cc8 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00054ccc ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00054cd0 LW
        S.R10 = S.mem[(S.R8 + (0))] or 0
        -- 0x00054cd4 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00054cd8 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00054cdc SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x00054ce0 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00054ce4 ADDI
        S.R18 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00054ce8 ADDI
        S.R19 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00054cec JAL
        S.R1 = 0x54cf0
        S.pc = 0x546b4
        return
end
EsoDoom.AotBlockInsnCounts[0x54cbc] = 13

EsoDoom.AotBlocks[0x54cf0] = function(S)
        -- 0x00054cf0 LW
        S.R15 = S.mem[(S.R3 + (808))] or 0
        -- 0x00054cf4 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00054cf8 BEQ
        if S.R15 == S.R0 then S.pc = 0x54d80 else S.pc = 0x54cfc end
        return
end
EsoDoom.AotBlockInsnCounts[0x54cf0] = 3

EsoDoom.AotBlocks[0x54cfc] = function(S)
        -- 0x00054cfc LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x00054d00 ADDI
        S.R13 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x00054d04 LW
        S.R10 = S.mem[(S.R8 + (0))] or 0
        -- 0x00054d08 BLT
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x54d90 else S.pc = 0x54d0c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x54cfc] = 4

EsoDoom.AotBlocks[0x54d0c] = function(S)
        -- 0x00054d0c SLLI
        S.R13 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00054d10 BNE
        if S.R9 ~= S.R0 then S.pc = 0x54d48 else S.pc = 0x54d14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54d0c] = 2

EsoDoom.AotBlocks[0x54d14] = function(S)
        -- 0x00054d14 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00054d18 SW
        S.mem[(S.R15 + (4))] = S.R14
        -- 0x00054d1c ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00054d20 SW
        S.mem[(S.R15 + (8))] = S.R11
        -- 0x00054d24 JAL
        S.R1 = 0x54d28
        S.pc = 0x546b8
        return
end
EsoDoom.AotBlockInsnCounts[0x54d14] = 5

EsoDoom.AotBlocks[0x54d28] = function(S)
        -- 0x00054d28 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00054d2c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00054d30 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00054d34 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00054d38 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00054d3c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00054d40 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00054d44 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54d28] = 8

EsoDoom.AotBlocks[0x54d2c] = function(S)
        -- 0x00054d2c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00054d30 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00054d34 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00054d38 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00054d3c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00054d40 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00054d44 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54d2c] = 7

EsoDoom.AotBlocks[0x54d48] = function(S)
        -- 0x00054d48 ADD
        S.R17 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00054d4c SW
        S.mem[(S.R17 + (136))] = S.R18
        -- 0x00054d50 LW
        S.R16 = S.mem[(S.R15 + (392))] or 0
        -- 0x00054d54 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00054d58 SLL
        S.R12 = BitAnd((S.R12 * 2^(S.R14 % 0x20)), 0xFFFFFFFF)
        -- 0x00054d5c OR
        S.R16 = BitAnd(EsoDoom.BitOr(S.R16, S.R12), 0xFFFFFFFF)
        -- 0x00054d60 SW
        S.mem[(S.R15 + (392))] = S.R16
        -- 0x00054d64 SW
        S.mem[(S.R17 + (264))] = S.R19
        -- 0x00054d68 ADDI
        S.R16 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00054d6c BNE
        if S.R9 ~= S.R16 then S.pc = 0x54d14 else S.pc = 0x54d70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54d48] = 10

EsoDoom.AotBlocks[0x54d70] = function(S)
        -- 0x00054d70 LW
        S.R16 = S.mem[(S.R15 + (396))] or 0
        -- 0x00054d74 OR
        S.R12 = BitAnd(EsoDoom.BitOr(S.R16, S.R12), 0xFFFFFFFF)
        -- 0x00054d78 SW
        S.mem[(S.R15 + (396))] = S.R12
        -- 0x00054d7c JAL
        S.pc = 0x54d14
        return
end
EsoDoom.AotBlockInsnCounts[0x54d70] = 4

EsoDoom.AotBlocks[0x54d80] = function(S)
        -- 0x00054d80 AUIPC
        S.R15 = 0x4cbd80
        -- 0x00054d84 ADDI
        S.R15 = BitAnd((S.R15 + (596)), 0xFFFFFFFF)
        -- 0x00054d88 SW
        S.mem[(S.R3 + (808))] = S.R15
        -- 0x00054d8c JAL
        S.pc = 0x54cfc
        return
end
EsoDoom.AotBlockInsnCounts[0x54d80] = 4

EsoDoom.AotBlocks[0x54d90] = function(S)
        -- 0x00054d90 JAL
        S.R1 = 0x54d94
        S.pc = 0x546b8
        return
end
EsoDoom.AotBlockInsnCounts[0x54d90] = 1

EsoDoom.AotBlocks[0x54d94] = function(S)
        -- 0x00054d94 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00054d98 JAL
        S.pc = 0x54d2c
        return
end
EsoDoom.AotBlockInsnCounts[0x54d94] = 2

EsoDoom.AotBlocks[0x54d9c] = function(S)
        -- 0x00054d9c ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00054da0 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x00054da4 ADDI
        S.R23 = BitAnd((S.R3 + (-1328)), 0xFFFFFFFF)
        -- 0x00054da8 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00054dac ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00054db0 LW
        S.R10 = S.mem[(S.R23 + (0))] or 0
        -- 0x00054db4 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00054db8 ADDI
        S.R20 = BitAnd((S.R3 + (808)), 0xFFFFFFFF)
        -- 0x00054dbc SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00054dc0 SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x00054dc4 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00054dc8 ADDI
        S.R24 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00054dcc JAL
        S.R1 = 0x54dd0
        S.pc = 0x546b4
        return
end
EsoDoom.AotBlockInsnCounts[0x54d9c] = 13

EsoDoom.AotBlocks[0x54dd0] = function(S)
        -- 0x00054dd0 LW
        S.R18 = S.mem[(S.R20 + (0))] or 0
        -- 0x00054dd4 BEQ
        if S.R18 == S.R0 then S.pc = 0x54e6c else S.pc = 0x54dd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54dd0] = 2

EsoDoom.AotBlocks[0x54dd8] = function(S)
        -- 0x00054dd8 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00054ddc SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00054de0 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00054de4 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00054de8 SW
        S.mem[(S.R2 + (4))] = S.R25
        -- 0x00054dec ADDI
        S.R19 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00054df0 ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00054df4 LW
        S.R9 = S.mem[(S.R18 + (4))] or 0
        -- 0x00054df8 ADDI
        S.R8 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x00054dfc BLT
        do local a = S.R8; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x54e58 else S.pc = 0x54e00 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x54dd8] = 10

EsoDoom.AotBlocks[0x54e00] = function(S)
        -- 0x00054e00 SLLI
        S.R9 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x00054e04 ADD
        S.R9 = BitAnd((S.R18 + S.R9), 0xFFFFFFFF)
        -- 0x00054e08 BNE
        if S.R24 ~= S.R0 then S.pc = 0x54e90 else S.pc = 0x54e0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54e00] = 3

EsoDoom.AotBlocks[0x54e08] = function(S)
        -- 0x00054e08 BNE
        if S.R24 ~= S.R0 then S.pc = 0x54e90 else S.pc = 0x54e0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54e08] = 1

EsoDoom.AotBlocks[0x54e0c] = function(S)
        -- 0x00054e0c LW
        S.R15 = S.mem[(S.R18 + (4))] or 0
        -- 0x00054e10 LW
        S.R13 = S.mem[(S.R9 + (4))] or 0
        -- 0x00054e14 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00054e18 BEQ
        if S.R15 == S.R8 then S.pc = 0x54ee8 else S.pc = 0x54e1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54e0c] = 4

EsoDoom.AotBlocks[0x54e1c] = function(S)
        -- 0x00054e1c SW
        S.mem[(S.R9 + (4))] = S.R0
        -- 0x00054e20 BEQ
        if S.R13 == S.R0 then S.pc = 0x54e4c else S.pc = 0x54e24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54e1c] = 2

EsoDoom.AotBlocks[0x54e20] = function(S)
        -- 0x00054e20 BEQ
        if S.R13 == S.R0 then S.pc = 0x54e4c else S.pc = 0x54e24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54e20] = 1

EsoDoom.AotBlocks[0x54e24] = function(S)
        -- 0x00054e24 LW
        S.R15 = S.mem[(S.R18 + (392))] or 0
        -- 0x00054e28 SLL
        S.R14 = BitAnd((S.R21 * 2^(S.R8 % 0x20)), 0xFFFFFFFF)
        -- 0x00054e2c LW
        S.R25 = S.mem[(S.R18 + (4))] or 0
        -- 0x00054e30 AND
        S.R15 = EsoDoom.BitAnd(S.R14, S.R15)
        -- 0x00054e34 BNE
        if S.R15 ~= S.R0 then S.pc = 0x54eb8 else S.pc = 0x54e38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54e24] = 5

EsoDoom.AotBlocks[0x54e38] = function(S)
        -- 0x00054e38 JALR
        do local t = S.R13 + (0); S.R1 = 0x54e3c; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54e38] = 1

EsoDoom.AotBlocks[0x54e4c] = function(S)
        -- 0x00054e4c ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x00054e50 ADDI
        S.R9 = BitAnd((S.R9 + (-4)), 0xFFFFFFFF)
        -- 0x00054e54 BNE
        if S.R8 ~= S.R19 then S.pc = 0x54e08 else S.pc = 0x54e58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54e4c] = 3

EsoDoom.AotBlocks[0x54e58] = function(S)
        -- 0x00054e58 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00054e5c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00054e60 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00054e64 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00054e68 LW
        S.R25 = S.mem[(S.R2 + (4))] or 0
        -- 0x00054e6c LW
        S.R10 = S.mem[(S.R23 + (0))] or 0
        -- 0x00054e70 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00054e74 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00054e78 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00054e7c LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00054e80 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00054e84 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x00054e88 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00054e8c JAL
        S.pc = 0x546b8
        return
end
EsoDoom.AotBlockInsnCounts[0x54e58] = 14

EsoDoom.AotBlocks[0x54e6c] = function(S)
        -- 0x00054e6c LW
        S.R10 = S.mem[(S.R23 + (0))] or 0
        -- 0x00054e70 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00054e74 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00054e78 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00054e7c LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00054e80 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00054e84 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x00054e88 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00054e8c JAL
        S.pc = 0x546b8
        return
end
EsoDoom.AotBlockInsnCounts[0x54e6c] = 9

EsoDoom.AotBlocks[0x54e90] = function(S)
        -- 0x00054e90 LW
        S.R15 = S.mem[(S.R9 + (260))] or 0
        -- 0x00054e94 ADDI
        S.R14 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x00054e98 BEQ
        if S.R24 == S.R15 then S.pc = 0x54e0c else S.pc = 0x54e9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54e90] = 3

EsoDoom.AotBlocks[0x54e9c] = function(S)
        -- 0x00054e9c ADDI
        S.R8 = BitAnd((S.R8 + (-2)), 0xFFFFFFFF)
        -- 0x00054ea0 BEQ
        if S.R14 == S.R19 then S.pc = 0x54e58 else S.pc = 0x54ea4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54e9c] = 2

EsoDoom.AotBlocks[0x54ea4] = function(S)
        -- 0x00054ea4 LW
        S.R15 = S.mem[(S.R9 + (256))] or 0
        -- 0x00054ea8 BEQ
        if S.R15 == S.R24 then S.pc = 0x54ef0 else S.pc = 0x54eac end
        return
end
EsoDoom.AotBlockInsnCounts[0x54ea4] = 2

EsoDoom.AotBlocks[0x54eac] = function(S)
        -- 0x00054eac ADDI
        S.R9 = BitAnd((S.R9 + (-8)), 0xFFFFFFFF)
        -- 0x00054eb0 BNE
        if S.R8 ~= S.R19 then S.pc = 0x54e90 else S.pc = 0x54eb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54eac] = 2

EsoDoom.AotBlocks[0x54eb4] = function(S)
        -- 0x00054eb4 JAL
        S.pc = 0x54e58
        return
end
EsoDoom.AotBlockInsnCounts[0x54eb4] = 1

EsoDoom.AotBlocks[0x54eb8] = function(S)
        -- 0x00054eb8 LW
        S.R15 = S.mem[(S.R18 + (396))] or 0
        -- 0x00054ebc LW
        S.R11 = S.mem[(S.R9 + (132))] or 0
        -- 0x00054ec0 AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R15)
        -- 0x00054ec4 BNE
        if S.R14 ~= S.R0 then S.pc = 0x54efc else S.pc = 0x54ec8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54eb8] = 4

EsoDoom.AotBlocks[0x54ec8] = function(S)
        -- 0x00054ec8 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00054ecc JALR
        do local t = S.R13 + (0); S.R1 = 0x54ed0; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54ec8] = 2

EsoDoom.AotBlocks[0x54ee8] = function(S)
        -- 0x00054ee8 SW
        S.mem[(S.R18 + (4))] = S.R8
        -- 0x00054eec JAL
        S.pc = 0x54e20
        return
end
EsoDoom.AotBlockInsnCounts[0x54ee8] = 2

EsoDoom.AotBlocks[0x54ef0] = function(S)
        -- 0x00054ef0 ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00054ef4 ADDI
        S.R9 = BitAnd((S.R9 + (-4)), 0xFFFFFFFF)
        -- 0x00054ef8 JAL
        S.pc = 0x54e0c
        return
end
EsoDoom.AotBlockInsnCounts[0x54ef0] = 3

EsoDoom.AotBlocks[0x54efc] = function(S)
        -- 0x00054efc ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00054f00 JALR
        do local t = S.R13 + (0); S.R1 = 0x54f04; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54efc] = 2

EsoDoom.AotBlocks[0x54f08] = function(S)
        -- 0x00054f08 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x00054f0c SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x00054f10 LW
        S.R15 = S.mem[(S.R10 + (16))] or 0
        -- 0x00054f14 LW
        S.R9 = S.mem[(S.R11 + (16))] or 0
        -- 0x00054f18 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x00054f1c BLT
        do local a = S.R15; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x55138 else S.pc = 0x54f20 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x54f08] = 6

EsoDoom.AotBlocks[0x54f20] = function(S)
        -- 0x00054f20 ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x00054f24 SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x00054f28 SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x00054f2c SLLI
        S.R22 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x00054f30 ADDI
        S.R23 = BitAnd((S.R11 + (20)), 0xFFFFFFFF)
        -- 0x00054f34 SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x00054f38 SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x00054f3c ADD
        S.R18 = BitAnd((S.R23 + S.R22), 0xFFFFFFFF)
        -- 0x00054f40 ADDI
        S.R19 = BitAnd((S.R10 + (20)), 0xFFFFFFFF)
        -- 0x00054f44 SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x00054f48 ADD
        S.R22 = BitAnd((S.R19 + S.R22), 0xFFFFFFFF)
        -- 0x00054f4c LW
        S.R21 = S.mem[(S.R18 + (0))] or 0
        -- 0x00054f50 SW
        S.mem[(S.R2 + (40))] = S.R24
        -- 0x00054f54 LW
        S.R24 = S.mem[(S.R22 + (0))] or 0
        -- 0x00054f58 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x00054f5c SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x00054f60 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x00054f64 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00054f68 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00054f6c ADDI
        S.R10 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00054f70 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x00054f74 JAL
        S.R1 = 0x54f78
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x54f20] = 22

EsoDoom.AotBlocks[0x54f78] = function(S)
        -- 0x00054f78 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00054f7c BLTU
        if S.R24 < S.R21 then S.pc = 0x5505c else S.pc = 0x54f80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54f78] = 2

EsoDoom.AotBlocks[0x54f80] = function(S)
        -- 0x00054f80 SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x00054f84 SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x00054f88 SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x00054f8c ADDI
        S.R26 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00054f90 ADDI
        S.R25 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00054f94 ADDI
        S.R24 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00054f98 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00054f9c LW
        S.R27 = S.mem[(S.R26 + (0))] or 0
        -- 0x00054fa0 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00054fa4 ADDI
        S.R25 = BitAnd((S.R25 + (4)), 0xFFFFFFFF)
        -- 0x00054fa8 SLLI
        S.R10 = BitAnd((S.R27 * 65536), 0xFFFFFFFF)
        -- 0x00054fac SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00054fb0 JAL
        S.R1 = 0x54fb4
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x54f80] = 13

EsoDoom.AotBlocks[0x54f9c] = function(S)
        -- 0x00054f9c LW
        S.R27 = S.mem[(S.R26 + (0))] or 0
        -- 0x00054fa0 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00054fa4 ADDI
        S.R25 = BitAnd((S.R25 + (4)), 0xFFFFFFFF)
        -- 0x00054fa8 SLLI
        S.R10 = BitAnd((S.R27 * 65536), 0xFFFFFFFF)
        -- 0x00054fac SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00054fb0 JAL
        S.R1 = 0x54fb4
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x54f9c] = 6

EsoDoom.AotBlocks[0x54fb4] = function(S)
        -- 0x00054fb4 ADD
        S.R24 = BitAnd((S.R10 + S.R24), 0xFFFFFFFF)
        -- 0x00054fb8 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00054fbc SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R27, 16), 0xFFFFFFFF)
        -- 0x00054fc0 JAL
        S.R1 = 0x54fc4
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x54fb4] = 4

EsoDoom.AotBlocks[0x54fc4] = function(S)
        -- 0x00054fc4 LW
        S.R13 = S.mem[(S.R25 + (-4))] or 0
        -- 0x00054fc8 SLLI
        S.R15 = BitAnd((S.R24 * 65536), 0xFFFFFFFF)
        -- 0x00054fcc SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00054fd0 SLLI
        S.R14 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00054fd4 SRLI
        S.R24 = BitAnd(EsoDoom.BitRShift(S.R24, 16), 0xFFFFFFFF)
        -- 0x00054fd8 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00054fdc ADD
        S.R10 = BitAnd((S.R10 + S.R24), 0xFFFFFFFF)
        -- 0x00054fe0 SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00054fe4 ADD
        S.R14 = BitAnd((S.R14 + S.R21), 0xFFFFFFFF)
        -- 0x00054fe8 SLLI
        S.R12 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00054fec SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00054ff0 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x00054ff4 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00054ff8 SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00054ffc ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00055000 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00055004 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00055008 SLLI
        S.R13 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0005500c OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R13, S.R14), 0xFFFFFFFF)
        -- 0x00055010 ADDI
        S.R26 = BitAnd((S.R26 + (4)), 0xFFFFFFFF)
        -- 0x00055014 SW
        S.mem[(S.R25 + (-4))] = S.R14
        -- 0x00055018 SRLI
        S.R24 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x0005501c SRAI
        S.R21 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00055020 BGEU
        if S.R18 >= S.R26 then S.pc = 0x54f9c else S.pc = 0x55024 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54fc4] = 24

EsoDoom.AotBlocks[0x55024] = function(S)
        -- 0x00055024 LW
        S.R15 = S.mem[(S.R22 + (0))] or 0
        -- 0x00055028 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5514c else S.pc = 0x5502c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55024] = 2

EsoDoom.AotBlocks[0x5502c] = function(S)
        -- 0x0005502c ADDI
        S.R22 = BitAnd((S.R22 + (-4)), 0xFFFFFFFF)
        -- 0x00055030 BLTU
        if S.R19 < S.R22 then S.pc = 0x55040 else S.pc = 0x55034 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5502c] = 2

EsoDoom.AotBlocks[0x55034] = function(S)
        -- 0x00055034 JAL
        S.pc = 0x5504c
        return
end
EsoDoom.AotBlockInsnCounts[0x55034] = 1

EsoDoom.AotBlocks[0x55038] = function(S)
        -- 0x00055038 ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0005503c BGEU
        if S.R19 >= S.R22 then S.pc = 0x5504c else S.pc = 0x55040 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55038] = 2

EsoDoom.AotBlocks[0x55040] = function(S)
        -- 0x00055040 LW
        S.R15 = S.mem[(S.R22 + (0))] or 0
        -- 0x00055044 ADDI
        S.R22 = BitAnd((S.R22 + (-4)), 0xFFFFFFFF)
        -- 0x00055048 BEQ
        if S.R15 == S.R0 then S.pc = 0x55038 else S.pc = 0x5504c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55040] = 3

EsoDoom.AotBlocks[0x5504c] = function(S)
        -- 0x0005504c LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x00055050 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x00055054 LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x00055058 SW
        S.mem[(S.R20 + (16))] = S.R9
        -- 0x0005505c LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00055060 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00055064 JAL
        S.R1 = 0x55068
        S.pc = 0x580f4
        return
end
EsoDoom.AotBlockInsnCounts[0x5504c] = 7

EsoDoom.AotBlocks[0x5505c] = function(S)
        -- 0x0005505c LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00055060 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00055064 JAL
        S.R1 = 0x55068
        S.pc = 0x580f4
        return
end
EsoDoom.AotBlockInsnCounts[0x5505c] = 3

EsoDoom.AotBlocks[0x55068] = function(S)
        -- 0x00055068 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x55104 else S.pc = 0x5506c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55068] = 1

EsoDoom.AotBlocks[0x5506c] = function(S)
        -- 0x0005506c ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00055070 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00055074 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055078 LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x0005507c LW
        S.R12 = S.mem[(S.R23 + (0))] or 0
        -- 0x00055080 ADDI
        S.R11 = BitAnd((S.R11 + (4)), 0xFFFFFFFF)
        -- 0x00055084 SLLI
        S.R14 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00055088 SLLI
        S.R10 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x0005508c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00055090 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00055094 SUB
        S.R14 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x00055098 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0005509c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x000550a0 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x000550a4 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x000550a8 SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x000550ac ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000550b0 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x000550b4 SLLI
        S.R13 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000550b8 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x000550bc OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R13, S.R14), 0xFFFFFFFF)
        -- 0x000550c0 ADDI
        S.R23 = BitAnd((S.R23 + (4)), 0xFFFFFFFF)
        -- 0x000550c4 SW
        S.mem[(S.R11 + (-4))] = S.R14
        -- 0x000550c8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000550cc BGEU
        if S.R18 >= S.R23 then S.pc = 0x55078 else S.pc = 0x550d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5506c] = 25

EsoDoom.AotBlocks[0x55078] = function(S)
        -- 0x00055078 LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x0005507c LW
        S.R12 = S.mem[(S.R23 + (0))] or 0
        -- 0x00055080 ADDI
        S.R11 = BitAnd((S.R11 + (4)), 0xFFFFFFFF)
        -- 0x00055084 SLLI
        S.R14 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00055088 SLLI
        S.R10 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x0005508c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00055090 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00055094 SUB
        S.R14 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x00055098 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0005509c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x000550a0 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x000550a4 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x000550a8 SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x000550ac ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000550b0 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x000550b4 SLLI
        S.R13 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000550b8 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x000550bc OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R13, S.R14), 0xFFFFFFFF)
        -- 0x000550c0 ADDI
        S.R23 = BitAnd((S.R23 + (4)), 0xFFFFFFFF)
        -- 0x000550c4 SW
        S.mem[(S.R11 + (-4))] = S.R14
        -- 0x000550c8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000550cc BGEU
        if S.R18 >= S.R23 then S.pc = 0x55078 else S.pc = 0x550d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55078] = 22

EsoDoom.AotBlocks[0x550d0] = function(S)
        -- 0x000550d0 SLLI
        S.R15 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x000550d4 ADD
        S.R15 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x000550d8 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x000550dc BNE
        if S.R14 ~= S.R0 then S.pc = 0x55104 else S.pc = 0x550e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x550d0] = 4

EsoDoom.AotBlocks[0x550e0] = function(S)
        -- 0x000550e0 ADDI
        S.R15 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x000550e4 BLTU
        if S.R19 < S.R15 then S.pc = 0x550f4 else S.pc = 0x550e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x550e0] = 2

EsoDoom.AotBlocks[0x550e8] = function(S)
        -- 0x000550e8 JAL
        S.pc = 0x55100
        return
end
EsoDoom.AotBlockInsnCounts[0x550e8] = 1

EsoDoom.AotBlocks[0x550ec] = function(S)
        -- 0x000550ec ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x000550f0 BGEU
        if S.R19 >= S.R15 then S.pc = 0x55100 else S.pc = 0x550f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x550ec] = 2

EsoDoom.AotBlocks[0x550f4] = function(S)
        -- 0x000550f4 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x000550f8 ADDI
        S.R15 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x000550fc BEQ
        if S.R14 == S.R0 then S.pc = 0x550ec else S.pc = 0x55100 end
        return
end
EsoDoom.AotBlockInsnCounts[0x550f4] = 3

EsoDoom.AotBlocks[0x55100] = function(S)
        -- 0x00055100 SW
        S.mem[(S.R20 + (16))] = S.R9
        -- 0x00055104 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00055108 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005510c LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x00055110 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x00055114 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x00055118 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x0005511c LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x00055120 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x00055124 LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x00055128 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x0005512c LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x00055130 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00055134 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55100] = 14

EsoDoom.AotBlocks[0x55104] = function(S)
        -- 0x00055104 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00055108 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005510c LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x00055110 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x00055114 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x00055118 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x0005511c LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x00055120 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x00055124 LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x00055128 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x0005512c LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x00055130 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00055134 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55104] = 13

EsoDoom.AotBlocks[0x55138] = function(S)
        -- 0x00055138 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0005513c LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x00055140 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055144 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00055148 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55138] = 5

EsoDoom.AotBlocks[0x5514c] = function(S)
        -- 0x0005514c LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00055150 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00055154 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x00055158 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005515c LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x00055160 JAL
        S.R1 = 0x55164
        S.pc = 0x580f4
        return
end
EsoDoom.AotBlockInsnCounts[0x5514c] = 6

EsoDoom.AotBlocks[0x55164] = function(S)
        -- 0x00055164 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5506c else S.pc = 0x55168 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55164] = 1

EsoDoom.AotBlocks[0x55168] = function(S)
        -- 0x00055168 JAL
        S.pc = 0x55104
        return
end
EsoDoom.AotBlockInsnCounts[0x55168] = 1

EsoDoom.AotBlocks[0x5516c] = function(S)
        -- 0x0005516c ADDI
        S.R2 = BitAnd((S.R2 + (-128)), 0xFFFFFFFF)
        -- 0x00055170 FSD
        S.fpu.fsd(10, S.R2 + (0))
        -- 0x00055174 SW
        S.mem[(S.R2 + (104))] = S.R20
        -- 0x00055178 SW
        S.mem[(S.R2 + (100))] = S.R21
        -- 0x0005517c LW
        S.R20 = S.mem[(S.R2 + (0))] or 0
        -- 0x00055180 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x00055184 LW
        S.R16 = S.mem[(S.R10 + (56))] or 0
        -- 0x00055188 SW
        S.mem[(S.R2 + (120))] = S.R8
        -- 0x0005518c SW
        S.mem[(S.R2 + (116))] = S.R9
        -- 0x00055190 SW
        S.mem[(S.R2 + (112))] = S.R18
        -- 0x00055194 SW
        S.mem[(S.R2 + (92))] = S.R23
        -- 0x00055198 SW
        S.mem[(S.R2 + (88))] = S.R24
        -- 0x0005519c SW
        S.mem[(S.R2 + (124))] = S.R1
        -- 0x000551a0 SW
        S.mem[(S.R2 + (108))] = S.R19
        -- 0x000551a4 SW
        S.mem[(S.R2 + (24))] = S.R13
        -- 0x000551a8 SW
        S.mem[(S.R2 + (0))] = S.R20
        -- 0x000551ac SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x000551b0 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000551b4 ADDI
        S.R18 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000551b8 ADDI
        S.R23 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000551bc ADDI
        S.R9 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000551c0 ADDI
        S.R24 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000551c4 BEQ
        if S.R16 == S.R0 then S.pc = 0x551e8 else S.pc = 0x551c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5516c] = 23

EsoDoom.AotBlocks[0x551b0] = function(S)
        -- 0x000551b0 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000551b4 ADDI
        S.R18 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000551b8 ADDI
        S.R23 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000551bc ADDI
        S.R9 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000551c0 ADDI
        S.R24 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000551c4 BEQ
        if S.R16 == S.R0 then S.pc = 0x551e8 else S.pc = 0x551c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x551b0] = 6

EsoDoom.AotBlocks[0x551c8] = function(S)
        -- 0x000551c8 LW
        S.R14 = S.mem[(S.R10 + (60))] or 0
        -- 0x000551cc ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000551d0 ADDI
        S.R11 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x000551d4 SLL
        S.R15 = BitAnd((S.R15 * 2^(S.R14 % 0x20)), 0xFFFFFFFF)
        -- 0x000551d8 SW
        S.mem[(S.R16 + (4))] = S.R14
        -- 0x000551dc SW
        S.mem[(S.R16 + (8))] = S.R15
        -- 0x000551e0 JAL
        S.R1 = 0x551e4
        S.pc = 0x575ec
        return
end
EsoDoom.AotBlockInsnCounts[0x551c8] = 7

EsoDoom.AotBlocks[0x551e4] = function(S)
        -- 0x000551e4 SW
        S.mem[(S.R8 + (56))] = S.R0
        -- 0x000551e8 ADDI
        S.R19 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000551ec ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000551f0 BGE
        do local a = S.R21; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x55204 else S.pc = 0x551f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x551e4] = 4

EsoDoom.AotBlocks[0x551e8] = function(S)
        -- 0x000551e8 ADDI
        S.R19 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000551ec ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000551f0 BGE
        do local a = S.R21; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x55204 else S.pc = 0x551f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x551e8] = 3

EsoDoom.AotBlocks[0x551f4] = function(S)
        -- 0x000551f4 SLLI
        S.R19 = BitAnd((S.R21 * 2), 0xFFFFFFFF)
        -- 0x000551f8 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R19, 1), 0xFFFFFFFF)
        -- 0x000551fc SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x00055200 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055204 LUI
        S.R15 = 0x7ff00000
        -- 0x00055208 SW
        S.mem[(S.R9 + (0))] = S.R13
        -- 0x0005520c AND
        S.R14 = EsoDoom.BitAnd(S.R19, S.R15)
        -- 0x00055210 BEQ
        if S.R14 == S.R15 then S.pc = 0x554cc else S.pc = 0x55214 end
        return
end
EsoDoom.AotBlockInsnCounts[0x551f4] = 8

EsoDoom.AotBlocks[0x55204] = function(S)
        -- 0x00055204 LUI
        S.R15 = 0x7ff00000
        -- 0x00055208 SW
        S.mem[(S.R9 + (0))] = S.R13
        -- 0x0005520c AND
        S.R14 = EsoDoom.BitAnd(S.R19, S.R15)
        -- 0x00055210 BEQ
        if S.R14 == S.R15 then S.pc = 0x554cc else S.pc = 0x55214 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55204] = 4

EsoDoom.AotBlocks[0x55214] = function(S)
        -- 0x00055214 FLD
        S.fpu.fld(15, S.R2 + (0))
        -- 0x00055218 FSD
        S.fpu.fsd(15, S.R2 + (8))
        -- 0x0005521c FLD
        S.fpu.fld(14, S.R2 + (8))
        -- 0x00055220 OP_FP
        S.fpu.op_fp(15, 0, 0, 0, 105)
        -- 0x00055224 OP_FP
        S.fpu.op_fp(15, 2, 14, 15, 81)
        -- 0x00055228 BEQ
        if S.R15 == S.R0 then S.pc = 0x55280 else S.pc = 0x5522c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55214] = 6

EsoDoom.AotBlocks[0x5522c] = function(S)
        -- 0x0005522c LW
        S.R14 = S.mem[(S.R2 + (24))] or 0
        -- 0x00055230 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055234 SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x00055238 BEQ
        if S.R24 == S.R0 then S.pc = 0x55248 else S.pc = 0x5523c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5522c] = 4

EsoDoom.AotBlocks[0x5523c] = function(S)
        -- 0x0005523c AUIPC
        S.R15 = 0x6823c
        -- 0x00055240 ADDI
        S.R15 = BitAnd((S.R15 + (13)), 0xFFFFFFFF)
        -- 0x00055244 SW
        S.mem[(S.R24 + (0))] = S.R15
        -- 0x00055248 AUIPC
        S.R20 = 0x68248
        -- 0x0005524c ADDI
        S.R20 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00055250 LW
        S.R1 = S.mem[(S.R2 + (124))] or 0
        -- 0x00055254 LW
        S.R8 = S.mem[(S.R2 + (120))] or 0
        -- 0x00055258 LW
        S.R9 = S.mem[(S.R2 + (116))] or 0
        -- 0x0005525c LW
        S.R18 = S.mem[(S.R2 + (112))] or 0
        -- 0x00055260 LW
        S.R19 = S.mem[(S.R2 + (108))] or 0
        -- 0x00055264 LW
        S.R21 = S.mem[(S.R2 + (100))] or 0
        -- 0x00055268 LW
        S.R23 = S.mem[(S.R2 + (92))] or 0
        -- 0x0005526c LW
        S.R24 = S.mem[(S.R2 + (88))] or 0
        -- 0x00055270 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00055274 LW
        S.R20 = S.mem[(S.R2 + (104))] or 0
        -- 0x00055278 ADDI
        S.R2 = BitAnd((S.R2 + (128)), 0xFFFFFFFF)
        -- 0x0005527c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5523c] = 17

EsoDoom.AotBlocks[0x55248] = function(S)
        -- 0x00055248 AUIPC
        S.R20 = 0x68248
        -- 0x0005524c ADDI
        S.R20 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00055250 LW
        S.R1 = S.mem[(S.R2 + (124))] or 0
        -- 0x00055254 LW
        S.R8 = S.mem[(S.R2 + (120))] or 0
        -- 0x00055258 LW
        S.R9 = S.mem[(S.R2 + (116))] or 0
        -- 0x0005525c LW
        S.R18 = S.mem[(S.R2 + (112))] or 0
        -- 0x00055260 LW
        S.R19 = S.mem[(S.R2 + (108))] or 0
        -- 0x00055264 LW
        S.R21 = S.mem[(S.R2 + (100))] or 0
        -- 0x00055268 LW
        S.R23 = S.mem[(S.R2 + (92))] or 0
        -- 0x0005526c LW
        S.R24 = S.mem[(S.R2 + (88))] or 0
        -- 0x00055270 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00055274 LW
        S.R20 = S.mem[(S.R2 + (104))] or 0
        -- 0x00055278 ADDI
        S.R2 = BitAnd((S.R2 + (128)), 0xFFFFFFFF)
        -- 0x0005527c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55248] = 14

EsoDoom.AotBlocks[0x55250] = function(S)
        -- 0x00055250 LW
        S.R1 = S.mem[(S.R2 + (124))] or 0
        -- 0x00055254 LW
        S.R8 = S.mem[(S.R2 + (120))] or 0
        -- 0x00055258 LW
        S.R9 = S.mem[(S.R2 + (116))] or 0
        -- 0x0005525c LW
        S.R18 = S.mem[(S.R2 + (112))] or 0
        -- 0x00055260 LW
        S.R19 = S.mem[(S.R2 + (108))] or 0
        -- 0x00055264 LW
        S.R21 = S.mem[(S.R2 + (100))] or 0
        -- 0x00055268 LW
        S.R23 = S.mem[(S.R2 + (92))] or 0
        -- 0x0005526c LW
        S.R24 = S.mem[(S.R2 + (88))] or 0
        -- 0x00055270 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00055274 LW
        S.R20 = S.mem[(S.R2 + (104))] or 0
        -- 0x00055278 ADDI
        S.R2 = BitAnd((S.R2 + (128)), 0xFFFFFFFF)
        -- 0x0005527c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55250] = 12

EsoDoom.AotBlocks[0x55280] = function(S)
        -- 0x00055280 FLD
        S.fpu.fld(10, S.R2 + (0))
        -- 0x00055284 ADDI
        S.R12 = BitAnd((S.R2 + (56)), 0xFFFFFFFF)
        -- 0x00055288 ADDI
        S.R11 = BitAnd((S.R2 + (60)), 0xFFFFFFFF)
        -- 0x0005528c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055290 SW
        S.mem[(S.R2 + (96))] = S.R22
        -- 0x00055294 SW
        S.mem[(S.R2 + (84))] = S.R25
        -- 0x00055298 SW
        S.mem[(S.R2 + (80))] = S.R26
        -- 0x0005529c JAL
        S.R1 = 0x552a0
        S.pc = 0x58538
        return
end
EsoDoom.AotBlockInsnCounts[0x55280] = 8

EsoDoom.AotBlocks[0x552a0] = function(S)
        -- 0x000552a0 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R19, 20), 0xFFFFFFFF)
        -- 0x000552a4 LW
        S.R12 = S.mem[(S.R2 + (56))] or 0
        -- 0x000552a8 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000552ac BNE
        if S.R13 ~= S.R0 then S.pc = 0x55508 else S.pc = 0x552b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x552a0] = 4

EsoDoom.AotBlocks[0x552b0] = function(S)
        -- 0x000552b0 LW
        S.R13 = S.mem[(S.R2 + (60))] or 0
        -- 0x000552b4 ADDI
        S.R15 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x000552b8 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x000552bc ADDI
        S.R14 = BitAnd((S.R13 + (1074)), 0xFFFFFFFF)
        -- 0x000552c0 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x55800 else S.pc = 0x552c4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x552b0] = 5

EsoDoom.AotBlocks[0x552c4] = function(S)
        -- 0x000552c4 ADDI
        S.R15 = BitAnd((S.R0 + (64)), 0xFFFFFFFF)
        -- 0x000552c8 SUB
        S.R14 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x000552cc ADDI
        S.R15 = BitAnd((S.R13 + (1042)), 0xFFFFFFFF)
        -- 0x000552d0 SLL
        S.R19 = BitAnd((S.R19 * 2^(S.R14 % 0x20)), 0xFFFFFFFF)
        -- 0x000552d4 SRL
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R20, S.R15 % 0x20), 0xFFFFFFFF)
        -- 0x000552d8 OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R19, S.R15), 0xFFFFFFFF)
        -- 0x000552dc OP_FP
        S.fpu.op_fp(15, 0, 20, 1, 105)
        -- 0x000552e0 LUI
        S.R11 = 0xfe100000
        -- 0x000552e4 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x000552e8 FSD
        S.fpu.fsd(15, S.R2 + (16))
        -- 0x000552ec LW
        S.R15 = S.mem[(S.R2 + (20))] or 0
        -- 0x000552f0 LW
        S.R14 = S.mem[(S.R2 + (16))] or 0
        -- 0x000552f4 ADDI
        S.R19 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000552f8 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x000552fc SW
        S.mem[(S.R2 + (16))] = S.R14
        -- 0x00055300 SW
        S.mem[(S.R2 + (20))] = S.R11
        -- 0x00055304 AUIPC
        S.R10 = 0x491304
        -- 0x00055308 FLD
        S.fpu.fld(15, S.R10 + (524))
        -- 0x0005530c FLD
        S.fpu.fld(14, S.R2 + (16))
        -- 0x00055310 AUIPC
        S.R15 = 0x491310
        -- 0x00055314 FLD
        S.fpu.fld(10, S.R15 + (520))
        -- 0x00055318 AUIPC
        S.R15 = 0x491318
        -- 0x0005531c FLD
        S.fpu.fld(11, S.R15 + (520))
        -- 0x00055320 OP_FP
        S.fpu.op_fp(14, 7, 14, 15, 5)
        -- 0x00055324 AUIPC
        S.R15 = 0x491324
        -- 0x00055328 FLD
        S.fpu.fld(12, S.R15 + (516))
        -- 0x0005532c OP_FP
        S.fpu.op_fp(15, 0, 13, 0, 105)
        -- 0x00055330 OP_FP
        S.fpu.op_fp(13, 0, 0, 0, 105)
        -- 0x00055334 FMADD
        S.fpu.fmadd(14, 7, 14, 10, 1, 11)
        -- 0x00055338 FMADD
        S.fpu.fmadd(15, 7, 15, 12, 1, 14)
        -- 0x0005533c OP_FP
        S.fpu.op_fp(15, 1, 15, 13, 81)
        -- 0x00055340 OP_FP
        S.fpu.op_fp(22, 1, 15, 0, 97)
        -- 0x00055344 BEQ
        if S.R15 == S.R0 then S.pc = 0x55358 else S.pc = 0x55348 end
        return
end
EsoDoom.AotBlockInsnCounts[0x552c4] = 33

EsoDoom.AotBlocks[0x552dc] = function(S)
        -- 0x000552dc OP_FP
        S.fpu.op_fp(15, 0, 20, 1, 105)
        -- 0x000552e0 LUI
        S.R11 = 0xfe100000
        -- 0x000552e4 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x000552e8 FSD
        S.fpu.fsd(15, S.R2 + (16))
        -- 0x000552ec LW
        S.R15 = S.mem[(S.R2 + (20))] or 0
        -- 0x000552f0 LW
        S.R14 = S.mem[(S.R2 + (16))] or 0
        -- 0x000552f4 ADDI
        S.R19 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000552f8 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x000552fc SW
        S.mem[(S.R2 + (16))] = S.R14
        -- 0x00055300 SW
        S.mem[(S.R2 + (20))] = S.R11
        -- 0x00055304 AUIPC
        S.R10 = 0x491304
        -- 0x00055308 FLD
        S.fpu.fld(15, S.R10 + (524))
        -- 0x0005530c FLD
        S.fpu.fld(14, S.R2 + (16))
        -- 0x00055310 AUIPC
        S.R15 = 0x491310
        -- 0x00055314 FLD
        S.fpu.fld(10, S.R15 + (520))
        -- 0x00055318 AUIPC
        S.R15 = 0x491318
        -- 0x0005531c FLD
        S.fpu.fld(11, S.R15 + (520))
        -- 0x00055320 OP_FP
        S.fpu.op_fp(14, 7, 14, 15, 5)
        -- 0x00055324 AUIPC
        S.R15 = 0x491324
        -- 0x00055328 FLD
        S.fpu.fld(12, S.R15 + (516))
        -- 0x0005532c OP_FP
        S.fpu.op_fp(15, 0, 13, 0, 105)
        -- 0x00055330 OP_FP
        S.fpu.op_fp(13, 0, 0, 0, 105)
        -- 0x00055334 FMADD
        S.fpu.fmadd(14, 7, 14, 10, 1, 11)
        -- 0x00055338 FMADD
        S.fpu.fmadd(15, 7, 15, 12, 1, 14)
        -- 0x0005533c OP_FP
        S.fpu.op_fp(15, 1, 15, 13, 81)
        -- 0x00055340 OP_FP
        S.fpu.op_fp(22, 1, 15, 0, 97)
        -- 0x00055344 BEQ
        if S.R15 == S.R0 then S.pc = 0x55358 else S.pc = 0x55348 end
        return
end
EsoDoom.AotBlockInsnCounts[0x552dc] = 27

EsoDoom.AotBlocks[0x552f0] = function(S)
        -- 0x000552f0 LW
        S.R14 = S.mem[(S.R2 + (16))] or 0
        -- 0x000552f4 ADDI
        S.R19 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000552f8 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x000552fc SW
        S.mem[(S.R2 + (16))] = S.R14
        -- 0x00055300 SW
        S.mem[(S.R2 + (20))] = S.R11
        -- 0x00055304 AUIPC
        S.R10 = 0x491304
        -- 0x00055308 FLD
        S.fpu.fld(15, S.R10 + (524))
        -- 0x0005530c FLD
        S.fpu.fld(14, S.R2 + (16))
        -- 0x00055310 AUIPC
        S.R15 = 0x491310
        -- 0x00055314 FLD
        S.fpu.fld(10, S.R15 + (520))
        -- 0x00055318 AUIPC
        S.R15 = 0x491318
        -- 0x0005531c FLD
        S.fpu.fld(11, S.R15 + (520))
        -- 0x00055320 OP_FP
        S.fpu.op_fp(14, 7, 14, 15, 5)
        -- 0x00055324 AUIPC
        S.R15 = 0x491324
        -- 0x00055328 FLD
        S.fpu.fld(12, S.R15 + (516))
        -- 0x0005532c OP_FP
        S.fpu.op_fp(15, 0, 13, 0, 105)
        -- 0x00055330 OP_FP
        S.fpu.op_fp(13, 0, 0, 0, 105)
        -- 0x00055334 FMADD
        S.fpu.fmadd(14, 7, 14, 10, 1, 11)
        -- 0x00055338 FMADD
        S.fpu.fmadd(15, 7, 15, 12, 1, 14)
        -- 0x0005533c OP_FP
        S.fpu.op_fp(15, 1, 15, 13, 81)
        -- 0x00055340 OP_FP
        S.fpu.op_fp(22, 1, 15, 0, 97)
        -- 0x00055344 BEQ
        if S.R15 == S.R0 then S.pc = 0x55358 else S.pc = 0x55348 end
        return
end
EsoDoom.AotBlockInsnCounts[0x552f0] = 22

EsoDoom.AotBlocks[0x552fc] = function(S)
        -- 0x000552fc SW
        S.mem[(S.R2 + (16))] = S.R14
        -- 0x00055300 SW
        S.mem[(S.R2 + (20))] = S.R11
        -- 0x00055304 AUIPC
        S.R10 = 0x491304
        -- 0x00055308 FLD
        S.fpu.fld(15, S.R10 + (524))
        -- 0x0005530c FLD
        S.fpu.fld(14, S.R2 + (16))
        -- 0x00055310 AUIPC
        S.R15 = 0x491310
        -- 0x00055314 FLD
        S.fpu.fld(10, S.R15 + (520))
        -- 0x00055318 AUIPC
        S.R15 = 0x491318
        -- 0x0005531c FLD
        S.fpu.fld(11, S.R15 + (520))
        -- 0x00055320 OP_FP
        S.fpu.op_fp(14, 7, 14, 15, 5)
        -- 0x00055324 AUIPC
        S.R15 = 0x491324
        -- 0x00055328 FLD
        S.fpu.fld(12, S.R15 + (516))
        -- 0x0005532c OP_FP
        S.fpu.op_fp(15, 0, 13, 0, 105)
        -- 0x00055330 OP_FP
        S.fpu.op_fp(13, 0, 0, 0, 105)
        -- 0x00055334 FMADD
        S.fpu.fmadd(14, 7, 14, 10, 1, 11)
        -- 0x00055338 FMADD
        S.fpu.fmadd(15, 7, 15, 12, 1, 14)
        -- 0x0005533c OP_FP
        S.fpu.op_fp(15, 1, 15, 13, 81)
        -- 0x00055340 OP_FP
        S.fpu.op_fp(22, 1, 15, 0, 97)
        -- 0x00055344 BEQ
        if S.R15 == S.R0 then S.pc = 0x55358 else S.pc = 0x55348 end
        return
end
EsoDoom.AotBlockInsnCounts[0x552fc] = 19

EsoDoom.AotBlocks[0x55348] = function(S)
        -- 0x00055348 OP_FP
        S.fpu.op_fp(14, 0, 22, 0, 105)
        -- 0x0005534c OP_FP
        S.fpu.op_fp(15, 2, 14, 15, 81)
        -- 0x00055350 SLTIU
        S.R15 = (S.R15 < 0x1) and 1 or 0
        -- 0x00055354 SUB
        S.R22 = BitAnd((S.R22 - S.R15), 0xFFFFFFFF)
        -- 0x00055358 SUB
        S.R15 = BitAnd((S.R12 - S.R13), 0xFFFFFFFF)
        -- 0x0005535c ADDI
        S.R14 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x00055360 ADDI
        S.R16 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00055364 BLTU
        if S.R14 < S.R22 then S.pc = 0x55548 else S.pc = 0x55368 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55348] = 8

EsoDoom.AotBlocks[0x55358] = function(S)
        -- 0x00055358 SUB
        S.R15 = BitAnd((S.R12 - S.R13), 0xFFFFFFFF)
        -- 0x0005535c ADDI
        S.R14 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x00055360 ADDI
        S.R16 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00055364 BLTU
        if S.R14 < S.R22 then S.pc = 0x55548 else S.pc = 0x55368 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55358] = 4

EsoDoom.AotBlocks[0x55368] = function(S)
        -- 0x00055368 AUIPC
        S.R12 = 0x47c368
        -- 0x0005536c ADDI
        S.R12 = BitAnd((S.R12 + (1504)), 0xFFFFFFFF)
        -- 0x00055370 SLLI
        S.R14 = BitAnd((S.R22 * 8), 0xFFFFFFFF)
        -- 0x00055374 ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x00055378 FLD
        S.fpu.fld(15, S.R14 + (0))
        -- 0x0005537c FLD
        S.fpu.fld(14, S.R2 + (8))
        -- 0x00055380 OP_FP
        S.fpu.op_fp(14, 1, 14, 15, 81)
        -- 0x00055384 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5580c else S.pc = 0x55388 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55368] = 8

EsoDoom.AotBlocks[0x55388] = function(S)
        -- 0x00055388 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5618c else S.pc = 0x5538c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55388] = 1

EsoDoom.AotBlocks[0x5538c] = function(S)
        -- 0x0005538c ADD
        S.R16 = BitAnd((S.R16 + S.R22), 0xFFFFFFFF)
        -- 0x00055390 SW
        S.mem[(S.R2 + (28))] = S.R22
        -- 0x00055394 SW
        S.mem[(S.R2 + (32))] = S.R0
        -- 0x00055398 ADDI
        S.R25 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005539c SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x000553a0 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000553a4 BLTU
        if S.R15 < S.R18 then S.pc = 0x55574 else S.pc = 0x553a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5538c] = 7

EsoDoom.AotBlocks[0x5539c] = function(S)
        -- 0x0005539c SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x000553a0 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000553a4 BLTU
        if S.R15 < S.R18 then S.pc = 0x55574 else S.pc = 0x553a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5539c] = 3

EsoDoom.AotBlocks[0x553a8] = function(S)
        -- 0x000553a8 ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000553ac BGE
        do local a = S.R15; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x557d8 else S.pc = 0x553b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x553a8] = 2

EsoDoom.AotBlocks[0x553b0] = function(S)
        -- 0x000553b0 ADDI
        S.R18 = BitAnd((S.R18 + (-4)), 0xFFFFFFFF)
        -- 0x000553b4 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000553b8 BEQ
        if S.R18 == S.R14 then S.pc = 0x5628c else S.pc = 0x553bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x553b0] = 3

EsoDoom.AotBlocks[0x553bc] = function(S)
        -- 0x000553bc BEQ
        if S.R18 == S.R15 then S.pc = 0x55a40 else S.pc = 0x553c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x553bc] = 1

EsoDoom.AotBlocks[0x553c0] = function(S)
        -- 0x000553c0 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000553c4 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000553c8 BEQ
        if S.R18 == S.R15 then S.pc = 0x55f74 else S.pc = 0x553cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x553c0] = 3

EsoDoom.AotBlocks[0x553cc] = function(S)
        -- 0x000553cc ADDI
        S.R18 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000553d0 ADDI
        S.R26 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000553d4 ADD
        S.R15 = BitAnd((S.R23 + S.R22), 0xFFFFFFFF)
        -- 0x000553d8 ADDI
        S.R19 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000553dc SW
        S.mem[(S.R2 + (36))] = S.R15
        -- 0x000553e0 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000553e4 BLT
        do local a = S.R0; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x553ec else S.pc = 0x553e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x553cc] = 7

EsoDoom.AotBlocks[0x553d4] = function(S)
        -- 0x000553d4 ADD
        S.R15 = BitAnd((S.R23 + S.R22), 0xFFFFFFFF)
        -- 0x000553d8 ADDI
        S.R19 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000553dc SW
        S.mem[(S.R2 + (36))] = S.R15
        -- 0x000553e0 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000553e4 BLT
        do local a = S.R0; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x553ec else S.pc = 0x553e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x553d4] = 5

EsoDoom.AotBlocks[0x553e8] = function(S)
        -- 0x000553e8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000553ec ADDI
        S.R13 = BitAnd((S.R0 + (23)), 0xFFFFFFFF)
        -- 0x000553f0 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000553f4 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000553f8 BLT
        do local a = S.R13; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x55400 else S.pc = 0x553fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x553e8] = 5

EsoDoom.AotBlocks[0x553ec] = function(S)
        -- 0x000553ec ADDI
        S.R13 = BitAnd((S.R0 + (23)), 0xFFFFFFFF)
        -- 0x000553f0 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000553f4 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000553f8 BLT
        do local a = S.R13; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x55400 else S.pc = 0x553fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x553ec] = 4

EsoDoom.AotBlocks[0x553fc] = function(S)
        -- 0x000553fc JAL
        S.pc = 0x56430
        return
end
EsoDoom.AotBlockInsnCounts[0x553fc] = 1

EsoDoom.AotBlocks[0x55400] = function(S)
        -- 0x00055400 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00055404 ADDI
        S.R13 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x00055408 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005540c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00055410 BGEU
        if S.R12 >= S.R13 then S.pc = 0x55400 else S.pc = 0x55414 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55400] = 5

EsoDoom.AotBlocks[0x55414] = function(S)
        -- 0x00055414 SW
        S.mem[(S.R8 + (60))] = S.R11
        -- 0x00055418 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005541c SW
        S.mem[(S.R2 + (40))] = S.R16
        -- 0x00055420 JAL
        S.R1 = 0x55424
        S.pc = 0x57540
        return
end
EsoDoom.AotBlockInsnCounts[0x55414] = 4

EsoDoom.AotBlocks[0x55418] = function(S)
        -- 0x00055418 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005541c SW
        S.mem[(S.R2 + (40))] = S.R16
        -- 0x00055420 JAL
        S.R1 = 0x55424
        S.pc = 0x57540
        return
end
EsoDoom.AotBlockInsnCounts[0x55418] = 3

EsoDoom.AotBlocks[0x55424] = function(S)
        -- 0x00055424 LW
        S.R16 = S.mem[(S.R2 + (40))] or 0
        -- 0x00055428 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005542c BEQ
        if S.R10 == S.R0 then S.pc = 0x56340 else S.pc = 0x55430 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55424] = 3

EsoDoom.AotBlocks[0x55430] = function(S)
        -- 0x00055430 SW
        S.mem[(S.R8 + (56))] = S.R10
        -- 0x00055434 SLTIU
        S.R15 = (S.R19 < 0xf) and 1 or 0
        -- 0x00055438 BEQ
        if S.R15 == S.R0 then S.pc = 0x55bf8 else S.pc = 0x5543c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55430] = 3

EsoDoom.AotBlocks[0x5543c] = function(S)
        -- 0x0005543c BEQ
        if S.R21 == S.R0 then S.pc = 0x55bf8 else S.pc = 0x55440 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5543c] = 1

EsoDoom.AotBlocks[0x55440] = function(S)
        -- 0x00055440 BGE
        do local a = S.R0; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x55ddc else S.pc = 0x55444 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55440] = 1

EsoDoom.AotBlocks[0x55444] = function(S)
        -- 0x00055444 ANDI
        S.R15 = EsoDoom.BitAnd(S.R22, 0xf)
        -- 0x00055448 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0005544c AUIPC
        S.R12 = 0x47c44c
        -- 0x00055450 ADDI
        S.R12 = BitAnd((S.R12 + (1276)), 0xFFFFFFFF)
        -- 0x00055454 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00055458 FLD
        S.fpu.fld(14, S.R15 + (0))
        -- 0x0005545c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R22, 4), 0xFFFFFFFF)
        -- 0x00055460 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x10)
        -- 0x00055464 BEQ
        if S.R14 == S.R0 then S.pc = 0x55e7c else S.pc = 0x55468 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55444] = 9

EsoDoom.AotBlocks[0x55468] = function(S)
        -- 0x00055468 AUIPC
        S.R14 = 0x47c468
        -- 0x0005546c FLD
        S.fpu.fld(15, S.R14 + (1240))
        -- 0x00055470 FLD
        S.fpu.fld(13, S.R2 + (8))
        -- 0x00055474 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x00055478 ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0005547c OP_FP
        S.fpu.op_fp(15, 7, 13, 15, 13)
        -- 0x00055480 BEQ
        if S.R15 == S.R0 then S.pc = 0x55a80 else S.pc = 0x55484 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55468] = 7

EsoDoom.AotBlocks[0x55480] = function(S)
        -- 0x00055480 BEQ
        if S.R15 == S.R0 then S.pc = 0x55a80 else S.pc = 0x55484 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55480] = 1

EsoDoom.AotBlocks[0x55484] = function(S)
        -- 0x00055484 AUIPC
        S.R14 = 0x47c484
        -- 0x00055488 ADDI
        S.R14 = BitAnd((S.R14 + (1180)), 0xFFFFFFFF)
        -- 0x0005548c JAL
        S.pc = 0x55498
        return
end
EsoDoom.AotBlockInsnCounts[0x55484] = 3

EsoDoom.AotBlocks[0x55490] = function(S)
        -- 0x00055490 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00055494 ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x00055498 ANDI
        S.R12 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0005549c BNE
        if S.R12 ~= S.R0 then S.pc = 0x554b0 else S.pc = 0x554a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55490] = 4

EsoDoom.AotBlocks[0x55498] = function(S)
        -- 0x00055498 ANDI
        S.R12 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0005549c BNE
        if S.R12 ~= S.R0 then S.pc = 0x554b0 else S.pc = 0x554a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55498] = 2

EsoDoom.AotBlocks[0x554a0] = function(S)
        -- 0x000554a0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x000554a4 ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x000554a8 ANDI
        S.R12 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x000554ac BEQ
        if S.R12 == S.R0 then S.pc = 0x55490 else S.pc = 0x554b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x554a0] = 4

EsoDoom.AotBlocks[0x554a8] = function(S)
        -- 0x000554a8 ANDI
        S.R12 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x000554ac BEQ
        if S.R12 == S.R0 then S.pc = 0x55490 else S.pc = 0x554b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x554a8] = 2

EsoDoom.AotBlocks[0x554b0] = function(S)
        -- 0x000554b0 FLD
        S.fpu.fld(13, S.R14 + (0))
        -- 0x000554b4 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x000554b8 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x000554bc OP_FP
        S.fpu.op_fp(14, 7, 14, 13, 9)
        -- 0x000554c0 BEQ
        if S.R15 == S.R0 then S.pc = 0x55a80 else S.pc = 0x554c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x554b0] = 5

EsoDoom.AotBlocks[0x554c4] = function(S)
        -- 0x000554c4 ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x000554c8 JAL
        S.pc = 0x554a8
        return
end
EsoDoom.AotBlockInsnCounts[0x554c4] = 2

EsoDoom.AotBlocks[0x554cc] = function(S)
        -- 0x000554cc LW
        S.R13 = S.mem[(S.R2 + (24))] or 0
        -- 0x000554d0 SLLI
        S.R15 = BitAnd((S.R19 * 4096), 0xFFFFFFFF)
        -- 0x000554d4 LUI
        S.R14 = 0x2000
        -- 0x000554d8 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 12), 0xFFFFFFFF)
        -- 0x000554dc ADDI
        S.R14 = BitAnd((S.R14 + (1807)), 0xFFFFFFFF)
        -- 0x000554e0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R20), 0xFFFFFFFF)
        -- 0x000554e4 SW
        S.mem[(S.R13 + (0))] = S.R14
        -- 0x000554e8 BEQ
        if S.R15 == S.R0 then S.pc = 0x5552c else S.pc = 0x554ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x554cc] = 8

EsoDoom.AotBlocks[0x554ec] = function(S)
        -- 0x000554ec AUIPC
        S.R20 = 0x6a4ec
        -- 0x000554f0 ADDI
        S.R20 = BitAnd((S.R20 + (744)), 0xFFFFFFFF)
        -- 0x000554f4 BEQ
        if S.R24 == S.R0 then S.pc = 0x55250 else S.pc = 0x554f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x554ec] = 3

EsoDoom.AotBlocks[0x554f8] = function(S)
        -- 0x000554f8 AUIPC
        S.R15 = 0x6a4f8
        -- 0x000554fc ADDI
        S.R15 = BitAnd((S.R15 + (735)), 0xFFFFFFFF)
        -- 0x00055500 SW
        S.mem[(S.R24 + (0))] = S.R15
        -- 0x00055504 JAL
        S.pc = 0x55250
        return
end
EsoDoom.AotBlockInsnCounts[0x554f8] = 4

EsoDoom.AotBlocks[0x55508] = function(S)
        -- 0x00055508 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005550c LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x00055510 ADDI
        S.R13 = BitAnd((S.R13 + (-1023)), 0xFFFFFFFF)
        -- 0x00055514 SLLI
        S.R11 = BitAnd((S.R15 * 4096), 0xFFFFFFFF)
        -- 0x00055518 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 12), 0xFFFFFFFF)
        -- 0x0005551c LUI
        S.R15 = 0x3ff00000
        -- 0x00055520 OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R11, S.R15), 0xFFFFFFFF)
        -- 0x00055524 ADDI
        S.R19 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055528 JAL
        S.pc = 0x552fc
        return
end
EsoDoom.AotBlockInsnCounts[0x55508] = 9

EsoDoom.AotBlocks[0x5552c] = function(S)
        -- 0x0005552c AUIPC
        S.R20 = 0x6a52c
        -- 0x00055530 ADDI
        S.R20 = BitAnd((S.R20 + (668)), 0xFFFFFFFF)
        -- 0x00055534 AUIPC
        S.R15 = 0x6a534
        -- 0x00055538 ADDI
        S.R15 = BitAnd((S.R15 + (668)), 0xFFFFFFFF)
        -- 0x0005553c BEQ
        if S.R24 == S.R0 then S.pc = 0x55250 else S.pc = 0x55540 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5552c] = 5

EsoDoom.AotBlocks[0x55540] = function(S)
        -- 0x00055540 SW
        S.mem[(S.R24 + (0))] = S.R15
        -- 0x00055544 JAL
        S.pc = 0x55250
        return
end
EsoDoom.AotBlockInsnCounts[0x55540] = 2

EsoDoom.AotBlocks[0x55548] = function(S)
        -- 0x00055548 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005554c SW
        S.mem[(S.R2 + (32))] = S.R14
        -- 0x00055550 ADDI
        S.R25 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055554 BLT
        do local a = S.R16; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x557bc else S.pc = 0x55558 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55548] = 4

EsoDoom.AotBlocks[0x55550] = function(S)
        -- 0x00055550 ADDI
        S.R25 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055554 BLT
        do local a = S.R16; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x557bc else S.pc = 0x55558 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55550] = 2

EsoDoom.AotBlocks[0x55558] = function(S)
        -- 0x00055558 BGE
        do local a = S.R22; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x557cc else S.pc = 0x5555c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55558] = 1

EsoDoom.AotBlocks[0x5555c] = function(S)
        -- 0x0005555c SUB
        S.R15 = BitAnd((S.R0 - S.R22), 0xFFFFFFFF)
        -- 0x00055560 SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x00055564 SW
        S.mem[(S.R2 + (28))] = S.R0
        -- 0x00055568 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0005556c SUB
        S.R25 = BitAnd((S.R25 - S.R22), 0xFFFFFFFF)
        -- 0x00055570 BGEU
        if S.R15 >= S.R18 then S.pc = 0x553a8 else S.pc = 0x55574 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5555c] = 6

EsoDoom.AotBlocks[0x55574] = function(S)
        -- 0x00055574 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055578 SW
        S.mem[(S.R8 + (60))] = S.R0
        -- 0x0005557c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055580 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055584 SW
        S.mem[(S.R2 + (36))] = S.R16
        -- 0x00055588 JAL
        S.R1 = 0x5558c
        S.pc = 0x57540
        return
end
EsoDoom.AotBlockInsnCounts[0x55574] = 6

EsoDoom.AotBlocks[0x55578] = function(S)
        -- 0x00055578 SW
        S.mem[(S.R8 + (60))] = S.R0
        -- 0x0005557c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055580 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055584 SW
        S.mem[(S.R2 + (36))] = S.R16
        -- 0x00055588 JAL
        S.R1 = 0x5558c
        S.pc = 0x57540
        return
end
EsoDoom.AotBlockInsnCounts[0x55578] = 5

EsoDoom.AotBlocks[0x5558c] = function(S)
        -- 0x0005558c LW
        S.R16 = S.mem[(S.R2 + (36))] or 0
        -- 0x00055590 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00055594 BEQ
        if S.R10 == S.R0 then S.pc = 0x56340 else S.pc = 0x55598 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5558c] = 3

EsoDoom.AotBlocks[0x55598] = function(S)
        -- 0x00055598 SW
        S.mem[(S.R8 + (56))] = S.R20
        -- 0x0005559c SLTI
        do local a = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          S.R15 = (a < (15)) and 1 or 0 end
        -- 0x000555a0 LW
        S.R14 = S.mem[(S.R2 + (60))] or 0
        -- 0x000555a4 BEQ
        if S.R15 == S.R0 then S.pc = 0x555ac else S.pc = 0x555a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55598] = 4

EsoDoom.AotBlocks[0x555a8] = function(S)
        -- 0x000555a8 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x55818 else S.pc = 0x555ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x555a8] = 1

EsoDoom.AotBlocks[0x555ac] = function(S)
        -- 0x000555ac BNE
        if S.R19 ~= S.R0 then S.pc = 0x558ac else S.pc = 0x555b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x555ac] = 1

EsoDoom.AotBlocks[0x555b0] = function(S)
        -- 0x000555b0 LW
        S.R15 = S.mem[(S.R2 + (56))] or 0
        -- 0x000555b4 ADDI
        S.R14 = BitAnd((S.R0 + (54)), 0xFFFFFFFF)
        -- 0x000555b8 LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x000555bc SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x000555c0 ADDI
        S.R19 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000555c4 ADD
        S.R16 = BitAnd((S.R16 + S.R14), 0xFFFFFFFF)
        -- 0x000555c8 SW
        S.mem[(S.R2 + (36))] = S.R19
        -- 0x000555cc ADD
        S.R14 = BitAnd((S.R25 + S.R14), 0xFFFFFFFF)
        -- 0x000555d0 ADDI
        S.R23 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000555d4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000555d8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000555dc SW
        S.mem[(S.R2 + (40))] = S.R16
        -- 0x000555e0 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x000555e4 JAL
        S.R1 = 0x555e8
        S.pc = 0x57a54
        return
end
EsoDoom.AotBlockInsnCounts[0x555b0] = 14

EsoDoom.AotBlocks[0x555d4] = function(S)
        -- 0x000555d4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000555d8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000555dc SW
        S.mem[(S.R2 + (40))] = S.R16
        -- 0x000555e0 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x000555e4 JAL
        S.R1 = 0x555e8
        S.pc = 0x57a54
        return
end
EsoDoom.AotBlockInsnCounts[0x555d4] = 5

EsoDoom.AotBlocks[0x555e8] = function(S)
        -- 0x000555e8 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x000555ec LW
        S.R16 = S.mem[(S.R2 + (40))] or 0
        -- 0x000555f0 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000555f4 BEQ
        if S.R25 == S.R0 then S.pc = 0x561f0 else S.pc = 0x555f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x555e8] = 4

EsoDoom.AotBlocks[0x555f8] = function(S)
        -- 0x000555f8 BGE
        do local a = S.R0; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x561f0 else S.pc = 0x555fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x555f8] = 1

EsoDoom.AotBlocks[0x555fc] = function(S)
        -- 0x000555fc ADDI
        S.R15 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00055600 BGE
        do local a = S.R16; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x55608 else S.pc = 0x55604 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x555fc] = 2

EsoDoom.AotBlocks[0x55604] = function(S)
        -- 0x00055604 ADDI
        S.R15 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00055608 SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x0005560c SUB
        S.R25 = BitAnd((S.R25 - S.R15), 0xFFFFFFFF)
        -- 0x00055610 SUB
        S.R16 = BitAnd((S.R16 - S.R15), 0xFFFFFFFF)
        -- 0x00055614 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00055618 BEQ
        if S.R15 == S.R0 then S.pc = 0x55670 else S.pc = 0x5561c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55604] = 6

EsoDoom.AotBlocks[0x55608] = function(S)
        -- 0x00055608 SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x0005560c SUB
        S.R25 = BitAnd((S.R25 - S.R15), 0xFFFFFFFF)
        -- 0x00055610 SUB
        S.R16 = BitAnd((S.R16 - S.R15), 0xFFFFFFFF)
        -- 0x00055614 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00055618 BEQ
        if S.R15 == S.R0 then S.pc = 0x55670 else S.pc = 0x5561c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55608] = 5

EsoDoom.AotBlocks[0x5561c] = function(S)
        -- 0x0005561c BEQ
        if S.R26 == S.R0 then S.pc = 0x562b4 else S.pc = 0x55620 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5561c] = 1

EsoDoom.AotBlocks[0x55620] = function(S)
        -- 0x00055620 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00055624 ADDI
        S.R12 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00055628 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005562c SW
        S.mem[(S.R2 + (40))] = S.R16
        -- 0x00055630 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00055634 JAL
        S.R1 = 0x55638
        S.pc = 0x57e00
        return
end
EsoDoom.AotBlockInsnCounts[0x55620] = 6

EsoDoom.AotBlocks[0x55638] = function(S)
        -- 0x00055638 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005563c ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00055640 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00055644 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055648 JAL
        S.R1 = 0x5564c
        S.pc = 0x57b24
        return
end
EsoDoom.AotBlockInsnCounts[0x55638] = 5

EsoDoom.AotBlocks[0x5563c] = function(S)
        -- 0x0005563c ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00055640 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00055644 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055648 JAL
        S.R1 = 0x5564c
        S.pc = 0x57b24
        return
end
EsoDoom.AotBlockInsnCounts[0x5563c] = 4

EsoDoom.AotBlocks[0x5564c] = function(S)
        -- 0x0005564c ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00055650 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00055654 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055658 JAL
        S.R1 = 0x5565c
        S.pc = 0x575ec
        return
end
EsoDoom.AotBlockInsnCounts[0x5564c] = 4

EsoDoom.AotBlocks[0x5565c] = function(S)
        -- 0x0005565c LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00055660 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00055664 LW
        S.R16 = S.mem[(S.R2 + (40))] or 0
        -- 0x00055668 SUB
        S.R12 = BitAnd((S.R15 - S.R26), 0xFFFFFFFF)
        -- 0x0005566c BNE
        if S.R15 ~= S.R26 then S.pc = 0x55da0 else S.pc = 0x55670 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5565c] = 5

EsoDoom.AotBlocks[0x55670] = function(S)
        -- 0x00055670 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055674 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055678 SW
        S.mem[(S.R2 + (16))] = S.R16
        -- 0x0005567c SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00055680 JAL
        S.R1 = 0x55684
        S.pc = 0x57a54
        return
end
EsoDoom.AotBlockInsnCounts[0x55670] = 5

EsoDoom.AotBlocks[0x55684] = function(S)
        -- 0x00055684 LW
        S.R15 = S.mem[(S.R2 + (28))] or 0
        -- 0x00055688 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005568c LW
        S.R16 = S.mem[(S.R2 + (16))] or 0
        -- 0x00055690 ADDI
        S.R26 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00055694 BNE
        if S.R15 ~= S.R0 then S.pc = 0x55c70 else S.pc = 0x55698 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55684] = 5

EsoDoom.AotBlocks[0x55698] = function(S)
        -- 0x00055698 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005569c BLT
        do local a = S.R15; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x55e88 else S.pc = 0x556a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55698] = 2

EsoDoom.AotBlocks[0x556a0] = function(S)
        -- 0x000556a0 LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x000556a4 BNE
        if S.R13 ~= S.R0 then S.pc = 0x55e88 else S.pc = 0x556a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x556a0] = 2

EsoDoom.AotBlocks[0x556a8] = function(S)
        -- 0x000556a8 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x000556ac SLLI
        S.R13 = BitAnd((S.R13 * 4096), 0xFFFFFFFF)
        -- 0x000556b0 BNE
        if S.R13 ~= S.R0 then S.pc = 0x55e88 else S.pc = 0x556b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x556a8] = 3

EsoDoom.AotBlocks[0x556b4] = function(S)
        -- 0x000556b4 LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x000556b8 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R12, 20), 0xFFFFFFFF)
        -- 0x000556bc ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x7ff)
        -- 0x000556c0 BEQ
        if S.R13 == S.R0 then S.pc = 0x55e88 else S.pc = 0x556c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x556b4] = 4

EsoDoom.AotBlocks[0x556c4] = function(S)
        -- 0x000556c4 SW
        S.mem[(S.R2 + (28))] = S.R15
        -- 0x000556c8 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000556cc ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x000556d0 SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x000556d4 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x000556d8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1f)
        -- 0x000556dc BEQ
        if S.R15 == S.R0 then S.pc = 0x55dc4 else S.pc = 0x556e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x556c4] = 7

EsoDoom.AotBlocks[0x556d4] = function(S)
        -- 0x000556d4 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x000556d8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1f)
        -- 0x000556dc BEQ
        if S.R15 == S.R0 then S.pc = 0x55dc4 else S.pc = 0x556e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x556d4] = 3

EsoDoom.AotBlocks[0x556e0] = function(S)
        -- 0x000556e0 ADDI
        S.R13 = BitAnd((S.R0 + (27)), 0xFFFFFFFF)
        -- 0x000556e4 BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x55f5c else S.pc = 0x556e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x556e0] = 2

EsoDoom.AotBlocks[0x556e8] = function(S)
        -- 0x000556e8 ADDI
        S.R13 = BitAnd((S.R0 + (28)), 0xFFFFFFFF)
        -- 0x000556ec SUB
        S.R15 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x000556f0 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000556f4 ADD
        S.R25 = BitAnd((S.R25 + S.R15), 0xFFFFFFFF)
        -- 0x000556f8 ADD
        S.R16 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x000556fc BLT
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x558cc else S.pc = 0x55700 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x556e8] = 6

EsoDoom.AotBlocks[0x556fc] = function(S)
        -- 0x000556fc BLT
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x558cc else S.pc = 0x55700 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x556fc] = 1

EsoDoom.AotBlocks[0x55700] = function(S)
        -- 0x00055700 BGE
        do local a = S.R0; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x55718 else S.pc = 0x55704 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55700] = 1

EsoDoom.AotBlocks[0x55704] = function(S)
        -- 0x00055704 ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00055708 ADDI
        S.R12 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0005570c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055710 JAL
        S.R1 = 0x55714
        S.pc = 0x57f6c
        return
end
EsoDoom.AotBlockInsnCounts[0x55704] = 4

EsoDoom.AotBlocks[0x55714] = function(S)
        -- 0x00055714 ADDI
        S.R26 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00055718 LW
        S.R14 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005571c SLTI
        do local a = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          S.R15 = (a < (3)) and 1 or 0 end
        -- 0x00055720 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00055724 BNE
        if S.R14 ~= S.R0 then S.pc = 0x558ec else S.pc = 0x55728 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55714] = 5

EsoDoom.AotBlocks[0x55718] = function(S)
        -- 0x00055718 LW
        S.R14 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005571c SLTI
        do local a = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          S.R15 = (a < (3)) and 1 or 0 end
        -- 0x00055720 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00055724 BNE
        if S.R14 ~= S.R0 then S.pc = 0x558ec else S.pc = 0x55728 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55718] = 4

EsoDoom.AotBlocks[0x55728] = function(S)
        -- 0x00055728 BLT
        do local a = S.R0; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x55a24 else S.pc = 0x5572c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55728] = 1

EsoDoom.AotBlocks[0x5572c] = function(S)
        -- 0x0005572c BEQ
        if S.R15 == S.R0 then S.pc = 0x55a24 else S.pc = 0x55730 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5572c] = 1

EsoDoom.AotBlocks[0x55730] = function(S)
        -- 0x00055730 BNE
        if S.R19 ~= S.R0 then S.pc = 0x55e58 else S.pc = 0x55734 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55730] = 1

EsoDoom.AotBlocks[0x55734] = function(S)
        -- 0x00055734 ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00055738 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005573c ADDI
        S.R12 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00055740 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055744 JAL
        S.R1 = 0x55748
        S.pc = 0x57610
        return
end
EsoDoom.AotBlockInsnCounts[0x55734] = 5

EsoDoom.AotBlocks[0x55748] = function(S)
        -- 0x00055748 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005574c ADDI
        S.R26 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00055750 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00055754 JAL
        S.R1 = 0x55758
        S.pc = 0x580f4
        return
end
EsoDoom.AotBlockInsnCounts[0x55748] = 4

EsoDoom.AotBlocks[0x55758] = function(S)
        -- 0x00055758 BGE
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x55e58 else S.pc = 0x5575c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55758] = 1

EsoDoom.AotBlocks[0x5575c] = function(S)
        -- 0x0005575c ADDI
        S.R15 = BitAnd((S.R0 + (49)), 0xFFFFFFFF)
        -- 0x00055760 ADDI
        S.R18 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x00055764 SB
        do local a = S.R20 + (0)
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
        -- 0x00055768 ADDI
        S.R19 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x0005576c ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00055770 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055774 JAL
        S.R1 = 0x55778
        S.pc = 0x575ec
        return
end
EsoDoom.AotBlockInsnCounts[0x5575c] = 7

EsoDoom.AotBlocks[0x5576c] = function(S)
        -- 0x0005576c ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00055770 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055774 JAL
        S.R1 = 0x55778
        S.pc = 0x575ec
        return
end
EsoDoom.AotBlockInsnCounts[0x5576c] = 3

EsoDoom.AotBlocks[0x55778] = function(S)
        -- 0x00055778 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0005577c BEQ
        if S.R21 == S.R0 then S.pc = 0x5578c else S.pc = 0x55780 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55778] = 2

EsoDoom.AotBlocks[0x55780] = function(S)
        -- 0x00055780 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00055784 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055788 JAL
        S.R1 = 0x5578c
        S.pc = 0x575ec
        return
end
EsoDoom.AotBlockInsnCounts[0x55780] = 3

EsoDoom.AotBlocks[0x5578c] = function(S)
        -- 0x0005578c ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00055790 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055794 JAL
        S.R1 = 0x55798
        S.pc = 0x575ec
        return
end
EsoDoom.AotBlockInsnCounts[0x5578c] = 3

EsoDoom.AotBlocks[0x55798] = function(S)
        -- 0x00055798 LW
        S.R15 = S.mem[(S.R2 + (24))] or 0
        -- 0x0005579c SB
        do local a = S.R19 + (0)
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
        -- 0x000557a0 SW
        S.mem[(S.R15 + (0))] = S.R18
        -- 0x000557a4 BEQ
        if S.R24 == S.R0 then S.pc = 0x55a70 else S.pc = 0x557a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55798] = 4

EsoDoom.AotBlocks[0x557a8] = function(S)
        -- 0x000557a8 LW
        S.R22 = S.mem[(S.R2 + (96))] or 0
        -- 0x000557ac LW
        S.R25 = S.mem[(S.R2 + (84))] or 0
        -- 0x000557b0 LW
        S.R26 = S.mem[(S.R2 + (80))] or 0
        -- 0x000557b4 SW
        S.mem[(S.R24 + (0))] = S.R19
        -- 0x000557b8 JAL
        S.pc = 0x55250
        return
end
EsoDoom.AotBlockInsnCounts[0x557a8] = 5

EsoDoom.AotBlocks[0x557bc] = function(S)
        -- 0x000557bc ADDI
        S.R25 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000557c0 SUB
        S.R25 = BitAnd((S.R25 - S.R15), 0xFFFFFFFF)
        -- 0x000557c4 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000557c8 BLT
        do local a = S.R22; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5555c else S.pc = 0x557cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x557bc] = 4

EsoDoom.AotBlocks[0x557cc] = function(S)
        -- 0x000557cc ADD
        S.R16 = BitAnd((S.R16 + S.R22), 0xFFFFFFFF)
        -- 0x000557d0 SW
        S.mem[(S.R2 + (28))] = S.R22
        -- 0x000557d4 JAL
        S.pc = 0x5539c
        return
end
EsoDoom.AotBlockInsnCounts[0x557cc] = 3

EsoDoom.AotBlocks[0x557d8] = function(S)
        -- 0x000557d8 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000557dc BEQ
        if S.R18 == S.R14 then S.pc = 0x56298 else S.pc = 0x557e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x557d8] = 2

EsoDoom.AotBlocks[0x557e0] = function(S)
        -- 0x000557e0 BEQ
        if S.R18 == S.R15 then S.pc = 0x55a34 else S.pc = 0x557e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x557e0] = 1

EsoDoom.AotBlocks[0x557e4] = function(S)
        -- 0x000557e4 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000557e8 BEQ
        if S.R18 == S.R15 then S.pc = 0x55f70 else S.pc = 0x557ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x557e4] = 2

EsoDoom.AotBlocks[0x557ec] = function(S)
        -- 0x000557ec ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000557f0 ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000557f4 ADDI
        S.R26 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000557f8 BEQ
        if S.R18 == S.R15 then S.pc = 0x553d4 else S.pc = 0x557fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x557ec] = 4

EsoDoom.AotBlocks[0x557fc] = function(S)
        -- 0x000557fc JAL
        S.pc = 0x55578
        return
end
EsoDoom.AotBlockInsnCounts[0x557fc] = 1

EsoDoom.AotBlocks[0x55800] = function(S)
        -- 0x00055800 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00055804 SLL
        S.R20 = BitAnd((S.R20 * 2^(S.R15 % 0x20)), 0xFFFFFFFF)
        -- 0x00055808 JAL
        S.pc = 0x552dc
        return
end
EsoDoom.AotBlockInsnCounts[0x55800] = 3

EsoDoom.AotBlocks[0x5580c] = function(S)
        -- 0x0005580c ADDI
        S.R22 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x00055810 SW
        S.mem[(S.R2 + (32))] = S.R0
        -- 0x00055814 JAL
        S.pc = 0x55550
        return
end
EsoDoom.AotBlockInsnCounts[0x5580c] = 3

EsoDoom.AotBlocks[0x55818] = function(S)
        -- 0x00055818 AUIPC
        S.R15 = 0x47c818
        -- 0x0005581c ADDI
        S.R15 = BitAnd((S.R15 + (304)), 0xFFFFFFFF)
        -- 0x00055820 SLLI
        S.R14 = BitAnd((S.R22 * 8), 0xFFFFFFFF)
        -- 0x00055824 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00055828 FLD
        S.fpu.fld(14, S.R15 + (0))
        -- 0x0005582c ADDI
        S.R19 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00055830 ADDI
        S.R15 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x00055834 FLD
        S.fpu.fld(15, S.R2 + (8))
        -- 0x00055838 FLD
        S.fpu.fld(13, S.R2 + (8))
        -- 0x0005583c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055840 OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 13)
        -- 0x00055844 OP_FP
        S.fpu.op_fp(14, 1, 15, 0, 97)
        -- 0x00055848 OP_FP
        S.fpu.op_fp(15, 0, 14, 0, 105)
        -- 0x0005584c ADDI
        S.R13 = BitAnd((S.R14 + (48)), 0xFFFFFFFF)
        -- 0x00055850 SB
        do local a = S.R20 + (0)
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
        -- 0x00055854 FNMSUB
        S.fpu.fnmsub(15, 7, 15, 14, 1, 13)
        -- 0x00055858 BEQ
        if S.R19 == S.R11 then S.pc = 0x56314 else S.pc = 0x5585c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55818] = 17

EsoDoom.AotBlocks[0x55830] = function(S)
        -- 0x00055830 ADDI
        S.R15 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x00055834 FLD
        S.fpu.fld(15, S.R2 + (8))
        -- 0x00055838 FLD
        S.fpu.fld(13, S.R2 + (8))
        -- 0x0005583c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055840 OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 13)
        -- 0x00055844 OP_FP
        S.fpu.op_fp(14, 1, 15, 0, 97)
        -- 0x00055848 OP_FP
        S.fpu.op_fp(15, 0, 14, 0, 105)
        -- 0x0005584c ADDI
        S.R13 = BitAnd((S.R14 + (48)), 0xFFFFFFFF)
        -- 0x00055850 SB
        do local a = S.R20 + (0)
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
        -- 0x00055854 FNMSUB
        S.fpu.fnmsub(15, 7, 15, 14, 1, 13)
        -- 0x00055858 BEQ
        if S.R19 == S.R11 then S.pc = 0x56314 else S.pc = 0x5585c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55830] = 11

EsoDoom.AotBlocks[0x55834] = function(S)
        -- 0x00055834 FLD
        S.fpu.fld(15, S.R2 + (8))
        -- 0x00055838 FLD
        S.fpu.fld(13, S.R2 + (8))
        -- 0x0005583c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055840 OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 13)
        -- 0x00055844 OP_FP
        S.fpu.op_fp(14, 1, 15, 0, 97)
        -- 0x00055848 OP_FP
        S.fpu.op_fp(15, 0, 14, 0, 105)
        -- 0x0005584c ADDI
        S.R13 = BitAnd((S.R14 + (48)), 0xFFFFFFFF)
        -- 0x00055850 SB
        do local a = S.R20 + (0)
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
        -- 0x00055854 FNMSUB
        S.fpu.fnmsub(15, 7, 15, 14, 1, 13)
        -- 0x00055858 BEQ
        if S.R19 == S.R11 then S.pc = 0x56314 else S.pc = 0x5585c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55834] = 10

EsoDoom.AotBlocks[0x5585c] = function(S)
        -- 0x0005585c AUIPC
        S.R14 = 0x49185c
        -- 0x00055860 FLD
        S.fpu.fld(13, S.R14 + (-812))
        -- 0x00055864 OP_FP
        S.fpu.op_fp(11, 0, 0, 0, 105)
        -- 0x00055868 SUB
        S.R11 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x0005586c JAL
        S.pc = 0x55894
        return
end
EsoDoom.AotBlockInsnCounts[0x5585c] = 5

EsoDoom.AotBlocks[0x55870] = function(S)
        -- 0x00055870 OP_FP
        S.fpu.op_fp(12, 7, 15, 14, 13)
        -- 0x00055874 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00055878 ADD
        S.R13 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x0005587c OP_FP
        S.fpu.op_fp(14, 1, 12, 0, 97)
        -- 0x00055880 OP_FP
        S.fpu.op_fp(12, 0, 14, 0, 105)
        -- 0x00055884 ADDI
        S.R12 = BitAnd((S.R14 + (48)), 0xFFFFFFFF)
        -- 0x00055888 SB
        do local a = S.R15 + (-1)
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
        -- 0x0005588c FNMSUB
        S.fpu.fnmsub(15, 7, 12, 14, 1, 15)
        -- 0x00055890 BEQ
        if S.R13 == S.R19 then S.pc = 0x56314 else S.pc = 0x55894 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55870] = 9

EsoDoom.AotBlocks[0x55894] = function(S)
        -- 0x00055894 OP_FP
        S.fpu.op_fp(15, 7, 15, 13, 9)
        -- 0x00055898 OP_FP
        S.fpu.op_fp(14, 2, 15, 11, 81)
        -- 0x0005589c BEQ
        if S.R14 == S.R0 then S.pc = 0x55870 else S.pc = 0x558a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55894] = 3

EsoDoom.AotBlocks[0x558a0] = function(S)
        -- 0x000558a0 ADDI
        S.R18 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x000558a4 ADDI
        S.R19 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000558a8 JAL
        S.pc = 0x5578c
        return
end
EsoDoom.AotBlockInsnCounts[0x558a0] = 3

EsoDoom.AotBlocks[0x558ac] = function(S)
        -- 0x000558ac ADDI
        S.R14 = BitAnd((S.R14 + (1075)), 0xFFFFFFFF)
        -- 0x000558b0 ADDI
        S.R19 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000558b4 ADD
        S.R16 = BitAnd((S.R16 + S.R14), 0xFFFFFFFF)
        -- 0x000558b8 LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x000558bc ADD
        S.R14 = BitAnd((S.R25 + S.R14), 0xFFFFFFFF)
        -- 0x000558c0 SW
        S.mem[(S.R2 + (36))] = S.R19
        -- 0x000558c4 ADDI
        S.R23 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000558c8 JAL
        S.pc = 0x555d4
        return
end
EsoDoom.AotBlockInsnCounts[0x558ac] = 8

EsoDoom.AotBlocks[0x558cc] = function(S)
        -- 0x000558cc ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000558d0 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000558d4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000558d8 SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x000558dc JAL
        S.R1 = 0x558e0
        S.pc = 0x57f6c
        return
end
EsoDoom.AotBlockInsnCounts[0x558cc] = 5

EsoDoom.AotBlocks[0x558e0] = function(S)
        -- 0x000558e0 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x000558e4 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000558e8 JAL
        S.pc = 0x55700
        return
end
EsoDoom.AotBlockInsnCounts[0x558e0] = 3

EsoDoom.AotBlocks[0x558ec] = function(S)
        -- 0x000558ec ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x000558f0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000558f4 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x000558f8 JAL
        S.R1 = 0x558fc
        S.pc = 0x580f4
        return
end
EsoDoom.AotBlockInsnCounts[0x558ec] = 4

EsoDoom.AotBlocks[0x558fc] = function(S)
        -- 0x000558fc LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00055900 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x55728 else S.pc = 0x55904 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x558fc] = 2

EsoDoom.AotBlocks[0x55904] = function(S)
        -- 0x00055904 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00055908 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005590c ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00055910 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055914 SW
        S.mem[(S.R2 + (76))] = S.R27
        -- 0x00055918 JAL
        S.R1 = 0x5591c
        S.pc = 0x57610
        return
end
EsoDoom.AotBlockInsnCounts[0x55904] = 6

EsoDoom.AotBlocks[0x5591c] = function(S)
        -- 0x0005591c LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x00055920 ADDI
        S.R27 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x00055924 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00055928 SLTI
        do local a = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          S.R14 = (a < (1)) and 1 or 0 end
        -- 0x0005592c LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00055930 AND
        S.R19 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x00055934 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00055938 BNE
        if S.R15 ~= S.R0 then S.pc = 0x563f0 else S.pc = 0x5593c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5591c] = 8

EsoDoom.AotBlocks[0x5593c] = function(S)
        -- 0x0005593c BNE
        if S.R19 ~= S.R0 then S.pc = 0x563e0 else S.pc = 0x55940 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5593c] = 1

EsoDoom.AotBlocks[0x55940] = function(S)
        -- 0x00055940 ADDI
        S.R18 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00055944 LW
        S.R19 = S.mem[(S.R2 + (36))] or 0
        -- 0x00055948 ADDI
        S.R22 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0005594c LW
        S.R27 = S.mem[(S.R2 + (76))] or 0
        -- 0x00055950 ADDI
        S.R25 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055954 JAL
        S.pc = 0x55974
        return
end
EsoDoom.AotBlockInsnCounts[0x55940] = 6

EsoDoom.AotBlocks[0x55950] = function(S)
        -- 0x00055950 ADDI
        S.R25 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055954 JAL
        S.pc = 0x55974
        return
end
EsoDoom.AotBlockInsnCounts[0x55950] = 2

EsoDoom.AotBlocks[0x55958] = function(S)
        -- 0x00055958 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005595c ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055960 ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00055964 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055968 JAL
        S.R1 = 0x5596c
        S.pc = 0x57610
        return
end
EsoDoom.AotBlockInsnCounts[0x55958] = 5

EsoDoom.AotBlocks[0x5596c] = function(S)
        -- 0x0005596c ADDI
        S.R25 = BitAnd((S.R25 + (1)), 0xFFFFFFFF)
        -- 0x00055970 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00055974 ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00055978 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005597c JAL
        S.R1 = 0x55980
        S.pc = 0x54f08
        return
end
EsoDoom.AotBlockInsnCounts[0x5596c] = 5

EsoDoom.AotBlocks[0x55974] = function(S)
        -- 0x00055974 ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00055978 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005597c JAL
        S.R1 = 0x55980
        S.pc = 0x54f08
        return
end
EsoDoom.AotBlockInsnCounts[0x55974] = 3

EsoDoom.AotBlocks[0x55980] = function(S)
        -- 0x00055980 ADDI
        S.R23 = BitAnd((S.R10 + (48)), 0xFFFFFFFF)
        -- 0x00055984 ADD
        S.R15 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00055988 SB
        do local a = S.R15 + (-1)
          local v = S.R23; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x0005598c BLT
        do local a = S.R25; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x55958 else S.pc = 0x55990 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55980] = 4

EsoDoom.AotBlocks[0x55990] = function(S)
        -- 0x00055990 ADDI
        S.R25 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055994 BGE
        do local a = S.R0; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5599c else S.pc = 0x55998 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55990] = 2

EsoDoom.AotBlocks[0x55998] = function(S)
        -- 0x00055998 ADDI
        S.R25 = BitAnd((S.R19 + (-1)), 0xFFFFFFFF)
        -- 0x0005599c ADDI
        S.R15 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x000559a0 ADD
        S.R25 = BitAnd((S.R25 + S.R15), 0xFFFFFFFF)
        -- 0x000559a4 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000559a8 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000559ac ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000559b0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000559b4 SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x000559b8 JAL
        S.R1 = 0x559bc
        S.pc = 0x57f6c
        return
end
EsoDoom.AotBlockInsnCounts[0x55998] = 9

EsoDoom.AotBlocks[0x5599c] = function(S)
        -- 0x0005599c ADDI
        S.R15 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x000559a0 ADD
        S.R25 = BitAnd((S.R25 + S.R15), 0xFFFFFFFF)
        -- 0x000559a4 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000559a8 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000559ac ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000559b0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000559b4 SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x000559b8 JAL
        S.R1 = 0x559bc
        S.pc = 0x57f6c
        return
end
EsoDoom.AotBlockInsnCounts[0x5599c] = 8

EsoDoom.AotBlocks[0x559a8] = function(S)
        -- 0x000559a8 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000559ac ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000559b0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000559b4 SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x000559b8 JAL
        S.R1 = 0x559bc
        S.pc = 0x57f6c
        return
end
EsoDoom.AotBlockInsnCounts[0x559a8] = 5

EsoDoom.AotBlocks[0x559bc] = function(S)
        -- 0x000559bc ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x000559c0 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000559c4 JAL
        S.R1 = 0x559c8
        S.pc = 0x580f4
        return
end
EsoDoom.AotBlockInsnCounts[0x559bc] = 3

EsoDoom.AotBlocks[0x559c8] = function(S)
        -- 0x000559c8 LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x000559cc BGE
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x55a4c else S.pc = 0x559d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x559c8] = 2

EsoDoom.AotBlocks[0x559d0] = function(S)
        -- 0x000559d0 ADDI
        S.R14 = BitAnd((S.R0 + (57)), 0xFFFFFFFF)
        -- 0x000559d4 JAL
        S.pc = 0x559dc
        return
end
EsoDoom.AotBlockInsnCounts[0x559d0] = 2

EsoDoom.AotBlocks[0x559d8] = function(S)
        -- 0x000559d8 BEQ
        if S.R20 == S.R25 then S.pc = 0x5627c else S.pc = 0x559dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x559d8] = 1

EsoDoom.AotBlocks[0x559dc] = function(S)
        -- 0x000559dc LBU
        do local a = S.R25 + (-1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000559e0 ADDI
        S.R19 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x000559e4 ADDI
        S.R25 = BitAnd((S.R25 + (-1)), 0xFFFFFFFF)
        -- 0x000559e8 BEQ
        if S.R15 == S.R14 then S.pc = 0x559d8 else S.pc = 0x559ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x559dc] = 4

EsoDoom.AotBlocks[0x559ec] = function(S)
        -- 0x000559ec ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000559f0 SB
        do local a = S.R25 + (0)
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
        -- 0x000559f4 ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x000559f8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000559fc SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x00055a00 JAL
        S.R1 = 0x55a04
        S.pc = 0x575ec
        return
end
EsoDoom.AotBlockInsnCounts[0x559ec] = 6

EsoDoom.AotBlocks[0x559f4] = function(S)
        -- 0x000559f4 ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x000559f8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000559fc SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x00055a00 JAL
        S.R1 = 0x55a04
        S.pc = 0x575ec
        return
end
EsoDoom.AotBlockInsnCounts[0x559f4] = 4

EsoDoom.AotBlocks[0x55a04] = function(S)
        -- 0x00055a04 BEQ
        if S.R21 == S.R0 then S.pc = 0x5578c else S.pc = 0x55a08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55a04] = 1

EsoDoom.AotBlocks[0x55a08] = function(S)
        -- 0x00055a08 LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x00055a0c BEQ
        if S.R13 == S.R0 then S.pc = 0x55780 else S.pc = 0x55a10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55a08] = 2

EsoDoom.AotBlocks[0x55a10] = function(S)
        -- 0x00055a10 BEQ
        if S.R13 == S.R21 then S.pc = 0x55780 else S.pc = 0x55a14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55a10] = 1

EsoDoom.AotBlocks[0x55a14] = function(S)
        -- 0x00055a14 ADDI
        S.R11 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00055a18 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055a1c JAL
        S.R1 = 0x55a20
        S.pc = 0x575ec
        return
end
EsoDoom.AotBlockInsnCounts[0x55a14] = 3

EsoDoom.AotBlocks[0x55a20] = function(S)
        -- 0x00055a20 JAL
        S.pc = 0x55780
        return
end
EsoDoom.AotBlockInsnCounts[0x55a20] = 1

EsoDoom.AotBlocks[0x55a24] = function(S)
        -- 0x00055a24 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00055a28 BNE
        if S.R15 ~= S.R0 then S.pc = 0x55fa4 else S.pc = 0x55a2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55a24] = 2

EsoDoom.AotBlocks[0x55a2c] = function(S)
        -- 0x00055a2c ADDI
        S.R18 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x00055a30 JAL
        S.pc = 0x55950
        return
end
EsoDoom.AotBlockInsnCounts[0x55a2c] = 2

EsoDoom.AotBlocks[0x55a34] = function(S)
        -- 0x00055a34 ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055a38 ADDI
        S.R26 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00055a3c JAL
        S.pc = 0x553d4
        return
end
EsoDoom.AotBlockInsnCounts[0x55a34] = 3

EsoDoom.AotBlocks[0x55a40] = function(S)
        -- 0x00055a40 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055a44 ADDI
        S.R26 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055a48 JAL
        S.pc = 0x553d4
        return
end
EsoDoom.AotBlockInsnCounts[0x55a40] = 3

EsoDoom.AotBlocks[0x55a4c] = function(S)
        -- 0x00055a4c BNE
        if S.R10 ~= S.R0 then S.pc = 0x55a58 else S.pc = 0x55a50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55a4c] = 1

EsoDoom.AotBlocks[0x55a50] = function(S)
        -- 0x00055a50 ANDI
        S.R23 = EsoDoom.BitAnd(S.R23, 0x1)
        -- 0x00055a54 BNE
        if S.R23 ~= S.R0 then S.pc = 0x559d0 else S.pc = 0x55a58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55a50] = 2

EsoDoom.AotBlocks[0x55a58] = function(S)
        -- 0x00055a58 ADDI
        S.R14 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x00055a5c ADDI
        S.R19 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00055a60 LBU
        do local a = S.R25 + (-1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00055a64 ADDI
        S.R25 = BitAnd((S.R25 + (-1)), 0xFFFFFFFF)
        -- 0x00055a68 BEQ
        if S.R15 == S.R14 then S.pc = 0x55a5c else S.pc = 0x55a6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55a58] = 5

EsoDoom.AotBlocks[0x55a5c] = function(S)
        -- 0x00055a5c ADDI
        S.R19 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00055a60 LBU
        do local a = S.R25 + (-1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00055a64 ADDI
        S.R25 = BitAnd((S.R25 + (-1)), 0xFFFFFFFF)
        -- 0x00055a68 BEQ
        if S.R15 == S.R14 then S.pc = 0x55a5c else S.pc = 0x55a6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55a5c] = 4

EsoDoom.AotBlocks[0x55a6c] = function(S)
        -- 0x00055a6c JAL
        S.pc = 0x559f4
        return
end
EsoDoom.AotBlockInsnCounts[0x55a6c] = 1

EsoDoom.AotBlocks[0x55a70] = function(S)
        -- 0x00055a70 LW
        S.R22 = S.mem[(S.R2 + (96))] or 0
        -- 0x00055a74 LW
        S.R25 = S.mem[(S.R2 + (84))] or 0
        -- 0x00055a78 LW
        S.R26 = S.mem[(S.R2 + (80))] or 0
        -- 0x00055a7c JAL
        S.pc = 0x55250
        return
end
EsoDoom.AotBlockInsnCounts[0x55a70] = 4

EsoDoom.AotBlocks[0x55a80] = function(S)
        -- 0x00055a80 OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 13)
        -- 0x00055a84 LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x00055a88 BEQ
        if S.R15 == S.R0 then S.pc = 0x55a9c else S.pc = 0x55a8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55a80] = 3

EsoDoom.AotBlocks[0x55a84] = function(S)
        -- 0x00055a84 LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x00055a88 BEQ
        if S.R15 == S.R0 then S.pc = 0x55a9c else S.pc = 0x55a8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55a84] = 2

EsoDoom.AotBlocks[0x55a8c] = function(S)
        -- 0x00055a8c AUIPC
        S.R15 = 0x491a8c
        -- 0x00055a90 FLD
        S.fpu.fld(11, S.R15 + (-1500))
        -- 0x00055a94 OP_FP
        S.fpu.op_fp(15, 1, 15, 11, 81)
        -- 0x00055a98 BNE
        if S.R15 ~= S.R0 then S.pc = 0x561a4 else S.pc = 0x55a9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55a8c] = 4

EsoDoom.AotBlocks[0x55a9c] = function(S)
        -- 0x00055a9c OP_FP
        S.fpu.op_fp(14, 0, 13, 0, 105)
        -- 0x00055aa0 AUIPC
        S.R15 = 0x491aa0
        -- 0x00055aa4 FLD
        S.fpu.fld(13, S.R15 + (-1384))
        -- 0x00055aa8 LUI
        S.R13 = 0xfcc00000
        -- 0x00055aac FMADD
        S.fpu.fmadd(14, 7, 14, 15, 1, 13)
        -- 0x00055ab0 FSD
        S.fpu.fsd(14, S.R2 + (40))
        -- 0x00055ab4 LW
        S.R14 = S.mem[(S.R2 + (40))] or 0
        -- 0x00055ab8 LW
        S.R15 = S.mem[(S.R2 + (44))] or 0
        -- 0x00055abc ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00055ac0 ADD
        S.R11 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00055ac4 BEQ
        if S.R19 == S.R0 then S.pc = 0x55bcc else S.pc = 0x55ac8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55a9c] = 11

EsoDoom.AotBlocks[0x55ac8] = function(S)
        -- 0x00055ac8 ADDI
        S.R17 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00055acc ADDI
        S.R6 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00055ad0 OP_FP
        S.fpu.op_fp(14, 1, 15, 0, 97)
        -- 0x00055ad4 SLLI
        S.R15 = BitAnd((S.R6 * 8), 0xFFFFFFFF)
        -- 0x00055ad8 AUIPC
        S.R12 = 0x47cad8
        -- 0x00055adc ADDI
        S.R12 = BitAnd((S.R12 + (-400)), 0xFFFFFFFF)
        -- 0x00055ae0 OP_FP
        S.fpu.op_fp(14, 0, 14, 0, 105)
        -- 0x00055ae4 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00055ae8 FLD
        S.fpu.fld(13, S.R15 + (-8))
        -- 0x00055aec OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 5)
        -- 0x00055af0 ADDI
        S.R14 = BitAnd((S.R14 + (48)), 0xFFFFFFFF)
        -- 0x00055af4 ADDI
        S.R15 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x00055af8 BEQ
        if S.R26 == S.R0 then S.pc = 0x55e90 else S.pc = 0x55afc end
        return
end
EsoDoom.AotBlockInsnCounts[0x55ac8] = 13

EsoDoom.AotBlocks[0x55ad0] = function(S)
        -- 0x00055ad0 OP_FP
        S.fpu.op_fp(14, 1, 15, 0, 97)
        -- 0x00055ad4 SLLI
        S.R15 = BitAnd((S.R6 * 8), 0xFFFFFFFF)
        -- 0x00055ad8 AUIPC
        S.R12 = 0x47cad8
        -- 0x00055adc ADDI
        S.R12 = BitAnd((S.R12 + (-400)), 0xFFFFFFFF)
        -- 0x00055ae0 OP_FP
        S.fpu.op_fp(14, 0, 14, 0, 105)
        -- 0x00055ae4 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00055ae8 FLD
        S.fpu.fld(13, S.R15 + (-8))
        -- 0x00055aec OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 5)
        -- 0x00055af0 ADDI
        S.R14 = BitAnd((S.R14 + (48)), 0xFFFFFFFF)
        -- 0x00055af4 ADDI
        S.R15 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x00055af8 BEQ
        if S.R26 == S.R0 then S.pc = 0x55e90 else S.pc = 0x55afc end
        return
end
EsoDoom.AotBlockInsnCounts[0x55ad0] = 11

EsoDoom.AotBlocks[0x55afc] = function(S)
        -- 0x00055afc AUIPC
        S.R13 = 0x491afc
        -- 0x00055b00 FLD
        S.fpu.fld(14, S.R13 + (-1620))
        -- 0x00055b04 SW
        S.mem[(S.R2 + (40))] = S.R10
        -- 0x00055b08 SW
        S.mem[(S.R2 + (44))] = S.R11
        -- 0x00055b0c OP_FP
        S.fpu.op_fp(14, 7, 14, 13, 13)
        -- 0x00055b10 FLD
        S.fpu.fld(13, S.R2 + (40))
        -- 0x00055b14 SB
        do local a = S.R20 + (0)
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
        -- 0x00055b18 OP_FP
        S.fpu.op_fp(14, 7, 14, 13, 5)
        -- 0x00055b1c OP_FP
        S.fpu.op_fp(14, 1, 15, 14, 81)
        -- 0x00055b20 BNE
        if S.R14 ~= S.R0 then S.pc = 0x562bc else S.pc = 0x55b24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55afc] = 10

EsoDoom.AotBlocks[0x55b24] = function(S)
        -- 0x00055b24 AUIPC
        S.R14 = 0x491b24
        -- 0x00055b28 FLD
        S.fpu.fld(11, S.R14 + (-1652))
        -- 0x00055b2c AUIPC
        S.R14 = 0x491b2c
        -- 0x00055b30 FLD
        S.fpu.fld(12, S.R14 + (-1532))
        -- 0x00055b34 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055b38 JAL
        S.pc = 0x55b6c
        return
end
EsoDoom.AotBlockInsnCounts[0x55b24] = 6

EsoDoom.AotBlocks[0x55b3c] = function(S)
        -- 0x00055b3c ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00055b40 BGE
        do local a = S.R13; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x55cd8 else S.pc = 0x55b44 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55b3c] = 2

EsoDoom.AotBlocks[0x55b44] = function(S)
        -- 0x00055b44 OP_FP
        S.fpu.op_fp(15, 7, 15, 12, 9)
        -- 0x00055b48 OP_FP
        S.fpu.op_fp(14, 7, 14, 12, 9)
        -- 0x00055b4c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00055b50 OP_FP
        S.fpu.op_fp(14, 1, 15, 0, 97)
        -- 0x00055b54 OP_FP
        S.fpu.op_fp(13, 0, 14, 0, 105)
        -- 0x00055b58 ADDI
        S.R14 = BitAnd((S.R14 + (48)), 0xFFFFFFFF)
        -- 0x00055b5c SB
        do local a = S.R15 + (-1)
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
        -- 0x00055b60 OP_FP
        S.fpu.op_fp(15, 7, 15, 13, 5)
        -- 0x00055b64 OP_FP
        S.fpu.op_fp(14, 1, 15, 14, 81)
        -- 0x00055b68 BNE
        if S.R14 ~= S.R0 then S.pc = 0x562bc else S.pc = 0x55b6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55b44] = 10

EsoDoom.AotBlocks[0x55b6c] = function(S)
        -- 0x00055b6c OP_FP
        S.fpu.op_fp(13, 7, 11, 15, 5)
        -- 0x00055b70 OP_FP
        S.fpu.op_fp(14, 1, 13, 14, 81)
        -- 0x00055b74 BEQ
        if S.R14 == S.R0 then S.pc = 0x55b3c else S.pc = 0x55b78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55b6c] = 3

EsoDoom.AotBlocks[0x55b78] = function(S)
        -- 0x00055b78 ADDI
        S.R13 = BitAnd((S.R0 + (57)), 0xFFFFFFFF)
        -- 0x00055b7c JAL
        S.pc = 0x55b84
        return
end
EsoDoom.AotBlockInsnCounts[0x55b78] = 2

EsoDoom.AotBlocks[0x55b80] = function(S)
        -- 0x00055b80 BEQ
        if S.R15 == S.R20 then S.pc = 0x562a4 else S.pc = 0x55b84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55b80] = 1

EsoDoom.AotBlocks[0x55b84] = function(S)
        -- 0x00055b84 ADDI
        S.R19 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00055b88 LBU
        do local a = S.R15 + (-1); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00055b8c ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00055b90 BEQ
        if S.R14 == S.R13 then S.pc = 0x55b80 else S.pc = 0x55b94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55b84] = 4

EsoDoom.AotBlocks[0x55b94] = function(S)
        -- 0x00055b94 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00055b98 SB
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
        -- 0x00055b9c ADDI
        S.R18 = BitAnd((S.R17 + (1)), 0xFFFFFFFF)
        -- 0x00055ba0 JAL
        S.pc = 0x5578c
        return
end
EsoDoom.AotBlockInsnCounts[0x55b94] = 4

EsoDoom.AotBlocks[0x55b9c] = function(S)
        -- 0x00055b9c ADDI
        S.R18 = BitAnd((S.R17 + (1)), 0xFFFFFFFF)
        -- 0x00055ba0 JAL
        S.pc = 0x5578c
        return
end
EsoDoom.AotBlockInsnCounts[0x55b9c] = 2

EsoDoom.AotBlocks[0x55ba4] = function(S)
        -- 0x00055ba4 OP_FP
        S.fpu.op_fp(14, 0, 13, 0, 105)
        -- 0x00055ba8 AUIPC
        S.R15 = 0x491ba8
        -- 0x00055bac FLD
        S.fpu.fld(13, S.R15 + (-1648))
        -- 0x00055bb0 LUI
        S.R13 = 0xfcc00000
        -- 0x00055bb4 FMADD
        S.fpu.fmadd(14, 7, 14, 15, 1, 13)
        -- 0x00055bb8 FSD
        S.fpu.fsd(14, S.R2 + (40))
        -- 0x00055bbc LW
        S.R14 = S.mem[(S.R2 + (40))] or 0
        -- 0x00055bc0 LW
        S.R15 = S.mem[(S.R2 + (44))] or 0
        -- 0x00055bc4 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00055bc8 ADD
        S.R11 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00055bcc AUIPC
        S.R15 = 0x491bcc
        -- 0x00055bd0 FLD
        S.fpu.fld(14, S.R15 + (-1676))
        -- 0x00055bd4 SW
        S.mem[(S.R2 + (40))] = S.R10
        -- 0x00055bd8 SW
        S.mem[(S.R2 + (44))] = S.R11
        -- 0x00055bdc OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 5)
        -- 0x00055be0 FLD
        S.fpu.fld(14, S.R2 + (40))
        -- 0x00055be4 OP_FP
        S.fpu.op_fp(15, 1, 14, 15, 81)
        -- 0x00055be8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x55d18 else S.pc = 0x55bec end
        return
end
EsoDoom.AotBlockInsnCounts[0x55ba4] = 18

EsoDoom.AotBlocks[0x55bcc] = function(S)
        -- 0x00055bcc AUIPC
        S.R15 = 0x491bcc
        -- 0x00055bd0 FLD
        S.fpu.fld(14, S.R15 + (-1676))
        -- 0x00055bd4 SW
        S.mem[(S.R2 + (40))] = S.R10
        -- 0x00055bd8 SW
        S.mem[(S.R2 + (44))] = S.R11
        -- 0x00055bdc OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 5)
        -- 0x00055be0 FLD
        S.fpu.fld(14, S.R2 + (40))
        -- 0x00055be4 OP_FP
        S.fpu.op_fp(15, 1, 14, 15, 81)
        -- 0x00055be8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x55d18 else S.pc = 0x55bec end
        return
end
EsoDoom.AotBlockInsnCounts[0x55bcc] = 8

EsoDoom.AotBlocks[0x55bec] = function(S)
        -- 0x00055bec OP_FP
        S.fpu.op_fp(14, 1, 14, 14, 17)
        -- 0x00055bf0 OP_FP
        S.fpu.op_fp(15, 1, 15, 14, 81)
        -- 0x00055bf4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x55e64 else S.pc = 0x55bf8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55bec] = 3

EsoDoom.AotBlocks[0x55bf8] = function(S)
        -- 0x00055bf8 LW
        S.R15 = S.mem[(S.R2 + (60))] or 0
        -- 0x00055bfc BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x55c10 else S.pc = 0x55c00 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55bf8] = 2

EsoDoom.AotBlocks[0x55c00] = function(S)
        -- 0x00055c00 SLTI
        do local a = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          S.R15 = (a < (15)) and 1 or 0 end
        -- 0x00055c04 AUIPC
        S.R12 = 0x47cc04
        -- 0x00055c08 ADDI
        S.R12 = BitAnd((S.R12 + (-700)), 0xFFFFFFFF)
        -- 0x00055c0c BNE
        if S.R15 ~= S.R0 then S.pc = 0x55ce8 else S.pc = 0x55c10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55c00] = 4

EsoDoom.AotBlocks[0x55c0c] = function(S)
        -- 0x00055c0c BNE
        if S.R15 ~= S.R0 then S.pc = 0x55ce8 else S.pc = 0x55c10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55c0c] = 1

EsoDoom.AotBlocks[0x55c10] = function(S)
        -- 0x00055c10 BNE
        if S.R26 ~= S.R0 then S.pc = 0x55d38 else S.pc = 0x55c14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55c10] = 1

EsoDoom.AotBlocks[0x55c14] = function(S)
        -- 0x00055c14 BEQ
        if S.R25 == S.R0 then S.pc = 0x55f24 else S.pc = 0x55c18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55c14] = 1

EsoDoom.AotBlocks[0x55c18] = function(S)
        -- 0x00055c18 BEQ
        if S.R16 == S.R0 then S.pc = 0x55f24 else S.pc = 0x55c1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55c18] = 1

EsoDoom.AotBlocks[0x55c1c] = function(S)
        -- 0x00055c1c ADDI
        S.R15 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00055c20 BGE
        do local a = S.R16; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x55c28 else S.pc = 0x55c24 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55c1c] = 2

EsoDoom.AotBlocks[0x55c24] = function(S)
        -- 0x00055c24 ADDI
        S.R15 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00055c28 SUB
        S.R14 = BitAnd((S.R25 - S.R15), 0xFFFFFFFF)
        -- 0x00055c2c SUB
        S.R16 = BitAnd((S.R16 - S.R15), 0xFFFFFFFF)
        -- 0x00055c30 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00055c34 BNE
        if S.R15 ~= S.R0 then S.pc = 0x561fc else S.pc = 0x55c38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55c24] = 5

EsoDoom.AotBlocks[0x55c28] = function(S)
        -- 0x00055c28 SUB
        S.R14 = BitAnd((S.R25 - S.R15), 0xFFFFFFFF)
        -- 0x00055c2c SUB
        S.R16 = BitAnd((S.R16 - S.R15), 0xFFFFFFFF)
        -- 0x00055c30 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00055c34 BNE
        if S.R15 ~= S.R0 then S.pc = 0x561fc else S.pc = 0x55c38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55c28] = 4

EsoDoom.AotBlocks[0x55c38] = function(S)
        -- 0x00055c38 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055c3c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055c40 SW
        S.mem[(S.R2 + (40))] = S.R16
        -- 0x00055c44 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00055c48 JAL
        S.R1 = 0x55c4c
        S.pc = 0x57a54
        return
end
EsoDoom.AotBlockInsnCounts[0x55c38] = 5

EsoDoom.AotBlocks[0x55c4c] = function(S)
        -- 0x00055c4c LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00055c50 LW
        S.R15 = S.mem[(S.R2 + (28))] or 0
        -- 0x00055c54 LW
        S.R16 = S.mem[(S.R2 + (40))] or 0
        -- 0x00055c58 ADDI
        S.R26 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00055c5c ADDI
        S.R25 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00055c60 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055c64 BNE
        if S.R15 ~= S.R0 then S.pc = 0x55c78 else S.pc = 0x55c68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55c4c] = 7

EsoDoom.AotBlocks[0x55c68] = function(S)
        -- 0x00055c68 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055c6c JAL
        S.pc = 0x556d4
        return
end
EsoDoom.AotBlockInsnCounts[0x55c68] = 2

EsoDoom.AotBlocks[0x55c70] = function(S)
        -- 0x00055c70 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055c74 SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x00055c78 LW
        S.R12 = S.mem[(S.R2 + (28))] or 0
        -- 0x00055c7c ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00055c80 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055c84 SW
        S.mem[(S.R2 + (40))] = S.R16
        -- 0x00055c88 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00055c8c JAL
        S.R1 = 0x55c90
        S.pc = 0x57e00
        return
end
EsoDoom.AotBlockInsnCounts[0x55c70] = 8

EsoDoom.AotBlocks[0x55c78] = function(S)
        -- 0x00055c78 LW
        S.R12 = S.mem[(S.R2 + (28))] or 0
        -- 0x00055c7c ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00055c80 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055c84 SW
        S.mem[(S.R2 + (40))] = S.R16
        -- 0x00055c88 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00055c8c JAL
        S.R1 = 0x55c90
        S.pc = 0x57e00
        return
end
EsoDoom.AotBlockInsnCounts[0x55c78] = 6

EsoDoom.AotBlocks[0x55c90] = function(S)
        -- 0x00055c90 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055c94 SW
        S.mem[(S.R2 + (28))] = S.R0
        -- 0x00055c98 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00055c9c LW
        S.R16 = S.mem[(S.R2 + (40))] or 0
        -- 0x00055ca0 ADDI
        S.R26 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00055ca4 BGE
        do local a = S.R15; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x56248 else S.pc = 0x55ca8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55c90] = 6

EsoDoom.AotBlocks[0x55ca8] = function(S)
        -- 0x00055ca8 LW
        S.R15 = S.mem[(S.R26 + (16))] or 0
        -- 0x00055cac SW
        S.mem[(S.R2 + (40))] = S.R16
        -- 0x00055cb0 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00055cb4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00055cb8 ADD
        S.R15 = BitAnd((S.R26 + S.R15), 0xFFFFFFFF)
        -- 0x00055cbc LW
        S.R10 = S.mem[(S.R15 + (16))] or 0
        -- 0x00055cc0 JAL
        S.R1 = 0x55cc4
        S.pc = 0x578b0
        return
end
EsoDoom.AotBlockInsnCounts[0x55ca8] = 7

EsoDoom.AotBlocks[0x55cc4] = function(S)
        -- 0x00055cc4 ADDI
        S.R15 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00055cc8 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00055ccc LW
        S.R16 = S.mem[(S.R2 + (40))] or 0
        -- 0x00055cd0 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00055cd4 JAL
        S.pc = 0x556d4
        return
end
EsoDoom.AotBlockInsnCounts[0x55cc4] = 5

EsoDoom.AotBlocks[0x55cd8] = function(S)
        -- 0x00055cd8 LW
        S.R15 = S.mem[(S.R2 + (60))] or 0
        -- 0x00055cdc BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x55d38 else S.pc = 0x55ce0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55cd8] = 2

EsoDoom.AotBlocks[0x55cdc] = function(S)
        -- 0x00055cdc BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x55d38 else S.pc = 0x55ce0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55cdc] = 1

EsoDoom.AotBlocks[0x55ce0] = function(S)
        -- 0x00055ce0 SLTI
        do local a = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          S.R15 = (a < (15)) and 1 or 0 end
        -- 0x00055ce4 BEQ
        if S.R15 == S.R0 then S.pc = 0x55d38 else S.pc = 0x55ce8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55ce0] = 2

EsoDoom.AotBlocks[0x55ce8] = function(S)
        -- 0x00055ce8 SLLI
        S.R15 = BitAnd((S.R22 * 8), 0xFFFFFFFF)
        -- 0x00055cec ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00055cf0 FLD
        S.fpu.fld(14, S.R15 + (0))
        -- 0x00055cf4 BGE
        do local a = S.R23; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x55830 else S.pc = 0x55cf8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55ce8] = 4

EsoDoom.AotBlocks[0x55cf8] = function(S)
        -- 0x00055cf8 BLT
        do local a = S.R0; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x55830 else S.pc = 0x55cfc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55cf8] = 1

EsoDoom.AotBlocks[0x55cfc] = function(S)
        -- 0x00055cfc BNE
        if S.R19 ~= S.R0 then S.pc = 0x55e64 else S.pc = 0x55d00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55cfc] = 1

EsoDoom.AotBlocks[0x55d00] = function(S)
        -- 0x00055d00 AUIPC
        S.R15 = 0x491d00
        -- 0x00055d04 FLD
        S.fpu.fld(15, S.R15 + (-1984))
        -- 0x00055d08 OP_FP
        S.fpu.op_fp(14, 7, 14, 15, 9)
        -- 0x00055d0c FLD
        S.fpu.fld(15, S.R2 + (8))
        -- 0x00055d10 OP_FP
        S.fpu.op_fp(15, 0, 15, 14, 81)
        -- 0x00055d14 BNE
        if S.R15 ~= S.R0 then S.pc = 0x55e64 else S.pc = 0x55d18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55d00] = 6

EsoDoom.AotBlocks[0x55d18] = function(S)
        -- 0x00055d18 ADDI
        S.R15 = BitAnd((S.R0 + (49)), 0xFFFFFFFF)
        -- 0x00055d1c SB
        do local a = S.R20 + (0)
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
        -- 0x00055d20 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055d24 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055d28 ADDI
        S.R19 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x00055d2c JAL
        S.R1 = 0x55d30
        S.pc = 0x575ec
        return
end
EsoDoom.AotBlockInsnCounts[0x55d18] = 6

EsoDoom.AotBlocks[0x55d30] = function(S)
        -- 0x00055d30 ADDI
        S.R18 = BitAnd((S.R22 + (2)), 0xFFFFFFFF)
        -- 0x00055d34 JAL
        S.pc = 0x5578c
        return
end
EsoDoom.AotBlockInsnCounts[0x55d30] = 2

EsoDoom.AotBlocks[0x55d38] = function(S)
        -- 0x00055d38 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00055d3c ADDI
        S.R12 = BitAnd((S.R19 + (-1)), 0xFFFFFFFF)
        -- 0x00055d40 BGE
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5643c else S.pc = 0x55d44 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55d38] = 3

EsoDoom.AotBlocks[0x55d44] = function(S)
        -- 0x00055d44 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00055d48 LW
        S.R14 = S.mem[(S.R2 + (28))] or 0
        -- 0x00055d4c ADD
        S.R16 = BitAnd((S.R16 + S.R19), 0xFFFFFFFF)
        -- 0x00055d50 SUB
        S.R15 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x00055d54 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00055d58 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055d5c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055d60 SW
        S.mem[(S.R2 + (16))] = S.R12
        -- 0x00055d64 SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x00055d68 SW
        S.mem[(S.R2 + (28))] = S.R15
        -- 0x00055d6c JAL
        S.R1 = 0x55d70
        S.pc = 0x57a54
        return
end
EsoDoom.AotBlockInsnCounts[0x55d44] = 11

EsoDoom.AotBlocks[0x55d70] = function(S)
        -- 0x00055d70 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x00055d74 LW
        S.R12 = S.mem[(S.R2 + (16))] or 0
        -- 0x00055d78 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00055d7c ADDI
        S.R14 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00055d80 BEQ
        if S.R25 == S.R0 then S.pc = 0x55da0 else S.pc = 0x55d84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55d70] = 5

EsoDoom.AotBlocks[0x55d84] = function(S)
        -- 0x00055d84 ADD
        S.R14 = BitAnd((S.R25 + S.R19), 0xFFFFFFFF)
        -- 0x00055d88 ADDI
        S.R15 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00055d8c BGE
        do local a = S.R25; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x55d94 else S.pc = 0x55d90 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55d84] = 3

EsoDoom.AotBlocks[0x55d90] = function(S)
        -- 0x00055d90 ADDI
        S.R15 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00055d94 SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00055d98 SUB
        S.R25 = BitAnd((S.R25 - S.R15), 0xFFFFFFFF)
        -- 0x00055d9c SUB
        S.R16 = BitAnd((S.R16 - S.R15), 0xFFFFFFFF)
        -- 0x00055da0 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00055da4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055da8 SW
        S.mem[(S.R2 + (16))] = S.R16
        -- 0x00055dac SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00055db0 JAL
        S.R1 = 0x55db4
        S.pc = 0x57e00
        return
end
EsoDoom.AotBlockInsnCounts[0x55d90] = 9

EsoDoom.AotBlocks[0x55d94] = function(S)
        -- 0x00055d94 SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00055d98 SUB
        S.R25 = BitAnd((S.R25 - S.R15), 0xFFFFFFFF)
        -- 0x00055d9c SUB
        S.R16 = BitAnd((S.R16 - S.R15), 0xFFFFFFFF)
        -- 0x00055da0 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00055da4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055da8 SW
        S.mem[(S.R2 + (16))] = S.R16
        -- 0x00055dac SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00055db0 JAL
        S.R1 = 0x55db4
        S.pc = 0x57e00
        return
end
EsoDoom.AotBlockInsnCounts[0x55d94] = 8

EsoDoom.AotBlocks[0x55da0] = function(S)
        -- 0x00055da0 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00055da4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055da8 SW
        S.mem[(S.R2 + (16))] = S.R16
        -- 0x00055dac SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00055db0 JAL
        S.R1 = 0x55db4
        S.pc = 0x57e00
        return
end
EsoDoom.AotBlockInsnCounts[0x55da0] = 5

EsoDoom.AotBlocks[0x55db4] = function(S)
        -- 0x00055db4 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00055db8 LW
        S.R16 = S.mem[(S.R2 + (16))] or 0
        -- 0x00055dbc ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00055dc0 JAL
        S.pc = 0x55670
        return
end
EsoDoom.AotBlockInsnCounts[0x55db4] = 4

EsoDoom.AotBlocks[0x55dc4] = function(S)
        -- 0x00055dc4 ADDI
        S.R15 = BitAnd((S.R0 + (28)), 0xFFFFFFFF)
        -- 0x00055dc8 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00055dcc ADD
        S.R25 = BitAnd((S.R25 + S.R15), 0xFFFFFFFF)
        -- 0x00055dd0 ADD
        S.R16 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x00055dd4 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x55700 else S.pc = 0x55dd8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55dc4] = 5

EsoDoom.AotBlocks[0x55dc8] = function(S)
        -- 0x00055dc8 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00055dcc ADD
        S.R25 = BitAnd((S.R25 + S.R15), 0xFFFFFFFF)
        -- 0x00055dd0 ADD
        S.R16 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x00055dd4 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x55700 else S.pc = 0x55dd8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55dc8] = 4

EsoDoom.AotBlocks[0x55dd8] = function(S)
        -- 0x00055dd8 JAL
        S.pc = 0x558cc
        return
end
EsoDoom.AotBlockInsnCounts[0x55dd8] = 1

EsoDoom.AotBlocks[0x55ddc] = function(S)
        -- 0x00055ddc BEQ
        if S.R22 == S.R0 then S.pc = 0x56180 else S.pc = 0x55de0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55ddc] = 1

EsoDoom.AotBlocks[0x55de0] = function(S)
        -- 0x00055de0 SUB
        S.R15 = BitAnd((S.R0 - S.R22), 0xFFFFFFFF)
        -- 0x00055de4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x00055de8 SLLI
        S.R14 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x00055dec AUIPC
        S.R12 = 0x47cdec
        -- 0x00055df0 ADDI
        S.R12 = BitAnd((S.R12 + (-1188)), 0xFFFFFFFF)
        -- 0x00055df4 ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x00055df8 FLD
        S.fpu.fld(15, S.R14 + (0))
        -- 0x00055dfc FLD
        S.fpu.fld(14, S.R2 + (8))
        -- 0x00055e00 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 4), 0xFFFFFFFF)
        -- 0x00055e04 OP_FP
        S.fpu.op_fp(15, 7, 14, 15, 9)
        -- 0x00055e08 BEQ
        if S.R15 == S.R0 then S.pc = 0x56428 else S.pc = 0x55e0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55de0] = 11

EsoDoom.AotBlocks[0x55e0c] = function(S)
        -- 0x00055e0c AUIPC
        S.R14 = 0x47ce0c
        -- 0x00055e10 ADDI
        S.R14 = BitAnd((S.R14 + (-1260)), 0xFFFFFFFF)
        -- 0x00055e14 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00055e18 JAL
        S.pc = 0x55e24
        return
end
EsoDoom.AotBlockInsnCounts[0x55e0c] = 4

EsoDoom.AotBlocks[0x55e1c] = function(S)
        -- 0x00055e1c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00055e20 ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x00055e24 ANDI
        S.R12 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00055e28 BNE
        if S.R12 ~= S.R0 then S.pc = 0x55e3c else S.pc = 0x55e2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55e1c] = 4

EsoDoom.AotBlocks[0x55e24] = function(S)
        -- 0x00055e24 ANDI
        S.R12 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00055e28 BNE
        if S.R12 ~= S.R0 then S.pc = 0x55e3c else S.pc = 0x55e2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55e24] = 2

EsoDoom.AotBlocks[0x55e2c] = function(S)
        -- 0x00055e2c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00055e30 ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x00055e34 ANDI
        S.R12 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00055e38 BEQ
        if S.R12 == S.R0 then S.pc = 0x55e1c else S.pc = 0x55e3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55e2c] = 4

EsoDoom.AotBlocks[0x55e34] = function(S)
        -- 0x00055e34 ANDI
        S.R12 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00055e38 BEQ
        if S.R12 == S.R0 then S.pc = 0x55e1c else S.pc = 0x55e3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55e34] = 2

EsoDoom.AotBlocks[0x55e3c] = function(S)
        -- 0x00055e3c FLD
        S.fpu.fld(14, S.R14 + (0))
        -- 0x00055e40 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00055e44 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00055e48 OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 9)
        -- 0x00055e4c BEQ
        if S.R15 == S.R0 then S.pc = 0x55a84 else S.pc = 0x55e50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55e3c] = 5

EsoDoom.AotBlocks[0x55e50] = function(S)
        -- 0x00055e50 ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x00055e54 JAL
        S.pc = 0x55e34
        return
end
EsoDoom.AotBlockInsnCounts[0x55e50] = 2

EsoDoom.AotBlocks[0x55e58] = function(S)
        -- 0x00055e58 XORI
        S.R18 = BitAnd(EsoDoom.BitXor(S.R23, 0xffffffff), 0xFFFFFFFF)
        -- 0x00055e5c ADDI
        S.R19 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00055e60 JAL
        S.pc = 0x5576c
        return
end
EsoDoom.AotBlockInsnCounts[0x55e58] = 3

EsoDoom.AotBlocks[0x55e64] = function(S)
        -- 0x00055e64 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055e68 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055e6c JAL
        S.R1 = 0x55e70
        S.pc = 0x575ec
        return
end
EsoDoom.AotBlockInsnCounts[0x55e64] = 3

EsoDoom.AotBlocks[0x55e70] = function(S)
        -- 0x00055e70 SUB
        S.R18 = BitAnd((S.R0 - S.R23), 0xFFFFFFFF)
        -- 0x00055e74 ADDI
        S.R19 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00055e78 JAL
        S.pc = 0x5578c
        return
end
EsoDoom.AotBlockInsnCounts[0x55e70] = 3

EsoDoom.AotBlocks[0x55e7c] = function(S)
        -- 0x00055e7c FLD
        S.fpu.fld(15, S.R2 + (8))
        -- 0x00055e80 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00055e84 JAL
        S.pc = 0x55480
        return
end
EsoDoom.AotBlockInsnCounts[0x55e7c] = 3

EsoDoom.AotBlocks[0x55e88] = function(S)
        -- 0x00055e88 SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x00055e8c JAL
        S.pc = 0x556d4
        return
end
EsoDoom.AotBlockInsnCounts[0x55e88] = 2

EsoDoom.AotBlocks[0x55e90] = function(S)
        -- 0x00055e90 SW
        S.mem[(S.R2 + (40))] = S.R10
        -- 0x00055e94 SW
        S.mem[(S.R2 + (44))] = S.R11
        -- 0x00055e98 FLD
        S.fpu.fld(14, S.R2 + (40))
        -- 0x00055e9c SB
        do local a = S.R20 + (0)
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
        -- 0x00055ea0 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055ea4 OP_FP
        S.fpu.op_fp(12, 7, 13, 14, 9)
        -- 0x00055ea8 BEQ
        if S.R6 == S.R14 then S.pc = 0x563d8 else S.pc = 0x55eac end
        return
end
EsoDoom.AotBlockInsnCounts[0x55e90] = 7

EsoDoom.AotBlocks[0x55eac] = function(S)
        -- 0x00055eac AUIPC
        S.R14 = 0x490eac
        -- 0x00055eb0 FLD
        S.fpu.fld(13, S.R14 + (1668))
        -- 0x00055eb4 ADD
        S.R11 = BitAnd((S.R20 + S.R6), 0xFFFFFFFF)
        -- 0x00055eb8 ADDI
        S.R13 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00055ebc OP_FP
        S.fpu.op_fp(15, 7, 15, 13, 9)
        -- 0x00055ec0 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00055ec4 OP_FP
        S.fpu.op_fp(14, 1, 15, 0, 97)
        -- 0x00055ec8 OP_FP
        S.fpu.op_fp(14, 0, 14, 0, 105)
        -- 0x00055ecc ADDI
        S.R14 = BitAnd((S.R14 + (48)), 0xFFFFFFFF)
        -- 0x00055ed0 SB
        do local a = S.R13 + (-1)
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
        -- 0x00055ed4 OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 5)
        -- 0x00055ed8 BNE
        if S.R11 ~= S.R13 then S.pc = 0x55ebc else S.pc = 0x55edc end
        return
end
EsoDoom.AotBlockInsnCounts[0x55eac] = 12

EsoDoom.AotBlocks[0x55ebc] = function(S)
        -- 0x00055ebc OP_FP
        S.fpu.op_fp(15, 7, 15, 13, 9)
        -- 0x00055ec0 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00055ec4 OP_FP
        S.fpu.op_fp(14, 1, 15, 0, 97)
        -- 0x00055ec8 OP_FP
        S.fpu.op_fp(14, 0, 14, 0, 105)
        -- 0x00055ecc ADDI
        S.R14 = BitAnd((S.R14 + (48)), 0xFFFFFFFF)
        -- 0x00055ed0 SB
        do local a = S.R13 + (-1)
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
        -- 0x00055ed4 OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 5)
        -- 0x00055ed8 BNE
        if S.R11 ~= S.R13 then S.pc = 0x55ebc else S.pc = 0x55edc end
        return
end
EsoDoom.AotBlockInsnCounts[0x55ebc] = 8

EsoDoom.AotBlocks[0x55edc] = function(S)
        -- 0x00055edc ADDI
        S.R14 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00055ee0 ADD
        S.R14 = BitAnd((S.R14 + S.R6), 0xFFFFFFFF)
        -- 0x00055ee4 AUIPC
        S.R13 = 0x490ee4
        -- 0x00055ee8 FLD
        S.fpu.fld(14, S.R13 + (1476))
        -- 0x00055eec OP_FP
        S.fpu.op_fp(13, 7, 12, 14, 1)
        -- 0x00055ef0 OP_FP
        S.fpu.op_fp(13, 1, 13, 15, 81)
        -- 0x00055ef4 BNE
        if S.R13 ~= S.R0 then S.pc = 0x562c8 else S.pc = 0x55ef8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55edc] = 7

EsoDoom.AotBlocks[0x55ee4] = function(S)
        -- 0x00055ee4 AUIPC
        S.R13 = 0x490ee4
        -- 0x00055ee8 FLD
        S.fpu.fld(14, S.R13 + (1476))
        -- 0x00055eec OP_FP
        S.fpu.op_fp(13, 7, 12, 14, 1)
        -- 0x00055ef0 OP_FP
        S.fpu.op_fp(13, 1, 13, 15, 81)
        -- 0x00055ef4 BNE
        if S.R13 ~= S.R0 then S.pc = 0x562c8 else S.pc = 0x55ef8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55ee4] = 5

EsoDoom.AotBlocks[0x55ef8] = function(S)
        -- 0x00055ef8 OP_FP
        S.fpu.op_fp(14, 7, 14, 12, 5)
        -- 0x00055efc OP_FP
        S.fpu.op_fp(13, 1, 15, 14, 81)
        -- 0x00055f00 BNE
        if S.R13 ~= S.R0 then S.pc = 0x56374 else S.pc = 0x55f04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55ef8] = 3

EsoDoom.AotBlocks[0x55f04] = function(S)
        -- 0x00055f04 LW
        S.R14 = S.mem[(S.R2 + (60))] or 0
        -- 0x00055f08 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x55c14 else S.pc = 0x55f0c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55f04] = 2

EsoDoom.AotBlocks[0x55f0c] = function(S)
        -- 0x00055f0c SLTI
        do local a = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          S.R14 = (a < (15)) and 1 or 0 end
        -- 0x00055f10 BEQ
        if S.R14 == S.R0 then S.pc = 0x55c14 else S.pc = 0x55f14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55f0c] = 2

EsoDoom.AotBlocks[0x55f14] = function(S)
        -- 0x00055f14 SLLI
        S.R14 = BitAnd((S.R22 * 8), 0xFFFFFFFF)
        -- 0x00055f18 ADD
        S.R12 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x00055f1c FLD
        S.fpu.fld(14, S.R12 + (0))
        -- 0x00055f20 JAL
        S.pc = 0x55834
        return
end
EsoDoom.AotBlockInsnCounts[0x55f14] = 4

EsoDoom.AotBlocks[0x55f24] = function(S)
        -- 0x00055f24 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00055f28 BNE
        if S.R15 ~= S.R0 then S.pc = 0x56200 else S.pc = 0x55f2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55f24] = 2

EsoDoom.AotBlocks[0x55f2c] = function(S)
        -- 0x00055f2c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055f30 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055f34 SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x00055f38 JAL
        S.R1 = 0x55f3c
        S.pc = 0x57a54
        return
end
EsoDoom.AotBlockInsnCounts[0x55f2c] = 4

EsoDoom.AotBlocks[0x55f3c] = function(S)
        -- 0x00055f3c LW
        S.R15 = S.mem[(S.R2 + (28))] or 0
        -- 0x00055f40 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x00055f44 ADDI
        S.R26 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00055f48 ADDI
        S.R14 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00055f4c ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055f50 BNE
        if S.R15 ~= S.R0 then S.pc = 0x55c78 else S.pc = 0x55f54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55f3c] = 6

EsoDoom.AotBlocks[0x55f54] = function(S)
        -- 0x00055f54 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055f58 JAL
        S.pc = 0x556d4
        return
end
EsoDoom.AotBlockInsnCounts[0x55f54] = 2

EsoDoom.AotBlocks[0x55f5c] = function(S)
        -- 0x00055f5c ADDI
        S.R13 = BitAnd((S.R0 + (28)), 0xFFFFFFFF)
        -- 0x00055f60 BEQ
        if S.R15 == S.R13 then S.pc = 0x556fc else S.pc = 0x55f64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55f5c] = 2

EsoDoom.AotBlocks[0x55f64] = function(S)
        -- 0x00055f64 ADDI
        S.R13 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00055f68 SUB
        S.R15 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x00055f6c JAL
        S.pc = 0x55dc8
        return
end
EsoDoom.AotBlockInsnCounts[0x55f64] = 3

EsoDoom.AotBlocks[0x55f70] = function(S)
        -- 0x00055f70 ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055f74 ADDI
        S.R26 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055f78 BGE
        do local a = S.R0; local b = S.R23
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x55f8c else S.pc = 0x55f7c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55f70] = 3

EsoDoom.AotBlocks[0x55f74] = function(S)
        -- 0x00055f74 ADDI
        S.R26 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055f78 BGE
        do local a = S.R0; local b = S.R23
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x55f8c else S.pc = 0x55f7c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55f74] = 2

EsoDoom.AotBlocks[0x55f78] = function(S)
        -- 0x00055f78 BGE
        do local a = S.R0; local b = S.R23
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x55f8c else S.pc = 0x55f7c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55f78] = 1

EsoDoom.AotBlocks[0x55f7c] = function(S)
        -- 0x00055f7c SW
        S.mem[(S.R2 + (36))] = S.R23
        -- 0x00055f80 ADDI
        S.R19 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00055f84 ADDI
        S.R12 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00055f88 JAL
        S.pc = 0x553ec
        return
end
EsoDoom.AotBlockInsnCounts[0x55f7c] = 4

EsoDoom.AotBlocks[0x55f8c] = function(S)
        -- 0x00055f8c ADDI
        S.R23 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055f90 SW
        S.mem[(S.R2 + (36))] = S.R23
        -- 0x00055f94 SW
        S.mem[(S.R8 + (60))] = S.R0
        -- 0x00055f98 ADDI
        S.R19 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00055f9c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055fa0 JAL
        S.pc = 0x55418
        return
end
EsoDoom.AotBlockInsnCounts[0x55f8c] = 6

EsoDoom.AotBlocks[0x55fa4] = function(S)
        -- 0x00055fa4 SW
        S.mem[(S.R2 + (76))] = S.R27
        -- 0x00055fa8 BGE
        do local a = S.R0; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x55fc0 else S.pc = 0x55fac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55fa4] = 2

EsoDoom.AotBlocks[0x55fa8] = function(S)
        -- 0x00055fa8 BGE
        do local a = S.R0; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x55fc0 else S.pc = 0x55fac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55fa8] = 1

EsoDoom.AotBlocks[0x55fac] = function(S)
        -- 0x00055fac ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00055fb0 ADDI
        S.R12 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00055fb4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055fb8 JAL
        S.R1 = 0x55fbc
        S.pc = 0x57f6c
        return
end
EsoDoom.AotBlockInsnCounts[0x55fac] = 4

EsoDoom.AotBlocks[0x55fbc] = function(S)
        -- 0x00055fbc ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00055fc0 LW
        S.R15 = S.mem[(S.R2 + (28))] or 0
        -- 0x00055fc4 ADDI
        S.R27 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00055fc8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x562d0 else S.pc = 0x55fcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x55fbc] = 4

EsoDoom.AotBlocks[0x55fc0] = function(S)
        -- 0x00055fc0 LW
        S.R15 = S.mem[(S.R2 + (28))] or 0
        -- 0x00055fc4 ADDI
        S.R27 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00055fc8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x562d0 else S.pc = 0x55fcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x55fc0] = 3

EsoDoom.AotBlocks[0x55fcc] = function(S)
        -- 0x00055fcc ADDI
        S.R15 = BitAnd((S.R20 + (-1)), 0xFFFFFFFF)
        -- 0x00055fd0 ADD
        S.R15 = BitAnd((S.R15 + S.R19), 0xFFFFFFFF)
        -- 0x00055fd4 SW
        S.mem[(S.R2 + (28))] = S.R15
        -- 0x00055fd8 LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x00055fdc ADDI
        S.R19 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00055fe0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00055fe4 SW
        S.mem[(S.R2 + (36))] = S.R15
        -- 0x00055fe8 ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00055fec ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00055ff0 JAL
        S.R1 = 0x55ff4
        S.pc = 0x54f08
        return
end
EsoDoom.AotBlockInsnCounts[0x55fcc] = 10

EsoDoom.AotBlocks[0x55fe8] = function(S)
        -- 0x00055fe8 ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00055fec ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00055ff0 JAL
        S.R1 = 0x55ff4
        S.pc = 0x54f08
        return
end
EsoDoom.AotBlockInsnCounts[0x55fe8] = 3

EsoDoom.AotBlocks[0x55ff4] = function(S)
        -- 0x00055ff4 SW
        S.mem[(S.R2 + (32))] = S.R10
        -- 0x00055ff8 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00055ffc ADDI
        S.R23 = BitAnd((S.R10 + (48)), 0xFFFFFFFF)
        -- 0x00056000 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00056004 JAL
        S.R1 = 0x56008
        S.pc = 0x580f4
        return
end
EsoDoom.AotBlockInsnCounts[0x55ff4] = 5

EsoDoom.AotBlocks[0x56004] = function(S)
        -- 0x00056004 JAL
        S.R1 = 0x56008
        S.pc = 0x580f4
        return
end
EsoDoom.AotBlockInsnCounts[0x56004] = 1

EsoDoom.AotBlocks[0x56008] = function(S)
        -- 0x00056008 ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x0005600c ADDI
        S.R25 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00056010 ADDI
        S.R12 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00056014 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056018 JAL
        S.R1 = 0x5601c
        S.pc = 0x5814c
        return
end
EsoDoom.AotBlockInsnCounts[0x56008] = 5

EsoDoom.AotBlocks[0x5601c] = function(S)
        -- 0x0005601c LW
        S.R15 = S.mem[(S.R10 + (12))] or 0
        -- 0x00056020 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00056024 BNE
        if S.R15 ~= S.R0 then S.pc = 0x560c0 else S.pc = 0x56028 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5601c] = 3

EsoDoom.AotBlocks[0x56028] = function(S)
        -- 0x00056028 SW
        S.mem[(S.R2 + (16))] = S.R10
        -- 0x0005602c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00056030 JAL
        S.R1 = 0x56034
        S.pc = 0x580f4
        return
end
EsoDoom.AotBlockInsnCounts[0x56028] = 3

EsoDoom.AotBlocks[0x56034] = function(S)
        -- 0x00056034 LW
        S.R11 = S.mem[(S.R2 + (16))] or 0
        -- 0x00056038 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x0005603c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056040 JAL
        S.R1 = 0x56044
        S.pc = 0x575ec
        return
end
EsoDoom.AotBlockInsnCounts[0x56034] = 4

EsoDoom.AotBlocks[0x56044] = function(S)
        -- 0x00056044 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00056048 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R15, S.R18), 0xFFFFFFFF)
        -- 0x0005604c BNE
        if S.R14 ~= S.R0 then S.pc = 0x56140 else S.pc = 0x56050 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56044] = 3

EsoDoom.AotBlocks[0x56050] = function(S)
        -- 0x00056050 LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x00056054 BEQ
        if S.R15 == S.R0 then S.pc = 0x563c8 else S.pc = 0x56058 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56050] = 2

EsoDoom.AotBlocks[0x56058] = function(S)
        -- 0x00056058 BLT
        do local a = S.R25; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x56110 else S.pc = 0x5605c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56058] = 1

EsoDoom.AotBlocks[0x5605c] = function(S)
        -- 0x0005605c LW
        S.R15 = S.mem[(S.R2 + (28))] or 0
        -- 0x00056060 SB
        do local a = S.R19 + (0)
          local v = S.R23; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x00056064 ADDI
        S.R25 = BitAnd((S.R19 + (1)), 0xFFFFFFFF)
        -- 0x00056068 BEQ
        if S.R15 == S.R19 then S.pc = 0x56360 else S.pc = 0x5606c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5605c] = 4

EsoDoom.AotBlocks[0x5606c] = function(S)
        -- 0x0005606c ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00056070 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056074 ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00056078 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005607c JAL
        S.R1 = 0x56080
        S.pc = 0x57610
        return
end
EsoDoom.AotBlockInsnCounts[0x5606c] = 5

EsoDoom.AotBlocks[0x56080] = function(S)
        -- 0x00056080 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00056084 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00056088 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005608c ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00056090 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056094 BEQ
        if S.R21 == S.R27 then S.pc = 0x5612c else S.pc = 0x56098 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56080] = 6

EsoDoom.AotBlocks[0x56098] = function(S)
        -- 0x00056098 JAL
        S.R1 = 0x5609c
        S.pc = 0x57610
        return
end
EsoDoom.AotBlockInsnCounts[0x56098] = 1

EsoDoom.AotBlocks[0x5609c] = function(S)
        -- 0x0005609c ADDI
        S.R11 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x000560a0 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000560a4 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000560a8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000560ac ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x000560b0 JAL
        S.R1 = 0x560b4
        S.pc = 0x57610
        return
end
EsoDoom.AotBlockInsnCounts[0x5609c] = 6

EsoDoom.AotBlocks[0x560a0] = function(S)
        -- 0x000560a0 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000560a4 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000560a8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000560ac ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x000560b0 JAL
        S.R1 = 0x560b4
        S.pc = 0x57610
        return
end
EsoDoom.AotBlockInsnCounts[0x560a0] = 5

EsoDoom.AotBlocks[0x560b4] = function(S)
        -- 0x000560b4 ADDI
        S.R27 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000560b8 ADDI
        S.R19 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x000560bc JAL
        S.pc = 0x55fe8
        return
end
EsoDoom.AotBlockInsnCounts[0x560b4] = 3

EsoDoom.AotBlocks[0x560c0] = function(S)
        -- 0x000560c0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000560c4 JAL
        S.R1 = 0x560c8
        S.pc = 0x575ec
        return
end
EsoDoom.AotBlockInsnCounts[0x560c0] = 2

EsoDoom.AotBlocks[0x560c8] = function(S)
        -- 0x000560c8 BLT
        do local a = S.R25; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x560e0 else S.pc = 0x560cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x560c8] = 1

EsoDoom.AotBlocks[0x560cc] = function(S)
        -- 0x000560cc LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x000560d0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R25, S.R18), 0xFFFFFFFF)
        -- 0x000560d4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x000560d8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x000560dc BNE
        if S.R15 ~= S.R0 then S.pc = 0x56158 else S.pc = 0x560e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x560cc] = 5

EsoDoom.AotBlocks[0x560e0] = function(S)
        -- 0x000560e0 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000560e4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000560e8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000560ec JAL
        S.R1 = 0x560f0
        S.pc = 0x57f6c
        return
end
EsoDoom.AotBlockInsnCounts[0x560e0] = 4

EsoDoom.AotBlocks[0x560f0] = function(S)
        -- 0x000560f0 ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x000560f4 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000560f8 JAL
        S.R1 = 0x560fc
        S.pc = 0x580f4
        return
end
EsoDoom.AotBlockInsnCounts[0x560f0] = 3

EsoDoom.AotBlocks[0x560fc] = function(S)
        -- 0x000560fc BGE
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x56418 else S.pc = 0x56100 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x560fc] = 1

EsoDoom.AotBlocks[0x56100] = function(S)
        -- 0x00056100 ADDI
        S.R15 = BitAnd((S.R0 + (57)), 0xFFFFFFFF)
        -- 0x00056104 BEQ
        if S.R23 == S.R15 then S.pc = 0x563a0 else S.pc = 0x56108 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56100] = 2

EsoDoom.AotBlocks[0x56108] = function(S)
        -- 0x00056108 LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005610c ADDI
        S.R23 = BitAnd((S.R15 + (49)), 0xFFFFFFFF)
        -- 0x00056110 SB
        do local a = S.R19 + (0)
          local v = S.R23; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x00056114 ADDI
        S.R13 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00056118 ADDI
        S.R19 = BitAnd((S.R19 + (1)), 0xFFFFFFFF)
        -- 0x0005611c ADDI
        S.R21 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00056120 ADDI
        S.R18 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x00056124 LW
        S.R27 = S.mem[(S.R2 + (76))] or 0
        -- 0x00056128 JAL
        S.pc = 0x559f4
        return
end
EsoDoom.AotBlockInsnCounts[0x56108] = 9

EsoDoom.AotBlocks[0x56110] = function(S)
        -- 0x00056110 SB
        do local a = S.R19 + (0)
          local v = S.R23; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x00056114 ADDI
        S.R13 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00056118 ADDI
        S.R19 = BitAnd((S.R19 + (1)), 0xFFFFFFFF)
        -- 0x0005611c ADDI
        S.R21 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00056120 ADDI
        S.R18 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x00056124 LW
        S.R27 = S.mem[(S.R2 + (76))] or 0
        -- 0x00056128 JAL
        S.pc = 0x559f4
        return
end
EsoDoom.AotBlockInsnCounts[0x56110] = 7

EsoDoom.AotBlocks[0x5612c] = function(S)
        -- 0x0005612c JAL
        S.R1 = 0x56130
        S.pc = 0x57610
        return
end
EsoDoom.AotBlockInsnCounts[0x5612c] = 1

EsoDoom.AotBlocks[0x56130] = function(S)
        -- 0x00056130 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00056134 ADDI
        S.R27 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00056138 ADDI
        S.R19 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0005613c JAL
        S.pc = 0x55fe8
        return
end
EsoDoom.AotBlockInsnCounts[0x56130] = 4

EsoDoom.AotBlocks[0x56140] = function(S)
        -- 0x00056140 BLT
        do local a = S.R25; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x563c0 else S.pc = 0x56144 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56140] = 1

EsoDoom.AotBlocks[0x56144] = function(S)
        -- 0x00056144 LW
        S.R13 = S.mem[(S.R2 + (36))] or 0
        -- 0x00056148 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R25, S.R18), 0xFFFFFFFF)
        -- 0x0005614c OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R13, S.R14), 0xFFFFFFFF)
        -- 0x00056150 BEQ
        if S.R14 == S.R0 then S.pc = 0x563c0 else S.pc = 0x56154 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56144] = 4

EsoDoom.AotBlocks[0x56154] = function(S)
        -- 0x00056154 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5605c else S.pc = 0x56158 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56154] = 1

EsoDoom.AotBlocks[0x56158] = function(S)
        -- 0x00056158 ADDI
        S.R15 = BitAnd((S.R0 + (57)), 0xFFFFFFFF)
        -- 0x0005615c BEQ
        if S.R23 == S.R15 then S.pc = 0x563a0 else S.pc = 0x56160 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56158] = 2

EsoDoom.AotBlocks[0x56160] = function(S)
        -- 0x00056160 ADDI
        S.R23 = BitAnd((S.R23 + (1)), 0xFFFFFFFF)
        -- 0x00056164 SB
        do local a = S.R19 + (0)
          local v = S.R23; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x00056168 ADDI
        S.R13 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005616c ADDI
        S.R19 = BitAnd((S.R19 + (1)), 0xFFFFFFFF)
        -- 0x00056170 ADDI
        S.R21 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00056174 ADDI
        S.R18 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x00056178 LW
        S.R27 = S.mem[(S.R2 + (76))] or 0
        -- 0x0005617c JAL
        S.pc = 0x559f4
        return
end
EsoDoom.AotBlockInsnCounts[0x56160] = 8

EsoDoom.AotBlocks[0x56180] = function(S)
        -- 0x00056180 FLD
        S.fpu.fld(15, S.R2 + (8))
        -- 0x00056184 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00056188 JAL
        S.pc = 0x55a84
        return
end
EsoDoom.AotBlockInsnCounts[0x56180] = 3

EsoDoom.AotBlocks[0x5618c] = function(S)
        -- 0x0005618c ADDI
        S.R25 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056190 SUB
        S.R25 = BitAnd((S.R25 - S.R15), 0xFFFFFFFF)
        -- 0x00056194 ADDI
        S.R16 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00056198 SW
        S.mem[(S.R2 + (28))] = S.R22
        -- 0x0005619c SW
        S.mem[(S.R2 + (32))] = S.R0
        -- 0x000561a0 JAL
        S.pc = 0x5539c
        return
end
EsoDoom.AotBlockInsnCounts[0x5618c] = 6

EsoDoom.AotBlocks[0x561a4] = function(S)
        -- 0x000561a4 BEQ
        if S.R19 == S.R0 then S.pc = 0x55ba4 else S.pc = 0x561a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x561a4] = 1

EsoDoom.AotBlocks[0x561a8] = function(S)
        -- 0x000561a8 LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x000561ac BGE
        do local a = S.R0; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x55bf8 else S.pc = 0x561b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x561a8] = 2

EsoDoom.AotBlocks[0x561b0] = function(S)
        -- 0x000561b0 AUIPC
        S.R15 = 0x4911b0
        -- 0x000561b4 FLD
        S.fpu.fld(13, S.R15 + (896))
        -- 0x000561b8 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x000561bc OP_FP
        S.fpu.op_fp(14, 0, 13, 0, 105)
        -- 0x000561c0 OP_FP
        S.fpu.op_fp(15, 7, 15, 13, 9)
        -- 0x000561c4 AUIPC
        S.R15 = 0x4911c4
        -- 0x000561c8 FLD
        S.fpu.fld(13, S.R15 + (884))
        -- 0x000561cc LUI
        S.R13 = 0xfcc00000
        -- 0x000561d0 ADDI
        S.R17 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x000561d4 FMADD
        S.fpu.fmadd(14, 7, 15, 14, 1, 13)
        -- 0x000561d8 FSD
        S.fpu.fsd(14, S.R2 + (40))
        -- 0x000561dc LW
        S.R14 = S.mem[(S.R2 + (40))] or 0
        -- 0x000561e0 LW
        S.R15 = S.mem[(S.R2 + (44))] or 0
        -- 0x000561e4 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000561e8 ADD
        S.R11 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x000561ec JAL
        S.pc = 0x55ad0
        return
end
EsoDoom.AotBlockInsnCounts[0x561b0] = 16

EsoDoom.AotBlocks[0x561e8] = function(S)
        -- 0x000561e8 ADD
        S.R11 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x000561ec JAL
        S.pc = 0x55ad0
        return
end
EsoDoom.AotBlockInsnCounts[0x561e8] = 2

EsoDoom.AotBlocks[0x561f0] = function(S)
        -- 0x000561f0 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x000561f4 BEQ
        if S.R15 == S.R0 then S.pc = 0x55670 else S.pc = 0x561f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x561f0] = 2

EsoDoom.AotBlocks[0x561f8] = function(S)
        -- 0x000561f8 JAL
        S.pc = 0x5561c
        return
end
EsoDoom.AotBlockInsnCounts[0x561f8] = 1

EsoDoom.AotBlocks[0x561fc] = function(S)
        -- 0x000561fc ADDI
        S.R25 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00056200 LW
        S.R12 = S.mem[(S.R2 + (16))] or 0
        -- 0x00056204 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00056208 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005620c SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x00056210 JAL
        S.R1 = 0x56214
        S.pc = 0x57e00
        return
end
EsoDoom.AotBlockInsnCounts[0x561fc] = 6

EsoDoom.AotBlocks[0x56200] = function(S)
        -- 0x00056200 LW
        S.R12 = S.mem[(S.R2 + (16))] or 0
        -- 0x00056204 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00056208 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005620c SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x00056210 JAL
        S.R1 = 0x56214
        S.pc = 0x57e00
        return
end
EsoDoom.AotBlockInsnCounts[0x56200] = 5

EsoDoom.AotBlocks[0x56214] = function(S)
        -- 0x00056214 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00056218 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005621c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056220 JAL
        S.R1 = 0x56224
        S.pc = 0x57a54
        return
end
EsoDoom.AotBlockInsnCounts[0x56214] = 4

EsoDoom.AotBlocks[0x56224] = function(S)
        -- 0x00056224 LW
        S.R15 = S.mem[(S.R2 + (28))] or 0
        -- 0x00056228 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005622c ADDI
        S.R26 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00056230 BNE
        if S.R15 ~= S.R0 then S.pc = 0x56390 else S.pc = 0x56234 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56224] = 4

EsoDoom.AotBlocks[0x56234] = function(S)
        -- 0x00056234 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x00056238 ADDI
        S.R14 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0005623c ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056240 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056244 JAL
        S.pc = 0x556d4
        return
end
EsoDoom.AotBlockInsnCounts[0x56234] = 5

EsoDoom.AotBlocks[0x56248] = function(S)
        -- 0x00056248 LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x0005624c BNE
        if S.R13 ~= S.R0 then S.pc = 0x55ca8 else S.pc = 0x56250 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56248] = 2

EsoDoom.AotBlocks[0x56250] = function(S)
        -- 0x00056250 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x00056254 SLLI
        S.R13 = BitAnd((S.R13 * 4096), 0xFFFFFFFF)
        -- 0x00056258 BNE
        if S.R13 ~= S.R0 then S.pc = 0x55ca8 else S.pc = 0x5625c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56250] = 3

EsoDoom.AotBlocks[0x5625c] = function(S)
        -- 0x0005625c LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x00056260 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R12, 20), 0xFFFFFFFF)
        -- 0x00056264 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x7ff)
        -- 0x00056268 BEQ
        if S.R13 == S.R0 then S.pc = 0x55ca8 else S.pc = 0x5626c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5625c] = 4

EsoDoom.AotBlocks[0x5626c] = function(S)
        -- 0x0005626c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00056270 ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x00056274 SW
        S.mem[(S.R2 + (28))] = S.R15
        -- 0x00056278 JAL
        S.pc = 0x55ca8
        return
end
EsoDoom.AotBlockInsnCounts[0x5626c] = 4

EsoDoom.AotBlocks[0x5627c] = function(S)
        -- 0x0005627c ADDI
        S.R15 = BitAnd((S.R0 + (49)), 0xFFFFFFFF)
        -- 0x00056280 ADDI
        S.R18 = BitAnd((S.R22 + (2)), 0xFFFFFFFF)
        -- 0x00056284 SB
        do local a = S.R20 + (0)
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
        -- 0x00056288 JAL
        S.pc = 0x559f4
        return
end
EsoDoom.AotBlockInsnCounts[0x5627c] = 4

EsoDoom.AotBlocks[0x5628c] = function(S)
        -- 0x0005628c ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056290 ADDI
        S.R26 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056294 JAL
        S.pc = 0x55f78
        return
end
EsoDoom.AotBlockInsnCounts[0x5628c] = 3

EsoDoom.AotBlocks[0x56298] = function(S)
        -- 0x00056298 ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005629c ADDI
        S.R26 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000562a0 JAL
        S.pc = 0x55f78
        return
end
EsoDoom.AotBlockInsnCounts[0x56298] = 3

EsoDoom.AotBlocks[0x562a4] = function(S)
        -- 0x000562a4 ADDI
        S.R14 = BitAnd((S.R0 + (49)), 0xFFFFFFFF)
        -- 0x000562a8 ADDI
        S.R17 = BitAnd((S.R17 + (1)), 0xFFFFFFFF)
        -- 0x000562ac SB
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
        -- 0x000562b0 JAL
        S.pc = 0x55b9c
        return
end
EsoDoom.AotBlockInsnCounts[0x562a4] = 4

EsoDoom.AotBlocks[0x562b4] = function(S)
        -- 0x000562b4 LW
        S.R12 = S.mem[(S.R2 + (16))] or 0
        -- 0x000562b8 JAL
        S.pc = 0x55da0
        return
end
EsoDoom.AotBlockInsnCounts[0x562b4] = 2

EsoDoom.AotBlocks[0x562bc] = function(S)
        -- 0x000562bc ADDI
        S.R18 = BitAnd((S.R17 + (1)), 0xFFFFFFFF)
        -- 0x000562c0 ADDI
        S.R19 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000562c4 JAL
        S.pc = 0x5578c
        return
end
EsoDoom.AotBlockInsnCounts[0x562bc] = 3

EsoDoom.AotBlocks[0x562c8] = function(S)
        -- 0x000562c8 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000562cc JAL
        S.pc = 0x55b78
        return
end
EsoDoom.AotBlockInsnCounts[0x562c8] = 2

EsoDoom.AotBlocks[0x562d0] = function(S)
        -- 0x000562d0 LW
        S.R11 = S.mem[(S.R21 + (4))] or 0
        -- 0x000562d4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000562d8 JAL
        S.R1 = 0x562dc
        S.pc = 0x57540
        return
end
EsoDoom.AotBlockInsnCounts[0x562d0] = 3

EsoDoom.AotBlocks[0x562dc] = function(S)
        -- 0x000562dc ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000562e0 BEQ
        if S.R10 == S.R0 then S.pc = 0x5645c else S.pc = 0x562e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x562dc] = 2

EsoDoom.AotBlocks[0x562e4] = function(S)
        -- 0x000562e4 LW
        S.R12 = S.mem[(S.R21 + (16))] or 0
        -- 0x000562e8 ADDI
        S.R11 = BitAnd((S.R21 + (12)), 0xFFFFFFFF)
        -- 0x000562ec ADDI
        S.R10 = BitAnd((S.R10 + (12)), 0xFFFFFFFF)
        -- 0x000562f0 ADDI
        S.R12 = BitAnd((S.R12 + (2)), 0xFFFFFFFF)
        -- 0x000562f4 SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x000562f8 JAL
        S.R1 = 0x562fc
        S.pc = 0x548d4
        return
end
EsoDoom.AotBlockInsnCounts[0x562e4] = 6

EsoDoom.AotBlocks[0x562fc] = function(S)
        -- 0x000562fc ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00056300 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056304 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056308 JAL
        S.R1 = 0x5630c
        S.pc = 0x57f6c
        return
end
EsoDoom.AotBlockInsnCounts[0x562fc] = 4

EsoDoom.AotBlocks[0x5630c] = function(S)
        -- 0x0005630c ADDI
        S.R27 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00056310 JAL
        S.pc = 0x55fcc
        return
end
EsoDoom.AotBlockInsnCounts[0x5630c] = 2

EsoDoom.AotBlocks[0x56314] = function(S)
        -- 0x00056314 OP_FP
        S.fpu.op_fp(15, 7, 15, 15, 1)
        -- 0x00056318 ADDI
        S.R18 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x0005631c OP_FP
        S.fpu.op_fp(13, 1, 14, 15, 81)
        -- 0x00056320 BNE
        if S.R13 ~= S.R0 then S.pc = 0x56338 else S.pc = 0x56324 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56314] = 4

EsoDoom.AotBlocks[0x56324] = function(S)
        -- 0x00056324 OP_FP
        S.fpu.op_fp(13, 2, 15, 14, 81)
        -- 0x00056328 ADDI
        S.R19 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005632c BEQ
        if S.R13 == S.R0 then S.pc = 0x5578c else S.pc = 0x56330 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56324] = 3

EsoDoom.AotBlocks[0x56330] = function(S)
        -- 0x00056330 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x00056334 BEQ
        if S.R14 == S.R0 then S.pc = 0x5578c else S.pc = 0x56338 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56330] = 2

EsoDoom.AotBlocks[0x56338] = function(S)
        -- 0x00056338 ADDI
        S.R17 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005633c JAL
        S.pc = 0x55b78
        return
end
EsoDoom.AotBlockInsnCounts[0x56338] = 2

EsoDoom.AotBlocks[0x56340] = function(S)
        -- 0x00056340 AUIPC
        S.R13 = 0x6a340
        -- 0x00056344 ADDI
        S.R13 = BitAnd((S.R13 + (1176)), 0xFFFFFFFF)
        -- 0x00056348 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005634c ADDI
        S.R11 = BitAnd((S.R0 + (431)), 0xFFFFFFFF)
        -- 0x00056350 AUIPC
        S.R10 = 0x6a350
        -- 0x00056354 ADDI
        S.R10 = BitAnd((S.R10 + (1180)), 0xFFFFFFFF)
        -- 0x00056358 SW
        S.mem[(S.R2 + (76))] = S.R27
        -- 0x0005635c JAL
        S.R1 = 0x56360
        S.pc = 0x5e264
        return
end
EsoDoom.AotBlockInsnCounts[0x56340] = 8

EsoDoom.AotBlocks[0x56360] = function(S)
        -- 0x00056360 ADDI
        S.R13 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00056364 ADDI
        S.R18 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x00056368 ADDI
        S.R21 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0005636c LW
        S.R27 = S.mem[(S.R2 + (76))] or 0
        -- 0x00056370 JAL
        S.pc = 0x559a8
        return
end
EsoDoom.AotBlockInsnCounts[0x56360] = 5

EsoDoom.AotBlocks[0x56374] = function(S)
        -- 0x00056374 ADDI
        S.R13 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x00056378 LBU
        do local a = S.R14 + (-1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005637c ADDI
        S.R19 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00056380 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00056384 BEQ
        if S.R15 == S.R13 then S.pc = 0x56378 else S.pc = 0x56388 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56374] = 5

EsoDoom.AotBlocks[0x56378] = function(S)
        -- 0x00056378 LBU
        do local a = S.R14 + (-1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005637c ADDI
        S.R19 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00056380 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00056384 BEQ
        if S.R15 == S.R13 then S.pc = 0x56378 else S.pc = 0x56388 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56378] = 4

EsoDoom.AotBlocks[0x56388] = function(S)
        -- 0x00056388 ADDI
        S.R18 = BitAnd((S.R17 + (1)), 0xFFFFFFFF)
        -- 0x0005638c JAL
        S.pc = 0x5578c
        return
end
EsoDoom.AotBlockInsnCounts[0x56388] = 2

EsoDoom.AotBlocks[0x56390] = function(S)
        -- 0x00056390 ADDI
        S.R14 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00056394 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x00056398 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005639c JAL
        S.pc = 0x55c78
        return
end
EsoDoom.AotBlockInsnCounts[0x56390] = 4

EsoDoom.AotBlocks[0x563a0] = function(S)
        -- 0x000563a0 ADDI
        S.R15 = BitAnd((S.R0 + (57)), 0xFFFFFFFF)
        -- 0x000563a4 SB
        do local a = S.R19 + (0)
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
        -- 0x000563a8 ADDI
        S.R13 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000563ac ADDI
        S.R25 = BitAnd((S.R19 + (1)), 0xFFFFFFFF)
        -- 0x000563b0 ADDI
        S.R21 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x000563b4 ADDI
        S.R18 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x000563b8 LW
        S.R27 = S.mem[(S.R2 + (76))] or 0
        -- 0x000563bc JAL
        S.pc = 0x559d0
        return
end
EsoDoom.AotBlockInsnCounts[0x563a0] = 8

EsoDoom.AotBlocks[0x563c0] = function(S)
        -- 0x000563c0 BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x560e0 else S.pc = 0x563c4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x563c0] = 1

EsoDoom.AotBlocks[0x563c4] = function(S)
        -- 0x000563c4 JAL
        S.pc = 0x56110
        return
end
EsoDoom.AotBlockInsnCounts[0x563c4] = 1

EsoDoom.AotBlocks[0x563c8] = function(S)
        -- 0x000563c8 ADDI
        S.R15 = BitAnd((S.R0 + (57)), 0xFFFFFFFF)
        -- 0x000563cc BEQ
        if S.R23 == S.R15 then S.pc = 0x563a0 else S.pc = 0x563d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x563c8] = 2

EsoDoom.AotBlocks[0x563d0] = function(S)
        -- 0x000563d0 BLT
        do local a = S.R0; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x56108 else S.pc = 0x563d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x563d0] = 1

EsoDoom.AotBlocks[0x563d4] = function(S)
        -- 0x000563d4 JAL
        S.pc = 0x56110
        return
end
EsoDoom.AotBlockInsnCounts[0x563d4] = 1

EsoDoom.AotBlocks[0x563d8] = function(S)
        -- 0x000563d8 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000563dc JAL
        S.pc = 0x55ee4
        return
end
EsoDoom.AotBlockInsnCounts[0x563d8] = 2

EsoDoom.AotBlocks[0x563e0] = function(S)
        -- 0x000563e0 ADDI
        S.R22 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x000563e4 LW
        S.R19 = S.mem[(S.R2 + (36))] or 0
        -- 0x000563e8 LW
        S.R27 = S.mem[(S.R2 + (76))] or 0
        -- 0x000563ec JAL
        S.pc = 0x55730
        return
end
EsoDoom.AotBlockInsnCounts[0x563e0] = 4

EsoDoom.AotBlocks[0x563e4] = function(S)
        -- 0x000563e4 LW
        S.R19 = S.mem[(S.R2 + (36))] or 0
        -- 0x000563e8 LW
        S.R27 = S.mem[(S.R2 + (76))] or 0
        -- 0x000563ec JAL
        S.pc = 0x55730
        return
end
EsoDoom.AotBlockInsnCounts[0x563e4] = 3

EsoDoom.AotBlocks[0x563f0] = function(S)
        -- 0x000563f0 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000563f4 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000563f8 ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x000563fc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056400 JAL
        S.R1 = 0x56404
        S.pc = 0x57610
        return
end
EsoDoom.AotBlockInsnCounts[0x563f0] = 5

EsoDoom.AotBlocks[0x56404] = function(S)
        -- 0x00056404 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00056408 ADDI
        S.R22 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0005640c BNE
        if S.R19 ~= S.R0 then S.pc = 0x563e4 else S.pc = 0x56410 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56404] = 3

EsoDoom.AotBlocks[0x56410] = function(S)
        -- 0x00056410 LW
        S.R19 = S.mem[(S.R2 + (36))] or 0
        -- 0x00056414 JAL
        S.pc = 0x55fa8
        return
end
EsoDoom.AotBlockInsnCounts[0x56410] = 2

EsoDoom.AotBlocks[0x56418] = function(S)
        -- 0x00056418 BNE
        if S.R10 ~= S.R0 then S.pc = 0x56110 else S.pc = 0x5641c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56418] = 1

EsoDoom.AotBlocks[0x5641c] = function(S)
        -- 0x0005641c ANDI
        S.R15 = EsoDoom.BitAnd(S.R23, 0x1)
        -- 0x00056420 BNE
        if S.R15 ~= S.R0 then S.pc = 0x56100 else S.pc = 0x56424 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5641c] = 2

EsoDoom.AotBlocks[0x56424] = function(S)
        -- 0x00056424 JAL
        S.pc = 0x56110
        return
end
EsoDoom.AotBlockInsnCounts[0x56424] = 1

EsoDoom.AotBlocks[0x56428] = function(S)
        -- 0x00056428 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0005642c JAL
        S.pc = 0x55a84
        return
end
EsoDoom.AotBlockInsnCounts[0x56428] = 2

EsoDoom.AotBlocks[0x56430] = function(S)
        -- 0x00056430 SW
        S.mem[(S.R8 + (60))] = S.R0
        -- 0x00056434 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056438 JAL
        S.pc = 0x55418
        return
end
EsoDoom.AotBlockInsnCounts[0x56430] = 3

EsoDoom.AotBlocks[0x5643c] = function(S)
        -- 0x0005643c SUB
        S.R26 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00056440 BGE
        do local a = S.R19; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x56450 else S.pc = 0x56444 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5643c] = 2

EsoDoom.AotBlocks[0x56444] = function(S)
        -- 0x00056444 ADDI
        S.R14 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00056448 SUB
        S.R25 = BitAnd((S.R25 - S.R19), 0xFFFFFFFF)
        -- 0x0005644c JAL
        S.pc = 0x555d4
        return
end
EsoDoom.AotBlockInsnCounts[0x56444] = 3

EsoDoom.AotBlocks[0x56450] = function(S)
        -- 0x00056450 ADD
        S.R16 = BitAnd((S.R16 + S.R19), 0xFFFFFFFF)
        -- 0x00056454 ADD
        S.R14 = BitAnd((S.R25 + S.R19), 0xFFFFFFFF)
        -- 0x00056458 JAL
        S.pc = 0x555d4
        return
end
EsoDoom.AotBlockInsnCounts[0x56450] = 3

EsoDoom.AotBlocks[0x5645c] = function(S)
        -- 0x0005645c AUIPC
        S.R13 = 0x6a45c
        -- 0x00056460 ADDI
        S.R13 = BitAnd((S.R13 + (892)), 0xFFFFFFFF)
        -- 0x00056464 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056468 ADDI
        S.R11 = BitAnd((S.R0 + (751)), 0xFFFFFFFF)
        -- 0x0005646c AUIPC
        S.R10 = 0x6a46c
        -- 0x00056470 ADDI
        S.R10 = BitAnd((S.R10 + (896)), 0xFFFFFFFF)
        -- 0x00056474 JAL
        S.R1 = 0x56478
        S.pc = 0x5e264
        return
end
EsoDoom.AotBlockInsnCounts[0x5645c] = 7

EsoDoom.AotBlocks[0x56478] = function(S)
        -- 0x00056478 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0005647c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00056480 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00056484 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00056488 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0005648c ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00056490 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00056494 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00056498 AUIPC
        S.R19 = 0x491498
        -- 0x0005649c ADDI
        S.R19 = BitAnd((S.R19 + (-1740)), 0xFFFFFFFF)
        -- 0x000564a0 JAL
        S.R1 = 0x564a4
        S.pc = 0x4c4b8
        return
end
EsoDoom.AotBlockInsnCounts[0x56478] = 11

EsoDoom.AotBlocks[0x564a4] = function(S)
        -- 0x000564a4 LW
        S.R15 = S.mem[(S.R19 + (8))] or 0
        -- 0x000564a8 LUI
        S.R14 = 0x1000
        -- 0x000564ac LW
        S.R9 = S.mem[(S.R15 + (4))] or 0
        -- 0x000564b0 ANDI
        S.R9 = EsoDoom.BitAnd(S.R9, 0xfffffffc)
        -- 0x000564b4 ADDI
        S.R15 = BitAnd((S.R9 + (2047)), 0xFFFFFFFF)
        -- 0x000564b8 ADDI
        S.R15 = BitAnd((S.R15 + (2032)), 0xFFFFFFFF)
        -- 0x000564bc SUB
        S.R8 = BitAnd((S.R15 - S.R8), 0xFFFFFFFF)
        -- 0x000564c0 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R8, 12), 0xFFFFFFFF)
        -- 0x000564c4 ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x000564c8 SLLI
        S.R8 = BitAnd((S.R8 * 4096), 0xFFFFFFFF)
        -- 0x000564cc BLT
        do local a = S.R8; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x564e8 else S.pc = 0x564d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x564a4] = 11

EsoDoom.AotBlocks[0x564d0] = function(S)
        -- 0x000564d0 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000564d4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000564d8 JAL
        S.R1 = 0x564dc
        S.pc = 0x544b4
        return
end
EsoDoom.AotBlockInsnCounts[0x564d0] = 3

EsoDoom.AotBlocks[0x564dc] = function(S)
        -- 0x000564dc LW
        S.R15 = S.mem[(S.R19 + (8))] or 0
        -- 0x000564e0 ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x000564e4 BEQ
        if S.R10 == S.R15 then S.pc = 0x56510 else S.pc = 0x564e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x564dc] = 3

EsoDoom.AotBlocks[0x564e8] = function(S)
        -- 0x000564e8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000564ec JAL
        S.R1 = 0x564f0
        S.pc = 0x4c4c0
        return
end
EsoDoom.AotBlockInsnCounts[0x564e8] = 2

EsoDoom.AotBlocks[0x564f0] = function(S)
        -- 0x000564f0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000564f4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000564f8 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000564fc LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00056500 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00056504 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056508 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0005650c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x564f0] = 8

EsoDoom.AotBlocks[0x56510] = function(S)
        -- 0x00056510 SUB
        S.R11 = BitAnd((S.R0 - S.R8), 0xFFFFFFFF)
        -- 0x00056514 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00056518 JAL
        S.R1 = 0x5651c
        S.pc = 0x544b4
        return
end
EsoDoom.AotBlockInsnCounts[0x56510] = 3

EsoDoom.AotBlocks[0x5651c] = function(S)
        -- 0x0005651c ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00056520 BEQ
        if S.R10 == S.R15 then S.pc = 0x56570 else S.pc = 0x56524 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5651c] = 2

EsoDoom.AotBlocks[0x56524] = function(S)
        -- 0x00056524 LW
        S.R14 = S.mem[(S.R19 + (8))] or 0
        -- 0x00056528 AUIPC
        S.R15 = 0x4cc528
        -- 0x0005652c LW
        S.R15 = S.mem[(S.R15 + (-1716))] or 0
        -- 0x00056530 SUB
        S.R9 = BitAnd((S.R9 - S.R8), 0xFFFFFFFF)
        -- 0x00056534 ORI
        S.R9 = BitAnd(EsoDoom.BitOr(S.R9, 0x1), 0xFFFFFFFF)
        -- 0x00056538 SW
        S.mem[(S.R14 + (4))] = S.R9
        -- 0x0005653c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00056540 SUB
        S.R15 = BitAnd((S.R15 - S.R8), 0xFFFFFFFF)
        -- 0x00056544 AUIPC
        S.R14 = 0x4cc544
        -- 0x00056548 SW
        S.mem[(S.R14 + (-1744))] = S.R15
        -- 0x0005654c JAL
        S.R1 = 0x56550
        S.pc = 0x4c4c0
        return
end
EsoDoom.AotBlockInsnCounts[0x56524] = 11

EsoDoom.AotBlocks[0x56550] = function(S)
        -- 0x00056550 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00056554 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00056558 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0005655c LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00056560 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00056564 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056568 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0005656c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56550] = 8

EsoDoom.AotBlocks[0x56570] = function(S)
        -- 0x00056570 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056574 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00056578 JAL
        S.R1 = 0x5657c
        S.pc = 0x544b4
        return
end
EsoDoom.AotBlockInsnCounts[0x56570] = 3

EsoDoom.AotBlocks[0x5657c] = function(S)
        -- 0x0005657c LW
        S.R14 = S.mem[(S.R19 + (8))] or 0
        -- 0x00056580 ADDI
        S.R13 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x00056584 SUB
        S.R15 = BitAnd((S.R10 - S.R14), 0xFFFFFFFF)
        -- 0x00056588 BGE
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x564e8 else S.pc = 0x5658c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5657c] = 4

EsoDoom.AotBlocks[0x5658c] = function(S)
        -- 0x0005658c LW
        S.R13 = S.mem[(S.R3 + (-1340))] or 0
        -- 0x00056590 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00056594 SW
        S.mem[(S.R14 + (4))] = S.R15
        -- 0x00056598 SUB
        S.R10 = BitAnd((S.R10 - S.R13), 0xFFFFFFFF)
        -- 0x0005659c AUIPC
        S.R15 = 0x4cc59c
        -- 0x000565a0 SW
        S.mem[(S.R15 + (-1832))] = S.R10
        -- 0x000565a4 JAL
        S.pc = 0x564e8
        return
end
EsoDoom.AotBlockInsnCounts[0x5658c] = 7

EsoDoom.AotBlocks[0x565a8] = function(S)
        -- 0x000565a8 BEQ
        if S.R11 == S.R0 then S.pc = 0x566d0 else S.pc = 0x565ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x565a8] = 1

EsoDoom.AotBlocks[0x565ac] = function(S)
        -- 0x000565ac ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000565b0 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x000565b4 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x000565b8 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000565bc SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000565c0 JAL
        S.R1 = 0x565c4
        S.pc = 0x4c4b8
        return
end
EsoDoom.AotBlockInsnCounts[0x565ac] = 6

EsoDoom.AotBlocks[0x565c4] = function(S)
        -- 0x000565c4 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x000565c8 AUIPC
        S.R17 = 0x4915c8
        -- 0x000565cc ADDI
        S.R17 = BitAnd((S.R17 + (-2044)), 0xFFFFFFFF)
        -- 0x000565d0 LW
        S.R16 = S.mem[(S.R17 + (8))] or 0
        -- 0x000565d4 LW
        S.R10 = S.mem[(S.R11 + (-4))] or 0
        -- 0x000565d8 ADDI
        S.R14 = BitAnd((S.R11 + (-8)), 0xFFFFFFFF)
        -- 0x000565dc ANDI
        S.R15 = EsoDoom.BitAnd(S.R10, 0xfffffffe)
        -- 0x000565e0 ADD
        S.R12 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000565e4 LW
        S.R13 = S.mem[(S.R12 + (4))] or 0
        -- 0x000565e8 ANDI
        S.R6 = EsoDoom.BitAnd(S.R10, 0x1)
        -- 0x000565ec ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0xfffffffc)
        -- 0x000565f0 BEQ
        if S.R16 == S.R12 then S.pc = 0x56780 else S.pc = 0x565f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x565c4] = 12

EsoDoom.AotBlocks[0x565f4] = function(S)
        -- 0x000565f4 SW
        S.mem[(S.R12 + (4))] = S.R13
        -- 0x000565f8 ADD
        S.R16 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x000565fc LW
        S.R16 = S.mem[(S.R16 + (4))] or 0
        -- 0x00056600 ANDI
        S.R16 = EsoDoom.BitAnd(S.R16, 0x1)
        -- 0x00056604 BNE
        if S.R6 ~= S.R0 then S.pc = 0x56698 else S.pc = 0x56608 end
        return
end
EsoDoom.AotBlockInsnCounts[0x565f4] = 5

EsoDoom.AotBlocks[0x56608] = function(S)
        -- 0x00056608 LW
        S.R6 = S.mem[(S.R11 + (-8))] or 0
        -- 0x0005660c AUIPC
        S.R10 = 0x49060c
        -- 0x00056610 ADDI
        S.R10 = BitAnd((S.R10 + (1992)), 0xFFFFFFFF)
        -- 0x00056614 SUB
        S.R14 = BitAnd((S.R14 - S.R6), 0xFFFFFFFF)
        -- 0x00056618 LW
        S.R11 = S.mem[(S.R14 + (8))] or 0
        -- 0x0005661c ADD
        S.R15 = BitAnd((S.R15 + S.R6), 0xFFFFFFFF)
        -- 0x00056620 BEQ
        if S.R11 == S.R10 then S.pc = 0x56754 else S.pc = 0x56624 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56608] = 7

EsoDoom.AotBlocks[0x56624] = function(S)
        -- 0x00056624 LW
        S.R6 = S.mem[(S.R14 + (12))] or 0
        -- 0x00056628 SW
        S.mem[(S.R11 + (12))] = S.R6
        -- 0x0005662c SW
        S.mem[(S.R6 + (8))] = S.R11
        -- 0x00056630 BEQ
        if S.R16 == S.R0 then S.pc = 0x567c8 else S.pc = 0x56634 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56624] = 4

EsoDoom.AotBlocks[0x56634] = function(S)
        -- 0x00056634 ORI
        S.R13 = BitAnd(EsoDoom.BitOr(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00056638 SW
        S.mem[(S.R14 + (4))] = S.R13
        -- 0x0005663c SW
        S.mem[(S.R12 + (0))] = S.R15
        -- 0x00056640 ADDI
        S.R13 = BitAnd((S.R0 + (511)), 0xFFFFFFFF)
        -- 0x00056644 BLTU
        if S.R13 < S.R15 then S.pc = 0x566e8 else S.pc = 0x56648 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56634] = 5

EsoDoom.AotBlocks[0x56640] = function(S)
        -- 0x00056640 ADDI
        S.R13 = BitAnd((S.R0 + (511)), 0xFFFFFFFF)
        -- 0x00056644 BLTU
        if S.R13 < S.R15 then S.pc = 0x566e8 else S.pc = 0x56648 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56640] = 2

EsoDoom.AotBlocks[0x56648] = function(S)
        -- 0x00056648 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0xfffffff8)
        -- 0x0005664c ADDI
        S.R13 = BitAnd((S.R13 + (8)), 0xFFFFFFFF)
        -- 0x00056650 LW
        S.R11 = S.mem[(S.R17 + (4))] or 0
        -- 0x00056654 ADD
        S.R13 = BitAnd((S.R17 + S.R13), 0xFFFFFFFF)
        -- 0x00056658 LW
        S.R12 = S.mem[(S.R13 + (0))] or 0
        -- 0x0005665c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 5), 0xFFFFFFFF)
        -- 0x00056660 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056664 SLL
        S.R15 = BitAnd((S.R15 * 2^(S.R10 % 0x20)), 0xFFFFFFFF)
        -- 0x00056668 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0005666c ADDI
        S.R11 = BitAnd((S.R13 + (-8)), 0xFFFFFFFF)
        -- 0x00056670 SW
        S.mem[(S.R14 + (8))] = S.R12
        -- 0x00056674 SW
        S.mem[(S.R14 + (12))] = S.R11
        -- 0x00056678 SW
        S.mem[(S.R17 + (4))] = S.R15
        -- 0x0005667c SW
        S.mem[(S.R13 + (0))] = S.R14
        -- 0x00056680 SW
        S.mem[(S.R12 + (12))] = S.R14
        -- 0x00056684 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056688 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0005668c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00056690 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00056694 JAL
        S.pc = 0x4c4c0
        return
end
EsoDoom.AotBlockInsnCounts[0x56648] = 20

EsoDoom.AotBlocks[0x56684] = function(S)
        -- 0x00056684 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056688 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0005668c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00056690 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00056694 JAL
        S.pc = 0x4c4c0
        return
end
EsoDoom.AotBlockInsnCounts[0x56684] = 5

EsoDoom.AotBlocks[0x56698] = function(S)
        -- 0x00056698 BNE
        if S.R16 ~= S.R0 then S.pc = 0x566d4 else S.pc = 0x5669c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56698] = 1

EsoDoom.AotBlocks[0x5669c] = function(S)
        -- 0x0005669c ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000566a0 AUIPC
        S.R10 = 0x4906a0
        -- 0x000566a4 ADDI
        S.R10 = BitAnd((S.R10 + (1844)), 0xFFFFFFFF)
        -- 0x000566a8 LW
        S.R13 = S.mem[(S.R12 + (8))] or 0
        -- 0x000566ac ORI
        S.R16 = BitAnd(EsoDoom.BitOr(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x000566b0 ADD
        S.R11 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000566b4 BEQ
        if S.R13 == S.R10 then S.pc = 0x56814 else S.pc = 0x566b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5669c] = 7

EsoDoom.AotBlocks[0x566a8] = function(S)
        -- 0x000566a8 LW
        S.R13 = S.mem[(S.R12 + (8))] or 0
        -- 0x000566ac ORI
        S.R16 = BitAnd(EsoDoom.BitOr(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x000566b0 ADD
        S.R11 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000566b4 BEQ
        if S.R13 == S.R10 then S.pc = 0x56814 else S.pc = 0x566b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x566a8] = 4

EsoDoom.AotBlocks[0x566b8] = function(S)
        -- 0x000566b8 LW
        S.R12 = S.mem[(S.R12 + (12))] or 0
        -- 0x000566bc SW
        S.mem[(S.R13 + (12))] = S.R12
        -- 0x000566c0 SW
        S.mem[(S.R12 + (8))] = S.R13
        -- 0x000566c4 SW
        S.mem[(S.R14 + (4))] = S.R16
        -- 0x000566c8 SW
        S.mem[(S.R11 + (0))] = S.R15
        -- 0x000566cc JAL
        S.pc = 0x56640
        return
end
EsoDoom.AotBlockInsnCounts[0x566b8] = 6

EsoDoom.AotBlocks[0x566d0] = function(S)
        -- 0x000566d0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x566d0] = 1

EsoDoom.AotBlocks[0x566d4] = function(S)
        -- 0x000566d4 ORI
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, 0x1), 0xFFFFFFFF)
        -- 0x000566d8 SW
        S.mem[(S.R11 + (-4))] = S.R10
        -- 0x000566dc SW
        S.mem[(S.R12 + (0))] = S.R15
        -- 0x000566e0 ADDI
        S.R13 = BitAnd((S.R0 + (511)), 0xFFFFFFFF)
        -- 0x000566e4 BGEU
        if S.R13 >= S.R15 then S.pc = 0x56648 else S.pc = 0x566e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x566d4] = 5

EsoDoom.AotBlocks[0x566e8] = function(S)
        -- 0x000566e8 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R15, 9), 0xFFFFFFFF)
        -- 0x000566ec ADDI
        S.R12 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000566f0 BLTU
        if S.R12 < S.R13 then S.pc = 0x567d0 else S.pc = 0x566f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x566e8] = 3

EsoDoom.AotBlocks[0x566f4] = function(S)
        -- 0x000566f4 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R15, 6), 0xFFFFFFFF)
        -- 0x000566f8 ADDI
        S.R11 = BitAnd((S.R13 + (57)), 0xFFFFFFFF)
        -- 0x000566fc SLLI
        S.R11 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x00056700 ADDI
        S.R12 = BitAnd((S.R13 + (56)), 0xFFFFFFFF)
        -- 0x00056704 ADD
        S.R11 = BitAnd((S.R17 + S.R11), 0xFFFFFFFF)
        -- 0x00056708 LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x0005670c ADDI
        S.R11 = BitAnd((S.R11 + (-8)), 0xFFFFFFFF)
        -- 0x00056710 BNE
        if S.R11 ~= S.R13 then S.pc = 0x56720 else S.pc = 0x56714 end
        return
end
EsoDoom.AotBlockInsnCounts[0x566f4] = 8

EsoDoom.AotBlocks[0x56704] = function(S)
        -- 0x00056704 ADD
        S.R11 = BitAnd((S.R17 + S.R11), 0xFFFFFFFF)
        -- 0x00056708 LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x0005670c ADDI
        S.R11 = BitAnd((S.R11 + (-8)), 0xFFFFFFFF)
        -- 0x00056710 BNE
        if S.R11 ~= S.R13 then S.pc = 0x56720 else S.pc = 0x56714 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56704] = 4

EsoDoom.AotBlocks[0x56714] = function(S)
        -- 0x00056714 JAL
        S.pc = 0x56830
        return
end
EsoDoom.AotBlockInsnCounts[0x56714] = 1

EsoDoom.AotBlocks[0x56718] = function(S)
        -- 0x00056718 LW
        S.R13 = S.mem[(S.R13 + (8))] or 0
        -- 0x0005671c BEQ
        if S.R11 == S.R13 then S.pc = 0x5672c else S.pc = 0x56720 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56718] = 2

EsoDoom.AotBlocks[0x56720] = function(S)
        -- 0x00056720 LW
        S.R12 = S.mem[(S.R13 + (4))] or 0
        -- 0x00056724 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xfffffffc)
        -- 0x00056728 BLTU
        if S.R15 < S.R12 then S.pc = 0x56718 else S.pc = 0x5672c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56720] = 3

EsoDoom.AotBlocks[0x5672c] = function(S)
        -- 0x0005672c LW
        S.R11 = S.mem[(S.R13 + (12))] or 0
        -- 0x00056730 SW
        S.mem[(S.R14 + (12))] = S.R11
        -- 0x00056734 SW
        S.mem[(S.R14 + (8))] = S.R13
        -- 0x00056738 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005673c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00056740 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00056744 SW
        S.mem[(S.R11 + (8))] = S.R14
        -- 0x00056748 SW
        S.mem[(S.R13 + (12))] = S.R14
        -- 0x0005674c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00056750 JAL
        S.pc = 0x4c4c0
        return
end
EsoDoom.AotBlockInsnCounts[0x5672c] = 10

EsoDoom.AotBlocks[0x56730] = function(S)
        -- 0x00056730 SW
        S.mem[(S.R14 + (12))] = S.R11
        -- 0x00056734 SW
        S.mem[(S.R14 + (8))] = S.R13
        -- 0x00056738 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005673c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00056740 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00056744 SW
        S.mem[(S.R11 + (8))] = S.R14
        -- 0x00056748 SW
        S.mem[(S.R13 + (12))] = S.R14
        -- 0x0005674c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00056750 JAL
        S.pc = 0x4c4c0
        return
end
EsoDoom.AotBlockInsnCounts[0x56730] = 9

EsoDoom.AotBlocks[0x56754] = function(S)
        -- 0x00056754 BNE
        if S.R16 ~= S.R0 then S.pc = 0x567f4 else S.pc = 0x56758 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56754] = 1

EsoDoom.AotBlocks[0x56758] = function(S)
        -- 0x00056758 LW
        S.R11 = S.mem[(S.R12 + (12))] or 0
        -- 0x0005675c LW
        S.R12 = S.mem[(S.R12 + (8))] or 0
        -- 0x00056760 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00056764 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R13, 0x1), 0xFFFFFFFF)
        -- 0x00056768 SW
        S.mem[(S.R12 + (12))] = S.R11
        -- 0x0005676c SW
        S.mem[(S.R11 + (8))] = S.R12
        -- 0x00056770 SW
        S.mem[(S.R14 + (4))] = S.R15
        -- 0x00056774 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00056778 SW
        S.mem[(S.R14 + (0))] = S.R13
        -- 0x0005677c JAL
        S.pc = 0x56684
        return
end
EsoDoom.AotBlockInsnCounts[0x56758] = 10

EsoDoom.AotBlocks[0x56780] = function(S)
        -- 0x00056780 ADD
        S.R13 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00056784 BNE
        if S.R6 ~= S.R0 then S.pc = 0x567a4 else S.pc = 0x56788 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56780] = 2

EsoDoom.AotBlocks[0x56788] = function(S)
        -- 0x00056788 LW
        S.R15 = S.mem[(S.R11 + (-8))] or 0
        -- 0x0005678c SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00056790 LW
        S.R12 = S.mem[(S.R14 + (8))] or 0
        -- 0x00056794 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00056798 LW
        S.R15 = S.mem[(S.R14 + (12))] or 0
        -- 0x0005679c SW
        S.mem[(S.R12 + (12))] = S.R15
        -- 0x000567a0 SW
        S.mem[(S.R15 + (8))] = S.R12
        -- 0x000567a4 ORI
        S.R12 = BitAnd(EsoDoom.BitOr(S.R13, 0x1), 0xFFFFFFFF)
        -- 0x000567a8 LW
        S.R15 = S.mem[(S.R3 + (-1336))] or 0
        -- 0x000567ac SW
        S.mem[(S.R14 + (4))] = S.R12
        -- 0x000567b0 SW
        S.mem[(S.R17 + (8))] = S.R14
        -- 0x000567b4 BLTU
        if S.R13 < S.R15 then S.pc = 0x56684 else S.pc = 0x567b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56788] = 12

EsoDoom.AotBlocks[0x567a4] = function(S)
        -- 0x000567a4 ORI
        S.R12 = BitAnd(EsoDoom.BitOr(S.R13, 0x1), 0xFFFFFFFF)
        -- 0x000567a8 LW
        S.R15 = S.mem[(S.R3 + (-1336))] or 0
        -- 0x000567ac SW
        S.mem[(S.R14 + (4))] = S.R12
        -- 0x000567b0 SW
        S.mem[(S.R17 + (8))] = S.R14
        -- 0x000567b4 BLTU
        if S.R13 < S.R15 then S.pc = 0x56684 else S.pc = 0x567b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x567a4] = 5

EsoDoom.AotBlocks[0x567b8] = function(S)
        -- 0x000567b8 LW
        S.R11 = S.mem[(S.R3 + (784))] or 0
        -- 0x000567bc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000567c0 JAL
        S.R1 = 0x567c4
        S.pc = 0x56478
        return
end
EsoDoom.AotBlockInsnCounts[0x567b8] = 3

EsoDoom.AotBlocks[0x567c4] = function(S)
        -- 0x000567c4 JAL
        S.pc = 0x56684
        return
end
EsoDoom.AotBlockInsnCounts[0x567c4] = 1

EsoDoom.AotBlocks[0x567c8] = function(S)
        -- 0x000567c8 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000567cc JAL
        S.pc = 0x566a8
        return
end
EsoDoom.AotBlockInsnCounts[0x567c8] = 2

EsoDoom.AotBlocks[0x567d0] = function(S)
        -- 0x000567d0 ADDI
        S.R12 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x000567d4 BGEU
        if S.R12 >= S.R13 then S.pc = 0x56804 else S.pc = 0x567d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x567d0] = 2

EsoDoom.AotBlocks[0x567d8] = function(S)
        -- 0x000567d8 ADDI
        S.R12 = BitAnd((S.R0 + (84)), 0xFFFFFFFF)
        -- 0x000567dc BLTU
        if S.R12 < S.R13 then S.pc = 0x5684c else S.pc = 0x567e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x567d8] = 2

EsoDoom.AotBlocks[0x567e0] = function(S)
        -- 0x000567e0 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R15, 12), 0xFFFFFFFF)
        -- 0x000567e4 ADDI
        S.R11 = BitAnd((S.R13 + (111)), 0xFFFFFFFF)
        -- 0x000567e8 SLLI
        S.R11 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x000567ec ADDI
        S.R12 = BitAnd((S.R13 + (110)), 0xFFFFFFFF)
        -- 0x000567f0 JAL
        S.pc = 0x56704
        return
end
EsoDoom.AotBlockInsnCounts[0x567e0] = 5

EsoDoom.AotBlocks[0x567f4] = function(S)
        -- 0x000567f4 ORI
        S.R13 = BitAnd(EsoDoom.BitOr(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x000567f8 SW
        S.mem[(S.R14 + (4))] = S.R13
        -- 0x000567fc SW
        S.mem[(S.R12 + (0))] = S.R15
        -- 0x00056800 JAL
        S.pc = 0x56684
        return
end
EsoDoom.AotBlockInsnCounts[0x567f4] = 4

EsoDoom.AotBlocks[0x56804] = function(S)
        -- 0x00056804 ADDI
        S.R11 = BitAnd((S.R13 + (92)), 0xFFFFFFFF)
        -- 0x00056808 SLLI
        S.R11 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x0005680c ADDI
        S.R12 = BitAnd((S.R13 + (91)), 0xFFFFFFFF)
        -- 0x00056810 JAL
        S.pc = 0x56704
        return
end
EsoDoom.AotBlockInsnCounts[0x56804] = 4

EsoDoom.AotBlocks[0x56814] = function(S)
        -- 0x00056814 SW
        S.mem[(S.R17 + (20))] = S.R14
        -- 0x00056818 SW
        S.mem[(S.R17 + (16))] = S.R14
        -- 0x0005681c SW
        S.mem[(S.R14 + (12))] = S.R10
        -- 0x00056820 SW
        S.mem[(S.R14 + (8))] = S.R10
        -- 0x00056824 SW
        S.mem[(S.R14 + (4))] = S.R16
        -- 0x00056828 SW
        S.mem[(S.R11 + (0))] = S.R15
        -- 0x0005682c JAL
        S.pc = 0x56684
        return
end
EsoDoom.AotBlockInsnCounts[0x56814] = 7

EsoDoom.AotBlocks[0x56830] = function(S)
        -- 0x00056830 LW
        S.R10 = S.mem[(S.R17 + (4))] or 0
        -- 0x00056834 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 2), 0xFFFFFFFF)
        -- 0x00056838 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005683c SLL
        S.R15 = BitAnd((S.R15 * 2^(S.R12 % 0x20)), 0xFFFFFFFF)
        -- 0x00056840 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x00056844 SW
        S.mem[(S.R17 + (4))] = S.R15
        -- 0x00056848 JAL
        S.pc = 0x56730
        return
end
EsoDoom.AotBlockInsnCounts[0x56830] = 7

EsoDoom.AotBlocks[0x5684c] = function(S)
        -- 0x0005684c ADDI
        S.R12 = BitAnd((S.R0 + (340)), 0xFFFFFFFF)
        -- 0x00056850 BLTU
        if S.R12 < S.R13 then S.pc = 0x56868 else S.pc = 0x56854 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5684c] = 2

EsoDoom.AotBlocks[0x56854] = function(S)
        -- 0x00056854 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R15, 15), 0xFFFFFFFF)
        -- 0x00056858 ADDI
        S.R11 = BitAnd((S.R13 + (120)), 0xFFFFFFFF)
        -- 0x0005685c SLLI
        S.R11 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x00056860 ADDI
        S.R12 = BitAnd((S.R13 + (119)), 0xFFFFFFFF)
        -- 0x00056864 JAL
        S.pc = 0x56704
        return
end
EsoDoom.AotBlockInsnCounts[0x56854] = 5

EsoDoom.AotBlocks[0x56868] = function(S)
        -- 0x00056868 ADDI
        S.R12 = BitAnd((S.R0 + (1364)), 0xFFFFFFFF)
        -- 0x0005686c BLTU
        if S.R12 < S.R13 then S.pc = 0x56884 else S.pc = 0x56870 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56868] = 2

EsoDoom.AotBlocks[0x56870] = function(S)
        -- 0x00056870 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R15, 18), 0xFFFFFFFF)
        -- 0x00056874 ADDI
        S.R11 = BitAnd((S.R13 + (125)), 0xFFFFFFFF)
        -- 0x00056878 SLLI
        S.R11 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x0005687c ADDI
        S.R12 = BitAnd((S.R13 + (124)), 0xFFFFFFFF)
        -- 0x00056880 JAL
        S.pc = 0x56704
        return
end
EsoDoom.AotBlockInsnCounts[0x56870] = 5

EsoDoom.AotBlocks[0x56884] = function(S)
        -- 0x00056884 ADDI
        S.R11 = BitAnd((S.R0 + (1016)), 0xFFFFFFFF)
        -- 0x00056888 ADDI
        S.R12 = BitAnd((S.R0 + (126)), 0xFFFFFFFF)
        -- 0x0005688c JAL
        S.pc = 0x56704
        return
end
EsoDoom.AotBlockInsnCounts[0x56884] = 3

EsoDoom.AotBlocks[0x56890] = function(S)
        -- 0x00056890 LW
        S.R16 = S.mem[(S.R10 + (16))] or 0
        -- 0x00056894 SRAI
        S.R28 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 5), 0xFFFFFFFF)
        -- 0x00056898 BLT
        do local a = S.R28; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x568a8 else S.pc = 0x5689c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56890] = 3

EsoDoom.AotBlocks[0x5689c] = function(S)
        -- 0x0005689c SW
        S.mem[(S.R10 + (16))] = S.R0
        -- 0x000568a0 SW
        S.mem[(S.R10 + (20))] = S.R0
        -- 0x000568a4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5689c] = 3

EsoDoom.AotBlocks[0x568a0] = function(S)
        -- 0x000568a0 SW
        S.mem[(S.R10 + (20))] = S.R0
        -- 0x000568a4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x568a0] = 2

EsoDoom.AotBlocks[0x568a8] = function(S)
        -- 0x000568a8 ADDI
        S.R6 = BitAnd((S.R10 + (20)), 0xFFFFFFFF)
        -- 0x000568ac SLLI
        S.R12 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x000568b0 SLLI
        S.R15 = BitAnd((S.R28 * 4), 0xFFFFFFFF)
        -- 0x000568b4 ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0x1f)
        -- 0x000568b8 ADD
        S.R12 = BitAnd((S.R6 + S.R12), 0xFFFFFFFF)
        -- 0x000568bc ADD
        S.R15 = BitAnd((S.R6 + S.R15), 0xFFFFFFFF)
        -- 0x000568c0 BEQ
        if S.R11 == S.R0 then S.pc = 0x56924 else S.pc = 0x568c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x568a8] = 7

EsoDoom.AotBlocks[0x568c4] = function(S)
        -- 0x000568c4 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x000568c8 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x000568cc SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x000568d0 BGEU
        if S.R15 >= S.R12 then S.pc = 0x56960 else S.pc = 0x568d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x568c4] = 4

EsoDoom.AotBlocks[0x568d4] = function(S)
        -- 0x000568d4 ADDI
        S.R29 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x000568d8 SUB
        S.R29 = BitAnd((S.R29 - S.R11), 0xFFFFFFFF)
        -- 0x000568dc ADDI
        S.R17 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x000568e0 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x000568e4 ADDI
        S.R17 = BitAnd((S.R17 + (4)), 0xFFFFFFFF)
        -- 0x000568e8 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x000568ec SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R29 % 0x20)), 0xFFFFFFFF)
        -- 0x000568f0 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x000568f4 SW
        S.mem[(S.R17 + (-4))] = S.R14
        -- 0x000568f8 LW
        S.R13 = S.mem[(S.R15 + (-4))] or 0
        -- 0x000568fc SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x00056900 BLTU
        if S.R15 < S.R12 then S.pc = 0x568e0 else S.pc = 0x56904 end
        return
end
EsoDoom.AotBlockInsnCounts[0x568d4] = 12

EsoDoom.AotBlocks[0x568e0] = function(S)
        -- 0x000568e0 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x000568e4 ADDI
        S.R17 = BitAnd((S.R17 + (4)), 0xFFFFFFFF)
        -- 0x000568e8 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x000568ec SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R29 % 0x20)), 0xFFFFFFFF)
        -- 0x000568f0 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x000568f4 SW
        S.mem[(S.R17 + (-4))] = S.R14
        -- 0x000568f8 LW
        S.R13 = S.mem[(S.R15 + (-4))] or 0
        -- 0x000568fc SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x00056900 BLTU
        if S.R15 < S.R12 then S.pc = 0x568e0 else S.pc = 0x56904 end
        return
end
EsoDoom.AotBlockInsnCounts[0x568e0] = 9

EsoDoom.AotBlocks[0x56904] = function(S)
        -- 0x00056904 SUB
        S.R16 = BitAnd((S.R16 - S.R28), 0xFFFFFFFF)
        -- 0x00056908 SLLI
        S.R16 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x0005690c ADD
        S.R16 = BitAnd((S.R6 + S.R16), 0xFFFFFFFF)
        -- 0x00056910 SW
        S.mem[(S.R16 + (-4))] = S.R13
        -- 0x00056914 ADDI
        S.R16 = BitAnd((S.R16 + (-4)), 0xFFFFFFFF)
        -- 0x00056918 BEQ
        if S.R13 == S.R0 then S.pc = 0x5694c else S.pc = 0x5691c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56904] = 6

EsoDoom.AotBlocks[0x5691c] = function(S)
        -- 0x0005691c ADDI
        S.R16 = BitAnd((S.R16 + (4)), 0xFFFFFFFF)
        -- 0x00056920 JAL
        S.pc = 0x5694c
        return
end
EsoDoom.AotBlockInsnCounts[0x5691c] = 2

EsoDoom.AotBlocks[0x56924] = function(S)
        -- 0x00056924 ADDI
        S.R14 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x00056928 BGEU
        if S.R15 >= S.R12 then S.pc = 0x5689c else S.pc = 0x5692c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56924] = 2

EsoDoom.AotBlocks[0x5692c] = function(S)
        -- 0x0005692c LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00056930 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00056934 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00056938 SW
        S.mem[(S.R14 + (-4))] = S.R13
        -- 0x0005693c BLTU
        if S.R15 < S.R12 then S.pc = 0x5692c else S.pc = 0x56940 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5692c] = 5

EsoDoom.AotBlocks[0x56940] = function(S)
        -- 0x00056940 SUB
        S.R16 = BitAnd((S.R16 - S.R28), 0xFFFFFFFF)
        -- 0x00056944 SLLI
        S.R16 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x00056948 ADD
        S.R16 = BitAnd((S.R6 + S.R16), 0xFFFFFFFF)
        -- 0x0005694c SUB
        S.R15 = BitAnd((S.R16 - S.R6), 0xFFFFFFFF)
        -- 0x00056950 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00056954 SW
        S.mem[(S.R10 + (16))] = S.R15
        -- 0x00056958 BEQ
        if S.R16 == S.R6 then S.pc = 0x568a0 else S.pc = 0x5695c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56940] = 7

EsoDoom.AotBlocks[0x5694c] = function(S)
        -- 0x0005694c SUB
        S.R15 = BitAnd((S.R16 - S.R6), 0xFFFFFFFF)
        -- 0x00056950 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00056954 SW
        S.mem[(S.R10 + (16))] = S.R15
        -- 0x00056958 BEQ
        if S.R16 == S.R6 then S.pc = 0x568a0 else S.pc = 0x5695c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5694c] = 4

EsoDoom.AotBlocks[0x5695c] = function(S)
        -- 0x0005695c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5695c] = 1

EsoDoom.AotBlocks[0x56960] = function(S)
        -- 0x00056960 SW
        S.mem[(S.R10 + (20))] = S.R13
        -- 0x00056964 BEQ
        if S.R13 == S.R0 then S.pc = 0x5689c else S.pc = 0x56968 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56960] = 2

EsoDoom.AotBlocks[0x56968] = function(S)
        -- 0x00056968 ADDI
        S.R16 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x0005696c ADDI
        S.R16 = BitAnd((S.R16 + (4)), 0xFFFFFFFF)
        -- 0x00056970 JAL
        S.pc = 0x5694c
        return
end
EsoDoom.AotBlockInsnCounts[0x56968] = 3

EsoDoom.AotBlocks[0x5696c] = function(S)
        -- 0x0005696c ADDI
        S.R16 = BitAnd((S.R16 + (4)), 0xFFFFFFFF)
        -- 0x00056970 JAL
        S.pc = 0x5694c
        return
end
EsoDoom.AotBlockInsnCounts[0x5696c] = 2

EsoDoom.AotBlocks[0x56974] = function(S)
        -- 0x00056974 LW
        S.R16 = S.mem[(S.R11 + (0))] or 0
        -- 0x00056978 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x0005697c SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x00056980 SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x00056984 SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x00056988 SW
        S.mem[(S.R2 + (40))] = S.R24
        -- 0x0005698c SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x00056990 SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x00056994 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x00056998 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x0005699c SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x000569a0 SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x000569a4 SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x000569a8 SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x000569ac SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x000569b0 ADDI
        S.R19 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000569b4 LBU
        do local a = S.R16 + (2); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000569b8 ADDI
        S.R17 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x000569bc ADDI
        S.R27 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000569c0 ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000569c4 ADDI
        S.R18 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000569c8 ADDI
        S.R26 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000569cc ADDI
        S.R24 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000569d0 BNE
        if S.R11 ~= S.R17 then S.pc = 0x5700c else S.pc = 0x569d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56974] = 24

EsoDoom.AotBlocks[0x569d4] = function(S)
        -- 0x000569d4 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000569d8 ADDI
        S.R14 = BitAnd((S.R16 + (3)), 0xFFFFFFFF)
        -- 0x000569dc ADDI
        S.R9 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000569e0 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000569e4 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000569e8 BEQ
        if S.R11 == S.R15 then S.pc = 0x569dc else S.pc = 0x569ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x569d4] = 6

EsoDoom.AotBlocks[0x569dc] = function(S)
        -- 0x000569dc ADDI
        S.R9 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000569e0 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000569e4 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000569e8 BEQ
        if S.R11 == S.R15 then S.pc = 0x569dc else S.pc = 0x569ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x569dc] = 4

EsoDoom.AotBlocks[0x569ec] = function(S)
        -- 0x000569ec SUB
        S.R16 = BitAnd((S.R9 - S.R16), 0xFFFFFFFF)
        -- 0x000569f0 ADDI
        S.R25 = BitAnd((S.R16 + (-2)), 0xFFFFFFFF)
        -- 0x000569f4 AUIPC
        S.R21 = 0x47c9f4
        -- 0x000569f8 ADDI
        S.R21 = BitAnd((S.R21 + (-484)), 0xFFFFFFFF)
        -- 0x000569fc ADD
        S.R11 = BitAnd((S.R21 + S.R11), 0xFFFFFFFF)
        -- 0x00056a00 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056a04 BEQ
        if S.R15 == S.R0 then S.pc = 0x56cb8 else S.pc = 0x56a08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x569ec] = 7

EsoDoom.AotBlocks[0x569f4] = function(S)
        -- 0x000569f4 AUIPC
        S.R21 = 0x47c9f4
        -- 0x000569f8 ADDI
        S.R21 = BitAnd((S.R21 + (-484)), 0xFFFFFFFF)
        -- 0x000569fc ADD
        S.R11 = BitAnd((S.R21 + S.R11), 0xFFFFFFFF)
        -- 0x00056a00 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056a04 BEQ
        if S.R15 == S.R0 then S.pc = 0x56cb8 else S.pc = 0x56a08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x569f4] = 5

EsoDoom.AotBlocks[0x56a00] = function(S)
        -- 0x00056a00 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056a04 BEQ
        if S.R15 == S.R0 then S.pc = 0x56cb8 else S.pc = 0x56a08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56a00] = 2

EsoDoom.AotBlocks[0x56a08] = function(S)
        -- 0x00056a08 LBU
        do local a = S.R9 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056a0c ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056a10 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056a14 ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00056a18 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056a1c BEQ
        if S.R15 == S.R0 then S.pc = 0x56e50 else S.pc = 0x56a20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56a08] = 6

EsoDoom.AotBlocks[0x56a20] = function(S)
        -- 0x00056a20 ADDI
        S.R14 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00056a24 LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056a28 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00056a2c ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00056a30 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056a34 BNE
        if S.R15 ~= S.R0 then S.pc = 0x56a24 else S.pc = 0x56a38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56a20] = 6

EsoDoom.AotBlocks[0x56a24] = function(S)
        -- 0x00056a24 LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056a28 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00056a2c ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00056a30 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056a34 BNE
        if S.R15 ~= S.R0 then S.pc = 0x56a24 else S.pc = 0x56a38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56a24] = 5

EsoDoom.AotBlocks[0x56a38] = function(S)
        -- 0x00056a38 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00056a3c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056a40 AUIPC
        S.R11 = 0x67a40
        -- 0x00056a44 ADDI
        S.R11 = BitAnd((S.R11 + (-348)), 0xFFFFFFFF)
        -- 0x00056a48 SW
        S.mem[(S.R2 + (4))] = S.R14
        -- 0x00056a4c JAL
        S.R1 = 0x56a50
        S.pc = 0x5414c
        return
end
EsoDoom.AotBlockInsnCounts[0x56a38] = 6

EsoDoom.AotBlocks[0x56a50] = function(S)
        -- 0x00056a50 LW
        S.R14 = S.mem[(S.R2 + (4))] or 0
        -- 0x00056a54 ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00056a58 BEQ
        if S.R10 == S.R0 then S.pc = 0x56bac else S.pc = 0x56a5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56a50] = 3

EsoDoom.AotBlocks[0x56a5c] = function(S)
        -- 0x00056a5c LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056a60 ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056a64 BEQ
        if S.R8 == S.R0 then S.pc = 0x56a70 else S.pc = 0x56a68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56a5c] = 3

EsoDoom.AotBlocks[0x56a68] = function(S)
        -- 0x00056a68 SUB
        S.R22 = BitAnd((S.R8 - S.R14), 0xFFFFFFFF)
        -- 0x00056a6c SLLI
        S.R22 = BitAnd((S.R22 * 4), 0xFFFFFFFF)
        -- 0x00056a70 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xdf)
        -- 0x00056a74 ADDI
        S.R13 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x00056a78 ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00056a7c BEQ
        if S.R15 == S.R13 then S.pc = 0x56bcc else S.pc = 0x56a80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56a68] = 6

EsoDoom.AotBlocks[0x56a70] = function(S)
        -- 0x00056a70 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xdf)
        -- 0x00056a74 ADDI
        S.R13 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x00056a78 ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00056a7c BEQ
        if S.R15 == S.R13 then S.pc = 0x56bcc else S.pc = 0x56a80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56a70] = 4

EsoDoom.AotBlocks[0x56a80] = function(S)
        -- 0x00056a80 SW
        S.mem[(S.R19 + (0))] = S.R14
        -- 0x00056a84 BNE
        if S.R20 ~= S.R0 then S.pc = 0x56c6c else S.pc = 0x56a88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56a80] = 2

EsoDoom.AotBlocks[0x56a88] = function(S)
        -- 0x00056a88 SUB
        S.R15 = BitAnd((S.R8 - S.R9), 0xFFFFFFFF)
        -- 0x00056a8c ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00056a90 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00056a94 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056a98 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x56aa8 else S.pc = 0x56a9c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56a88] = 5

EsoDoom.AotBlocks[0x56a9c] = function(S)
        -- 0x00056a9c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00056aa0 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00056aa4 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x56a9c else S.pc = 0x56aa8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56a9c] = 3

EsoDoom.AotBlocks[0x56aa8] = function(S)
        -- 0x00056aa8 ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00056aac JAL
        S.R1 = 0x56ab0
        S.pc = 0x57540
        return
end
EsoDoom.AotBlockInsnCounts[0x56aa8] = 2

EsoDoom.AotBlocks[0x56ab0] = function(S)
        -- 0x00056ab0 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00056ab4 BEQ
        if S.R10 == S.R0 then S.pc = 0x57204 else S.pc = 0x56ab8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56ab0] = 2

EsoDoom.AotBlocks[0x56ab8] = function(S)
        -- 0x00056ab8 ADDI
        S.R20 = BitAnd((S.R10 + (20)), 0xFFFFFFFF)
        -- 0x00056abc ADDI
        S.R17 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00056ac0 BGEU
        if S.R9 >= S.R8 then S.pc = 0x57044 else S.pc = 0x56ac4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56ab8] = 3

EsoDoom.AotBlocks[0x56ac4] = function(S)
        -- 0x00056ac4 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056ac8 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056acc ADDI
        S.R6 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00056ad0 LBU
        do local a = S.R8 + (-1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056ad4 ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x00056ad8 ADDI
        S.R15 = BitAnd((S.R15 + (-46)), 0xFFFFFFFF)
        -- 0x00056adc BNE
        if S.R15 ~= S.R0 then S.pc = 0x56ae4 else S.pc = 0x56ae0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56ac4] = 7

EsoDoom.AotBlocks[0x56ad0] = function(S)
        -- 0x00056ad0 LBU
        do local a = S.R8 + (-1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056ad4 ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x00056ad8 ADDI
        S.R15 = BitAnd((S.R15 + (-46)), 0xFFFFFFFF)
        -- 0x00056adc BNE
        if S.R15 ~= S.R0 then S.pc = 0x56ae4 else S.pc = 0x56ae0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56ad0] = 4

EsoDoom.AotBlocks[0x56ae0] = function(S)
        -- 0x00056ae0 BGEU
        if S.R8 >= S.R9 then S.pc = 0x56b5c else S.pc = 0x56ae4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56ae0] = 1

EsoDoom.AotBlocks[0x56ae4] = function(S)
        -- 0x00056ae4 BEQ
        if S.R13 == S.R6 then S.pc = 0x56b94 else S.pc = 0x56ae8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56ae4] = 1

EsoDoom.AotBlocks[0x56ae8] = function(S)
        -- 0x00056ae8 ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00056aec ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x00056af0 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056af4 ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00056af8 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056afc ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xf)
        -- 0x00056b00 SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R12 % 0x20)), 0xFFFFFFFF)
        -- 0x00056b04 OR
        S.R16 = BitAnd(EsoDoom.BitOr(S.R16, S.R14), 0xFFFFFFFF)
        -- 0x00056b08 BNE
        if S.R8 ~= S.R9 then S.pc = 0x56ad0 else S.pc = 0x56b0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56ae8] = 9

EsoDoom.AotBlocks[0x56af0] = function(S)
        -- 0x00056af0 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056af4 ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00056af8 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056afc ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xf)
        -- 0x00056b00 SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R12 % 0x20)), 0xFFFFFFFF)
        -- 0x00056b04 OR
        S.R16 = BitAnd(EsoDoom.BitOr(S.R16, S.R14), 0xFFFFFFFF)
        -- 0x00056b08 BNE
        if S.R8 ~= S.R9 then S.pc = 0x56ad0 else S.pc = 0x56b0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56af0] = 7

EsoDoom.AotBlocks[0x56b08] = function(S)
        -- 0x00056b08 BNE
        if S.R8 ~= S.R9 then S.pc = 0x56ad0 else S.pc = 0x56b0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56b08] = 1

EsoDoom.AotBlocks[0x56b0c] = function(S)
        -- 0x00056b0c ADDI
        S.R8 = BitAnd((S.R17 + (4)), 0xFFFFFFFF)
        -- 0x00056b10 SUB
        S.R8 = BitAnd((S.R8 - S.R20), 0xFFFFFFFF)
        -- 0x00056b14 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x00056b18 SW
        S.mem[(S.R17 + (0))] = S.R16
        -- 0x00056b1c ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00056b20 SW
        S.mem[(S.R19 + (16))] = S.R15
        -- 0x00056b24 JAL
        S.R1 = 0x56b28
        S.pc = 0x578b0
        return
end
EsoDoom.AotBlockInsnCounts[0x56b0c] = 7

EsoDoom.AotBlocks[0x56b28] = function(S)
        -- 0x00056b28 LW
        S.R9 = S.mem[(S.R18 + (0))] or 0
        -- 0x00056b2c SLLI
        S.R8 = BitAnd((S.R8 * 8), 0xFFFFFFFF)
        -- 0x00056b30 SUB
        S.R10 = BitAnd((S.R8 - S.R10), 0xFFFFFFFF)
        -- 0x00056b34 BLT
        do local a = S.R9; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x56d18 else S.pc = 0x56b38 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56b28] = 4

EsoDoom.AotBlocks[0x56b38] = function(S)
        -- 0x00056b38 BLT
        do local a = S.R10; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x56fa0 else S.pc = 0x56b3c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56b38] = 1

EsoDoom.AotBlocks[0x56b3c] = function(S)
        -- 0x00056b3c LW
        S.R15 = S.mem[(S.R18 + (8))] or 0
        -- 0x00056b40 BLT
        do local a = S.R15; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x56f80 else S.pc = 0x56b44 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56b3c] = 2

EsoDoom.AotBlocks[0x56b44] = function(S)
        -- 0x00056b44 LW
        S.R15 = S.mem[(S.R18 + (4))] or 0
        -- 0x00056b48 BLT
        do local a = S.R22; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x56de4 else S.pc = 0x56b4c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56b44] = 2

EsoDoom.AotBlocks[0x56b4c] = function(S)
        -- 0x00056b4c ADDI
        S.R8 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056b50 SW
        S.mem[(S.R24 + (0))] = S.R19
        -- 0x00056b54 SW
        S.mem[(S.R26 + (0))] = S.R22
        -- 0x00056b58 JAL
        S.pc = 0x56c78
        return
end
EsoDoom.AotBlockInsnCounts[0x56b4c] = 4

EsoDoom.AotBlocks[0x56b50] = function(S)
        -- 0x00056b50 SW
        S.mem[(S.R24 + (0))] = S.R19
        -- 0x00056b54 SW
        S.mem[(S.R26 + (0))] = S.R22
        -- 0x00056b58 JAL
        S.pc = 0x56c78
        return
end
EsoDoom.AotBlockInsnCounts[0x56b50] = 3

EsoDoom.AotBlocks[0x56b5c] = function(S)
        -- 0x00056b5c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056b60 AUIPC
        S.R11 = 0x67b60
        -- 0x00056b64 ADDI
        S.R11 = BitAnd((S.R11 + (-636)), 0xFFFFFFFF)
        -- 0x00056b68 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056b6c SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x00056b70 SW
        S.mem[(S.R2 + (8))] = S.R17
        -- 0x00056b74 SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x00056b78 JAL
        S.R1 = 0x56b7c
        S.pc = 0x5414c
        return
end
EsoDoom.AotBlockInsnCounts[0x56b5c] = 8

EsoDoom.AotBlocks[0x56b6c] = function(S)
        -- 0x00056b6c SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x00056b70 SW
        S.mem[(S.R2 + (8))] = S.R17
        -- 0x00056b74 SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x00056b78 JAL
        S.R1 = 0x56b7c
        S.pc = 0x5414c
        return
end
EsoDoom.AotBlockInsnCounts[0x56b6c] = 4

EsoDoom.AotBlocks[0x56b7c] = function(S)
        -- 0x00056b7c LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x00056b80 LW
        S.R17 = S.mem[(S.R2 + (8))] or 0
        -- 0x00056b84 LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x00056b88 ADDI
        S.R6 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00056b8c BEQ
        if S.R10 == S.R0 then S.pc = 0x56b08 else S.pc = 0x56b90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56b7c] = 5

EsoDoom.AotBlocks[0x56b90] = function(S)
        -- 0x00056b90 BNE
        if S.R13 ~= S.R6 then S.pc = 0x56ae8 else S.pc = 0x56b94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56b90] = 1

EsoDoom.AotBlocks[0x56b94] = function(S)
        -- 0x00056b94 SW
        S.mem[(S.R17 + (0))] = S.R16
        -- 0x00056b98 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056b9c ADDI
        S.R17 = BitAnd((S.R17 + (4)), 0xFFFFFFFF)
        -- 0x00056ba0 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00056ba4 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056ba8 JAL
        S.pc = 0x56af0
        return
end
EsoDoom.AotBlockInsnCounts[0x56b94] = 6

EsoDoom.AotBlocks[0x56bac] = function(S)
        -- 0x00056bac BEQ
        if S.R8 == S.R0 then S.pc = 0x56fdc else S.pc = 0x56bb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56bac] = 1

EsoDoom.AotBlocks[0x56bb0] = function(S)
        -- 0x00056bb0 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056bb4 SUB
        S.R22 = BitAnd((S.R8 - S.R14), 0xFFFFFFFF)
        -- 0x00056bb8 ADDI
        S.R13 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x00056bbc ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xdf)
        -- 0x00056bc0 SLLI
        S.R22 = BitAnd((S.R22 * 4), 0xFFFFFFFF)
        -- 0x00056bc4 ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00056bc8 BNE
        if S.R15 ~= S.R13 then S.pc = 0x56a80 else S.pc = 0x56bcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x56bb0] = 7

EsoDoom.AotBlocks[0x56bcc] = function(S)
        -- 0x00056bcc LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056bd0 ADDI
        S.R14 = BitAnd((S.R0 + (43)), 0xFFFFFFFF)
        -- 0x00056bd4 BEQ
        if S.R15 == S.R14 then S.pc = 0x56f98 else S.pc = 0x56bd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56bcc] = 3

EsoDoom.AotBlocks[0x56bd8] = function(S)
        -- 0x00056bd8 ADDI
        S.R14 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x00056bdc BNE
        if S.R15 ~= S.R14 then S.pc = 0x56dd8 else S.pc = 0x56be0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56bd8] = 2

EsoDoom.AotBlocks[0x56be0] = function(S)
        -- 0x00056be0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056be4 LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056be8 ADDI
        S.R12 = BitAnd((S.R8 + (2)), 0xFFFFFFFF)
        -- 0x00056bec ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00056bf0 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056bf4 ADDI
        S.R10 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x00056bf8 ADDI
        S.R14 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056bfc ADDI
        S.R15 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00056c00 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x00056c04 BLTU
        if S.R10 < S.R15 then S.pc = 0x56a80 else S.pc = 0x56c08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56be0] = 10

EsoDoom.AotBlocks[0x56be4] = function(S)
        -- 0x00056be4 LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056be8 ADDI
        S.R12 = BitAnd((S.R8 + (2)), 0xFFFFFFFF)
        -- 0x00056bec ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00056bf0 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056bf4 ADDI
        S.R10 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x00056bf8 ADDI
        S.R14 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056bfc ADDI
        S.R15 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00056c00 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x00056c04 BLTU
        if S.R10 < S.R15 then S.pc = 0x56a80 else S.pc = 0x56c08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56be4] = 9

EsoDoom.AotBlocks[0x56bec] = function(S)
        -- 0x00056bec ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00056bf0 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056bf4 ADDI
        S.R10 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x00056bf8 ADDI
        S.R14 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056bfc ADDI
        S.R15 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00056c00 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x00056c04 BLTU
        if S.R10 < S.R15 then S.pc = 0x56a80 else S.pc = 0x56c08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56bec] = 7

EsoDoom.AotBlocks[0x56c08] = function(S)
        -- 0x00056c08 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056c0c ADDI
        S.R14 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00056c10 ADDI
        S.R13 = BitAnd((S.R13 + (-16)), 0xFFFFFFFF)
        -- 0x00056c14 ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00056c18 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056c1c ADDI
        S.R15 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00056c20 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x00056c24 BLTU
        if S.R10 < S.R15 then S.pc = 0x56c58 else S.pc = 0x56c28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56c08] = 8

EsoDoom.AotBlocks[0x56c28] = function(S)
        -- 0x00056c28 SLLI
        S.R15 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00056c2c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00056c30 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00056c34 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056c38 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00056c3c ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00056c40 ADD
        S.R13 = BitAnd((S.R21 + S.R13), 0xFFFFFFFF)
        -- 0x00056c44 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056c48 ADDI
        S.R13 = BitAnd((S.R15 + (-16)), 0xFFFFFFFF)
        -- 0x00056c4c ADDI
        S.R15 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00056c50 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x00056c54 BGEU
        if S.R10 >= S.R15 then S.pc = 0x56c28 else S.pc = 0x56c58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56c28] = 12

EsoDoom.AotBlocks[0x56c58] = function(S)
        -- 0x00056c58 BEQ
        if S.R11 == S.R0 then S.pc = 0x56c60 else S.pc = 0x56c5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56c58] = 1

EsoDoom.AotBlocks[0x56c5c] = function(S)
        -- 0x00056c5c SUB
        S.R13 = BitAnd((S.R0 - S.R13), 0xFFFFFFFF)
        -- 0x00056c60 SW
        S.mem[(S.R19 + (0))] = S.R14
        -- 0x00056c64 ADD
        S.R22 = BitAnd((S.R22 + S.R13), 0xFFFFFFFF)
        -- 0x00056c68 BEQ
        if S.R20 == S.R0 then S.pc = 0x56a88 else S.pc = 0x56c6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56c5c] = 4

EsoDoom.AotBlocks[0x56c60] = function(S)
        -- 0x00056c60 SW
        S.mem[(S.R19 + (0))] = S.R14
        -- 0x00056c64 ADD
        S.R22 = BitAnd((S.R22 + S.R13), 0xFFFFFFFF)
        -- 0x00056c68 BEQ
        if S.R20 == S.R0 then S.pc = 0x56a88 else S.pc = 0x56c6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56c60] = 3

EsoDoom.AotBlocks[0x56c6c] = function(S)
        -- 0x00056c6c SLTIU
        S.R8 = (S.R25 < 0x1) and 1 or 0
        -- 0x00056c70 SUB
        S.R8 = BitAnd((S.R0 - S.R8), 0xFFFFFFFF)
        -- 0x00056c74 ANDI
        S.R8 = EsoDoom.BitAnd(S.R8, 0x6)
        -- 0x00056c78 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00056c7c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056c80 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x00056c84 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x00056c88 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x00056c8c LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x00056c90 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x00056c94 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x00056c98 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x00056c9c LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x00056ca0 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x00056ca4 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x00056ca8 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x00056cac LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x00056cb0 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00056cb4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56c6c] = 19

EsoDoom.AotBlocks[0x56c78] = function(S)
        -- 0x00056c78 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00056c7c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056c80 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x00056c84 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x00056c88 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x00056c8c LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x00056c90 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x00056c94 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x00056c98 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x00056c9c LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x00056ca0 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x00056ca4 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x00056ca8 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x00056cac LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x00056cb0 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00056cb4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56c78] = 16

EsoDoom.AotBlocks[0x56ca8] = function(S)
        -- 0x00056ca8 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x00056cac LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x00056cb0 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00056cb4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56ca8] = 4

EsoDoom.AotBlocks[0x56cb8] = function(S)
        -- 0x00056cb8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056cbc AUIPC
        S.R11 = 0x67cbc
        -- 0x00056cc0 ADDI
        S.R11 = BitAnd((S.R11 + (-984)), 0xFFFFFFFF)
        -- 0x00056cc4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00056cc8 JAL
        S.R1 = 0x56ccc
        S.pc = 0x5414c
        return
end
EsoDoom.AotBlockInsnCounts[0x56cb8] = 5

EsoDoom.AotBlocks[0x56ccc] = function(S)
        -- 0x00056ccc ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00056cd0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x56e58 else S.pc = 0x56cd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56ccc] = 2

EsoDoom.AotBlocks[0x56cd4] = function(S)
        -- 0x00056cd4 LBU
        do local a = S.R9 + (1); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056cd8 ADDI
        S.R8 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00056cdc ADD
        S.R15 = BitAnd((S.R21 + S.R14), 0xFFFFFFFF)
        -- 0x00056ce0 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056ce4 BEQ
        if S.R15 == S.R0 then S.pc = 0x56e60 else S.pc = 0x56ce8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56cd4] = 5

EsoDoom.AotBlocks[0x56ce8] = function(S)
        -- 0x00056ce8 ADDI
        S.R15 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x00056cec ADDI
        S.R9 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056cf0 BNE
        if S.R14 ~= S.R15 then S.pc = 0x5714c else S.pc = 0x56cf4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56ce8] = 3

EsoDoom.AotBlocks[0x56cf4] = function(S)
        -- 0x00056cf4 LBU
        do local a = S.R9 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056cf8 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00056cfc BEQ
        if S.R15 == S.R14 then S.pc = 0x56cf4 else S.pc = 0x56d00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56cf4] = 3

EsoDoom.AotBlocks[0x56d00] = function(S)
        -- 0x00056d00 ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00056d04 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056d08 ADDI
        S.R25 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056d0c SLTIU
        S.R20 = (S.R15 < 0x1) and 1 or 0
        -- 0x00056d10 BNE
        if S.R15 ~= S.R0 then S.pc = 0x56a20 else S.pc = 0x56d14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56d00] = 5

EsoDoom.AotBlocks[0x56d14] = function(S)
        -- 0x00056d14 JAL
        S.pc = 0x56e50
        return
end
EsoDoom.AotBlockInsnCounts[0x56d14] = 1

EsoDoom.AotBlocks[0x56d18] = function(S)
        -- 0x00056d18 SUB
        S.R8 = BitAnd((S.R10 - S.R9), 0xFFFFFFFF)
        -- 0x00056d1c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056d20 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00056d24 JAL
        S.R1 = 0x56d28
        S.pc = 0x587b0
        return
end
EsoDoom.AotBlockInsnCounts[0x56d18] = 4

EsoDoom.AotBlocks[0x56d28] = function(S)
        -- 0x00056d28 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00056d2c BEQ
        if S.R10 == S.R0 then S.pc = 0x56d5c else S.pc = 0x56d30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56d28] = 2

EsoDoom.AotBlocks[0x56d30] = function(S)
        -- 0x00056d30 ADDI
        S.R14 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x00056d34 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 5), 0xFFFFFFFF)
        -- 0x00056d38 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00056d3c ADD
        S.R15 = BitAnd((S.R20 + S.R15), 0xFFFFFFFF)
        -- 0x00056d40 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00056d44 ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056d48 SLL
        S.R15 = BitAnd((S.R21 * 2^(S.R14 % 0x20)), 0xFFFFFFFF)
        -- 0x00056d4c AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R13)
        -- 0x00056d50 BEQ
        if S.R15 == S.R0 then S.pc = 0x56d5c else S.pc = 0x56d54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56d30] = 9

EsoDoom.AotBlocks[0x56d54] = function(S)
        -- 0x00056d54 BLT
        do local a = S.R21; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x570a0 else S.pc = 0x56d58 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56d54] = 1

EsoDoom.AotBlocks[0x56d58] = function(S)
        -- 0x00056d58 ADDI
        S.R21 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00056d5c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056d60 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00056d64 JAL
        S.R1 = 0x56d68
        S.pc = 0x56890
        return
end
EsoDoom.AotBlockInsnCounts[0x56d58] = 4

EsoDoom.AotBlocks[0x56d5c] = function(S)
        -- 0x00056d5c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056d60 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00056d64 JAL
        S.R1 = 0x56d68
        S.pc = 0x56890
        return
end
EsoDoom.AotBlockInsnCounts[0x56d5c] = 3

EsoDoom.AotBlocks[0x56d68] = function(S)
        -- 0x00056d68 LW
        S.R15 = S.mem[(S.R18 + (8))] or 0
        -- 0x00056d6c ADD
        S.R22 = BitAnd((S.R22 + S.R8), 0xFFFFFFFF)
        -- 0x00056d70 BLT
        do local a = S.R15; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x56f80 else S.pc = 0x56d74 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56d68] = 3

EsoDoom.AotBlocks[0x56d6c] = function(S)
        -- 0x00056d6c ADD
        S.R22 = BitAnd((S.R22 + S.R8), 0xFFFFFFFF)
        -- 0x00056d70 BLT
        do local a = S.R15; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x56f80 else S.pc = 0x56d74 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56d6c] = 2

EsoDoom.AotBlocks[0x56d74] = function(S)
        -- 0x00056d74 LW
        S.R15 = S.mem[(S.R18 + (4))] or 0
        -- 0x00056d78 BGE
        do local a = S.R22; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x57018 else S.pc = 0x56d7c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56d74] = 2

EsoDoom.AotBlocks[0x56d7c] = function(S)
        -- 0x00056d7c SUB
        S.R22 = BitAnd((S.R15 - S.R22), 0xFFFFFFFF)
        -- 0x00056d80 BLT
        do local a = S.R22; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5705c else S.pc = 0x56d84 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56d7c] = 2

EsoDoom.AotBlocks[0x56d84] = function(S)
        -- 0x00056d84 LW
        S.R14 = S.mem[(S.R18 + (12))] or 0
        -- 0x00056d88 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00056d8c BEQ
        if S.R14 == S.R13 then S.pc = 0x56e74 else S.pc = 0x56d90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56d84] = 3

EsoDoom.AotBlocks[0x56d90] = function(S)
        -- 0x00056d90 ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00056d94 BEQ
        if S.R14 == S.R13 then S.pc = 0x570d4 else S.pc = 0x56d98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56d90] = 2

EsoDoom.AotBlocks[0x56d98] = function(S)
        -- 0x00056d98 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056d9c BNE
        if S.R14 ~= S.R13 then S.pc = 0x56e78 else S.pc = 0x56da0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56d98] = 2

EsoDoom.AotBlocks[0x56da0] = function(S)
        -- 0x00056da0 BNE
        if S.R22 ~= S.R9 then S.pc = 0x56e78 else S.pc = 0x56da4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56da0] = 1

EsoDoom.AotBlocks[0x56da4] = function(S)
        -- 0x00056da4 BEQ
        if S.R22 == S.R14 then S.pc = 0x56dbc else S.pc = 0x56da8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56da4] = 1

EsoDoom.AotBlocks[0x56da8] = function(S)
        -- 0x00056da8 ADDI
        S.R11 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x00056dac ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00056db0 JAL
        S.R1 = 0x56db4
        S.pc = 0x587b0
        return
end
EsoDoom.AotBlockInsnCounts[0x56da8] = 3

EsoDoom.AotBlocks[0x56db4] = function(S)
        -- 0x00056db4 BEQ
        if S.R10 == S.R0 then S.pc = 0x56e78 else S.pc = 0x56db8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56db4] = 1

EsoDoom.AotBlocks[0x56db8] = function(S)
        -- 0x00056db8 LW
        S.R15 = S.mem[(S.R18 + (4))] or 0
        -- 0x00056dbc SW
        S.mem[(S.R26 + (0))] = S.R15
        -- 0x00056dc0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056dc4 SW
        S.mem[(S.R19 + (16))] = S.R15
        -- 0x00056dc8 SW
        S.mem[(S.R20 + (0))] = S.R15
        -- 0x00056dcc SW
        S.mem[(S.R24 + (0))] = S.R19
        -- 0x00056dd0 ADDI
        S.R8 = BitAnd((S.R0 + (98)), 0xFFFFFFFF)
        -- 0x00056dd4 JAL
        S.pc = 0x56c78
        return
end
EsoDoom.AotBlockInsnCounts[0x56db8] = 8

EsoDoom.AotBlocks[0x56dbc] = function(S)
        -- 0x00056dbc SW
        S.mem[(S.R26 + (0))] = S.R15
        -- 0x00056dc0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056dc4 SW
        S.mem[(S.R19 + (16))] = S.R15
        -- 0x00056dc8 SW
        S.mem[(S.R20 + (0))] = S.R15
        -- 0x00056dcc SW
        S.mem[(S.R24 + (0))] = S.R19
        -- 0x00056dd0 ADDI
        S.R8 = BitAnd((S.R0 + (98)), 0xFFFFFFFF)
        -- 0x00056dd4 JAL
        S.pc = 0x56c78
        return
end
EsoDoom.AotBlockInsnCounts[0x56dbc] = 7

EsoDoom.AotBlocks[0x56dd8] = function(S)
        -- 0x00056dd8 ADDI
        S.R12 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00056ddc ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056de0 JAL
        S.pc = 0x56bec
        return
end
EsoDoom.AotBlockInsnCounts[0x56dd8] = 3

EsoDoom.AotBlocks[0x56de4] = function(S)
        -- 0x00056de4 SUB
        S.R22 = BitAnd((S.R15 - S.R22), 0xFFFFFFFF)
        -- 0x00056de8 BGE
        do local a = S.R22; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x56d84 else S.pc = 0x56dec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56de4] = 2

EsoDoom.AotBlocks[0x56dec] = function(S)
        -- 0x00056dec ADDI
        S.R8 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x00056df0 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056df4 BNE
        if S.R8 ~= S.R0 then S.pc = 0x5708c else S.pc = 0x56df8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56dec] = 3

EsoDoom.AotBlocks[0x56df0] = function(S)
        -- 0x00056df0 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056df4 BNE
        if S.R8 ~= S.R0 then S.pc = 0x5708c else S.pc = 0x56df8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56df0] = 2

EsoDoom.AotBlocks[0x56df8] = function(S)
        -- 0x00056df8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 5), 0xFFFFFFFF)
        -- 0x00056dfc SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00056e00 ADD
        S.R15 = BitAnd((S.R20 + S.R15), 0xFFFFFFFF)
        -- 0x00056e04 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00056e08 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056e0c SLL
        S.R8 = BitAnd((S.R15 * 2^(S.R8 % 0x20)), 0xFFFFFFFF)
        -- 0x00056e10 AND
        S.R8 = EsoDoom.BitAnd(S.R8, S.R14)
        -- 0x00056e14 SUB
        S.R9 = BitAnd((S.R9 - S.R22), 0xFFFFFFFF)
        -- 0x00056e18 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00056e1c ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00056e20 BEQ
        if S.R8 == S.R0 then S.pc = 0x5704c else S.pc = 0x56e24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56df8] = 11

EsoDoom.AotBlocks[0x56e08] = function(S)
        -- 0x00056e08 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056e0c SLL
        S.R8 = BitAnd((S.R15 * 2^(S.R8 % 0x20)), 0xFFFFFFFF)
        -- 0x00056e10 AND
        S.R8 = EsoDoom.BitAnd(S.R8, S.R14)
        -- 0x00056e14 SUB
        S.R9 = BitAnd((S.R9 - S.R22), 0xFFFFFFFF)
        -- 0x00056e18 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00056e1c ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00056e20 BEQ
        if S.R8 == S.R0 then S.pc = 0x5704c else S.pc = 0x56e24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56e08] = 7

EsoDoom.AotBlocks[0x56e24] = function(S)
        -- 0x00056e24 JAL
        S.R1 = 0x56e28
        S.pc = 0x56890
        return
end
EsoDoom.AotBlockInsnCounts[0x56e24] = 1

EsoDoom.AotBlocks[0x56e28] = function(S)
        -- 0x00056e28 LW
        S.R8 = S.mem[(S.R18 + (12))] or 0
        -- 0x00056e2c ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00056e30 LW
        S.R22 = S.mem[(S.R18 + (4))] or 0
        -- 0x00056e34 BEQ
        if S.R8 == S.R14 then S.pc = 0x56e90 else S.pc = 0x56e38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56e28] = 4

EsoDoom.AotBlocks[0x56e38] = function(S)
        -- 0x00056e38 ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00056e3c BEQ
        if S.R8 == S.R13 then S.pc = 0x570c0 else S.pc = 0x56e40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56e38] = 2

EsoDoom.AotBlocks[0x56e40] = function(S)
        -- 0x00056e40 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056e44 BEQ
        if S.R8 == S.R15 then S.pc = 0x57140 else S.pc = 0x56e48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56e40] = 2

EsoDoom.AotBlocks[0x56e48] = function(S)
        -- 0x00056e48 ADDI
        S.R8 = BitAnd((S.R0 + (18)), 0xFFFFFFFF)
        -- 0x00056e4c JAL
        S.pc = 0x56b50
        return
end
EsoDoom.AotBlockInsnCounts[0x56e48] = 2

EsoDoom.AotBlocks[0x56e50] = function(S)
        -- 0x00056e50 ADDI
        S.R14 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00056e54 JAL
        S.pc = 0x56a38
        return
end
EsoDoom.AotBlockInsnCounts[0x56e50] = 2

EsoDoom.AotBlocks[0x56e58] = function(S)
        -- 0x00056e58 LBU
        do local a = S.R9 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056e5c ADDI
        S.R8 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00056e60 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xdf)
        -- 0x00056e64 ADDI
        S.R15 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x00056e68 BEQ
        if S.R14 == S.R15 then S.pc = 0x570c8 else S.pc = 0x56e6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56e58] = 5

EsoDoom.AotBlocks[0x56e60] = function(S)
        -- 0x00056e60 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xdf)
        -- 0x00056e64 ADDI
        S.R15 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x00056e68 BEQ
        if S.R14 == S.R15 then S.pc = 0x570c8 else S.pc = 0x56e6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56e60] = 3

EsoDoom.AotBlocks[0x56e6c] = function(S)
        -- 0x00056e6c SW
        S.mem[(S.R19 + (0))] = S.R8
        -- 0x00056e70 JAL
        S.pc = 0x56c6c
        return
end
EsoDoom.AotBlockInsnCounts[0x56e6c] = 2

EsoDoom.AotBlocks[0x56e74] = function(S)
        -- 0x00056e74 BEQ
        if S.R27 == S.R0 then S.pc = 0x56dbc else S.pc = 0x56e78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56e74] = 1

EsoDoom.AotBlocks[0x56e78] = function(S)
        -- 0x00056e78 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00056e7c ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00056e80 JAL
        S.R1 = 0x56e84
        S.pc = 0x575ec
        return
end
EsoDoom.AotBlockInsnCounts[0x56e78] = 3

EsoDoom.AotBlocks[0x56e84] = function(S)
        -- 0x00056e84 ADDI
        S.R8 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x00056e88 SW
        S.mem[(S.R24 + (0))] = S.R0
        -- 0x00056e8c JAL
        S.pc = 0x56c78
        return
end
EsoDoom.AotBlockInsnCounts[0x56e84] = 3

EsoDoom.AotBlocks[0x56e90] = function(S)
        -- 0x00056e90 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056e94 SUB
        S.R27 = BitAnd((S.R15 - S.R27), 0xFFFFFFFF)
        -- 0x00056e98 BEQ
        if S.R27 == S.R0 then S.pc = 0x5703c else S.pc = 0x56e9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56e90] = 3

EsoDoom.AotBlocks[0x56e98] = function(S)
        -- 0x00056e98 BEQ
        if S.R27 == S.R0 then S.pc = 0x5703c else S.pc = 0x56e9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56e98] = 1

EsoDoom.AotBlocks[0x56e9c] = function(S)
        -- 0x00056e9c LW
        S.R16 = S.mem[(S.R19 + (16))] or 0
        -- 0x00056ea0 ADDI
        S.R21 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00056ea4 ADDI
        S.R15 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00056ea8 SLLI
        S.R17 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x00056eac ADD
        S.R12 = BitAnd((S.R20 + S.R17), 0xFFFFFFFF)
        -- 0x00056eb0 ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00056eb4 JAL
        S.pc = 0x56ec4
        return
end
EsoDoom.AotBlockInsnCounts[0x56e9c] = 7

EsoDoom.AotBlocks[0x56eb8] = function(S)
        -- 0x00056eb8 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00056ebc SW
        S.mem[(S.R15 + (-4))] = S.R0
        -- 0x00056ec0 BGEU
        if S.R15 >= S.R12 then S.pc = 0x570dc else S.pc = 0x56ec4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56eb8] = 3

EsoDoom.AotBlocks[0x56ec4] = function(S)
        -- 0x00056ec4 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00056ec8 BEQ
        if S.R14 == S.R13 then S.pc = 0x56eb8 else S.pc = 0x56ecc end
        return
end
EsoDoom.AotBlockInsnCounts[0x56ec4] = 2

EsoDoom.AotBlocks[0x56ecc] = function(S)
        -- 0x00056ecc ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00056ed0 SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x00056ed4 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00056ed8 BEQ
        if S.R8 == S.R15 then S.pc = 0x57108 else S.pc = 0x56edc end
        return
end
EsoDoom.AotBlockInsnCounts[0x56ecc] = 4

EsoDoom.AotBlocks[0x56edc] = function(S)
        -- 0x00056edc ANDI
        S.R9 = EsoDoom.BitAnd(S.R9, 0x1f)
        -- 0x00056ee0 BEQ
        if S.R9 == S.R0 then S.pc = 0x570b8 else S.pc = 0x56ee4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56edc] = 2

EsoDoom.AotBlocks[0x56ee4] = function(S)
        -- 0x00056ee4 ADD
        S.R17 = BitAnd((S.R21 + S.R17), 0xFFFFFFFF)
        -- 0x00056ee8 LW
        S.R10 = S.mem[(S.R17 + (-4))] or 0
        -- 0x00056eec JAL
        S.R1 = 0x56ef0
        S.pc = 0x578b0
        return
end
EsoDoom.AotBlockInsnCounts[0x56ee4] = 3

EsoDoom.AotBlocks[0x56ef0] = function(S)
        -- 0x00056ef0 ADDI
        S.R15 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00056ef4 SUB
        S.R15 = BitAnd((S.R15 - S.R9), 0xFFFFFFFF)
        -- 0x00056ef8 BGE
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x570b8 else S.pc = 0x56efc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56ef0] = 3

EsoDoom.AotBlocks[0x56efc] = function(S)
        -- 0x00056efc LW
        S.R15 = S.mem[(S.R19 + (16))] or 0
        -- 0x00056f00 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x571e4 else S.pc = 0x56f04 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56efc] = 2

EsoDoom.AotBlocks[0x56f00] = function(S)
        -- 0x00056f00 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x571e4 else S.pc = 0x56f04 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56f00] = 1

EsoDoom.AotBlocks[0x56f04] = function(S)
        -- 0x00056f04 LW
        S.R12 = S.mem[(S.R19 + (20))] or 0
        -- 0x00056f08 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00056f0c ADD
        S.R13 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00056f10 ADDI
        S.R14 = BitAnd((S.R19 + (24)), 0xFFFFFFFF)
        -- 0x00056f14 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 1), 0xFFFFFFFF)
        -- 0x00056f18 BGEU
        if S.R14 >= S.R13 then S.pc = 0x571f0 else S.pc = 0x56f1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56f04] = 6

EsoDoom.AotBlocks[0x56f1c] = function(S)
        -- 0x00056f1c ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00056f20 LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x00056f24 ADDI
        S.R11 = BitAnd((S.R11 + (4)), 0xFFFFFFFF)
        -- 0x00056f28 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00056f2c SLLI
        S.R15 = BitAnd((S.R15 * 2147483648), 0xFFFFFFFF)
        -- 0x00056f30 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00056f34 SW
        S.mem[(S.R11 + (-4))] = S.R15
        -- 0x00056f38 LW
        S.R12 = S.mem[(S.R14 + (-4))] or 0
        -- 0x00056f3c SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 1), 0xFFFFFFFF)
        -- 0x00056f40 BLTU
        if S.R14 < S.R13 then S.pc = 0x56f20 else S.pc = 0x56f44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56f1c] = 10

EsoDoom.AotBlocks[0x56f20] = function(S)
        -- 0x00056f20 LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x00056f24 ADDI
        S.R11 = BitAnd((S.R11 + (4)), 0xFFFFFFFF)
        -- 0x00056f28 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00056f2c SLLI
        S.R15 = BitAnd((S.R15 * 2147483648), 0xFFFFFFFF)
        -- 0x00056f30 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00056f34 SW
        S.mem[(S.R11 + (-4))] = S.R15
        -- 0x00056f38 LW
        S.R12 = S.mem[(S.R14 + (-4))] or 0
        -- 0x00056f3c SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 1), 0xFFFFFFFF)
        -- 0x00056f40 BLTU
        if S.R14 < S.R13 then S.pc = 0x56f20 else S.pc = 0x56f44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56f20] = 9

EsoDoom.AotBlocks[0x56f44] = function(S)
        -- 0x00056f44 SUB
        S.R15 = BitAnd((S.R13 - S.R19), 0xFFFFFFFF)
        -- 0x00056f48 ADDI
        S.R15 = BitAnd((S.R15 + (-25)), 0xFFFFFFFF)
        -- 0x00056f4c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffc)
        -- 0x00056f50 ADDI
        S.R14 = BitAnd((S.R21 + (4)), 0xFFFFFFFF)
        -- 0x00056f54 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00056f58 SW
        S.mem[(S.R15 + (0))] = S.R12
        -- 0x00056f5c BEQ
        if S.R12 == S.R0 then S.pc = 0x56f64 else S.pc = 0x56f60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56f44] = 7

EsoDoom.AotBlocks[0x56f60] = function(S)
        -- 0x00056f60 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00056f64 SUB
        S.R14 = BitAnd((S.R15 - S.R21), 0xFFFFFFFF)
        -- 0x00056f68 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 2), 0xFFFFFFFF)
        -- 0x00056f6c SW
        S.mem[(S.R19 + (16))] = S.R14
        -- 0x00056f70 BEQ
        if S.R15 == S.R21 then S.pc = 0x571e8 else S.pc = 0x56f74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56f60] = 5

EsoDoom.AotBlocks[0x56f64] = function(S)
        -- 0x00056f64 SUB
        S.R14 = BitAnd((S.R15 - S.R21), 0xFFFFFFFF)
        -- 0x00056f68 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 2), 0xFFFFFFFF)
        -- 0x00056f6c SW
        S.mem[(S.R19 + (16))] = S.R14
        -- 0x00056f70 BEQ
        if S.R15 == S.R21 then S.pc = 0x571e8 else S.pc = 0x56f74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56f64] = 4

EsoDoom.AotBlocks[0x56f6c] = function(S)
        -- 0x00056f6c SW
        S.mem[(S.R19 + (16))] = S.R14
        -- 0x00056f70 BEQ
        if S.R15 == S.R21 then S.pc = 0x571e8 else S.pc = 0x56f74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56f6c] = 2

EsoDoom.AotBlocks[0x56f74] = function(S)
        -- 0x00056f74 LW
        S.R15 = S.mem[(S.R18 + (8))] or 0
        -- 0x00056f78 ADDI
        S.R22 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x00056f7c BGE
        do local a = S.R15; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x570b8 else S.pc = 0x56f80 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56f74] = 3

EsoDoom.AotBlocks[0x56f80] = function(S)
        -- 0x00056f80 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00056f84 ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00056f88 JAL
        S.R1 = 0x56f8c
        S.pc = 0x575ec
        return
end
EsoDoom.AotBlockInsnCounts[0x56f80] = 3

EsoDoom.AotBlocks[0x56f8c] = function(S)
        -- 0x00056f8c ADDI
        S.R8 = BitAnd((S.R0 + (163)), 0xFFFFFFFF)
        -- 0x00056f90 SW
        S.mem[(S.R24 + (0))] = S.R0
        -- 0x00056f94 JAL
        S.pc = 0x56c78
        return
end
EsoDoom.AotBlockInsnCounts[0x56f8c] = 3

EsoDoom.AotBlocks[0x56f98] = function(S)
        -- 0x00056f98 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056f9c JAL
        S.pc = 0x56be4
        return
end
EsoDoom.AotBlockInsnCounts[0x56f98] = 2

EsoDoom.AotBlocks[0x56fa0] = function(S)
        -- 0x00056fa0 SUB
        S.R8 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x00056fa4 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00056fa8 ADDI
        S.R12 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056fac ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00056fb0 JAL
        S.R1 = 0x56fb4
        S.pc = 0x57f6c
        return
end
EsoDoom.AotBlockInsnCounts[0x56fa0] = 5

EsoDoom.AotBlocks[0x56fb4] = function(S)
        -- 0x00056fb4 LW
        S.R15 = S.mem[(S.R18 + (8))] or 0
        -- 0x00056fb8 SUB
        S.R22 = BitAnd((S.R22 - S.R8), 0xFFFFFFFF)
        -- 0x00056fbc ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00056fc0 BLT
        do local a = S.R15; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x56f80 else S.pc = 0x56fc4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56fb4] = 4

EsoDoom.AotBlocks[0x56fc4] = function(S)
        -- 0x00056fc4 LW
        S.R15 = S.mem[(S.R18 + (4))] or 0
        -- 0x00056fc8 BGE
        do local a = S.R22; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x56b4c else S.pc = 0x56fcc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56fc4] = 2

EsoDoom.AotBlocks[0x56fcc] = function(S)
        -- 0x00056fcc SUB
        S.R22 = BitAnd((S.R15 - S.R22), 0xFFFFFFFF)
        -- 0x00056fd0 ADDI
        S.R20 = BitAnd((S.R10 + (20)), 0xFFFFFFFF)
        -- 0x00056fd4 BGE
        do local a = S.R22; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x56d84 else S.pc = 0x56fd8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56fcc] = 3

EsoDoom.AotBlocks[0x56fd8] = function(S)
        -- 0x00056fd8 JAL
        S.pc = 0x56dec
        return
end
EsoDoom.AotBlockInsnCounts[0x56fd8] = 1

EsoDoom.AotBlocks[0x56fdc] = function(S)
        -- 0x00056fdc LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056fe0 ADDI
        S.R8 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00056fe4 ADD
        S.R14 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00056fe8 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056fec BEQ
        if S.R14 == S.R0 then S.pc = 0x57154 else S.pc = 0x56ff0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56fdc] = 5

EsoDoom.AotBlocks[0x56ff0] = function(S)
        -- 0x00056ff0 ADDI
        S.R14 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056ff4 LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056ff8 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00056ffc ADD
        S.R13 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00057000 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00057004 BNE
        if S.R13 ~= S.R0 then S.pc = 0x56ff4 else S.pc = 0x57008 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56ff0] = 6

EsoDoom.AotBlocks[0x56ff4] = function(S)
        -- 0x00056ff4 LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056ff8 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00056ffc ADD
        S.R13 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00057000 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00057004 BNE
        if S.R13 ~= S.R0 then S.pc = 0x56ff4 else S.pc = 0x57008 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56ff4] = 5

EsoDoom.AotBlocks[0x57008] = function(S)
        -- 0x00057008 JAL
        S.pc = 0x56a68
        return
end
EsoDoom.AotBlockInsnCounts[0x57008] = 1

EsoDoom.AotBlocks[0x5700c] = function(S)
        -- 0x0005700c ADDI
        S.R9 = BitAnd((S.R16 + (2)), 0xFFFFFFFF)
        -- 0x00057010 ADDI
        S.R25 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057014 JAL
        S.pc = 0x569f4
        return
end
EsoDoom.AotBlockInsnCounts[0x5700c] = 3

EsoDoom.AotBlocks[0x57018] = function(S)
        -- 0x00057018 ADDI
        S.R8 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005701c BEQ
        if S.R21 == S.R0 then S.pc = 0x56b50 else S.pc = 0x57020 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57018] = 2

EsoDoom.AotBlocks[0x5701c] = function(S)
        -- 0x0005701c BEQ
        if S.R21 == S.R0 then S.pc = 0x56b50 else S.pc = 0x57020 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5701c] = 1

EsoDoom.AotBlocks[0x57020] = function(S)
        -- 0x00057020 LW
        S.R15 = S.mem[(S.R18 + (12))] or 0
        -- 0x00057024 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00057028 BEQ
        if S.R15 == S.R14 then S.pc = 0x56e90 else S.pc = 0x5702c end
        return
end
EsoDoom.AotBlockInsnCounts[0x57020] = 3

EsoDoom.AotBlocks[0x5702c] = function(S)
        -- 0x0005702c ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00057030 BEQ
        if S.R15 == S.R14 then S.pc = 0x56e98 else S.pc = 0x57034 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5702c] = 2

EsoDoom.AotBlocks[0x57034] = function(S)
        -- 0x00057034 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00057038 BEQ
        if S.R15 == S.R14 then S.pc = 0x5706c else S.pc = 0x5703c end
        return
end
EsoDoom.AotBlockInsnCounts[0x57034] = 2

EsoDoom.AotBlocks[0x5703c] = function(S)
        -- 0x0005703c ORI
        S.R8 = BitAnd(EsoDoom.BitOr(S.R8, 0x10), 0xFFFFFFFF)
        -- 0x00057040 JAL
        S.pc = 0x56b50
        return
end
EsoDoom.AotBlockInsnCounts[0x5703c] = 2

EsoDoom.AotBlocks[0x57044] = function(S)
        -- 0x00057044 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057048 JAL
        S.pc = 0x56b0c
        return
end
EsoDoom.AotBlockInsnCounts[0x57044] = 2

EsoDoom.AotBlocks[0x5704c] = function(S)
        -- 0x0005704c JAL
        S.R1 = 0x57050
        S.pc = 0x56890
        return
end
EsoDoom.AotBlockInsnCounts[0x5704c] = 1

EsoDoom.AotBlocks[0x57050] = function(S)
        -- 0x00057050 ADDI
        S.R8 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00057054 LW
        S.R22 = S.mem[(S.R18 + (4))] or 0
        -- 0x00057058 JAL
        S.pc = 0x5701c
        return
end
EsoDoom.AotBlockInsnCounts[0x57050] = 3

EsoDoom.AotBlocks[0x5705c] = function(S)
        -- 0x0005705c ADDI
        S.R8 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x00057060 BEQ
        if S.R21 == S.R0 then S.pc = 0x56df0 else S.pc = 0x57064 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5705c] = 2

EsoDoom.AotBlocks[0x57064] = function(S)
        -- 0x00057064 ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00057068 JAL
        S.pc = 0x56df8
        return
end
EsoDoom.AotBlockInsnCounts[0x57064] = 2

EsoDoom.AotBlocks[0x5706c] = function(S)
        -- 0x0005706c ANDI
        S.R15 = EsoDoom.BitAnd(S.R21, 0x2)
        -- 0x00057070 BEQ
        if S.R15 == S.R0 then S.pc = 0x5703c else S.pc = 0x57074 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5706c] = 2

EsoDoom.AotBlocks[0x57074] = function(S)
        -- 0x00057074 LW
        S.R15 = S.mem[(S.R20 + (0))] or 0
        -- 0x00057078 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R21, S.R15), 0xFFFFFFFF)
        -- 0x0005707c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00057080 BNE
        if S.R15 ~= S.R0 then S.pc = 0x56e9c else S.pc = 0x57084 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57074] = 4

EsoDoom.AotBlocks[0x57084] = function(S)
        -- 0x00057084 ORI
        S.R8 = BitAnd(EsoDoom.BitOr(S.R8, 0x10), 0xFFFFFFFF)
        -- 0x00057088 JAL
        S.pc = 0x56b50
        return
end
EsoDoom.AotBlockInsnCounts[0x57084] = 2

EsoDoom.AotBlocks[0x5708c] = function(S)
        -- 0x0005708c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00057090 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00057094 JAL
        S.R1 = 0x57098
        S.pc = 0x587b0
        return
end
EsoDoom.AotBlockInsnCounts[0x5708c] = 3

EsoDoom.AotBlocks[0x57098] = function(S)
        -- 0x00057098 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005709c JAL
        S.pc = 0x56df8
        return
end
EsoDoom.AotBlockInsnCounts[0x57098] = 2

EsoDoom.AotBlocks[0x570a0] = function(S)
        -- 0x000570a0 ADDI
        S.R11 = BitAnd((S.R8 + (-2)), 0xFFFFFFFF)
        -- 0x000570a4 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000570a8 JAL
        S.R1 = 0x570ac
        S.pc = 0x587b0
        return
end
EsoDoom.AotBlockInsnCounts[0x570a0] = 3

EsoDoom.AotBlocks[0x570ac] = function(S)
        -- 0x000570ac BEQ
        if S.R10 == S.R0 then S.pc = 0x56d58 else S.pc = 0x570b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x570ac] = 1

EsoDoom.AotBlocks[0x570b0] = function(S)
        -- 0x000570b0 ADDI
        S.R21 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000570b4 JAL
        S.pc = 0x56d5c
        return
end
EsoDoom.AotBlockInsnCounts[0x570b0] = 2

EsoDoom.AotBlocks[0x570b8] = function(S)
        -- 0x000570b8 ADDI
        S.R8 = BitAnd((S.R0 + (33)), 0xFFFFFFFF)
        -- 0x000570bc JAL
        S.pc = 0x56b50
        return
end
EsoDoom.AotBlockInsnCounts[0x570b8] = 2

EsoDoom.AotBlocks[0x570c0] = function(S)
        -- 0x000570c0 ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000570c4 JAL
        S.pc = 0x56e98
        return
end
EsoDoom.AotBlockInsnCounts[0x570c0] = 2

EsoDoom.AotBlocks[0x570c8] = function(S)
        -- 0x000570c8 ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000570cc ADDI
        S.R20 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000570d0 JAL
        S.pc = 0x56bcc
        return
end
EsoDoom.AotBlockInsnCounts[0x570c8] = 3

EsoDoom.AotBlocks[0x570d4] = function(S)
        -- 0x000570d4 BNE
        if S.R27 ~= S.R0 then S.pc = 0x56dbc else S.pc = 0x570d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x570d4] = 1

EsoDoom.AotBlocks[0x570d8] = function(S)
        -- 0x000570d8 JAL
        S.pc = 0x56e78
        return
end
EsoDoom.AotBlockInsnCounts[0x570d8] = 1

EsoDoom.AotBlocks[0x570dc] = function(S)
        -- 0x000570dc LW
        S.R15 = S.mem[(S.R19 + (8))] or 0
        -- 0x000570e0 BGE
        do local a = S.R16; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5715c else S.pc = 0x570e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x570dc] = 2

EsoDoom.AotBlocks[0x570e4] = function(S)
        -- 0x000570e4 SLLI
        S.R14 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x000570e8 ADDI
        S.R15 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x000570ec ADD
        S.R14 = BitAnd((S.R19 + S.R14), 0xFFFFFFFF)
        -- 0x000570f0 SW
        S.mem[(S.R19 + (16))] = S.R15
        -- 0x000570f4 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000570f8 SW
        S.mem[(S.R14 + (20))] = S.R13
        -- 0x000570fc ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00057100 ADDI
        S.R21 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00057104 BNE
        if S.R8 ~= S.R14 then S.pc = 0x56f00 else S.pc = 0x57108 end
        return
end
EsoDoom.AotBlockInsnCounts[0x570e4] = 9

EsoDoom.AotBlocks[0x57108] = function(S)
        -- 0x00057108 LW
        S.R15 = S.mem[(S.R18 + (0))] or 0
        -- 0x0005710c ADDI
        S.R8 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x00057110 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00057114 BNE
        if S.R15 ~= S.R9 then S.pc = 0x56b50 else S.pc = 0x57118 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57108] = 4

EsoDoom.AotBlocks[0x57118] = function(S)
        -- 0x00057118 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 5), 0xFFFFFFFF)
        -- 0x0005711c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00057120 ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00057124 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00057128 ADDI
        S.R8 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005712c SLL
        S.R8 = BitAnd((S.R8 * 2^(S.R9 % 0x20)), 0xFFFFFFFF)
        -- 0x00057130 AND
        S.R8 = EsoDoom.BitAnd(S.R8, S.R15)
        -- 0x00057134 SLTIU
        S.R8 = (S.R8 < 0x1) and 1 or 0
        -- 0x00057138 ADDI
        S.R8 = BitAnd((S.R8 + (33)), 0xFFFFFFFF)
        -- 0x0005713c JAL
        S.pc = 0x56b50
        return
end
EsoDoom.AotBlockInsnCounts[0x57118] = 10

EsoDoom.AotBlocks[0x57140] = function(S)
        -- 0x00057140 ORI
        S.R21 = BitAnd(EsoDoom.BitOr(S.R21, 0x2), 0xFFFFFFFF)
        -- 0x00057144 ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00057148 JAL
        S.pc = 0x57074
        return
end
EsoDoom.AotBlockInsnCounts[0x57140] = 3

EsoDoom.AotBlocks[0x5714c] = function(S)
        -- 0x0005714c ADDI
        S.R25 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00057150 JAL
        S.pc = 0x56a20
        return
end
EsoDoom.AotBlockInsnCounts[0x5714c] = 2

EsoDoom.AotBlocks[0x57154] = function(S)
        -- 0x00057154 ADDI
        S.R14 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00057158 JAL
        S.pc = 0x56a70
        return
end
EsoDoom.AotBlockInsnCounts[0x57154] = 2

EsoDoom.AotBlocks[0x5715c] = function(S)
        -- 0x0005715c LW
        S.R11 = S.mem[(S.R19 + (4))] or 0
        -- 0x00057160 ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00057164 SW
        S.mem[(S.R2 + (4))] = S.R16
        -- 0x00057168 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005716c SW
        S.mem[(S.R2 + (8))] = S.R17
        -- 0x00057170 JAL
        S.R1 = 0x57174
        S.pc = 0x57540
        return
end
EsoDoom.AotBlockInsnCounts[0x5715c] = 6

EsoDoom.AotBlocks[0x57174] = function(S)
        -- 0x00057174 LW
        S.R16 = S.mem[(S.R2 + (4))] or 0
        -- 0x00057178 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005717c BEQ
        if S.R10 == S.R0 then S.pc = 0x57220 else S.pc = 0x57180 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57174] = 3

EsoDoom.AotBlocks[0x57180] = function(S)
        -- 0x00057180 LW
        S.R12 = S.mem[(S.R19 + (16))] or 0
        -- 0x00057184 ADDI
        S.R11 = BitAnd((S.R19 + (12)), 0xFFFFFFFF)
        -- 0x00057188 ADDI
        S.R10 = BitAnd((S.R10 + (12)), 0xFFFFFFFF)
        -- 0x0005718c ADDI
        S.R12 = BitAnd((S.R12 + (2)), 0xFFFFFFFF)
        -- 0x00057190 SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00057194 SW
        S.mem[(S.R2 + (4))] = S.R16
        -- 0x00057198 JAL
        S.R1 = 0x5719c
        S.pc = 0x548d4
        return
end
EsoDoom.AotBlockInsnCounts[0x57180] = 7

EsoDoom.AotBlocks[0x5719c] = function(S)
        -- 0x0005719c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000571a0 ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000571a4 JAL
        S.R1 = 0x571a8
        S.pc = 0x575ec
        return
end
EsoDoom.AotBlockInsnCounts[0x5719c] = 3

EsoDoom.AotBlocks[0x571a8] = function(S)
        -- 0x000571a8 LW
        S.R15 = S.mem[(S.R20 + (16))] or 0
        -- 0x000571ac ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000571b0 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000571b4 SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000571b8 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x000571bc ADD
        S.R14 = BitAnd((S.R20 + S.R14), 0xFFFFFFFF)
        -- 0x000571c0 SW
        S.mem[(S.R20 + (16))] = S.R15
        -- 0x000571c4 SW
        S.mem[(S.R14 + (20))] = S.R12
        -- 0x000571c8 LW
        S.R16 = S.mem[(S.R2 + (4))] or 0
        -- 0x000571cc LW
        S.R17 = S.mem[(S.R2 + (8))] or 0
        -- 0x000571d0 ADDI
        S.R21 = BitAnd((S.R20 + (20)), 0xFFFFFFFF)
        -- 0x000571d4 ADDI
        S.R19 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000571d8 BEQ
        if S.R8 == S.R13 then S.pc = 0x57108 else S.pc = 0x571dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x571a8] = 13

EsoDoom.AotBlocks[0x571dc] = function(S)
        -- 0x000571dc BGE
        do local a = S.R16; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x56edc else S.pc = 0x571e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x571dc] = 1

EsoDoom.AotBlocks[0x571e0] = function(S)
        -- 0x000571e0 JAL
        S.pc = 0x56f00
        return
end
EsoDoom.AotBlockInsnCounts[0x571e0] = 1

EsoDoom.AotBlocks[0x571e4] = function(S)
        -- 0x000571e4 SW
        S.mem[(S.R19 + (16))] = S.R0
        -- 0x000571e8 SW
        S.mem[(S.R19 + (20))] = S.R0
        -- 0x000571ec JAL
        S.pc = 0x56f74
        return
end
EsoDoom.AotBlockInsnCounts[0x571e4] = 3

EsoDoom.AotBlocks[0x571e8] = function(S)
        -- 0x000571e8 SW
        S.mem[(S.R19 + (20))] = S.R0
        -- 0x000571ec JAL
        S.pc = 0x56f74
        return
end
EsoDoom.AotBlockInsnCounts[0x571e8] = 2

EsoDoom.AotBlocks[0x571f0] = function(S)
        -- 0x000571f0 SW
        S.mem[(S.R21 + (0))] = S.R12
        -- 0x000571f4 BEQ
        if S.R12 == S.R0 then S.pc = 0x571e4 else S.pc = 0x571f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x571f0] = 2

EsoDoom.AotBlocks[0x571f8] = function(S)
        -- 0x000571f8 ADDI
        S.R15 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000571fc ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00057200 JAL
        S.pc = 0x56f64
        return
end
EsoDoom.AotBlockInsnCounts[0x571f8] = 3

EsoDoom.AotBlocks[0x57204] = function(S)
        -- 0x00057204 AUIPC
        S.R13 = 0x6a204
        -- 0x00057208 ADDI
        S.R13 = BitAnd((S.R13 + (1492)), 0xFFFFFFFF)
        -- 0x0005720c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057210 ADDI
        S.R11 = BitAnd((S.R0 + (228)), 0xFFFFFFFF)
        -- 0x00057214 AUIPC
        S.R10 = 0x6a214
        -- 0x00057218 ADDI
        S.R10 = BitAnd((S.R10 + (1684)), 0xFFFFFFFF)
        -- 0x0005721c JAL
        S.R1 = 0x57220
        S.pc = 0x5e264
        return
end
EsoDoom.AotBlockInsnCounts[0x57204] = 7

EsoDoom.AotBlocks[0x57220] = function(S)
        -- 0x00057220 AUIPC
        S.R13 = 0x6a220
        -- 0x00057224 ADDI
        S.R13 = BitAnd((S.R13 + (1464)), 0xFFFFFFFF)
        -- 0x00057228 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005722c ADDI
        S.R11 = BitAnd((S.R0 + (132)), 0xFFFFFFFF)
        -- 0x00057230 AUIPC
        S.R10 = 0x6a230
        -- 0x00057234 ADDI
        S.R10 = BitAnd((S.R10 + (1656)), 0xFFFFFFFF)
        -- 0x00057238 JAL
        S.R1 = 0x5723c
        S.pc = 0x5e264
        return
end
EsoDoom.AotBlockInsnCounts[0x57220] = 7

EsoDoom.AotBlocks[0x5723c] = function(S)
        -- 0x0005723c LW
        S.R14 = S.mem[(S.R10 + (0))] or 0
        -- 0x00057240 ADDI
        S.R16 = BitAnd((S.R0 + (25)), 0xFFFFFFFF)
        -- 0x00057244 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00057248 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005724c ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00057250 BEQ
        if S.R13 == S.R0 then S.pc = 0x57278 else S.pc = 0x57254 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5723c] = 6

EsoDoom.AotBlocks[0x57244] = function(S)
        -- 0x00057244 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00057248 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005724c ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00057250 BEQ
        if S.R13 == S.R0 then S.pc = 0x57278 else S.pc = 0x57254 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57244] = 4

EsoDoom.AotBlocks[0x57254] = function(S)
        -- 0x00057254 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00057258 ADDI
        S.R12 = BitAnd((S.R15 + (-65)), 0xFFFFFFFF)
        -- 0x0005725c BGEU
        if S.R16 >= S.R12 then S.pc = 0x5726c else S.pc = 0x57260 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57254] = 3

EsoDoom.AotBlocks[0x57260] = function(S)
        -- 0x00057260 BEQ
        if S.R15 == S.R13 then S.pc = 0x57244 else S.pc = 0x57264 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57260] = 1

EsoDoom.AotBlocks[0x57264] = function(S)
        -- 0x00057264 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057268 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57264] = 2

EsoDoom.AotBlocks[0x5726c] = function(S)
        -- 0x0005726c ADDI
        S.R15 = BitAnd((S.R15 + (32)), 0xFFFFFFFF)
        -- 0x00057270 BEQ
        if S.R15 == S.R13 then S.pc = 0x57244 else S.pc = 0x57274 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5726c] = 2

EsoDoom.AotBlocks[0x57274] = function(S)
        -- 0x00057274 JAL
        S.pc = 0x57264
        return
end
EsoDoom.AotBlockInsnCounts[0x57274] = 1

EsoDoom.AotBlocks[0x57278] = function(S)
        -- 0x00057278 SW
        S.mem[(S.R10 + (0))] = S.R14
        -- 0x0005727c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00057280 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57278] = 3

EsoDoom.AotBlocks[0x57284] = function(S)
        -- 0x00057284 LW
        S.R14 = S.mem[(S.R11 + (0))] or 0
        -- 0x00057288 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0005728c SW
        S.mem[(S.R2 + (0))] = S.R19
        -- 0x00057290 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 5), 0xFFFFFFFF)
        -- 0x00057294 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00057298 SW
        S.mem[(S.R2 + (12))] = S.R8
        -- 0x0005729c ANDI
        S.R19 = EsoDoom.BitAnd(S.R14, 0x1f)
        -- 0x000572a0 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x000572a4 BNE
        if S.R19 ~= S.R0 then S.pc = 0x57410 else S.pc = 0x572a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57284] = 9

EsoDoom.AotBlocks[0x572a8] = function(S)
        -- 0x000572a8 ADDI
        S.R28 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x000572ac ADDI
        S.R8 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000572b0 LW
        S.R11 = S.mem[(S.R10 + (0))] or 0
        -- 0x000572b4 SW
        S.mem[(S.R8 + (-4))] = S.R0
        -- 0x000572b8 LBU
        do local a = S.R11 + (1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000572bc BEQ
        if S.R13 == S.R0 then S.pc = 0x57450 else S.pc = 0x572c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x572a8] = 6

EsoDoom.AotBlocks[0x572b0] = function(S)
        -- 0x000572b0 LW
        S.R11 = S.mem[(S.R10 + (0))] or 0
        -- 0x000572b4 SW
        S.mem[(S.R8 + (-4))] = S.R0
        -- 0x000572b8 LBU
        do local a = S.R11 + (1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000572bc BEQ
        if S.R13 == S.R0 then S.pc = 0x57450 else S.pc = 0x572c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x572b0] = 4

EsoDoom.AotBlocks[0x572c0] = function(S)
        -- 0x000572c0 SW
        S.mem[(S.R2 + (8))] = S.R9
        -- 0x000572c4 SW
        S.mem[(S.R2 + (4))] = S.R18
        -- 0x000572c8 ADDI
        S.R29 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x000572cc ADDI
        S.R16 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x000572d0 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000572d4 ADDI
        S.R5 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000572d8 ADDI
        S.R30 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000572dc AUIPC
        S.R31 = 0x47c2dc
        -- 0x000572e0 ADDI
        S.R31 = BitAnd((S.R31 + (1332)), 0xFFFFFFFF)
        -- 0x000572e4 ADDI
        S.R9 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000572e8 ADDI
        S.R7 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x000572ec ADD
        S.R15 = BitAnd((S.R31 + S.R13), 0xFFFFFFFF)
        -- 0x000572f0 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000572f4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x573d4 else S.pc = 0x572f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x572c0] = 14

EsoDoom.AotBlocks[0x572ec] = function(S)
        -- 0x000572ec ADD
        S.R15 = BitAnd((S.R31 + S.R13), 0xFFFFFFFF)
        -- 0x000572f0 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000572f4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x573d4 else S.pc = 0x572f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x572ec] = 3

EsoDoom.AotBlocks[0x572f8] = function(S)
        -- 0x000572f8 BLTU
        if S.R7 < S.R13 then S.pc = 0x57440 else S.pc = 0x572fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x572f8] = 1

EsoDoom.AotBlocks[0x572fc] = function(S)
        -- 0x000572fc BGE
        do local a = S.R5; local b = S.R30
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5735c else S.pc = 0x57300 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x572fc] = 1

EsoDoom.AotBlocks[0x57300] = function(S)
        -- 0x00057300 BGEU
        if S.R16 >= S.R29 then S.pc = 0x57340 else S.pc = 0x57304 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57300] = 1

EsoDoom.AotBlocks[0x57304] = function(S)
        -- 0x00057304 SLTI
        do local a = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          S.R15 = (a < (8)) and 1 or 0 end
        -- 0x00057308 BEQ
        if S.R15 == S.R0 then S.pc = 0x57340 else S.pc = 0x5730c end
        return
end
EsoDoom.AotBlockInsnCounts[0x57304] = 2

EsoDoom.AotBlocks[0x5730c] = function(S)
        -- 0x0005730c SUB
        S.R14 = BitAnd((S.R9 - S.R14), 0xFFFFFFFF)
        -- 0x00057310 LW
        S.R17 = S.mem[(S.R16 + (0))] or 0
        -- 0x00057314 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00057318 SUB
        S.R18 = BitAnd((S.R7 - S.R14), 0xFFFFFFFF)
        -- 0x0005731c ADDI
        S.R15 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00057320 LW
        S.R6 = S.mem[(S.R15 + (4))] or 0
        -- 0x00057324 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00057328 SLL
        S.R13 = BitAnd((S.R6 * 2^(S.R18 % 0x20)), 0xFFFFFFFF)
        -- 0x0005732c OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R17), 0xFFFFFFFF)
        -- 0x00057330 SRL
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R6, S.R14 % 0x20), 0xFFFFFFFF)
        -- 0x00057334 SW
        S.mem[(S.R15 + (-4))] = S.R13
        -- 0x00057338 SW
        S.mem[(S.R15 + (0))] = S.R17
        -- 0x0005733c BLTU
        if S.R15 < S.R29 then S.pc = 0x57320 else S.pc = 0x57340 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5730c] = 13

EsoDoom.AotBlocks[0x57320] = function(S)
        -- 0x00057320 LW
        S.R6 = S.mem[(S.R15 + (4))] or 0
        -- 0x00057324 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00057328 SLL
        S.R13 = BitAnd((S.R6 * 2^(S.R18 % 0x20)), 0xFFFFFFFF)
        -- 0x0005732c OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R17), 0xFFFFFFFF)
        -- 0x00057330 SRL
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R6, S.R14 % 0x20), 0xFFFFFFFF)
        -- 0x00057334 SW
        S.mem[(S.R15 + (-4))] = S.R13
        -- 0x00057338 SW
        S.mem[(S.R15 + (0))] = S.R17
        -- 0x0005733c BLTU
        if S.R15 < S.R29 then S.pc = 0x57320 else S.pc = 0x57340 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57320] = 8

EsoDoom.AotBlocks[0x57340] = function(S)
        -- 0x00057340 ADDI
        S.R14 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00057344 BGEU
        if S.R12 >= S.R16 then S.pc = 0x5735c else S.pc = 0x57348 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57340] = 2

EsoDoom.AotBlocks[0x57348] = function(S)
        -- 0x00057348 ADDI
        S.R29 = BitAnd((S.R16 + (-4)), 0xFFFFFFFF)
        -- 0x0005734c SW
        S.mem[(S.R16 + (-4))] = S.R0
        -- 0x00057350 ADDI
        S.R5 = BitAnd((S.R30 + (0)), 0xFFFFFFFF)
        -- 0x00057354 ADDI
        S.R16 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x00057358 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005735c LBU
        do local a = S.R11 + (2); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00057360 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00057364 BNE
        if S.R13 ~= S.R0 then S.pc = 0x572ec else S.pc = 0x57368 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57348] = 8

EsoDoom.AotBlocks[0x5735c] = function(S)
        -- 0x0005735c LBU
        do local a = S.R11 + (2); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00057360 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00057364 BNE
        if S.R13 ~= S.R0 then S.pc = 0x572ec else S.pc = 0x57368 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5735c] = 3

EsoDoom.AotBlocks[0x57368] = function(S)
        -- 0x00057368 BEQ
        if S.R30 == S.R0 then S.pc = 0x57448 else S.pc = 0x5736c end
        return
end
EsoDoom.AotBlockInsnCounts[0x57368] = 1

EsoDoom.AotBlocks[0x5736c] = function(S)
        -- 0x0005736c BGEU
        if S.R16 >= S.R29 then S.pc = 0x57378 else S.pc = 0x57370 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5736c] = 1

EsoDoom.AotBlocks[0x57370] = function(S)
        -- 0x00057370 SLTI
        do local a = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          S.R15 = (a < (8)) and 1 or 0 end
        -- 0x00057374 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5747c else S.pc = 0x57378 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57370] = 2

EsoDoom.AotBlocks[0x57378] = function(S)
        -- 0x00057378 BGEU
        if S.R12 >= S.R16 then S.pc = 0x5741c else S.pc = 0x5737c end
        return
end
EsoDoom.AotBlockInsnCounts[0x57378] = 1

EsoDoom.AotBlocks[0x5737c] = function(S)
        -- 0x0005737c ADDI
        S.R14 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00057380 ADDI
        S.R15 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00057384 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00057388 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0005738c ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00057390 SW
        S.mem[(S.R14 + (-4))] = S.R13
        -- 0x00057394 BGEU
        if S.R28 >= S.R15 then S.pc = 0x57384 else S.pc = 0x57398 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5737c] = 7

EsoDoom.AotBlocks[0x57384] = function(S)
        -- 0x00057384 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00057388 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0005738c ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00057390 SW
        S.mem[(S.R14 + (-4))] = S.R13
        -- 0x00057394 BGEU
        if S.R28 >= S.R15 then S.pc = 0x57384 else S.pc = 0x57398 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57384] = 5

EsoDoom.AotBlocks[0x57398] = function(S)
        -- 0x00057398 ADDI
        S.R13 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x0005739c ADDI
        S.R14 = BitAnd((S.R28 + (1)), 0xFFFFFFFF)
        -- 0x000573a0 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000573a4 BGEU
        if S.R14 >= S.R13 then S.pc = 0x574cc else S.pc = 0x573a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57398] = 4

EsoDoom.AotBlocks[0x573a8] = function(S)
        -- 0x000573a8 ADDI
        S.R14 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x000573ac ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000573b0 SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x000573b4 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x000573b8 BGEU
        if S.R28 >= S.R15 then S.pc = 0x573b0 else S.pc = 0x573bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x573a8] = 5

EsoDoom.AotBlocks[0x573b0] = function(S)
        -- 0x000573b0 SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x000573b4 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x000573b8 BGEU
        if S.R28 >= S.R15 then S.pc = 0x573b0 else S.pc = 0x573bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x573b0] = 3

EsoDoom.AotBlocks[0x573bc] = function(S)
        -- 0x000573bc LW
        S.R15 = S.mem[(S.R8 + (-4))] or 0
        -- 0x000573c0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5746c else S.pc = 0x573c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x573bc] = 2

EsoDoom.AotBlocks[0x573c0] = function(S)
        -- 0x000573c0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5746c else S.pc = 0x573c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x573c0] = 1

EsoDoom.AotBlocks[0x573c4] = function(S)
        -- 0x000573c4 BEQ
        if S.R12 == S.R28 then S.pc = 0x57464 else S.pc = 0x573c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x573c4] = 1

EsoDoom.AotBlocks[0x573c8] = function(S)
        -- 0x000573c8 ADDI
        S.R28 = BitAnd((S.R28 + (-4)), 0xFFFFFFFF)
        -- 0x000573cc LW
        S.R15 = S.mem[(S.R28 + (0))] or 0
        -- 0x000573d0 JAL
        S.pc = 0x573c0
        return
end
EsoDoom.AotBlockInsnCounts[0x573c8] = 3

EsoDoom.AotBlocks[0x573d4] = function(S)
        -- 0x000573d4 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000573d8 ADDI
        S.R30 = BitAnd((S.R30 + (1)), 0xFFFFFFFF)
        -- 0x000573dc BLT
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x573f8 else S.pc = 0x573e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x573d4] = 3

EsoDoom.AotBlocks[0x573e0] = function(S)
        -- 0x000573e0 LW
        S.R13 = S.mem[(S.R16 + (0))] or 0
        -- 0x000573e4 SLLI
        S.R13 = BitAnd((S.R13 * 16), 0xFFFFFFFF)
        -- 0x000573e8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x000573ec OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x000573f0 SW
        S.mem[(S.R16 + (0))] = S.R15
        -- 0x000573f4 JAL
        S.pc = 0x5735c
        return
end
EsoDoom.AotBlockInsnCounts[0x573e0] = 6

EsoDoom.AotBlocks[0x573e8] = function(S)
        -- 0x000573e8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x000573ec OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x000573f0 SW
        S.mem[(S.R16 + (0))] = S.R15
        -- 0x000573f4 JAL
        S.pc = 0x5735c
        return
end
EsoDoom.AotBlockInsnCounts[0x573e8] = 4

EsoDoom.AotBlocks[0x573f8] = function(S)
        -- 0x000573f8 BGEU
        if S.R12 >= S.R16 then S.pc = 0x5735c else S.pc = 0x573fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x573f8] = 1

EsoDoom.AotBlocks[0x573fc] = function(S)
        -- 0x000573fc SW
        S.mem[(S.R16 + (-4))] = S.R0
        -- 0x00057400 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057404 ADDI
        S.R16 = BitAnd((S.R16 + (-4)), 0xFFFFFFFF)
        -- 0x00057408 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005740c JAL
        S.pc = 0x573e8
        return
end
EsoDoom.AotBlockInsnCounts[0x573fc] = 5

EsoDoom.AotBlocks[0x57410] = function(S)
        -- 0x00057410 ADDI
        S.R8 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00057414 ADDI
        S.R28 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00057418 JAL
        S.pc = 0x572b0
        return
end
EsoDoom.AotBlockInsnCounts[0x57410] = 3

EsoDoom.AotBlocks[0x5741c] = function(S)
        -- 0x0005741c LW
        S.R15 = S.mem[(S.R8 + (-4))] or 0
        -- 0x00057420 BEQ
        if S.R19 == S.R0 then S.pc = 0x573c0 else S.pc = 0x57424 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5741c] = 2

EsoDoom.AotBlocks[0x57424] = function(S)
        -- 0x00057424 ADDI
        S.R13 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00057428 SUB
        S.R13 = BitAnd((S.R13 - S.R19), 0xFFFFFFFF)
        -- 0x0005742c ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00057430 SRL
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, S.R13 % 0x20), 0xFFFFFFFF)
        -- 0x00057434 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x00057438 SW
        S.mem[(S.R8 + (-4))] = S.R15
        -- 0x0005743c JAL
        S.pc = 0x573c0
        return
end
EsoDoom.AotBlockInsnCounts[0x57424] = 7

EsoDoom.AotBlocks[0x57440] = function(S)
        -- 0x00057440 ADDI
        S.R15 = BitAnd((S.R0 + (41)), 0xFFFFFFFF)
        -- 0x00057444 BEQ
        if S.R13 == S.R15 then S.pc = 0x574c0 else S.pc = 0x57448 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57440] = 2

EsoDoom.AotBlocks[0x57448] = function(S)
        -- 0x00057448 LW
        S.R9 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005744c LW
        S.R18 = S.mem[(S.R2 + (4))] or 0
        -- 0x00057450 ADDI
        S.R10 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00057454 LW
        S.R8 = S.mem[(S.R2 + (12))] or 0
        -- 0x00057458 LW
        S.R19 = S.mem[(S.R2 + (0))] or 0
        -- 0x0005745c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00057460 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57448] = 7

EsoDoom.AotBlocks[0x57450] = function(S)
        -- 0x00057450 ADDI
        S.R10 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00057454 LW
        S.R8 = S.mem[(S.R2 + (12))] or 0
        -- 0x00057458 LW
        S.R19 = S.mem[(S.R2 + (0))] or 0
        -- 0x0005745c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00057460 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57450] = 5

EsoDoom.AotBlocks[0x57454] = function(S)
        -- 0x00057454 LW
        S.R8 = S.mem[(S.R2 + (12))] or 0
        -- 0x00057458 LW
        S.R19 = S.mem[(S.R2 + (0))] or 0
        -- 0x0005745c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00057460 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57454] = 4

EsoDoom.AotBlocks[0x57464] = function(S)
        -- 0x00057464 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00057468 SW
        S.mem[(S.R12 + (0))] = S.R15
        -- 0x0005746c LW
        S.R9 = S.mem[(S.R2 + (8))] or 0
        -- 0x00057470 LW
        S.R18 = S.mem[(S.R2 + (4))] or 0
        -- 0x00057474 ADDI
        S.R10 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00057478 JAL
        S.pc = 0x57454
        return
end
EsoDoom.AotBlockInsnCounts[0x57464] = 6

EsoDoom.AotBlocks[0x5746c] = function(S)
        -- 0x0005746c LW
        S.R9 = S.mem[(S.R2 + (8))] or 0
        -- 0x00057470 LW
        S.R18 = S.mem[(S.R2 + (4))] or 0
        -- 0x00057474 ADDI
        S.R10 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00057478 JAL
        S.pc = 0x57454
        return
end
EsoDoom.AotBlockInsnCounts[0x5746c] = 4

EsoDoom.AotBlocks[0x57474] = function(S)
        -- 0x00057474 ADDI
        S.R10 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00057478 JAL
        S.pc = 0x57454
        return
end
EsoDoom.AotBlockInsnCounts[0x57474] = 2

EsoDoom.AotBlocks[0x5747c] = function(S)
        -- 0x0005747c ADDI
        S.R17 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00057480 SUB
        S.R17 = BitAnd((S.R17 - S.R14), 0xFFFFFFFF)
        -- 0x00057484 LW
        S.R13 = S.mem[(S.R16 + (0))] or 0
        -- 0x00057488 SLLI
        S.R17 = BitAnd((S.R17 * 4), 0xFFFFFFFF)
        -- 0x0005748c ADDI
        S.R6 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00057490 SUB
        S.R6 = BitAnd((S.R6 - S.R17), 0xFFFFFFFF)
        -- 0x00057494 ADDI
        S.R15 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00057498 LW
        S.R11 = S.mem[(S.R15 + (4))] or 0
        -- 0x0005749c ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x000574a0 SLL
        S.R14 = BitAnd((S.R11 * 2^(S.R6 % 0x20)), 0xFFFFFFFF)
        -- 0x000574a4 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x000574a8 SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R11, S.R17 % 0x20), 0xFFFFFFFF)
        -- 0x000574ac SW
        S.mem[(S.R15 + (-4))] = S.R14
        -- 0x000574b0 SW
        S.mem[(S.R15 + (0))] = S.R13
        -- 0x000574b4 BLTU
        if S.R15 < S.R29 then S.pc = 0x57498 else S.pc = 0x574b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5747c] = 15

EsoDoom.AotBlocks[0x57498] = function(S)
        -- 0x00057498 LW
        S.R11 = S.mem[(S.R15 + (4))] or 0
        -- 0x0005749c ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x000574a0 SLL
        S.R14 = BitAnd((S.R11 * 2^(S.R6 % 0x20)), 0xFFFFFFFF)
        -- 0x000574a4 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x000574a8 SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R11, S.R17 % 0x20), 0xFFFFFFFF)
        -- 0x000574ac SW
        S.mem[(S.R15 + (-4))] = S.R14
        -- 0x000574b0 SW
        S.mem[(S.R15 + (0))] = S.R13
        -- 0x000574b4 BLTU
        if S.R15 < S.R29 then S.pc = 0x57498 else S.pc = 0x574b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57498] = 8

EsoDoom.AotBlocks[0x574b8] = function(S)
        -- 0x000574b8 BLTU
        if S.R12 < S.R16 then S.pc = 0x5737c else S.pc = 0x574bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x574b8] = 1

EsoDoom.AotBlocks[0x574bc] = function(S)
        -- 0x000574bc JAL
        S.pc = 0x5741c
        return
end
EsoDoom.AotBlockInsnCounts[0x574bc] = 1

EsoDoom.AotBlocks[0x574c0] = function(S)
        -- 0x000574c0 ADDI
        S.R11 = BitAnd((S.R11 + (2)), 0xFFFFFFFF)
        -- 0x000574c4 SW
        S.mem[(S.R10 + (0))] = S.R11
        -- 0x000574c8 JAL
        S.pc = 0x57368
        return
end
EsoDoom.AotBlockInsnCounts[0x574c0] = 3

EsoDoom.AotBlocks[0x574cc] = function(S)
        -- 0x000574cc SUB
        S.R16 = BitAnd((S.R28 - S.R16), 0xFFFFFFFF)
        -- 0x000574d0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R16, 0xfffffffc)
        -- 0x000574d4 JAL
        S.pc = 0x573a8
        return
end
EsoDoom.AotBlockInsnCounts[0x574cc] = 3

EsoDoom.AotBlocks[0x574d8] = function(S)
        -- 0x000574d8 BEQ
        if S.R11 == S.R0 then S.pc = 0x574f8 else S.pc = 0x574dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x574d8] = 1

EsoDoom.AotBlocks[0x574dc] = function(S)
        -- 0x000574dc BEQ
        if S.R12 == S.R0 then S.pc = 0x57520 else S.pc = 0x574e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x574dc] = 1

EsoDoom.AotBlocks[0x574e0] = function(S)
        -- 0x000574e0 BEQ
        if S.R13 == S.R0 then S.pc = 0x57530 else S.pc = 0x574e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x574e0] = 1

EsoDoom.AotBlocks[0x574e4] = function(S)
        -- 0x000574e4 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000574e8 SW
        S.mem[(S.R11 + (0))] = S.R15
        -- 0x000574ec LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000574f0 SLTU
        S.R10 = (S.R0 < S.R10) and 1 or 0
        -- 0x000574f4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x574e4] = 5

EsoDoom.AotBlocks[0x574f8] = function(S)
        -- 0x000574f8 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000574fc ADDI
        S.R11 = BitAnd((S.R2 + (12)), 0xFFFFFFFF)
        -- 0x00057500 BEQ
        if S.R12 == S.R0 then S.pc = 0x57528 else S.pc = 0x57504 end
        return
end
EsoDoom.AotBlockInsnCounts[0x574f8] = 3

EsoDoom.AotBlocks[0x57504] = function(S)
        -- 0x00057504 BEQ
        if S.R13 == S.R0 then S.pc = 0x57538 else S.pc = 0x57508 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57504] = 1

EsoDoom.AotBlocks[0x57508] = function(S)
        -- 0x00057508 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005750c SW
        S.mem[(S.R11 + (0))] = S.R15
        -- 0x00057510 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00057514 SLTU
        S.R10 = (S.R0 < S.R10) and 1 or 0
        -- 0x00057518 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0005751c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57508] = 6

EsoDoom.AotBlocks[0x57518] = function(S)
        -- 0x00057518 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0005751c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57518] = 2

EsoDoom.AotBlocks[0x57520] = function(S)
        -- 0x00057520 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057524 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57520] = 2

EsoDoom.AotBlocks[0x57528] = function(S)
        -- 0x00057528 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005752c JAL
        S.pc = 0x57518
        return
end
EsoDoom.AotBlockInsnCounts[0x57528] = 2

EsoDoom.AotBlocks[0x57530] = function(S)
        -- 0x00057530 ADDI
        S.R10 = BitAnd((S.R0 + (-2)), 0xFFFFFFFF)
        -- 0x00057534 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57530] = 2

EsoDoom.AotBlocks[0x57538] = function(S)
        -- 0x00057538 ADDI
        S.R10 = BitAnd((S.R0 + (-2)), 0xFFFFFFFF)
        -- 0x0005753c JAL
        S.pc = 0x57518
        return
end
EsoDoom.AotBlockInsnCounts[0x57538] = 2

EsoDoom.AotBlocks[0x57540] = function(S)
        -- 0x00057540 LW
        S.R15 = S.mem[(S.R10 + (68))] or 0
        -- 0x00057544 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00057548 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0005754c ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00057550 ADDI
        S.R13 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00057554 BEQ
        if S.R15 == S.R0 then S.pc = 0x57584 else S.pc = 0x57558 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57540] = 6

EsoDoom.AotBlocks[0x57558] = function(S)
        -- 0x00057558 SLLI
        S.R12 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0005755c ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00057560 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x00057564 BEQ
        if S.R10 == S.R0 then S.pc = 0x575b4 else S.pc = 0x57568 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57558] = 4

EsoDoom.AotBlocks[0x57568] = function(S)
        -- 0x00057568 LW
        S.R14 = S.mem[(S.R10 + (0))] or 0
        -- 0x0005756c SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x00057570 SW
        S.mem[(S.R10 + (16))] = S.R0
        -- 0x00057574 SW
        S.mem[(S.R10 + (12))] = S.R0
        -- 0x00057578 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005757c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00057580 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57568] = 7

EsoDoom.AotBlocks[0x57570] = function(S)
        -- 0x00057570 SW
        S.mem[(S.R10 + (16))] = S.R0
        -- 0x00057574 SW
        S.mem[(S.R10 + (12))] = S.R0
        -- 0x00057578 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005757c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00057580 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57570] = 5

EsoDoom.AotBlocks[0x57578] = function(S)
        -- 0x00057578 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005757c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00057580 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57578] = 3

EsoDoom.AotBlocks[0x57584] = function(S)
        -- 0x00057584 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x00057588 ADDI
        S.R12 = BitAnd((S.R0 + (33)), 0xFFFFFFFF)
        -- 0x0005758c ADDI
        S.R11 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00057590 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00057594 JAL
        S.R1 = 0x57598
        S.pc = 0x4ba84
        return
end
EsoDoom.AotBlockInsnCounts[0x57584] = 5

EsoDoom.AotBlocks[0x57598] = function(S)
        -- 0x00057598 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005759c LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x000575a0 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000575a4 SW
        S.mem[(S.R14 + (68))] = S.R10
        -- 0x000575a8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x57558 else S.pc = 0x575ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x57598] = 5

EsoDoom.AotBlocks[0x575ac] = function(S)
        -- 0x000575ac ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000575b0 JAL
        S.pc = 0x57578
        return
end
EsoDoom.AotBlockInsnCounts[0x575ac] = 2

EsoDoom.AotBlocks[0x575b4] = function(S)
        -- 0x000575b4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000575b8 SLL
        S.R15 = BitAnd((S.R11 * 2^(S.R13 % 0x20)), 0xFFFFFFFF)
        -- 0x000575bc ADDI
        S.R12 = BitAnd((S.R15 + (5)), 0xFFFFFFFF)
        -- 0x000575c0 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000575c4 SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x000575c8 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x000575cc SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x000575d0 JAL
        S.R1 = 0x575d4
        S.pc = 0x4ba84
        return
end
EsoDoom.AotBlockInsnCounts[0x575b4] = 8

EsoDoom.AotBlocks[0x575d4] = function(S)
        -- 0x000575d4 BEQ
        if S.R10 == S.R0 then S.pc = 0x575ac else S.pc = 0x575d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x575d4] = 1

EsoDoom.AotBlocks[0x575d8] = function(S)
        -- 0x000575d8 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x000575dc LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x000575e0 SW
        S.mem[(S.R10 + (4))] = S.R13
        -- 0x000575e4 SW
        S.mem[(S.R10 + (8))] = S.R15
        -- 0x000575e8 JAL
        S.pc = 0x57570
        return
end
EsoDoom.AotBlockInsnCounts[0x575d8] = 5

EsoDoom.AotBlocks[0x575ec] = function(S)
        -- 0x000575ec BEQ
        if S.R11 == S.R0 then S.pc = 0x5760c else S.pc = 0x575f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x575ec] = 1

EsoDoom.AotBlocks[0x575f0] = function(S)
        -- 0x000575f0 LW
        S.R14 = S.mem[(S.R11 + (4))] or 0
        -- 0x000575f4 LW
        S.R15 = S.mem[(S.R10 + (68))] or 0
        -- 0x000575f8 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000575fc ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00057600 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00057604 SW
        S.mem[(S.R11 + (0))] = S.R14
        -- 0x00057608 SW
        S.mem[(S.R15 + (0))] = S.R11
        -- 0x0005760c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x575f0] = 8

EsoDoom.AotBlocks[0x5760c] = function(S)
        -- 0x0005760c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5760c] = 1

EsoDoom.AotBlocks[0x57610] = function(S)
        -- 0x00057610 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00057614 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00057618 LW
        S.R19 = S.mem[(S.R11 + (16))] or 0
        -- 0x0005761c SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00057620 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00057624 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00057628 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0005762c SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00057630 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x00057634 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00057638 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x0005763c ADDI
        S.R20 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00057640 ADDI
        S.R8 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00057644 ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00057648 ADDI
        S.R18 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005764c ADDI
        S.R9 = BitAnd((S.R11 + (20)), 0xFFFFFFFF)
        -- 0x00057650 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057654 LW
        S.R22 = S.mem[(S.R9 + (0))] or 0
        -- 0x00057658 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005765c ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x00057660 SLLI
        S.R10 = BitAnd((S.R22 * 65536), 0xFFFFFFFF)
        -- 0x00057664 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00057668 JAL
        S.R1 = 0x5766c
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x57610] = 23

EsoDoom.AotBlocks[0x57654] = function(S)
        -- 0x00057654 LW
        S.R22 = S.mem[(S.R9 + (0))] or 0
        -- 0x00057658 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005765c ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x00057660 SLLI
        S.R10 = BitAnd((S.R22 * 65536), 0xFFFFFFFF)
        -- 0x00057664 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00057668 JAL
        S.R1 = 0x5766c
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x57654] = 6

EsoDoom.AotBlocks[0x5766c] = function(S)
        -- 0x0005766c ADD
        S.R8 = BitAnd((S.R10 + S.R8), 0xFFFFFFFF)
        -- 0x00057670 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00057674 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R22, 16), 0xFFFFFFFF)
        -- 0x00057678 JAL
        S.R1 = 0x5767c
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x5766c] = 4

EsoDoom.AotBlocks[0x5767c] = function(S)
        -- 0x0005767c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x00057680 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00057684 SLLI
        S.R8 = BitAnd((S.R8 * 65536), 0xFFFFFFFF)
        -- 0x00057688 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x0005768c SLLI
        S.R15 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00057690 ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x00057694 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x00057698 SW
        S.mem[(S.R9 + (-4))] = S.R15
        -- 0x0005769c SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x000576a0 BLT
        do local a = S.R21; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x57654 else S.pc = 0x576a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5767c] = 10

EsoDoom.AotBlocks[0x576a4] = function(S)
        -- 0x000576a4 BEQ
        if S.R8 == S.R0 then S.pc = 0x576c4 else S.pc = 0x576a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x576a4] = 1

EsoDoom.AotBlocks[0x576a8] = function(S)
        -- 0x000576a8 LW
        S.R15 = S.mem[(S.R20 + (8))] or 0
        -- 0x000576ac BGE
        do local a = S.R19; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x576f4 else S.pc = 0x576b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x576a8] = 2

EsoDoom.AotBlocks[0x576b0] = function(S)
        -- 0x000576b0 SLLI
        S.R15 = BitAnd((S.R19 * 4), 0xFFFFFFFF)
        -- 0x000576b4 ADD
        S.R15 = BitAnd((S.R20 + S.R15), 0xFFFFFFFF)
        -- 0x000576b8 SW
        S.mem[(S.R15 + (20))] = S.R8
        -- 0x000576bc ADDI
        S.R19 = BitAnd((S.R19 + (1)), 0xFFFFFFFF)
        -- 0x000576c0 SW
        S.mem[(S.R20 + (16))] = S.R19
        -- 0x000576c4 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x000576c8 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x000576cc LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x000576d0 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x000576d4 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x000576d8 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x000576dc LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x000576e0 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x000576e4 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000576e8 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x000576ec ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x000576f0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x576b0] = 17

EsoDoom.AotBlocks[0x576c4] = function(S)
        -- 0x000576c4 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x000576c8 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x000576cc LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x000576d0 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x000576d4 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x000576d8 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x000576dc LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x000576e0 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x000576e4 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000576e8 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x000576ec ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x000576f0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x576c4] = 12

EsoDoom.AotBlocks[0x576f4] = function(S)
        -- 0x000576f4 LW
        S.R11 = S.mem[(S.R20 + (4))] or 0
        -- 0x000576f8 ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000576fc ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00057700 JAL
        S.R1 = 0x57704
        S.pc = 0x57540
        return
end
EsoDoom.AotBlockInsnCounts[0x576f4] = 4

EsoDoom.AotBlocks[0x57704] = function(S)
        -- 0x00057704 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00057708 BEQ
        if S.R10 == S.R0 then S.pc = 0x5775c else S.pc = 0x5770c end
        return
end
EsoDoom.AotBlockInsnCounts[0x57704] = 2

EsoDoom.AotBlocks[0x5770c] = function(S)
        -- 0x0005770c LW
        S.R12 = S.mem[(S.R20 + (16))] or 0
        -- 0x00057710 ADDI
        S.R11 = BitAnd((S.R20 + (12)), 0xFFFFFFFF)
        -- 0x00057714 ADDI
        S.R10 = BitAnd((S.R10 + (12)), 0xFFFFFFFF)
        -- 0x00057718 ADDI
        S.R12 = BitAnd((S.R12 + (2)), 0xFFFFFFFF)
        -- 0x0005771c SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00057720 JAL
        S.R1 = 0x57724
        S.pc = 0x548d4
        return
end
EsoDoom.AotBlockInsnCounts[0x5770c] = 6

EsoDoom.AotBlocks[0x57724] = function(S)
        -- 0x00057724 LW
        S.R14 = S.mem[(S.R20 + (4))] or 0
        -- 0x00057728 LW
        S.R15 = S.mem[(S.R23 + (68))] or 0
        -- 0x0005772c SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00057730 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00057734 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00057738 SW
        S.mem[(S.R20 + (0))] = S.R14
        -- 0x0005773c SW
        S.mem[(S.R15 + (0))] = S.R20
        -- 0x00057740 ADDI
        S.R20 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00057744 SLLI
        S.R15 = BitAnd((S.R19 * 4), 0xFFFFFFFF)
        -- 0x00057748 ADD
        S.R15 = BitAnd((S.R20 + S.R15), 0xFFFFFFFF)
        -- 0x0005774c SW
        S.mem[(S.R15 + (20))] = S.R8
        -- 0x00057750 ADDI
        S.R19 = BitAnd((S.R19 + (1)), 0xFFFFFFFF)
        -- 0x00057754 SW
        S.mem[(S.R20 + (16))] = S.R19
        -- 0x00057758 JAL
        S.pc = 0x576c4
        return
end
EsoDoom.AotBlockInsnCounts[0x57724] = 14

EsoDoom.AotBlocks[0x5775c] = function(S)
        -- 0x0005775c AUIPC
        S.R13 = 0x6a75c
        -- 0x00057760 ADDI
        S.R13 = BitAnd((S.R13 + (124)), 0xFFFFFFFF)
        -- 0x00057764 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057768 ADDI
        S.R11 = BitAnd((S.R0 + (186)), 0xFFFFFFFF)
        -- 0x0005776c AUIPC
        S.R10 = 0x6a76c
        -- 0x00057770 ADDI
        S.R10 = BitAnd((S.R10 + (512)), 0xFFFFFFFF)
        -- 0x00057774 JAL
        S.R1 = 0x57778
        S.pc = 0x5e264
        return
end
EsoDoom.AotBlockInsnCounts[0x5775c] = 7

EsoDoom.AotBlocks[0x57778] = function(S)
        -- 0x00057778 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0005777c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00057780 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00057784 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00057788 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x0005778c SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x00057790 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00057794 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00057798 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0005779c ADDI
        S.R19 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000577a0 ADDI
        S.R20 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000577a4 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000577a8 ADDI
        S.R21 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000577ac ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000577b0 BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5788c else S.pc = 0x577b4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x57778] = 15

EsoDoom.AotBlocks[0x577b4] = function(S)
        -- 0x000577b4 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000577b8 ADDI
        S.R10 = BitAnd((S.R13 + (8)), 0xFFFFFFFF)
        -- 0x000577bc JAL
        S.R1 = 0x577c0
        S.pc = 0x63390
        return
end
EsoDoom.AotBlockInsnCounts[0x577b4] = 3

EsoDoom.AotBlocks[0x577c0] = function(S)
        -- 0x000577c0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000577c4 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000577c8 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x000577cc ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x000577d0 BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x577c8 else S.pc = 0x577d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x577c0] = 5

EsoDoom.AotBlocks[0x577c8] = function(S)
        -- 0x000577c8 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x000577cc ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x000577d0 BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x577c8 else S.pc = 0x577d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x577c8] = 3

EsoDoom.AotBlocks[0x577d4] = function(S)
        -- 0x000577d4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000577d8 JAL
        S.R1 = 0x577dc
        S.pc = 0x57540
        return
end
EsoDoom.AotBlockInsnCounts[0x577d4] = 2

EsoDoom.AotBlocks[0x577dc] = function(S)
        -- 0x000577dc ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000577e0 BEQ
        if S.R10 == S.R0 then S.pc = 0x57894 else S.pc = 0x577e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x577dc] = 2

EsoDoom.AotBlocks[0x577e4] = function(S)
        -- 0x000577e4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000577e8 SW
        S.mem[(S.R10 + (16))] = S.R15
        -- 0x000577ec SW
        S.mem[(S.R10 + (20))] = S.R8
        -- 0x000577f0 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000577f4 BGE
        do local a = S.R15; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x57880 else S.pc = 0x577f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x577e4] = 5

EsoDoom.AotBlocks[0x577f8] = function(S)
        -- 0x000577f8 ADDI
        S.R8 = BitAnd((S.R21 + (9)), 0xFFFFFFFF)
        -- 0x000577fc ADDI
        S.R9 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00057800 ADD
        S.R21 = BitAnd((S.R21 + S.R20), 0xFFFFFFFF)
        -- 0x00057804 LBU
        do local a = S.R9 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00057808 ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0005780c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00057810 ADDI
        S.R13 = BitAnd((S.R13 + (-48)), 0xFFFFFFFF)
        -- 0x00057814 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00057818 JAL
        S.R1 = 0x5781c
        S.pc = 0x57610
        return
end
EsoDoom.AotBlockInsnCounts[0x577f8] = 9

EsoDoom.AotBlocks[0x57804] = function(S)
        -- 0x00057804 LBU
        do local a = S.R9 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00057808 ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0005780c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00057810 ADDI
        S.R13 = BitAnd((S.R13 + (-48)), 0xFFFFFFFF)
        -- 0x00057814 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00057818 JAL
        S.R1 = 0x5781c
        S.pc = 0x57610
        return
end
EsoDoom.AotBlockInsnCounts[0x57804] = 6

EsoDoom.AotBlocks[0x5781c] = function(S)
        -- 0x0005781c ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00057820 BNE
        if S.R9 ~= S.R21 then S.pc = 0x57804 else S.pc = 0x57824 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5781c] = 2

EsoDoom.AotBlocks[0x57824] = function(S)
        -- 0x00057824 ADD
        S.R8 = BitAnd((S.R8 + S.R20), 0xFFFFFFFF)
        -- 0x00057828 ADDI
        S.R8 = BitAnd((S.R8 + (-8)), 0xFFFFFFFF)
        -- 0x0005782c BGE
        do local a = S.R20; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x57858 else S.pc = 0x57830 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x57824] = 3

EsoDoom.AotBlocks[0x5782c] = function(S)
        -- 0x0005782c BGE
        do local a = S.R20; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x57858 else S.pc = 0x57830 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5782c] = 1

EsoDoom.AotBlocks[0x57830] = function(S)
        -- 0x00057830 SUB
        S.R9 = BitAnd((S.R19 - S.R20), 0xFFFFFFFF)
        -- 0x00057834 ADD
        S.R9 = BitAnd((S.R8 + S.R9), 0xFFFFFFFF)
        -- 0x00057838 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005783c ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00057840 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00057844 ADDI
        S.R13 = BitAnd((S.R13 + (-48)), 0xFFFFFFFF)
        -- 0x00057848 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0005784c JAL
        S.R1 = 0x57850
        S.pc = 0x57610
        return
end
EsoDoom.AotBlockInsnCounts[0x57830] = 8

EsoDoom.AotBlocks[0x57838] = function(S)
        -- 0x00057838 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005783c ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00057840 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00057844 ADDI
        S.R13 = BitAnd((S.R13 + (-48)), 0xFFFFFFFF)
        -- 0x00057848 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0005784c JAL
        S.R1 = 0x57850
        S.pc = 0x57610
        return
end
EsoDoom.AotBlockInsnCounts[0x57838] = 6

EsoDoom.AotBlocks[0x57850] = function(S)
        -- 0x00057850 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00057854 BNE
        if S.R8 ~= S.R9 then S.pc = 0x57838 else S.pc = 0x57858 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57850] = 2

EsoDoom.AotBlocks[0x57858] = function(S)
        -- 0x00057858 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005785c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00057860 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00057864 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00057868 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005786c LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00057870 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x00057874 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00057878 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0005787c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57858] = 10

EsoDoom.AotBlocks[0x57880] = function(S)
        -- 0x00057880 ADDI
        S.R8 = BitAnd((S.R21 + (10)), 0xFFFFFFFF)
        -- 0x00057884 ADDI
        S.R20 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00057888 JAL
        S.pc = 0x5782c
        return
end
EsoDoom.AotBlockInsnCounts[0x57880] = 3

EsoDoom.AotBlocks[0x5788c] = function(S)
        -- 0x0005788c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057890 JAL
        S.pc = 0x577d4
        return
end
EsoDoom.AotBlockInsnCounts[0x5788c] = 2

EsoDoom.AotBlocks[0x57894] = function(S)
        -- 0x00057894 AUIPC
        S.R13 = 0x6a894
        -- 0x00057898 ADDI
        S.R13 = BitAnd((S.R13 + (-188)), 0xFFFFFFFF)
        -- 0x0005789c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000578a0 ADDI
        S.R11 = BitAnd((S.R0 + (211)), 0xFFFFFFFF)
        -- 0x000578a4 AUIPC
        S.R10 = 0x6a8a4
        -- 0x000578a8 ADDI
        S.R10 = BitAnd((S.R10 + (200)), 0xFFFFFFFF)
        -- 0x000578ac JAL
        S.R1 = 0x578b0
        S.pc = 0x5e264
        return
end
EsoDoom.AotBlockInsnCounts[0x57894] = 7

EsoDoom.AotBlocks[0x578b0] = function(S)
        -- 0x000578b0 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000578b4 LUI
        S.R14 = 0x10000
        -- 0x000578b8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000578bc BGEU
        if S.R15 >= S.R14 then S.pc = 0x578c8 else S.pc = 0x578c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x578b0] = 4

EsoDoom.AotBlocks[0x578c0] = function(S)
        -- 0x000578c0 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000578c4 ADDI
        S.R10 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x000578c8 LUI
        S.R14 = 0x1000000
        -- 0x000578cc BGEU
        if S.R15 >= S.R14 then S.pc = 0x578d8 else S.pc = 0x578d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x578c0] = 4

EsoDoom.AotBlocks[0x578c8] = function(S)
        -- 0x000578c8 LUI
        S.R14 = 0x1000000
        -- 0x000578cc BGEU
        if S.R15 >= S.R14 then S.pc = 0x578d8 else S.pc = 0x578d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x578c8] = 2

EsoDoom.AotBlocks[0x578d0] = function(S)
        -- 0x000578d0 ADDI
        S.R10 = BitAnd((S.R10 + (8)), 0xFFFFFFFF)
        -- 0x000578d4 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x000578d8 LUI
        S.R14 = 0x10000000
        -- 0x000578dc BLTU
        if S.R15 < S.R14 then S.pc = 0x578f8 else S.pc = 0x578e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x578d0] = 4

EsoDoom.AotBlocks[0x578d8] = function(S)
        -- 0x000578d8 LUI
        S.R14 = 0x10000000
        -- 0x000578dc BLTU
        if S.R15 < S.R14 then S.pc = 0x578f8 else S.pc = 0x578e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x578d8] = 2

EsoDoom.AotBlocks[0x578e0] = function(S)
        -- 0x000578e0 LUI
        S.R14 = 0x40000000
        -- 0x000578e4 BGEU
        if S.R15 >= S.R14 then S.pc = 0x57920 else S.pc = 0x578e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x578e0] = 2

EsoDoom.AotBlocks[0x578e8] = function(S)
        -- 0x000578e8 SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000578ec BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x57934 else S.pc = 0x578f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x578e8] = 2

EsoDoom.AotBlocks[0x578f0] = function(S)
        -- 0x000578f0 ADDI
        S.R10 = BitAnd((S.R10 + (3)), 0xFFFFFFFF)
        -- 0x000578f4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x578f0] = 2

EsoDoom.AotBlocks[0x578f8] = function(S)
        -- 0x000578f8 SLLI
        S.R14 = BitAnd((S.R15 * 16), 0xFFFFFFFF)
        -- 0x000578fc LUI
        S.R13 = 0x40000000
        -- 0x00057900 ADDI
        S.R10 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x00057904 BGEU
        if S.R14 >= S.R13 then S.pc = 0x57924 else S.pc = 0x57908 end
        return
end
EsoDoom.AotBlockInsnCounts[0x578f8] = 4

EsoDoom.AotBlocks[0x57908] = function(S)
        -- 0x00057908 SLLI
        S.R15 = BitAnd((S.R15 * 64), 0xFFFFFFFF)
        -- 0x0005790c BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x57934 else S.pc = 0x57910 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x57908] = 2

EsoDoom.AotBlocks[0x57910] = function(S)
        -- 0x00057910 SLLI
        S.R14 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00057914 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x578f0 else S.pc = 0x57918 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x57910] = 2

EsoDoom.AotBlocks[0x57918] = function(S)
        -- 0x00057918 ADDI
        S.R10 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0005791c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57918] = 2

EsoDoom.AotBlocks[0x57920] = function(S)
        -- 0x00057920 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00057924 XORI
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, 0xffffffff), 0xFFFFFFFF)
        -- 0x00057928 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x0005792c ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00057930 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57920] = 5

EsoDoom.AotBlocks[0x57924] = function(S)
        -- 0x00057924 XORI
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, 0xffffffff), 0xFFFFFFFF)
        -- 0x00057928 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x0005792c ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00057930 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57924] = 4

EsoDoom.AotBlocks[0x57934] = function(S)
        -- 0x00057934 ADDI
        S.R10 = BitAnd((S.R10 + (2)), 0xFFFFFFFF)
        -- 0x00057938 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57934] = 2

EsoDoom.AotBlocks[0x5793c] = function(S)
        -- 0x0005793c LW
        S.R15 = S.mem[(S.R10 + (0))] or 0
        -- 0x00057940 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x7)
        -- 0x00057944 BEQ
        if S.R14 == S.R0 then S.pc = 0x57970 else S.pc = 0x57948 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5793c] = 3

EsoDoom.AotBlocks[0x57948] = function(S)
        -- 0x00057948 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0005794c ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057950 BNE
        if S.R13 ~= S.R0 then S.pc = 0x57968 else S.pc = 0x57954 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57948] = 3

EsoDoom.AotBlocks[0x57954] = function(S)
        -- 0x00057954 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x2)
        -- 0x00057958 BEQ
        if S.R14 == S.R0 then S.pc = 0x57a14 else S.pc = 0x5795c end
        return
end
EsoDoom.AotBlockInsnCounts[0x57954] = 2

EsoDoom.AotBlocks[0x5795c] = function(S)
        -- 0x0005795c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00057960 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x00057964 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00057968 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005796c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5795c] = 5

EsoDoom.AotBlocks[0x57968] = function(S)
        -- 0x00057968 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005796c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57968] = 2

EsoDoom.AotBlocks[0x57970] = function(S)
        -- 0x00057970 SLLI
        S.R14 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00057974 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00057978 BNE
        if S.R14 ~= S.R0 then S.pc = 0x579c0 else S.pc = 0x5797c end
        return
end
EsoDoom.AotBlockInsnCounts[0x57970] = 3

EsoDoom.AotBlocks[0x5797c] = function(S)
        -- 0x0005797c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00057980 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x00057984 ADDI
        S.R14 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00057988 BNE
        if S.R13 ~= S.R0 then S.pc = 0x57994 else S.pc = 0x5798c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5797c] = 4

EsoDoom.AotBlocks[0x5798c] = function(S)
        -- 0x0005798c ADDI
        S.R14 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x00057990 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 8), 0xFFFFFFFF)
        -- 0x00057994 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x00057998 BEQ
        if S.R13 == S.R0 then S.pc = 0x579fc else S.pc = 0x5799c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5798c] = 4

EsoDoom.AotBlocks[0x57994] = function(S)
        -- 0x00057994 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x00057998 BEQ
        if S.R13 == S.R0 then S.pc = 0x579fc else S.pc = 0x5799c end
        return
end
EsoDoom.AotBlockInsnCounts[0x57994] = 2

EsoDoom.AotBlocks[0x5799c] = function(S)
        -- 0x0005799c ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x3)
        -- 0x000579a0 BEQ
        if S.R13 == S.R0 then S.pc = 0x579e0 else S.pc = 0x579a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5799c] = 2

EsoDoom.AotBlocks[0x579a4] = function(S)
        -- 0x000579a4 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x000579a8 BNE
        if S.R13 ~= S.R0 then S.pc = 0x579b4 else S.pc = 0x579ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x579a4] = 2

EsoDoom.AotBlocks[0x579ac] = function(S)
        -- 0x000579ac ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000579b0 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x000579b4 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x000579b8 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000579bc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x579ac] = 5

EsoDoom.AotBlocks[0x579b4] = function(S)
        -- 0x000579b4 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x000579b8 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000579bc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x579b4] = 3

EsoDoom.AotBlocks[0x579b8] = function(S)
        -- 0x000579b8 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000579bc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x579b8] = 2

EsoDoom.AotBlocks[0x579c0] = function(S)
        -- 0x000579c0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x000579c4 BEQ
        if S.R14 == S.R0 then S.pc = 0x57a08 else S.pc = 0x579c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x579c0] = 2

EsoDoom.AotBlocks[0x579c8] = function(S)
        -- 0x000579c8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x000579cc BNE
        if S.R14 ~= S.R0 then S.pc = 0x57a38 else S.pc = 0x579d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x579c8] = 2

EsoDoom.AotBlocks[0x579d0] = function(S)
        -- 0x000579d0 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000579d4 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 4), 0xFFFFFFFF)
        -- 0x000579d8 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x3)
        -- 0x000579dc BNE
        if S.R13 ~= S.R0 then S.pc = 0x579a4 else S.pc = 0x579e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x579d0] = 4

EsoDoom.AotBlocks[0x579d8] = function(S)
        -- 0x000579d8 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x3)
        -- 0x000579dc BNE
        if S.R13 ~= S.R0 then S.pc = 0x579a4 else S.pc = 0x579e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x579d8] = 2

EsoDoom.AotBlocks[0x579e0] = function(S)
        -- 0x000579e0 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x000579e4 ANDI
        S.R12 = EsoDoom.BitAnd(S.R13, 0x1)
        -- 0x000579e8 BEQ
        if S.R12 == S.R0 then S.pc = 0x57a28 else S.pc = 0x579ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x579e0] = 3

EsoDoom.AotBlocks[0x579ec] = function(S)
        -- 0x000579ec ADDI
        S.R15 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000579f0 ADDI
        S.R14 = BitAnd((S.R14 + (2)), 0xFFFFFFFF)
        -- 0x000579f4 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x000579f8 JAL
        S.pc = 0x579b8
        return
end
EsoDoom.AotBlockInsnCounts[0x579ec] = 4

EsoDoom.AotBlocks[0x579fc] = function(S)
        -- 0x000579fc ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00057a00 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 4), 0xFFFFFFFF)
        -- 0x00057a04 JAL
        S.pc = 0x579d8
        return
end
EsoDoom.AotBlockInsnCounts[0x579fc] = 3

EsoDoom.AotBlocks[0x57a08] = function(S)
        -- 0x00057a08 ADDI
        S.R14 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00057a0c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 8), 0xFFFFFFFF)
        -- 0x00057a10 JAL
        S.pc = 0x57994
        return
end
EsoDoom.AotBlockInsnCounts[0x57a08] = 3

EsoDoom.AotBlocks[0x57a14] = function(S)
        -- 0x00057a14 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00057a18 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00057a1c SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x00057a20 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00057a24 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57a14] = 5

EsoDoom.AotBlocks[0x57a28] = function(S)
        -- 0x00057a28 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x00057a2c BNE
        if S.R15 ~= S.R0 then S.pc = 0x57a48 else S.pc = 0x57a30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57a28] = 2

EsoDoom.AotBlocks[0x57a30] = function(S)
        -- 0x00057a30 ADDI
        S.R14 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00057a34 JAL
        S.pc = 0x57968
        return
end
EsoDoom.AotBlockInsnCounts[0x57a30] = 2

EsoDoom.AotBlocks[0x57a38] = function(S)
        -- 0x00057a38 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x00057a3c ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00057a40 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x00057a44 JAL
        S.pc = 0x579b8
        return
end
EsoDoom.AotBlockInsnCounts[0x57a38] = 4

EsoDoom.AotBlocks[0x57a48] = function(S)
        -- 0x00057a48 ADDI
        S.R14 = BitAnd((S.R14 + (3)), 0xFFFFFFFF)
        -- 0x00057a4c SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x00057a50 JAL
        S.pc = 0x579b8
        return
end
EsoDoom.AotBlockInsnCounts[0x57a48] = 3

EsoDoom.AotBlocks[0x57a54] = function(S)
        -- 0x00057a54 LW
        S.R15 = S.mem[(S.R10 + (68))] or 0
        -- 0x00057a58 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00057a5c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00057a60 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00057a64 ADDI
        S.R13 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00057a68 BEQ
        if S.R15 == S.R0 then S.pc = 0x57a98 else S.pc = 0x57a6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x57a54] = 6

EsoDoom.AotBlocks[0x57a6c] = function(S)
        -- 0x00057a6c LW
        S.R10 = S.mem[(S.R15 + (4))] or 0
        -- 0x00057a70 BEQ
        if S.R10 == S.R0 then S.pc = 0x57adc else S.pc = 0x57a74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57a6c] = 2

EsoDoom.AotBlocks[0x57a74] = function(S)
        -- 0x00057a74 LW
        S.R14 = S.mem[(S.R10 + (0))] or 0
        -- 0x00057a78 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00057a7c SW
        S.mem[(S.R15 + (4))] = S.R14
        -- 0x00057a80 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00057a84 SW
        S.mem[(S.R10 + (12))] = S.R0
        -- 0x00057a88 SW
        S.mem[(S.R10 + (20))] = S.R13
        -- 0x00057a8c SW
        S.mem[(S.R10 + (16))] = S.R15
        -- 0x00057a90 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00057a94 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57a74] = 9

EsoDoom.AotBlocks[0x57a98] = function(S)
        -- 0x00057a98 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x00057a9c ADDI
        S.R12 = BitAnd((S.R0 + (33)), 0xFFFFFFFF)
        -- 0x00057aa0 ADDI
        S.R11 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00057aa4 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00057aa8 JAL
        S.R1 = 0x57aac
        S.pc = 0x4ba84
        return
end
EsoDoom.AotBlockInsnCounts[0x57a98] = 5

EsoDoom.AotBlocks[0x57aac] = function(S)
        -- 0x00057aac LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00057ab0 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00057ab4 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00057ab8 SW
        S.mem[(S.R14 + (68))] = S.R10
        -- 0x00057abc BNE
        if S.R10 ~= S.R0 then S.pc = 0x57a6c else S.pc = 0x57ac0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57aac] = 5

EsoDoom.AotBlocks[0x57ac0] = function(S)
        -- 0x00057ac0 AUIPC
        S.R13 = 0x6aac0
        -- 0x00057ac4 ADDI
        S.R13 = BitAnd((S.R13 + (-744)), 0xFFFFFFFF)
        -- 0x00057ac8 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057acc ADDI
        S.R11 = BitAnd((S.R0 + (325)), 0xFFFFFFFF)
        -- 0x00057ad0 AUIPC
        S.R10 = 0x6aad0
        -- 0x00057ad4 ADDI
        S.R10 = BitAnd((S.R10 + (-356)), 0xFFFFFFFF)
        -- 0x00057ad8 JAL
        S.R1 = 0x57adc
        S.pc = 0x5e264
        return
end
EsoDoom.AotBlockInsnCounts[0x57ac0] = 7

EsoDoom.AotBlocks[0x57adc] = function(S)
        -- 0x00057adc ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00057ae0 ADDI
        S.R12 = BitAnd((S.R0 + (28)), 0xFFFFFFFF)
        -- 0x00057ae4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00057ae8 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00057aec JAL
        S.R1 = 0x57af0
        S.pc = 0x4ba84
        return
end
EsoDoom.AotBlockInsnCounts[0x57adc] = 5

EsoDoom.AotBlocks[0x57af0] = function(S)
        -- 0x00057af0 BEQ
        if S.R10 == S.R0 then S.pc = 0x57ac0 else S.pc = 0x57af4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57af0] = 1

EsoDoom.AotBlocks[0x57af4] = function(S)
        -- 0x00057af4 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00057af8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00057afc ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00057b00 SW
        S.mem[(S.R10 + (8))] = S.R15
        -- 0x00057b04 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00057b08 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00057b0c SW
        S.mem[(S.R10 + (4))] = S.R14
        -- 0x00057b10 SW
        S.mem[(S.R10 + (12))] = S.R0
        -- 0x00057b14 SW
        S.mem[(S.R10 + (20))] = S.R13
        -- 0x00057b18 SW
        S.mem[(S.R10 + (16))] = S.R15
        -- 0x00057b1c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00057b20 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57af4] = 12

EsoDoom.AotBlocks[0x57b24] = function(S)
        -- 0x00057b24 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x00057b28 SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x00057b2c SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x00057b30 LW
        S.R18 = S.mem[(S.R12 + (16))] or 0
        -- 0x00057b34 LW
        S.R23 = S.mem[(S.R11 + (16))] or 0
        -- 0x00057b38 SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x00057b3c SW
        S.mem[(S.R2 + (40))] = S.R24
        -- 0x00057b40 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x00057b44 SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x00057b48 ADDI
        S.R19 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00057b4c ADDI
        S.R24 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00057b50 BLT
        do local a = S.R23; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x57b68 else S.pc = 0x57b54 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x57b24] = 12

EsoDoom.AotBlocks[0x57b54] = function(S)
        -- 0x00057b54 ADDI
        S.R14 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00057b58 ADDI
        S.R24 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00057b5c ADDI
        S.R18 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00057b60 ADDI
        S.R19 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00057b64 ADDI
        S.R23 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00057b68 LW
        S.R15 = S.mem[(S.R24 + (8))] or 0
        -- 0x00057b6c LW
        S.R11 = S.mem[(S.R24 + (4))] or 0
        -- 0x00057b70 ADD
        S.R22 = BitAnd((S.R18 + S.R23), 0xFFFFFFFF)
        -- 0x00057b74 SLT
        do local a = S.R15; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = (a < b) and 1 or 0 end
        -- 0x00057b78 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x00057b7c JAL
        S.R1 = 0x57b80
        S.pc = 0x57540
        return
end
EsoDoom.AotBlockInsnCounts[0x57b54] = 11

EsoDoom.AotBlocks[0x57b68] = function(S)
        -- 0x00057b68 LW
        S.R15 = S.mem[(S.R24 + (8))] or 0
        -- 0x00057b6c LW
        S.R11 = S.mem[(S.R24 + (4))] or 0
        -- 0x00057b70 ADD
        S.R22 = BitAnd((S.R18 + S.R23), 0xFFFFFFFF)
        -- 0x00057b74 SLT
        do local a = S.R15; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = (a < b) and 1 or 0 end
        -- 0x00057b78 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x00057b7c JAL
        S.R1 = 0x57b80
        S.pc = 0x57540
        return
end
EsoDoom.AotBlockInsnCounts[0x57b68] = 6

EsoDoom.AotBlocks[0x57b80] = function(S)
        -- 0x00057b80 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00057b84 BEQ
        if S.R10 == S.R0 then S.pc = 0x57dc8 else S.pc = 0x57b88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57b80] = 2

EsoDoom.AotBlocks[0x57b88] = function(S)
        -- 0x00057b88 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00057b8c SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x00057b90 SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x00057b94 SLLI
        S.R20 = BitAnd((S.R22 * 4), 0xFFFFFFFF)
        -- 0x00057b98 ADDI
        S.R21 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x00057b9c ADD
        S.R20 = BitAnd((S.R21 + S.R20), 0xFFFFFFFF)
        -- 0x00057ba0 ADDI
        S.R15 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00057ba4 BGEU
        if S.R21 >= S.R20 then S.pc = 0x57bb4 else S.pc = 0x57ba8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57b88] = 8

EsoDoom.AotBlocks[0x57ba8] = function(S)
        -- 0x00057ba8 SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x00057bac ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00057bb0 BLTU
        if S.R15 < S.R20 then S.pc = 0x57ba8 else S.pc = 0x57bb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57ba8] = 3

EsoDoom.AotBlocks[0x57bb4] = function(S)
        -- 0x00057bb4 ADDI
        S.R19 = BitAnd((S.R19 + (20)), 0xFFFFFFFF)
        -- 0x00057bb8 SLLI
        S.R23 = BitAnd((S.R23 * 4), 0xFFFFFFFF)
        -- 0x00057bbc ADD
        S.R23 = BitAnd((S.R19 + S.R23), 0xFFFFFFFF)
        -- 0x00057bc0 BGEU
        if S.R19 >= S.R23 then S.pc = 0x57d78 else S.pc = 0x57bc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57bb4] = 4

EsoDoom.AotBlocks[0x57bc4] = function(S)
        -- 0x00057bc4 ADDI
        S.R15 = BitAnd((S.R24 + (20)), 0xFFFFFFFF)
        -- 0x00057bc8 SLLI
        S.R18 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x00057bcc ADD
        S.R18 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x00057bd0 SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x00057bd4 ADDI
        S.R25 = BitAnd((S.R24 + (21)), 0xFFFFFFFF)
        -- 0x00057bd8 SLTU
        S.R25 = (S.R18 < S.R25) and 1 or 0
        -- 0x00057bdc SW
        S.mem[(S.R2 + (0))] = S.R15
        -- 0x00057be0 SUB
        S.R24 = BitAnd((S.R18 - S.R24), 0xFFFFFFFF)
        -- 0x00057be4 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R25, 0x1), 0xFFFFFFFF)
        -- 0x00057be8 SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x00057bec ADDI
        S.R15 = BitAnd((S.R24 + (-21)), 0xFFFFFFFF)
        -- 0x00057bf0 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x00057bf4 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x00057bf8 SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x00057bfc SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x00057c00 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00057c04 JAL
        S.pc = 0x57c1c
        return
end
EsoDoom.AotBlockInsnCounts[0x57bc4] = 17

EsoDoom.AotBlocks[0x57c08] = function(S)
        -- 0x00057c08 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x00057c0c BNE
        if S.R9 ~= S.R0 then S.pc = 0x57cc8 else S.pc = 0x57c10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57c08] = 2

EsoDoom.AotBlocks[0x57c10] = function(S)
        -- 0x00057c10 ADDI
        S.R19 = BitAnd((S.R19 + (4)), 0xFFFFFFFF)
        -- 0x00057c14 ADDI
        S.R21 = BitAnd((S.R21 + (4)), 0xFFFFFFFF)
        -- 0x00057c18 BGEU
        if S.R19 >= S.R23 then S.pc = 0x57d64 else S.pc = 0x57c1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x57c10] = 3

EsoDoom.AotBlocks[0x57c1c] = function(S)
        -- 0x00057c1c LW
        S.R9 = S.mem[(S.R19 + (0))] or 0
        -- 0x00057c20 SLLI
        S.R8 = BitAnd((S.R9 * 65536), 0xFFFFFFFF)
        -- 0x00057c24 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x00057c28 BEQ
        if S.R8 == S.R0 then S.pc = 0x57c08 else S.pc = 0x57c2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x57c1c] = 4

EsoDoom.AotBlocks[0x57c2c] = function(S)
        -- 0x00057c2c LW
        S.R25 = S.mem[(S.R2 + (0))] or 0
        -- 0x00057c30 ADDI
        S.R26 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00057c34 ADDI
        S.R24 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057c38 LW
        S.R27 = S.mem[(S.R25 + (0))] or 0
        -- 0x00057c3c LW
        S.R9 = S.mem[(S.R26 + (0))] or 0
        -- 0x00057c40 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00057c44 SLLI
        S.R10 = BitAnd((S.R27 * 65536), 0xFFFFFFFF)
        -- 0x00057c48 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00057c4c JAL
        S.R1 = 0x57c50
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x57c2c] = 9

EsoDoom.AotBlocks[0x57c38] = function(S)
        -- 0x00057c38 LW
        S.R27 = S.mem[(S.R25 + (0))] or 0
        -- 0x00057c3c LW
        S.R9 = S.mem[(S.R26 + (0))] or 0
        -- 0x00057c40 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00057c44 SLLI
        S.R10 = BitAnd((S.R27 * 65536), 0xFFFFFFFF)
        -- 0x00057c48 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00057c4c JAL
        S.R1 = 0x57c50
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x57c38] = 6

EsoDoom.AotBlocks[0x57c50] = function(S)
        -- 0x00057c50 SLLI
        S.R17 = BitAnd((S.R9 * 65536), 0xFFFFFFFF)
        -- 0x00057c54 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R17, 16), 0xFFFFFFFF)
        -- 0x00057c58 ADD
        S.R14 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x00057c5c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00057c60 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R27, 16), 0xFFFFFFFF)
        -- 0x00057c64 ADD
        S.R24 = BitAnd((S.R14 + S.R24), 0xFFFFFFFF)
        -- 0x00057c68 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x00057c6c JAL
        S.R1 = 0x57c70
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x57c50] = 8

EsoDoom.AotBlocks[0x57c70] = function(S)
        -- 0x00057c70 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R24, 16), 0xFFFFFFFF)
        -- 0x00057c74 ADD
        S.R10 = BitAnd((S.R10 + S.R9), 0xFFFFFFFF)
        -- 0x00057c78 SLLI
        S.R15 = BitAnd((S.R24 * 65536), 0xFFFFFFFF)
        -- 0x00057c7c ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00057c80 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00057c84 SLLI
        S.R14 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00057c88 ADDI
        S.R26 = BitAnd((S.R26 + (4)), 0xFFFFFFFF)
        -- 0x00057c8c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00057c90 ADDI
        S.R25 = BitAnd((S.R25 + (4)), 0xFFFFFFFF)
        -- 0x00057c94 SW
        S.mem[(S.R26 + (-4))] = S.R15
        -- 0x00057c98 SRLI
        S.R24 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00057c9c BLTU
        if S.R25 < S.R18 then S.pc = 0x57c38 else S.pc = 0x57ca0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57c70] = 12

EsoDoom.AotBlocks[0x57ca0] = function(S)
        -- 0x00057ca0 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x00057ca4 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057ca8 BEQ
        if S.R15 == S.R0 then S.pc = 0x57cb4 else S.pc = 0x57cac end
        return
end
EsoDoom.AotBlockInsnCounts[0x57ca0] = 3

EsoDoom.AotBlocks[0x57cac] = function(S)
        -- 0x00057cac LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00057cb0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0xfffffffc)
        -- 0x00057cb4 ADD
        S.R14 = BitAnd((S.R21 + S.R14), 0xFFFFFFFF)
        -- 0x00057cb8 SW
        S.mem[(S.R14 + (4))] = S.R24
        -- 0x00057cbc LW
        S.R9 = S.mem[(S.R19 + (0))] or 0
        -- 0x00057cc0 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x00057cc4 BEQ
        if S.R9 == S.R0 then S.pc = 0x57c10 else S.pc = 0x57cc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57cac] = 7

EsoDoom.AotBlocks[0x57cb4] = function(S)
        -- 0x00057cb4 ADD
        S.R14 = BitAnd((S.R21 + S.R14), 0xFFFFFFFF)
        -- 0x00057cb8 SW
        S.mem[(S.R14 + (4))] = S.R24
        -- 0x00057cbc LW
        S.R9 = S.mem[(S.R19 + (0))] or 0
        -- 0x00057cc0 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x00057cc4 BEQ
        if S.R9 == S.R0 then S.pc = 0x57c10 else S.pc = 0x57cc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57cb4] = 5

EsoDoom.AotBlocks[0x57cc8] = function(S)
        -- 0x00057cc8 LW
        S.R24 = S.mem[(S.R21 + (0))] or 0
        -- 0x00057ccc LW
        S.R25 = S.mem[(S.R2 + (0))] or 0
        -- 0x00057cd0 ADDI
        S.R26 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00057cd4 ADDI
        S.R8 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00057cd8 ADDI
        S.R27 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057cdc LHU
        do local a = S.R25 + (0); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R10 = h end
        -- 0x00057ce0 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00057ce4 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x00057ce8 JAL
        S.R1 = 0x57cec
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x57cc8] = 9

EsoDoom.AotBlocks[0x57cdc] = function(S)
        -- 0x00057cdc LHU
        do local a = S.R25 + (0); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R10 = h end
        -- 0x00057ce0 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00057ce4 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x00057ce8 JAL
        S.R1 = 0x57cec
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x57cdc] = 4

EsoDoom.AotBlocks[0x57cec] = function(S)
        -- 0x00057cec ADD
        S.R14 = BitAnd((S.R10 + S.R27), 0xFFFFFFFF)
        -- 0x00057cf0 ADD
        S.R27 = BitAnd((S.R14 + S.R8), 0xFFFFFFFF)
        -- 0x00057cf4 SLLI
        S.R15 = BitAnd((S.R24 * 65536), 0xFFFFFFFF)
        -- 0x00057cf8 SLLI
        S.R11 = BitAnd((S.R27 * 65536), 0xFFFFFFFF)
        -- 0x00057cfc SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00057d00 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R11, S.R15), 0xFFFFFFFF)
        -- 0x00057d04 SW
        S.mem[(S.R26 + (0))] = S.R15
        -- 0x00057d08 LHU
        do local a = S.R25 + (2); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R10 = h end
        -- 0x00057d0c LW
        S.R8 = S.mem[(S.R26 + (4))] or 0
        -- 0x00057d10 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00057d14 JAL
        S.R1 = 0x57d18
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x57cec] = 11

EsoDoom.AotBlocks[0x57d18] = function(S)
        -- 0x00057d18 SLLI
        S.R15 = BitAnd((S.R8 * 65536), 0xFFFFFFFF)
        -- 0x00057d1c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00057d20 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R27, 16), 0xFFFFFFFF)
        -- 0x00057d24 ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00057d28 ADDI
        S.R25 = BitAnd((S.R25 + (4)), 0xFFFFFFFF)
        -- 0x00057d2c ADD
        S.R24 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00057d30 ADDI
        S.R26 = BitAnd((S.R26 + (4)), 0xFFFFFFFF)
        -- 0x00057d34 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R24, 16), 0xFFFFFFFF)
        -- 0x00057d38 BLTU
        if S.R25 < S.R18 then S.pc = 0x57cdc else S.pc = 0x57d3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x57d18] = 9

EsoDoom.AotBlocks[0x57d3c] = function(S)
        -- 0x00057d3c LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x00057d40 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057d44 BEQ
        if S.R15 == S.R0 then S.pc = 0x57d50 else S.pc = 0x57d48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57d3c] = 3

EsoDoom.AotBlocks[0x57d48] = function(S)
        -- 0x00057d48 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00057d4c ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0xfffffffc)
        -- 0x00057d50 ADD
        S.R14 = BitAnd((S.R21 + S.R14), 0xFFFFFFFF)
        -- 0x00057d54 SW
        S.mem[(S.R14 + (4))] = S.R24
        -- 0x00057d58 ADDI
        S.R19 = BitAnd((S.R19 + (4)), 0xFFFFFFFF)
        -- 0x00057d5c ADDI
        S.R21 = BitAnd((S.R21 + (4)), 0xFFFFFFFF)
        -- 0x00057d60 BLTU
        if S.R19 < S.R23 then S.pc = 0x57c1c else S.pc = 0x57d64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57d48] = 7

EsoDoom.AotBlocks[0x57d50] = function(S)
        -- 0x00057d50 ADD
        S.R14 = BitAnd((S.R21 + S.R14), 0xFFFFFFFF)
        -- 0x00057d54 SW
        S.mem[(S.R14 + (4))] = S.R24
        -- 0x00057d58 ADDI
        S.R19 = BitAnd((S.R19 + (4)), 0xFFFFFFFF)
        -- 0x00057d5c ADDI
        S.R21 = BitAnd((S.R21 + (4)), 0xFFFFFFFF)
        -- 0x00057d60 BLTU
        if S.R19 < S.R23 then S.pc = 0x57c1c else S.pc = 0x57d64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57d50] = 5

EsoDoom.AotBlocks[0x57d64] = function(S)
        -- 0x00057d64 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x00057d68 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x00057d6c LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x00057d70 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x00057d74 LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x00057d78 BLT
        do local a = S.R0; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x57d88 else S.pc = 0x57d7c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x57d64] = 6

EsoDoom.AotBlocks[0x57d78] = function(S)
        -- 0x00057d78 BLT
        do local a = S.R0; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x57d88 else S.pc = 0x57d7c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x57d78] = 1

EsoDoom.AotBlocks[0x57d7c] = function(S)
        -- 0x00057d7c JAL
        S.pc = 0x57d94
        return
end
EsoDoom.AotBlockInsnCounts[0x57d7c] = 1

EsoDoom.AotBlocks[0x57d80] = function(S)
        -- 0x00057d80 ADDI
        S.R22 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x00057d84 BEQ
        if S.R22 == S.R0 then S.pc = 0x57d94 else S.pc = 0x57d88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57d80] = 2

EsoDoom.AotBlocks[0x57d88] = function(S)
        -- 0x00057d88 LW
        S.R15 = S.mem[(S.R20 + (-4))] or 0
        -- 0x00057d8c ADDI
        S.R20 = BitAnd((S.R20 + (-4)), 0xFFFFFFFF)
        -- 0x00057d90 BEQ
        if S.R15 == S.R0 then S.pc = 0x57d80 else S.pc = 0x57d94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57d88] = 3

EsoDoom.AotBlocks[0x57d94] = function(S)
        -- 0x00057d94 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00057d98 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00057d9c LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x00057da0 SW
        S.mem[(S.R15 + (16))] = S.R22
        -- 0x00057da4 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x00057da8 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x00057dac LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x00057db0 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x00057db4 LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x00057db8 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x00057dbc ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00057dc0 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00057dc4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57d94] = 13

EsoDoom.AotBlocks[0x57dc8] = function(S)
        -- 0x00057dc8 AUIPC
        S.R13 = 0x6adc8
        -- 0x00057dcc ADDI
        S.R13 = BitAnd((S.R13 + (-1520)), 0xFFFFFFFF)
        -- 0x00057dd0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057dd4 ADDI
        S.R11 = BitAnd((S.R0 + (354)), 0xFFFFFFFF)
        -- 0x00057dd8 AUIPC
        S.R10 = 0x6add8
        -- 0x00057ddc ADDI
        S.R10 = BitAnd((S.R10 + (-1132)), 0xFFFFFFFF)
        -- 0x00057de0 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x00057de4 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x00057de8 SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x00057dec SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x00057df0 SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x00057df4 SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x00057df8 SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x00057dfc JAL
        S.R1 = 0x57e00
        S.pc = 0x5e264
        return
end
EsoDoom.AotBlockInsnCounts[0x57dc8] = 14

EsoDoom.AotBlocks[0x57e00] = function(S)
        -- 0x00057e00 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00057e04 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00057e08 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00057e0c SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00057e10 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00057e14 ANDI
        S.R15 = EsoDoom.BitAnd(S.R12, 0x3)
        -- 0x00057e18 ADDI
        S.R8 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00057e1c ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00057e20 ADDI
        S.R18 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00057e24 BNE
        if S.R15 ~= S.R0 then S.pc = 0x57ef8 else S.pc = 0x57e28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57e00] = 10

EsoDoom.AotBlocks[0x57e28] = function(S)
        -- 0x00057e28 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x00057e2c BEQ
        if S.R8 == S.R0 then S.pc = 0x57edc else S.pc = 0x57e30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57e28] = 2

EsoDoom.AotBlocks[0x57e30] = function(S)
        -- 0x00057e30 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00057e34 LW
        S.R9 = S.mem[(S.R19 + (64))] or 0
        -- 0x00057e38 BEQ
        if S.R9 == S.R0 then S.pc = 0x57f20 else S.pc = 0x57e3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x57e30] = 3

EsoDoom.AotBlocks[0x57e3c] = function(S)
        -- 0x00057e3c ANDI
        S.R15 = EsoDoom.BitAnd(S.R8, 0x1)
        -- 0x00057e40 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 1), 0xFFFFFFFF)
        -- 0x00057e44 BNE
        if S.R15 ~= S.R0 then S.pc = 0x57e60 else S.pc = 0x57e48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57e3c] = 3

EsoDoom.AotBlocks[0x57e48] = function(S)
        -- 0x00057e48 LW
        S.R10 = S.mem[(S.R9 + (0))] or 0
        -- 0x00057e4c BEQ
        if S.R10 == S.R0 then S.pc = 0x57ea0 else S.pc = 0x57e50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57e48] = 2

EsoDoom.AotBlocks[0x57e50] = function(S)
        -- 0x00057e50 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00057e54 ANDI
        S.R15 = EsoDoom.BitAnd(S.R8, 0x1)
        -- 0x00057e58 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 1), 0xFFFFFFFF)
        -- 0x00057e5c BEQ
        if S.R15 == S.R0 then S.pc = 0x57e48 else S.pc = 0x57e60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57e50] = 4

EsoDoom.AotBlocks[0x57e54] = function(S)
        -- 0x00057e54 ANDI
        S.R15 = EsoDoom.BitAnd(S.R8, 0x1)
        -- 0x00057e58 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 1), 0xFFFFFFFF)
        -- 0x00057e5c BEQ
        if S.R15 == S.R0 then S.pc = 0x57e48 else S.pc = 0x57e60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57e54] = 3

EsoDoom.AotBlocks[0x57e60] = function(S)
        -- 0x00057e60 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00057e64 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00057e68 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00057e6c JAL
        S.R1 = 0x57e70
        S.pc = 0x57b24
        return
end
EsoDoom.AotBlockInsnCounts[0x57e60] = 4

EsoDoom.AotBlocks[0x57e70] = function(S)
        -- 0x00057e70 BEQ
        if S.R18 == S.R0 then S.pc = 0x57e90 else S.pc = 0x57e74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57e70] = 1

EsoDoom.AotBlocks[0x57e74] = function(S)
        -- 0x00057e74 LW
        S.R14 = S.mem[(S.R18 + (4))] or 0
        -- 0x00057e78 LW
        S.R15 = S.mem[(S.R19 + (68))] or 0
        -- 0x00057e7c SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00057e80 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00057e84 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00057e88 SW
        S.mem[(S.R18 + (0))] = S.R14
        -- 0x00057e8c SW
        S.mem[(S.R15 + (0))] = S.R18
        -- 0x00057e90 BEQ
        if S.R8 == S.R0 then S.pc = 0x57ec0 else S.pc = 0x57e94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57e74] = 8

EsoDoom.AotBlocks[0x57e90] = function(S)
        -- 0x00057e90 BEQ
        if S.R8 == S.R0 then S.pc = 0x57ec0 else S.pc = 0x57e94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57e90] = 1

EsoDoom.AotBlocks[0x57e94] = function(S)
        -- 0x00057e94 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00057e98 LW
        S.R10 = S.mem[(S.R9 + (0))] or 0
        -- 0x00057e9c BNE
        if S.R10 ~= S.R0 then S.pc = 0x57e50 else S.pc = 0x57ea0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57e94] = 3

EsoDoom.AotBlocks[0x57ea0] = function(S)
        -- 0x00057ea0 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00057ea4 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00057ea8 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00057eac JAL
        S.R1 = 0x57eb0
        S.pc = 0x57b24
        return
end
EsoDoom.AotBlockInsnCounts[0x57ea0] = 4

EsoDoom.AotBlocks[0x57eb0] = function(S)
        -- 0x00057eb0 SW
        S.mem[(S.R9 + (0))] = S.R10
        -- 0x00057eb4 SW
        S.mem[(S.R10 + (0))] = S.R0
        -- 0x00057eb8 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00057ebc JAL
        S.pc = 0x57e54
        return
end
EsoDoom.AotBlockInsnCounts[0x57eb0] = 4

EsoDoom.AotBlocks[0x57ec0] = function(S)
        -- 0x00057ec0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00057ec4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00057ec8 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00057ecc LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00057ed0 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00057ed4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00057ed8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57ec0] = 7

EsoDoom.AotBlocks[0x57edc] = function(S)
        -- 0x00057edc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00057ee0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00057ee4 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00057ee8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00057eec LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00057ef0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00057ef4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57edc] = 7

EsoDoom.AotBlocks[0x57ef8] = function(S)
        -- 0x00057ef8 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00057efc AUIPC
        S.R14 = 0x47cefc
        -- 0x00057f00 ADDI
        S.R14 = BitAnd((S.R14 + (-1516)), 0xFFFFFFFF)
        -- 0x00057f04 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00057f08 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00057f0c LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00057f10 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057f14 JAL
        S.R1 = 0x57f18
        S.pc = 0x57610
        return
end
EsoDoom.AotBlockInsnCounts[0x57ef8] = 8

EsoDoom.AotBlocks[0x57f18] = function(S)
        -- 0x00057f18 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00057f1c JAL
        S.pc = 0x57e28
        return
end
EsoDoom.AotBlockInsnCounts[0x57f18] = 2

EsoDoom.AotBlocks[0x57f20] = function(S)
        -- 0x00057f20 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00057f24 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00057f28 JAL
        S.R1 = 0x57f2c
        S.pc = 0x57540
        return
end
EsoDoom.AotBlockInsnCounts[0x57f20] = 3

EsoDoom.AotBlocks[0x57f2c] = function(S)
        -- 0x00057f2c ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00057f30 BEQ
        if S.R10 == S.R0 then S.pc = 0x57f50 else S.pc = 0x57f34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57f2c] = 2

EsoDoom.AotBlocks[0x57f34] = function(S)
        -- 0x00057f34 ADDI
        S.R14 = BitAnd((S.R0 + (625)), 0xFFFFFFFF)
        -- 0x00057f38 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00057f3c SW
        S.mem[(S.R10 + (20))] = S.R14
        -- 0x00057f40 SW
        S.mem[(S.R10 + (16))] = S.R15
        -- 0x00057f44 SW
        S.mem[(S.R19 + (64))] = S.R10
        -- 0x00057f48 SW
        S.mem[(S.R10 + (0))] = S.R0
        -- 0x00057f4c JAL
        S.pc = 0x57e3c
        return
end
EsoDoom.AotBlockInsnCounts[0x57f34] = 7

EsoDoom.AotBlocks[0x57f50] = function(S)
        -- 0x00057f50 AUIPC
        S.R13 = 0x6af50
        -- 0x00057f54 ADDI
        S.R13 = BitAnd((S.R13 + (-1912)), 0xFFFFFFFF)
        -- 0x00057f58 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057f5c ADDI
        S.R11 = BitAnd((S.R0 + (325)), 0xFFFFFFFF)
        -- 0x00057f60 AUIPC
        S.R10 = 0x6af60
        -- 0x00057f64 ADDI
        S.R10 = BitAnd((S.R10 + (-1524)), 0xFFFFFFFF)
        -- 0x00057f68 JAL
        S.R1 = 0x57f6c
        S.pc = 0x5e264
        return
end
EsoDoom.AotBlockInsnCounts[0x57f50] = 7

EsoDoom.AotBlocks[0x57f6c] = function(S)
        -- 0x00057f6c ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00057f70 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00057f74 LW
        S.R18 = S.mem[(S.R11 + (16))] or 0
        -- 0x00057f78 LW
        S.R15 = S.mem[(S.R11 + (8))] or 0
        -- 0x00057f7c SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00057f80 SRAI
        S.R20 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 5), 0xFFFFFFFF)
        -- 0x00057f84 ADD
        S.R18 = BitAnd((S.R20 + S.R18), 0xFFFFFFFF)
        -- 0x00057f88 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00057f8c SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00057f90 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00057f94 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00057f98 ADDI
        S.R8 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x00057f9c ADDI
        S.R9 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00057fa0 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00057fa4 LW
        S.R11 = S.mem[(S.R11 + (4))] or 0
        -- 0x00057fa8 BGE
        do local a = S.R15; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x57fb8 else S.pc = 0x57fac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x57f6c] = 16

EsoDoom.AotBlocks[0x57fac] = function(S)
        -- 0x00057fac SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00057fb0 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00057fb4 BLT
        do local a = S.R15; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x57fac else S.pc = 0x57fb8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x57fac] = 3

EsoDoom.AotBlocks[0x57fb8] = function(S)
        -- 0x00057fb8 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00057fbc SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x00057fc0 JAL
        S.R1 = 0x57fc4
        S.pc = 0x57540
        return
end
EsoDoom.AotBlockInsnCounts[0x57fb8] = 3

EsoDoom.AotBlocks[0x57fc4] = function(S)
        -- 0x00057fc4 LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x00057fc8 BEQ
        if S.R10 == S.R0 then S.pc = 0x580d8 else S.pc = 0x57fcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x57fc4] = 2

EsoDoom.AotBlocks[0x57fcc] = function(S)
        -- 0x00057fcc ADDI
        S.R11 = BitAnd((S.R10 + (20)), 0xFFFFFFFF)
        -- 0x00057fd0 BGE
        do local a = S.R0; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x57ff8 else S.pc = 0x57fd4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x57fcc] = 2

EsoDoom.AotBlocks[0x57fd4] = function(S)
        -- 0x00057fd4 ADDI
        S.R14 = BitAnd((S.R20 + (5)), 0xFFFFFFFF)
        -- 0x00057fd8 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00057fdc ADD
        S.R14 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00057fe0 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00057fe4 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00057fe8 SW
        S.mem[(S.R15 + (-4))] = S.R0
        -- 0x00057fec BNE
        if S.R15 ~= S.R14 then S.pc = 0x57fe4 else S.pc = 0x57ff0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57fd4] = 7

EsoDoom.AotBlocks[0x57fe4] = function(S)
        -- 0x00057fe4 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00057fe8 SW
        S.mem[(S.R15 + (-4))] = S.R0
        -- 0x00057fec BNE
        if S.R15 ~= S.R14 then S.pc = 0x57fe4 else S.pc = 0x57ff0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57fe4] = 3

EsoDoom.AotBlocks[0x57ff0] = function(S)
        -- 0x00057ff0 SLLI
        S.R20 = BitAnd((S.R20 * 4), 0xFFFFFFFF)
        -- 0x00057ff4 ADD
        S.R11 = BitAnd((S.R11 + S.R20), 0xFFFFFFFF)
        -- 0x00057ff8 LW
        S.R16 = S.mem[(S.R9 + (16))] or 0
        -- 0x00057ffc ADDI
        S.R15 = BitAnd((S.R9 + (20)), 0xFFFFFFFF)
        -- 0x00058000 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x1f)
        -- 0x00058004 SLLI
        S.R16 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x00058008 ADD
        S.R16 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x0005800c BEQ
        if S.R12 == S.R0 then S.pc = 0x580ac else S.pc = 0x58010 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57ff0] = 8

EsoDoom.AotBlocks[0x57ff4] = function(S)
        -- 0x00057ff4 ADD
        S.R11 = BitAnd((S.R11 + S.R20), 0xFFFFFFFF)
        -- 0x00057ff8 LW
        S.R16 = S.mem[(S.R9 + (16))] or 0
        -- 0x00057ffc ADDI
        S.R15 = BitAnd((S.R9 + (20)), 0xFFFFFFFF)
        -- 0x00058000 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x1f)
        -- 0x00058004 SLLI
        S.R16 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x00058008 ADD
        S.R16 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x0005800c BEQ
        if S.R12 == S.R0 then S.pc = 0x580ac else S.pc = 0x58010 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57ff4] = 7

EsoDoom.AotBlocks[0x57ff8] = function(S)
        -- 0x00057ff8 LW
        S.R16 = S.mem[(S.R9 + (16))] or 0
        -- 0x00057ffc ADDI
        S.R15 = BitAnd((S.R9 + (20)), 0xFFFFFFFF)
        -- 0x00058000 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x1f)
        -- 0x00058004 SLLI
        S.R16 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x00058008 ADD
        S.R16 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x0005800c BEQ
        if S.R12 == S.R0 then S.pc = 0x580ac else S.pc = 0x58010 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57ff8] = 6

EsoDoom.AotBlocks[0x58000] = function(S)
        -- 0x00058000 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x1f)
        -- 0x00058004 SLLI
        S.R16 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x00058008 ADD
        S.R16 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x0005800c BEQ
        if S.R12 == S.R0 then S.pc = 0x580ac else S.pc = 0x58010 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58000] = 4

EsoDoom.AotBlocks[0x58010] = function(S)
        -- 0x00058010 ADDI
        S.R6 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00058014 SUB
        S.R6 = BitAnd((S.R6 - S.R12), 0xFFFFFFFF)
        -- 0x00058018 ADDI
        S.R17 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005801c ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00058020 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00058024 ADDI
        S.R17 = BitAnd((S.R17 + (4)), 0xFFFFFFFF)
        -- 0x00058028 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0005802c SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R12 % 0x20)), 0xFFFFFFFF)
        -- 0x00058030 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x00058034 SW
        S.mem[(S.R17 + (-4))] = S.R14
        -- 0x00058038 LW
        S.R13 = S.mem[(S.R15 + (-4))] or 0
        -- 0x0005803c SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, S.R6 % 0x20), 0xFFFFFFFF)
        -- 0x00058040 BLTU
        if S.R15 < S.R16 then S.pc = 0x58020 else S.pc = 0x58044 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58010] = 13

EsoDoom.AotBlocks[0x58020] = function(S)
        -- 0x00058020 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00058024 ADDI
        S.R17 = BitAnd((S.R17 + (4)), 0xFFFFFFFF)
        -- 0x00058028 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0005802c SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R12 % 0x20)), 0xFFFFFFFF)
        -- 0x00058030 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x00058034 SW
        S.mem[(S.R17 + (-4))] = S.R14
        -- 0x00058038 LW
        S.R13 = S.mem[(S.R15 + (-4))] or 0
        -- 0x0005803c SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, S.R6 % 0x20), 0xFFFFFFFF)
        -- 0x00058040 BLTU
        if S.R15 < S.R16 then S.pc = 0x58020 else S.pc = 0x58044 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58020] = 9

EsoDoom.AotBlocks[0x58044] = function(S)
        -- 0x00058044 ADDI
        S.R15 = BitAnd((S.R9 + (21)), 0xFFFFFFFF)
        -- 0x00058048 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005804c BLTU
        if S.R16 < S.R15 then S.pc = 0x5805c else S.pc = 0x58050 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58044] = 3

EsoDoom.AotBlocks[0x58050] = function(S)
        -- 0x00058050 SUB
        S.R16 = BitAnd((S.R16 - S.R9), 0xFFFFFFFF)
        -- 0x00058054 ADDI
        S.R16 = BitAnd((S.R16 + (-21)), 0xFFFFFFFF)
        -- 0x00058058 ANDI
        S.R14 = EsoDoom.BitAnd(S.R16, 0xfffffffc)
        -- 0x0005805c ADD
        S.R11 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x00058060 SW
        S.mem[(S.R11 + (4))] = S.R13
        -- 0x00058064 BNE
        if S.R13 ~= S.R0 then S.pc = 0x5806c else S.pc = 0x58068 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58050] = 6

EsoDoom.AotBlocks[0x5805c] = function(S)
        -- 0x0005805c ADD
        S.R11 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x00058060 SW
        S.mem[(S.R11 + (4))] = S.R13
        -- 0x00058064 BNE
        if S.R13 ~= S.R0 then S.pc = 0x5806c else S.pc = 0x58068 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5805c] = 3

EsoDoom.AotBlocks[0x58068] = function(S)
        -- 0x00058068 ADDI
        S.R8 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005806c LW
        S.R14 = S.mem[(S.R9 + (4))] or 0
        -- 0x00058070 LW
        S.R15 = S.mem[(S.R19 + (68))] or 0
        -- 0x00058074 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00058078 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0005807c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00058080 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00058084 SW
        S.mem[(S.R10 + (16))] = S.R8
        -- 0x00058088 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0005808c SW
        S.mem[(S.R9 + (0))] = S.R14
        -- 0x00058090 SW
        S.mem[(S.R15 + (0))] = S.R9
        -- 0x00058094 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00058098 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0005809c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x000580a0 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x000580a4 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x000580a8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58068] = 17

EsoDoom.AotBlocks[0x5806c] = function(S)
        -- 0x0005806c LW
        S.R14 = S.mem[(S.R9 + (4))] or 0
        -- 0x00058070 LW
        S.R15 = S.mem[(S.R19 + (68))] or 0
        -- 0x00058074 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00058078 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0005807c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00058080 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00058084 SW
        S.mem[(S.R10 + (16))] = S.R8
        -- 0x00058088 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0005808c SW
        S.mem[(S.R9 + (0))] = S.R14
        -- 0x00058090 SW
        S.mem[(S.R15 + (0))] = S.R9
        -- 0x00058094 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00058098 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0005809c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x000580a0 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x000580a4 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x000580a8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5806c] = 16

EsoDoom.AotBlocks[0x580ac] = function(S)
        -- 0x000580ac LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x000580b0 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x000580b4 ADDI
        S.R11 = BitAnd((S.R11 + (4)), 0xFFFFFFFF)
        -- 0x000580b8 SW
        S.mem[(S.R11 + (-4))] = S.R14
        -- 0x000580bc BGEU
        if S.R15 >= S.R16 then S.pc = 0x58068 else S.pc = 0x580c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x580ac] = 5

EsoDoom.AotBlocks[0x580c0] = function(S)
        -- 0x000580c0 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x000580c4 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x000580c8 ADDI
        S.R11 = BitAnd((S.R11 + (4)), 0xFFFFFFFF)
        -- 0x000580cc SW
        S.mem[(S.R11 + (-4))] = S.R14
        -- 0x000580d0 BLTU
        if S.R15 < S.R16 then S.pc = 0x580ac else S.pc = 0x580d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x580c0] = 5

EsoDoom.AotBlocks[0x580d4] = function(S)
        -- 0x000580d4 JAL
        S.pc = 0x58068
        return
end
EsoDoom.AotBlockInsnCounts[0x580d4] = 1

EsoDoom.AotBlocks[0x580d8] = function(S)
        -- 0x000580d8 AUIPC
        S.R13 = 0x6a0d8
        -- 0x000580dc ADDI
        S.R13 = BitAnd((S.R13 + (1792)), 0xFFFFFFFF)
        -- 0x000580e0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000580e4 ADDI
        S.R11 = BitAnd((S.R0 + (478)), 0xFFFFFFFF)
        -- 0x000580e8 AUIPC
        S.R10 = 0x6b0e8
        -- 0x000580ec ADDI
        S.R10 = BitAnd((S.R10 + (-1916)), 0xFFFFFFFF)
        -- 0x000580f0 JAL
        S.R1 = 0x580f4
        S.pc = 0x5e264
        return
end
EsoDoom.AotBlockInsnCounts[0x580d8] = 7

EsoDoom.AotBlocks[0x580f4] = function(S)
        -- 0x000580f4 LW
        S.R14 = S.mem[(S.R10 + (16))] or 0
        -- 0x000580f8 LW
        S.R15 = S.mem[(S.R11 + (16))] or 0
        -- 0x000580fc ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00058100 SUB
        S.R10 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00058104 BNE
        if S.R14 ~= S.R15 then S.pc = 0x58148 else S.pc = 0x58108 end
        return
end
EsoDoom.AotBlockInsnCounts[0x580f4] = 5

EsoDoom.AotBlocks[0x58108] = function(S)
        -- 0x00058108 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0005810c ADDI
        S.R12 = BitAnd((S.R12 + (20)), 0xFFFFFFFF)
        -- 0x00058110 ADDI
        S.R11 = BitAnd((S.R11 + (20)), 0xFFFFFFFF)
        -- 0x00058114 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x00058118 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0005811c JAL
        S.pc = 0x58124
        return
end
EsoDoom.AotBlockInsnCounts[0x58108] = 6

EsoDoom.AotBlocks[0x58120] = function(S)
        -- 0x00058120 BGEU
        if S.R12 >= S.R15 then S.pc = 0x58148 else S.pc = 0x58124 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58120] = 1

EsoDoom.AotBlocks[0x58124] = function(S)
        -- 0x00058124 LW
        S.R13 = S.mem[(S.R15 + (-4))] or 0
        -- 0x00058128 LW
        S.R14 = S.mem[(S.R11 + (-4))] or 0
        -- 0x0005812c ADDI
        S.R15 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x00058130 ADDI
        S.R11 = BitAnd((S.R11 + (-4)), 0xFFFFFFFF)
        -- 0x00058134 BEQ
        if S.R13 == S.R14 then S.pc = 0x58120 else S.pc = 0x58138 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58124] = 5

EsoDoom.AotBlocks[0x58138] = function(S)
        -- 0x00058138 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005813c BGEU
        if S.R13 >= S.R14 then S.pc = 0x58148 else S.pc = 0x58140 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58138] = 2

EsoDoom.AotBlocks[0x58140] = function(S)
        -- 0x00058140 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00058144 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58140] = 2

EsoDoom.AotBlocks[0x58148] = function(S)
        -- 0x00058148 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58148] = 1

EsoDoom.AotBlocks[0x5814c] = function(S)
        -- 0x0005814c LW
        S.R14 = S.mem[(S.R11 + (16))] or 0
        -- 0x00058150 LW
        S.R15 = S.mem[(S.R12 + (16))] or 0
        -- 0x00058154 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00058158 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0005815c ADDI
        S.R30 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00058160 SUB
        S.R17 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00058164 BNE
        if S.R14 ~= S.R15 then S.pc = 0x581a4 else S.pc = 0x58168 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5814c] = 7

EsoDoom.AotBlocks[0x58168] = function(S)
        -- 0x00058168 SLLI
        S.R13 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0005816c ADDI
        S.R11 = BitAnd((S.R11 + (20)), 0xFFFFFFFF)
        -- 0x00058170 ADDI
        S.R14 = BitAnd((S.R12 + (20)), 0xFFFFFFFF)
        -- 0x00058174 ADD
        S.R15 = BitAnd((S.R11 + S.R13), 0xFFFFFFFF)
        -- 0x00058178 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0005817c JAL
        S.pc = 0x58184
        return
end
EsoDoom.AotBlockInsnCounts[0x58168] = 6

EsoDoom.AotBlocks[0x58180] = function(S)
        -- 0x00058180 BGEU
        if S.R11 >= S.R15 then S.pc = 0x58318 else S.pc = 0x58184 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58180] = 1

EsoDoom.AotBlocks[0x58184] = function(S)
        -- 0x00058184 LW
        S.R16 = S.mem[(S.R15 + (-4))] or 0
        -- 0x00058188 LW
        S.R13 = S.mem[(S.R14 + (-4))] or 0
        -- 0x0005818c ADDI
        S.R15 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x00058190 ADDI
        S.R14 = BitAnd((S.R14 + (-4)), 0xFFFFFFFF)
        -- 0x00058194 BEQ
        if S.R16 == S.R13 then S.pc = 0x58180 else S.pc = 0x58198 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58184] = 5

EsoDoom.AotBlocks[0x58198] = function(S)
        -- 0x00058198 BGEU
        if S.R16 >= S.R13 then S.pc = 0x5833c else S.pc = 0x5819c end
        return
end
EsoDoom.AotBlockInsnCounts[0x58198] = 1

EsoDoom.AotBlocks[0x5819c] = function(S)
        -- 0x0005819c ADDI
        S.R17 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000581a0 JAL
        S.pc = 0x581b8
        return
end
EsoDoom.AotBlockInsnCounts[0x5819c] = 2

EsoDoom.AotBlocks[0x581a4] = function(S)
        -- 0x000581a4 BLT
        do local a = S.R17; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5819c else S.pc = 0x581a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x581a4] = 1

EsoDoom.AotBlocks[0x581a8] = function(S)
        -- 0x000581a8 ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000581ac ADDI
        S.R17 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000581b0 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000581b4 ADDI
        S.R30 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000581b8 LW
        S.R11 = S.mem[(S.R12 + (4))] or 0
        -- 0x000581bc SW
        S.mem[(S.R2 + (12))] = S.R30
        -- 0x000581c0 SW
        S.mem[(S.R2 + (8))] = S.R17
        -- 0x000581c4 SW
        S.mem[(S.R2 + (4))] = S.R12
        -- 0x000581c8 JAL
        S.R1 = 0x581cc
        S.pc = 0x57540
        return
end
EsoDoom.AotBlockInsnCounts[0x581a8] = 9

EsoDoom.AotBlocks[0x581b8] = function(S)
        -- 0x000581b8 LW
        S.R11 = S.mem[(S.R12 + (4))] or 0
        -- 0x000581bc SW
        S.mem[(S.R2 + (12))] = S.R30
        -- 0x000581c0 SW
        S.mem[(S.R2 + (8))] = S.R17
        -- 0x000581c4 SW
        S.mem[(S.R2 + (4))] = S.R12
        -- 0x000581c8 JAL
        S.R1 = 0x581cc
        S.pc = 0x57540
        return
end
EsoDoom.AotBlockInsnCounts[0x581b8] = 5

EsoDoom.AotBlocks[0x581cc] = function(S)
        -- 0x000581cc LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x000581d0 LW
        S.R17 = S.mem[(S.R2 + (8))] or 0
        -- 0x000581d4 LW
        S.R30 = S.mem[(S.R2 + (12))] or 0
        -- 0x000581d8 BEQ
        if S.R10 == S.R0 then S.pc = 0x58368 else S.pc = 0x581dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x581cc] = 4

EsoDoom.AotBlocks[0x581dc] = function(S)
        -- 0x000581dc LW
        S.R16 = S.mem[(S.R12 + (16))] or 0
        -- 0x000581e0 LW
        S.R31 = S.mem[(S.R30 + (16))] or 0
        -- 0x000581e4 ADDI
        S.R5 = BitAnd((S.R12 + (20)), 0xFFFFFFFF)
        -- 0x000581e8 SLLI
        S.R14 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x000581ec SLLI
        S.R31 = BitAnd((S.R31 * 4), 0xFFFFFFFF)
        -- 0x000581f0 ADDI
        S.R12 = BitAnd((S.R30 + (20)), 0xFFFFFFFF)
        -- 0x000581f4 ADDI
        S.R7 = BitAnd((S.R10 + (20)), 0xFFFFFFFF)
        -- 0x000581f8 SW
        S.mem[(S.R10 + (12))] = S.R17
        -- 0x000581fc ADD
        S.R6 = BitAnd((S.R5 + S.R14), 0xFFFFFFFF)
        -- 0x00058200 ADD
        S.R31 = BitAnd((S.R12 + S.R31), 0xFFFFFFFF)
        -- 0x00058204 ADDI
        S.R29 = BitAnd((S.R5 + (0)), 0xFFFFFFFF)
        -- 0x00058208 ADDI
        S.R28 = BitAnd((S.R7 + (0)), 0xFFFFFFFF)
        -- 0x0005820c ADDI
        S.R17 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00058210 LW
        S.R14 = S.mem[(S.R29 + (0))] or 0
        -- 0x00058214 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x00058218 ADDI
        S.R28 = BitAnd((S.R28 + (4)), 0xFFFFFFFF)
        -- 0x0005821c SLLI
        S.R15 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00058220 SLLI
        S.R11 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00058224 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00058228 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x0005822c SUB
        S.R15 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x00058230 ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x00058234 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00058238 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x0005823c SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x00058240 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00058244 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00058248 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0005824c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00058250 SLLI
        S.R13 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00058254 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00058258 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x0005825c SW
        S.mem[(S.R28 + (-4))] = S.R15
        -- 0x00058260 ADDI
        S.R29 = BitAnd((S.R29 + (4)), 0xFFFFFFFF)
        -- 0x00058264 SRAI
        S.R17 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00058268 BLTU
        if S.R12 < S.R31 then S.pc = 0x58210 else S.pc = 0x5826c end
        return
end
EsoDoom.AotBlockInsnCounts[0x581dc] = 36

EsoDoom.AotBlocks[0x58210] = function(S)
        -- 0x00058210 LW
        S.R14 = S.mem[(S.R29 + (0))] or 0
        -- 0x00058214 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x00058218 ADDI
        S.R28 = BitAnd((S.R28 + (4)), 0xFFFFFFFF)
        -- 0x0005821c SLLI
        S.R15 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00058220 SLLI
        S.R11 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00058224 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00058228 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x0005822c SUB
        S.R15 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x00058230 ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x00058234 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00058238 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x0005823c SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x00058240 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00058244 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00058248 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0005824c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00058250 SLLI
        S.R13 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00058254 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00058258 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x0005825c SW
        S.mem[(S.R28 + (-4))] = S.R15
        -- 0x00058260 ADDI
        S.R29 = BitAnd((S.R29 + (4)), 0xFFFFFFFF)
        -- 0x00058264 SRAI
        S.R17 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00058268 BLTU
        if S.R12 < S.R31 then S.pc = 0x58210 else S.pc = 0x5826c end
        return
end
EsoDoom.AotBlockInsnCounts[0x58210] = 23

EsoDoom.AotBlocks[0x5826c] = function(S)
        -- 0x0005826c ADDI
        S.R13 = BitAnd((S.R30 + (21)), 0xFFFFFFFF)
        -- 0x00058270 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00058274 BLTU
        if S.R31 < S.R13 then S.pc = 0x58284 else S.pc = 0x58278 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5826c] = 3

EsoDoom.AotBlocks[0x58278] = function(S)
        -- 0x00058278 SUB
        S.R31 = BitAnd((S.R31 - S.R30), 0xFFFFFFFF)
        -- 0x0005827c ADDI
        S.R31 = BitAnd((S.R31 + (-21)), 0xFFFFFFFF)
        -- 0x00058280 ANDI
        S.R14 = EsoDoom.BitAnd(S.R31, 0xfffffffc)
        -- 0x00058284 ADD
        S.R29 = BitAnd((S.R5 + S.R14), 0xFFFFFFFF)
        -- 0x00058288 ADDI
        S.R29 = BitAnd((S.R29 + (4)), 0xFFFFFFFF)
        -- 0x0005828c ADD
        S.R14 = BitAnd((S.R14 + S.R7), 0xFFFFFFFF)
        -- 0x00058290 SUB
        S.R28 = BitAnd((S.R7 - S.R5), 0xFFFFFFFF)
        -- 0x00058294 ADDI
        S.R12 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x00058298 ADDI
        S.R30 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x0005829c BGEU
        if S.R29 >= S.R6 then S.pc = 0x582f4 else S.pc = 0x582a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58278] = 10

EsoDoom.AotBlocks[0x58284] = function(S)
        -- 0x00058284 ADD
        S.R29 = BitAnd((S.R5 + S.R14), 0xFFFFFFFF)
        -- 0x00058288 ADDI
        S.R29 = BitAnd((S.R29 + (4)), 0xFFFFFFFF)
        -- 0x0005828c ADD
        S.R14 = BitAnd((S.R14 + S.R7), 0xFFFFFFFF)
        -- 0x00058290 SUB
        S.R28 = BitAnd((S.R7 - S.R5), 0xFFFFFFFF)
        -- 0x00058294 ADDI
        S.R12 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x00058298 ADDI
        S.R30 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x0005829c BGEU
        if S.R29 >= S.R6 then S.pc = 0x582f4 else S.pc = 0x582a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58284] = 7

