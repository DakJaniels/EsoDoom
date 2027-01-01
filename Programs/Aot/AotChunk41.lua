-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x51864] = function(S)
        -- 0x00051864 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00051868 LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0005186c ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00051870 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00051874 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00051878 JAL
        S.pc = 0x4e5e0
        return
end
EsoDoom.AotBlockInsnCounts[0x51864] = 6

EsoDoom.AotBlocks[0x5187c] = function(S)
        -- 0x0005187c LHU
        do local a = S.R11 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x00051880 LW
        S.R28 = S.mem[(S.R11 + (100))] or 0
        -- 0x00051884 LHU
        do local a = S.R11 + (14); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R6 = h end
        -- 0x00051888 LW
        S.R17 = S.mem[(S.R11 + (28))] or 0
        -- 0x0005188c LW
        S.R16 = S.mem[(S.R11 + (36))] or 0
        -- 0x00051890 ADDI
        S.R2 = BitAnd((S.R2 + (-1168)), 0xFFFFFFFF)
        -- 0x00051894 ADDI
        S.R14 = BitAnd((S.R0 + (1024)), 0xFFFFFFFF)
        -- 0x00051898 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffd)
        -- 0x0005189c SW
        S.mem[(S.R2 + (1160))] = S.R8
        -- 0x000518a0 SW
        S.mem[(S.R2 + (1152))] = S.R18
        -- 0x000518a4 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000518a8 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000518ac ADDI
        S.R11 = BitAnd((S.R2 + (128)), 0xFFFFFFFF)
        -- 0x000518b0 ADDI
        S.R10 = BitAnd((S.R2 + (112)), 0xFFFFFFFF)
        -- 0x000518b4 SW
        S.mem[(S.R2 + (1164))] = S.R1
        -- 0x000518b8 SW
        S.mem[(S.R2 + (1156))] = S.R9
        -- 0x000518bc SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x000518c0 ADDI
        S.R9 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000518c4 SH
        do local a = S.R2 + (36)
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
        -- 0x000518c8 SW
        S.mem[(S.R2 + (124))] = S.R28
        -- 0x000518cc SH
        do local a = S.R2 + (38)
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
        -- 0x000518d0 SW
        S.mem[(S.R2 + (52))] = S.R17
        -- 0x000518d4 SW
        S.mem[(S.R2 + (60))] = S.R16
        -- 0x000518d8 SW
        S.mem[(S.R2 + (24))] = S.R11
        -- 0x000518dc SW
        S.mem[(S.R2 + (40))] = S.R11
        -- 0x000518e0 SW
        S.mem[(S.R2 + (32))] = S.R14
        -- 0x000518e4 SW
        S.mem[(S.R2 + (44))] = S.R14
        -- 0x000518e8 SW
        S.mem[(S.R2 + (48))] = S.R0
        -- 0x000518ec JAL
        S.R1 = 0x518f0
        S.pc = 0x5475c
        return
end
EsoDoom.AotBlockInsnCounts[0x5187c] = 29

EsoDoom.AotBlocks[0x518f0] = function(S)
        -- 0x000518f0 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x000518f4 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000518f8 ADDI
        S.R11 = BitAnd((S.R2 + (24)), 0xFFFFFFFF)
        -- 0x000518fc ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00051900 JAL
        S.R1 = 0x51904
        S.pc = 0x4e5e0
        return
end
EsoDoom.AotBlockInsnCounts[0x518f0] = 5

EsoDoom.AotBlocks[0x51904] = function(S)
        -- 0x00051904 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00051908 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x51948 else S.pc = 0x5190c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x51904] = 2

EsoDoom.AotBlocks[0x5190c] = function(S)
        -- 0x0005190c LHU
        do local a = S.R2 + (36); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x00051910 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x40)
        -- 0x00051914 BEQ
        if S.R15 == S.R0 then S.pc = 0x51924 else S.pc = 0x51918 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5190c] = 3

EsoDoom.AotBlocks[0x51918] = function(S)
        -- 0x00051918 LHU
        do local a = S.R8 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x0005191c ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x40), 0xFFFFFFFF)
        -- 0x00051920 SH
        do local a = S.R8 + (12)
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
        -- 0x00051924 LW
        S.R10 = S.mem[(S.R2 + (112))] or 0
        -- 0x00051928 JAL
        S.R1 = 0x5192c
        S.pc = 0x54760
        return
end
EsoDoom.AotBlockInsnCounts[0x51918] = 5

EsoDoom.AotBlocks[0x51924] = function(S)
        -- 0x00051924 LW
        S.R10 = S.mem[(S.R2 + (112))] or 0
        -- 0x00051928 JAL
        S.R1 = 0x5192c
        S.pc = 0x54760
        return
end
EsoDoom.AotBlockInsnCounts[0x51924] = 2

EsoDoom.AotBlocks[0x5192c] = function(S)
        -- 0x0005192c LW
        S.R1 = S.mem[(S.R2 + (1164))] or 0
        -- 0x00051930 LW
        S.R8 = S.mem[(S.R2 + (1160))] or 0
        -- 0x00051934 LW
        S.R18 = S.mem[(S.R2 + (1152))] or 0
        -- 0x00051938 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005193c LW
        S.R9 = S.mem[(S.R2 + (1156))] or 0
        -- 0x00051940 ADDI
        S.R2 = BitAnd((S.R2 + (1168)), 0xFFFFFFFF)
        -- 0x00051944 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5192c] = 7

EsoDoom.AotBlocks[0x51948] = function(S)
        -- 0x00051948 ADDI
        S.R11 = BitAnd((S.R2 + (24)), 0xFFFFFFFF)
        -- 0x0005194c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00051950 JAL
        S.R1 = 0x51954
        S.pc = 0x51d70
        return
end
EsoDoom.AotBlockInsnCounts[0x51948] = 3

EsoDoom.AotBlocks[0x51954] = function(S)
        -- 0x00051954 BEQ
        if S.R10 == S.R0 then S.pc = 0x5190c else S.pc = 0x51958 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51954] = 1

EsoDoom.AotBlocks[0x51958] = function(S)
        -- 0x00051958 ADDI
        S.R9 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005195c JAL
        S.pc = 0x5190c
        return
end
EsoDoom.AotBlockInsnCounts[0x51958] = 2

EsoDoom.AotBlocks[0x51960] = function(S)
        -- 0x00051960 LW
        S.R14 = S.mem[(S.R12 + (8))] or 0
        -- 0x00051964 BNE
        if S.R14 ~= S.R0 then S.pc = 0x51974 else S.pc = 0x51968 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51960] = 2

EsoDoom.AotBlocks[0x51968] = function(S)
        -- 0x00051968 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005196c SW
        S.mem[(S.R12 + (4))] = S.R0
        -- 0x00051970 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51968] = 3

EsoDoom.AotBlocks[0x51974] = function(S)
        -- 0x00051974 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00051978 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0005197c SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x00051980 JAL
        S.R1 = 0x51984
        S.pc = 0x52854
        return
end
EsoDoom.AotBlockInsnCounts[0x51974] = 4

EsoDoom.AotBlocks[0x51984] = function(S)
        -- 0x00051984 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00051988 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005198c SW
        S.mem[(S.R15 + (8))] = S.R0
        -- 0x00051990 SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x00051994 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00051998 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51984] = 6

EsoDoom.AotBlocks[0x5199c] = function(S)
        -- 0x0005199c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000519a0 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000519a4 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x000519a8 BEQ
        if S.R11 == S.R0 then S.pc = 0x51a8c else S.pc = 0x519ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x5199c] = 4

EsoDoom.AotBlocks[0x519ac] = function(S)
        -- 0x000519ac SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x000519b0 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x000519b4 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000519b8 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000519bc BEQ
        if S.R10 == S.R0 then S.pc = 0x519c8 else S.pc = 0x519c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x519ac] = 5

EsoDoom.AotBlocks[0x519c0] = function(S)
        -- 0x000519c0 LW
        S.R15 = S.mem[(S.R10 + (52))] or 0
        -- 0x000519c4 BEQ
        if S.R15 == S.R0 then S.pc = 0x51ac4 else S.pc = 0x519c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x519c0] = 2

EsoDoom.AotBlocks[0x519c8] = function(S)
        -- 0x000519c8 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x000519cc LH
        do local a = S.R8 + (12); local m = a % 4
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
        -- 0x000519d0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x000519d4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x51a80 else S.pc = 0x519d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x519c8] = 4

EsoDoom.AotBlocks[0x519d8] = function(S)
        -- 0x000519d8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x200)
        -- 0x000519dc BEQ
        if S.R14 == S.R0 then S.pc = 0x51acc else S.pc = 0x519e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x519d8] = 2

EsoDoom.AotBlocks[0x519e0] = function(S)
        -- 0x000519e0 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000519e4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000519e8 JAL
        S.R1 = 0x519ec
        S.pc = 0x51b14
        return
end
EsoDoom.AotBlockInsnCounts[0x519e0] = 3

EsoDoom.AotBlocks[0x519ec] = function(S)
        -- 0x000519ec LW
        S.R15 = S.mem[(S.R8 + (44))] or 0
        -- 0x000519f0 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000519f4 BEQ
        if S.R15 == S.R0 then S.pc = 0x51a08 else S.pc = 0x519f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x519ec] = 3

EsoDoom.AotBlocks[0x519f8] = function(S)
        -- 0x000519f8 LW
        S.R11 = S.mem[(S.R8 + (28))] or 0
        -- 0x000519fc ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00051a00 JALR
        do local t = S.R15 + (0); S.R1 = 0x51a04; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x519f8] = 3

EsoDoom.AotBlocks[0x51a08] = function(S)
        -- 0x00051a08 LHU
        do local a = S.R8 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x00051a0c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x80)
        -- 0x00051a10 BNE
        if S.R15 ~= S.R0 then S.pc = 0x51ab4 else S.pc = 0x51a14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51a08] = 3

EsoDoom.AotBlocks[0x51a14] = function(S)
        -- 0x00051a14 LW
        S.R11 = S.mem[(S.R8 + (48))] or 0
        -- 0x00051a18 BEQ
        if S.R11 == S.R0 then S.pc = 0x51a30 else S.pc = 0x51a1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x51a14] = 2

EsoDoom.AotBlocks[0x51a1c] = function(S)
        -- 0x00051a1c ADDI
        S.R15 = BitAnd((S.R8 + (64)), 0xFFFFFFFF)
        -- 0x00051a20 BEQ
        if S.R11 == S.R15 then S.pc = 0x51a2c else S.pc = 0x51a24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51a1c] = 2

EsoDoom.AotBlocks[0x51a24] = function(S)
        -- 0x00051a24 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00051a28 JAL
        S.R1 = 0x51a2c
        S.pc = 0x56658
        return
end
EsoDoom.AotBlockInsnCounts[0x51a24] = 2

EsoDoom.AotBlocks[0x51a2c] = function(S)
        -- 0x00051a2c SW
        S.mem[(S.R8 + (48))] = S.R0
        -- 0x00051a30 LW
        S.R11 = S.mem[(S.R8 + (68))] or 0
        -- 0x00051a34 BEQ
        if S.R11 == S.R0 then S.pc = 0x51a44 else S.pc = 0x51a38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51a2c] = 3

EsoDoom.AotBlocks[0x51a30] = function(S)
        -- 0x00051a30 LW
        S.R11 = S.mem[(S.R8 + (68))] or 0
        -- 0x00051a34 BEQ
        if S.R11 == S.R0 then S.pc = 0x51a44 else S.pc = 0x51a38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51a30] = 2

EsoDoom.AotBlocks[0x51a38] = function(S)
        -- 0x00051a38 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00051a3c JAL
        S.R1 = 0x51a40
        S.pc = 0x56658
        return
end
EsoDoom.AotBlockInsnCounts[0x51a38] = 2

EsoDoom.AotBlocks[0x51a40] = function(S)
        -- 0x00051a40 SW
        S.mem[(S.R8 + (68))] = S.R0
        -- 0x00051a44 JAL
        S.R1 = 0x51a48
        S.pc = 0x522e0
        return
end
EsoDoom.AotBlockInsnCounts[0x51a40] = 2

EsoDoom.AotBlocks[0x51a44] = function(S)
        -- 0x00051a44 JAL
        S.R1 = 0x51a48
        S.pc = 0x522e0
        return
end
EsoDoom.AotBlockInsnCounts[0x51a44] = 1

EsoDoom.AotBlocks[0x51a48] = function(S)
        -- 0x00051a48 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x00051a4c SH
        do local a = S.R8 + (12)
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
        -- 0x00051a50 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00051a54 BEQ
        if S.R15 == S.R0 then S.pc = 0x51afc else S.pc = 0x51a58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51a48] = 4

EsoDoom.AotBlocks[0x51a58] = function(S)
        -- 0x00051a58 LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x00051a5c JAL
        S.R1 = 0x51a60
        S.pc = 0x54760
        return
end
EsoDoom.AotBlockInsnCounts[0x51a58] = 2

EsoDoom.AotBlocks[0x51a60] = function(S)
        -- 0x00051a60 JAL
        S.R1 = 0x51a64
        S.pc = 0x522e8
        return
end
EsoDoom.AotBlockInsnCounts[0x51a60] = 1

EsoDoom.AotBlocks[0x51a64] = function(S)
        -- 0x00051a64 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00051a68 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051a6c LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00051a70 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00051a74 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x00051a78 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00051a7c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51a64] = 7

EsoDoom.AotBlocks[0x51a80] = function(S)
        -- 0x00051a80 BNE
        if S.R14 ~= S.R0 then S.pc = 0x519e0 else S.pc = 0x51a84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51a80] = 1

EsoDoom.AotBlocks[0x51a84] = function(S)
        -- 0x00051a84 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051a88 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00051a8c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00051a90 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00051a94 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00051a98 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x00051a9c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00051aa0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51a84] = 8

EsoDoom.AotBlocks[0x51a8c] = function(S)
        -- 0x00051a8c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00051a90 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00051a94 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00051a98 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x00051a9c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00051aa0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51a8c] = 6

EsoDoom.AotBlocks[0x51ab4] = function(S)
        -- 0x00051ab4 LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x00051ab8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00051abc JAL
        S.R1 = 0x51ac0
        S.pc = 0x56658
        return
end
EsoDoom.AotBlockInsnCounts[0x51ab4] = 3

EsoDoom.AotBlocks[0x51ac0] = function(S)
        -- 0x00051ac0 JAL
        S.pc = 0x51a14
        return
end
EsoDoom.AotBlockInsnCounts[0x51ac0] = 1

EsoDoom.AotBlocks[0x51ac4] = function(S)
        -- 0x00051ac4 JAL
        S.R1 = 0x51ac8
        S.pc = 0x52280
        return
end
EsoDoom.AotBlockInsnCounts[0x51ac4] = 1

EsoDoom.AotBlocks[0x51ac8] = function(S)
        -- 0x00051ac8 JAL
        S.pc = 0x519c8
        return
end
EsoDoom.AotBlockInsnCounts[0x51ac8] = 1

EsoDoom.AotBlocks[0x51acc] = function(S)
        -- 0x00051acc LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x00051ad0 JAL
        S.R1 = 0x51ad4
        S.pc = 0x54764
        return
end
EsoDoom.AotBlockInsnCounts[0x51acc] = 2

EsoDoom.AotBlocks[0x51ad4] = function(S)
        -- 0x00051ad4 LH
        do local a = S.R8 + (12); local m = a % 4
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
        -- 0x00051ad8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x519e0 else S.pc = 0x51adc end
        return
end
EsoDoom.AotBlockInsnCounts[0x51ad4] = 2

EsoDoom.AotBlocks[0x51adc] = function(S)
        -- 0x00051adc LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x00051ae0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00051ae4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x51a84 else S.pc = 0x51ae8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51adc] = 3

EsoDoom.AotBlocks[0x51ae8] = function(S)
        -- 0x00051ae8 LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x00051aec JAL
        S.R1 = 0x51af0
        S.pc = 0x54768
        return
end
EsoDoom.AotBlockInsnCounts[0x51ae8] = 2

EsoDoom.AotBlocks[0x51af0] = function(S)
        -- 0x00051af0 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051af4 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00051af8 JAL
        S.pc = 0x51a8c
        return
end
EsoDoom.AotBlockInsnCounts[0x51af0] = 3

EsoDoom.AotBlocks[0x51afc] = function(S)
        -- 0x00051afc LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x00051b00 JAL
        S.R1 = 0x51b04
        S.pc = 0x54768
        return
end
EsoDoom.AotBlockInsnCounts[0x51afc] = 2

EsoDoom.AotBlocks[0x51b04] = function(S)
        -- 0x00051b04 JAL
        S.pc = 0x51a58
        return
end
EsoDoom.AotBlockInsnCounts[0x51b04] = 1

EsoDoom.AotBlocks[0x51b08] = function(S)
        -- 0x00051b08 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00051b0c LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00051b10 JAL
        S.pc = 0x5199c
        return
end
EsoDoom.AotBlockInsnCounts[0x51b08] = 3

EsoDoom.AotBlocks[0x51b14] = function(S)
        -- 0x00051b14 LH
        do local a = S.R11 + (12); local m = a % 4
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
        -- 0x00051b18 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00051b1c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00051b20 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00051b24 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00051b28 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0x8)
        -- 0x00051b2c ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00051b30 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00051b34 BNE
        if S.R15 ~= S.R0 then S.pc = 0x51c58 else S.pc = 0x51b38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51b14] = 9

EsoDoom.AotBlocks[0x51b38] = function(S)
        -- 0x00051b38 LUI
        S.R15 = 0x1000
        -- 0x00051b3c ADDI
        S.R15 = BitAnd((S.R15 + (-2048)), 0xFFFFFFFF)
        -- 0x00051b40 LW
        S.R13 = S.mem[(S.R11 + (4))] or 0
        -- 0x00051b44 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00051b48 SH
        do local a = S.R11 + (12)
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
        -- 0x00051b4c BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x51ce4 else S.pc = 0x51b50 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x51b38] = 6

EsoDoom.AotBlocks[0x51b50] = function(S)
        -- 0x00051b50 LW
        S.R16 = S.mem[(S.R8 + (40))] or 0
        -- 0x00051b54 BEQ
        if S.R16 == S.R0 then S.pc = 0x51c40 else S.pc = 0x51b58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51b50] = 2

EsoDoom.AotBlocks[0x51b58] = function(S)
        -- 0x00051b58 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00051b5c SLLI
        S.R13 = BitAnd((S.R14 * 524288), 0xFFFFFFFF)
        -- 0x00051b60 LW
        S.R9 = S.mem[(S.R19 + (0))] or 0
        -- 0x00051b64 SW
        S.mem[(S.R19 + (0))] = S.R0
        -- 0x00051b68 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x51cfc else S.pc = 0x51b6c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x51b58] = 5

EsoDoom.AotBlocks[0x51b6c] = function(S)
        -- 0x00051b6c LW
        S.R11 = S.mem[(S.R8 + (28))] or 0
        -- 0x00051b70 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00051b74 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00051b78 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00051b7c JALR
        do local t = S.R16 + (0); S.R1 = 0x51b80; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51b6c] = 5

EsoDoom.AotBlocks[0x51b94] = function(S)
        -- 0x00051b94 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x00051b98 BEQ
        if S.R15 == S.R0 then S.pc = 0x51bb4 else S.pc = 0x51b9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x51b94] = 2

EsoDoom.AotBlocks[0x51b9c] = function(S)
        -- 0x00051b9c LW
        S.R14 = S.mem[(S.R8 + (4))] or 0
        -- 0x00051ba0 LW
        S.R15 = S.mem[(S.R8 + (48))] or 0
        -- 0x00051ba4 SUB
        S.R12 = BitAnd((S.R12 - S.R14), 0xFFFFFFFF)
        -- 0x00051ba8 BEQ
        if S.R15 == S.R0 then S.pc = 0x51bb4 else S.pc = 0x51bac end
        return
end
EsoDoom.AotBlockInsnCounts[0x51b9c] = 4

EsoDoom.AotBlocks[0x51bac] = function(S)
        -- 0x00051bac LW
        S.R15 = S.mem[(S.R8 + (60))] or 0
        -- 0x00051bb0 SUB
        S.R12 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x00051bb4 LW
        S.R11 = S.mem[(S.R8 + (28))] or 0
        -- 0x00051bb8 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00051bbc ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00051bc0 JALR
        do local t = S.R16 + (0); S.R1 = 0x51bc4; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51bac] = 6

EsoDoom.AotBlocks[0x51bb4] = function(S)
        -- 0x00051bb4 LW
        S.R11 = S.mem[(S.R8 + (28))] or 0
        -- 0x00051bb8 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00051bbc ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00051bc0 JALR
        do local t = S.R16 + (0); S.R1 = 0x51bc4; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51bb4] = 4

EsoDoom.AotBlocks[0x51c40] = function(S)
        -- 0x00051c40 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00051c44 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00051c48 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00051c4c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00051c50 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00051c54 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51c40] = 6

EsoDoom.AotBlocks[0x51c58] = function(S)
        -- 0x00051c58 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00051c5c LW
        S.R18 = S.mem[(S.R11 + (16))] or 0
        -- 0x00051c60 BEQ
        if S.R18 == S.R0 then S.pc = 0x51cf4 else S.pc = 0x51c64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51c58] = 3

EsoDoom.AotBlocks[0x51c64] = function(S)
        -- 0x00051c64 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00051c68 LW
        S.R9 = S.mem[(S.R11 + (0))] or 0
        -- 0x00051c6c ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x00051c70 SW
        S.mem[(S.R11 + (0))] = S.R18
        -- 0x00051c74 SUB
        S.R9 = BitAnd((S.R9 - S.R18), 0xFFFFFFFF)
        -- 0x00051c78 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00051c7c BNE
        if S.R14 ~= S.R0 then S.pc = 0x51c84 else S.pc = 0x51c80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51c64] = 7

EsoDoom.AotBlocks[0x51c80] = function(S)
        -- 0x00051c80 LW
        S.R15 = S.mem[(S.R11 + (20))] or 0
        -- 0x00051c84 SW
        S.mem[(S.R8 + (8))] = S.R15
        -- 0x00051c88 BLT
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x51c98 else S.pc = 0x51c8c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x51c80] = 3

EsoDoom.AotBlocks[0x51c84] = function(S)
        -- 0x00051c84 SW
        S.mem[(S.R8 + (8))] = S.R15
        -- 0x00051c88 BLT
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x51c98 else S.pc = 0x51c8c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x51c84] = 2

EsoDoom.AotBlocks[0x51c8c] = function(S)
        -- 0x00051c8c JAL
        S.pc = 0x51cf0
        return
end
EsoDoom.AotBlockInsnCounts[0x51c8c] = 1

EsoDoom.AotBlocks[0x51c98] = function(S)
        -- 0x00051c98 LW
        S.R15 = S.mem[(S.R8 + (36))] or 0
        -- 0x00051c9c LW
        S.R11 = S.mem[(S.R8 + (28))] or 0
        -- 0x00051ca0 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00051ca4 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00051ca8 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00051cac JALR
        do local t = S.R15 + (0); S.R1 = 0x51cb0; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51c98] = 6

EsoDoom.AotBlocks[0x51ce4] = function(S)
        -- 0x00051ce4 LW
        S.R13 = S.mem[(S.R11 + (60))] or 0
        -- 0x00051ce8 BLT
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x51b50 else S.pc = 0x51cec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x51ce4] = 2

EsoDoom.AotBlocks[0x51cec] = function(S)
        -- 0x00051cec JAL
        S.pc = 0x51c40
        return
end
EsoDoom.AotBlockInsnCounts[0x51cec] = 1

EsoDoom.AotBlocks[0x51cf0] = function(S)
        -- 0x00051cf0 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00051cf4 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00051cf8 JAL
        S.pc = 0x51c40
        return
end
EsoDoom.AotBlockInsnCounts[0x51cf0] = 3

EsoDoom.AotBlocks[0x51cf4] = function(S)
        -- 0x00051cf4 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00051cf8 JAL
        S.pc = 0x51c40
        return
end
EsoDoom.AotBlockInsnCounts[0x51cf4] = 2

EsoDoom.AotBlocks[0x51cfc] = function(S)
        -- 0x00051cfc LW
        S.R12 = S.mem[(S.R8 + (80))] or 0
        -- 0x00051d00 JAL
        S.pc = 0x51b94
        return
end
EsoDoom.AotBlockInsnCounts[0x51cfc] = 2

EsoDoom.AotBlocks[0x51d70] = function(S)
        -- 0x00051d70 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00051d74 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00051d78 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00051d7c BEQ
        if S.R10 == S.R0 then S.pc = 0x51d88 else S.pc = 0x51d80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51d70] = 4

EsoDoom.AotBlocks[0x51d80] = function(S)
        -- 0x00051d80 LW
        S.R15 = S.mem[(S.R10 + (52))] or 0
        -- 0x00051d84 BEQ
        if S.R15 == S.R0 then S.pc = 0x51e20 else S.pc = 0x51d88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51d80] = 2

EsoDoom.AotBlocks[0x51d88] = function(S)
        -- 0x00051d88 LH
        do local a = S.R11 + (12); local m = a % 4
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
        -- 0x00051d8c ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00051d90 BEQ
        if S.R13 == S.R0 then S.pc = 0x51dd4 else S.pc = 0x51d94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51d88] = 3

EsoDoom.AotBlocks[0x51d94] = function(S)
        -- 0x00051d94 LW
        S.R15 = S.mem[(S.R11 + (100))] or 0
        -- 0x00051d98 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00051d9c BNE
        if S.R15 ~= S.R0 then S.pc = 0x51da8 else S.pc = 0x51da0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51d94] = 3

EsoDoom.AotBlocks[0x51da0] = function(S)
        -- 0x00051da0 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x200)
        -- 0x00051da4 BEQ
        if S.R13 == S.R0 then S.pc = 0x51de4 else S.pc = 0x51da8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51da0] = 2

EsoDoom.AotBlocks[0x51da8] = function(S)
        -- 0x00051da8 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00051dac SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x00051db0 JAL
        S.R1 = 0x51db4
        S.pc = 0x51b14
        return
end
EsoDoom.AotBlockInsnCounts[0x51da8] = 3

EsoDoom.AotBlocks[0x51db4] = function(S)
        -- 0x00051db4 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051db8 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00051dbc LW
        S.R14 = S.mem[(S.R11 + (100))] or 0
        -- 0x00051dc0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x00051dc4 BNE
        if S.R14 ~= S.R0 then S.pc = 0x51dd4 else S.pc = 0x51dc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51db4] = 5

EsoDoom.AotBlocks[0x51dc8] = function(S)
        -- 0x00051dc8 LHU
        do local a = S.R11 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R14 = h end
        -- 0x00051dcc ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x200)
        -- 0x00051dd0 BEQ
        if S.R14 == S.R0 then S.pc = 0x51e00 else S.pc = 0x51dd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51dc8] = 3

EsoDoom.AotBlocks[0x51dd4] = function(S)
        -- 0x00051dd4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00051dd8 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00051ddc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00051de0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51dd4] = 4

EsoDoom.AotBlocks[0x51de4] = function(S)
        -- 0x00051de4 LW
        S.R10 = S.mem[(S.R11 + (88))] or 0
        -- 0x00051de8 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00051dec SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x00051df0 JAL
        S.R1 = 0x51df4
        S.pc = 0x54764
        return
end
EsoDoom.AotBlockInsnCounts[0x51de4] = 4

EsoDoom.AotBlocks[0x51df4] = function(S)
        -- 0x00051df4 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x00051df8 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051dfc JAL
        S.pc = 0x51da8
        return
end
EsoDoom.AotBlockInsnCounts[0x51df4] = 3

EsoDoom.AotBlocks[0x51e00] = function(S)
        -- 0x00051e00 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00051e04 LW
        S.R10 = S.mem[(S.R11 + (88))] or 0
        -- 0x00051e08 JAL
        S.R1 = 0x51e0c
        S.pc = 0x54768
        return
end
EsoDoom.AotBlockInsnCounts[0x51e00] = 3

EsoDoom.AotBlocks[0x51e0c] = function(S)
        -- 0x00051e0c LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051e10 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00051e14 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00051e18 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00051e1c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51e0c] = 5

EsoDoom.AotBlocks[0x51e20] = function(S)
        -- 0x00051e20 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x00051e24 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00051e28 JAL
        S.R1 = 0x51e2c
        S.pc = 0x52280
        return
end
EsoDoom.AotBlockInsnCounts[0x51e20] = 3

EsoDoom.AotBlocks[0x51e2c] = function(S)
        -- 0x00051e2c LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00051e30 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051e34 JAL
        S.pc = 0x51d88
        return
end
EsoDoom.AotBlockInsnCounts[0x51e2c] = 3

EsoDoom.AotBlocks[0x51e38] = function(S)
        -- 0x00051e38 BEQ
        if S.R10 == S.R0 then S.pc = 0x51f00 else S.pc = 0x51e3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x51e38] = 1

EsoDoom.AotBlocks[0x51e3c] = function(S)
        -- 0x00051e3c LW
        S.R14 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00051e40 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00051e44 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00051e48 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00051e4c BEQ
        if S.R14 == S.R0 then S.pc = 0x51e58 else S.pc = 0x51e50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51e3c] = 5

EsoDoom.AotBlocks[0x51e50] = function(S)
        -- 0x00051e50 LW
        S.R15 = S.mem[(S.R14 + (52))] or 0
        -- 0x00051e54 BEQ
        if S.R15 == S.R0 then S.pc = 0x51eb4 else S.pc = 0x51e58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51e50] = 2

EsoDoom.AotBlocks[0x51e58] = function(S)
        -- 0x00051e58 LH
        do local a = S.R11 + (12); local m = a % 4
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
        -- 0x00051e5c ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00051e60 BEQ
        if S.R13 == S.R0 then S.pc = 0x51ea4 else S.pc = 0x51e64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51e58] = 3

EsoDoom.AotBlocks[0x51e64] = function(S)
        -- 0x00051e64 LW
        S.R15 = S.mem[(S.R11 + (100))] or 0
        -- 0x00051e68 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00051e6c BNE
        if S.R15 ~= S.R0 then S.pc = 0x51e78 else S.pc = 0x51e70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51e64] = 3

EsoDoom.AotBlocks[0x51e70] = function(S)
        -- 0x00051e70 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x200)
        -- 0x00051e74 BEQ
        if S.R13 == S.R0 then S.pc = 0x51ed0 else S.pc = 0x51e78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51e70] = 2

EsoDoom.AotBlocks[0x51e78] = function(S)
        -- 0x00051e78 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00051e7c SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x00051e80 JAL
        S.R1 = 0x51e84
        S.pc = 0x51b14
        return
end
EsoDoom.AotBlockInsnCounts[0x51e78] = 3

EsoDoom.AotBlocks[0x51e84] = function(S)
        -- 0x00051e84 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051e88 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00051e8c LW
        S.R14 = S.mem[(S.R11 + (100))] or 0
        -- 0x00051e90 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x00051e94 BNE
        if S.R14 ~= S.R0 then S.pc = 0x51ea4 else S.pc = 0x51e98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51e84] = 5

EsoDoom.AotBlocks[0x51e98] = function(S)
        -- 0x00051e98 LHU
        do local a = S.R11 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R14 = h end
        -- 0x00051e9c ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x200)
        -- 0x00051ea0 BEQ
        if S.R14 == S.R0 then S.pc = 0x51eec else S.pc = 0x51ea4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51e98] = 3

EsoDoom.AotBlocks[0x51ea4] = function(S)
        -- 0x00051ea4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00051ea8 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00051eac ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00051eb0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51ea4] = 4

EsoDoom.AotBlocks[0x51eb4] = function(S)
        -- 0x00051eb4 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00051eb8 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00051ebc SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00051ec0 JAL
        S.R1 = 0x51ec4
        S.pc = 0x52280
        return
end
EsoDoom.AotBlockInsnCounts[0x51eb4] = 4

EsoDoom.AotBlocks[0x51ec4] = function(S)
        -- 0x00051ec4 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00051ec8 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051ecc JAL
        S.pc = 0x51e58
        return
end
EsoDoom.AotBlockInsnCounts[0x51ec4] = 3

EsoDoom.AotBlocks[0x51ed0] = function(S)
        -- 0x00051ed0 LW
        S.R10 = S.mem[(S.R11 + (88))] or 0
        -- 0x00051ed4 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00051ed8 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x00051edc JAL
        S.R1 = 0x51ee0
        S.pc = 0x54764
        return
end
EsoDoom.AotBlockInsnCounts[0x51ed0] = 4

EsoDoom.AotBlocks[0x51ee0] = function(S)
        -- 0x00051ee0 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x00051ee4 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051ee8 JAL
        S.pc = 0x51e78
        return
end
EsoDoom.AotBlockInsnCounts[0x51ee0] = 3

EsoDoom.AotBlocks[0x51eec] = function(S)
        -- 0x00051eec SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00051ef0 LW
        S.R10 = S.mem[(S.R11 + (88))] or 0
        -- 0x00051ef4 JAL
        S.R1 = 0x51ef8
        S.pc = 0x54768
        return
end
EsoDoom.AotBlockInsnCounts[0x51eec] = 3

EsoDoom.AotBlocks[0x51ef8] = function(S)
        -- 0x00051ef8 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051efc JAL
        S.pc = 0x51ea4
        return
end
EsoDoom.AotBlockInsnCounts[0x51ef8] = 2

EsoDoom.AotBlocks[0x51f00] = function(S)
        -- 0x00051f00 AUIPC
        S.R12 = 0x490f00
        -- 0x00051f04 ADDI
        S.R12 = BitAnd((S.R12 + (724)), 0xFFFFFFFF)
        -- 0x00051f08 AUIPC
        S.R11 = 0x51f08
        -- 0x00051f0c ADDI
        S.R11 = BitAnd((S.R11 + (-408)), 0xFFFFFFFF)
        -- 0x00051f10 AUIPC
        S.R10 = 0x490f10
        -- 0x00051f14 ADDI
        S.R10 = BitAnd((S.R10 + (1088)), 0xFFFFFFFF)
        -- 0x00051f18 JAL
        S.pc = 0x52d18
        return
end
EsoDoom.AotBlockInsnCounts[0x51f00] = 7

EsoDoom.AotBlocks[0x51f1c] = function(S)
        -- 0x00051f1c AUIPC
        S.R12 = 0x490f1c
        -- 0x00051f20 ADDI
        S.R12 = BitAnd((S.R12 + (696)), 0xFFFFFFFF)
        -- 0x00051f24 AUIPC
        S.R11 = 0x51f24
        -- 0x00051f28 ADDI
        S.R11 = BitAnd((S.R11 + (-1416)), 0xFFFFFFFF)
        -- 0x00051f2c AUIPC
        S.R10 = 0x490f2c
        -- 0x00051f30 ADDI
        S.R10 = BitAnd((S.R10 + (1060)), 0xFFFFFFFF)
        -- 0x00051f34 JAL
        S.pc = 0x52d18
        return
end
EsoDoom.AotBlockInsnCounts[0x51f1c] = 7

EsoDoom.AotBlocks[0x51f38] = function(S)
        -- 0x00051f38 LW
        S.R11 = S.mem[(S.R10 + (4))] or 0
        -- 0x00051f3c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00051f40 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00051f44 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00051f48 AUIPC
        S.R15 = 0x4cbf48
        -- 0x00051f4c ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x00051f50 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00051f54 BEQ
        if S.R11 == S.R15 then S.pc = 0x51f5c else S.pc = 0x51f58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51f38] = 8

EsoDoom.AotBlocks[0x51f58] = function(S)
        -- 0x00051f58 JAL
        S.R1 = 0x51f5c
        S.pc = 0x5199c
        return
end
EsoDoom.AotBlockInsnCounts[0x51f58] = 1

EsoDoom.AotBlocks[0x51f5c] = function(S)
        -- 0x00051f5c LW
        S.R11 = S.mem[(S.R8 + (8))] or 0
        -- 0x00051f60 AUIPC
        S.R15 = 0x4cbf60
        -- 0x00051f64 ADDI
        S.R15 = BitAnd((S.R15 + (-92)), 0xFFFFFFFF)
        -- 0x00051f68 BEQ
        if S.R11 == S.R15 then S.pc = 0x51f74 else S.pc = 0x51f6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x51f5c] = 4

EsoDoom.AotBlocks[0x51f6c] = function(S)
        -- 0x00051f6c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00051f70 JAL
        S.R1 = 0x51f74
        S.pc = 0x5199c
        return
end
EsoDoom.AotBlockInsnCounts[0x51f6c] = 2

EsoDoom.AotBlocks[0x51f74] = function(S)
        -- 0x00051f74 LW
        S.R11 = S.mem[(S.R8 + (12))] or 0
        -- 0x00051f78 AUIPC
        S.R15 = 0x4cbf78
        -- 0x00051f7c ADDI
        S.R15 = BitAnd((S.R15 + (-12)), 0xFFFFFFFF)
        -- 0x00051f80 BEQ
        if S.R11 == S.R15 then S.pc = 0x51f98 else S.pc = 0x51f84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51f74] = 4

EsoDoom.AotBlocks[0x51f84] = function(S)
        -- 0x00051f84 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00051f88 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051f8c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00051f90 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00051f94 JAL
        S.pc = 0x5199c
        return
end
EsoDoom.AotBlockInsnCounts[0x51f84] = 5

EsoDoom.AotBlocks[0x51f98] = function(S)
        -- 0x00051f98 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00051f9c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051fa0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00051fa4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51f98] = 4

EsoDoom.AotBlocks[0x51fa8] = function(S)
        -- 0x00051fa8 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00051fac AUIPC
        S.R15 = 0x51fac
        -- 0x00051fb0 ADDI
        S.R15 = BitAnd((S.R15 + (-144)), 0xFFFFFFFF)
        -- 0x00051fb4 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00051fb8 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00051fbc SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00051fc0 AUIPC
        S.R8 = 0x4cbfc0
        -- 0x00051fc4 ADDI
        S.R8 = BitAnd((S.R8 + (-292)), 0xFFFFFFFF)
        -- 0x00051fc8 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00051fcc SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00051fd0 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x00051fd4 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00051fd8 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00051fdc SW
        S.mem[(S.R3 + (788))] = S.R15
        -- 0x00051fe0 AUIPC
        S.R10 = 0x4cbfe0
        -- 0x00051fe4 ADDI
        S.R10 = BitAnd((S.R10 + (-232)), 0xFFFFFFFF)
        -- 0x00051fe8 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00051fec SW
        S.mem[(S.R8 + (12))] = S.R15
        -- 0x00051ff0 SW
        S.mem[(S.R8 + (0))] = S.R0
        -- 0x00051ff4 SW
        S.mem[(S.R8 + (4))] = S.R0
        -- 0x00051ff8 SW
        S.mem[(S.R8 + (8))] = S.R0
        -- 0x00051ffc SW
        S.mem[(S.R8 + (100))] = S.R0
        -- 0x00052000 SW
        S.mem[(S.R8 + (16))] = S.R0
        -- 0x00052004 SW
        S.mem[(S.R8 + (20))] = S.R0
        -- 0x00052008 SW
        S.mem[(S.R8 + (24))] = S.R0
        -- 0x0005200c JAL
        S.R1 = 0x52010
        S.pc = 0x548a8
        return
end
EsoDoom.AotBlockInsnCounts[0x51fa8] = 26

EsoDoom.AotBlocks[0x52010] = function(S)
        -- 0x00052010 AUIPC
        S.R20 = 0x53010
        -- 0x00052014 ADDI
        S.R20 = BitAnd((S.R20 + (1260)), 0xFFFFFFFF)
        -- 0x00052018 AUIPC
        S.R19 = 0x53018
        -- 0x0005201c ADDI
        S.R19 = BitAnd((S.R19 + (1352)), 0xFFFFFFFF)
        -- 0x00052020 AUIPC
        S.R18 = 0x53020
        -- 0x00052024 ADDI
        S.R18 = BitAnd((S.R18 + (1480)), 0xFFFFFFFF)
        -- 0x00052028 AUIPC
        S.R9 = 0x53028
        -- 0x0005202c ADDI
        S.R9 = BitAnd((S.R9 + (1572)), 0xFFFFFFFF)
        -- 0x00052030 AUIPC
        S.R10 = 0x4cc030
        -- 0x00052034 ADDI
        S.R10 = BitAnd((S.R10 + (-316)), 0xFFFFFFFF)
        -- 0x00052038 SW
        S.mem[(S.R8 + (32))] = S.R20
        -- 0x0005203c SW
        S.mem[(S.R8 + (36))] = S.R19
        -- 0x00052040 SW
        S.mem[(S.R8 + (40))] = S.R18
        -- 0x00052044 SW
        S.mem[(S.R8 + (44))] = S.R9
        -- 0x00052048 SW
        S.mem[(S.R8 + (28))] = S.R8
        -- 0x0005204c JAL
        S.R1 = 0x52050
        S.pc = 0x5475c
        return
end
EsoDoom.AotBlockInsnCounts[0x52010] = 16

EsoDoom.AotBlocks[0x52050] = function(S)
        -- 0x00052050 LUI
        S.R15 = 0x10000
        -- 0x00052054 ADDI
        S.R15 = BitAnd((S.R15 + (9)), 0xFFFFFFFF)
        -- 0x00052058 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0005205c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00052060 AUIPC
        S.R10 = 0x4cc060
        -- 0x00052064 ADDI
        S.R10 = BitAnd((S.R10 + (-256)), 0xFFFFFFFF)
        -- 0x00052068 SW
        S.mem[(S.R8 + (116))] = S.R15
        -- 0x0005206c SW
        S.mem[(S.R8 + (104))] = S.R0
        -- 0x00052070 SW
        S.mem[(S.R8 + (108))] = S.R0
        -- 0x00052074 SW
        S.mem[(S.R8 + (112))] = S.R0
        -- 0x00052078 SW
        S.mem[(S.R8 + (204))] = S.R0
        -- 0x0005207c SW
        S.mem[(S.R8 + (120))] = S.R0
        -- 0x00052080 SW
        S.mem[(S.R8 + (124))] = S.R0
        -- 0x00052084 SW
        S.mem[(S.R8 + (128))] = S.R0
        -- 0x00052088 JAL
        S.R1 = 0x5208c
        S.pc = 0x548a8
        return
end
EsoDoom.AotBlockInsnCounts[0x52050] = 15

EsoDoom.AotBlocks[0x5208c] = function(S)
        -- 0x0005208c AUIPC
        S.R15 = 0x4cc08c
        -- 0x00052090 ADDI
        S.R15 = BitAnd((S.R15 + (-392)), 0xFFFFFFFF)
        -- 0x00052094 AUIPC
        S.R10 = 0x4cc094
        -- 0x00052098 ADDI
        S.R10 = BitAnd((S.R10 + (-312)), 0xFFFFFFFF)
        -- 0x0005209c SW
        S.mem[(S.R8 + (132))] = S.R15
        -- 0x000520a0 SW
        S.mem[(S.R8 + (136))] = S.R20
        -- 0x000520a4 SW
        S.mem[(S.R8 + (140))] = S.R19
        -- 0x000520a8 SW
        S.mem[(S.R8 + (144))] = S.R18
        -- 0x000520ac SW
        S.mem[(S.R8 + (148))] = S.R9
        -- 0x000520b0 JAL
        S.R1 = 0x520b4
        S.pc = 0x5475c
        return
end
EsoDoom.AotBlockInsnCounts[0x5208c] = 10

EsoDoom.AotBlocks[0x520b4] = function(S)
        -- 0x000520b4 LUI
        S.R15 = 0x20000
        -- 0x000520b8 ADDI
        S.R15 = BitAnd((S.R15 + (18)), 0xFFFFFFFF)
        -- 0x000520bc ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000520c0 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000520c4 AUIPC
        S.R10 = 0x4cc0c4
        -- 0x000520c8 ADDI
        S.R10 = BitAnd((S.R10 + (-252)), 0xFFFFFFFF)
        -- 0x000520cc SW
        S.mem[(S.R8 + (220))] = S.R15
        -- 0x000520d0 SW
        S.mem[(S.R8 + (208))] = S.R0
        -- 0x000520d4 SW
        S.mem[(S.R8 + (212))] = S.R0
        -- 0x000520d8 SW
        S.mem[(S.R8 + (216))] = S.R0
        -- 0x000520dc SW
        S.mem[(S.R8 + (308))] = S.R0
        -- 0x000520e0 SW
        S.mem[(S.R8 + (224))] = S.R0
        -- 0x000520e4 SW
        S.mem[(S.R8 + (228))] = S.R0
        -- 0x000520e8 SW
        S.mem[(S.R8 + (232))] = S.R0
        -- 0x000520ec JAL
        S.R1 = 0x520f0
        S.pc = 0x548a8
        return
end
EsoDoom.AotBlockInsnCounts[0x520b4] = 15

EsoDoom.AotBlocks[0x520e0] = function(S)
        -- 0x000520e0 SW
        S.mem[(S.R8 + (224))] = S.R0
        -- 0x000520e4 SW
        S.mem[(S.R8 + (228))] = S.R0
        -- 0x000520e8 SW
        S.mem[(S.R8 + (232))] = S.R0
        -- 0x000520ec JAL
        S.R1 = 0x520f0
        S.pc = 0x548a8
        return
end
EsoDoom.AotBlockInsnCounts[0x520e0] = 4

EsoDoom.AotBlocks[0x520f0] = function(S)
        -- 0x000520f0 AUIPC
        S.R15 = 0x4cc0f0
        -- 0x000520f4 ADDI
        S.R15 = BitAnd((S.R15 + (-388)), 0xFFFFFFFF)
        -- 0x000520f8 SW
        S.mem[(S.R8 + (240))] = S.R20
        -- 0x000520fc SW
        S.mem[(S.R8 + (244))] = S.R19
        -- 0x00052100 SW
        S.mem[(S.R8 + (248))] = S.R18
        -- 0x00052104 SW
        S.mem[(S.R8 + (252))] = S.R9
        -- 0x00052108 SW
        S.mem[(S.R8 + (236))] = S.R15
        -- 0x0005210c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00052110 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00052114 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00052118 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0005211c LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00052120 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00052124 AUIPC
        S.R10 = 0x4cc124
        -- 0x00052128 ADDI
        S.R10 = BitAnd((S.R10 + (-352)), 0xFFFFFFFF)
        -- 0x0005212c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00052130 JAL
        S.pc = 0x5475c
        return
end
EsoDoom.AotBlockInsnCounts[0x520f0] = 17

EsoDoom.AotBlocks[0x52134] = function(S)
        -- 0x00052134 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00052138 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0005213c ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00052140 ADDI
        S.R10 = BitAnd((S.R3 + (804)), 0xFFFFFFFF)
        -- 0x00052144 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00052148 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0005214c JAL
        S.R1 = 0x52150
        S.pc = 0x54764
        return
end
EsoDoom.AotBlockInsnCounts[0x52134] = 7

EsoDoom.AotBlocks[0x52150] = function(S)
        -- 0x00052150 LW
        S.R15 = S.mem[(S.R3 + (788))] or 0
        -- 0x00052154 BEQ
        if S.R15 == S.R0 then S.pc = 0x52260 else S.pc = 0x52158 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52150] = 2

EsoDoom.AotBlocks[0x52158] = function(S)
        -- 0x00052158 AUIPC
        S.R16 = 0x491158
        -- 0x0005215c ADDI
        S.R16 = BitAnd((S.R16 + (124)), 0xFFFFFFFF)
        -- 0x00052160 ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00052164 LW
        S.R15 = S.mem[(S.R16 + (4))] or 0
        -- 0x00052168 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0005216c BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x521fc else S.pc = 0x52170 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52158] = 6

EsoDoom.AotBlocks[0x52164] = function(S)
        -- 0x00052164 LW
        S.R15 = S.mem[(S.R16 + (4))] or 0
        -- 0x00052168 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0005216c BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x521fc else S.pc = 0x52170 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52164] = 3

EsoDoom.AotBlocks[0x52170] = function(S)
        -- 0x00052170 LW
        S.R8 = S.mem[(S.R16 + (8))] or 0
        -- 0x00052174 JAL
        S.pc = 0x52180
        return
end
EsoDoom.AotBlockInsnCounts[0x52170] = 2

EsoDoom.AotBlocks[0x52178] = function(S)
        -- 0x00052178 ADDI
        S.R8 = BitAnd((S.R8 + (104)), 0xFFFFFFFF)
        -- 0x0005217c BEQ
        if S.R15 == S.R13 then S.pc = 0x521fc else S.pc = 0x52180 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52178] = 2

EsoDoom.AotBlocks[0x52180] = function(S)
        -- 0x00052180 LH
        do local a = S.R8 + (12); local m = a % 4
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
        -- 0x00052184 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00052188 BNE
        if S.R14 ~= S.R0 then S.pc = 0x52178 else S.pc = 0x5218c end
        return
end
EsoDoom.AotBlockInsnCounts[0x52180] = 3

EsoDoom.AotBlocks[0x5218c] = function(S)
        -- 0x0005218c LUI
        S.R15 = 0xffff0000
        -- 0x00052190 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00052194 SW
        S.mem[(S.R8 + (12))] = S.R15
        -- 0x00052198 ADDI
        S.R10 = BitAnd((S.R8 + (88)), 0xFFFFFFFF)
        -- 0x0005219c SW
        S.mem[(S.R8 + (100))] = S.R0
        -- 0x000521a0 JAL
        S.R1 = 0x521a4
        S.pc = 0x5475c
        return
end
EsoDoom.AotBlockInsnCounts[0x5218c] = 6

EsoDoom.AotBlocks[0x521a4] = function(S)
        -- 0x000521a4 ADDI
        S.R10 = BitAnd((S.R3 + (804)), 0xFFFFFFFF)
        -- 0x000521a8 JAL
        S.R1 = 0x521ac
        S.pc = 0x54768
        return
end
EsoDoom.AotBlockInsnCounts[0x521a4] = 2

EsoDoom.AotBlocks[0x521ac] = function(S)
        -- 0x000521ac ADDI
        S.R10 = BitAnd((S.R8 + (92)), 0xFFFFFFFF)
        -- 0x000521b0 SW
        S.mem[(S.R8 + (0))] = S.R0
        -- 0x000521b4 SW
        S.mem[(S.R8 + (8))] = S.R0
        -- 0x000521b8 SW
        S.mem[(S.R8 + (4))] = S.R0
        -- 0x000521bc SW
        S.mem[(S.R8 + (16))] = S.R0
        -- 0x000521c0 SW
        S.mem[(S.R8 + (20))] = S.R0
        -- 0x000521c4 SW
        S.mem[(S.R8 + (24))] = S.R0
        -- 0x000521c8 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000521cc ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000521d0 JAL
        S.R1 = 0x521d4
        S.pc = 0x548a8
        return
end
EsoDoom.AotBlockInsnCounts[0x521ac] = 10

EsoDoom.AotBlocks[0x521d4] = function(S)
        -- 0x000521d4 SW
        S.mem[(S.R8 + (48))] = S.R0
        -- 0x000521d8 SW
        S.mem[(S.R8 + (52))] = S.R0
        -- 0x000521dc SW
        S.mem[(S.R8 + (68))] = S.R0
        -- 0x000521e0 SW
        S.mem[(S.R8 + (72))] = S.R0
        -- 0x000521e4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000521e8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000521ec LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000521f0 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000521f4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000521f8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x521d4] = 10

EsoDoom.AotBlocks[0x521e4] = function(S)
        -- 0x000521e4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000521e8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000521ec LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000521f0 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000521f4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000521f8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x521e4] = 6

EsoDoom.AotBlocks[0x521fc] = function(S)
        -- 0x000521fc LW
        S.R8 = S.mem[(S.R16 + (0))] or 0
        -- 0x00052200 BEQ
        if S.R8 == S.R0 then S.pc = 0x5220c else S.pc = 0x52204 end
        return
end
EsoDoom.AotBlockInsnCounts[0x521fc] = 2

EsoDoom.AotBlocks[0x52204] = function(S)
        -- 0x00052204 ADDI
        S.R16 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00052208 JAL
        S.pc = 0x52164
        return
end
EsoDoom.AotBlockInsnCounts[0x52204] = 2

EsoDoom.AotBlocks[0x5220c] = function(S)
        -- 0x0005220c ADDI
        S.R11 = BitAnd((S.R0 + (428)), 0xFFFFFFFF)
        -- 0x00052210 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00052214 SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x00052218 JAL
        S.R1 = 0x5221c
        S.pc = 0x4bce0
        return
end
EsoDoom.AotBlockInsnCounts[0x5220c] = 4

EsoDoom.AotBlocks[0x5221c] = function(S)
        -- 0x0005221c LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x00052220 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00052224 BEQ
        if S.R10 == S.R0 then S.pc = 0x52268 else S.pc = 0x52228 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5221c] = 3

EsoDoom.AotBlocks[0x52228] = function(S)
        -- 0x00052228 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0005222c SW
        S.mem[(S.R10 + (4))] = S.R15
        -- 0x00052230 ADDI
        S.R10 = BitAnd((S.R10 + (12)), 0xFFFFFFFF)
        -- 0x00052234 SW
        S.mem[(S.R8 + (0))] = S.R0
        -- 0x00052238 SW
        S.mem[(S.R8 + (8))] = S.R10
        -- 0x0005223c ADDI
        S.R12 = BitAnd((S.R0 + (416)), 0xFFFFFFFF)
        -- 0x00052240 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00052244 SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x00052248 JAL
        S.R1 = 0x5224c
        S.pc = 0x548a8
        return
end
EsoDoom.AotBlockInsnCounts[0x52228] = 9

EsoDoom.AotBlocks[0x5224c] = function(S)
        -- 0x0005224c LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x00052250 ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00052254 SW
        S.mem[(S.R16 + (0))] = S.R8
        -- 0x00052258 ADDI
        S.R16 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005225c JAL
        S.pc = 0x52164
        return
end
EsoDoom.AotBlockInsnCounts[0x5224c] = 5

EsoDoom.AotBlocks[0x52260] = function(S)
        -- 0x00052260 JAL
        S.R1 = 0x52264
        S.pc = 0x51fa8
        return
end
EsoDoom.AotBlockInsnCounts[0x52260] = 1

EsoDoom.AotBlocks[0x52264] = function(S)
        -- 0x00052264 JAL
        S.pc = 0x52158
        return
end
EsoDoom.AotBlockInsnCounts[0x52264] = 1

EsoDoom.AotBlocks[0x52268] = function(S)
        -- 0x00052268 SW
        S.mem[(S.R16 + (0))] = S.R0
        -- 0x0005226c ADDI
        S.R10 = BitAnd((S.R3 + (804)), 0xFFFFFFFF)
        -- 0x00052270 JAL
        S.R1 = 0x52274
        S.pc = 0x54768
        return
end
EsoDoom.AotBlockInsnCounts[0x52268] = 3

EsoDoom.AotBlocks[0x52274] = function(S)
        -- 0x00052274 ADDI
        S.R15 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x00052278 SW
        S.mem[(S.R9 + (0))] = S.R15
        -- 0x0005227c JAL
        S.pc = 0x521e4
        return
end
EsoDoom.AotBlockInsnCounts[0x52274] = 3

EsoDoom.AotBlocks[0x52280] = function(S)
        -- 0x00052280 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00052284 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00052288 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005228c ADDI
        S.R10 = BitAnd((S.R3 + (804)), 0xFFFFFFFF)
        -- 0x00052290 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00052294 JAL
        S.R1 = 0x52298
        S.pc = 0x54764
        return
end
EsoDoom.AotBlockInsnCounts[0x52280] = 6

EsoDoom.AotBlocks[0x52298] = function(S)
        -- 0x00052298 LW
        S.R15 = S.mem[(S.R8 + (52))] or 0
        -- 0x0005229c BNE
        if S.R15 ~= S.R0 then S.pc = 0x522b4 else S.pc = 0x522a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52298] = 2

EsoDoom.AotBlocks[0x522a0] = function(S)
        -- 0x000522a0 LW
        S.R15 = S.mem[(S.R3 + (788))] or 0
        -- 0x000522a4 AUIPC
        S.R14 = 0x522a4
        -- 0x000522a8 ADDI
        S.R14 = BitAnd((S.R14 + (-876)), 0xFFFFFFFF)
        -- 0x000522ac SW
        S.mem[(S.R8 + (52))] = S.R14
        -- 0x000522b0 BEQ
        if S.R15 == S.R0 then S.pc = 0x522c8 else S.pc = 0x522b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x522a0] = 5

EsoDoom.AotBlocks[0x522b4] = function(S)
        -- 0x000522b4 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000522b8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000522bc ADDI
        S.R10 = BitAnd((S.R3 + (804)), 0xFFFFFFFF)
        -- 0x000522c0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000522c4 JAL
        S.pc = 0x54768
        return
end
EsoDoom.AotBlockInsnCounts[0x522b4] = 5

EsoDoom.AotBlocks[0x522c8] = function(S)
        -- 0x000522c8 JAL
        S.R1 = 0x522cc
        S.pc = 0x51fa8
        return
end
EsoDoom.AotBlockInsnCounts[0x522c8] = 1

EsoDoom.AotBlocks[0x522cc] = function(S)
        -- 0x000522cc LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000522d0 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000522d4 ADDI
        S.R10 = BitAnd((S.R3 + (804)), 0xFFFFFFFF)
        -- 0x000522d8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000522dc JAL
        S.pc = 0x54768
        return
end
EsoDoom.AotBlockInsnCounts[0x522cc] = 5

EsoDoom.AotBlocks[0x522e0] = function(S)
        -- 0x000522e0 ADDI
        S.R10 = BitAnd((S.R3 + (804)), 0xFFFFFFFF)
        -- 0x000522e4 JAL
        S.pc = 0x54764
        return
end
EsoDoom.AotBlockInsnCounts[0x522e0] = 2

EsoDoom.AotBlocks[0x522e8] = function(S)
        -- 0x000522e8 ADDI
        S.R10 = BitAnd((S.R3 + (804)), 0xFFFFFFFF)
        -- 0x000522ec JAL
        S.pc = 0x54768
        return
end
EsoDoom.AotBlockInsnCounts[0x522e8] = 2

EsoDoom.AotBlocks[0x522f0] = function(S)
        -- 0x000522f0 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x000522f4 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x000522f8 ADDI
        S.R19 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000522fc ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00052300 ADDI
        S.R12 = BitAnd((S.R2 + (28)), 0xFFFFFFFF)
        -- 0x00052304 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x00052308 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x0005230c SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x00052310 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00052314 JAL
        S.R1 = 0x52318
        S.pc = 0x5db70
        return
end
EsoDoom.AotBlockInsnCounts[0x522f0] = 10

EsoDoom.AotBlocks[0x52318] = function(S)
        -- 0x00052318 BEQ
        if S.R10 == S.R0 then S.pc = 0x52400 else S.pc = 0x5231c end
        return
end
EsoDoom.AotBlockInsnCounts[0x52318] = 1

EsoDoom.AotBlocks[0x5231c] = function(S)
        -- 0x0005231c SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x00052320 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00052324 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00052328 JAL
        S.R1 = 0x5232c
        S.pc = 0x52134
        return
end
EsoDoom.AotBlockInsnCounts[0x5231c] = 4

EsoDoom.AotBlocks[0x5232c] = function(S)
        -- 0x0005232c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00052330 BEQ
        if S.R10 == S.R0 then S.pc = 0x523fc else S.pc = 0x52334 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5232c] = 2

EsoDoom.AotBlocks[0x52334] = function(S)
        -- 0x00052334 LW
        S.R12 = S.mem[(S.R2 + (28))] or 0
        -- 0x00052338 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0005233c ADDI
        S.R13 = BitAnd((S.R0 + (438)), 0xFFFFFFFF)
        -- 0x00052340 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00052344 JAL
        S.R1 = 0x52348
        S.pc = 0x54464
        return
end
EsoDoom.AotBlockInsnCounts[0x52334] = 5

EsoDoom.AotBlocks[0x52348] = function(S)
        -- 0x00052348 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005234c BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x52458 else S.pc = 0x52350 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52348] = 2

EsoDoom.AotBlocks[0x52350] = function(S)
        -- 0x00052350 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x00052354 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00052358 BNE
        if S.R15 ~= S.R0 then S.pc = 0x52368 else S.pc = 0x5235c end
        return
end
EsoDoom.AotBlockInsnCounts[0x52350] = 3

EsoDoom.AotBlocks[0x5235c] = function(S)
        -- 0x0005235c LHU
        do local a = S.R8 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x00052360 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x00052364 BEQ
        if S.R15 == S.R0 then S.pc = 0x52444 else S.pc = 0x52368 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5235c] = 3

EsoDoom.AotBlocks[0x52368] = function(S)
        -- 0x00052368 SLLI
        S.R9 = BitAnd((S.R9 * 65536), 0xFFFFFFFF)
        -- 0x0005236c SRAI
        S.R9 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x00052370 AUIPC
        S.R11 = 0x53370
        -- 0x00052374 ADDI
        S.R11 = BitAnd((S.R11 + (396)), 0xFFFFFFFF)
        -- 0x00052378 AUIPC
        S.R12 = 0x53378
        -- 0x0005237c ADDI
        S.R12 = BitAnd((S.R12 + (488)), 0xFFFFFFFF)
        -- 0x00052380 AUIPC
        S.R13 = 0x53380
        -- 0x00052384 ADDI
        S.R13 = BitAnd((S.R13 + (616)), 0xFFFFFFFF)
        -- 0x00052388 AUIPC
        S.R15 = 0x53388
        -- 0x0005238c ADDI
        S.R15 = BitAnd((S.R15 + (708)), 0xFFFFFFFF)
        -- 0x00052390 SH
        do local a = S.R8 + (12)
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
        -- 0x00052394 SH
        do local a = S.R8 + (14)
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
        -- 0x00052398 ANDI
        S.R9 = EsoDoom.BitAnd(S.R9, 0x100)
        -- 0x0005239c SW
        S.mem[(S.R8 + (28))] = S.R8
        -- 0x000523a0 SW
        S.mem[(S.R8 + (32))] = S.R11
        -- 0x000523a4 SW
        S.mem[(S.R8 + (36))] = S.R12
        -- 0x000523a8 SW
        S.mem[(S.R8 + (40))] = S.R13
        -- 0x000523ac SW
        S.mem[(S.R8 + (44))] = S.R15
        -- 0x000523b0 BNE
        if S.R9 ~= S.R0 then S.pc = 0x52420 else S.pc = 0x523b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52368] = 19

EsoDoom.AotBlocks[0x523b4] = function(S)
        -- 0x000523b4 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x000523b8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x000523bc BEQ
        if S.R15 == S.R0 then S.pc = 0x523e0 else S.pc = 0x523c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x523b4] = 3

EsoDoom.AotBlocks[0x523c0] = function(S)
        -- 0x000523c0 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x000523c4 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x000523c8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000523cc LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x000523d0 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x000523d4 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x000523d8 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x000523dc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x523c0] = 8

EsoDoom.AotBlocks[0x523c4] = function(S)
        -- 0x000523c4 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x000523c8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000523cc LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x000523d0 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x000523d4 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x000523d8 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x000523dc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x523c4] = 7

EsoDoom.AotBlocks[0x523e0] = function(S)
        -- 0x000523e0 LHU
        do local a = S.R8 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x000523e4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x000523e8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x523c0 else S.pc = 0x523ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x523e0] = 3

EsoDoom.AotBlocks[0x523ec] = function(S)
        -- 0x000523ec LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x000523f0 JAL
        S.R1 = 0x523f4
        S.pc = 0x54768
        return
end
EsoDoom.AotBlockInsnCounts[0x523ec] = 2

EsoDoom.AotBlocks[0x523f4] = function(S)
        -- 0x000523f4 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x000523f8 JAL
        S.pc = 0x523c4
        return
end
EsoDoom.AotBlockInsnCounts[0x523f4] = 2

EsoDoom.AotBlocks[0x523fc] = function(S)
        -- 0x000523fc LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00052400 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00052404 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00052408 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005240c LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00052410 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00052414 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00052418 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0005241c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x523fc] = 9

EsoDoom.AotBlocks[0x52400] = function(S)
        -- 0x00052400 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00052404 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00052408 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005240c LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00052410 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00052414 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00052418 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0005241c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52400] = 8

EsoDoom.AotBlocks[0x52404] = function(S)
        -- 0x00052404 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00052408 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005240c LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00052410 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00052414 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00052418 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0005241c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52404] = 7

EsoDoom.AotBlocks[0x52420] = function(S)
        -- 0x00052420 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00052424 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00052428 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005242c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00052430 JAL
        S.R1 = 0x52434
        S.pc = 0x52844
        return
end
EsoDoom.AotBlockInsnCounts[0x52420] = 5

EsoDoom.AotBlocks[0x52434] = function(S)
        -- 0x00052434 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x00052438 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0005243c BNE
        if S.R15 ~= S.R0 then S.pc = 0x523c0 else S.pc = 0x52440 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52434] = 3

EsoDoom.AotBlocks[0x52440] = function(S)
        -- 0x00052440 JAL
        S.pc = 0x523e0
        return
end
EsoDoom.AotBlockInsnCounts[0x52440] = 1

EsoDoom.AotBlocks[0x52444] = function(S)
        -- 0x00052444 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00052448 LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x0005244c JAL
        S.R1 = 0x52450
        S.pc = 0x54764
        return
end
EsoDoom.AotBlockInsnCounts[0x52444] = 3

EsoDoom.AotBlocks[0x52450] = function(S)
        -- 0x00052450 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x00052454 JAL
        S.pc = 0x52368
        return
end
EsoDoom.AotBlockInsnCounts[0x52450] = 2

EsoDoom.AotBlocks[0x52458] = function(S)
        -- 0x00052458 JAL
        S.R1 = 0x5245c
        S.pc = 0x522e0
        return
end
EsoDoom.AotBlockInsnCounts[0x52458] = 1

EsoDoom.AotBlocks[0x5245c] = function(S)
        -- 0x0005245c LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x00052460 SH
        do local a = S.R8 + (12)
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
        -- 0x00052464 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00052468 JAL
        S.R1 = 0x5246c
        S.pc = 0x54760
        return
end
EsoDoom.AotBlockInsnCounts[0x5245c] = 4

EsoDoom.AotBlocks[0x5246c] = function(S)
        -- 0x0005246c JAL
        S.R1 = 0x52470
        S.pc = 0x522e8
        return
end
EsoDoom.AotBlockInsnCounts[0x5246c] = 1

EsoDoom.AotBlocks[0x52470] = function(S)
        -- 0x00052470 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00052474 JAL
        S.pc = 0x52404
        return
end
EsoDoom.AotBlockInsnCounts[0x52470] = 2

EsoDoom.AotBlocks[0x52478] = function(S)
        -- 0x00052478 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005247c LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00052480 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00052484 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00052488 JAL
        S.pc = 0x522f0
        return
end
EsoDoom.AotBlockInsnCounts[0x52478] = 5

EsoDoom.AotBlocks[0x5248c] = function(S)
        -- 0x0005248c ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x00052490 ADDI
        S.R29 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00052494 LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00052498 ADDI
        S.R6 = BitAnd((S.R2 + (40)), 0xFFFFFFFF)
        -- 0x0005249c ADDI
        S.R28 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000524a0 SW
        S.mem[(S.R2 + (40))] = S.R12
        -- 0x000524a4 SW
        S.mem[(S.R2 + (44))] = S.R13
        -- 0x000524a8 ADDI
        S.R11 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x000524ac ADDI
        S.R12 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x000524b0 ADDI
        S.R13 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x000524b4 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000524b8 SW
        S.mem[(S.R2 + (48))] = S.R14
        -- 0x000524bc SW
        S.mem[(S.R2 + (52))] = S.R15
        -- 0x000524c0 SW
        S.mem[(S.R2 + (56))] = S.R16
        -- 0x000524c4 SW
        S.mem[(S.R2 + (60))] = S.R17
        -- 0x000524c8 SW
        S.mem[(S.R2 + (12))] = S.R6
        -- 0x000524cc JAL
        S.R1 = 0x524d0
        S.pc = 0x4e5e0
        return
end
EsoDoom.AotBlockInsnCounts[0x5248c] = 17

EsoDoom.AotBlocks[0x524d0] = function(S)
        -- 0x000524d0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000524d4 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x000524d8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x524d0] = 3

EsoDoom.AotBlocks[0x524dc] = function(S)
        -- 0x000524dc ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x000524e0 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x000524e4 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x000524e8 ADDI
        S.R18 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000524ec ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000524f0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000524f4 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000524f8 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x000524fc SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00052500 SW
        S.mem[(S.R2 + (4))] = S.R25
        -- 0x00052504 SW
        S.mem[(S.R2 + (0))] = S.R26
        -- 0x00052508 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0005250c ADDI
        S.R26 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00052510 ADDI
        S.R25 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00052514 ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00052518 JAL
        S.R1 = 0x5251c
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x524dc] = 16

EsoDoom.AotBlocks[0x5251c] = function(S)
        -- 0x0005251c ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00052520 BEQ
        if S.R10 == S.R0 then S.pc = 0x52630 else S.pc = 0x52524 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5251c] = 2

EsoDoom.AotBlocks[0x52524] = function(S)
        -- 0x00052524 BEQ
        if S.R21 == S.R0 then S.pc = 0x52530 else S.pc = 0x52528 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52524] = 1

EsoDoom.AotBlocks[0x52528] = function(S)
        -- 0x00052528 LW
        S.R15 = S.mem[(S.R21 + (52))] or 0
        -- 0x0005252c BEQ
        if S.R15 == S.R0 then S.pc = 0x526a8 else S.pc = 0x52530 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52528] = 2

EsoDoom.AotBlocks[0x52530] = function(S)
        -- 0x00052530 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x00052534 LH
        do local a = S.R8 + (12); local m = a % 4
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
        -- 0x00052538 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0005253c BNE
        if S.R13 ~= S.R0 then S.pc = 0x52658 else S.pc = 0x52540 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52530] = 4

EsoDoom.AotBlocks[0x52540] = function(S)
        -- 0x00052540 ANDI
        S.R13 = EsoDoom.BitAnd(S.R14, 0x200)
        -- 0x00052544 BEQ
        if S.R13 == S.R0 then S.pc = 0x52670 else S.pc = 0x52548 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52540] = 2

EsoDoom.AotBlocks[0x52548] = function(S)
        -- 0x00052548 SLLI
        S.R13 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x0005254c BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x52698 else S.pc = 0x52550 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52548] = 2

EsoDoom.AotBlocks[0x52550] = function(S)
        -- 0x00052550 LUI
        S.R13 = 0xffffe000
        -- 0x00052554 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00052558 LUI
        S.R12 = 0x2000
        -- 0x0005255c AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R13)
        -- 0x00052560 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00052564 SH
        do local a = S.R8 + (12)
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
        -- 0x00052568 SW
        S.mem[(S.R8 + (100))] = S.R15
        -- 0x0005256c SLLI
        S.R14 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x00052570 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x52690 else S.pc = 0x52574 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52550] = 9

EsoDoom.AotBlocks[0x52574] = function(S)
        -- 0x00052574 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00052578 LW
        S.R9 = S.mem[(S.R8 + (4))] or 0
        -- 0x0005257c SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00052580 ADDI
        S.R14 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00052584 BGE
        do local a = S.R9; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x52594 else S.pc = 0x52588 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52574] = 5

EsoDoom.AotBlocks[0x52588] = function(S)
        -- 0x00052588 SW
        S.mem[(S.R8 + (4))] = S.R0
        -- 0x0005258c ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00052590 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00052594 LHU
        do local a = S.R8 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x00052598 ADDI
        S.R19 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005259c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x2)
        -- 0x000525a0 BEQ
        if S.R15 == S.R0 then S.pc = 0x525d4 else S.pc = 0x525a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52588] = 7

EsoDoom.AotBlocks[0x52594] = function(S)
        -- 0x00052594 LHU
        do local a = S.R8 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x00052598 ADDI
        S.R19 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005259c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x2)
        -- 0x000525a0 BEQ
        if S.R15 == S.R0 then S.pc = 0x525d4 else S.pc = 0x525a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52594] = 4

EsoDoom.AotBlocks[0x525a4] = function(S)
        -- 0x000525a4 JAL
        S.pc = 0x526b4
        return
end
EsoDoom.AotBlockInsnCounts[0x525a4] = 1

EsoDoom.AotBlocks[0x525a8] = function(S)
        -- 0x000525a8 JAL
        S.R1 = 0x525ac
        S.pc = 0x54984
        return
end
EsoDoom.AotBlockInsnCounts[0x525a8] = 1

EsoDoom.AotBlocks[0x525ac] = function(S)
        -- 0x000525ac LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x000525b0 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000525b4 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000525b8 ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x000525bc SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x000525c0 JAL
        S.R1 = 0x525c4
        S.pc = 0x531c4
        return
end
EsoDoom.AotBlockInsnCounts[0x525ac] = 6

EsoDoom.AotBlocks[0x525c4] = function(S)
        -- 0x000525c4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x527b4 else S.pc = 0x525c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x525c4] = 1

EsoDoom.AotBlocks[0x525c8] = function(S)
        -- 0x000525c8 ADD
        S.R18 = BitAnd((S.R18 + S.R9), 0xFFFFFFFF)
        -- 0x000525cc SUB
        S.R19 = BitAnd((S.R19 - S.R9), 0xFFFFFFFF)
        -- 0x000525d0 LW
        S.R9 = S.mem[(S.R8 + (4))] or 0
        -- 0x000525d4 LW
        S.R11 = S.mem[(S.R8 + (0))] or 0
        -- 0x000525d8 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000525dc ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000525e0 BLTU
        if S.R9 < S.R19 then S.pc = 0x525a8 else S.pc = 0x525e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x525c8] = 7

EsoDoom.AotBlocks[0x525d4] = function(S)
        -- 0x000525d4 LW
        S.R11 = S.mem[(S.R8 + (0))] or 0
        -- 0x000525d8 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000525dc ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000525e0 BLTU
        if S.R9 < S.R19 then S.pc = 0x525a8 else S.pc = 0x525e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x525d4] = 4

EsoDoom.AotBlocks[0x525e4] = function(S)
        -- 0x000525e4 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000525e8 JAL
        S.R1 = 0x525ec
        S.pc = 0x54984
        return
end
EsoDoom.AotBlockInsnCounts[0x525e4] = 2

EsoDoom.AotBlocks[0x525ec] = function(S)
        -- 0x000525ec LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x000525f0 LW
        S.R14 = S.mem[(S.R8 + (4))] or 0
        -- 0x000525f4 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x000525f8 ADD
        S.R15 = BitAnd((S.R15 + S.R19), 0xFFFFFFFF)
        -- 0x000525fc SUB
        S.R14 = BitAnd((S.R14 - S.R19), 0xFFFFFFFF)
        -- 0x00052600 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x00052604 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00052608 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x0005260c ADDI
        S.R20 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00052610 SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x00052614 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00052618 BNE
        if S.R15 ~= S.R0 then S.pc = 0x52630 else S.pc = 0x5261c end
        return
end
EsoDoom.AotBlockInsnCounts[0x525ec] = 12

EsoDoom.AotBlocks[0x52614] = function(S)
        -- 0x00052614 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00052618 BNE
        if S.R15 ~= S.R0 then S.pc = 0x52630 else S.pc = 0x5261c end
        return
end
EsoDoom.AotBlockInsnCounts[0x52614] = 2

EsoDoom.AotBlocks[0x5261c] = function(S)
        -- 0x0005261c LHU
        do local a = S.R8 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x00052620 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x00052624 BNE
        if S.R15 ~= S.R0 then S.pc = 0x52630 else S.pc = 0x52628 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5261c] = 3

EsoDoom.AotBlocks[0x52628] = function(S)
        -- 0x00052628 LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x0005262c JAL
        S.R1 = 0x52630
        S.pc = 0x54768
        return
end
EsoDoom.AotBlockInsnCounts[0x52628] = 2

EsoDoom.AotBlocks[0x52630] = function(S)
        -- 0x00052630 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00052634 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00052638 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005263c LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00052640 LW
        S.R25 = S.mem[(S.R2 + (4))] or 0
        -- 0x00052644 LW
        S.R26 = S.mem[(S.R2 + (0))] or 0
        -- 0x00052648 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005264c LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00052650 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00052654 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52630] = 10

EsoDoom.AotBlocks[0x52658] = function(S)
        -- 0x00052658 SLLI
        S.R13 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x0005265c BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x52550 else S.pc = 0x52660 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52658] = 2

EsoDoom.AotBlocks[0x52660] = function(S)
        -- 0x00052660 SLLI
        S.R14 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x00052664 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x52574 else S.pc = 0x52668 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52660] = 2

EsoDoom.AotBlocks[0x52668] = function(S)
        -- 0x00052668 ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005266c JAL
        S.pc = 0x52630
        return
end
EsoDoom.AotBlockInsnCounts[0x52668] = 2

EsoDoom.AotBlocks[0x52670] = function(S)
        -- 0x00052670 LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x00052674 JAL
        S.R1 = 0x52678
        S.pc = 0x54764
        return
end
EsoDoom.AotBlockInsnCounts[0x52670] = 2

EsoDoom.AotBlocks[0x52678] = function(S)
        -- 0x00052678 LH
        do local a = S.R8 + (12); local m = a % 4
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
        -- 0x0005267c LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x00052680 SLLI
        S.R13 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x00052684 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x52550 else S.pc = 0x52688 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52678] = 4

EsoDoom.AotBlocks[0x52688] = function(S)
        -- 0x00052688 SLLI
        S.R14 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x0005268c BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x52574 else S.pc = 0x52690 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52688] = 2

EsoDoom.AotBlocks[0x52690] = function(S)
        -- 0x00052690 ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00052694 JAL
        S.pc = 0x52614
        return
end
EsoDoom.AotBlockInsnCounts[0x52690] = 2

EsoDoom.AotBlocks[0x52698] = function(S)
        -- 0x00052698 SLLI
        S.R14 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x0005269c BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x52574 else S.pc = 0x526a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52698] = 2

EsoDoom.AotBlocks[0x526a0] = function(S)
        -- 0x000526a0 ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000526a4 JAL
        S.pc = 0x5261c
        return
end
EsoDoom.AotBlockInsnCounts[0x526a0] = 2

EsoDoom.AotBlocks[0x526a8] = function(S)
        -- 0x000526a8 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000526ac JAL
        S.R1 = 0x526b0
        S.pc = 0x52280
        return
end
EsoDoom.AotBlockInsnCounts[0x526a8] = 2

EsoDoom.AotBlocks[0x526b0] = function(S)
        -- 0x000526b0 JAL
        S.pc = 0x52530
        return
end
EsoDoom.AotBlockInsnCounts[0x526b0] = 1

EsoDoom.AotBlocks[0x526b4] = function(S)
        -- 0x000526b4 ADDI
        S.R9 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000526b8 BGEU
        if S.R14 >= S.R20 then S.pc = 0x526c0 else S.pc = 0x526bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x526b4] = 2

EsoDoom.AotBlocks[0x526bc] = function(S)
        -- 0x000526bc ADDI
        S.R9 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000526c0 LW
        S.R11 = S.mem[(S.R8 + (0))] or 0
        -- 0x000526c4 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000526c8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000526cc JAL
        S.R1 = 0x526d0
        S.pc = 0x54984
        return
end
EsoDoom.AotBlockInsnCounts[0x526bc] = 5

EsoDoom.AotBlocks[0x526c0] = function(S)
        -- 0x000526c0 LW
        S.R11 = S.mem[(S.R8 + (0))] or 0
        -- 0x000526c4 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000526c8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000526cc JAL
        S.R1 = 0x526d0
        S.pc = 0x54984
        return
end
EsoDoom.AotBlockInsnCounts[0x526c0] = 4

EsoDoom.AotBlocks[0x526d0] = function(S)
        -- 0x000526d0 LW
        S.R14 = S.mem[(S.R8 + (0))] or 0
        -- 0x000526d4 LW
        S.R15 = S.mem[(S.R8 + (4))] or 0
        -- 0x000526d8 LW
        S.R11 = S.mem[(S.R8 + (48))] or 0
        -- 0x000526dc ADD
        S.R14 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x000526e0 SUB
        S.R15 = BitAnd((S.R15 - S.R9), 0xFFFFFFFF)
        -- 0x000526e4 SW
        S.mem[(S.R8 + (0))] = S.R14
        -- 0x000526e8 SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x000526ec SUB
        S.R19 = BitAnd((S.R20 - S.R9), 0xFFFFFFFF)
        -- 0x000526f0 BEQ
        if S.R11 == S.R0 then S.pc = 0x52818 else S.pc = 0x526f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x526d0] = 9

EsoDoom.AotBlocks[0x526f4] = function(S)
        -- 0x000526f4 BEQ
        if S.R19 == S.R0 then S.pc = 0x527f8 else S.pc = 0x526f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x526f4] = 1

EsoDoom.AotBlocks[0x526f8] = function(S)
        -- 0x000526f8 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x000526fc SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x00052700 SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x00052704 ADDI
        S.R15 = BitAnd((S.R8 + (64)), 0xFFFFFFFF)
        -- 0x00052708 BEQ
        if S.R11 == S.R15 then S.pc = 0x52714 else S.pc = 0x5270c end
        return
end
EsoDoom.AotBlockInsnCounts[0x526f8] = 5

EsoDoom.AotBlocks[0x5270c] = function(S)
        -- 0x0005270c ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00052710 JAL
        S.R1 = 0x52714
        S.pc = 0x56658
        return
end
EsoDoom.AotBlockInsnCounts[0x5270c] = 2

EsoDoom.AotBlocks[0x52714] = function(S)
        -- 0x00052714 SW
        S.mem[(S.R8 + (48))] = S.R0
        -- 0x00052718 ADD
        S.R9 = BitAnd((S.R18 + S.R9), 0xFFFFFFFF)
        -- 0x0005271c JAL
        S.pc = 0x52724
        return
end
EsoDoom.AotBlockInsnCounts[0x52714] = 3

EsoDoom.AotBlocks[0x52718] = function(S)
        -- 0x00052718 ADD
        S.R9 = BitAnd((S.R18 + S.R9), 0xFFFFFFFF)
        -- 0x0005271c JAL
        S.pc = 0x52724
        return
end
EsoDoom.AotBlockInsnCounts[0x52718] = 2

EsoDoom.AotBlocks[0x52720] = function(S)
        -- 0x00052720 SUB
        S.R19 = BitAnd((S.R19 - S.R18), 0xFFFFFFFF)
        -- 0x00052724 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00052728 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005272c BEQ
        if S.R19 == S.R0 then S.pc = 0x527ec else S.pc = 0x52730 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52720] = 4

EsoDoom.AotBlocks[0x52724] = function(S)
        -- 0x00052724 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00052728 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005272c BEQ
        if S.R19 == S.R0 then S.pc = 0x527ec else S.pc = 0x52730 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52724] = 3

EsoDoom.AotBlocks[0x52730] = function(S)
        -- 0x00052730 LW
        S.R24 = S.mem[(S.R8 + (16))] or 0
        -- 0x00052734 LW
        S.R22 = S.mem[(S.R8 + (0))] or 0
        -- 0x00052738 LW
        S.R23 = S.mem[(S.R8 + (20))] or 0
        -- 0x0005273c SW
        S.mem[(S.R8 + (16))] = S.R9
        -- 0x00052740 SW
        S.mem[(S.R8 + (0))] = S.R9
        -- 0x00052744 SW
        S.mem[(S.R8 + (20))] = S.R19
        -- 0x00052748 JAL
        S.R1 = 0x5274c
        S.pc = 0x531c4
        return
end
EsoDoom.AotBlockInsnCounts[0x52730] = 7

EsoDoom.AotBlocks[0x5274c] = function(S)
        -- 0x0005274c LW
        S.R18 = S.mem[(S.R8 + (4))] or 0
        -- 0x00052750 SW
        S.mem[(S.R8 + (16))] = S.R24
        -- 0x00052754 SW
        S.mem[(S.R8 + (20))] = S.R23
        -- 0x00052758 SW
        S.mem[(S.R8 + (0))] = S.R22
        -- 0x0005275c SW
        S.mem[(S.R8 + (4))] = S.R0
        -- 0x00052760 ADD
        S.R9 = BitAnd((S.R9 + S.R18), 0xFFFFFFFF)
        -- 0x00052764 BEQ
        if S.R10 == S.R0 then S.pc = 0x52720 else S.pc = 0x52768 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5274c] = 7

EsoDoom.AotBlocks[0x52768] = function(S)
        -- 0x00052768 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x0005276c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00052770 BNE
        if S.R15 ~= S.R0 then S.pc = 0x52788 else S.pc = 0x52774 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52768] = 3

EsoDoom.AotBlocks[0x52774] = function(S)
        -- 0x00052774 LHU
        do local a = S.R8 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x00052778 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x0005277c BNE
        if S.R15 ~= S.R0 then S.pc = 0x52788 else S.pc = 0x52780 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52774] = 3

EsoDoom.AotBlocks[0x52780] = function(S)
        -- 0x00052780 LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x00052784 JAL
        S.R1 = 0x52788
        S.pc = 0x54768
        return
end
EsoDoom.AotBlockInsnCounts[0x52780] = 2

EsoDoom.AotBlocks[0x52788] = function(S)
        -- 0x00052788 ADD
        S.R10 = BitAnd((S.R18 + S.R20), 0xFFFFFFFF)
        -- 0x0005278c SUB
        S.R10 = BitAnd((S.R10 - S.R19), 0xFFFFFFFF)
        -- 0x00052790 ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00052794 JAL
        S.R1 = 0x52798
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x52788] = 4

EsoDoom.AotBlocks[0x52798] = function(S)
        -- 0x00052798 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005279c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x000527a0 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x000527a4 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x000527a8 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x000527ac LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x000527b0 JAL
        S.pc = 0x52630
        return
end
EsoDoom.AotBlockInsnCounts[0x52798] = 7

EsoDoom.AotBlocks[0x527b4] = function(S)
        -- 0x000527b4 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x000527b8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x000527bc BNE
        if S.R15 ~= S.R0 then S.pc = 0x527cc else S.pc = 0x527c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x527b4] = 3

EsoDoom.AotBlocks[0x527c0] = function(S)
        -- 0x000527c0 LHU
        do local a = S.R8 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x000527c4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x000527c8 BEQ
        if S.R15 == S.R0 then S.pc = 0x5280c else S.pc = 0x527cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x527c0] = 3

EsoDoom.AotBlocks[0x527cc] = function(S)
        -- 0x000527cc ADD
        S.R10 = BitAnd((S.R9 + S.R20), 0xFFFFFFFF)
        -- 0x000527d0 SUB
        S.R10 = BitAnd((S.R10 - S.R19), 0xFFFFFFFF)
        -- 0x000527d4 ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x000527d8 JAL
        S.R1 = 0x527dc
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x527cc] = 4

EsoDoom.AotBlocks[0x527dc] = function(S)
        -- 0x000527dc ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000527e0 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x000527e4 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x000527e8 JAL
        S.pc = 0x52630
        return
end
EsoDoom.AotBlockInsnCounts[0x527dc] = 4

EsoDoom.AotBlocks[0x527ec] = function(S)
        -- 0x000527ec LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x000527f0 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x000527f4 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x000527f8 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x000527fc LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00052800 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00052804 ADDI
        S.R20 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00052808 JAL
        S.pc = 0x52614
        return
end
EsoDoom.AotBlockInsnCounts[0x527ec] = 8

EsoDoom.AotBlocks[0x527f8] = function(S)
        -- 0x000527f8 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x000527fc LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00052800 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00052804 ADDI
        S.R20 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00052808 JAL
        S.pc = 0x52614
        return
end
EsoDoom.AotBlockInsnCounts[0x527f8] = 5

EsoDoom.AotBlocks[0x5280c] = function(S)
        -- 0x0005280c LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x00052810 JAL
        S.R1 = 0x52814
        S.pc = 0x54768
        return
end
EsoDoom.AotBlockInsnCounts[0x5280c] = 2

EsoDoom.AotBlocks[0x52814] = function(S)
        -- 0x00052814 JAL
        S.pc = 0x527cc
        return
end
EsoDoom.AotBlockInsnCounts[0x52814] = 1

EsoDoom.AotBlocks[0x52818] = function(S)
        -- 0x00052818 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x0005281c SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x00052820 SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x00052824 JAL
        S.pc = 0x52718
        return
end
EsoDoom.AotBlockInsnCounts[0x52818] = 4

EsoDoom.AotBlocks[0x52828] = function(S)
        -- 0x00052828 ADDI
        S.R17 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005282c LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00052830 ADDI
        S.R14 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00052834 ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00052838 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005283c ADDI
        S.R11 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00052840 JAL
        S.pc = 0x524dc
        return
end
EsoDoom.AotBlockInsnCounts[0x52828] = 7

EsoDoom.AotBlocks[0x52844] = function(S)
        -- 0x00052844 JAL
        S.pc = 0x53868
        return
end
EsoDoom.AotBlockInsnCounts[0x52844] = 1

EsoDoom.AotBlocks[0x52848] = function(S)
        -- 0x00052848 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005284c LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00052850 JAL
        S.pc = 0x53d6c
        return
end
EsoDoom.AotBlockInsnCounts[0x52848] = 3

EsoDoom.AotBlocks[0x52854] = function(S)
        -- 0x00052854 LW
        S.R15 = S.mem[(S.R12 + (8))] or 0
        -- 0x00052858 BEQ
        if S.R15 == S.R0 then S.pc = 0x52a90 else S.pc = 0x5285c end
        return
end
EsoDoom.AotBlockInsnCounts[0x52854] = 2

EsoDoom.AotBlocks[0x5285c] = function(S)
        -- 0x0005285c LH
        do local a = S.R11 + (12); local m = a % 4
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
        -- 0x00052860 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x00052864 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x00052868 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x0005286c SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x00052870 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x00052874 ANDI
        S.R15 = EsoDoom.BitAnd(S.R13, 0x8)
        -- 0x00052878 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005287c ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00052880 ADDI
        S.R20 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00052884 BEQ
        if S.R15 == S.R0 then S.pc = 0x5292c else S.pc = 0x52888 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5285c] = 11

EsoDoom.AotBlocks[0x52888] = function(S)
        -- 0x00052888 LW
        S.R15 = S.mem[(S.R11 + (16))] or 0
        -- 0x0005288c BEQ
        if S.R15 == S.R0 then S.pc = 0x5292c else S.pc = 0x52890 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52888] = 2

EsoDoom.AotBlocks[0x52890] = function(S)
        -- 0x00052890 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x00052894 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x00052898 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x0005289c SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x000528a0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R13, 0x2)
        -- 0x000528a4 LW
        S.R9 = S.mem[(S.R20 + (0))] or 0
        -- 0x000528a8 BEQ
        if S.R15 == S.R0 then S.pc = 0x5295c else S.pc = 0x528ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x52890] = 7

EsoDoom.AotBlocks[0x528ac] = function(S)
        -- 0x000528ac LUI
        S.R22 = 0x80000000
        -- 0x000528b0 ADDI
        S.R22 = BitAnd((S.R22 + (-1024)), 0xFFFFFFFF)
        -- 0x000528b4 ADDI
        S.R19 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000528b8 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000528bc ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000528c0 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000528c4 BEQ
        if S.R18 == S.R0 then S.pc = 0x52a80 else S.pc = 0x528c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x528ac] = 7

EsoDoom.AotBlocks[0x528bc] = function(S)
        -- 0x000528bc ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000528c0 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000528c4 BEQ
        if S.R18 == S.R0 then S.pc = 0x52a80 else S.pc = 0x528c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x528bc] = 3

EsoDoom.AotBlocks[0x528c8] = function(S)
        -- 0x000528c8 ADDI
        S.R13 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000528cc BGEU
        if S.R22 >= S.R18 then S.pc = 0x528d8 else S.pc = 0x528d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x528c8] = 2

EsoDoom.AotBlocks[0x528d0] = function(S)
        -- 0x000528d0 LUI
        S.R13 = 0x80000000
        -- 0x000528d4 ADDI
        S.R13 = BitAnd((S.R13 + (-1024)), 0xFFFFFFFF)
        -- 0x000528d8 LW
        S.R15 = S.mem[(S.R8 + (36))] or 0
        -- 0x000528dc LW
        S.R11 = S.mem[(S.R8 + (28))] or 0
        -- 0x000528e0 JALR
        do local t = S.R15 + (0); S.R1 = 0x528e4; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x528d0] = 5

EsoDoom.AotBlocks[0x528d8] = function(S)
        -- 0x000528d8 LW
        S.R15 = S.mem[(S.R8 + (36))] or 0
        -- 0x000528dc LW
        S.R11 = S.mem[(S.R8 + (28))] or 0
        -- 0x000528e0 JALR
        do local t = S.R15 + (0); S.R1 = 0x528e4; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x528d8] = 3

EsoDoom.AotBlocks[0x52900] = function(S)
        -- 0x00052900 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00052904 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00052908 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x0005290c LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00052910 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00052914 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00052918 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0005291c LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00052920 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00052924 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00052928 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52900] = 11

EsoDoom.AotBlocks[0x52914] = function(S)
        -- 0x00052914 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00052918 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0005291c LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00052920 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00052924 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00052928 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52914] = 6

EsoDoom.AotBlocks[0x5292c] = function(S)
        -- 0x0005292c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00052930 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00052934 JAL
        S.R1 = 0x52938
        S.pc = 0x53704
        return
end
EsoDoom.AotBlockInsnCounts[0x5292c] = 3

EsoDoom.AotBlocks[0x52938] = function(S)
        -- 0x00052938 BNE
        if S.R10 ~= S.R0 then S.pc = 0x52ba4 else S.pc = 0x5293c end
        return
end
EsoDoom.AotBlockInsnCounts[0x52938] = 1

EsoDoom.AotBlocks[0x5293c] = function(S)
        -- 0x0005293c LH
        do local a = S.R8 + (12); local m = a % 4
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
        -- 0x00052940 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x00052944 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x00052948 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x0005294c SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x00052950 ANDI
        S.R15 = EsoDoom.BitAnd(S.R13, 0x2)
        -- 0x00052954 LW
        S.R9 = S.mem[(S.R20 + (0))] or 0
        -- 0x00052958 BNE
        if S.R15 ~= S.R0 then S.pc = 0x528ac else S.pc = 0x5295c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5293c] = 8

EsoDoom.AotBlocks[0x5295c] = function(S)
        -- 0x0005295c SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x00052960 SW
        S.mem[(S.R2 + (24))] = S.R24
        -- 0x00052964 ANDI
        S.R15 = EsoDoom.BitAnd(S.R13, 0x1)
        -- 0x00052968 BNE
        if S.R15 ~= S.R0 then S.pc = 0x52a98 else S.pc = 0x5296c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5295c] = 4

EsoDoom.AotBlocks[0x52964] = function(S)
        -- 0x00052964 ANDI
        S.R15 = EsoDoom.BitAnd(S.R13, 0x1)
        -- 0x00052968 BNE
        if S.R15 ~= S.R0 then S.pc = 0x52a98 else S.pc = 0x5296c end
        return
end
EsoDoom.AotBlockInsnCounts[0x52964] = 2

EsoDoom.AotBlocks[0x5296c] = function(S)
        -- 0x0005296c LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x00052970 LUI
        S.R14 = 0x80000000
        -- 0x00052974 ADDI
        S.R24 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00052978 ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005297c ADDI
        S.R19 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00052980 BEQ
        if S.R19 == S.R0 then S.pc = 0x52a70 else S.pc = 0x52984 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5296c] = 6

EsoDoom.AotBlocks[0x52980] = function(S)
        -- 0x00052980 BEQ
        if S.R19 == S.R0 then S.pc = 0x52a70 else S.pc = 0x52984 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52980] = 1

EsoDoom.AotBlocks[0x52984] = function(S)
        -- 0x00052984 ANDI
        S.R14 = EsoDoom.BitAnd(S.R13, 0x200)
        -- 0x00052988 LW
        S.R18 = S.mem[(S.R8 + (8))] or 0
        -- 0x0005298c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00052990 BEQ
        if S.R14 == S.R0 then S.pc = 0x52bac else S.pc = 0x52994 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52984] = 4

EsoDoom.AotBlocks[0x52994] = function(S)
        -- 0x00052994 ADDI
        S.R23 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00052998 BLTU
        if S.R19 < S.R18 then S.pc = 0x52c5c else S.pc = 0x5299c end
        return
end
EsoDoom.AotBlockInsnCounts[0x52994] = 2

EsoDoom.AotBlocks[0x5299c] = function(S)
        -- 0x0005299c ANDI
        S.R14 = EsoDoom.BitAnd(S.R13, 0x480)
        -- 0x000529a0 BEQ
        if S.R14 == S.R0 then S.pc = 0x52a38 else S.pc = 0x529a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5299c] = 2

EsoDoom.AotBlocks[0x529a4] = function(S)
        -- 0x000529a4 LW
        S.R12 = S.mem[(S.R8 + (20))] or 0
        -- 0x000529a8 LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x000529ac SLLI
        S.R14 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x000529b0 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x000529b4 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x000529b8 SUB
        S.R23 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x000529bc ADD
        S.R18 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x000529c0 ADDI
        S.R15 = BitAnd((S.R23 + (1)), 0xFFFFFFFF)
        -- 0x000529c4 SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 1), 0xFFFFFFFF)
        -- 0x000529c8 ADD
        S.R15 = BitAnd((S.R15 + S.R19), 0xFFFFFFFF)
        -- 0x000529cc ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000529d0 BGEU
        if S.R18 >= S.R15 then S.pc = 0x529dc else S.pc = 0x529d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x529a4] = 12

EsoDoom.AotBlocks[0x529d4] = function(S)
        -- 0x000529d4 ADDI
        S.R18 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000529d8 ADDI
        S.R12 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000529dc ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x400)
        -- 0x000529e0 BEQ
        if S.R13 == S.R0 then S.pc = 0x52ca8 else S.pc = 0x529e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x529d4] = 4

EsoDoom.AotBlocks[0x529dc] = function(S)
        -- 0x000529dc ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x400)
        -- 0x000529e0 BEQ
        if S.R13 == S.R0 then S.pc = 0x52ca8 else S.pc = 0x529e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x529dc] = 2

EsoDoom.AotBlocks[0x529e4] = function(S)
        -- 0x000529e4 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000529e8 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000529ec JAL
        S.R1 = 0x529f0
        S.pc = 0x4bce0
        return
end
EsoDoom.AotBlockInsnCounts[0x529e4] = 3

EsoDoom.AotBlocks[0x529f0] = function(S)
        -- 0x000529f0 BEQ
        if S.R10 == S.R0 then S.pc = 0x52d00 else S.pc = 0x529f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x529f0] = 1

EsoDoom.AotBlocks[0x529f4] = function(S)
        -- 0x000529f4 LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x000529f8 ADDI
        S.R12 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000529fc SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00052a00 JAL
        S.R1 = 0x52a04
        S.pc = 0x54984
        return
end
EsoDoom.AotBlockInsnCounts[0x529f4] = 4

EsoDoom.AotBlocks[0x52a04] = function(S)
        -- 0x00052a04 LHU
        do local a = S.R8 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x00052a08 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x00052a0c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffb7f)
        -- 0x00052a10 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x80), 0xFFFFFFFF)
        -- 0x00052a14 SH
        do local a = S.R8 + (12)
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
        -- 0x00052a18 SUB
        S.R15 = BitAnd((S.R18 - S.R23), 0xFFFFFFFF)
        -- 0x00052a1c ADD
        S.R10 = BitAnd((S.R14 + S.R23), 0xFFFFFFFF)
        -- 0x00052a20 SW
        S.mem[(S.R8 + (20))] = S.R18
        -- 0x00052a24 SW
        S.mem[(S.R8 + (16))] = S.R14
        -- 0x00052a28 SW
        S.mem[(S.R8 + (0))] = S.R10
        -- 0x00052a2c SW
        S.mem[(S.R8 + (8))] = S.R15
        -- 0x00052a30 ADDI
        S.R18 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00052a34 ADDI
        S.R23 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00052a38 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00052a3c ADDI
        S.R12 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00052a40 JAL
        S.R1 = 0x52a44
        S.pc = 0x54780
        return
end
EsoDoom.AotBlockInsnCounts[0x52a04] = 16

EsoDoom.AotBlocks[0x52a18] = function(S)
        -- 0x00052a18 SUB
        S.R15 = BitAnd((S.R18 - S.R23), 0xFFFFFFFF)
        -- 0x00052a1c ADD
        S.R10 = BitAnd((S.R14 + S.R23), 0xFFFFFFFF)
        -- 0x00052a20 SW
        S.mem[(S.R8 + (20))] = S.R18
        -- 0x00052a24 SW
        S.mem[(S.R8 + (16))] = S.R14
        -- 0x00052a28 SW
        S.mem[(S.R8 + (0))] = S.R10
        -- 0x00052a2c SW
        S.mem[(S.R8 + (8))] = S.R15
        -- 0x00052a30 ADDI
        S.R18 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00052a34 ADDI
        S.R23 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00052a38 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00052a3c ADDI
        S.R12 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00052a40 JAL
        S.R1 = 0x52a44
        S.pc = 0x54780
        return
end
EsoDoom.AotBlockInsnCounts[0x52a18] = 11

EsoDoom.AotBlocks[0x52a38] = function(S)
        -- 0x00052a38 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00052a3c ADDI
        S.R12 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00052a40 JAL
        S.R1 = 0x52a44
        S.pc = 0x54780
        return
end
EsoDoom.AotBlockInsnCounts[0x52a38] = 3

EsoDoom.AotBlocks[0x52a44] = function(S)
        -- 0x00052a44 LW
        S.R14 = S.mem[(S.R8 + (8))] or 0
        -- 0x00052a48 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x00052a4c SUB
        S.R14 = BitAnd((S.R14 - S.R18), 0xFFFFFFFF)
        -- 0x00052a50 SW
        S.mem[(S.R8 + (8))] = S.R14
        -- 0x00052a54 LW
        S.R14 = S.mem[(S.R20 + (8))] or 0
        -- 0x00052a58 ADD
        S.R15 = BitAnd((S.R15 + S.R23), 0xFFFFFFFF)
        -- 0x00052a5c SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x00052a60 SUB
        S.R14 = BitAnd((S.R14 - S.R19), 0xFFFFFFFF)
        -- 0x00052a64 SW
        S.mem[(S.R20 + (8))] = S.R14
        -- 0x00052a68 BEQ
        if S.R14 == S.R0 then S.pc = 0x52cec else S.pc = 0x52a6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x52a44] = 10

EsoDoom.AotBlocks[0x52a6c] = function(S)
        -- 0x00052a6c LH
        do local a = S.R8 + (12); local m = a % 4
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
        -- 0x00052a70 LW
        S.R22 = S.mem[(S.R9 + (0))] or 0
        -- 0x00052a74 LW
        S.R19 = S.mem[(S.R9 + (4))] or 0
        -- 0x00052a78 ADDI
        S.R9 = BitAnd((S.R9 + (8)), 0xFFFFFFFF)
        -- 0x00052a7c JAL
        S.pc = 0x52980
        return
end
EsoDoom.AotBlockInsnCounts[0x52a6c] = 5

EsoDoom.AotBlocks[0x52a70] = function(S)
        -- 0x00052a70 LW
        S.R22 = S.mem[(S.R9 + (0))] or 0
        -- 0x00052a74 LW
        S.R19 = S.mem[(S.R9 + (4))] or 0
        -- 0x00052a78 ADDI
        S.R9 = BitAnd((S.R9 + (8)), 0xFFFFFFFF)
        -- 0x00052a7c JAL
        S.pc = 0x52980
        return
end
EsoDoom.AotBlockInsnCounts[0x52a70] = 4

EsoDoom.AotBlocks[0x52a80] = function(S)
        -- 0x00052a80 LW
        S.R19 = S.mem[(S.R9 + (0))] or 0
        -- 0x00052a84 LW
        S.R18 = S.mem[(S.R9 + (4))] or 0
        -- 0x00052a88 ADDI
        S.R9 = BitAnd((S.R9 + (8)), 0xFFFFFFFF)
        -- 0x00052a8c JAL
        S.pc = 0x528bc
        return
end
EsoDoom.AotBlockInsnCounts[0x52a80] = 4

EsoDoom.AotBlocks[0x52a90] = function(S)
        -- 0x00052a90 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00052a94 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52a90] = 2

EsoDoom.AotBlocks[0x52a98] = function(S)
        -- 0x00052a98 ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00052a9c ADDI
        S.R23 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00052aa0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00052aa4 ADDI
        S.R24 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00052aa8 BEQ
        if S.R22 == S.R0 then S.pc = 0x52b24 else S.pc = 0x52aac end
        return
end
EsoDoom.AotBlockInsnCounts[0x52a98] = 5

EsoDoom.AotBlocks[0x52aac] = function(S)
        -- 0x00052aac BEQ
        if S.R10 == S.R0 then S.pc = 0x52b38 else S.pc = 0x52ab0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52aac] = 1

EsoDoom.AotBlocks[0x52ab0] = function(S)
        -- 0x00052ab0 ADDI
        S.R15 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00052ab4 ADDI
        S.R19 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00052ab8 BGEU
        if S.R15 >= S.R22 then S.pc = 0x52ac0 else S.pc = 0x52abc end
        return
end
EsoDoom.AotBlockInsnCounts[0x52ab0] = 3

EsoDoom.AotBlocks[0x52ab4] = function(S)
        -- 0x00052ab4 ADDI
        S.R19 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00052ab8 BGEU
        if S.R15 >= S.R22 then S.pc = 0x52ac0 else S.pc = 0x52abc end
        return
end
EsoDoom.AotBlockInsnCounts[0x52ab4] = 2

EsoDoom.AotBlocks[0x52abc] = function(S)
        -- 0x00052abc ADDI
        S.R19 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00052ac0 LW
        S.R13 = S.mem[(S.R8 + (20))] or 0
        -- 0x00052ac4 LW
        S.R18 = S.mem[(S.R8 + (8))] or 0
        -- 0x00052ac8 LW
        S.R10 = S.mem[(S.R8 + (0))] or 0
        -- 0x00052acc LW
        S.R15 = S.mem[(S.R8 + (16))] or 0
        -- 0x00052ad0 ADD
        S.R18 = BitAnd((S.R13 + S.R18), 0xFFFFFFFF)
        -- 0x00052ad4 BGEU
        if S.R15 >= S.R10 then S.pc = 0x52adc else S.pc = 0x52ad8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52abc] = 7

EsoDoom.AotBlocks[0x52ac0] = function(S)
        -- 0x00052ac0 LW
        S.R13 = S.mem[(S.R8 + (20))] or 0
        -- 0x00052ac4 LW
        S.R18 = S.mem[(S.R8 + (8))] or 0
        -- 0x00052ac8 LW
        S.R10 = S.mem[(S.R8 + (0))] or 0
        -- 0x00052acc LW
        S.R15 = S.mem[(S.R8 + (16))] or 0
        -- 0x00052ad0 ADD
        S.R18 = BitAnd((S.R13 + S.R18), 0xFFFFFFFF)
        -- 0x00052ad4 BGEU
        if S.R15 >= S.R10 then S.pc = 0x52adc else S.pc = 0x52ad8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52ac0] = 6

EsoDoom.AotBlocks[0x52ad8] = function(S)
        -- 0x00052ad8 BLT
        do local a = S.R18; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x52b58 else S.pc = 0x52adc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52ad8] = 1

EsoDoom.AotBlocks[0x52adc] = function(S)
        -- 0x00052adc BLT
        do local a = S.R19; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x52c7c else S.pc = 0x52ae0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52adc] = 1

EsoDoom.AotBlocks[0x52ae0] = function(S)
        -- 0x00052ae0 LW
        S.R15 = S.mem[(S.R8 + (36))] or 0
        -- 0x00052ae4 LW
        S.R11 = S.mem[(S.R8 + (28))] or 0
        -- 0x00052ae8 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00052aec ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00052af0 JALR
        do local t = S.R15 + (0); S.R1 = 0x52af4; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52ae0] = 5

EsoDoom.AotBlocks[0x52afc] = function(S)
        -- 0x00052afc SUB
        S.R23 = BitAnd((S.R23 - S.R18), 0xFFFFFFFF)
        -- 0x00052b00 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00052b04 BEQ
        if S.R23 == S.R0 then S.pc = 0x52c68 else S.pc = 0x52b08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52afc] = 3

EsoDoom.AotBlocks[0x52b08] = function(S)
        -- 0x00052b08 LW
        S.R15 = S.mem[(S.R20 + (8))] or 0
        -- 0x00052b0c SUB
        S.R15 = BitAnd((S.R15 - S.R18), 0xFFFFFFFF)
        -- 0x00052b10 SW
        S.mem[(S.R20 + (8))] = S.R15
        -- 0x00052b14 BEQ
        if S.R15 == S.R0 then S.pc = 0x52cec else S.pc = 0x52b18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52b08] = 4

EsoDoom.AotBlocks[0x52b18] = function(S)
        -- 0x00052b18 SUB
        S.R22 = BitAnd((S.R22 - S.R18), 0xFFFFFFFF)
        -- 0x00052b1c ADD
        S.R24 = BitAnd((S.R24 + S.R18), 0xFFFFFFFF)
        -- 0x00052b20 BNE
        if S.R22 ~= S.R0 then S.pc = 0x52aac else S.pc = 0x52b24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52b18] = 3

EsoDoom.AotBlocks[0x52b24] = function(S)
        -- 0x00052b24 LW
        S.R22 = S.mem[(S.R9 + (4))] or 0
        -- 0x00052b28 ADDI
        S.R15 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00052b2c ADDI
        S.R9 = BitAnd((S.R9 + (8)), 0xFFFFFFFF)
        -- 0x00052b30 BEQ
        if S.R22 == S.R0 then S.pc = 0x52b24 else S.pc = 0x52b34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52b24] = 4

EsoDoom.AotBlocks[0x52b34] = function(S)
        -- 0x00052b34 LW
        S.R24 = S.mem[(S.R15 + (0))] or 0
        -- 0x00052b38 ADDI
        S.R12 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00052b3c ADDI
        S.R11 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00052b40 ADDI
        S.R10 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00052b44 JAL
        S.R1 = 0x52b48
        S.pc = 0x53f30
        return
end
EsoDoom.AotBlockInsnCounts[0x52b34] = 5

EsoDoom.AotBlocks[0x52b38] = function(S)
        -- 0x00052b38 ADDI
        S.R12 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00052b3c ADDI
        S.R11 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00052b40 ADDI
        S.R10 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00052b44 JAL
        S.R1 = 0x52b48
        S.pc = 0x53f30
        return
end
EsoDoom.AotBlockInsnCounts[0x52b38] = 4

EsoDoom.AotBlocks[0x52b48] = function(S)
        -- 0x00052b48 BEQ
        if S.R10 == S.R0 then S.pc = 0x52ce0 else S.pc = 0x52b4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x52b48] = 1

EsoDoom.AotBlocks[0x52b4c] = function(S)
        -- 0x00052b4c ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00052b50 SUB
        S.R23 = BitAnd((S.R10 - S.R24), 0xFFFFFFFF)
        -- 0x00052b54 JAL
        S.pc = 0x52ab0
        return
end
EsoDoom.AotBlockInsnCounts[0x52b4c] = 3

EsoDoom.AotBlocks[0x52b58] = function(S)
        -- 0x00052b58 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00052b5c ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00052b60 JAL
        S.R1 = 0x52b64
        S.pc = 0x54780
        return
end
EsoDoom.AotBlockInsnCounts[0x52b58] = 3

EsoDoom.AotBlocks[0x52b64] = function(S)
        -- 0x00052b64 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x00052b68 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00052b6c ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00052b70 ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x00052b74 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x00052b78 JAL
        S.R1 = 0x52b7c
        S.pc = 0x51d70
        return
end
EsoDoom.AotBlockInsnCounts[0x52b64] = 6

EsoDoom.AotBlocks[0x52b7c] = function(S)
        -- 0x00052b7c BEQ
        if S.R10 == S.R0 then S.pc = 0x52afc else S.pc = 0x52b80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52b7c] = 1

EsoDoom.AotBlocks[0x52b80] = function(S)
        -- 0x00052b80 LH
        do local a = S.R8 + (12); local m = a % 4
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
        -- 0x00052b84 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00052b88 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x00052b8c LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00052b90 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00052b94 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00052b98 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00052b9c ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x40), 0xFFFFFFFF)
        -- 0x00052ba0 SH
        do local a = S.R8 + (12)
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
        -- 0x00052ba4 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00052ba8 JAL
        S.pc = 0x52914
        return
end
EsoDoom.AotBlockInsnCounts[0x52b80] = 11

EsoDoom.AotBlocks[0x52b8c] = function(S)
        -- 0x00052b8c LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00052b90 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00052b94 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00052b98 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00052b9c ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x40), 0xFFFFFFFF)
        -- 0x00052ba0 SH
        do local a = S.R8 + (12)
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
        -- 0x00052ba4 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00052ba8 JAL
        S.pc = 0x52914
        return
end
EsoDoom.AotBlockInsnCounts[0x52b8c] = 8

EsoDoom.AotBlocks[0x52ba4] = function(S)
        -- 0x00052ba4 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00052ba8 JAL
        S.pc = 0x52914
        return
end
EsoDoom.AotBlockInsnCounts[0x52ba4] = 2

EsoDoom.AotBlocks[0x52bac] = function(S)
        -- 0x00052bac LW
        S.R14 = S.mem[(S.R8 + (16))] or 0
        -- 0x00052bb0 BLTU
        if S.R14 < S.R15 then S.pc = 0x52c14 else S.pc = 0x52bb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52bac] = 2

EsoDoom.AotBlocks[0x52bb4] = function(S)
        -- 0x00052bb4 LW
        S.R11 = S.mem[(S.R8 + (20))] or 0
        -- 0x00052bb8 BLTU
        if S.R19 < S.R11 then S.pc = 0x52c14 else S.pc = 0x52bbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x52bb4] = 2

EsoDoom.AotBlocks[0x52bbc] = function(S)
        -- 0x00052bbc ADDI
        S.R18 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00052bc0 BGEU
        if S.R24 >= S.R19 then S.pc = 0x52bc8 else S.pc = 0x52bc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52bbc] = 2

EsoDoom.AotBlocks[0x52bc4] = function(S)
        -- 0x00052bc4 ADDI
        S.R18 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00052bc8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00052bcc JAL
        S.R1 = 0x52bd0
        S.pc = 0x634c4
        return
end
EsoDoom.AotBlockInsnCounts[0x52bc4] = 3

EsoDoom.AotBlocks[0x52bc8] = function(S)
        -- 0x00052bc8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00052bcc JAL
        S.R1 = 0x52bd0
        S.pc = 0x634c4
        return
end
EsoDoom.AotBlockInsnCounts[0x52bc8] = 2

EsoDoom.AotBlocks[0x52bd0] = function(S)
        -- 0x00052bd0 LW
        S.R15 = S.mem[(S.R8 + (36))] or 0
        -- 0x00052bd4 LW
        S.R11 = S.mem[(S.R8 + (28))] or 0
        -- 0x00052bd8 SUB
        S.R13 = BitAnd((S.R18 - S.R10), 0xFFFFFFFF)
        -- 0x00052bdc ADDI
        S.R12 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00052be0 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00052be4 JALR
        do local t = S.R15 + (0); S.R1 = 0x52be8; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52bd0] = 6

EsoDoom.AotBlocks[0x52bf0] = function(S)
        -- 0x00052bf0 LW
        S.R15 = S.mem[(S.R20 + (8))] or 0
        -- 0x00052bf4 SUB
        S.R19 = BitAnd((S.R19 - S.R18), 0xFFFFFFFF)
        -- 0x00052bf8 SUB
        S.R15 = BitAnd((S.R15 - S.R18), 0xFFFFFFFF)
        -- 0x00052bfc SW
        S.mem[(S.R20 + (8))] = S.R15
        -- 0x00052c00 BEQ
        if S.R15 == S.R0 then S.pc = 0x52cec else S.pc = 0x52c04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52bf0] = 5

EsoDoom.AotBlocks[0x52c04] = function(S)
        -- 0x00052c04 LH
        do local a = S.R8 + (12); local m = a % 4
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
        -- 0x00052c08 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x00052c0c ADD
        S.R22 = BitAnd((S.R22 + S.R18), 0xFFFFFFFF)
        -- 0x00052c10 JAL
        S.pc = 0x52980
        return
end
EsoDoom.AotBlockInsnCounts[0x52c04] = 4

EsoDoom.AotBlocks[0x52c14] = function(S)
        -- 0x00052c14 BGEU
        if S.R19 >= S.R18 then S.pc = 0x52c1c else S.pc = 0x52c18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52c14] = 1

EsoDoom.AotBlocks[0x52c18] = function(S)
        -- 0x00052c18 ADDI
        S.R18 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00052c1c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00052c20 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00052c24 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00052c28 JAL
        S.R1 = 0x52c2c
        S.pc = 0x54780
        return
end
EsoDoom.AotBlockInsnCounts[0x52c18] = 5

EsoDoom.AotBlocks[0x52c1c] = function(S)
        -- 0x00052c1c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00052c20 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00052c24 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00052c28 JAL
        S.R1 = 0x52c2c
        S.pc = 0x54780
        return
end
EsoDoom.AotBlockInsnCounts[0x52c1c] = 4

EsoDoom.AotBlocks[0x52c2c] = function(S)
        -- 0x00052c2c LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x00052c30 LW
        S.R14 = S.mem[(S.R8 + (8))] or 0
        -- 0x00052c34 ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x00052c38 SUB
        S.R14 = BitAnd((S.R14 - S.R18), 0xFFFFFFFF)
        -- 0x00052c3c SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x00052c40 SW
        S.mem[(S.R8 + (8))] = S.R14
        -- 0x00052c44 BNE
        if S.R14 ~= S.R0 then S.pc = 0x52bf0 else S.pc = 0x52c48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52c2c] = 7

EsoDoom.AotBlocks[0x52c48] = function(S)
        -- 0x00052c48 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00052c4c ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00052c50 JAL
        S.R1 = 0x52c54
        S.pc = 0x51d70
        return
end
EsoDoom.AotBlockInsnCounts[0x52c48] = 3

EsoDoom.AotBlocks[0x52c54] = function(S)
        -- 0x00052c54 BEQ
        if S.R10 == S.R0 then S.pc = 0x52bf0 else S.pc = 0x52c58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52c54] = 1

EsoDoom.AotBlocks[0x52c58] = function(S)
        -- 0x00052c58 JAL
        S.pc = 0x52b80
        return
end
EsoDoom.AotBlockInsnCounts[0x52c58] = 1

EsoDoom.AotBlocks[0x52c5c] = function(S)
        -- 0x00052c5c ADDI
        S.R18 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00052c60 ADDI
        S.R23 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00052c64 JAL
        S.pc = 0x52a38
        return
end
EsoDoom.AotBlockInsnCounts[0x52c5c] = 3

EsoDoom.AotBlocks[0x52c68] = function(S)
        -- 0x00052c68 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00052c6c ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00052c70 JAL
        S.R1 = 0x52c74
        S.pc = 0x51d70
        return
end
EsoDoom.AotBlockInsnCounts[0x52c68] = 3

EsoDoom.AotBlocks[0x52c74] = function(S)
        -- 0x00052c74 BEQ
        if S.R10 == S.R0 then S.pc = 0x52b08 else S.pc = 0x52c78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52c74] = 1

EsoDoom.AotBlocks[0x52c78] = function(S)
        -- 0x00052c78 JAL
        S.pc = 0x52b80
        return
end
EsoDoom.AotBlockInsnCounts[0x52c78] = 1

EsoDoom.AotBlocks[0x52c7c] = function(S)
        -- 0x00052c7c ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00052c80 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00052c84 JAL
        S.R1 = 0x52c88
        S.pc = 0x54780
        return
end
EsoDoom.AotBlockInsnCounts[0x52c7c] = 3

EsoDoom.AotBlocks[0x52c88] = function(S)
        -- 0x00052c88 LW
        S.R14 = S.mem[(S.R8 + (8))] or 0
        -- 0x00052c8c LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x00052c90 ADDI
        S.R18 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00052c94 SUB
        S.R14 = BitAnd((S.R14 - S.R19), 0xFFFFFFFF)
        -- 0x00052c98 ADD
        S.R15 = BitAnd((S.R15 + S.R19), 0xFFFFFFFF)
        -- 0x00052c9c SW
        S.mem[(S.R8 + (8))] = S.R14
        -- 0x00052ca0 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x00052ca4 JAL
        S.pc = 0x52afc
        return
end
EsoDoom.AotBlockInsnCounts[0x52c88] = 8

EsoDoom.AotBlocks[0x52ca8] = function(S)
        -- 0x00052ca8 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00052cac JAL
        S.R1 = 0x52cb0
        S.pc = 0x4c58c
        return
end
EsoDoom.AotBlockInsnCounts[0x52ca8] = 2

EsoDoom.AotBlocks[0x52cb0] = function(S)
        -- 0x00052cb0 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00052cb4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x52a18 else S.pc = 0x52cb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52cb0] = 2

EsoDoom.AotBlocks[0x52cb8] = function(S)
        -- 0x00052cb8 LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x00052cbc ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00052cc0 JAL
        S.R1 = 0x52cc4
        S.pc = 0x56658
        return
end
EsoDoom.AotBlockInsnCounts[0x52cb8] = 3

EsoDoom.AotBlocks[0x52cc4] = function(S)
        -- 0x00052cc4 LHU
        do local a = S.R8 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x00052cc8 ADDI
        S.R14 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x00052ccc LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00052cd0 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x00052cd4 SW
        S.mem[(S.R21 + (0))] = S.R14
        -- 0x00052cd8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xffffff7f)
        -- 0x00052cdc JAL
        S.pc = 0x52b8c
        return
end
EsoDoom.AotBlockInsnCounts[0x52cc4] = 7

EsoDoom.AotBlocks[0x52ce0] = function(S)
        -- 0x00052ce0 ADDI
        S.R15 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x00052ce4 ADDI
        S.R23 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00052ce8 JAL
        S.pc = 0x52ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x52ce0] = 3

EsoDoom.AotBlocks[0x52cec] = function(S)
        -- 0x00052cec LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00052cf0 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x00052cf4 JAL
        S.pc = 0x52900
        return
end
EsoDoom.AotBlockInsnCounts[0x52cec] = 3

EsoDoom.AotBlocks[0x52d00] = function(S)
        -- 0x00052d00 ADDI
        S.R15 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x00052d04 SW
        S.mem[(S.R21 + (0))] = S.R15
        -- 0x00052d08 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00052d0c LH
        do local a = S.R8 + (12); local m = a % 4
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
        -- 0x00052d10 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x00052d14 JAL
        S.pc = 0x52b8c
        return
end
EsoDoom.AotBlockInsnCounts[0x52d00] = 6

EsoDoom.AotBlocks[0x52d18] = function(S)
        -- 0x00052d18 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00052d1c SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00052d20 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00052d24 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00052d28 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00052d2c SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00052d30 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x00052d34 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00052d38 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00052d3c SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00052d40 ADDI
        S.R21 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00052d44 ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00052d48 ADDI
        S.R23 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00052d4c ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00052d50 ADDI
        S.R19 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00052d54 ADDI
        S.R18 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00052d58 LW
        S.R9 = S.mem[(S.R21 + (4))] or 0
        -- 0x00052d5c ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x00052d60 BLT
        do local a = S.R9; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x52d94 else S.pc = 0x52d64 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52d18] = 19

EsoDoom.AotBlocks[0x52d58] = function(S)
        -- 0x00052d58 LW
        S.R9 = S.mem[(S.R21 + (4))] or 0
        -- 0x00052d5c ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x00052d60 BLT
        do local a = S.R9; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x52d94 else S.pc = 0x52d64 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52d58] = 3

EsoDoom.AotBlocks[0x52d64] = function(S)
        -- 0x00052d64 LW
        S.R8 = S.mem[(S.R21 + (8))] or 0
        -- 0x00052d68 LHU
        do local a = S.R8 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x00052d6c BGEU
        if S.R19 >= S.R15 then S.pc = 0x52d88 else S.pc = 0x52d70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52d64] = 3

EsoDoom.AotBlocks[0x52d68] = function(S)
        -- 0x00052d68 LHU
        do local a = S.R8 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x00052d6c BGEU
        if S.R19 >= S.R15 then S.pc = 0x52d88 else S.pc = 0x52d70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52d68] = 2

EsoDoom.AotBlocks[0x52d70] = function(S)
        -- 0x00052d70 LH
        do local a = S.R8 + (14); local m = a % 4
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
        -- 0x00052d74 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00052d78 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00052d7c BEQ
        if S.R15 == S.R18 then S.pc = 0x52d88 else S.pc = 0x52d80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52d70] = 4

EsoDoom.AotBlocks[0x52d80] = function(S)
        -- 0x00052d80 JALR
        do local t = S.R23 + (0); S.R1 = 0x52d84; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52d80] = 1

EsoDoom.AotBlocks[0x52d88] = function(S)
        -- 0x00052d88 ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x00052d8c ADDI
        S.R8 = BitAnd((S.R8 + (104)), 0xFFFFFFFF)
        -- 0x00052d90 BNE
        if S.R9 ~= S.R18 then S.pc = 0x52d68 else S.pc = 0x52d94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52d88] = 3

EsoDoom.AotBlocks[0x52d94] = function(S)
        -- 0x00052d94 LW
        S.R21 = S.mem[(S.R21 + (0))] or 0
        -- 0x00052d98 BNE
        if S.R21 ~= S.R0 then S.pc = 0x52d58 else S.pc = 0x52d9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x52d94] = 2

EsoDoom.AotBlocks[0x52d9c] = function(S)
        -- 0x00052d9c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00052da0 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00052da4 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00052da8 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00052dac LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00052db0 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00052db4 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00052db8 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00052dbc ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00052dc0 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00052dc4 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00052dc8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52d9c] = 12

EsoDoom.AotBlocks[0x52dcc] = function(S)
        -- 0x00052dcc ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x00052dd0 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x00052dd4 SW
        S.mem[(S.R2 + (28))] = S.R11
        -- 0x00052dd8 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00052ddc ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00052de0 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00052de4 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x00052de8 SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x00052dec SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x00052df0 ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00052df4 ADDI
        S.R19 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00052df8 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x00052dfc ADDI
        S.R18 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00052e00 JAL
        S.R1 = 0x52e04
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x52dcc] = 14

EsoDoom.AotBlocks[0x52e04] = function(S)
        -- 0x00052e04 ADDI
        S.R14 = BitAnd((S.R2 + (28)), 0xFFFFFFFF)
        -- 0x00052e08 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00052e0c SW
        S.mem[(S.R2 + (32))] = S.R10
        -- 0x00052e10 SW
        S.mem[(S.R2 + (44))] = S.R10
        -- 0x00052e14 SW
        S.mem[(S.R2 + (36))] = S.R14
        -- 0x00052e18 SW
        S.mem[(S.R2 + (40))] = S.R15
        -- 0x00052e1c ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00052e20 BEQ
        if S.R9 == S.R0 then S.pc = 0x52e2c else S.pc = 0x52e24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52e04] = 8

EsoDoom.AotBlocks[0x52e24] = function(S)
        -- 0x00052e24 LW
        S.R15 = S.mem[(S.R9 + (52))] or 0
        -- 0x00052e28 BEQ
        if S.R15 == S.R0 then S.pc = 0x52f90 else S.pc = 0x52e2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x52e24] = 2

EsoDoom.AotBlocks[0x52e2c] = function(S)
        -- 0x00052e2c LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x00052e30 LH
        do local a = S.R8 + (12); local m = a % 4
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
        -- 0x00052e34 ANDI
        S.R12 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00052e38 BEQ
        if S.R12 == S.R0 then S.pc = 0x52e9c else S.pc = 0x52e3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x52e2c] = 4

EsoDoom.AotBlocks[0x52e3c] = function(S)
        -- 0x00052e3c SLLI
        S.R12 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x00052e40 BLT
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x52f24 else S.pc = 0x52e44 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52e3c] = 2

EsoDoom.AotBlocks[0x52e44] = function(S)
        -- 0x00052e44 LUI
        S.R12 = 0xffffe000
        -- 0x00052e48 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00052e4c LUI
        S.R11 = 0x2000
        -- 0x00052e50 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R12)
        -- 0x00052e54 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R11), 0xFFFFFFFF)
        -- 0x00052e58 SW
        S.mem[(S.R8 + (100))] = S.R15
        -- 0x00052e5c SH
        do local a = S.R8 + (12)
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
        -- 0x00052e60 SLLI
        S.R14 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x00052e64 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x52eb4 else S.pc = 0x52e68 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52e44] = 9

EsoDoom.AotBlocks[0x52e60] = function(S)
        -- 0x00052e60 SLLI
        S.R14 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x00052e64 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x52eb4 else S.pc = 0x52e68 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52e60] = 2

EsoDoom.AotBlocks[0x52e68] = function(S)
        -- 0x00052e68 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00052e6c BNE
        if S.R15 ~= S.R0 then S.pc = 0x52e7c else S.pc = 0x52e70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52e68] = 2

EsoDoom.AotBlocks[0x52e70] = function(S)
        -- 0x00052e70 LHU
        do local a = S.R8 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x00052e74 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x00052e78 BEQ
        if S.R15 == S.R0 then S.pc = 0x52f54 else S.pc = 0x52e7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x52e70] = 3

EsoDoom.AotBlocks[0x52e7c] = function(S)
        -- 0x00052e7c LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00052e80 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x00052e84 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x00052e88 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x00052e8c LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x00052e90 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00052e94 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00052e98 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52e7c] = 8

EsoDoom.AotBlocks[0x52e9c] = function(S)
        -- 0x00052e9c ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x200)
        -- 0x00052ea0 BEQ
        if S.R12 == S.R0 then S.pc = 0x52f30 else S.pc = 0x52ea4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52e9c] = 2

EsoDoom.AotBlocks[0x52ea4] = function(S)
        -- 0x00052ea4 SLLI
        S.R12 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x00052ea8 BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x52e44 else S.pc = 0x52eac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52ea4] = 2

EsoDoom.AotBlocks[0x52eac] = function(S)
        -- 0x00052eac SLLI
        S.R14 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x00052eb0 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x52e70 else S.pc = 0x52eb4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52eac] = 2

EsoDoom.AotBlocks[0x52eb4] = function(S)
        -- 0x00052eb4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00052eb8 ADDI
        S.R12 = BitAnd((S.R2 + (36)), 0xFFFFFFFF)
        -- 0x00052ebc ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00052ec0 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00052ec4 JAL
        S.R1 = 0x52ec8
        S.pc = 0x52854
        return
end
EsoDoom.AotBlockInsnCounts[0x52eb4] = 5

EsoDoom.AotBlocks[0x52ec8] = function(S)
        -- 0x00052ec8 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x00052ecc LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00052ed0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00052ed4 BEQ
        if S.R10 == S.R0 then S.pc = 0x52f60 else S.pc = 0x52ed8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52ec8] = 4

EsoDoom.AotBlocks[0x52ed8] = function(S)
        -- 0x00052ed8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x52ef8 else S.pc = 0x52edc end
        return
end
EsoDoom.AotBlockInsnCounts[0x52ed8] = 1

EsoDoom.AotBlocks[0x52edc] = function(S)
        -- 0x00052edc LHU
        do local a = S.R8 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x00052ee0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x00052ee4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x52ef8 else S.pc = 0x52ee8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52edc] = 3

EsoDoom.AotBlocks[0x52ee8] = function(S)
        -- 0x00052ee8 LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x00052eec SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00052ef0 JAL
        S.R1 = 0x52ef4
        S.pc = 0x54768
        return
end
EsoDoom.AotBlockInsnCounts[0x52ee8] = 3

EsoDoom.AotBlocks[0x52ef4] = function(S)
        -- 0x00052ef4 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00052ef8 LW
        S.R10 = S.mem[(S.R2 + (44))] or 0
        -- 0x00052efc ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00052f00 SUB
        S.R10 = BitAnd((S.R13 - S.R10), 0xFFFFFFFF)
        -- 0x00052f04 JAL
        S.R1 = 0x52f08
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x52ef4] = 5

EsoDoom.AotBlocks[0x52ef8] = function(S)
        -- 0x00052ef8 LW
        S.R10 = S.mem[(S.R2 + (44))] or 0
        -- 0x00052efc ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00052f00 SUB
        S.R10 = BitAnd((S.R13 - S.R10), 0xFFFFFFFF)
        -- 0x00052f04 JAL
        S.R1 = 0x52f08
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x52ef8] = 4

EsoDoom.AotBlocks[0x52f08] = function(S)
        -- 0x00052f08 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00052f0c LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x00052f10 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x00052f14 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x00052f18 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x00052f1c ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00052f20 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52f08] = 7

EsoDoom.AotBlocks[0x52f24] = function(S)
        -- 0x00052f24 SLLI
        S.R14 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x00052f28 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x52e7c else S.pc = 0x52f2c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52f24] = 2

EsoDoom.AotBlocks[0x52f2c] = function(S)
        -- 0x00052f2c JAL
        S.pc = 0x52eb4
        return
end
EsoDoom.AotBlockInsnCounts[0x52f2c] = 1

EsoDoom.AotBlocks[0x52f30] = function(S)
        -- 0x00052f30 LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x00052f34 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00052f38 JAL
        S.R1 = 0x52f3c
        S.pc = 0x54764
        return
end
EsoDoom.AotBlockInsnCounts[0x52f30] = 3

EsoDoom.AotBlocks[0x52f3c] = function(S)
        -- 0x00052f3c LH
        do local a = S.R8 + (12); local m = a % 4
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
        -- 0x00052f40 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x00052f44 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00052f48 SLLI
        S.R12 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x00052f4c BLT
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x52e60 else S.pc = 0x52f50 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52f3c] = 5

EsoDoom.AotBlocks[0x52f50] = function(S)
        -- 0x00052f50 JAL
        S.pc = 0x52e44
        return
end
EsoDoom.AotBlockInsnCounts[0x52f50] = 1

EsoDoom.AotBlocks[0x52f54] = function(S)
        -- 0x00052f54 LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x00052f58 JAL
        S.R1 = 0x52f5c
        S.pc = 0x54768
        return
end
EsoDoom.AotBlockInsnCounts[0x52f54] = 2

EsoDoom.AotBlocks[0x52f5c] = function(S)
        -- 0x00052f5c JAL
        S.pc = 0x52e7c
        return
end
EsoDoom.AotBlockInsnCounts[0x52f5c] = 1

EsoDoom.AotBlocks[0x52f60] = function(S)
        -- 0x00052f60 BNE
        if S.R15 ~= S.R0 then S.pc = 0x52f70 else S.pc = 0x52f64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52f60] = 1

EsoDoom.AotBlocks[0x52f64] = function(S)
        -- 0x00052f64 LHU
        do local a = S.R8 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x00052f68 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x00052f6c BEQ
        if S.R15 == S.R0 then S.pc = 0x52fa4 else S.pc = 0x52f70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52f64] = 3

EsoDoom.AotBlocks[0x52f70] = function(S)
        -- 0x00052f70 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00052f74 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00052f78 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x00052f7c LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x00052f80 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x00052f84 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x00052f88 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00052f8c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52f70] = 8

EsoDoom.AotBlocks[0x52f74] = function(S)
        -- 0x00052f74 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00052f78 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x00052f7c LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x00052f80 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x00052f84 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x00052f88 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00052f8c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52f74] = 7

EsoDoom.AotBlocks[0x52f90] = function(S)
        -- 0x00052f90 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00052f94 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00052f98 JAL
        S.R1 = 0x52f9c
        S.pc = 0x52280
        return
end
EsoDoom.AotBlockInsnCounts[0x52f90] = 3

EsoDoom.AotBlocks[0x52f9c] = function(S)
        -- 0x00052f9c LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00052fa0 JAL
        S.pc = 0x52e2c
        return
end
EsoDoom.AotBlockInsnCounts[0x52f9c] = 2

EsoDoom.AotBlocks[0x52fa4] = function(S)
        -- 0x00052fa4 LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x00052fa8 JAL
        S.R1 = 0x52fac
        S.pc = 0x54768
        return
end
EsoDoom.AotBlockInsnCounts[0x52fa4] = 2

EsoDoom.AotBlocks[0x52fac] = function(S)
        -- 0x00052fac ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00052fb0 JAL
        S.pc = 0x52f74
        return
end
EsoDoom.AotBlockInsnCounts[0x52fac] = 2

EsoDoom.AotBlocks[0x52fb4] = function(S)
        -- 0x00052fb4 ADDI
        S.R17 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00052fb8 LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00052fbc ADDI
        S.R14 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00052fc0 ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00052fc4 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00052fc8 ADDI
        S.R11 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00052fcc JAL
        S.pc = 0x52dcc
        return
end
EsoDoom.AotBlockInsnCounts[0x52fb4] = 7

EsoDoom.AotBlocks[0x52fd0] = function(S)
        -- 0x00052fd0 LW
        S.R6 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00052fd4 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x00052fd8 SW
        S.mem[(S.R2 + (40))] = S.R12
        -- 0x00052fdc SW
        S.mem[(S.R2 + (44))] = S.R13
        -- 0x00052fe0 SW
        S.mem[(S.R2 + (36))] = S.R11
        -- 0x00052fe4 SW
        S.mem[(S.R2 + (48))] = S.R14
        -- 0x00052fe8 SW
        S.mem[(S.R2 + (52))] = S.R15
        -- 0x00052fec SW
        S.mem[(S.R2 + (56))] = S.R16
        -- 0x00052ff0 SW
        S.mem[(S.R2 + (60))] = S.R17
        -- 0x00052ff4 LW
        S.R11 = S.mem[(S.R6 + (8))] or 0
        -- 0x00052ff8 ADDI
        S.R13 = BitAnd((S.R2 + (36)), 0xFFFFFFFF)
        -- 0x00052ffc ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00053000 ADDI
        S.R10 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x00053004 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00053008 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x0005300c JAL
        S.R1 = 0x53010
        S.pc = 0x4e5e0
        return
end
EsoDoom.AotBlockInsnCounts[0x52fd0] = 16

EsoDoom.AotBlocks[0x53010] = function(S)
        -- 0x00053010 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00053014 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00053018 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53010] = 3

EsoDoom.AotBlocks[0x5301c] = function(S)
        -- 0x0005301c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00053020 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00053024 LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x00053028 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005302c JAL
        S.pc = 0x5dd94
        return
end
EsoDoom.AotBlockInsnCounts[0x5301c] = 5

EsoDoom.AotBlocks[0x53030] = function(S)
        -- 0x00053030 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00053034 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00053038 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005303c ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00053040 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00053044 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00053048 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005304c JAL
        S.R1 = 0x53050
        S.pc = 0x54aac
        return
end
EsoDoom.AotBlockInsnCounts[0x53030] = 8

EsoDoom.AotBlocks[0x53050] = function(S)
        -- 0x00053050 LW
        S.R15 = S.mem[(S.R9 + (52))] or 0
        -- 0x00053054 ADDI
        S.R16 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00053058 AUIPC
        S.R11 = 0x64058
        -- 0x0005305c ADDI
        S.R11 = BitAnd((S.R11 + (1076)), 0xFFFFFFFF)
        -- 0x00053060 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00053064 ADDI
        S.R13 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00053068 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0005306c SW
        S.mem[(S.R2 + (16))] = S.R8
        -- 0x00053070 SW
        S.mem[(S.R2 + (20))] = S.R10
        -- 0x00053074 SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x00053078 SW
        S.mem[(S.R2 + (24))] = S.R11
        -- 0x0005307c SW
        S.mem[(S.R2 + (28))] = S.R12
        -- 0x00053080 SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x00053084 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00053088 LW
        S.R8 = S.mem[(S.R9 + (8))] or 0
        -- 0x0005308c BEQ
        if S.R15 == S.R0 then S.pc = 0x53184 else S.pc = 0x53090 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53050] = 16

EsoDoom.AotBlocks[0x53090] = function(S)
        -- 0x00053090 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x00053094 LH
        do local a = S.R8 + (12); local m = a % 4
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
        -- 0x00053098 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0005309c BEQ
        if S.R13 == S.R0 then S.pc = 0x53118 else S.pc = 0x530a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53090] = 4

EsoDoom.AotBlocks[0x530a0] = function(S)
        -- 0x000530a0 SLLI
        S.R13 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x000530a4 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x53138 else S.pc = 0x530a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x530a0] = 2

EsoDoom.AotBlocks[0x530a8] = function(S)
        -- 0x000530a8 LUI
        S.R13 = 0xffffe000
        -- 0x000530ac ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x000530b0 LUI
        S.R12 = 0x2000
        -- 0x000530b4 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R13)
        -- 0x000530b8 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x000530bc SW
        S.mem[(S.R8 + (100))] = S.R15
        -- 0x000530c0 SH
        do local a = S.R8 + (12)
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
        -- 0x000530c4 SLLI
        S.R14 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x000530c8 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x53190 else S.pc = 0x530cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x530a8] = 9

EsoDoom.AotBlocks[0x530c4] = function(S)
        -- 0x000530c4 SLLI
        S.R14 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x000530c8 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x53190 else S.pc = 0x530cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x530c4] = 2

EsoDoom.AotBlocks[0x530cc] = function(S)
        -- 0x000530cc ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000530d0 ADDI
        S.R12 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x000530d4 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000530d8 JAL
        S.R1 = 0x530dc
        S.pc = 0x52854
        return
end
EsoDoom.AotBlockInsnCounts[0x530cc] = 4

EsoDoom.AotBlocks[0x530dc] = function(S)
        -- 0x000530dc SLTU
        S.R14 = (S.R0 < S.R10) and 1 or 0
        -- 0x000530e0 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x000530e4 SUB
        S.R14 = BitAnd((S.R0 - S.R14), 0xFFFFFFFF)
        -- 0x000530e8 ORI
        S.R9 = BitAnd(EsoDoom.BitOr(S.R14, 0xa), 0xFFFFFFFF)
        -- 0x000530ec ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x000530f0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x53100 else S.pc = 0x530f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x530dc] = 6

EsoDoom.AotBlocks[0x530ec] = function(S)
        -- 0x000530ec ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x000530f0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x53100 else S.pc = 0x530f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x530ec] = 2

EsoDoom.AotBlocks[0x530f4] = function(S)
        -- 0x000530f4 LHU
        do local a = S.R8 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x000530f8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x000530fc BEQ
        if S.R15 == S.R0 then S.pc = 0x53148 else S.pc = 0x53100 end
        return
end
EsoDoom.AotBlockInsnCounts[0x530f4] = 3

EsoDoom.AotBlocks[0x53100] = function(S)
        -- 0x00053100 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00053104 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00053108 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005310c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00053110 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00053114 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53100] = 6

EsoDoom.AotBlocks[0x53118] = function(S)
        -- 0x00053118 ANDI
        S.R13 = EsoDoom.BitAnd(S.R14, 0x200)
        -- 0x0005311c BEQ
        if S.R13 == S.R0 then S.pc = 0x53168 else S.pc = 0x53120 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53118] = 2

EsoDoom.AotBlocks[0x53120] = function(S)
        -- 0x00053120 SLLI
        S.R13 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x00053124 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x530a8 else S.pc = 0x53128 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x53120] = 2

EsoDoom.AotBlocks[0x53128] = function(S)
        -- 0x00053128 SLLI
        S.R14 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x0005312c BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x530cc else S.pc = 0x53130 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x53128] = 2

EsoDoom.AotBlocks[0x53130] = function(S)
        -- 0x00053130 ADDI
        S.R9 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00053134 JAL
        S.pc = 0x530f4
        return
end
EsoDoom.AotBlockInsnCounts[0x53130] = 2

EsoDoom.AotBlocks[0x53138] = function(S)
        -- 0x00053138 SLLI
        S.R14 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x0005313c BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x530cc else S.pc = 0x53140 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x53138] = 2

EsoDoom.AotBlocks[0x53140] = function(S)
        -- 0x00053140 ADDI
        S.R9 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00053144 JAL
        S.pc = 0x53100
        return
end
EsoDoom.AotBlockInsnCounts[0x53140] = 2

EsoDoom.AotBlocks[0x53148] = function(S)
        -- 0x00053148 LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x0005314c JAL
        S.R1 = 0x53150
        S.pc = 0x54768
        return
end
EsoDoom.AotBlockInsnCounts[0x53148] = 2

EsoDoom.AotBlocks[0x53150] = function(S)
        -- 0x00053150 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00053154 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00053158 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005315c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00053160 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00053164 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53150] = 6

EsoDoom.AotBlocks[0x53168] = function(S)
        -- 0x00053168 LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x0005316c JAL
        S.R1 = 0x53170
        S.pc = 0x54764
        return
end
EsoDoom.AotBlockInsnCounts[0x53168] = 2

EsoDoom.AotBlocks[0x53170] = function(S)
        -- 0x00053170 LH
        do local a = S.R8 + (12); local m = a % 4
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
        -- 0x00053174 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x00053178 SLLI
        S.R13 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x0005317c BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x530c4 else S.pc = 0x53180 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x53170] = 4

EsoDoom.AotBlocks[0x53180] = function(S)
        -- 0x00053180 JAL
        S.pc = 0x530a8
        return
end
EsoDoom.AotBlockInsnCounts[0x53180] = 1

EsoDoom.AotBlocks[0x53184] = function(S)
        -- 0x00053184 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00053188 JAL
        S.R1 = 0x5318c
        S.pc = 0x52280
        return
end
EsoDoom.AotBlockInsnCounts[0x53184] = 2

EsoDoom.AotBlocks[0x5318c] = function(S)
        -- 0x0005318c JAL
        S.pc = 0x53090
        return
end
EsoDoom.AotBlockInsnCounts[0x5318c] = 1

EsoDoom.AotBlocks[0x53190] = function(S)
        -- 0x00053190 ADDI
        S.R9 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00053194 JAL
        S.pc = 0x530ec
        return
end
EsoDoom.AotBlockInsnCounts[0x53190] = 2

EsoDoom.AotBlocks[0x53198] = function(S)
        -- 0x00053198 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005319c LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000531a0 JAL
        S.pc = 0x53030
        return
end
EsoDoom.AotBlockInsnCounts[0x53198] = 3

EsoDoom.AotBlocks[0x531a4] = function(S)
        -- 0x000531a4 LHU
        do local a = S.R11 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x000531a8 ADDI
        S.R14 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000531ac AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x000531b0 BEQ
        if S.R15 == S.R14 then S.pc = 0x531bc else S.pc = 0x531b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x531a4] = 4

EsoDoom.AotBlocks[0x531b4] = function(S)
        -- 0x000531b4 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000531b8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x531b4] = 2

EsoDoom.AotBlocks[0x531bc] = function(S)
        -- 0x000531bc LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000531c0 JAL
        S.pc = 0x51d70
        return
end
EsoDoom.AotBlockInsnCounts[0x531bc] = 2

EsoDoom.AotBlocks[0x531c4] = function(S)
        -- 0x000531c4 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000531c8 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x000531cc SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x000531d0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000531d4 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000531d8 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000531dc BEQ
        if S.R10 == S.R0 then S.pc = 0x531e8 else S.pc = 0x531e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x531c4] = 7

EsoDoom.AotBlocks[0x531e0] = function(S)
        -- 0x000531e0 LW
        S.R15 = S.mem[(S.R10 + (52))] or 0
        -- 0x000531e4 BEQ
        if S.R15 == S.R0 then S.pc = 0x5331c else S.pc = 0x531e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x531e0] = 2

EsoDoom.AotBlocks[0x531e8] = function(S)
        -- 0x000531e8 LH
        do local a = S.R8 + (12); local m = a % 4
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
        -- 0x000531ec SW
        S.mem[(S.R8 + (4))] = S.R0
        -- 0x000531f0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x20)
        -- 0x000531f4 BNE
        if S.R14 ~= S.R0 then S.pc = 0x53334 else S.pc = 0x531f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x531e8] = 4

EsoDoom.AotBlocks[0x531f8] = function(S)
        -- 0x000531f8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x000531fc BNE
        if S.R14 ~= S.R0 then S.pc = 0x53268 else S.pc = 0x53200 end
        return
end
EsoDoom.AotBlockInsnCounts[0x531f8] = 2

EsoDoom.AotBlocks[0x53200] = function(S)
        -- 0x00053200 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x10)
        -- 0x00053204 BEQ
        if S.R14 == S.R0 then S.pc = 0x5333c else S.pc = 0x53208 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53200] = 2

EsoDoom.AotBlocks[0x53208] = function(S)
        -- 0x00053208 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x8)
        -- 0x0005320c BNE
        if S.R14 ~= S.R0 then S.pc = 0x532e8 else S.pc = 0x53210 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53208] = 2

EsoDoom.AotBlocks[0x53210] = function(S)
        -- 0x00053210 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x4), 0xFFFFFFFF)
        -- 0x00053214 SH
        do local a = S.R8 + (12)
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
        -- 0x00053218 LW
        S.R15 = S.mem[(S.R8 + (16))] or 0
        -- 0x0005321c BEQ
        if S.R15 == S.R0 then S.pc = 0x5330c else S.pc = 0x53220 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53210] = 4

EsoDoom.AotBlocks[0x53218] = function(S)
        -- 0x00053218 LW
        S.R15 = S.mem[(S.R8 + (16))] or 0
        -- 0x0005321c BEQ
        if S.R15 == S.R0 then S.pc = 0x5330c else S.pc = 0x53220 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53218] = 2

EsoDoom.AotBlocks[0x53220] = function(S)
        -- 0x00053220 LH
        do local a = S.R8 + (12); local m = a % 4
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
        -- 0x00053224 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x3)
        -- 0x00053228 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5329c else S.pc = 0x5322c end
        return
end
EsoDoom.AotBlockInsnCounts[0x53220] = 3

EsoDoom.AotBlocks[0x5322c] = function(S)
        -- 0x0005322c LW
        S.R12 = S.mem[(S.R8 + (16))] or 0
        -- 0x00053230 LW
        S.R15 = S.mem[(S.R8 + (32))] or 0
        -- 0x00053234 LW
        S.R13 = S.mem[(S.R8 + (20))] or 0
        -- 0x00053238 LW
        S.R11 = S.mem[(S.R8 + (28))] or 0
        -- 0x0005323c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00053240 SW
        S.mem[(S.R8 + (0))] = S.R12
        -- 0x00053244 JALR
        do local t = S.R15 + (0); S.R1 = 0x53248; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5322c] = 7

EsoDoom.AotBlocks[0x53240] = function(S)
        -- 0x00053240 SW
        S.mem[(S.R8 + (0))] = S.R12
        -- 0x00053244 JALR
        do local t = S.R15 + (0); S.R1 = 0x53248; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53240] = 2

EsoDoom.AotBlocks[0x53250] = function(S)
        -- 0x00053250 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00053254 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00053258 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0005325c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00053260 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00053264 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53250] = 6

EsoDoom.AotBlocks[0x53254] = function(S)
        -- 0x00053254 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00053258 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0005325c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00053260 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00053264 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53254] = 5

EsoDoom.AotBlocks[0x53268] = function(S)
        -- 0x00053268 LW
        S.R11 = S.mem[(S.R8 + (48))] or 0
        -- 0x0005326c BEQ
        if S.R11 == S.R0 then S.pc = 0x53218 else S.pc = 0x53270 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53268] = 2

EsoDoom.AotBlocks[0x53270] = function(S)
        -- 0x00053270 ADDI
        S.R15 = BitAnd((S.R8 + (64)), 0xFFFFFFFF)
        -- 0x00053274 BEQ
        if S.R11 == S.R15 then S.pc = 0x53280 else S.pc = 0x53278 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53270] = 2

EsoDoom.AotBlocks[0x53278] = function(S)
        -- 0x00053278 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005327c JAL
        S.R1 = 0x53280
        S.pc = 0x56658
        return
end
EsoDoom.AotBlockInsnCounts[0x53278] = 2

EsoDoom.AotBlocks[0x53280] = function(S)
        -- 0x00053280 LW
        S.R15 = S.mem[(S.R8 + (60))] or 0
        -- 0x00053284 SW
        S.mem[(S.R8 + (48))] = S.R0
        -- 0x00053288 SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x0005328c BEQ
        if S.R15 == S.R0 then S.pc = 0x53218 else S.pc = 0x53290 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53280] = 4

EsoDoom.AotBlocks[0x53290] = function(S)
        -- 0x00053290 LW
        S.R15 = S.mem[(S.R8 + (56))] or 0
        -- 0x00053294 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x00053298 JAL
        S.pc = 0x53250
        return
end
EsoDoom.AotBlockInsnCounts[0x53290] = 3

EsoDoom.AotBlocks[0x5329c] = function(S)
        -- 0x0005329c ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000532a0 SH
        do local a = S.R8 + (12)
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
        -- 0x000532a4 AUIPC
        S.R12 = 0x4912a4
        -- 0x000532a8 ADDI
        S.R12 = BitAnd((S.R12 + (-208)), 0xFFFFFFFF)
        -- 0x000532ac AUIPC
        S.R11 = 0x532ac
        -- 0x000532b0 ADDI
        S.R11 = BitAnd((S.R11 + (-264)), 0xFFFFFFFF)
        -- 0x000532b4 AUIPC
        S.R10 = 0x4912b4
        -- 0x000532b8 ADDI
        S.R10 = BitAnd((S.R10 + (156)), 0xFFFFFFFF)
        -- 0x000532bc SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000532c0 JAL
        S.R1 = 0x532c4
        S.pc = 0x52d18
        return
end
EsoDoom.AotBlockInsnCounts[0x5329c] = 10

EsoDoom.AotBlocks[0x532c4] = function(S)
        -- 0x000532c4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000532c8 ADDI
        S.R14 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000532cc SH
        do local a = S.R8 + (12)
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
        -- 0x000532d0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x9)
        -- 0x000532d4 BNE
        if S.R15 ~= S.R14 then S.pc = 0x5322c else S.pc = 0x532d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x532c4] = 5

EsoDoom.AotBlocks[0x532d8] = function(S)
        -- 0x000532d8 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000532dc ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000532e0 JAL
        S.R1 = 0x532e4
        S.pc = 0x51b14
        return
end
EsoDoom.AotBlockInsnCounts[0x532d8] = 3

EsoDoom.AotBlocks[0x532e4] = function(S)
        -- 0x000532e4 JAL
        S.pc = 0x5322c
        return
end
EsoDoom.AotBlockInsnCounts[0x532e4] = 1

EsoDoom.AotBlocks[0x532e8] = function(S)
        -- 0x000532e8 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000532ec ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000532f0 JAL
        S.R1 = 0x532f4
        S.pc = 0x51d70
        return
end
EsoDoom.AotBlockInsnCounts[0x532e8] = 3

EsoDoom.AotBlocks[0x532f4] = function(S)
        -- 0x000532f4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x53334 else S.pc = 0x532f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x532f4] = 1

EsoDoom.AotBlocks[0x532f8] = function(S)
        -- 0x000532f8 LHU
        do local a = S.R8 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x000532fc SW
        S.mem[(S.R8 + (8))] = S.R0
        -- 0x00053300 SW
        S.mem[(S.R8 + (24))] = S.R0
        -- 0x00053304 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffff7)
        -- 0x00053308 JAL
        S.pc = 0x53210
        return
end
EsoDoom.AotBlockInsnCounts[0x532f8] = 5

EsoDoom.AotBlocks[0x5330c] = function(S)
        -- 0x0005330c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00053310 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00053314 JAL
        S.R1 = 0x53318
        S.pc = 0x5dc1c
        return
end
EsoDoom.AotBlockInsnCounts[0x5330c] = 3

EsoDoom.AotBlocks[0x53318] = function(S)
        -- 0x00053318 JAL
        S.pc = 0x53220
        return
end
EsoDoom.AotBlockInsnCounts[0x53318] = 1

EsoDoom.AotBlocks[0x5331c] = function(S)
        -- 0x0005331c JAL
        S.R1 = 0x53320
        S.pc = 0x52280
        return
end
EsoDoom.AotBlockInsnCounts[0x5331c] = 1

EsoDoom.AotBlocks[0x53320] = function(S)
        -- 0x00053320 JAL
        S.pc = 0x531e8
        return
end
EsoDoom.AotBlockInsnCounts[0x53320] = 1

EsoDoom.AotBlocks[0x53334] = function(S)
        -- 0x00053334 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00053338 JAL
        S.pc = 0x53254
        return
end
EsoDoom.AotBlockInsnCounts[0x53334] = 2

EsoDoom.AotBlocks[0x5333c] = function(S)
        -- 0x0005333c ADDI
        S.R14 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00053340 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x40), 0xFFFFFFFF)
        -- 0x00053344 SW
        S.mem[(S.R9 + (0))] = S.R14
        -- 0x00053348 SH
        do local a = S.R8 + (12)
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
        -- 0x0005334c ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00053350 JAL
        S.pc = 0x53254
        return
end
EsoDoom.AotBlockInsnCounts[0x5333c] = 6

EsoDoom.AotBlocks[0x53368] = function(S)
        -- 0x00053368 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005336c LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00053370 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00053374 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00053378 JAL
        S.R1 = 0x5337c
        S.pc = 0x545b4
        return
end
EsoDoom.AotBlockInsnCounts[0x53368] = 5

EsoDoom.AotBlocks[0x5337c] = function(S)
        -- 0x0005337c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00053380 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00053384 SLTIU
        S.R10 = (S.R10 < 0x1) and 1 or 0
        -- 0x00053388 SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x0005338c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00053390 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5337c] = 6

EsoDoom.AotBlocks[0x53394] = function(S)
        -- 0x00053394 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00053398 LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0005339c ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000533a0 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000533a4 JAL
        S.pc = 0x5451c
        return
end
EsoDoom.AotBlockInsnCounts[0x53394] = 5

EsoDoom.AotBlocks[0x533a8] = function(S)
        -- 0x000533a8 ADDI
        S.R2 = BitAnd((S.R2 + (-160)), 0xFFFFFFFF)
        -- 0x000533ac SW
        S.mem[(S.R2 + (116))] = S.R9
        -- 0x000533b0 SW
        S.mem[(S.R2 + (124))] = S.R1
        -- 0x000533b4 SW
        S.mem[(S.R2 + (140))] = S.R13
        -- 0x000533b8 SW
        S.mem[(S.R2 + (144))] = S.R14
        -- 0x000533bc SW
        S.mem[(S.R2 + (148))] = S.R15
        -- 0x000533c0 SW
        S.mem[(S.R2 + (152))] = S.R16
        -- 0x000533c4 SW
        S.mem[(S.R2 + (156))] = S.R17
        -- 0x000533c8 LW
        S.R9 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000533cc BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x53464 else S.pc = 0x533d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x533a8] = 10

EsoDoom.AotBlocks[0x533d0] = function(S)
        -- 0x000533d0 SLTU
        S.R14 = (S.R0 < S.R11) and 1 or 0
        -- 0x000533d4 LUI
        S.R16 = 0xffff0000
        -- 0x000533d8 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000533dc SUB
        S.R14 = BitAnd((S.R11 - S.R14), 0xFFFFFFFF)
        -- 0x000533e0 SW
        S.mem[(S.R2 + (120))] = S.R8
        -- 0x000533e4 ADDI
        S.R13 = BitAnd((S.R2 + (140)), 0xFFFFFFFF)
        -- 0x000533e8 ADDI
        S.R16 = BitAnd((S.R16 + (520)), 0xFFFFFFFF)
        -- 0x000533ec ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000533f0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000533f4 ADDI
        S.R11 = BitAnd((S.R2 + (8)), 0xFFFFFFFF)
        -- 0x000533f8 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x000533fc SW
        S.mem[(S.R2 + (24))] = S.R15
        -- 0x00053400 SW
        S.mem[(S.R2 + (108))] = S.R0
        -- 0x00053404 SW
        S.mem[(S.R2 + (16))] = S.R14
        -- 0x00053408 SW
        S.mem[(S.R2 + (28))] = S.R14
        -- 0x0005340c SW
        S.mem[(S.R2 + (20))] = S.R16
        -- 0x00053410 SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x00053414 JAL
        S.R1 = 0x53418
        S.pc = 0x58998
        return
end
EsoDoom.AotBlockInsnCounts[0x533d0] = 18

EsoDoom.AotBlocks[0x53418] = function(S)
        -- 0x00053418 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005341c BLT
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x53454 else S.pc = 0x53420 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x53418] = 2

EsoDoom.AotBlocks[0x53420] = function(S)
        -- 0x00053420 BNE
        if S.R8 ~= S.R0 then S.pc = 0x53438 else S.pc = 0x53424 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53420] = 1

EsoDoom.AotBlocks[0x53424] = function(S)
        -- 0x00053424 LW
        S.R8 = S.mem[(S.R2 + (120))] or 0
        -- 0x00053428 LW
        S.R1 = S.mem[(S.R2 + (124))] or 0
        -- 0x0005342c LW
        S.R9 = S.mem[(S.R2 + (116))] or 0
        -- 0x00053430 ADDI
        S.R2 = BitAnd((S.R2 + (160)), 0xFFFFFFFF)
        -- 0x00053434 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53424] = 5

EsoDoom.AotBlocks[0x53428] = function(S)
        -- 0x00053428 LW
        S.R1 = S.mem[(S.R2 + (124))] or 0
        -- 0x0005342c LW
        S.R9 = S.mem[(S.R2 + (116))] or 0
        -- 0x00053430 ADDI
        S.R2 = BitAnd((S.R2 + (160)), 0xFFFFFFFF)
        -- 0x00053434 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53428] = 4

EsoDoom.AotBlocks[0x53438] = function(S)
        -- 0x00053438 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005343c SB
        do local a = S.R15 + (0)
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
        -- 0x00053440 LW
        S.R8 = S.mem[(S.R2 + (120))] or 0
        -- 0x00053444 LW
        S.R1 = S.mem[(S.R2 + (124))] or 0
        -- 0x00053448 LW
        S.R9 = S.mem[(S.R2 + (116))] or 0
        -- 0x0005344c ADDI
        S.R2 = BitAnd((S.R2 + (160)), 0xFFFFFFFF)
        -- 0x00053450 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53438] = 7

EsoDoom.AotBlocks[0x53454] = function(S)
        -- 0x00053454 ADDI
        S.R15 = BitAnd((S.R0 + (139)), 0xFFFFFFFF)
        -- 0x00053458 SW
        S.mem[(S.R9 + (0))] = S.R15
        -- 0x0005345c BEQ
        if S.R8 == S.R0 then S.pc = 0x53424 else S.pc = 0x53460 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53454] = 3

EsoDoom.AotBlocks[0x53460] = function(S)
        -- 0x00053460 JAL
        S.pc = 0x53438
        return
end
EsoDoom.AotBlockInsnCounts[0x53460] = 1

EsoDoom.AotBlocks[0x53464] = function(S)
        -- 0x00053464 ADDI
        S.R15 = BitAnd((S.R0 + (139)), 0xFFFFFFFF)
        -- 0x00053468 SW
        S.mem[(S.R9 + (0))] = S.R15
        -- 0x0005346c ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00053470 JAL
        S.pc = 0x53428
        return
end
EsoDoom.AotBlockInsnCounts[0x53464] = 4

EsoDoom.AotBlocks[0x53474] = function(S)
        -- 0x00053474 ADDI
        S.R2 = BitAnd((S.R2 + (-176)), 0xFFFFFFFF)
        -- 0x00053478 ADDI
        S.R6 = BitAnd((S.R0 + (516)), 0xFFFFFFFF)
        -- 0x0005347c SW
        S.mem[(S.R2 + (140))] = S.R1
        -- 0x00053480 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x00053484 SW
        S.mem[(S.R2 + (152))] = S.R12
        -- 0x00053488 SW
        S.mem[(S.R2 + (156))] = S.R13
        -- 0x0005348c SW
        S.mem[(S.R2 + (160))] = S.R14
        -- 0x00053490 SW
        S.mem[(S.R2 + (164))] = S.R15
        -- 0x00053494 SW
        S.mem[(S.R2 + (168))] = S.R16
        -- 0x00053498 SW
        S.mem[(S.R2 + (172))] = S.R17
        -- 0x0005349c SH
        do local a = S.R2 + (36)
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
        -- 0x000534a0 SW
        S.mem[(S.R2 + (124))] = S.R0
        -- 0x000534a4 SW
        S.mem[(S.R2 + (24))] = S.R10
        -- 0x000534a8 SW
        S.mem[(S.R2 + (40))] = S.R10
        -- 0x000534ac JAL
        S.R1 = 0x534b0
        S.pc = 0x54aac
        return
end
EsoDoom.AotBlockInsnCounts[0x53474] = 15

EsoDoom.AotBlocks[0x534b0] = function(S)
        -- 0x000534b0 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000534b4 LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x000534b8 LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000534bc ADDI
        S.R13 = BitAnd((S.R2 + (152)), 0xFFFFFFFF)
        -- 0x000534c0 AUIPC
        S.R16 = 0x534c0
        -- 0x000534c4 ADDI
        S.R16 = BitAnd((S.R16 + (152)), 0xFFFFFFFF)
        -- 0x000534c8 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000534cc ADDI
        S.R11 = BitAnd((S.R2 + (24)), 0xFFFFFFFF)
        -- 0x000534d0 SW
        S.mem[(S.R2 + (72))] = S.R0
        -- 0x000534d4 SW
        S.mem[(S.R2 + (92))] = S.R0
        -- 0x000534d8 SW
        S.mem[(S.R2 + (28))] = S.R15
        -- 0x000534dc SW
        S.mem[(S.R2 + (44))] = S.R15
        -- 0x000534e0 SW
        S.mem[(S.R2 + (56))] = S.R16
        -- 0x000534e4 SH
        do local a = S.R2 + (38)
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
        -- 0x000534e8 SW
        S.mem[(S.R2 + (20))] = S.R13
        -- 0x000534ec JAL
        S.R1 = 0x534f0
        S.pc = 0x5ba18
        return
end
EsoDoom.AotBlockInsnCounts[0x534b0] = 16

EsoDoom.AotBlocks[0x534f0] = function(S)
        -- 0x000534f0 LW
        S.R1 = S.mem[(S.R2 + (140))] or 0
        -- 0x000534f4 ADDI
        S.R2 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x000534f8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x534f0] = 3

EsoDoom.AotBlocks[0x534fc] = function(S)
        -- 0x000534fc ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00053500 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00053504 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00053508 LH
        do local a = S.R11 + (14); local m = a % 4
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
        -- 0x0005350c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00053510 JAL
        S.R1 = 0x53514
        S.pc = 0x544c0
        return
end
EsoDoom.AotBlockInsnCounts[0x534fc] = 6

EsoDoom.AotBlocks[0x53514] = function(S)
        -- 0x00053514 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x53534 else S.pc = 0x53518 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x53514] = 1

EsoDoom.AotBlocks[0x53518] = function(S)
        -- 0x00053518 LW
        S.R15 = S.mem[(S.R8 + (80))] or 0
        -- 0x0005351c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00053520 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00053524 SW
        S.mem[(S.R8 + (80))] = S.R15
        -- 0x00053528 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005352c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00053530 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53518] = 7

EsoDoom.AotBlocks[0x53534] = function(S)
        -- 0x00053534 LHU
        do local a = S.R8 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x00053538 LUI
        S.R14 = 0xfffff000
        -- 0x0005353c ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00053540 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x00053544 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00053548 SH
        do local a = S.R8 + (12)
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
        -- 0x0005354c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00053550 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00053554 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53534] = 9

EsoDoom.AotBlocks[0x53558] = function(S)
        -- 0x00053558 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005355c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53558] = 2

EsoDoom.AotBlocks[0x53560] = function(S)
        -- 0x00053560 LH
        do local a = S.R11 + (12); local m = a % 4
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
        -- 0x00053564 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00053568 ADDI
        S.R6 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0005356c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00053570 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x100)
        -- 0x00053574 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00053578 ADDI
        S.R17 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005357c ADDI
        S.R16 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00053580 BNE
        if S.R13 ~= S.R0 then S.pc = 0x535b0 else S.pc = 0x53584 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53560] = 9

EsoDoom.AotBlocks[0x53584] = function(S)
        -- 0x00053584 LUI
        S.R13 = 0xfffff000
        -- 0x00053588 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0005358c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00053590 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R13)
        -- 0x00053594 LH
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
          S.R11 = h end
        -- 0x00053598 SH
        do local a = S.R14 + (12)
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
        -- 0x0005359c ADDI
        S.R13 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x000535a0 ADDI
        S.R12 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x000535a4 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x000535a8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000535ac JAL
        S.pc = 0x54604
        return
end
EsoDoom.AotBlockInsnCounts[0x53584] = 11

EsoDoom.AotBlocks[0x535b0] = function(S)
        -- 0x000535b0 LH
        do local a = S.R11 + (14); local m = a % 4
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
        -- 0x000535b4 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x000535b8 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000535bc ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000535c0 SW
        S.mem[(S.R2 + (12))] = S.R6
        -- 0x000535c4 SW
        S.mem[(S.R2 + (0))] = S.R14
        -- 0x000535c8 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x000535cc JAL
        S.R1 = 0x535d0
        S.pc = 0x54408
        return
end
EsoDoom.AotBlockInsnCounts[0x535b0] = 8

EsoDoom.AotBlocks[0x535d0] = function(S)
        -- 0x000535d0 LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x000535d4 LW
        S.R6 = S.mem[(S.R2 + (12))] or 0
        -- 0x000535d8 LW
        S.R17 = S.mem[(S.R2 + (8))] or 0
        -- 0x000535dc LH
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
          S.R15 = h end
        -- 0x000535e0 LW
        S.R16 = S.mem[(S.R2 + (4))] or 0
        -- 0x000535e4 JAL
        S.pc = 0x53584
        return
end
EsoDoom.AotBlockInsnCounts[0x535d0] = 6

EsoDoom.AotBlocks[0x535e8] = function(S)
        -- 0x000535e8 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000535ec SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x000535f0 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000535f4 LH
        do local a = S.R11 + (14); local m = a % 4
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
        -- 0x000535f8 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000535fc JAL
        S.R1 = 0x53600
        S.pc = 0x54408
        return
end
EsoDoom.AotBlockInsnCounts[0x535e8] = 6

EsoDoom.AotBlocks[0x53600] = function(S)
        -- 0x00053600 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00053604 LH
        do local a = S.R8 + (12); local m = a % 4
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
        -- 0x00053608 BEQ
        if S.R10 == S.R14 then S.pc = 0x5362c else S.pc = 0x5360c end
        return
end
EsoDoom.AotBlockInsnCounts[0x53600] = 3

EsoDoom.AotBlocks[0x5360c] = function(S)
        -- 0x0005360c LUI
        S.R14 = 0x1000
        -- 0x00053610 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00053614 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00053618 SW
        S.mem[(S.R8 + (80))] = S.R10
        -- 0x0005361c SH
        do local a = S.R8 + (12)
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
        -- 0x00053620 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00053624 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00053628 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5360c] = 8

EsoDoom.AotBlocks[0x5362c] = function(S)
        -- 0x0005362c ADDI
        S.R14 = BitAnd((S.R10 + (-2048)), 0xFFFFFFFF)
        -- 0x00053630 ADDI
        S.R14 = BitAnd((S.R14 + (-2048)), 0xFFFFFFFF)
        -- 0x00053634 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x00053638 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005363c SH
        do local a = S.R8 + (12)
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
        -- 0x00053640 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00053644 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00053648 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5362c] = 8

EsoDoom.AotBlocks[0x5364c] = function(S)
        -- 0x0005364c LH
        do local a = S.R11 + (14); local m = a % 4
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
        -- 0x00053650 JAL
        S.pc = 0x54360
        return
end
EsoDoom.AotBlockInsnCounts[0x5364c] = 2

EsoDoom.AotBlocks[0x53654] = function(S)
        -- 0x00053654 ADDI
        S.R2 = BitAnd((S.R2 + (-128)), 0xFFFFFFFF)
        -- 0x00053658 SW
        S.mem[(S.R2 + (116))] = S.R9
        -- 0x0005365c SW
        S.mem[(S.R2 + (124))] = S.R1
        -- 0x00053660 LW
        S.R9 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00053664 BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x536f4 else S.pc = 0x53668 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x53654] = 5

EsoDoom.AotBlocks[0x53668] = function(S)
        -- 0x00053668 SLTU
        S.R14 = (S.R0 < S.R11) and 1 or 0
        -- 0x0005366c LUI
        S.R16 = 0xffff0000
        -- 0x00053670 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00053674 SUB
        S.R14 = BitAnd((S.R11 - S.R14), 0xFFFFFFFF)
        -- 0x00053678 SW
        S.mem[(S.R2 + (120))] = S.R8
        -- 0x0005367c ADDI
        S.R16 = BitAnd((S.R16 + (520)), 0xFFFFFFFF)
        -- 0x00053680 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00053684 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00053688 ADDI
        S.R11 = BitAnd((S.R2 + (8)), 0xFFFFFFFF)
        -- 0x0005368c SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00053690 SW
        S.mem[(S.R2 + (24))] = S.R15
        -- 0x00053694 SW
        S.mem[(S.R2 + (108))] = S.R0
        -- 0x00053698 SW
        S.mem[(S.R2 + (16))] = S.R14
        -- 0x0005369c SW
        S.mem[(S.R2 + (28))] = S.R14
        -- 0x000536a0 SW
        S.mem[(S.R2 + (20))] = S.R16
        -- 0x000536a4 JAL
        S.R1 = 0x536a8
        S.pc = 0x58998
        return
end
EsoDoom.AotBlockInsnCounts[0x53668] = 16

EsoDoom.AotBlocks[0x536a8] = function(S)
        -- 0x000536a8 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000536ac BLT
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x536e4 else S.pc = 0x536b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x536a8] = 2

EsoDoom.AotBlocks[0x536b0] = function(S)
        -- 0x000536b0 BNE
        if S.R8 ~= S.R0 then S.pc = 0x536c8 else S.pc = 0x536b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x536b0] = 1

EsoDoom.AotBlocks[0x536b4] = function(S)
        -- 0x000536b4 LW
        S.R8 = S.mem[(S.R2 + (120))] or 0
        -- 0x000536b8 LW
        S.R1 = S.mem[(S.R2 + (124))] or 0
        -- 0x000536bc LW
        S.R9 = S.mem[(S.R2 + (116))] or 0
        -- 0x000536c0 ADDI
        S.R2 = BitAnd((S.R2 + (128)), 0xFFFFFFFF)
        -- 0x000536c4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x536b4] = 5

EsoDoom.AotBlocks[0x536b8] = function(S)
        -- 0x000536b8 LW
        S.R1 = S.mem[(S.R2 + (124))] or 0
        -- 0x000536bc LW
        S.R9 = S.mem[(S.R2 + (116))] or 0
        -- 0x000536c0 ADDI
        S.R2 = BitAnd((S.R2 + (128)), 0xFFFFFFFF)
        -- 0x000536c4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x536b8] = 4

EsoDoom.AotBlocks[0x536c8] = function(S)
        -- 0x000536c8 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x000536cc SB
        do local a = S.R15 + (0)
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
        -- 0x000536d0 LW
        S.R8 = S.mem[(S.R2 + (120))] or 0
        -- 0x000536d4 LW
        S.R1 = S.mem[(S.R2 + (124))] or 0
        -- 0x000536d8 LW
        S.R9 = S.mem[(S.R2 + (116))] or 0
        -- 0x000536dc ADDI
        S.R2 = BitAnd((S.R2 + (128)), 0xFFFFFFFF)
        -- 0x000536e0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x536c8] = 7

EsoDoom.AotBlocks[0x536e4] = function(S)
        -- 0x000536e4 ADDI
        S.R15 = BitAnd((S.R0 + (139)), 0xFFFFFFFF)
        -- 0x000536e8 SW
        S.mem[(S.R9 + (0))] = S.R15
        -- 0x000536ec BEQ
        if S.R8 == S.R0 then S.pc = 0x536b4 else S.pc = 0x536f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x536e4] = 3

EsoDoom.AotBlocks[0x536f0] = function(S)
        -- 0x000536f0 JAL
        S.pc = 0x536c8
        return
end
EsoDoom.AotBlockInsnCounts[0x536f0] = 1

EsoDoom.AotBlocks[0x536f4] = function(S)
        -- 0x000536f4 ADDI
        S.R15 = BitAnd((S.R0 + (139)), 0xFFFFFFFF)
        -- 0x000536f8 SW
        S.mem[(S.R9 + (0))] = S.R15
        -- 0x000536fc ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00053700 JAL
        S.pc = 0x536b8
        return
end
EsoDoom.AotBlockInsnCounts[0x536f4] = 4

EsoDoom.AotBlocks[0x53704] = function(S)
        -- 0x00053704 LW
        S.R14 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00053708 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0005370c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00053710 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00053714 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00053718 BEQ
        if S.R14 == S.R0 then S.pc = 0x53724 else S.pc = 0x5371c end
        return
end
EsoDoom.AotBlockInsnCounts[0x53704] = 6

EsoDoom.AotBlocks[0x5371c] = function(S)
        -- 0x0005371c LW
        S.R13 = S.mem[(S.R14 + (52))] or 0
        -- 0x00053720 BEQ
        if S.R13 == S.R0 then S.pc = 0x53834 else S.pc = 0x53724 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5371c] = 2

EsoDoom.AotBlocks[0x53724] = function(S)
        -- 0x00053724 LH
        do local a = S.R15 + (12); local m = a % 4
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
        -- 0x00053728 ANDI
        S.R13 = EsoDoom.BitAnd(S.R14, 0x8)
        -- 0x0005372c BEQ
        if S.R13 == S.R0 then S.pc = 0x53768 else S.pc = 0x53730 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53724] = 3

EsoDoom.AotBlocks[0x53730] = function(S)
        -- 0x00053730 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00053734 BEQ
        if S.R13 == S.R0 then S.pc = 0x53788 else S.pc = 0x53738 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53730] = 2

EsoDoom.AotBlocks[0x53738] = function(S)
        -- 0x00053738 LH
        do local a = S.R15 + (12); local m = a % 4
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
        -- 0x0005373c ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x00053740 BEQ
        if S.R12 == S.R0 then S.pc = 0x537bc else S.pc = 0x53744 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53738] = 3

EsoDoom.AotBlocks[0x53744] = function(S)
        -- 0x00053744 LW
        S.R12 = S.mem[(S.R15 + (20))] or 0
        -- 0x00053748 SW
        S.mem[(S.R15 + (8))] = S.R0
        -- 0x0005374c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00053750 SUB
        S.R12 = BitAnd((S.R0 - S.R12), 0xFFFFFFFF)
        -- 0x00053754 SW
        S.mem[(S.R15 + (24))] = S.R12
        -- 0x00053758 BEQ
        if S.R13 == S.R0 then S.pc = 0x537d8 else S.pc = 0x5375c end
        return
end
EsoDoom.AotBlockInsnCounts[0x53744] = 6

EsoDoom.AotBlocks[0x5375c] = function(S)
        -- 0x0005375c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00053760 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00053764 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5375c] = 3

EsoDoom.AotBlocks[0x53768] = function(S)
        -- 0x00053768 ANDI
        S.R13 = EsoDoom.BitAnd(S.R14, 0x10)
        -- 0x0005376c BEQ
        if S.R13 == S.R0 then S.pc = 0x53850 else S.pc = 0x53770 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53768] = 2

EsoDoom.AotBlocks[0x53770] = function(S)
        -- 0x00053770 ANDI
        S.R13 = EsoDoom.BitAnd(S.R14, 0x4)
        -- 0x00053774 BNE
        if S.R13 ~= S.R0 then S.pc = 0x537f0 else S.pc = 0x53778 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53770] = 2

EsoDoom.AotBlocks[0x53778] = function(S)
        -- 0x00053778 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x0005377c ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, 0x8), 0xFFFFFFFF)
        -- 0x00053780 SH
        do local a = S.R15 + (12)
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
        -- 0x00053784 BNE
        if S.R13 ~= S.R0 then S.pc = 0x53738 else S.pc = 0x53788 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53778] = 4

EsoDoom.AotBlocks[0x5377c] = function(S)
        -- 0x0005377c ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, 0x8), 0xFFFFFFFF)
        -- 0x00053780 SH
        do local a = S.R15 + (12)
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
        -- 0x00053784 BNE
        if S.R13 ~= S.R0 then S.pc = 0x53738 else S.pc = 0x53788 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5377c] = 3

EsoDoom.AotBlocks[0x53788] = function(S)
        -- 0x00053788 LW
        S.R14 = S.mem[(S.R15 + (12))] or 0
        -- 0x0005378c ADDI
        S.R11 = BitAnd((S.R0 + (512)), 0xFFFFFFFF)
        -- 0x00053790 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x280)
        -- 0x00053794 BEQ
        if S.R14 == S.R11 then S.pc = 0x53738 else S.pc = 0x53798 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53788] = 4

EsoDoom.AotBlocks[0x53798] = function(S)
        -- 0x00053798 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005379c ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000537a0 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x000537a4 JAL
        S.R1 = 0x537a8
        S.pc = 0x5dc1c
        return
end
EsoDoom.AotBlockInsnCounts[0x53798] = 4

EsoDoom.AotBlocks[0x537a8] = function(S)
        -- 0x000537a8 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x000537ac LH
        do local a = S.R15 + (12); local m = a % 4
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
        -- 0x000537b0 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x000537b4 ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x000537b8 BNE
        if S.R12 ~= S.R0 then S.pc = 0x53744 else S.pc = 0x537bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x537a8] = 5

EsoDoom.AotBlocks[0x537bc] = function(S)
        -- 0x000537bc ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x2)
        -- 0x000537c0 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000537c4 BNE
        if S.R12 ~= S.R0 then S.pc = 0x537cc else S.pc = 0x537c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x537bc] = 3

EsoDoom.AotBlocks[0x537c8] = function(S)
        -- 0x000537c8 LW
        S.R11 = S.mem[(S.R15 + (20))] or 0
        -- 0x000537cc SW
        S.mem[(S.R15 + (8))] = S.R11
        -- 0x000537d0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000537d4 BNE
        if S.R13 ~= S.R0 then S.pc = 0x5375c else S.pc = 0x537d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x537c8] = 4

EsoDoom.AotBlocks[0x537cc] = function(S)
        -- 0x000537cc SW
        S.mem[(S.R15 + (8))] = S.R11
        -- 0x000537d0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000537d4 BNE
        if S.R13 ~= S.R0 then S.pc = 0x5375c else S.pc = 0x537d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x537cc] = 3

EsoDoom.AotBlocks[0x537d8] = function(S)
        -- 0x000537d8 ANDI
        S.R13 = EsoDoom.BitAnd(S.R14, 0x80)
        -- 0x000537dc BEQ
        if S.R13 == S.R0 then S.pc = 0x5375c else S.pc = 0x537e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x537d8] = 2

EsoDoom.AotBlocks[0x537e0] = function(S)
        -- 0x000537e0 ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, 0x40), 0xFFFFFFFF)
        -- 0x000537e4 SH
        do local a = S.R15 + (12)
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
        -- 0x000537e8 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000537ec JAL
        S.pc = 0x5375c
        return
end
EsoDoom.AotBlockInsnCounts[0x537e0] = 4

EsoDoom.AotBlocks[0x537f0] = function(S)
        -- 0x000537f0 LW
        S.R11 = S.mem[(S.R15 + (48))] or 0
        -- 0x000537f4 BEQ
        if S.R11 == S.R0 then S.pc = 0x53820 else S.pc = 0x537f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x537f0] = 2

EsoDoom.AotBlocks[0x537f8] = function(S)
        -- 0x000537f8 ADDI
        S.R13 = BitAnd((S.R15 + (64)), 0xFFFFFFFF)
        -- 0x000537fc BEQ
        if S.R11 == S.R13 then S.pc = 0x5381c else S.pc = 0x53800 end
        return
end
EsoDoom.AotBlockInsnCounts[0x537f8] = 2

EsoDoom.AotBlocks[0x53800] = function(S)
        -- 0x00053800 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00053804 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00053808 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x0005380c JAL
        S.R1 = 0x53810
        S.pc = 0x56658
        return
end
EsoDoom.AotBlockInsnCounts[0x53800] = 4

EsoDoom.AotBlocks[0x53810] = function(S)
        -- 0x00053810 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00053814 LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x00053818 LH
        do local a = S.R15 + (12); local m = a % 4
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
        -- 0x0005381c SW
        S.mem[(S.R15 + (48))] = S.R0
        -- 0x00053820 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00053824 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xffffffdb)
        -- 0x00053828 SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x0005382c SW
        S.mem[(S.R15 + (0))] = S.R13
        -- 0x00053830 JAL
        S.pc = 0x5377c
        return
end
EsoDoom.AotBlockInsnCounts[0x53810] = 9

EsoDoom.AotBlocks[0x5381c] = function(S)
        -- 0x0005381c SW
        S.mem[(S.R15 + (48))] = S.R0
        -- 0x00053820 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00053824 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xffffffdb)
        -- 0x00053828 SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x0005382c SW
        S.mem[(S.R15 + (0))] = S.R13
        -- 0x00053830 JAL
        S.pc = 0x5377c
        return
end
EsoDoom.AotBlockInsnCounts[0x5381c] = 6

EsoDoom.AotBlocks[0x53820] = function(S)
        -- 0x00053820 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00053824 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xffffffdb)
        -- 0x00053828 SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x0005382c SW
        S.mem[(S.R15 + (0))] = S.R13
        -- 0x00053830 JAL
        S.pc = 0x5377c
        return
end
EsoDoom.AotBlockInsnCounts[0x53820] = 5

EsoDoom.AotBlocks[0x53834] = function(S)
        -- 0x00053834 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00053838 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005383c SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x00053840 JAL
        S.R1 = 0x53844
        S.pc = 0x52280
        return
end
EsoDoom.AotBlockInsnCounts[0x53834] = 4

EsoDoom.AotBlocks[0x53844] = function(S)
        -- 0x00053844 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00053848 LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005384c JAL
        S.pc = 0x53724
        return
end
EsoDoom.AotBlockInsnCounts[0x53844] = 3

EsoDoom.AotBlocks[0x53850] = function(S)
        -- 0x00053850 ADDI
        S.R13 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00053854 ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, 0x40), 0xFFFFFFFF)
        -- 0x00053858 SW
        S.mem[(S.R12 + (0))] = S.R13
        -- 0x0005385c SH
        do local a = S.R15 + (12)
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
        -- 0x00053860 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00053864 JAL
        S.pc = 0x5375c
        return
end
EsoDoom.AotBlockInsnCounts[0x53850] = 6

EsoDoom.AotBlocks[0x53868] = function(S)
        -- 0x00053868 ADDI
        S.R2 = BitAnd((S.R2 + (-144)), 0xFFFFFFFF)
        -- 0x0005386c SW
        S.mem[(S.R2 + (136))] = S.R8
        -- 0x00053870 SW
        S.mem[(S.R2 + (132))] = S.R9
        -- 0x00053874 SW
        S.mem[(S.R2 + (128))] = S.R18
        -- 0x00053878 SW
        S.mem[(S.R2 + (124))] = S.R19
        -- 0x0005387c SW
        S.mem[(S.R2 + (140))] = S.R1
        -- 0x00053880 SW
        S.mem[(S.R2 + (120))] = S.R20
        -- 0x00053884 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00053888 ADDI
        S.R19 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005388c ADDI
        S.R9 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00053890 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00053894 BEQ
        if S.R10 == S.R0 then S.pc = 0x538a0 else S.pc = 0x53898 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53868] = 12

EsoDoom.AotBlocks[0x53898] = function(S)
        -- 0x00053898 LW
        S.R15 = S.mem[(S.R10 + (52))] or 0
        -- 0x0005389c BEQ
        if S.R15 == S.R0 then S.pc = 0x53cb8 else S.pc = 0x538a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53898] = 2

EsoDoom.AotBlocks[0x538a0] = function(S)
        -- 0x000538a0 LW
        S.R14 = S.mem[(S.R8 + (100))] or 0
        -- 0x000538a4 LH
        do local a = S.R8 + (12); local m = a % 4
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
        -- 0x000538a8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x000538ac BNE
        if S.R14 ~= S.R0 then S.pc = 0x538b8 else S.pc = 0x538b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x538a0] = 4

EsoDoom.AotBlocks[0x538b0] = function(S)
        -- 0x000538b0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x000538b4 BEQ
        if S.R14 == S.R0 then S.pc = 0x53b60 else S.pc = 0x538b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x538b0] = 2

EsoDoom.AotBlocks[0x538b8] = function(S)
        -- 0x000538b8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x108)
        -- 0x000538bc ADDI
        S.R14 = BitAnd((S.R0 + (264)), 0xFFFFFFFF)
        -- 0x000538c0 BEQ
        if S.R15 == S.R14 then S.pc = 0x53b78 else S.pc = 0x538c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x538b8] = 3

EsoDoom.AotBlocks[0x538c4] = function(S)
        -- 0x000538c4 LW
        S.R20 = S.mem[(S.R8 + (40))] or 0
        -- 0x000538c8 BEQ
        if S.R20 == S.R0 then S.pc = 0x53d54 else S.pc = 0x538cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x538c4] = 2

EsoDoom.AotBlocks[0x538cc] = function(S)
        -- 0x000538cc ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000538d0 BEQ
        if S.R9 == S.R15 then S.pc = 0x53a1c else S.pc = 0x538d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x538cc] = 2

EsoDoom.AotBlocks[0x538d4] = function(S)
        -- 0x000538d4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R9, 0xfffffffd)
        -- 0x000538d8 BEQ
        if S.R15 == S.R0 then S.pc = 0x53928 else S.pc = 0x538dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x538d4] = 2

EsoDoom.AotBlocks[0x538dc] = function(S)
        -- 0x000538dc ADDI
        S.R15 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x000538e0 SW
        S.mem[(S.R18 + (0))] = S.R15
        -- 0x000538e4 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x000538e8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x000538ec BNE
        if S.R15 ~= S.R0 then S.pc = 0x53904 else S.pc = 0x538f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x538dc] = 5

EsoDoom.AotBlocks[0x538f0] = function(S)
        -- 0x000538f0 LHU
        do local a = S.R8 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x000538f4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x000538f8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x53904 else S.pc = 0x538fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x538f0] = 3

EsoDoom.AotBlocks[0x538fc] = function(S)
        -- 0x000538fc LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x00053900 JAL
        S.R1 = 0x53904
        S.pc = 0x54768
        return
end
EsoDoom.AotBlockInsnCounts[0x538fc] = 2

EsoDoom.AotBlocks[0x53904] = function(S)
        -- 0x00053904 LW
        S.R1 = S.mem[(S.R2 + (140))] or 0
        -- 0x00053908 LW
        S.R8 = S.mem[(S.R2 + (136))] or 0
        -- 0x0005390c LW
        S.R9 = S.mem[(S.R2 + (132))] or 0
        -- 0x00053910 LW
        S.R18 = S.mem[(S.R2 + (128))] or 0
        -- 0x00053914 LW
        S.R19 = S.mem[(S.R2 + (124))] or 0
        -- 0x00053918 LW
        S.R20 = S.mem[(S.R2 + (120))] or 0
        -- 0x0005391c ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00053920 ADDI
        S.R2 = BitAnd((S.R2 + (144)), 0xFFFFFFFF)
        -- 0x00053924 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53904] = 9

EsoDoom.AotBlocks[0x53928] = function(S)
        -- 0x00053928 LW
        S.R13 = S.mem[(S.R8 + (16))] or 0
        -- 0x0005392c ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00053930 BEQ
        if S.R13 == S.R0 then S.pc = 0x53a8c else S.pc = 0x53934 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53928] = 3

EsoDoom.AotBlocks[0x53934] = function(S)
        -- 0x00053934 LH
        do local a = S.R8 + (12); local m = a % 4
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
        -- 0x00053938 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R14, 1), 0xFFFFFFFF)
        -- 0x0005393c ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x40d)
        -- 0x00053940 BNE
        if S.R13 ~= S.R0 then S.pc = 0x53968 else S.pc = 0x53944 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53934] = 4

EsoDoom.AotBlocks[0x53944] = function(S)
        -- 0x00053944 ANDI
        S.R13 = EsoDoom.BitAnd(S.R14, 0x400)
        -- 0x00053948 BNE
        if S.R13 ~= S.R0 then S.pc = 0x53afc else S.pc = 0x5394c end
        return
end
EsoDoom.AotBlockInsnCounts[0x53944] = 2

EsoDoom.AotBlocks[0x5394c] = function(S)
        -- 0x0005394c AUIPC
        S.R13 = 0x5394c
        -- 0x00053950 ADDI
        S.R13 = BitAnd((S.R13 + (-868)), 0xFFFFFFFF)
        -- 0x00053954 BEQ
        if S.R20 == S.R13 then S.pc = 0x53aac else S.pc = 0x53958 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5394c] = 3

EsoDoom.AotBlocks[0x53958] = function(S)
        -- 0x00053958 LUI
        S.R15 = 0x1000
        -- 0x0005395c ADDI
        S.R15 = BitAnd((S.R15 + (-2048)), 0xFFFFFFFF)
        -- 0x00053960 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00053964 SH
        do local a = S.R8 + (12)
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
        -- 0x00053968 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005396c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00053970 JAL
        S.R1 = 0x53974
        S.pc = 0x51d70
        return
end
EsoDoom.AotBlockInsnCounts[0x53958] = 7

EsoDoom.AotBlocks[0x53968] = function(S)
        -- 0x00053968 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005396c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00053970 JAL
        S.R1 = 0x53974
        S.pc = 0x51d70
        return
end
EsoDoom.AotBlockInsnCounts[0x53968] = 3

EsoDoom.AotBlocks[0x53974] = function(S)
        -- 0x00053974 BNE
        if S.R10 ~= S.R0 then S.pc = 0x53d44 else S.pc = 0x53978 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53974] = 1

EsoDoom.AotBlocks[0x53978] = function(S)
        -- 0x00053978 LW
        S.R11 = S.mem[(S.R8 + (28))] or 0
        -- 0x0005397c ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00053980 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00053984 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00053988 JALR
        do local t = S.R20 + (0); S.R1 = 0x5398c; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53978] = 5

EsoDoom.AotBlocks[0x539d8] = function(S)
        -- 0x000539d8 ADDI
        S.R10 = BitAnd((S.R8 + (92)), 0xFFFFFFFF)
        -- 0x000539dc JAL
        S.R1 = 0x539e0
        S.pc = 0x548a8
        return
end
EsoDoom.AotBlockInsnCounts[0x539d8] = 2

EsoDoom.AotBlocks[0x539e0] = function(S)
        -- 0x000539e0 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x000539e4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x000539e8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x539f8 else S.pc = 0x539ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x539e0] = 3

EsoDoom.AotBlocks[0x539ec] = function(S)
        -- 0x000539ec LHU
        do local a = S.R8 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x000539f0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x000539f4 BEQ
        if S.R15 == S.R0 then S.pc = 0x53b88 else S.pc = 0x539f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x539ec] = 3

EsoDoom.AotBlocks[0x539f8] = function(S)
        -- 0x000539f8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000539fc LW
        S.R1 = S.mem[(S.R2 + (140))] or 0
        -- 0x00053a00 LW
        S.R8 = S.mem[(S.R2 + (136))] or 0
        -- 0x00053a04 LW
        S.R9 = S.mem[(S.R2 + (132))] or 0
        -- 0x00053a08 LW
        S.R18 = S.mem[(S.R2 + (128))] or 0
        -- 0x00053a0c LW
        S.R19 = S.mem[(S.R2 + (124))] or 0
        -- 0x00053a10 LW
        S.R20 = S.mem[(S.R2 + (120))] or 0
        -- 0x00053a14 ADDI
        S.R2 = BitAnd((S.R2 + (144)), 0xFFFFFFFF)
        -- 0x00053a18 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x539f8] = 9

EsoDoom.AotBlocks[0x539fc] = function(S)
        -- 0x000539fc LW
        S.R1 = S.mem[(S.R2 + (140))] or 0
        -- 0x00053a00 LW
        S.R8 = S.mem[(S.R2 + (136))] or 0
        -- 0x00053a04 LW
        S.R9 = S.mem[(S.R2 + (132))] or 0
        -- 0x00053a08 LW
        S.R18 = S.mem[(S.R2 + (128))] or 0
        -- 0x00053a0c LW
        S.R19 = S.mem[(S.R2 + (124))] or 0
        -- 0x00053a10 LW
        S.R20 = S.mem[(S.R2 + (120))] or 0
        -- 0x00053a14 ADDI
        S.R2 = BitAnd((S.R2 + (144)), 0xFFFFFFFF)
        -- 0x00053a18 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x539fc] = 8

EsoDoom.AotBlocks[0x53a1c] = function(S)
        -- 0x00053a1c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00053a20 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00053a24 JAL
        S.R1 = 0x53a28
        S.pc = 0x51d70
        return
end
EsoDoom.AotBlockInsnCounts[0x53a1c] = 3

EsoDoom.AotBlocks[0x53a28] = function(S)
        -- 0x00053a28 LH
        do local a = S.R8 + (12); local m = a % 4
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
        -- 0x00053a2c SLLI
        S.R15 = BitAnd((S.R14 * 524288), 0xFFFFFFFF)
        -- 0x00053a30 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x53b34 else S.pc = 0x53a34 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x53a28] = 3

EsoDoom.AotBlocks[0x53a34] = function(S)
        -- 0x00053a34 LW
        S.R11 = S.mem[(S.R8 + (28))] or 0
        -- 0x00053a38 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00053a3c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00053a40 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00053a44 JALR
        do local t = S.R20 + (0); S.R1 = 0x53a48; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53a34] = 5

EsoDoom.AotBlocks[0x53a64] = function(S)
        -- 0x00053a64 LW
        S.R12 = S.mem[(S.R8 + (4))] or 0
        -- 0x00053a68 LW
        S.R14 = S.mem[(S.R8 + (48))] or 0
        -- 0x00053a6c SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00053a70 BEQ
        if S.R14 == S.R0 then S.pc = 0x53a7c else S.pc = 0x53a74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53a64] = 4

EsoDoom.AotBlocks[0x53a74] = function(S)
        -- 0x00053a74 LW
        S.R14 = S.mem[(S.R8 + (60))] or 0
        -- 0x00053a78 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00053a7c ADDI
        S.R16 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00053a80 ADD
        S.R19 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x00053a84 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00053a88 BNE
        if S.R13 ~= S.R0 then S.pc = 0x53934 else S.pc = 0x53a8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x53a74] = 6

EsoDoom.AotBlocks[0x53a7c] = function(S)
        -- 0x00053a7c ADDI
        S.R16 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00053a80 ADD
        S.R19 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x00053a84 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00053a88 BNE
        if S.R13 ~= S.R0 then S.pc = 0x53934 else S.pc = 0x53a8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x53a7c] = 4

EsoDoom.AotBlocks[0x53a8c] = function(S)
        -- 0x00053a8c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00053a90 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00053a94 SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x00053a98 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00053a9c JAL
        S.R1 = 0x53aa0
        S.pc = 0x5dc1c
        return
end
EsoDoom.AotBlockInsnCounts[0x53a8c] = 5

EsoDoom.AotBlocks[0x53aa0] = function(S)
        -- 0x00053aa0 LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x00053aa4 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00053aa8 JAL
        S.pc = 0x53934
        return
end
EsoDoom.AotBlockInsnCounts[0x53aa0] = 3

EsoDoom.AotBlocks[0x53aac] = function(S)
        -- 0x00053aac LH
        do local a = S.R8 + (14); local m = a % 4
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
        -- 0x00053ab0 BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x53958 else S.pc = 0x53ab4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x53aac] = 2

EsoDoom.AotBlocks[0x53ab4] = function(S)
        -- 0x00053ab4 ADDI
        S.R12 = BitAnd((S.R2 + (24)), 0xFFFFFFFF)
        -- 0x00053ab8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00053abc SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00053ac0 SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x00053ac4 JAL
        S.R1 = 0x53ac8
        S.pc = 0x543b0
        return
end
EsoDoom.AotBlockInsnCounts[0x53ab4] = 5

EsoDoom.AotBlocks[0x53ac8] = function(S)
        -- 0x00053ac8 LH
        do local a = S.R8 + (12); local m = a % 4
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
        -- 0x00053acc BNE
        if S.R10 ~= S.R0 then S.pc = 0x53958 else S.pc = 0x53ad0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53ac8] = 2

EsoDoom.AotBlocks[0x53ad0] = function(S)
        -- 0x00053ad0 LW
        S.R13 = S.mem[(S.R2 + (28))] or 0
        -- 0x00053ad4 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00053ad8 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00053adc SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 12), 0xFFFFFFFF)
        -- 0x00053ae0 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xf)
        -- 0x00053ae4 LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x00053ae8 BNE
        if S.R12 ~= S.R11 then S.pc = 0x53958 else S.pc = 0x53aec end
        return
end
EsoDoom.AotBlockInsnCounts[0x53ad0] = 7

EsoDoom.AotBlocks[0x53aec] = function(S)
        -- 0x00053aec ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, 0x400), 0xFFFFFFFF)
        -- 0x00053af0 ADDI
        S.R13 = BitAnd((S.R0 + (1024)), 0xFFFFFFFF)
        -- 0x00053af4 SH
        do local a = S.R8 + (12)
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
        -- 0x00053af8 SW
        S.mem[(S.R8 + (76))] = S.R13
        -- 0x00053afc ADDI
        S.R14 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00053b00 BNE
        if S.R9 ~= S.R0 then S.pc = 0x53c84 else S.pc = 0x53b04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53aec] = 6

EsoDoom.AotBlocks[0x53afc] = function(S)
        -- 0x00053afc ADDI
        S.R14 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00053b00 BNE
        if S.R9 ~= S.R0 then S.pc = 0x53c84 else S.pc = 0x53b04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53afc] = 2

EsoDoom.AotBlocks[0x53b04] = function(S)
        -- 0x00053b04 BNE
        if S.R16 ~= S.R0 then S.pc = 0x53b98 else S.pc = 0x53b08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53b04] = 1

EsoDoom.AotBlocks[0x53b08] = function(S)
        -- 0x00053b08 LHU
        do local a = S.R8 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x00053b0c SLLI
        S.R13 = BitAnd((S.R15 * 524288), 0xFFFFFFFF)
        -- 0x00053b10 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x53cd8 else S.pc = 0x53b14 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x53b08] = 3

EsoDoom.AotBlocks[0x53b14] = function(S)
        -- 0x00053b14 LW
        S.R10 = S.mem[(S.R8 + (80))] or 0
        -- 0x00053b18 LW
        S.R12 = S.mem[(S.R8 + (4))] or 0
        -- 0x00053b1c LW
        S.R11 = S.mem[(S.R8 + (48))] or 0
        -- 0x00053b20 SUB
        S.R15 = BitAnd((S.R10 - S.R12), 0xFFFFFFFF)
        -- 0x00053b24 BEQ
        if S.R11 == S.R0 then S.pc = 0x53cc0 else S.pc = 0x53b28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53b14] = 5

EsoDoom.AotBlocks[0x53b28] = function(S)
        -- 0x00053b28 LW
        S.R13 = S.mem[(S.R8 + (60))] or 0
        -- 0x00053b2c SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00053b30 JAL
        S.pc = 0x53ba8
        return
end
EsoDoom.AotBlockInsnCounts[0x53b28] = 3

EsoDoom.AotBlocks[0x53b34] = function(S)
        -- 0x00053b34 ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x4)
        -- 0x00053b38 LW
        S.R15 = S.mem[(S.R8 + (80))] or 0
        -- 0x00053b3c LW
        S.R13 = S.mem[(S.R8 + (16))] or 0
        -- 0x00053b40 BNE
        if S.R12 ~= S.R0 then S.pc = 0x53a64 else S.pc = 0x53b44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53b34] = 4

EsoDoom.AotBlocks[0x53b44] = function(S)
        -- 0x00053b44 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x8)
        -- 0x00053b48 BEQ
        if S.R14 == S.R0 then S.pc = 0x53a7c else S.pc = 0x53b4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x53b44] = 2

EsoDoom.AotBlocks[0x53b4c] = function(S)
        -- 0x00053b4c LW
        S.R14 = S.mem[(S.R8 + (0))] or 0
        -- 0x00053b50 BEQ
        if S.R14 == S.R0 then S.pc = 0x53a7c else S.pc = 0x53b54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53b4c] = 2

EsoDoom.AotBlocks[0x53b54] = function(S)
        -- 0x00053b54 SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x00053b58 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00053b5c JAL
        S.pc = 0x53a7c
        return
end
EsoDoom.AotBlockInsnCounts[0x53b54] = 3

EsoDoom.AotBlocks[0x53b60] = function(S)
        -- 0x00053b60 LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x00053b64 JAL
        S.R1 = 0x53b68
        S.pc = 0x54764
        return
end
EsoDoom.AotBlockInsnCounts[0x53b60] = 2

EsoDoom.AotBlocks[0x53b68] = function(S)
        -- 0x00053b68 LH
        do local a = S.R8 + (12); local m = a % 4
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
        -- 0x00053b6c ADDI
        S.R14 = BitAnd((S.R0 + (264)), 0xFFFFFFFF)
        -- 0x00053b70 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x108)
        -- 0x00053b74 BNE
        if S.R15 ~= S.R14 then S.pc = 0x538c4 else S.pc = 0x53b78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53b68] = 4

EsoDoom.AotBlocks[0x53b78] = function(S)
        -- 0x00053b78 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00053b7c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00053b80 JAL
        S.R1 = 0x53b84
        S.pc = 0x51d70
        return
end
EsoDoom.AotBlockInsnCounts[0x53b78] = 3

EsoDoom.AotBlocks[0x53b84] = function(S)
        -- 0x00053b84 JAL
        S.pc = 0x538c4
        return
end
EsoDoom.AotBlockInsnCounts[0x53b84] = 1

EsoDoom.AotBlocks[0x53b88] = function(S)
        -- 0x00053b88 LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x00053b8c JAL
        S.R1 = 0x53b90
        S.pc = 0x54768
        return
end
EsoDoom.AotBlockInsnCounts[0x53b88] = 2

EsoDoom.AotBlocks[0x53b90] = function(S)
        -- 0x00053b90 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00053b94 JAL
        S.pc = 0x539fc
        return
end
EsoDoom.AotBlockInsnCounts[0x53b90] = 2

EsoDoom.AotBlocks[0x53b98] = function(S)
        -- 0x00053b98 LW
        S.R11 = S.mem[(S.R8 + (48))] or 0
        -- 0x00053b9c LW
        S.R12 = S.mem[(S.R8 + (4))] or 0
        -- 0x00053ba0 BEQ
        if S.R11 == S.R0 then S.pc = 0x53cc0 else S.pc = 0x53ba4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53b98] = 3

EsoDoom.AotBlocks[0x53ba4] = function(S)
        -- 0x00053ba4 LW
        S.R13 = S.mem[(S.R8 + (60))] or 0
        -- 0x00053ba8 LW
        S.R10 = S.mem[(S.R8 + (56))] or 0
        -- 0x00053bac LW
        S.R16 = S.mem[(S.R8 + (16))] or 0
        -- 0x00053bb0 ADD
        S.R12 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00053bb4 SUB
        S.R10 = BitAnd((S.R10 - S.R16), 0xFFFFFFFF)
        -- 0x00053bb8 SUB
        S.R15 = BitAnd((S.R12 - S.R10), 0xFFFFFFFF)
        -- 0x00053bbc ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x00053bc0 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x53bcc else S.pc = 0x53bc4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x53ba4] = 8

EsoDoom.AotBlocks[0x53ba8] = function(S)
        -- 0x00053ba8 LW
        S.R10 = S.mem[(S.R8 + (56))] or 0
        -- 0x00053bac LW
        S.R16 = S.mem[(S.R8 + (16))] or 0
        -- 0x00053bb0 ADD
        S.R12 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00053bb4 SUB
        S.R10 = BitAnd((S.R10 - S.R16), 0xFFFFFFFF)
        -- 0x00053bb8 SUB
        S.R15 = BitAnd((S.R12 - S.R10), 0xFFFFFFFF)
        -- 0x00053bbc ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x00053bc0 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x53bcc else S.pc = 0x53bc4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x53ba8] = 7

EsoDoom.AotBlocks[0x53bc0] = function(S)
        -- 0x00053bc0 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x53bcc else S.pc = 0x53bc4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x53bc0] = 1

EsoDoom.AotBlocks[0x53bc4] = function(S)
        -- 0x00053bc4 ADD
        S.R12 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00053bc8 BLTU
        if S.R14 < S.R12 then S.pc = 0x53d00 else S.pc = 0x53bcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x53bc4] = 2

EsoDoom.AotBlocks[0x53bcc] = function(S)
        -- 0x00053bcc LW
        S.R12 = S.mem[(S.R8 + (76))] or 0
        -- 0x00053bd0 LW
        S.R11 = S.mem[(S.R8 + (28))] or 0
        -- 0x00053bd4 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00053bd8 SUB
        S.R12 = BitAnd((S.R0 - S.R12), 0xFFFFFFFF)
        -- 0x00053bdc AND
        S.R12 = EsoDoom.BitAnd(S.R12, S.R14)
        -- 0x00053be0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00053be4 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00053be8 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x00053bec JALR
        do local t = S.R20 + (0); S.R1 = 0x53bf0; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53bcc] = 9

EsoDoom.AotBlocks[0x53c84] = function(S)
        -- 0x00053c84 LH
        do local a = S.R8 + (14); local m = a % 4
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
        -- 0x00053c88 ADDI
        S.R12 = BitAnd((S.R2 + (24)), 0xFFFFFFFF)
        -- 0x00053c8c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00053c90 SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x00053c94 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00053c98 JAL
        S.R1 = 0x53c9c
        S.pc = 0x543b0
        return
end
EsoDoom.AotBlockInsnCounts[0x53c84] = 6

EsoDoom.AotBlocks[0x53c9c] = function(S)
        -- 0x00053c9c BNE
        if S.R10 ~= S.R0 then S.pc = 0x53968 else S.pc = 0x53ca0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53c9c] = 1

EsoDoom.AotBlocks[0x53ca0] = function(S)
        -- 0x00053ca0 LW
        S.R14 = S.mem[(S.R2 + (40))] or 0
        -- 0x00053ca4 LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x00053ca8 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00053cac ADD
        S.R14 = BitAnd((S.R19 + S.R14), 0xFFFFFFFF)
        -- 0x00053cb0 BNE
        if S.R16 ~= S.R0 then S.pc = 0x53b98 else S.pc = 0x53cb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53ca0] = 5

EsoDoom.AotBlocks[0x53cb4] = function(S)
        -- 0x00053cb4 JAL
        S.pc = 0x53b08
        return
end
EsoDoom.AotBlockInsnCounts[0x53cb4] = 1

EsoDoom.AotBlocks[0x53cb8] = function(S)
        -- 0x00053cb8 JAL
        S.R1 = 0x53cbc
        S.pc = 0x52280
        return
end
EsoDoom.AotBlockInsnCounts[0x53cb8] = 1

EsoDoom.AotBlocks[0x53cbc] = function(S)
        -- 0x00053cbc JAL
        S.pc = 0x538a0
        return
end
EsoDoom.AotBlockInsnCounts[0x53cbc] = 1

EsoDoom.AotBlocks[0x53cc0] = function(S)
        -- 0x00053cc0 LW
        S.R13 = S.mem[(S.R8 + (0))] or 0
        -- 0x00053cc4 LW
        S.R16 = S.mem[(S.R8 + (16))] or 0
        -- 0x00053cc8 SUB
        S.R13 = BitAnd((S.R13 - S.R16), 0xFFFFFFFF)
        -- 0x00053ccc SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00053cd0 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x00053cd4 JAL
        S.pc = 0x53bc0
        return
end
EsoDoom.AotBlockInsnCounts[0x53cc0] = 6

EsoDoom.AotBlocks[0x53cd8] = function(S)
        -- 0x00053cd8 LW
        S.R11 = S.mem[(S.R8 + (28))] or 0
        -- 0x00053cdc ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00053ce0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00053ce4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00053ce8 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00053cec JALR
        do local t = S.R20 + (0); S.R1 = 0x53cf0; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53cd8] = 6

EsoDoom.AotBlocks[0x53d00] = function(S)
        -- 0x00053d00 SUB
        S.R15 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00053d04 ADD
        S.R16 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x00053d08 SUB
        S.R13 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x00053d0c SW
        S.mem[(S.R8 + (0))] = S.R16
        -- 0x00053d10 SW
        S.mem[(S.R8 + (4))] = S.R13
        -- 0x00053d14 BEQ
        if S.R11 == S.R0 then S.pc = 0x53d2c else S.pc = 0x53d18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53d00] = 6

EsoDoom.AotBlocks[0x53d18] = function(S)
        -- 0x00053d18 ADDI
        S.R15 = BitAnd((S.R8 + (64)), 0xFFFFFFFF)
        -- 0x00053d1c BEQ
        if S.R11 == S.R15 then S.pc = 0x53d28 else S.pc = 0x53d20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53d18] = 2

EsoDoom.AotBlocks[0x53d20] = function(S)
        -- 0x00053d20 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00053d24 JAL
        S.R1 = 0x53d28
        S.pc = 0x56658
        return
end
EsoDoom.AotBlockInsnCounts[0x53d20] = 2

EsoDoom.AotBlocks[0x53d28] = function(S)
        -- 0x00053d28 SW
        S.mem[(S.R8 + (48))] = S.R0
        -- 0x00053d2c LHU
        do local a = S.R8 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x00053d30 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00053d34 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00053d38 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xffffffdf)
        -- 0x00053d3c SH
        do local a = S.R8 + (12)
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
        -- 0x00053d40 JAL
        S.pc = 0x539d8
        return
end
EsoDoom.AotBlockInsnCounts[0x53d28] = 7

EsoDoom.AotBlocks[0x53d2c] = function(S)
        -- 0x00053d2c LHU
        do local a = S.R8 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x00053d30 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00053d34 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00053d38 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xffffffdf)
        -- 0x00053d3c SH
        do local a = S.R8 + (12)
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
        -- 0x00053d40 JAL
        S.pc = 0x539d8
        return
end
EsoDoom.AotBlockInsnCounts[0x53d2c] = 6

EsoDoom.AotBlocks[0x53d44] = function(S)
        -- 0x00053d44 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x00053d48 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00053d4c BNE
        if S.R15 ~= S.R0 then S.pc = 0x53904 else S.pc = 0x53d50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53d44] = 3

EsoDoom.AotBlocks[0x53d50] = function(S)
        -- 0x00053d50 JAL
        S.pc = 0x538f0
        return
end
EsoDoom.AotBlockInsnCounts[0x53d50] = 1

EsoDoom.AotBlocks[0x53d54] = function(S)
        -- 0x00053d54 ADDI
        S.R15 = BitAnd((S.R0 + (29)), 0xFFFFFFFF)
        -- 0x00053d58 SW
        S.mem[(S.R18 + (0))] = S.R15
        -- 0x00053d5c LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x00053d60 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00053d64 BNE
        if S.R15 ~= S.R0 then S.pc = 0x53904 else S.pc = 0x53d68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53d54] = 5

EsoDoom.AotBlocks[0x53d68] = function(S)
        -- 0x00053d68 JAL
        S.pc = 0x538f0
        return
end
EsoDoom.AotBlockInsnCounts[0x53d68] = 1

EsoDoom.AotBlocks[0x53d6c] = function(S)
        -- 0x00053d6c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00053d70 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00053d74 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00053d78 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00053d7c BEQ
        if S.R10 == S.R0 then S.pc = 0x53d88 else S.pc = 0x53d80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53d6c] = 5

EsoDoom.AotBlocks[0x53d80] = function(S)
        -- 0x00053d80 LW
        S.R14 = S.mem[(S.R10 + (52))] or 0
        -- 0x00053d84 BEQ
        if S.R14 == S.R0 then S.pc = 0x53ecc else S.pc = 0x53d88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53d80] = 2

EsoDoom.AotBlocks[0x53d88] = function(S)
        -- 0x00053d88 LW
        S.R14 = S.mem[(S.R15 + (100))] or 0
        -- 0x00053d8c ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x00053d90 BNE
        if S.R14 ~= S.R0 then S.pc = 0x53da0 else S.pc = 0x53d94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53d88] = 3

EsoDoom.AotBlocks[0x53d94] = function(S)
        -- 0x00053d94 LHU
        do local a = S.R15 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R14 = h end
        -- 0x00053d98 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x200)
        -- 0x00053d9c BEQ
        if S.R14 == S.R0 then S.pc = 0x53e90 else S.pc = 0x53da0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53d94] = 3

EsoDoom.AotBlocks[0x53da0] = function(S)
        -- 0x00053da0 LW
        S.R16 = S.mem[(S.R15 + (40))] or 0
        -- 0x00053da4 BEQ
        if S.R16 == S.R0 then S.pc = 0x53ee4 else S.pc = 0x53da8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53da0] = 2

EsoDoom.AotBlocks[0x53da8] = function(S)
        -- 0x00053da8 LW
        S.R14 = S.mem[(S.R15 + (12))] or 0
        -- 0x00053dac ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00053db0 LH
        do local a = S.R15 + (12); local m = a % 4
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
        -- 0x00053db4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xc)
        -- 0x00053db8 BEQ
        if S.R14 == S.R11 then S.pc = 0x53e60 else S.pc = 0x53dbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x53da8] = 5

EsoDoom.AotBlocks[0x53dbc] = function(S)
        -- 0x00053dbc SLLI
        S.R14 = BitAnd((S.R13 * 524288), 0xFFFFFFFF)
        -- 0x00053dc0 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x53e34 else S.pc = 0x53dc4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x53dbc] = 2

EsoDoom.AotBlocks[0x53dc4] = function(S)
        -- 0x00053dc4 LW
        S.R11 = S.mem[(S.R15 + (28))] or 0
        -- 0x00053dc8 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00053dcc ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00053dd0 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00053dd4 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00053dd8 JALR
        do local t = S.R16 + (0); S.R1 = 0x53ddc; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53dc4] = 6

EsoDoom.AotBlocks[0x53dd4] = function(S)
        -- 0x00053dd4 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00053dd8 JALR
        do local t = S.R16 + (0); S.R1 = 0x53ddc; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53dd4] = 2

EsoDoom.AotBlocks[0x53df8] = function(S)
        -- 0x00053df8 LW
        S.R11 = S.mem[(S.R15 + (4))] or 0
        -- 0x00053dfc LW
        S.R12 = S.mem[(S.R15 + (48))] or 0
        -- 0x00053e00 SUB
        S.R14 = BitAnd((S.R14 - S.R11), 0xFFFFFFFF)
        -- 0x00053e04 BEQ
        if S.R12 == S.R0 then S.pc = 0x53e10 else S.pc = 0x53e08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53df8] = 4

EsoDoom.AotBlocks[0x53e08] = function(S)
        -- 0x00053e08 LW
        S.R12 = S.mem[(S.R15 + (60))] or 0
        -- 0x00053e0c SUB
        S.R14 = BitAnd((S.R14 - S.R12), 0xFFFFFFFF)
        -- 0x00053e10 LW
        S.R12 = S.mem[(S.R15 + (100))] or 0
        -- 0x00053e14 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x1)
        -- 0x00053e18 BNE
        if S.R12 ~= S.R0 then S.pc = 0x53e24 else S.pc = 0x53e1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x53e08] = 5

EsoDoom.AotBlocks[0x53e10] = function(S)
        -- 0x00053e10 LW
        S.R12 = S.mem[(S.R15 + (100))] or 0
        -- 0x00053e14 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x1)
        -- 0x00053e18 BNE
        if S.R12 ~= S.R0 then S.pc = 0x53e24 else S.pc = 0x53e1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x53e10] = 3

EsoDoom.AotBlocks[0x53e1c] = function(S)
        -- 0x00053e1c ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x200)
        -- 0x00053e20 BEQ
        if S.R13 == S.R0 then S.pc = 0x53eac else S.pc = 0x53e24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53e1c] = 2

EsoDoom.AotBlocks[0x53e24] = function(S)
        -- 0x00053e24 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00053e28 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00053e2c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00053e30 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53e24] = 4

EsoDoom.AotBlocks[0x53e34] = function(S)
        -- 0x00053e34 ANDI
        S.R12 = EsoDoom.BitAnd(S.R13, 0x4)
        -- 0x00053e38 LW
        S.R14 = S.mem[(S.R15 + (80))] or 0
        -- 0x00053e3c BNE
        if S.R12 ~= S.R0 then S.pc = 0x53df8 else S.pc = 0x53e40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53e34] = 3

EsoDoom.AotBlocks[0x53e40] = function(S)
        -- 0x00053e40 ANDI
        S.R12 = EsoDoom.BitAnd(S.R13, 0x8)
        -- 0x00053e44 BEQ
        if S.R12 == S.R0 then S.pc = 0x53e10 else S.pc = 0x53e48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53e40] = 2

EsoDoom.AotBlocks[0x53e48] = function(S)
        -- 0x00053e48 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00053e4c BEQ
        if S.R12 == S.R0 then S.pc = 0x53e10 else S.pc = 0x53e50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53e48] = 2

EsoDoom.AotBlocks[0x53e50] = function(S)
        -- 0x00053e50 LW
        S.R11 = S.mem[(S.R15 + (16))] or 0
        -- 0x00053e54 SUB
        S.R12 = BitAnd((S.R12 - S.R11), 0xFFFFFFFF)
        -- 0x00053e58 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00053e5c JAL
        S.pc = 0x53e10
        return
end
EsoDoom.AotBlockInsnCounts[0x53e50] = 4

EsoDoom.AotBlocks[0x53e60] = function(S)
        -- 0x00053e60 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00053e64 BEQ
        if S.R14 == S.R0 then S.pc = 0x53dbc else S.pc = 0x53e68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53e60] = 2

EsoDoom.AotBlocks[0x53e68] = function(S)
        -- 0x00053e68 LW
        S.R11 = S.mem[(S.R15 + (16))] or 0
        -- 0x00053e6c SUB
        S.R14 = BitAnd((S.R14 - S.R11), 0xFFFFFFFF)
        -- 0x00053e70 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x53dbc else S.pc = 0x53e74 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x53e68] = 3

EsoDoom.AotBlocks[0x53e74] = function(S)
        -- 0x00053e74 ANDI
        S.R14 = EsoDoom.BitAnd(S.R13, 0x100)
        -- 0x00053e78 BEQ
        if S.R14 == S.R0 then S.pc = 0x53dbc else S.pc = 0x53e7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x53e74] = 2

EsoDoom.AotBlocks[0x53e7c] = function(S)
        -- 0x00053e7c LW
        S.R11 = S.mem[(S.R15 + (28))] or 0
        -- 0x00053e80 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00053e84 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00053e88 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00053e8c JAL
        S.pc = 0x53dd4
        return
end
EsoDoom.AotBlockInsnCounts[0x53e7c] = 5

EsoDoom.AotBlocks[0x53e90] = function(S)
        -- 0x00053e90 LW
        S.R10 = S.mem[(S.R15 + (88))] or 0
        -- 0x00053e94 SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x00053e98 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00053e9c JAL
        S.R1 = 0x53ea0
        S.pc = 0x54764
        return
end
EsoDoom.AotBlockInsnCounts[0x53e90] = 4

EsoDoom.AotBlocks[0x53ea0] = function(S)
        -- 0x00053ea0 LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x00053ea4 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00053ea8 JAL
        S.pc = 0x53da0
        return
end
EsoDoom.AotBlockInsnCounts[0x53ea0] = 3

EsoDoom.AotBlocks[0x53eac] = function(S)
        -- 0x00053eac LW
        S.R10 = S.mem[(S.R15 + (88))] or 0
        -- 0x00053eb0 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00053eb4 JAL
        S.R1 = 0x53eb8
        S.pc = 0x54768
        return
end
EsoDoom.AotBlockInsnCounts[0x53eac] = 3

EsoDoom.AotBlocks[0x53eb8] = function(S)
        -- 0x00053eb8 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00053ebc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00053ec0 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00053ec4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00053ec8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53eb8] = 5

EsoDoom.AotBlocks[0x53ecc] = function(S)
        -- 0x00053ecc SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x00053ed0 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00053ed4 JAL
        S.R1 = 0x53ed8
        S.pc = 0x52280
        return
end
EsoDoom.AotBlockInsnCounts[0x53ecc] = 3

EsoDoom.AotBlocks[0x53ed8] = function(S)
        -- 0x00053ed8 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00053edc LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x00053ee0 JAL
        S.pc = 0x53d88
        return
end
EsoDoom.AotBlockInsnCounts[0x53ed8] = 3

EsoDoom.AotBlocks[0x53ee4] = function(S)
        -- 0x00053ee4 ADDI
        S.R14 = BitAnd((S.R0 + (29)), 0xFFFFFFFF)
        -- 0x00053ee8 SW
        S.mem[(S.R12 + (0))] = S.R14
        -- 0x00053eec LW
        S.R14 = S.mem[(S.R15 + (100))] or 0
        -- 0x00053ef0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x00053ef4 BNE
        if S.R14 ~= S.R0 then S.pc = 0x53f04 else S.pc = 0x53ef8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53ee4] = 5

EsoDoom.AotBlocks[0x53ef8] = function(S)
        -- 0x00053ef8 LHU
        do local a = S.R15 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R14 = h end
        -- 0x00053efc ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x200)
        -- 0x00053f00 BEQ
        if S.R14 == S.R0 then S.pc = 0x53f0c else S.pc = 0x53f04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53ef8] = 3

EsoDoom.AotBlocks[0x53f04] = function(S)
        -- 0x00053f04 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00053f08 JAL
        S.pc = 0x53e24
        return
end
EsoDoom.AotBlockInsnCounts[0x53f04] = 2

EsoDoom.AotBlocks[0x53f0c] = function(S)
        -- 0x00053f0c LW
        S.R10 = S.mem[(S.R15 + (88))] or 0
        -- 0x00053f10 JAL
        S.R1 = 0x53f14
        S.pc = 0x54768
        return
end
EsoDoom.AotBlockInsnCounts[0x53f0c] = 2

EsoDoom.AotBlocks[0x53f14] = function(S)
        -- 0x00053f14 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00053f18 JAL
        S.pc = 0x53e24
        return
end
EsoDoom.AotBlockInsnCounts[0x53f14] = 2

EsoDoom.AotBlocks[0x53f30] = function(S)
        -- 0x00053f30 ANDI
        S.R15 = EsoDoom.BitAnd(S.R10, 0x3)
        -- 0x00053f34 ANDI
        S.R14 = EsoDoom.BitAnd(S.R11, 0xff)
        -- 0x00053f38 BEQ
        if S.R15 == S.R0 then S.pc = 0x53f58 else S.pc = 0x53f3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x53f30] = 3

EsoDoom.AotBlocks[0x53f3c] = function(S)
        -- 0x00053f3c BEQ
        if S.R12 == S.R0 then S.pc = 0x53fcc else S.pc = 0x53f40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53f3c] = 1

EsoDoom.AotBlocks[0x53f40] = function(S)
        -- 0x00053f40 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00053f44 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00053f48 BEQ
        if S.R15 == S.R14 then S.pc = 0x53fc8 else S.pc = 0x53f4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x53f40] = 3

EsoDoom.AotBlocks[0x53f4c] = function(S)
        -- 0x00053f4c ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00053f50 ANDI
        S.R15 = EsoDoom.BitAnd(S.R10, 0x3)
        -- 0x00053f54 BNE
        if S.R15 ~= S.R0 then S.pc = 0x53f3c else S.pc = 0x53f58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53f4c] = 3

EsoDoom.AotBlocks[0x53f58] = function(S)
        -- 0x00053f58 ADDI
        S.R16 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00053f5c BGEU
        if S.R16 >= S.R12 then S.pc = 0x53fac else S.pc = 0x53f60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53f58] = 2

EsoDoom.AotBlocks[0x53f60] = function(S)
        -- 0x00053f60 ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0xff)
        -- 0x00053f64 SLLI
        S.R15 = BitAnd((S.R11 * 256), 0xFFFFFFFF)
        -- 0x00053f68 ADD
        S.R11 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00053f6c SLLI
        S.R15 = BitAnd((S.R11 * 65536), 0xFFFFFFFF)
        -- 0x00053f70 LUI
        S.R6 = 0xfeff0000
        -- 0x00053f74 LUI
        S.R17 = 0x80808000
        -- 0x00053f78 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x00053f7c ADDI
        S.R6 = BitAnd((S.R6 + (-257)), 0xFFFFFFFF)
        -- 0x00053f80 ADDI
        S.R17 = BitAnd((S.R17 + (128)), 0xFFFFFFFF)
        -- 0x00053f84 LW
        S.R15 = S.mem[(S.R10 + (0))] or 0
        -- 0x00053f88 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R11, S.R15), 0xFFFFFFFF)
        -- 0x00053f8c ADD
        S.R13 = BitAnd((S.R15 + S.R6), 0xFFFFFFFF)
        -- 0x00053f90 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0xffffffff), 0xFFFFFFFF)
        -- 0x00053f94 AND
        S.R15 = EsoDoom.BitAnd(S.R13, S.R15)
        -- 0x00053f98 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R17)
        -- 0x00053f9c BNE
        if S.R15 ~= S.R0 then S.pc = 0x53fb0 else S.pc = 0x53fa0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53f60] = 16

EsoDoom.AotBlocks[0x53f74] = function(S)
        -- 0x00053f74 LUI
        S.R17 = 0x80808000
        -- 0x00053f78 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x00053f7c ADDI
        S.R6 = BitAnd((S.R6 + (-257)), 0xFFFFFFFF)
        -- 0x00053f80 ADDI
        S.R17 = BitAnd((S.R17 + (128)), 0xFFFFFFFF)
        -- 0x00053f84 LW
        S.R15 = S.mem[(S.R10 + (0))] or 0
        -- 0x00053f88 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R11, S.R15), 0xFFFFFFFF)
        -- 0x00053f8c ADD
        S.R13 = BitAnd((S.R15 + S.R6), 0xFFFFFFFF)
        -- 0x00053f90 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0xffffffff), 0xFFFFFFFF)
        -- 0x00053f94 AND
        S.R15 = EsoDoom.BitAnd(S.R13, S.R15)
        -- 0x00053f98 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R17)
        -- 0x00053f9c BNE
        if S.R15 ~= S.R0 then S.pc = 0x53fb0 else S.pc = 0x53fa0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53f74] = 11

EsoDoom.AotBlocks[0x53f84] = function(S)
        -- 0x00053f84 LW
        S.R15 = S.mem[(S.R10 + (0))] or 0
        -- 0x00053f88 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R11, S.R15), 0xFFFFFFFF)
        -- 0x00053f8c ADD
        S.R13 = BitAnd((S.R15 + S.R6), 0xFFFFFFFF)
        -- 0x00053f90 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0xffffffff), 0xFFFFFFFF)
        -- 0x00053f94 AND
        S.R15 = EsoDoom.BitAnd(S.R13, S.R15)
        -- 0x00053f98 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R17)
        -- 0x00053f9c BNE
        if S.R15 ~= S.R0 then S.pc = 0x53fb0 else S.pc = 0x53fa0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53f84] = 7

EsoDoom.AotBlocks[0x53fa0] = function(S)
        -- 0x00053fa0 ADDI
        S.R12 = BitAnd((S.R12 + (-4)), 0xFFFFFFFF)
        -- 0x00053fa4 ADDI
        S.R10 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x00053fa8 BLTU
        if S.R16 < S.R12 then S.pc = 0x53f84 else S.pc = 0x53fac end
        return
end
EsoDoom.AotBlockInsnCounts[0x53fa0] = 3

EsoDoom.AotBlocks[0x53fac] = function(S)
        -- 0x00053fac BEQ
        if S.R12 == S.R0 then S.pc = 0x53fcc else S.pc = 0x53fb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53fac] = 1

EsoDoom.AotBlocks[0x53fb0] = function(S)
        -- 0x00053fb0 ADD
        S.R12 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x00053fb4 JAL
        S.pc = 0x53fc0
        return
end
EsoDoom.AotBlockInsnCounts[0x53fb0] = 2

EsoDoom.AotBlocks[0x53fb8] = function(S)
        -- 0x00053fb8 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00053fbc BEQ
        if S.R10 == S.R12 then S.pc = 0x53fcc else S.pc = 0x53fc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53fb8] = 2

EsoDoom.AotBlocks[0x53fc0] = function(S)
        -- 0x00053fc0 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00053fc4 BNE
        if S.R15 ~= S.R14 then S.pc = 0x53fb8 else S.pc = 0x53fc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53fc0] = 2

EsoDoom.AotBlocks[0x53fc8] = function(S)
        -- 0x00053fc8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53fc8] = 1

EsoDoom.AotBlocks[0x53fcc] = function(S)
        -- 0x00053fcc ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00053fd0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53fcc] = 2

EsoDoom.AotBlocks[0x53fd4] = function(S)
        -- 0x00053fd4 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00053fd8 AUIPC
        S.R16 = 0x47bfd8
        -- 0x00053fdc ADDI
        S.R16 = BitAnd((S.R16 + (1625)), 0xFFFFFFFF)
        -- 0x00053fe0 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00053fe4 JAL
        S.pc = 0x53ff8
        return
end
EsoDoom.AotBlockInsnCounts[0x53fd4] = 5

EsoDoom.AotBlocks[0x53fe8] = function(S)
        -- 0x00053fe8 BNE
        if S.R15 ~= S.R10 then S.pc = 0x54038 else S.pc = 0x53fec end
        return
end
EsoDoom.AotBlockInsnCounts[0x53fe8] = 1

EsoDoom.AotBlocks[0x53fec] = function(S)
        -- 0x00053fec BEQ
        if S.R10 == S.R0 then S.pc = 0x54034 else S.pc = 0x53ff0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53fec] = 1

EsoDoom.AotBlocks[0x53ff0] = function(S)
        -- 0x00053ff0 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00053ff4 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00053ff8 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00053ffc ADD
        S.R14 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x00054000 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054004 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x00054008 BNE
        if S.R14 ~= S.R12 then S.pc = 0x54010 else S.pc = 0x5400c end
        return
end
EsoDoom.AotBlockInsnCounts[0x53ff0] = 7

EsoDoom.AotBlocks[0x53ff8] = function(S)
        -- 0x00053ff8 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00053ffc ADD
        S.R14 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x00054000 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054004 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x00054008 BNE
        if S.R14 ~= S.R12 then S.pc = 0x54010 else S.pc = 0x5400c end
        return
end
EsoDoom.AotBlockInsnCounts[0x53ff8] = 5

EsoDoom.AotBlocks[0x54000] = function(S)
        -- 0x00054000 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054004 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x00054008 BNE
        if S.R14 ~= S.R12 then S.pc = 0x54010 else S.pc = 0x5400c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54000] = 3

EsoDoom.AotBlocks[0x5400c] = function(S)
        -- 0x0005400c ADDI
        S.R15 = BitAnd((S.R15 + (32)), 0xFFFFFFFF)
        -- 0x00054010 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054014 ADD
        S.R14 = BitAnd((S.R16 + S.R10), 0xFFFFFFFF)
        -- 0x00054018 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005401c SUB
        S.R17 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00054020 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x00054024 BNE
        if S.R14 ~= S.R12 then S.pc = 0x53fe8 else S.pc = 0x54028 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5400c] = 7

EsoDoom.AotBlocks[0x54010] = function(S)
        -- 0x00054010 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054014 ADD
        S.R14 = BitAnd((S.R16 + S.R10), 0xFFFFFFFF)
        -- 0x00054018 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005401c SUB
        S.R17 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00054020 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x00054024 BNE
        if S.R14 ~= S.R12 then S.pc = 0x53fe8 else S.pc = 0x54028 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54010] = 6

EsoDoom.AotBlocks[0x54028] = function(S)
        -- 0x00054028 ADDI
        S.R14 = BitAnd((S.R10 + (32)), 0xFFFFFFFF)
        -- 0x0005402c SUB
        S.R10 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00054030 BEQ
        if S.R15 == S.R14 then S.pc = 0x53ff0 else S.pc = 0x54034 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54028] = 3

EsoDoom.AotBlocks[0x54034] = function(S)
        -- 0x00054034 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54034] = 1

EsoDoom.AotBlocks[0x54038] = function(S)
        -- 0x00054038 ADDI
        S.R10 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0005403c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54038] = 2

EsoDoom.AotBlocks[0x54040] = function(S)
        -- 0x00054040 ANDI
        S.R13 = EsoDoom.BitAnd(S.R11, 0xff)
        -- 0x00054044 ANDI
        S.R15 = EsoDoom.BitAnd(S.R10, 0x3)
        -- 0x00054048 BEQ
        if S.R13 == S.R0 then S.pc = 0x54108 else S.pc = 0x5404c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54040] = 3

EsoDoom.AotBlocks[0x5404c] = function(S)
        -- 0x0005404c BEQ
        if S.R15 == S.R0 then S.pc = 0x54068 else S.pc = 0x54050 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5404c] = 1

EsoDoom.AotBlocks[0x54050] = function(S)
        -- 0x00054050 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054054 BEQ
        if S.R15 == S.R0 then S.pc = 0x54100 else S.pc = 0x54058 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54050] = 2

EsoDoom.AotBlocks[0x54058] = function(S)
        -- 0x00054058 BEQ
        if S.R15 == S.R13 then S.pc = 0x54104 else S.pc = 0x5405c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54058] = 1

EsoDoom.AotBlocks[0x5405c] = function(S)
        -- 0x0005405c ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00054060 ANDI
        S.R15 = EsoDoom.BitAnd(S.R10, 0x3)
        -- 0x00054064 BNE
        if S.R15 ~= S.R0 then S.pc = 0x54050 else S.pc = 0x54068 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5405c] = 3

EsoDoom.AotBlocks[0x54068] = function(S)
        -- 0x00054068 ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0xff)
        -- 0x0005406c SLLI
        S.R17 = BitAnd((S.R11 * 256), 0xFFFFFFFF)
        -- 0x00054070 LW
        S.R14 = S.mem[(S.R10 + (0))] or 0
        -- 0x00054074 ADD
        S.R17 = BitAnd((S.R17 + S.R11), 0xFFFFFFFF)
        -- 0x00054078 SLLI
        S.R15 = BitAnd((S.R17 * 65536), 0xFFFFFFFF)
        -- 0x0005407c ADD
        S.R17 = BitAnd((S.R17 + S.R15), 0xFFFFFFFF)
        -- 0x00054080 LUI
        S.R16 = 0xfeff0000
        -- 0x00054084 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R17, S.R14), 0xFFFFFFFF)
        -- 0x00054088 ADDI
        S.R16 = BitAnd((S.R16 + (-257)), 0xFFFFFFFF)
        -- 0x0005408c ADD
        S.R11 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x00054090 XORI
        S.R12 = BitAnd(EsoDoom.BitXor(S.R15, 0xffffffff), 0xFFFFFFFF)
        -- 0x00054094 ADD
        S.R15 = BitAnd((S.R14 + S.R16), 0xFFFFFFFF)
        -- 0x00054098 XORI
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, 0xffffffff), 0xFFFFFFFF)
        -- 0x0005409c AND
        S.R12 = EsoDoom.BitAnd(S.R11, S.R12)
        -- 0x000540a0 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x000540a4 LUI
        S.R6 = 0x80808000
        -- 0x000540a8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x000540ac ADDI
        S.R6 = BitAnd((S.R6 + (128)), 0xFFFFFFFF)
        -- 0x000540b0 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R6)
        -- 0x000540b4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x540f8 else S.pc = 0x540b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54068] = 20

EsoDoom.AotBlocks[0x540b8] = function(S)
        -- 0x000540b8 LW
        S.R14 = S.mem[(S.R10 + (4))] or 0
        -- 0x000540bc ADDI
        S.R10 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x000540c0 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R14, S.R17), 0xFFFFFFFF)
        -- 0x000540c4 XORI
        S.R11 = BitAnd(EsoDoom.BitXor(S.R15, 0xffffffff), 0xFFFFFFFF)
        -- 0x000540c8 ADD
        S.R12 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x000540cc ADD
        S.R15 = BitAnd((S.R14 + S.R16), 0xFFFFFFFF)
        -- 0x000540d0 XORI
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, 0xffffffff), 0xFFFFFFFF)
        -- 0x000540d4 AND
        S.R12 = EsoDoom.BitAnd(S.R11, S.R12)
        -- 0x000540d8 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x000540dc OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x000540e0 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R6)
        -- 0x000540e4 BEQ
        if S.R15 == S.R0 then S.pc = 0x540b8 else S.pc = 0x540e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x540b8] = 12

EsoDoom.AotBlocks[0x540e8] = function(S)
        -- 0x000540e8 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000540ec BEQ
        if S.R15 == S.R0 then S.pc = 0x54100 else S.pc = 0x540f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x540e8] = 2

EsoDoom.AotBlocks[0x540f0] = function(S)
        -- 0x000540f0 BEQ
        if S.R13 == S.R15 then S.pc = 0x5417c else S.pc = 0x540f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x540f0] = 1

EsoDoom.AotBlocks[0x540f4] = function(S)
        -- 0x000540f4 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x000540f8 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000540fc BNE
        if S.R15 ~= S.R0 then S.pc = 0x540f0 else S.pc = 0x54100 end
        return
end
EsoDoom.AotBlockInsnCounts[0x540f4] = 3

EsoDoom.AotBlocks[0x540f8] = function(S)
        -- 0x000540f8 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000540fc BNE
        if S.R15 ~= S.R0 then S.pc = 0x540f0 else S.pc = 0x54100 end
        return
end
EsoDoom.AotBlockInsnCounts[0x540f8] = 2

EsoDoom.AotBlocks[0x54100] = function(S)
        -- 0x00054100 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00054104 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54100] = 2

EsoDoom.AotBlocks[0x54104] = function(S)
        -- 0x00054104 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54104] = 1

EsoDoom.AotBlocks[0x54108] = function(S)
        -- 0x00054108 BEQ
        if S.R15 == S.R0 then S.pc = 0x54120 else S.pc = 0x5410c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54108] = 1

EsoDoom.AotBlocks[0x5410c] = function(S)
        -- 0x0005410c LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054110 BEQ
        if S.R15 == S.R0 then S.pc = 0x54104 else S.pc = 0x54114 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5410c] = 2

EsoDoom.AotBlocks[0x54114] = function(S)
        -- 0x00054114 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00054118 ANDI
        S.R15 = EsoDoom.BitAnd(S.R10, 0x3)
        -- 0x0005411c BNE
        if S.R15 ~= S.R0 then S.pc = 0x5410c else S.pc = 0x54120 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54114] = 3

EsoDoom.AotBlocks[0x54120] = function(S)
        -- 0x00054120 LW
        S.R14 = S.mem[(S.R10 + (0))] or 0
        -- 0x00054124 LUI
        S.R12 = 0xfeff0000
        -- 0x00054128 ADDI
        S.R12 = BitAnd((S.R12 + (-257)), 0xFFFFFFFF)
        -- 0x0005412c ADD
        S.R15 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00054130 LUI
        S.R13 = 0x80808000
        -- 0x00054134 XORI
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, 0xffffffff), 0xFFFFFFFF)
        -- 0x00054138 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x0005413c ADDI
        S.R13 = BitAnd((S.R13 + (128)), 0xFFFFFFFF)
        -- 0x00054140 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R13)
        -- 0x00054144 BNE
        if S.R15 ~= S.R0 then S.pc = 0x54164 else S.pc = 0x54148 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54120] = 10

EsoDoom.AotBlocks[0x54148] = function(S)
        -- 0x00054148 LW
        S.R14 = S.mem[(S.R10 + (4))] or 0
        -- 0x0005414c ADDI
        S.R10 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x00054150 ADD
        S.R15 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00054154 XORI
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, 0xffffffff), 0xFFFFFFFF)
        -- 0x00054158 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x0005415c AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R13)
        -- 0x00054160 BEQ
        if S.R15 == S.R0 then S.pc = 0x54148 else S.pc = 0x54164 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54148] = 7

EsoDoom.AotBlocks[0x54164] = function(S)
        -- 0x00054164 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054168 BEQ
        if S.R15 == S.R0 then S.pc = 0x54104 else S.pc = 0x5416c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54164] = 2

EsoDoom.AotBlocks[0x5416c] = function(S)
        -- 0x0005416c LBU
        do local a = S.R10 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054170 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00054174 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5416c else S.pc = 0x54178 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5416c] = 3

EsoDoom.AotBlocks[0x54178] = function(S)
        -- 0x00054178 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54178] = 1

EsoDoom.AotBlocks[0x5417c] = function(S)
        -- 0x0005417c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5417c] = 1

EsoDoom.AotBlocks[0x54180] = function(S)
        -- 0x00054180 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00054184 BEQ
        if S.R12 == S.R0 then S.pc = 0x541dc else S.pc = 0x54188 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54180] = 2

EsoDoom.AotBlocks[0x54188] = function(S)
        -- 0x00054188 ADD
        S.R12 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x0005418c AUIPC
        S.R17 = 0x47c18c
        -- 0x00054190 ADDI
        S.R17 = BitAnd((S.R17 + (1189)), 0xFFFFFFFF)
        -- 0x00054194 ADDI
        S.R16 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00054198 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005419c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000541a0 ADD
        S.R13 = BitAnd((S.R17 + S.R15), 0xFFFFFFFF)
        -- 0x000541a4 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000541a8 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x3)
        -- 0x000541ac BNE
        if S.R13 ~= S.R16 then S.pc = 0x541b4 else S.pc = 0x541b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54188] = 10

EsoDoom.AotBlocks[0x54198] = function(S)
        -- 0x00054198 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005419c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000541a0 ADD
        S.R13 = BitAnd((S.R17 + S.R15), 0xFFFFFFFF)
        -- 0x000541a4 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000541a8 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x3)
        -- 0x000541ac BNE
        if S.R13 ~= S.R16 then S.pc = 0x541b4 else S.pc = 0x541b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54198] = 6

EsoDoom.AotBlocks[0x541b0] = function(S)
        -- 0x000541b0 ADDI
        S.R15 = BitAnd((S.R15 + (32)), 0xFFFFFFFF)
        -- 0x000541b4 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000541b8 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x000541bc ADD
        S.R13 = BitAnd((S.R17 + S.R10), 0xFFFFFFFF)
        -- 0x000541c0 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000541c4 SUB
        S.R6 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x000541c8 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x3)
        -- 0x000541cc BEQ
        if S.R13 == S.R16 then S.pc = 0x541ec else S.pc = 0x541d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x541b0] = 8

EsoDoom.AotBlocks[0x541b4] = function(S)
        -- 0x000541b4 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000541b8 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x000541bc ADD
        S.R13 = BitAnd((S.R17 + S.R10), 0xFFFFFFFF)
        -- 0x000541c0 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000541c4 SUB
        S.R6 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x000541c8 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x3)
        -- 0x000541cc BEQ
        if S.R13 == S.R16 then S.pc = 0x541ec else S.pc = 0x541d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x541b4] = 7

EsoDoom.AotBlocks[0x541d0] = function(S)
        -- 0x000541d0 BNE
        if S.R15 ~= S.R10 then S.pc = 0x541e4 else S.pc = 0x541d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x541d0] = 1

EsoDoom.AotBlocks[0x541d4] = function(S)
        -- 0x000541d4 BEQ
        if S.R10 == S.R0 then S.pc = 0x541e8 else S.pc = 0x541d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x541d4] = 1

EsoDoom.AotBlocks[0x541d8] = function(S)
        -- 0x000541d8 BNE
        if S.R14 ~= S.R12 then S.pc = 0x54198 else S.pc = 0x541dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x541d8] = 1

EsoDoom.AotBlocks[0x541dc] = function(S)
        -- 0x000541dc ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000541e0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x541dc] = 2

EsoDoom.AotBlocks[0x541e4] = function(S)
        -- 0x000541e4 ADDI
        S.R10 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x000541e8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x541e4] = 2

EsoDoom.AotBlocks[0x541e8] = function(S)
        -- 0x000541e8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x541e8] = 1

EsoDoom.AotBlocks[0x541ec] = function(S)
        -- 0x000541ec ADDI
        S.R13 = BitAnd((S.R10 + (32)), 0xFFFFFFFF)
        -- 0x000541f0 SUB
        S.R10 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x000541f4 BEQ
        if S.R15 == S.R13 then S.pc = 0x541d8 else S.pc = 0x541f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x541ec] = 3

EsoDoom.AotBlocks[0x541f8] = function(S)
        -- 0x000541f8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x541f8] = 1

EsoDoom.AotBlocks[0x541fc] = function(S)
        -- 0x000541fc BEQ
        if S.R12 == S.R0 then S.pc = 0x54290 else S.pc = 0x54200 end
        return
end
EsoDoom.AotBlockInsnCounts[0x541fc] = 1

EsoDoom.AotBlocks[0x54200] = function(S)
        -- 0x00054200 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R10, S.R11), 0xFFFFFFFF)
        -- 0x00054204 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x3)
        -- 0x00054208 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5425c else S.pc = 0x5420c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54200] = 3

EsoDoom.AotBlocks[0x5420c] = function(S)
        -- 0x0005420c LUI
        S.R6 = 0xfeff0000
        -- 0x00054210 LUI
        S.R17 = 0x80808000
        -- 0x00054214 ADDI
        S.R28 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00054218 ADDI
        S.R6 = BitAnd((S.R6 + (-257)), 0xFFFFFFFF)
        -- 0x0005421c ADDI
        S.R17 = BitAnd((S.R17 + (128)), 0xFFFFFFFF)
        -- 0x00054220 BLTU
        if S.R28 < S.R12 then S.pc = 0x54240 else S.pc = 0x54224 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5420c] = 6

EsoDoom.AotBlocks[0x54224] = function(S)
        -- 0x00054224 JAL
        S.pc = 0x5425c
        return
end
EsoDoom.AotBlockInsnCounts[0x54224] = 1

EsoDoom.AotBlocks[0x54228] = function(S)
        -- 0x00054228 ADDI
        S.R12 = BitAnd((S.R12 + (-4)), 0xFFFFFFFF)
        -- 0x0005422c BEQ
        if S.R12 == S.R0 then S.pc = 0x54290 else S.pc = 0x54230 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54228] = 2

EsoDoom.AotBlocks[0x54230] = function(S)
        -- 0x00054230 BNE
        if S.R15 ~= S.R0 then S.pc = 0x54290 else S.pc = 0x54234 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54230] = 1

EsoDoom.AotBlocks[0x54234] = function(S)
        -- 0x00054234 ADDI
        S.R10 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x00054238 ADDI
        S.R11 = BitAnd((S.R11 + (4)), 0xFFFFFFFF)
        -- 0x0005423c BGEU
        if S.R28 >= S.R12 then S.pc = 0x5425c else S.pc = 0x54240 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54234] = 3

EsoDoom.AotBlocks[0x54240] = function(S)
        -- 0x00054240 LW
        S.R14 = S.mem[(S.R10 + (0))] or 0
        -- 0x00054244 LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x00054248 ADD
        S.R15 = BitAnd((S.R14 + S.R6), 0xFFFFFFFF)
        -- 0x0005424c XORI
        S.R16 = BitAnd(EsoDoom.BitXor(S.R14, 0xffffffff), 0xFFFFFFFF)
        -- 0x00054250 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R16)
        -- 0x00054254 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R17)
        -- 0x00054258 BEQ
        if S.R14 == S.R13 then S.pc = 0x54228 else S.pc = 0x5425c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54240] = 7

EsoDoom.AotBlocks[0x5425c] = function(S)
        -- 0x0005425c LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054260 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054264 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00054268 ADD
        S.R12 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x0005426c BEQ
        if S.R15 == S.R14 then S.pc = 0x54288 else S.pc = 0x54270 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5425c] = 5

EsoDoom.AotBlocks[0x54270] = function(S)
        -- 0x00054270 JAL
        S.pc = 0x54298
        return
end
EsoDoom.AotBlockInsnCounts[0x54270] = 1

EsoDoom.AotBlocks[0x54274] = function(S)
        -- 0x00054274 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00054278 BEQ
        if S.R15 == S.R0 then S.pc = 0x54290 else S.pc = 0x5427c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54274] = 2

EsoDoom.AotBlocks[0x5427c] = function(S)
        -- 0x0005427c LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054280 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054284 BNE
        if S.R15 ~= S.R14 then S.pc = 0x54298 else S.pc = 0x54288 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5427c] = 3

EsoDoom.AotBlocks[0x54288] = function(S)
        -- 0x00054288 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005428c BNE
        if S.R10 ~= S.R12 then S.pc = 0x54274 else S.pc = 0x54290 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54288] = 2

EsoDoom.AotBlocks[0x54290] = function(S)
        -- 0x00054290 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00054294 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54290] = 2

EsoDoom.AotBlocks[0x54298] = function(S)
        -- 0x00054298 SUB
        S.R10 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0005429c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54298] = 2

EsoDoom.AotBlocks[0x542a0] = function(S)
        -- 0x000542a0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x000542a4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x3)
        -- 0x000542a8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x542b4 else S.pc = 0x542ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x542a0] = 3

EsoDoom.AotBlocks[0x542ac] = function(S)
        -- 0x000542ac SLTIU
        S.R15 = (S.R12 < 0x4) and 1 or 0
        -- 0x000542b0 BEQ
        if S.R15 == S.R0 then S.pc = 0x542fc else S.pc = 0x542b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x542ac] = 2

EsoDoom.AotBlocks[0x542b4] = function(S)
        -- 0x000542b4 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000542b8 JAL
        S.pc = 0x542d4
        return
end
EsoDoom.AotBlockInsnCounts[0x542b4] = 2

EsoDoom.AotBlocks[0x542bc] = function(S)
        -- 0x000542bc LBU
        do local a = S.R11 + (-1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000542c0 ADDI
        S.R16 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x000542c4 SB
        do local a = S.R15 + (-1)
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
        -- 0x000542c8 BEQ
        if S.R13 == S.R0 then S.pc = 0x542e4 else S.pc = 0x542cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x542bc] = 4

EsoDoom.AotBlocks[0x542cc] = function(S)
        -- 0x000542cc ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000542d0 ADDI
        S.R12 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x000542d4 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x000542d8 ADDI
        S.R15 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000542dc BNE
        if S.R12 ~= S.R0 then S.pc = 0x542bc else S.pc = 0x542e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x542cc] = 5

EsoDoom.AotBlocks[0x542d4] = function(S)
        -- 0x000542d4 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x000542d8 ADDI
        S.R15 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000542dc BNE
        if S.R12 ~= S.R0 then S.pc = 0x542bc else S.pc = 0x542e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x542d4] = 3

EsoDoom.AotBlocks[0x542e0] = function(S)
        -- 0x000542e0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x542e0] = 1

EsoDoom.AotBlocks[0x542e4] = function(S)
        -- 0x000542e4 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x000542e8 BEQ
        if S.R16 == S.R0 then S.pc = 0x54344 else S.pc = 0x542ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x542e4] = 2

EsoDoom.AotBlocks[0x542ec] = function(S)
        -- 0x000542ec ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000542f0 SB
        do local a = S.R15 + (-1)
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
        -- 0x000542f4 BNE
        if S.R15 ~= S.R14 then S.pc = 0x542ec else S.pc = 0x542f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x542ec] = 3

EsoDoom.AotBlocks[0x542f8] = function(S)
        -- 0x000542f8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x542f8] = 1

EsoDoom.AotBlocks[0x542fc] = function(S)
        -- 0x000542fc LUI
        S.R6 = 0xfeff0000
        -- 0x00054300 LUI
        S.R17 = 0x80808000
        -- 0x00054304 ADDI
        S.R6 = BitAnd((S.R6 + (-257)), 0xFFFFFFFF)
        -- 0x00054308 ADDI
        S.R17 = BitAnd((S.R17 + (128)), 0xFFFFFFFF)
        -- 0x0005430c ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00054310 ADDI
        S.R28 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00054314 LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x00054318 ADD
        S.R15 = BitAnd((S.R13 + S.R6), 0xFFFFFFFF)
        -- 0x0005431c XORI
        S.R16 = BitAnd(EsoDoom.BitXor(S.R13, 0xffffffff), 0xFFFFFFFF)
        -- 0x00054320 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R16)
        -- 0x00054324 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R17)
        -- 0x00054328 BNE
        if S.R15 ~= S.R0 then S.pc = 0x542d4 else S.pc = 0x5432c end
        return
end
EsoDoom.AotBlockInsnCounts[0x542fc] = 12

EsoDoom.AotBlocks[0x54314] = function(S)
        -- 0x00054314 LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x00054318 ADD
        S.R15 = BitAnd((S.R13 + S.R6), 0xFFFFFFFF)
        -- 0x0005431c XORI
        S.R16 = BitAnd(EsoDoom.BitXor(S.R13, 0xffffffff), 0xFFFFFFFF)
        -- 0x00054320 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R16)
        -- 0x00054324 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R17)
        -- 0x00054328 BNE
        if S.R15 ~= S.R0 then S.pc = 0x542d4 else S.pc = 0x5432c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54314] = 6

EsoDoom.AotBlocks[0x5432c] = function(S)
        -- 0x0005432c ADDI
        S.R12 = BitAnd((S.R12 + (-4)), 0xFFFFFFFF)
        -- 0x00054330 SW
        S.mem[(S.R14 + (0))] = S.R13
        -- 0x00054334 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00054338 ADDI
        S.R11 = BitAnd((S.R11 + (4)), 0xFFFFFFFF)
        -- 0x0005433c BLTU
        if S.R28 < S.R12 then S.pc = 0x54314 else S.pc = 0x54340 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5432c] = 5

EsoDoom.AotBlocks[0x54340] = function(S)
        -- 0x00054340 JAL
        S.pc = 0x542d4
        return
end
EsoDoom.AotBlockInsnCounts[0x54340] = 1

EsoDoom.AotBlocks[0x54344] = function(S)
        -- 0x00054344 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54344] = 1

EsoDoom.AotBlocks[0x54348] = function(S)
        -- 0x00054348 AUIPC
        S.R10 = 0x491348
        -- 0x0005434c LBU
        do local a = S.R10 + (-64); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054350 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54348] = 3

EsoDoom.AotBlocks[0x54354] = function(S)
        -- 0x00054354 AUIPC
        S.R10 = 0x491354
        -- 0x00054358 ADDI
        S.R10 = BitAnd((S.R10 + (-132)), 0xFFFFFFFF)
        -- 0x0005435c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54354] = 3

EsoDoom.AotBlocks[0x54360] = function(S)
        -- 0x00054360 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00054364 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00054368 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005436c ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00054370 SW
        S.mem[(S.R3 + (792))] = S.R0
        -- 0x00054374 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00054378 JAL
        S.R1 = 0x5437c
        S.pc = 0x6357c
        return
end
EsoDoom.AotBlockInsnCounts[0x54360] = 7

EsoDoom.AotBlocks[0x5437c] = function(S)
        -- 0x0005437c ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00054380 BEQ
        if S.R10 == S.R15 then S.pc = 0x54394 else S.pc = 0x54384 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5437c] = 2

EsoDoom.AotBlocks[0x54384] = function(S)
        -- 0x00054384 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00054388 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005438c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00054390 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54384] = 4

EsoDoom.AotBlocks[0x54394] = function(S)
        -- 0x00054394 LW
        S.R15 = S.mem[(S.R3 + (792))] or 0
        -- 0x00054398 BEQ
        if S.R15 == S.R0 then S.pc = 0x54384 else S.pc = 0x5439c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54394] = 2

EsoDoom.AotBlocks[0x5439c] = function(S)
        -- 0x0005439c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000543a0 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x000543a4 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000543a8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000543ac JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5439c] = 5

EsoDoom.AotBlocks[0x543b0] = function(S)
        -- 0x000543b0 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000543b4 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000543b8 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x000543bc ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000543c0 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000543c4 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000543c8 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000543cc SW
        S.mem[(S.R3 + (792))] = S.R0
        -- 0x000543d0 JAL
        S.R1 = 0x543d4
        S.pc = 0x635ec
        return
end
EsoDoom.AotBlockInsnCounts[0x543b0] = 9

EsoDoom.AotBlocks[0x543d4] = function(S)
        -- 0x000543d4 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000543d8 BEQ
        if S.R10 == S.R15 then S.pc = 0x543ec else S.pc = 0x543dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x543d4] = 2

EsoDoom.AotBlocks[0x543dc] = function(S)
        -- 0x000543dc LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000543e0 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000543e4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000543e8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x543dc] = 4

EsoDoom.AotBlocks[0x543ec] = function(S)
        -- 0x000543ec LW
        S.R15 = S.mem[(S.R3 + (792))] or 0
        -- 0x000543f0 BEQ
        if S.R15 == S.R0 then S.pc = 0x543dc else S.pc = 0x543f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x543ec] = 2

EsoDoom.AotBlocks[0x543f4] = function(S)
        -- 0x000543f4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000543f8 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x000543fc LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00054400 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00054404 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x543f4] = 5

EsoDoom.AotBlocks[0x54408] = function(S)
        -- 0x00054408 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005440c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00054410 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00054414 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00054418 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005441c ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00054420 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00054424 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00054428 SW
        S.mem[(S.R3 + (792))] = S.R0
        -- 0x0005442c JAL
        S.R1 = 0x54430
        S.pc = 0x63770
        return
end
EsoDoom.AotBlockInsnCounts[0x54408] = 10

EsoDoom.AotBlocks[0x54430] = function(S)
        -- 0x00054430 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00054434 BEQ
        if S.R10 == S.R15 then S.pc = 0x54448 else S.pc = 0x54438 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54430] = 2

EsoDoom.AotBlocks[0x54438] = function(S)
        -- 0x00054438 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005443c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00054440 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00054444 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54438] = 4

EsoDoom.AotBlocks[0x54448] = function(S)
        -- 0x00054448 LW
        S.R15 = S.mem[(S.R3 + (792))] or 0
        -- 0x0005444c BEQ
        if S.R15 == S.R0 then S.pc = 0x54438 else S.pc = 0x54450 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54448] = 2

EsoDoom.AotBlocks[0x54450] = function(S)
        -- 0x00054450 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00054454 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x00054458 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005445c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00054460 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54450] = 5

EsoDoom.AotBlocks[0x54464] = function(S)
        -- 0x00054464 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00054468 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0005446c SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00054470 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00054474 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00054478 ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0005447c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00054480 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00054484 SW
        S.mem[(S.R3 + (792))] = S.R0
        -- 0x00054488 JAL
        S.R1 = 0x5448c
        S.pc = 0x637b0
        return
end
EsoDoom.AotBlockInsnCounts[0x54464] = 10

EsoDoom.AotBlocks[0x5448c] = function(S)
        -- 0x0005448c ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00054490 BEQ
        if S.R10 == S.R15 then S.pc = 0x544a4 else S.pc = 0x54494 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5448c] = 2

EsoDoom.AotBlocks[0x54494] = function(S)
        -- 0x00054494 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00054498 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005449c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000544a0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54494] = 4

EsoDoom.AotBlocks[0x544a4] = function(S)
        -- 0x000544a4 LW
        S.R15 = S.mem[(S.R3 + (792))] or 0
        -- 0x000544a8 BEQ
        if S.R15 == S.R0 then S.pc = 0x54494 else S.pc = 0x544ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x544a4] = 2

EsoDoom.AotBlocks[0x544ac] = function(S)
        -- 0x000544ac LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000544b0 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x000544b4 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000544b8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000544bc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x544ac] = 5

EsoDoom.AotBlocks[0x544c0] = function(S)
        -- 0x000544c0 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000544c4 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000544c8 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x000544cc ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000544d0 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000544d4 ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000544d8 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000544dc SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000544e0 SW
        S.mem[(S.R3 + (792))] = S.R0
        -- 0x000544e4 JAL
        S.R1 = 0x544e8
        S.pc = 0x637f0
        return
end
EsoDoom.AotBlockInsnCounts[0x544c0] = 10

EsoDoom.AotBlocks[0x544e8] = function(S)
        -- 0x000544e8 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000544ec BEQ
        if S.R10 == S.R15 then S.pc = 0x54500 else S.pc = 0x544f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x544e8] = 2

EsoDoom.AotBlocks[0x544f0] = function(S)
        -- 0x000544f0 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000544f4 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000544f8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000544fc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x544f0] = 4

EsoDoom.AotBlocks[0x54500] = function(S)
        -- 0x00054500 LW
        S.R15 = S.mem[(S.R3 + (792))] or 0
        -- 0x00054504 BEQ
        if S.R15 == S.R0 then S.pc = 0x544f0 else S.pc = 0x54508 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54500] = 2

EsoDoom.AotBlocks[0x54508] = function(S)
        -- 0x00054508 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005450c SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x00054510 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00054514 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00054518 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54508] = 5

EsoDoom.AotBlocks[0x54514] = function(S)
        -- 0x00054514 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00054518 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54514] = 2

EsoDoom.AotBlocks[0x5451c] = function(S)
        -- 0x0005451c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00054520 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00054524 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00054528 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005452c SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x00054530 JAL
        S.R1 = 0x54534
        S.pc = 0x5e2bc
        return
end
EsoDoom.AotBlockInsnCounts[0x5451c] = 6

EsoDoom.AotBlocks[0x54534] = function(S)
        -- 0x00054534 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00054538 BEQ
        if S.R10 == S.R15 then S.pc = 0x54554 else S.pc = 0x5453c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54534] = 2

EsoDoom.AotBlocks[0x5453c] = function(S)
        -- 0x0005453c LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00054540 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00054544 JAL
        S.R1 = 0x54548
        S.pc = 0x545b4
        return
end
EsoDoom.AotBlockInsnCounts[0x5453c] = 3

EsoDoom.AotBlocks[0x54548] = function(S)
        -- 0x00054548 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0005454c SLTIU
        S.R10 = (S.R10 < 0x1) and 1 or 0
        -- 0x00054550 SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x00054554 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00054558 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0005455c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00054560 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54548] = 7

EsoDoom.AotBlocks[0x54554] = function(S)
        -- 0x00054554 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00054558 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0005455c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00054560 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54554] = 4

EsoDoom.AotBlocks[0x54564] = function(S)
        -- 0x00054564 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00054568 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0005456c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00054570 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00054574 SW
        S.mem[(S.R3 + (792))] = S.R0
        -- 0x00054578 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0005457c JAL
        S.R1 = 0x54580
        S.pc = 0x63830
        return
end
EsoDoom.AotBlockInsnCounts[0x54564] = 7

EsoDoom.AotBlocks[0x54580] = function(S)
        -- 0x00054580 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00054584 BEQ
        if S.R10 == S.R15 then S.pc = 0x54598 else S.pc = 0x54588 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54580] = 2

EsoDoom.AotBlocks[0x54588] = function(S)
        -- 0x00054588 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005458c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00054590 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00054594 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54588] = 4

EsoDoom.AotBlocks[0x54598] = function(S)
        -- 0x00054598 LW
        S.R15 = S.mem[(S.R3 + (792))] or 0
        -- 0x0005459c BEQ
        if S.R15 == S.R0 then S.pc = 0x54588 else S.pc = 0x545a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54598] = 2

EsoDoom.AotBlocks[0x545a0] = function(S)
        -- 0x000545a0 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000545a4 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x000545a8 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000545ac ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000545b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x545a0] = 5

EsoDoom.AotBlocks[0x545b4] = function(S)
        -- 0x000545b4 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000545b8 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x000545bc ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000545c0 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000545c4 SW
        S.mem[(S.R3 + (792))] = S.R0
        -- 0x000545c8 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000545cc JAL
        S.R1 = 0x545d0
        S.pc = 0x638ac
        return
end
EsoDoom.AotBlockInsnCounts[0x545b4] = 7

EsoDoom.AotBlocks[0x545d0] = function(S)
        -- 0x000545d0 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000545d4 BEQ
        if S.R10 == S.R15 then S.pc = 0x545e8 else S.pc = 0x545d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x545d0] = 2

EsoDoom.AotBlocks[0x545d8] = function(S)
        -- 0x000545d8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000545dc LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000545e0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000545e4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x545d8] = 4

EsoDoom.AotBlocks[0x545e8] = function(S)
        -- 0x000545e8 LW
        S.R15 = S.mem[(S.R3 + (792))] or 0
        -- 0x000545ec BEQ
        if S.R15 == S.R0 then S.pc = 0x545d8 else S.pc = 0x545f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x545e8] = 2

EsoDoom.AotBlocks[0x545f0] = function(S)
        -- 0x000545f0 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000545f4 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x000545f8 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000545fc ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00054600 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x545f0] = 5

EsoDoom.AotBlocks[0x54604] = function(S)
        -- 0x00054604 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00054608 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0005460c SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00054610 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00054614 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00054618 ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0005461c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00054620 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00054624 SW
        S.mem[(S.R3 + (792))] = S.R0
        -- 0x00054628 JAL
        S.R1 = 0x5462c
        S.pc = 0x638ec
        return
end
EsoDoom.AotBlockInsnCounts[0x54604] = 10

EsoDoom.AotBlocks[0x5462c] = function(S)
        -- 0x0005462c ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00054630 BEQ
        if S.R10 == S.R15 then S.pc = 0x54644 else S.pc = 0x54634 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5462c] = 2

EsoDoom.AotBlocks[0x54634] = function(S)
        -- 0x00054634 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00054638 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005463c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00054640 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54634] = 4

EsoDoom.AotBlocks[0x54644] = function(S)
        -- 0x00054644 LW
        S.R15 = S.mem[(S.R3 + (792))] or 0
        -- 0x00054648 BEQ
        if S.R15 == S.R0 then S.pc = 0x54634 else S.pc = 0x5464c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54644] = 2

EsoDoom.AotBlocks[0x5464c] = function(S)
        -- 0x0005464c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00054650 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x00054654 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00054658 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0005465c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5464c] = 5

EsoDoom.AotBlocks[0x54660] = function(S)
        -- 0x00054660 LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00054664 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54660] = 2

EsoDoom.AotBlocks[0x54668] = function(S)
        -- 0x00054668 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0005466c SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00054670 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x00054674 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00054678 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x0005467c AUIPC
        S.R18 = 0x48467c
        -- 0x00054680 ADDI
        S.R18 = BitAnd((S.R18 + (-1660)), 0xFFFFFFFF)
        -- 0x00054684 AUIPC
        S.R8 = 0x484684
        -- 0x00054688 ADDI
        S.R8 = BitAnd((S.R8 + (-1668)), 0xFFFFFFFF)
        -- 0x0005468c BEQ
        if S.R18 == S.R8 then S.pc = 0x546b0 else S.pc = 0x54690 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54668] = 10

EsoDoom.AotBlocks[0x54690] = function(S)
        -- 0x00054690 SUB
        S.R18 = BitAnd((S.R18 - S.R8), 0xFFFFFFFF)
        -- 0x00054694 SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x00054698 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005469c LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x000546a0 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x000546a4 ADDI
        S.R8 = BitAnd((S.R8 + (4)), 0xFFFFFFFF)
        -- 0x000546a8 JALR
        do local t = S.R15 + (0); S.R1 = 0x546ac; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54690] = 7

EsoDoom.AotBlocks[0x546b0] = function(S)
        -- 0x000546b0 AUIPC
        S.R18 = 0x4846b0
        -- 0x000546b4 ADDI
        S.R18 = BitAnd((S.R18 + (-1704)), 0xFFFFFFFF)
        -- 0x000546b8 AUIPC
        S.R8 = 0x4846b8
        -- 0x000546bc ADDI
        S.R8 = BitAnd((S.R8 + (-1720)), 0xFFFFFFFF)
        -- 0x000546c0 BEQ
        if S.R18 == S.R8 then S.pc = 0x546e4 else S.pc = 0x546c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x546b0] = 5

EsoDoom.AotBlocks[0x546c4] = function(S)
        -- 0x000546c4 SUB
        S.R18 = BitAnd((S.R18 - S.R8), 0xFFFFFFFF)
        -- 0x000546c8 SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x000546cc ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000546d0 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x000546d4 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x000546d8 ADDI
        S.R8 = BitAnd((S.R8 + (4)), 0xFFFFFFFF)
        -- 0x000546dc JALR
        do local t = S.R15 + (0); S.R1 = 0x546e0; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x546c4] = 7

EsoDoom.AotBlocks[0x546e4] = function(S)
        -- 0x000546e4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000546e8 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000546ec LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x000546f0 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x000546f4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000546f8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x546e4] = 6

EsoDoom.AotBlocks[0x546fc] = function(S)
        -- 0x000546fc AUIPC
        S.R15 = 0x4846fc
        -- 0x00054700 ADDI
        S.R15 = BitAnd((S.R15 + (-1776)), 0xFFFFFFFF)
        -- 0x00054704 AUIPC
        S.R14 = 0x484704
        -- 0x00054708 ADDI
        S.R14 = BitAnd((S.R14 + (-1788)), 0xFFFFFFFF)
        -- 0x0005470c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00054710 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00054714 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x00054718 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0005471c SRAI
        S.R9 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00054720 BEQ
        if S.R9 == S.R0 then S.pc = 0x5474c else S.pc = 0x54724 end
        return
end
EsoDoom.AotBlockInsnCounts[0x546fc] = 10

EsoDoom.AotBlocks[0x54724] = function(S)
        -- 0x00054724 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00054728 AUIPC
        S.R8 = 0x484728
        -- 0x0005472c ADDI
        S.R8 = BitAnd((S.R8 + (-1828)), 0xFFFFFFFF)
        -- 0x00054730 ADD
        S.R8 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00054734 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x00054738 ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0005473c ADDI
        S.R8 = BitAnd((S.R8 + (-4)), 0xFFFFFFFF)
        -- 0x00054740 JALR
        do local t = S.R15 + (0); S.R1 = 0x54744; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54724] = 8

EsoDoom.AotBlocks[0x5474c] = function(S)
        -- 0x0005474c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00054750 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00054754 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00054758 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5474c] = 4

EsoDoom.AotBlocks[0x5475c] = function(S)
        -- 0x0005475c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5475c] = 1

EsoDoom.AotBlocks[0x54760] = function(S)
        -- 0x00054760 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54760] = 1

EsoDoom.AotBlocks[0x54764] = function(S)
        -- 0x00054764 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54764] = 1

EsoDoom.AotBlocks[0x54768] = function(S)
        -- 0x00054768 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54768] = 1

EsoDoom.AotBlocks[0x5476c] = function(S)
        -- 0x0005476c ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00054770 LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00054774 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00054778 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005477c JAL
        S.pc = 0x5e214
        return
end
EsoDoom.AotBlockInsnCounts[0x5476c] = 5

EsoDoom.AotBlocks[0x54780] = function(S)
        -- 0x00054780 BGEU
        if S.R11 >= S.R10 then S.pc = 0x547ac else S.pc = 0x54784 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54780] = 1

EsoDoom.AotBlocks[0x54784] = function(S)
        -- 0x00054784 ADD
        S.R15 = BitAnd((S.R11 + S.R12), 0xFFFFFFFF)
        -- 0x00054788 BGEU
        if S.R10 >= S.R15 then S.pc = 0x547ac else S.pc = 0x5478c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54784] = 2

EsoDoom.AotBlocks[0x5478c] = function(S)
        -- 0x0005478c BEQ
        if S.R12 == S.R0 then S.pc = 0x547dc else S.pc = 0x54790 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5478c] = 1

EsoDoom.AotBlocks[0x54790] = function(S)
        -- 0x00054790 ADD
        S.R12 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x00054794 LBU
        do local a = S.R15 + (-1); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054798 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0005479c ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x000547a0 SB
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
        -- 0x000547a4 BNE
        if S.R10 ~= S.R12 then S.pc = 0x54794 else S.pc = 0x547a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54790] = 6

EsoDoom.AotBlocks[0x54794] = function(S)
        -- 0x00054794 LBU
        do local a = S.R15 + (-1); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054798 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0005479c ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x000547a0 SB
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
        -- 0x000547a4 BNE
        if S.R10 ~= S.R12 then S.pc = 0x54794 else S.pc = 0x547a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54794] = 5

EsoDoom.AotBlocks[0x547a8] = function(S)
        -- 0x000547a8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x547a8] = 1

EsoDoom.AotBlocks[0x547ac] = function(S)
        -- 0x000547ac ADDI
        S.R15 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x000547b0 BLTU
        if S.R15 < S.R12 then S.pc = 0x547e0 else S.pc = 0x547b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x547ac] = 2

EsoDoom.AotBlocks[0x547b4] = function(S)
        -- 0x000547b4 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000547b8 ADDI
        S.R13 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x000547bc BEQ
        if S.R12 == S.R0 then S.pc = 0x5489c else S.pc = 0x547c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x547b4] = 3

EsoDoom.AotBlocks[0x547b8] = function(S)
        -- 0x000547b8 ADDI
        S.R13 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x000547bc BEQ
        if S.R12 == S.R0 then S.pc = 0x5489c else S.pc = 0x547c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x547b8] = 2

EsoDoom.AotBlocks[0x547c0] = function(S)
        -- 0x000547c0 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x000547c4 ADD
        S.R13 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000547c8 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000547cc ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000547d0 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x000547d4 SB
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
        -- 0x000547d8 BNE
        if S.R15 ~= S.R13 then S.pc = 0x547c8 else S.pc = 0x547dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x547c0] = 7

EsoDoom.AotBlocks[0x547c8] = function(S)
        -- 0x000547c8 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000547cc ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000547d0 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x000547d4 SB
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
        -- 0x000547d8 BNE
        if S.R15 ~= S.R13 then S.pc = 0x547c8 else S.pc = 0x547dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x547c8] = 5

EsoDoom.AotBlocks[0x547dc] = function(S)
        -- 0x000547dc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x547dc] = 1

EsoDoom.AotBlocks[0x547e0] = function(S)
        -- 0x000547e0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R10, S.R11), 0xFFFFFFFF)
        -- 0x000547e4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x3)
        -- 0x000547e8 ADDI
        S.R17 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000547ec BNE
        if S.R15 ~= S.R0 then S.pc = 0x54890 else S.pc = 0x547f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x547e0] = 4

EsoDoom.AotBlocks[0x547f0] = function(S)
        -- 0x000547f0 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R12, 4), 0xFFFFFFFF)
        -- 0x000547f4 SLLI
        S.R16 = BitAnd((S.R15 * 16), 0xFFFFFFFF)
        -- 0x000547f8 ADD
        S.R16 = BitAnd((S.R10 + S.R16), 0xFFFFFFFF)
        -- 0x000547fc ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00054800 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00054804 LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x00054808 ADDI
        S.R11 = BitAnd((S.R11 + (16)), 0xFFFFFFFF)
        -- 0x0005480c ADDI
        S.R14 = BitAnd((S.R14 + (16)), 0xFFFFFFFF)
        -- 0x00054810 SW
        S.mem[(S.R14 + (-16))] = S.R13
        -- 0x00054814 LW
        S.R13 = S.mem[(S.R11 + (-12))] or 0
        -- 0x00054818 SW
        S.mem[(S.R14 + (-12))] = S.R13
        -- 0x0005481c LW
        S.R13 = S.mem[(S.R11 + (-8))] or 0
        -- 0x00054820 SW
        S.mem[(S.R14 + (-8))] = S.R13
        -- 0x00054824 LW
        S.R13 = S.mem[(S.R11 + (-4))] or 0
        -- 0x00054828 SW
        S.mem[(S.R14 + (-4))] = S.R13
        -- 0x0005482c BNE
        if S.R14 ~= S.R16 then S.pc = 0x54804 else S.pc = 0x54830 end
        return
end
EsoDoom.AotBlockInsnCounts[0x547f0] = 16

EsoDoom.AotBlocks[0x54804] = function(S)
        -- 0x00054804 LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x00054808 ADDI
        S.R11 = BitAnd((S.R11 + (16)), 0xFFFFFFFF)
        -- 0x0005480c ADDI
        S.R14 = BitAnd((S.R14 + (16)), 0xFFFFFFFF)
        -- 0x00054810 SW
        S.mem[(S.R14 + (-16))] = S.R13
        -- 0x00054814 LW
        S.R13 = S.mem[(S.R11 + (-12))] or 0
        -- 0x00054818 SW
        S.mem[(S.R14 + (-12))] = S.R13
        -- 0x0005481c LW
        S.R13 = S.mem[(S.R11 + (-8))] or 0
        -- 0x00054820 SW
        S.mem[(S.R14 + (-8))] = S.R13
        -- 0x00054824 LW
        S.R13 = S.mem[(S.R11 + (-4))] or 0
        -- 0x00054828 SW
        S.mem[(S.R14 + (-4))] = S.R13
        -- 0x0005482c BNE
        if S.R14 ~= S.R16 then S.pc = 0x54804 else S.pc = 0x54830 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54804] = 11

EsoDoom.AotBlocks[0x54830] = function(S)
        -- 0x00054830 SLLI
        S.R15 = BitAnd((S.R15 * 16), 0xFFFFFFFF)
        -- 0x00054834 ADD
        S.R14 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x00054838 ADDI
        S.R11 = BitAnd((S.R14 + (16)), 0xFFFFFFFF)
        -- 0x0005483c ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00054840 ANDI
        S.R16 = EsoDoom.BitAnd(S.R12, 0xc)
        -- 0x00054844 ADDI
        S.R15 = BitAnd((S.R15 + (16)), 0xFFFFFFFF)
        -- 0x00054848 ADDI
        S.R28 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005484c ANDI
        S.R13 = EsoDoom.BitAnd(S.R12, 0xf)
        -- 0x00054850 BEQ
        if S.R16 == S.R0 then S.pc = 0x548a0 else S.pc = 0x54854 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54830] = 9

EsoDoom.AotBlocks[0x54854] = function(S)
        -- 0x00054854 ADDI
        S.R13 = BitAnd((S.R13 + (-4)), 0xFFFFFFFF)
        -- 0x00054858 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0xfffffffc)
        -- 0x0005485c ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00054860 ADDI
        S.R14 = BitAnd((S.R14 + (20)), 0xFFFFFFFF)
        -- 0x00054864 SUB
        S.R16 = BitAnd((S.R10 - S.R17), 0xFFFFFFFF)
        -- 0x00054868 LW
        S.R6 = S.mem[(S.R11 + (0))] or 0
        -- 0x0005486c ADD
        S.R17 = BitAnd((S.R11 + S.R16), 0xFFFFFFFF)
        -- 0x00054870 ADDI
        S.R11 = BitAnd((S.R11 + (4)), 0xFFFFFFFF)
        -- 0x00054874 SW
        S.mem[(S.R17 + (0))] = S.R6
        -- 0x00054878 BNE
        if S.R11 ~= S.R14 then S.pc = 0x54868 else S.pc = 0x5487c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54854] = 10

EsoDoom.AotBlocks[0x54868] = function(S)
        -- 0x00054868 LW
        S.R6 = S.mem[(S.R11 + (0))] or 0
        -- 0x0005486c ADD
        S.R17 = BitAnd((S.R11 + S.R16), 0xFFFFFFFF)
        -- 0x00054870 ADDI
        S.R11 = BitAnd((S.R11 + (4)), 0xFFFFFFFF)
        -- 0x00054874 SW
        S.mem[(S.R17 + (0))] = S.R6
        -- 0x00054878 BNE
        if S.R11 ~= S.R14 then S.pc = 0x54868 else S.pc = 0x5487c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54868] = 5

EsoDoom.AotBlocks[0x5487c] = function(S)
        -- 0x0005487c ADDI
        S.R14 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x00054880 ADD
        S.R11 = BitAnd((S.R14 + S.R28), 0xFFFFFFFF)
        -- 0x00054884 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00054888 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x3)
        -- 0x0005488c JAL
        S.pc = 0x547b8
        return
end
EsoDoom.AotBlockInsnCounts[0x5487c] = 5

EsoDoom.AotBlocks[0x54890] = function(S)
        -- 0x00054890 ADDI
        S.R13 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00054894 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00054898 JAL
        S.pc = 0x547c0
        return
end
EsoDoom.AotBlockInsnCounts[0x54890] = 3

EsoDoom.AotBlocks[0x5489c] = function(S)
        -- 0x0005489c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5489c] = 1

EsoDoom.AotBlocks[0x548a0] = function(S)
        -- 0x000548a0 ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000548a4 JAL
        S.pc = 0x547b8
        return
end
EsoDoom.AotBlockInsnCounts[0x548a0] = 2

EsoDoom.AotBlocks[0x548a8] = function(S)
        -- 0x000548a8 ADDI
        S.R6 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x000548ac ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000548b0 BGEU
        if S.R6 >= S.R12 then S.pc = 0x548ec else S.pc = 0x548b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x548a8] = 3

EsoDoom.AotBlocks[0x548b4] = function(S)
        -- 0x000548b4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xf)
        -- 0x000548b8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x54958 else S.pc = 0x548bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x548b4] = 2

EsoDoom.AotBlocks[0x548bc] = function(S)
        -- 0x000548bc BNE
        if S.R11 ~= S.R0 then S.pc = 0x54940 else S.pc = 0x548c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x548bc] = 1

EsoDoom.AotBlocks[0x548c0] = function(S)
        -- 0x000548c0 ANDI
        S.R13 = EsoDoom.BitAnd(S.R12, 0xfffffff0)
        -- 0x000548c4 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xf)
        -- 0x000548c8 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x000548cc SW
        S.mem[(S.R14 + (0))] = S.R11
        -- 0x000548d0 SW
        S.mem[(S.R14 + (4))] = S.R11
        -- 0x000548d4 SW
        S.mem[(S.R14 + (8))] = S.R11
        -- 0x000548d8 SW
        S.mem[(S.R14 + (12))] = S.R11
        -- 0x000548dc ADDI
        S.R14 = BitAnd((S.R14 + (16)), 0xFFFFFFFF)
        -- 0x000548e0 BLTU
        if S.R14 < S.R13 then S.pc = 0x548cc else S.pc = 0x548e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x548c0] = 9

EsoDoom.AotBlocks[0x548cc] = function(S)
        -- 0x000548cc SW
        S.mem[(S.R14 + (0))] = S.R11
        -- 0x000548d0 SW
        S.mem[(S.R14 + (4))] = S.R11
        -- 0x000548d4 SW
        S.mem[(S.R14 + (8))] = S.R11
        -- 0x000548d8 SW
        S.mem[(S.R14 + (12))] = S.R11
        -- 0x000548dc ADDI
        S.R14 = BitAnd((S.R14 + (16)), 0xFFFFFFFF)
        -- 0x000548e0 BLTU
        if S.R14 < S.R13 then S.pc = 0x548cc else S.pc = 0x548e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x548cc] = 6

EsoDoom.AotBlocks[0x548e4] = function(S)
        -- 0x000548e4 BNE
        if S.R12 ~= S.R0 then S.pc = 0x548ec else S.pc = 0x548e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x548e4] = 1

EsoDoom.AotBlocks[0x548e8] = function(S)
        -- 0x000548e8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x548e8] = 1

EsoDoom.AotBlocks[0x548ec] = function(S)
        -- 0x000548ec SUB
        S.R13 = BitAnd((S.R6 - S.R12), 0xFFFFFFFF)
        -- 0x000548f0 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x000548f4 AUIPC
        S.R5 = 0x548f4
        -- 0x000548f8 ADD
        S.R13 = BitAnd((S.R13 + S.R5), 0xFFFFFFFF)
        -- 0x000548fc JALR
        do local t = S.R13 + (12); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x548ec] = 5

EsoDoom.AotBlocks[0x54940] = function(S)
        -- 0x00054940 ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0xff)
        -- 0x00054944 SLLI
        S.R13 = BitAnd((S.R11 * 256), 0xFFFFFFFF)
        -- 0x00054948 OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R11, S.R13), 0xFFFFFFFF)
        -- 0x0005494c SLLI
        S.R13 = BitAnd((S.R11 * 65536), 0xFFFFFFFF)
        -- 0x00054950 OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R11, S.R13), 0xFFFFFFFF)
        -- 0x00054954 JAL
        S.pc = 0x548c0
        return
end
EsoDoom.AotBlockInsnCounts[0x54940] = 6

EsoDoom.AotBlocks[0x54958] = function(S)
        -- 0x00054958 SLLI
        S.R13 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0005495c AUIPC
        S.R5 = 0x5495c
        -- 0x00054960 ADD
        S.R13 = BitAnd((S.R13 + S.R5), 0xFFFFFFFF)
        -- 0x00054964 ADDI
        S.R5 = BitAnd((S.R1 + (0)), 0xFFFFFFFF)
        -- 0x00054968 JALR
        do local t = S.R13 + (-96); S.R1 = 0x5496c; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54958] = 5

EsoDoom.AotBlocks[0x54984] = function(S)
        -- 0x00054984 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x00054988 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x3)
        -- 0x0005498c ADD
        S.R17 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x00054990 BNE
        if S.R15 ~= S.R0 then S.pc = 0x549fc else S.pc = 0x54994 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54984] = 4

EsoDoom.AotBlocks[0x54994] = function(S)
        -- 0x00054994 SLTIU
        S.R12 = (S.R12 < 0x4) and 1 or 0
        -- 0x00054998 BNE
        if S.R12 ~= S.R0 then S.pc = 0x549fc else S.pc = 0x5499c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54994] = 2

EsoDoom.AotBlocks[0x5499c] = function(S)
        -- 0x0005499c ANDI
        S.R15 = EsoDoom.BitAnd(S.R10, 0x3)
        -- 0x000549a0 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000549a4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x54a78 else S.pc = 0x549a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5499c] = 3

EsoDoom.AotBlocks[0x549a8] = function(S)
        -- 0x000549a8 ANDI
        S.R12 = EsoDoom.BitAnd(S.R17, 0xfffffffc)
        -- 0x000549ac SUB
        S.R13 = BitAnd((S.R12 - S.R14), 0xFFFFFFFF)
        -- 0x000549b0 ADDI
        S.R15 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x000549b4 BLT
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x54a1c else S.pc = 0x549b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x549a8] = 4

EsoDoom.AotBlocks[0x549b8] = function(S)
        -- 0x000549b8 ADDI
        S.R13 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000549bc ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000549c0 BGEU
        if S.R14 >= S.R12 then S.pc = 0x549f4 else S.pc = 0x549c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x549b8] = 3

EsoDoom.AotBlocks[0x549c4] = function(S)
        -- 0x000549c4 LW
        S.R16 = S.mem[(S.R13 + (0))] or 0
        -- 0x000549c8 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x000549cc ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x000549d0 SW
        S.mem[(S.R15 + (-4))] = S.R16
        -- 0x000549d4 BLTU
        if S.R15 < S.R12 then S.pc = 0x549c4 else S.pc = 0x549d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x549c4] = 5

EsoDoom.AotBlocks[0x549d8] = function(S)
        -- 0x000549d8 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x000549dc SUB
        S.R12 = BitAnd((S.R12 - S.R14), 0xFFFFFFFF)
        -- 0x000549e0 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xfffffffc)
        -- 0x000549e4 ADDI
        S.R11 = BitAnd((S.R11 + (4)), 0xFFFFFFFF)
        -- 0x000549e8 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x000549ec ADD
        S.R11 = BitAnd((S.R11 + S.R12), 0xFFFFFFFF)
        -- 0x000549f0 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x000549f4 BLTU
        if S.R14 < S.R17 then S.pc = 0x54a04 else S.pc = 0x549f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x549d8] = 8

EsoDoom.AotBlocks[0x549f4] = function(S)
        -- 0x000549f4 BLTU
        if S.R14 < S.R17 then S.pc = 0x54a04 else S.pc = 0x549f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x549f4] = 1

EsoDoom.AotBlocks[0x549f8] = function(S)
        -- 0x000549f8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x549f8] = 1

EsoDoom.AotBlocks[0x549fc] = function(S)
        -- 0x000549fc ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00054a00 BGEU
        if S.R10 >= S.R17 then S.pc = 0x549f8 else S.pc = 0x54a04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x549fc] = 2

EsoDoom.AotBlocks[0x54a04] = function(S)
        -- 0x00054a04 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054a08 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00054a0c ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00054a10 SB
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
        -- 0x00054a14 BNE
        if S.R17 ~= S.R14 then S.pc = 0x54a04 else S.pc = 0x54a18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54a04] = 5

EsoDoom.AotBlocks[0x54a18] = function(S)
        -- 0x00054a18 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54a18] = 1

EsoDoom.AotBlocks[0x54a1c] = function(S)
        -- 0x00054a1c LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x00054a20 LW
        S.R5 = S.mem[(S.R11 + (4))] or 0
        -- 0x00054a24 LW
        S.R31 = S.mem[(S.R11 + (8))] or 0
        -- 0x00054a28 LW
        S.R30 = S.mem[(S.R11 + (12))] or 0
        -- 0x00054a2c LW
        S.R29 = S.mem[(S.R11 + (16))] or 0
        -- 0x00054a30 LW
        S.R28 = S.mem[(S.R11 + (20))] or 0
        -- 0x00054a34 LW
        S.R6 = S.mem[(S.R11 + (24))] or 0
        -- 0x00054a38 LW
        S.R16 = S.mem[(S.R11 + (28))] or 0
        -- 0x00054a3c SW
        S.mem[(S.R14 + (0))] = S.R13
        -- 0x00054a40 LW
        S.R13 = S.mem[(S.R11 + (32))] or 0
        -- 0x00054a44 ADDI
        S.R14 = BitAnd((S.R14 + (36)), 0xFFFFFFFF)
        -- 0x00054a48 SW
        S.mem[(S.R14 + (-32))] = S.R5
        -- 0x00054a4c SW
        S.mem[(S.R14 + (-4))] = S.R13
        -- 0x00054a50 SW
        S.mem[(S.R14 + (-28))] = S.R31
        -- 0x00054a54 SUB
        S.R13 = BitAnd((S.R12 - S.R14), 0xFFFFFFFF)
        -- 0x00054a58 SW
        S.mem[(S.R14 + (-24))] = S.R30
        -- 0x00054a5c SW
        S.mem[(S.R14 + (-20))] = S.R29
        -- 0x00054a60 SW
        S.mem[(S.R14 + (-16))] = S.R28
        -- 0x00054a64 SW
        S.mem[(S.R14 + (-12))] = S.R6
        -- 0x00054a68 SW
        S.mem[(S.R14 + (-8))] = S.R16
        -- 0x00054a6c ADDI
        S.R11 = BitAnd((S.R11 + (36)), 0xFFFFFFFF)
        -- 0x00054a70 BLT
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x54a1c else S.pc = 0x54a74 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x54a1c] = 22

EsoDoom.AotBlocks[0x54a74] = function(S)
        -- 0x00054a74 JAL
        S.pc = 0x549b8
        return
end
EsoDoom.AotBlockInsnCounts[0x54a74] = 1

EsoDoom.AotBlocks[0x54a78] = function(S)
        -- 0x00054a78 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054a7c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00054a80 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x00054a84 SB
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
        -- 0x00054a88 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00054a8c BEQ
        if S.R15 == S.R0 then S.pc = 0x549a8 else S.pc = 0x54a90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54a78] = 6

EsoDoom.AotBlocks[0x54a90] = function(S)
        -- 0x00054a90 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054a94 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00054a98 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x00054a9c SB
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
        -- 0x00054aa0 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00054aa4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x54a78 else S.pc = 0x54aa8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54a90] = 6

EsoDoom.AotBlocks[0x54aa8] = function(S)
        -- 0x00054aa8 JAL
        S.pc = 0x549a8
        return
end
EsoDoom.AotBlockInsnCounts[0x54aa8] = 1

EsoDoom.AotBlocks[0x54aac] = function(S)
        -- 0x00054aac ANDI
        S.R15 = EsoDoom.BitAnd(S.R10, 0x3)
        -- 0x00054ab0 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00054ab4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x54b0c else S.pc = 0x54ab8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54aac] = 3

EsoDoom.AotBlocks[0x54ab8] = function(S)
        -- 0x00054ab8 LUI
        S.R13 = 0x7f7f8000
        -- 0x00054abc ADDI
        S.R13 = BitAnd((S.R13 + (-129)), 0xFFFFFFFF)
        -- 0x00054ac0 ADDI
        S.R11 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00054ac4 LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x00054ac8 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00054acc AND
        S.R15 = EsoDoom.BitAnd(S.R12, S.R13)
        -- 0x00054ad0 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00054ad4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00054ad8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00054adc BEQ
        if S.R15 == S.R11 then S.pc = 0x54ac4 else S.pc = 0x54ae0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54ab8] = 10

EsoDoom.AotBlocks[0x54ac0] = function(S)
        -- 0x00054ac0 ADDI
        S.R11 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00054ac4 LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x00054ac8 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00054acc AND
        S.R15 = EsoDoom.BitAnd(S.R12, S.R13)
        -- 0x00054ad0 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00054ad4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00054ad8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00054adc BEQ
        if S.R15 == S.R11 then S.pc = 0x54ac4 else S.pc = 0x54ae0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54ac0] = 8

EsoDoom.AotBlocks[0x54ac4] = function(S)
        -- 0x00054ac4 LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x00054ac8 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00054acc AND
        S.R15 = EsoDoom.BitAnd(S.R12, S.R13)
        -- 0x00054ad0 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00054ad4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00054ad8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00054adc BEQ
        if S.R15 == S.R11 then S.pc = 0x54ac4 else S.pc = 0x54ae0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54ac4] = 7

EsoDoom.AotBlocks[0x54ae0] = function(S)
        -- 0x00054ae0 LBU
        do local a = S.R14 + (-4); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054ae4 SUB
        S.R15 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x00054ae8 BEQ
        if S.R13 == S.R0 then S.pc = 0x54b30 else S.pc = 0x54aec end
        return
end
EsoDoom.AotBlockInsnCounts[0x54ae0] = 3

EsoDoom.AotBlocks[0x54aec] = function(S)
        -- 0x00054aec LBU
        do local a = S.R14 + (-3); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054af0 BEQ
        if S.R13 == S.R0 then S.pc = 0x54b28 else S.pc = 0x54af4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54aec] = 2

EsoDoom.AotBlocks[0x54af4] = function(S)
        -- 0x00054af4 LBU
        do local a = S.R14 + (-2); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054af8 SLTU
        S.R10 = (S.R0 < S.R10) and 1 or 0
        -- 0x00054afc ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00054b00 ADDI
        S.R10 = BitAnd((S.R10 + (-2)), 0xFFFFFFFF)
        -- 0x00054b04 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54af4] = 5

EsoDoom.AotBlocks[0x54b08] = function(S)
        -- 0x00054b08 BEQ
        if S.R13 == S.R0 then S.pc = 0x54ab8 else S.pc = 0x54b0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54b08] = 1

EsoDoom.AotBlocks[0x54b0c] = function(S)
        -- 0x00054b0c LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054b10 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00054b14 ANDI
        S.R13 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x00054b18 BNE
        if S.R15 ~= S.R0 then S.pc = 0x54b08 else S.pc = 0x54b1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54b0c] = 4

EsoDoom.AotBlocks[0x54b1c] = function(S)
        -- 0x00054b1c SUB
        S.R14 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x00054b20 ADDI
        S.R10 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00054b24 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54b1c] = 3

EsoDoom.AotBlocks[0x54b28] = function(S)
        -- 0x00054b28 ADDI
        S.R10 = BitAnd((S.R15 + (-3)), 0xFFFFFFFF)
        -- 0x00054b2c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54b28] = 2

EsoDoom.AotBlocks[0x54b30] = function(S)
        -- 0x00054b30 ADDI
        S.R10 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x00054b34 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54b30] = 2

EsoDoom.AotBlocks[0x54b38] = function(S)
        -- 0x00054b38 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R10, S.R11), 0xFFFFFFFF)
        -- 0x00054b3c ADDI
        S.R7 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00054b40 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x00054b44 BNE
        if S.R14 ~= S.R0 then S.pc = 0x54c44 else S.pc = 0x54b48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54b38] = 4

EsoDoom.AotBlocks[0x54b48] = function(S)
        -- 0x00054b48 LUI
        S.R15 = 0x7f7f8000
        -- 0x00054b4c ADDI
        S.R15 = BitAnd((S.R15 + (-129)), 0xFFFFFFFF)
        -- 0x00054b50 LW
        S.R12 = S.mem[(S.R10 + (0))] or 0
        -- 0x00054b54 LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x00054b58 AND
        S.R5 = EsoDoom.BitAnd(S.R12, S.R15)
        -- 0x00054b5c OR
        S.R6 = BitAnd(EsoDoom.BitOr(S.R12, S.R15), 0xFFFFFFFF)
        -- 0x00054b60 ADD
        S.R5 = BitAnd((S.R5 + S.R15), 0xFFFFFFFF)
        -- 0x00054b64 OR
        S.R5 = BitAnd(EsoDoom.BitOr(S.R5, S.R6), 0xFFFFFFFF)
        -- 0x00054b68 BNE
        if S.R5 ~= S.R7 then S.pc = 0x54c6c else S.pc = 0x54b6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54b48] = 9

EsoDoom.AotBlocks[0x54b50] = function(S)
        -- 0x00054b50 LW
        S.R12 = S.mem[(S.R10 + (0))] or 0
        -- 0x00054b54 LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x00054b58 AND
        S.R5 = EsoDoom.BitAnd(S.R12, S.R15)
        -- 0x00054b5c OR
        S.R6 = BitAnd(EsoDoom.BitOr(S.R12, S.R15), 0xFFFFFFFF)
        -- 0x00054b60 ADD
        S.R5 = BitAnd((S.R5 + S.R15), 0xFFFFFFFF)
        -- 0x00054b64 OR
        S.R5 = BitAnd(EsoDoom.BitOr(S.R5, S.R6), 0xFFFFFFFF)
        -- 0x00054b68 BNE
        if S.R5 ~= S.R7 then S.pc = 0x54c6c else S.pc = 0x54b6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54b50] = 7

EsoDoom.AotBlocks[0x54b6c] = function(S)
        -- 0x00054b6c BNE
        if S.R12 ~= S.R13 then S.pc = 0x54bf8 else S.pc = 0x54b70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54b6c] = 1

EsoDoom.AotBlocks[0x54b70] = function(S)
        -- 0x00054b70 LW
        S.R12 = S.mem[(S.R10 + (4))] or 0
        -- 0x00054b74 LW
        S.R13 = S.mem[(S.R11 + (4))] or 0
        -- 0x00054b78 AND
        S.R5 = EsoDoom.BitAnd(S.R12, S.R15)
        -- 0x00054b7c OR
        S.R6 = BitAnd(EsoDoom.BitOr(S.R12, S.R15), 0xFFFFFFFF)
        -- 0x00054b80 ADD
        S.R5 = BitAnd((S.R5 + S.R15), 0xFFFFFFFF)
        -- 0x00054b84 OR
        S.R5 = BitAnd(EsoDoom.BitOr(S.R5, S.R6), 0xFFFFFFFF)
        -- 0x00054b88 BNE
        if S.R5 ~= S.R7 then S.pc = 0x54c64 else S.pc = 0x54b8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54b70] = 7

EsoDoom.AotBlocks[0x54b8c] = function(S)
        -- 0x00054b8c BNE
        if S.R12 ~= S.R13 then S.pc = 0x54bf8 else S.pc = 0x54b90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54b8c] = 1

EsoDoom.AotBlocks[0x54b90] = function(S)
        -- 0x00054b90 LW
        S.R12 = S.mem[(S.R10 + (8))] or 0
        -- 0x00054b94 LW
        S.R13 = S.mem[(S.R11 + (8))] or 0
        -- 0x00054b98 AND
        S.R5 = EsoDoom.BitAnd(S.R12, S.R15)
        -- 0x00054b9c OR
        S.R6 = BitAnd(EsoDoom.BitOr(S.R12, S.R15), 0xFFFFFFFF)
        -- 0x00054ba0 ADD
        S.R5 = BitAnd((S.R5 + S.R15), 0xFFFFFFFF)
        -- 0x00054ba4 OR
        S.R5 = BitAnd(EsoDoom.BitOr(S.R5, S.R6), 0xFFFFFFFF)
        -- 0x00054ba8 BNE
        if S.R5 ~= S.R7 then S.pc = 0x54c78 else S.pc = 0x54bac end
        return
end
EsoDoom.AotBlockInsnCounts[0x54b90] = 7

EsoDoom.AotBlocks[0x54bac] = function(S)
        -- 0x00054bac BNE
        if S.R12 ~= S.R13 then S.pc = 0x54bf8 else S.pc = 0x54bb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54bac] = 1

EsoDoom.AotBlocks[0x54bb0] = function(S)
        -- 0x00054bb0 LW
        S.R12 = S.mem[(S.R10 + (12))] or 0
        -- 0x00054bb4 LW
        S.R13 = S.mem[(S.R11 + (12))] or 0
        -- 0x00054bb8 AND
        S.R5 = EsoDoom.BitAnd(S.R12, S.R15)
        -- 0x00054bbc OR
        S.R6 = BitAnd(EsoDoom.BitOr(S.R12, S.R15), 0xFFFFFFFF)
        -- 0x00054bc0 ADD
        S.R5 = BitAnd((S.R5 + S.R15), 0xFFFFFFFF)
        -- 0x00054bc4 OR
        S.R5 = BitAnd(EsoDoom.BitOr(S.R5, S.R6), 0xFFFFFFFF)
        -- 0x00054bc8 BNE
        if S.R5 ~= S.R7 then S.pc = 0x54c8c else S.pc = 0x54bcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x54bb0] = 7

EsoDoom.AotBlocks[0x54bcc] = function(S)
        -- 0x00054bcc BNE
        if S.R12 ~= S.R13 then S.pc = 0x54bf8 else S.pc = 0x54bd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54bcc] = 1

EsoDoom.AotBlocks[0x54bd0] = function(S)
        -- 0x00054bd0 LW
        S.R12 = S.mem[(S.R10 + (16))] or 0
        -- 0x00054bd4 LW
        S.R13 = S.mem[(S.R11 + (16))] or 0
        -- 0x00054bd8 AND
        S.R5 = EsoDoom.BitAnd(S.R12, S.R15)
        -- 0x00054bdc OR
        S.R6 = BitAnd(EsoDoom.BitOr(S.R12, S.R15), 0xFFFFFFFF)
        -- 0x00054be0 ADD
        S.R5 = BitAnd((S.R5 + S.R15), 0xFFFFFFFF)
        -- 0x00054be4 OR
        S.R5 = BitAnd(EsoDoom.BitOr(S.R5, S.R6), 0xFFFFFFFF)
        -- 0x00054be8 BNE
        if S.R5 ~= S.R7 then S.pc = 0x54ca0 else S.pc = 0x54bec end
        return
end
EsoDoom.AotBlockInsnCounts[0x54bd0] = 7

EsoDoom.AotBlocks[0x54bec] = function(S)
        -- 0x00054bec ADDI
        S.R10 = BitAnd((S.R10 + (20)), 0xFFFFFFFF)
        -- 0x00054bf0 ADDI
        S.R11 = BitAnd((S.R11 + (20)), 0xFFFFFFFF)
        -- 0x00054bf4 BEQ
        if S.R12 == S.R13 then S.pc = 0x54b50 else S.pc = 0x54bf8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54bec] = 3

EsoDoom.AotBlocks[0x54bf8] = function(S)
        -- 0x00054bf8 SLLI
        S.R14 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x00054bfc SLLI
        S.R15 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00054c00 BNE
        if S.R14 ~= S.R15 then S.pc = 0x54c1c else S.pc = 0x54c04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54bf8] = 3

EsoDoom.AotBlocks[0x54c04] = function(S)
        -- 0x00054c04 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x00054c08 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00054c0c SUB
        S.R10 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00054c10 ANDI
        S.R11 = EsoDoom.BitAnd(S.R10, 0xff)
        -- 0x00054c14 BNE
        if S.R11 ~= S.R0 then S.pc = 0x54c34 else S.pc = 0x54c18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54c04] = 5

EsoDoom.AotBlocks[0x54c18] = function(S)
        -- 0x00054c18 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54c18] = 1

EsoDoom.AotBlocks[0x54c1c] = function(S)
        -- 0x00054c1c SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00054c20 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00054c24 SUB
        S.R10 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00054c28 ANDI
        S.R11 = EsoDoom.BitAnd(S.R10, 0xff)
        -- 0x00054c2c BNE
        if S.R11 ~= S.R0 then S.pc = 0x54c34 else S.pc = 0x54c30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54c1c] = 5

EsoDoom.AotBlocks[0x54c30] = function(S)
        -- 0x00054c30 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54c30] = 1

EsoDoom.AotBlocks[0x54c34] = function(S)
        -- 0x00054c34 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xff)
        -- 0x00054c38 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x00054c3c SUB
        S.R10 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00054c40 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54c34] = 4

EsoDoom.AotBlocks[0x54c44] = function(S)
        -- 0x00054c44 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054c48 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054c4c ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00054c50 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00054c54 BNE
        if S.R12 ~= S.R13 then S.pc = 0x54c5c else S.pc = 0x54c58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54c44] = 5

EsoDoom.AotBlocks[0x54c58] = function(S)
        -- 0x00054c58 BNE
        if S.R12 ~= S.R0 then S.pc = 0x54c44 else S.pc = 0x54c5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54c58] = 1

EsoDoom.AotBlocks[0x54c5c] = function(S)
        -- 0x00054c5c SUB
        S.R10 = BitAnd((S.R12 - S.R13), 0xFFFFFFFF)
        -- 0x00054c60 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54c5c] = 2

EsoDoom.AotBlocks[0x54c64] = function(S)
        -- 0x00054c64 ADDI
        S.R10 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x00054c68 ADDI
        S.R11 = BitAnd((S.R11 + (4)), 0xFFFFFFFF)
        -- 0x00054c6c BNE
        if S.R12 ~= S.R13 then S.pc = 0x54c44 else S.pc = 0x54c70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54c64] = 3

EsoDoom.AotBlocks[0x54c6c] = function(S)
        -- 0x00054c6c BNE
        if S.R12 ~= S.R13 then S.pc = 0x54c44 else S.pc = 0x54c70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54c6c] = 1

EsoDoom.AotBlocks[0x54c70] = function(S)
        -- 0x00054c70 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00054c74 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54c70] = 2

EsoDoom.AotBlocks[0x54c78] = function(S)
        -- 0x00054c78 ADDI
        S.R10 = BitAnd((S.R10 + (8)), 0xFFFFFFFF)
        -- 0x00054c7c ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x00054c80 BNE
        if S.R12 ~= S.R13 then S.pc = 0x54c44 else S.pc = 0x54c84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54c78] = 3

EsoDoom.AotBlocks[0x54c84] = function(S)
        -- 0x00054c84 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00054c88 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54c84] = 2

EsoDoom.AotBlocks[0x54c8c] = function(S)
        -- 0x00054c8c ADDI
        S.R10 = BitAnd((S.R10 + (12)), 0xFFFFFFFF)
        -- 0x00054c90 ADDI
        S.R11 = BitAnd((S.R11 + (12)), 0xFFFFFFFF)
        -- 0x00054c94 BNE
        if S.R12 ~= S.R13 then S.pc = 0x54c44 else S.pc = 0x54c98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54c8c] = 3

EsoDoom.AotBlocks[0x54c98] = function(S)
        -- 0x00054c98 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00054c9c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54c98] = 2

EsoDoom.AotBlocks[0x54ca0] = function(S)
        -- 0x00054ca0 ADDI
        S.R10 = BitAnd((S.R10 + (16)), 0xFFFFFFFF)
        -- 0x00054ca4 ADDI
        S.R11 = BitAnd((S.R11 + (16)), 0xFFFFFFFF)
        -- 0x00054ca8 BNE
        if S.R12 ~= S.R13 then S.pc = 0x54c44 else S.pc = 0x54cac end
        return
end
EsoDoom.AotBlockInsnCounts[0x54ca0] = 3

EsoDoom.AotBlocks[0x54cac] = function(S)
        -- 0x00054cac ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00054cb0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54cac] = 2

EsoDoom.AotBlocks[0x54cb4] = function(S)
        -- 0x00054cb4 AUIPC
        S.R15 = 0x491cb4
        -- 0x00054cb8 FLD
        S.fpu.fld(10, S.R15 + (-1972))
        -- 0x00054cbc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54cb4] = 3

EsoDoom.AotBlocks[0x54cc0] = function(S)
        -- 0x00054cc0 AUIPC
        S.R15 = 0x491cc0
        -- 0x00054cc4 FLW
        S.fpu.flw(10, S.R15 + (-1872))
        -- 0x00054cc8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54cc0] = 3

EsoDoom.AotBlocks[0x54ccc] = function(S)
        -- 0x00054ccc ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00054cd0 FSD
        S.fpu.fsd(10, S.R2 + (8))
        -- 0x00054cd4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00054cd8 LUI
        S.R12 = 0x80000000
        -- 0x00054cdc ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00054ce0 SW
        S.mem[(S.R10 + (0))] = S.R0
        -- 0x00054ce4 AND
        S.R13 = EsoDoom.BitAnd(S.R12, S.R15)
        -- 0x00054ce8 LUI
        S.R16 = 0x7ff00000
        -- 0x00054cec LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00054cf0 BGEU
        if S.R13 >= S.R16 then S.pc = 0x54d58 else S.pc = 0x54cf4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54ccc] = 10

EsoDoom.AotBlocks[0x54cf4] = function(S)
        -- 0x00054cf4 OR
        S.R16 = BitAnd(EsoDoom.BitOr(S.R13, S.R14), 0xFFFFFFFF)
        -- 0x00054cf8 BEQ
        if S.R16 == S.R0 then S.pc = 0x54d58 else S.pc = 0x54cfc end
        return
end
EsoDoom.AotBlockInsnCounts[0x54cf4] = 2

EsoDoom.AotBlocks[0x54cfc] = function(S)
        -- 0x00054cfc SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R15, 20), 0xFFFFFFFF)
        -- 0x00054d00 ANDI
        S.R17 = EsoDoom.BitAnd(S.R17, 0x7ff)
        -- 0x00054d04 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00054d08 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00054d0c BNE
        if S.R17 ~= S.R0 then S.pc = 0x54d34 else S.pc = 0x54d10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54cfc] = 5

EsoDoom.AotBlocks[0x54d10] = function(S)
        -- 0x00054d10 AUIPC
        S.R13 = 0x490d10
        -- 0x00054d14 FLD
        S.fpu.fld(15, S.R13 + (2040))
        -- 0x00054d18 ADDI
        S.R16 = BitAnd((S.R0 + (-54)), 0xFFFFFFFF)
        -- 0x00054d1c OP_FP
        S.fpu.op_fp(15, 7, 10, 15, 9)
        -- 0x00054d20 FSD
        S.fpu.fsd(15, S.R2 + (8))
        -- 0x00054d24 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00054d28 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00054d2c AND
        S.R13 = EsoDoom.BitAnd(S.R12, S.R15)
        -- 0x00054d30 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00054d34 LUI
        S.R12 = 0x80100000
        -- 0x00054d38 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 20), 0xFFFFFFFF)
        -- 0x00054d3c ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00054d40 ADDI
        S.R13 = BitAnd((S.R13 + (-1022)), 0xFFFFFFFF)
        -- 0x00054d44 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R12)
        -- 0x00054d48 ADD
        S.R13 = BitAnd((S.R13 + S.R16), 0xFFFFFFFF)
        -- 0x00054d4c LUI
        S.R12 = 0x3fe00000
        -- 0x00054d50 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R11, S.R12), 0xFFFFFFFF)
        -- 0x00054d54 SW
        S.mem[(S.R10 + (0))] = S.R13
        -- 0x00054d58 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00054d5c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00054d60 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00054d64 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00054d68 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54d10] = 23

EsoDoom.AotBlocks[0x54d34] = function(S)
        -- 0x00054d34 LUI
        S.R12 = 0x80100000
        -- 0x00054d38 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 20), 0xFFFFFFFF)
        -- 0x00054d3c ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00054d40 ADDI
        S.R13 = BitAnd((S.R13 + (-1022)), 0xFFFFFFFF)
        -- 0x00054d44 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R12)
        -- 0x00054d48 ADD
        S.R13 = BitAnd((S.R13 + S.R16), 0xFFFFFFFF)
        -- 0x00054d4c LUI
        S.R12 = 0x3fe00000
        -- 0x00054d50 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R11, S.R12), 0xFFFFFFFF)
        -- 0x00054d54 SW
        S.mem[(S.R10 + (0))] = S.R13
        -- 0x00054d58 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00054d5c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00054d60 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00054d64 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00054d68 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54d34] = 14

EsoDoom.AotBlocks[0x54d58] = function(S)
        -- 0x00054d58 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00054d5c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00054d60 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00054d64 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00054d68 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54d58] = 5

EsoDoom.AotBlocks[0x54d6c] = function(S)
        -- 0x00054d6c ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00054d70 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00054d74 ADDI
        S.R8 = BitAnd((S.R3 + (-1328)), 0xFFFFFFFF)
        -- 0x00054d78 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00054d7c ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00054d80 LW
        S.R10 = S.mem[(S.R8 + (0))] or 0
        -- 0x00054d84 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00054d88 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00054d8c SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x00054d90 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00054d94 ADDI
        S.R18 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00054d98 ADDI
        S.R19 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00054d9c JAL
        S.R1 = 0x54da0
        S.pc = 0x54764
        return
end
EsoDoom.AotBlockInsnCounts[0x54d6c] = 13

EsoDoom.AotBlocks[0x54da0] = function(S)
        -- 0x00054da0 LW
        S.R15 = S.mem[(S.R3 + (808))] or 0
        -- 0x00054da4 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00054da8 BEQ
        if S.R15 == S.R0 then S.pc = 0x54e30 else S.pc = 0x54dac end
        return
end
EsoDoom.AotBlockInsnCounts[0x54da0] = 3

EsoDoom.AotBlocks[0x54dac] = function(S)
        -- 0x00054dac LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x00054db0 ADDI
        S.R13 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x00054db4 LW
        S.R10 = S.mem[(S.R8 + (0))] or 0
        -- 0x00054db8 BLT
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x54e40 else S.pc = 0x54dbc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x54dac] = 4

EsoDoom.AotBlocks[0x54dbc] = function(S)
        -- 0x00054dbc SLLI
        S.R13 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00054dc0 BNE
        if S.R9 ~= S.R0 then S.pc = 0x54df8 else S.pc = 0x54dc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54dbc] = 2

EsoDoom.AotBlocks[0x54dc4] = function(S)
        -- 0x00054dc4 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00054dc8 SW
        S.mem[(S.R15 + (4))] = S.R14
        -- 0x00054dcc ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00054dd0 SW
        S.mem[(S.R15 + (8))] = S.R11
        -- 0x00054dd4 JAL
        S.R1 = 0x54dd8
        S.pc = 0x54768
        return
end
EsoDoom.AotBlockInsnCounts[0x54dc4] = 5

EsoDoom.AotBlocks[0x54dd8] = function(S)
        -- 0x00054dd8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00054ddc LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00054de0 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00054de4 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00054de8 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00054dec LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00054df0 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00054df4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54dd8] = 8

EsoDoom.AotBlocks[0x54ddc] = function(S)
        -- 0x00054ddc LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00054de0 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00054de4 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00054de8 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00054dec LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00054df0 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00054df4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54ddc] = 7

EsoDoom.AotBlocks[0x54df8] = function(S)
        -- 0x00054df8 ADD
        S.R17 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00054dfc SW
        S.mem[(S.R17 + (136))] = S.R18
        -- 0x00054e00 LW
        S.R16 = S.mem[(S.R15 + (392))] or 0
        -- 0x00054e04 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00054e08 SLL
        S.R12 = BitAnd((S.R12 * 2^(S.R14 % 0x20)), 0xFFFFFFFF)
        -- 0x00054e0c OR
        S.R16 = BitAnd(EsoDoom.BitOr(S.R16, S.R12), 0xFFFFFFFF)
        -- 0x00054e10 SW
        S.mem[(S.R15 + (392))] = S.R16
        -- 0x00054e14 SW
        S.mem[(S.R17 + (264))] = S.R19
        -- 0x00054e18 ADDI
        S.R16 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00054e1c BNE
        if S.R9 ~= S.R16 then S.pc = 0x54dc4 else S.pc = 0x54e20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54df8] = 10

EsoDoom.AotBlocks[0x54e20] = function(S)
        -- 0x00054e20 LW
        S.R16 = S.mem[(S.R15 + (396))] or 0
        -- 0x00054e24 OR
        S.R12 = BitAnd(EsoDoom.BitOr(S.R16, S.R12), 0xFFFFFFFF)
        -- 0x00054e28 SW
        S.mem[(S.R15 + (396))] = S.R12
        -- 0x00054e2c JAL
        S.pc = 0x54dc4
        return
end
EsoDoom.AotBlockInsnCounts[0x54e20] = 4

EsoDoom.AotBlocks[0x54e30] = function(S)
        -- 0x00054e30 AUIPC
        S.R15 = 0x4cbe30
        -- 0x00054e34 ADDI
        S.R15 = BitAnd((S.R15 + (420)), 0xFFFFFFFF)
        -- 0x00054e38 SW
        S.mem[(S.R3 + (808))] = S.R15
        -- 0x00054e3c JAL
        S.pc = 0x54dac
        return
end
EsoDoom.AotBlockInsnCounts[0x54e30] = 4

EsoDoom.AotBlocks[0x54e40] = function(S)
        -- 0x00054e40 JAL
        S.R1 = 0x54e44
        S.pc = 0x54768
        return
end
EsoDoom.AotBlockInsnCounts[0x54e40] = 1

EsoDoom.AotBlocks[0x54e44] = function(S)
        -- 0x00054e44 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00054e48 JAL
        S.pc = 0x54ddc
        return
end
EsoDoom.AotBlockInsnCounts[0x54e44] = 2

EsoDoom.AotBlocks[0x54e4c] = function(S)
        -- 0x00054e4c ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00054e50 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x00054e54 ADDI
        S.R23 = BitAnd((S.R3 + (-1328)), 0xFFFFFFFF)
        -- 0x00054e58 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00054e5c ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00054e60 LW
        S.R10 = S.mem[(S.R23 + (0))] or 0
        -- 0x00054e64 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00054e68 ADDI
        S.R20 = BitAnd((S.R3 + (808)), 0xFFFFFFFF)
        -- 0x00054e6c SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00054e70 SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x00054e74 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00054e78 ADDI
        S.R24 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00054e7c JAL
        S.R1 = 0x54e80
        S.pc = 0x54764
        return
end
EsoDoom.AotBlockInsnCounts[0x54e4c] = 13

EsoDoom.AotBlocks[0x54e80] = function(S)
        -- 0x00054e80 LW
        S.R18 = S.mem[(S.R20 + (0))] or 0
        -- 0x00054e84 BEQ
        if S.R18 == S.R0 then S.pc = 0x54f1c else S.pc = 0x54e88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54e80] = 2

EsoDoom.AotBlocks[0x54e88] = function(S)
        -- 0x00054e88 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00054e8c SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00054e90 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00054e94 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00054e98 SW
        S.mem[(S.R2 + (4))] = S.R25
        -- 0x00054e9c ADDI
        S.R19 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00054ea0 ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00054ea4 LW
        S.R9 = S.mem[(S.R18 + (4))] or 0
        -- 0x00054ea8 ADDI
        S.R8 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x00054eac BLT
        do local a = S.R8; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x54f08 else S.pc = 0x54eb0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x54e88] = 10

EsoDoom.AotBlocks[0x54eb0] = function(S)
        -- 0x00054eb0 SLLI
        S.R9 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x00054eb4 ADD
        S.R9 = BitAnd((S.R18 + S.R9), 0xFFFFFFFF)
        -- 0x00054eb8 BNE
        if S.R24 ~= S.R0 then S.pc = 0x54f40 else S.pc = 0x54ebc end
        return
end
EsoDoom.AotBlockInsnCounts[0x54eb0] = 3

EsoDoom.AotBlocks[0x54eb8] = function(S)
        -- 0x00054eb8 BNE
        if S.R24 ~= S.R0 then S.pc = 0x54f40 else S.pc = 0x54ebc end
        return
end
EsoDoom.AotBlockInsnCounts[0x54eb8] = 1

EsoDoom.AotBlocks[0x54ebc] = function(S)
        -- 0x00054ebc LW
        S.R15 = S.mem[(S.R18 + (4))] or 0
        -- 0x00054ec0 LW
        S.R13 = S.mem[(S.R9 + (4))] or 0
        -- 0x00054ec4 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00054ec8 BEQ
        if S.R15 == S.R8 then S.pc = 0x54f98 else S.pc = 0x54ecc end
        return
end
EsoDoom.AotBlockInsnCounts[0x54ebc] = 4

EsoDoom.AotBlocks[0x54ecc] = function(S)
        -- 0x00054ecc SW
        S.mem[(S.R9 + (4))] = S.R0
        -- 0x00054ed0 BEQ
        if S.R13 == S.R0 then S.pc = 0x54efc else S.pc = 0x54ed4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54ecc] = 2

EsoDoom.AotBlocks[0x54ed0] = function(S)
        -- 0x00054ed0 BEQ
        if S.R13 == S.R0 then S.pc = 0x54efc else S.pc = 0x54ed4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54ed0] = 1

EsoDoom.AotBlocks[0x54ed4] = function(S)
        -- 0x00054ed4 LW
        S.R15 = S.mem[(S.R18 + (392))] or 0
        -- 0x00054ed8 SLL
        S.R14 = BitAnd((S.R21 * 2^(S.R8 % 0x20)), 0xFFFFFFFF)
        -- 0x00054edc LW
        S.R25 = S.mem[(S.R18 + (4))] or 0
        -- 0x00054ee0 AND
        S.R15 = EsoDoom.BitAnd(S.R14, S.R15)
        -- 0x00054ee4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x54f68 else S.pc = 0x54ee8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54ed4] = 5

EsoDoom.AotBlocks[0x54ee8] = function(S)
        -- 0x00054ee8 JALR
        do local t = S.R13 + (0); S.R1 = 0x54eec; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54ee8] = 1

EsoDoom.AotBlocks[0x54efc] = function(S)
        -- 0x00054efc ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x00054f00 ADDI
        S.R9 = BitAnd((S.R9 + (-4)), 0xFFFFFFFF)
        -- 0x00054f04 BNE
        if S.R8 ~= S.R19 then S.pc = 0x54eb8 else S.pc = 0x54f08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54efc] = 3

EsoDoom.AotBlocks[0x54f08] = function(S)
        -- 0x00054f08 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00054f0c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00054f10 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00054f14 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00054f18 LW
        S.R25 = S.mem[(S.R2 + (4))] or 0
        -- 0x00054f1c LW
        S.R10 = S.mem[(S.R23 + (0))] or 0
        -- 0x00054f20 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00054f24 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00054f28 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00054f2c LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00054f30 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00054f34 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x00054f38 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00054f3c JAL
        S.pc = 0x54768
        return
end
EsoDoom.AotBlockInsnCounts[0x54f08] = 14

EsoDoom.AotBlocks[0x54f1c] = function(S)
        -- 0x00054f1c LW
        S.R10 = S.mem[(S.R23 + (0))] or 0
        -- 0x00054f20 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00054f24 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00054f28 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00054f2c LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00054f30 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00054f34 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x00054f38 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00054f3c JAL
        S.pc = 0x54768
        return
end
EsoDoom.AotBlockInsnCounts[0x54f1c] = 9

EsoDoom.AotBlocks[0x54f40] = function(S)
        -- 0x00054f40 LW
        S.R15 = S.mem[(S.R9 + (260))] or 0
        -- 0x00054f44 ADDI
        S.R14 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x00054f48 BEQ
        if S.R24 == S.R15 then S.pc = 0x54ebc else S.pc = 0x54f4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54f40] = 3

EsoDoom.AotBlocks[0x54f4c] = function(S)
        -- 0x00054f4c ADDI
        S.R8 = BitAnd((S.R8 + (-2)), 0xFFFFFFFF)
        -- 0x00054f50 BEQ
        if S.R14 == S.R19 then S.pc = 0x54f08 else S.pc = 0x54f54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54f4c] = 2

EsoDoom.AotBlocks[0x54f54] = function(S)
        -- 0x00054f54 LW
        S.R15 = S.mem[(S.R9 + (256))] or 0
        -- 0x00054f58 BEQ
        if S.R15 == S.R24 then S.pc = 0x54fa0 else S.pc = 0x54f5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54f54] = 2

EsoDoom.AotBlocks[0x54f5c] = function(S)
        -- 0x00054f5c ADDI
        S.R9 = BitAnd((S.R9 + (-8)), 0xFFFFFFFF)
        -- 0x00054f60 BNE
        if S.R8 ~= S.R19 then S.pc = 0x54f40 else S.pc = 0x54f64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54f5c] = 2

EsoDoom.AotBlocks[0x54f64] = function(S)
        -- 0x00054f64 JAL
        S.pc = 0x54f08
        return
end
EsoDoom.AotBlockInsnCounts[0x54f64] = 1

EsoDoom.AotBlocks[0x54f68] = function(S)
        -- 0x00054f68 LW
        S.R15 = S.mem[(S.R18 + (396))] or 0
        -- 0x00054f6c LW
        S.R11 = S.mem[(S.R9 + (132))] or 0
        -- 0x00054f70 AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R15)
        -- 0x00054f74 BNE
        if S.R14 ~= S.R0 then S.pc = 0x54fac else S.pc = 0x54f78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54f68] = 4

EsoDoom.AotBlocks[0x54f78] = function(S)
        -- 0x00054f78 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00054f7c JALR
        do local t = S.R13 + (0); S.R1 = 0x54f80; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54f78] = 2

EsoDoom.AotBlocks[0x54f98] = function(S)
        -- 0x00054f98 SW
        S.mem[(S.R18 + (4))] = S.R8
        -- 0x00054f9c JAL
        S.pc = 0x54ed0
        return
end
EsoDoom.AotBlockInsnCounts[0x54f98] = 2

EsoDoom.AotBlocks[0x54fa0] = function(S)
        -- 0x00054fa0 ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00054fa4 ADDI
        S.R9 = BitAnd((S.R9 + (-4)), 0xFFFFFFFF)
        -- 0x00054fa8 JAL
        S.pc = 0x54ebc
        return
end
EsoDoom.AotBlockInsnCounts[0x54fa0] = 3

EsoDoom.AotBlocks[0x54fac] = function(S)
        -- 0x00054fac ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00054fb0 JALR
        do local t = S.R13 + (0); S.R1 = 0x54fb4; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54fac] = 2

EsoDoom.AotBlocks[0x54fb8] = function(S)
        -- 0x00054fb8 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x00054fbc SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x00054fc0 LW
        S.R15 = S.mem[(S.R10 + (16))] or 0
        -- 0x00054fc4 LW
        S.R9 = S.mem[(S.R11 + (16))] or 0
        -- 0x00054fc8 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x00054fcc BLT
        do local a = S.R15; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x551e8 else S.pc = 0x54fd0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x54fb8] = 6

EsoDoom.AotBlocks[0x54fd0] = function(S)
        -- 0x00054fd0 ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x00054fd4 SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x00054fd8 SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x00054fdc SLLI
        S.R22 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x00054fe0 ADDI
        S.R23 = BitAnd((S.R11 + (20)), 0xFFFFFFFF)
        -- 0x00054fe4 SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x00054fe8 SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x00054fec ADD
        S.R18 = BitAnd((S.R23 + S.R22), 0xFFFFFFFF)
        -- 0x00054ff0 ADDI
        S.R19 = BitAnd((S.R10 + (20)), 0xFFFFFFFF)
        -- 0x00054ff4 SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x00054ff8 ADD
        S.R22 = BitAnd((S.R19 + S.R22), 0xFFFFFFFF)
        -- 0x00054ffc LW
        S.R21 = S.mem[(S.R18 + (0))] or 0
        -- 0x00055000 SW
        S.mem[(S.R2 + (40))] = S.R24
        -- 0x00055004 LW
        S.R24 = S.mem[(S.R22 + (0))] or 0
        -- 0x00055008 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x0005500c SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x00055010 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x00055014 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00055018 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005501c ADDI
        S.R10 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00055020 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x00055024 JAL
        S.R1 = 0x55028
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x54fd0] = 22

EsoDoom.AotBlocks[0x55028] = function(S)
        -- 0x00055028 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005502c BLTU
        if S.R24 < S.R21 then S.pc = 0x5510c else S.pc = 0x55030 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55028] = 2

EsoDoom.AotBlocks[0x55030] = function(S)
        -- 0x00055030 SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x00055034 SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x00055038 SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x0005503c ADDI
        S.R26 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00055040 ADDI
        S.R25 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00055044 ADDI
        S.R24 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055048 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005504c LW
        S.R27 = S.mem[(S.R26 + (0))] or 0
        -- 0x00055050 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055054 ADDI
        S.R25 = BitAnd((S.R25 + (4)), 0xFFFFFFFF)
        -- 0x00055058 SLLI
        S.R10 = BitAnd((S.R27 * 65536), 0xFFFFFFFF)
        -- 0x0005505c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00055060 JAL
        S.R1 = 0x55064
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x55030] = 13

EsoDoom.AotBlocks[0x5504c] = function(S)
        -- 0x0005504c LW
        S.R27 = S.mem[(S.R26 + (0))] or 0
        -- 0x00055050 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055054 ADDI
        S.R25 = BitAnd((S.R25 + (4)), 0xFFFFFFFF)
        -- 0x00055058 SLLI
        S.R10 = BitAnd((S.R27 * 65536), 0xFFFFFFFF)
        -- 0x0005505c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00055060 JAL
        S.R1 = 0x55064
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x5504c] = 6

EsoDoom.AotBlocks[0x55064] = function(S)
        -- 0x00055064 ADD
        S.R24 = BitAnd((S.R10 + S.R24), 0xFFFFFFFF)
        -- 0x00055068 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005506c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R27, 16), 0xFFFFFFFF)
        -- 0x00055070 JAL
        S.R1 = 0x55074
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x55064] = 4

EsoDoom.AotBlocks[0x55074] = function(S)
        -- 0x00055074 LW
        S.R13 = S.mem[(S.R25 + (-4))] or 0
        -- 0x00055078 SLLI
        S.R15 = BitAnd((S.R24 * 65536), 0xFFFFFFFF)
        -- 0x0005507c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00055080 SLLI
        S.R14 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00055084 SRLI
        S.R24 = BitAnd(EsoDoom.BitRShift(S.R24, 16), 0xFFFFFFFF)
        -- 0x00055088 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x0005508c ADD
        S.R10 = BitAnd((S.R10 + S.R24), 0xFFFFFFFF)
        -- 0x00055090 SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00055094 ADD
        S.R14 = BitAnd((S.R14 + S.R21), 0xFFFFFFFF)
        -- 0x00055098 SLLI
        S.R12 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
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
        -- 0x000550b4 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x000550b8 SLLI
        S.R13 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000550bc OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R13, S.R14), 0xFFFFFFFF)
        -- 0x000550c0 ADDI
        S.R26 = BitAnd((S.R26 + (4)), 0xFFFFFFFF)
        -- 0x000550c4 SW
        S.mem[(S.R25 + (-4))] = S.R14
        -- 0x000550c8 SRLI
        S.R24 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x000550cc SRAI
        S.R21 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000550d0 BGEU
        if S.R18 >= S.R26 then S.pc = 0x5504c else S.pc = 0x550d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55074] = 24

EsoDoom.AotBlocks[0x55078] = function(S)
        -- 0x00055078 SLLI
        S.R15 = BitAnd((S.R24 * 65536), 0xFFFFFFFF)
        -- 0x0005507c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00055080 SLLI
        S.R14 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00055084 SRLI
        S.R24 = BitAnd(EsoDoom.BitRShift(S.R24, 16), 0xFFFFFFFF)
        -- 0x00055088 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x0005508c ADD
        S.R10 = BitAnd((S.R10 + S.R24), 0xFFFFFFFF)
        -- 0x00055090 SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00055094 ADD
        S.R14 = BitAnd((S.R14 + S.R21), 0xFFFFFFFF)
        -- 0x00055098 SLLI
        S.R12 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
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
        -- 0x000550b4 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x000550b8 SLLI
        S.R13 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000550bc OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R13, S.R14), 0xFFFFFFFF)
        -- 0x000550c0 ADDI
        S.R26 = BitAnd((S.R26 + (4)), 0xFFFFFFFF)
        -- 0x000550c4 SW
        S.mem[(S.R25 + (-4))] = S.R14
        -- 0x000550c8 SRLI
        S.R24 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x000550cc SRAI
        S.R21 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000550d0 BGEU
        if S.R18 >= S.R26 then S.pc = 0x5504c else S.pc = 0x550d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55078] = 23

EsoDoom.AotBlocks[0x550d4] = function(S)
        -- 0x000550d4 LW
        S.R15 = S.mem[(S.R22 + (0))] or 0
        -- 0x000550d8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x551fc else S.pc = 0x550dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x550d4] = 2

EsoDoom.AotBlocks[0x550dc] = function(S)
        -- 0x000550dc ADDI
        S.R22 = BitAnd((S.R22 + (-4)), 0xFFFFFFFF)
        -- 0x000550e0 BLTU
        if S.R19 < S.R22 then S.pc = 0x550f0 else S.pc = 0x550e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x550dc] = 2

EsoDoom.AotBlocks[0x550e4] = function(S)
        -- 0x000550e4 JAL
        S.pc = 0x550fc
        return
end
EsoDoom.AotBlockInsnCounts[0x550e4] = 1

EsoDoom.AotBlocks[0x550e8] = function(S)
        -- 0x000550e8 ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x000550ec BGEU
        if S.R19 >= S.R22 then S.pc = 0x550fc else S.pc = 0x550f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x550e8] = 2

EsoDoom.AotBlocks[0x550f0] = function(S)
        -- 0x000550f0 LW
        S.R15 = S.mem[(S.R22 + (0))] or 0
        -- 0x000550f4 ADDI
        S.R22 = BitAnd((S.R22 + (-4)), 0xFFFFFFFF)
        -- 0x000550f8 BEQ
        if S.R15 == S.R0 then S.pc = 0x550e8 else S.pc = 0x550fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x550f0] = 3

EsoDoom.AotBlocks[0x550fc] = function(S)
        -- 0x000550fc LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x00055100 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x00055104 LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x00055108 SW
        S.mem[(S.R20 + (16))] = S.R9
        -- 0x0005510c LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00055110 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00055114 JAL
        S.R1 = 0x55118
        S.pc = 0x581a4
        return
end
EsoDoom.AotBlockInsnCounts[0x550fc] = 7

EsoDoom.AotBlocks[0x5510c] = function(S)
        -- 0x0005510c LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00055110 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00055114 JAL
        S.R1 = 0x55118
        S.pc = 0x581a4
        return
end
EsoDoom.AotBlockInsnCounts[0x5510c] = 3

EsoDoom.AotBlocks[0x55118] = function(S)
        -- 0x00055118 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x551b4 else S.pc = 0x5511c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55118] = 1

EsoDoom.AotBlocks[0x5511c] = function(S)
        -- 0x0005511c ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00055120 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00055124 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055128 LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x0005512c LW
        S.R12 = S.mem[(S.R23 + (0))] or 0
        -- 0x00055130 ADDI
        S.R11 = BitAnd((S.R11 + (4)), 0xFFFFFFFF)
        -- 0x00055134 SLLI
        S.R14 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00055138 SLLI
        S.R10 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x0005513c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00055140 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00055144 SUB
        S.R14 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x00055148 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0005514c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00055150 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x00055154 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00055158 SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x0005515c ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00055160 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00055164 SLLI
        S.R13 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00055168 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x0005516c OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R13, S.R14), 0xFFFFFFFF)
        -- 0x00055170 ADDI
        S.R23 = BitAnd((S.R23 + (4)), 0xFFFFFFFF)
        -- 0x00055174 SW
        S.mem[(S.R11 + (-4))] = S.R14
        -- 0x00055178 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0005517c BGEU
        if S.R18 >= S.R23 then S.pc = 0x55128 else S.pc = 0x55180 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5511c] = 25

EsoDoom.AotBlocks[0x55128] = function(S)
        -- 0x00055128 LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x0005512c LW
        S.R12 = S.mem[(S.R23 + (0))] or 0
        -- 0x00055130 ADDI
        S.R11 = BitAnd((S.R11 + (4)), 0xFFFFFFFF)
        -- 0x00055134 SLLI
        S.R14 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00055138 SLLI
        S.R10 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x0005513c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00055140 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00055144 SUB
        S.R14 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x00055148 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0005514c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00055150 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x00055154 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00055158 SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x0005515c ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00055160 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00055164 SLLI
        S.R13 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00055168 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x0005516c OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R13, S.R14), 0xFFFFFFFF)
        -- 0x00055170 ADDI
        S.R23 = BitAnd((S.R23 + (4)), 0xFFFFFFFF)
        -- 0x00055174 SW
        S.mem[(S.R11 + (-4))] = S.R14
        -- 0x00055178 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0005517c BGEU
        if S.R18 >= S.R23 then S.pc = 0x55128 else S.pc = 0x55180 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55128] = 22

EsoDoom.AotBlocks[0x55180] = function(S)
        -- 0x00055180 SLLI
        S.R15 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x00055184 ADD
        S.R15 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x00055188 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0005518c BNE
        if S.R14 ~= S.R0 then S.pc = 0x551b4 else S.pc = 0x55190 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55180] = 4

EsoDoom.AotBlocks[0x55190] = function(S)
        -- 0x00055190 ADDI
        S.R15 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x00055194 BLTU
        if S.R19 < S.R15 then S.pc = 0x551a4 else S.pc = 0x55198 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55190] = 2

EsoDoom.AotBlocks[0x55198] = function(S)
        -- 0x00055198 JAL
        S.pc = 0x551b0
        return
end
EsoDoom.AotBlockInsnCounts[0x55198] = 1

EsoDoom.AotBlocks[0x5519c] = function(S)
        -- 0x0005519c ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x000551a0 BGEU
        if S.R19 >= S.R15 then S.pc = 0x551b0 else S.pc = 0x551a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5519c] = 2

EsoDoom.AotBlocks[0x551a4] = function(S)
        -- 0x000551a4 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x000551a8 ADDI
        S.R15 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x000551ac BEQ
        if S.R14 == S.R0 then S.pc = 0x5519c else S.pc = 0x551b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x551a4] = 3

EsoDoom.AotBlocks[0x551b0] = function(S)
        -- 0x000551b0 SW
        S.mem[(S.R20 + (16))] = S.R9
        -- 0x000551b4 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x000551b8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000551bc LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x000551c0 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x000551c4 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x000551c8 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x000551cc LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x000551d0 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x000551d4 LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x000551d8 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x000551dc LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x000551e0 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x000551e4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x551b0] = 14

EsoDoom.AotBlocks[0x551b4] = function(S)
        -- 0x000551b4 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x000551b8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000551bc LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x000551c0 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x000551c4 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x000551c8 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x000551cc LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x000551d0 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x000551d4 LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x000551d8 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x000551dc LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x000551e0 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x000551e4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x551b4] = 13

EsoDoom.AotBlocks[0x551e8] = function(S)
        -- 0x000551e8 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x000551ec LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x000551f0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000551f4 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x000551f8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x551e8] = 5

EsoDoom.AotBlocks[0x551fc] = function(S)
        -- 0x000551fc LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00055200 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00055204 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x00055208 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005520c LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x00055210 JAL
        S.R1 = 0x55214
        S.pc = 0x581a4
        return
end
EsoDoom.AotBlockInsnCounts[0x551fc] = 6

EsoDoom.AotBlocks[0x55214] = function(S)
        -- 0x00055214 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5511c else S.pc = 0x55218 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55214] = 1

EsoDoom.AotBlocks[0x55218] = function(S)
        -- 0x00055218 JAL
        S.pc = 0x551b4
        return
end
EsoDoom.AotBlockInsnCounts[0x55218] = 1

EsoDoom.AotBlocks[0x5521c] = function(S)
        -- 0x0005521c ADDI
        S.R2 = BitAnd((S.R2 + (-128)), 0xFFFFFFFF)
        -- 0x00055220 FSD
        S.fpu.fsd(10, S.R2 + (0))
        -- 0x00055224 SW
        S.mem[(S.R2 + (104))] = S.R20
        -- 0x00055228 SW
        S.mem[(S.R2 + (100))] = S.R21
        -- 0x0005522c LW
        S.R20 = S.mem[(S.R2 + (0))] or 0
        -- 0x00055230 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x00055234 LW
        S.R16 = S.mem[(S.R10 + (56))] or 0
        -- 0x00055238 SW
        S.mem[(S.R2 + (120))] = S.R8
        -- 0x0005523c SW
        S.mem[(S.R2 + (116))] = S.R9
        -- 0x00055240 SW
        S.mem[(S.R2 + (112))] = S.R18
        -- 0x00055244 SW
        S.mem[(S.R2 + (92))] = S.R23
        -- 0x00055248 SW
        S.mem[(S.R2 + (88))] = S.R24
        -- 0x0005524c SW
        S.mem[(S.R2 + (124))] = S.R1
        -- 0x00055250 SW
        S.mem[(S.R2 + (108))] = S.R19
        -- 0x00055254 SW
        S.mem[(S.R2 + (24))] = S.R13
        -- 0x00055258 SW
        S.mem[(S.R2 + (0))] = S.R20
        -- 0x0005525c SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x00055260 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00055264 ADDI
        S.R18 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00055268 ADDI
        S.R23 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005526c ADDI
        S.R9 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00055270 ADDI
        S.R24 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00055274 BEQ
        if S.R16 == S.R0 then S.pc = 0x55298 else S.pc = 0x55278 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5521c] = 23

EsoDoom.AotBlocks[0x55278] = function(S)
        -- 0x00055278 LW
        S.R14 = S.mem[(S.R10 + (60))] or 0
        -- 0x0005527c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055280 ADDI
        S.R11 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00055284 SLL
        S.R15 = BitAnd((S.R15 * 2^(S.R14 % 0x20)), 0xFFFFFFFF)
        -- 0x00055288 SW
        S.mem[(S.R16 + (4))] = S.R14
        -- 0x0005528c SW
        S.mem[(S.R16 + (8))] = S.R15
        -- 0x00055290 JAL
        S.R1 = 0x55294
        S.pc = 0x5769c
        return
end
EsoDoom.AotBlockInsnCounts[0x55278] = 7

EsoDoom.AotBlocks[0x55294] = function(S)
        -- 0x00055294 SW
        S.mem[(S.R8 + (56))] = S.R0
        -- 0x00055298 ADDI
        S.R19 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005529c ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000552a0 BGE
        do local a = S.R21; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x552b4 else S.pc = 0x552a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55294] = 4

EsoDoom.AotBlocks[0x55298] = function(S)
        -- 0x00055298 ADDI
        S.R19 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005529c ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000552a0 BGE
        do local a = S.R21; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x552b4 else S.pc = 0x552a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55298] = 3

EsoDoom.AotBlocks[0x552a4] = function(S)
        -- 0x000552a4 SLLI
        S.R19 = BitAnd((S.R21 * 2), 0xFFFFFFFF)
        -- 0x000552a8 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R19, 1), 0xFFFFFFFF)
        -- 0x000552ac SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x000552b0 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000552b4 LUI
        S.R15 = 0x7ff00000
        -- 0x000552b8 SW
        S.mem[(S.R9 + (0))] = S.R13
        -- 0x000552bc AND
        S.R14 = EsoDoom.BitAnd(S.R19, S.R15)
        -- 0x000552c0 BEQ
        if S.R14 == S.R15 then S.pc = 0x5557c else S.pc = 0x552c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x552a4] = 8

EsoDoom.AotBlocks[0x552b4] = function(S)
        -- 0x000552b4 LUI
        S.R15 = 0x7ff00000
        -- 0x000552b8 SW
        S.mem[(S.R9 + (0))] = S.R13
        -- 0x000552bc AND
        S.R14 = EsoDoom.BitAnd(S.R19, S.R15)
        -- 0x000552c0 BEQ
        if S.R14 == S.R15 then S.pc = 0x5557c else S.pc = 0x552c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x552b4] = 4

EsoDoom.AotBlocks[0x552c4] = function(S)
        -- 0x000552c4 FLD
        S.fpu.fld(15, S.R2 + (0))
        -- 0x000552c8 FSD
        S.fpu.fsd(15, S.R2 + (8))
        -- 0x000552cc FLD
        S.fpu.fld(14, S.R2 + (8))
        -- 0x000552d0 OP_FP
        S.fpu.op_fp(15, 0, 0, 0, 105)
        -- 0x000552d4 OP_FP
        S.fpu.op_fp(15, 2, 14, 15, 81)
        -- 0x000552d8 BEQ
        if S.R15 == S.R0 then S.pc = 0x55330 else S.pc = 0x552dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x552c4] = 6

EsoDoom.AotBlocks[0x552dc] = function(S)
        -- 0x000552dc LW
        S.R14 = S.mem[(S.R2 + (24))] or 0
        -- 0x000552e0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000552e4 SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x000552e8 BEQ
        if S.R24 == S.R0 then S.pc = 0x552f8 else S.pc = 0x552ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x552dc] = 4

EsoDoom.AotBlocks[0x552ec] = function(S)
        -- 0x000552ec AUIPC
        S.R15 = 0x682ec
        -- 0x000552f0 ADDI
        S.R15 = BitAnd((S.R15 + (13)), 0xFFFFFFFF)
        -- 0x000552f4 SW
        S.mem[(S.R24 + (0))] = S.R15
        -- 0x000552f8 AUIPC
        S.R20 = 0x682f8
        -- 0x000552fc ADDI
        S.R20 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00055300 LW
        S.R1 = S.mem[(S.R2 + (124))] or 0
        -- 0x00055304 LW
        S.R8 = S.mem[(S.R2 + (120))] or 0
        -- 0x00055308 LW
        S.R9 = S.mem[(S.R2 + (116))] or 0
        -- 0x0005530c LW
        S.R18 = S.mem[(S.R2 + (112))] or 0
        -- 0x00055310 LW
        S.R19 = S.mem[(S.R2 + (108))] or 0
        -- 0x00055314 LW
        S.R21 = S.mem[(S.R2 + (100))] or 0
        -- 0x00055318 LW
        S.R23 = S.mem[(S.R2 + (92))] or 0
        -- 0x0005531c LW
        S.R24 = S.mem[(S.R2 + (88))] or 0
        -- 0x00055320 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00055324 LW
        S.R20 = S.mem[(S.R2 + (104))] or 0
        -- 0x00055328 ADDI
        S.R2 = BitAnd((S.R2 + (128)), 0xFFFFFFFF)
        -- 0x0005532c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x552ec] = 17

EsoDoom.AotBlocks[0x552f0] = function(S)
        -- 0x000552f0 ADDI
        S.R15 = BitAnd((S.R15 + (13)), 0xFFFFFFFF)
        -- 0x000552f4 SW
        S.mem[(S.R24 + (0))] = S.R15
        -- 0x000552f8 AUIPC
        S.R20 = 0x682f8
        -- 0x000552fc ADDI
        S.R20 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00055300 LW
        S.R1 = S.mem[(S.R2 + (124))] or 0
        -- 0x00055304 LW
        S.R8 = S.mem[(S.R2 + (120))] or 0
        -- 0x00055308 LW
        S.R9 = S.mem[(S.R2 + (116))] or 0
        -- 0x0005530c LW
        S.R18 = S.mem[(S.R2 + (112))] or 0
        -- 0x00055310 LW
        S.R19 = S.mem[(S.R2 + (108))] or 0
        -- 0x00055314 LW
        S.R21 = S.mem[(S.R2 + (100))] or 0
        -- 0x00055318 LW
        S.R23 = S.mem[(S.R2 + (92))] or 0
        -- 0x0005531c LW
        S.R24 = S.mem[(S.R2 + (88))] or 0
        -- 0x00055320 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00055324 LW
        S.R20 = S.mem[(S.R2 + (104))] or 0
        -- 0x00055328 ADDI
        S.R2 = BitAnd((S.R2 + (128)), 0xFFFFFFFF)
        -- 0x0005532c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x552f0] = 16

EsoDoom.AotBlocks[0x552f8] = function(S)
        -- 0x000552f8 AUIPC
        S.R20 = 0x682f8
        -- 0x000552fc ADDI
        S.R20 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00055300 LW
        S.R1 = S.mem[(S.R2 + (124))] or 0
        -- 0x00055304 LW
        S.R8 = S.mem[(S.R2 + (120))] or 0
        -- 0x00055308 LW
        S.R9 = S.mem[(S.R2 + (116))] or 0
        -- 0x0005530c LW
        S.R18 = S.mem[(S.R2 + (112))] or 0
        -- 0x00055310 LW
        S.R19 = S.mem[(S.R2 + (108))] or 0
        -- 0x00055314 LW
        S.R21 = S.mem[(S.R2 + (100))] or 0
        -- 0x00055318 LW
        S.R23 = S.mem[(S.R2 + (92))] or 0
        -- 0x0005531c LW
        S.R24 = S.mem[(S.R2 + (88))] or 0
        -- 0x00055320 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00055324 LW
        S.R20 = S.mem[(S.R2 + (104))] or 0
        -- 0x00055328 ADDI
        S.R2 = BitAnd((S.R2 + (128)), 0xFFFFFFFF)
        -- 0x0005532c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x552f8] = 14

EsoDoom.AotBlocks[0x55300] = function(S)
        -- 0x00055300 LW
        S.R1 = S.mem[(S.R2 + (124))] or 0
        -- 0x00055304 LW
        S.R8 = S.mem[(S.R2 + (120))] or 0
        -- 0x00055308 LW
        S.R9 = S.mem[(S.R2 + (116))] or 0
        -- 0x0005530c LW
        S.R18 = S.mem[(S.R2 + (112))] or 0
        -- 0x00055310 LW
        S.R19 = S.mem[(S.R2 + (108))] or 0
        -- 0x00055314 LW
        S.R21 = S.mem[(S.R2 + (100))] or 0
        -- 0x00055318 LW
        S.R23 = S.mem[(S.R2 + (92))] or 0
        -- 0x0005531c LW
        S.R24 = S.mem[(S.R2 + (88))] or 0
        -- 0x00055320 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00055324 LW
        S.R20 = S.mem[(S.R2 + (104))] or 0
        -- 0x00055328 ADDI
        S.R2 = BitAnd((S.R2 + (128)), 0xFFFFFFFF)
        -- 0x0005532c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55300] = 12

EsoDoom.AotBlocks[0x55330] = function(S)
        -- 0x00055330 FLD
        S.fpu.fld(10, S.R2 + (0))
        -- 0x00055334 ADDI
        S.R12 = BitAnd((S.R2 + (56)), 0xFFFFFFFF)
        -- 0x00055338 ADDI
        S.R11 = BitAnd((S.R2 + (60)), 0xFFFFFFFF)
        -- 0x0005533c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055340 SW
        S.mem[(S.R2 + (96))] = S.R22
        -- 0x00055344 SW
        S.mem[(S.R2 + (84))] = S.R25
        -- 0x00055348 SW
        S.mem[(S.R2 + (80))] = S.R26
        -- 0x0005534c JAL
        S.R1 = 0x55350
        S.pc = 0x585e8
        return
end
EsoDoom.AotBlockInsnCounts[0x55330] = 8

EsoDoom.AotBlocks[0x55350] = function(S)
        -- 0x00055350 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R19, 20), 0xFFFFFFFF)
        -- 0x00055354 LW
        S.R12 = S.mem[(S.R2 + (56))] or 0
        -- 0x00055358 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005535c BNE
        if S.R13 ~= S.R0 then S.pc = 0x555b8 else S.pc = 0x55360 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55350] = 4

EsoDoom.AotBlocks[0x55360] = function(S)
        -- 0x00055360 LW
        S.R13 = S.mem[(S.R2 + (60))] or 0
        -- 0x00055364 ADDI
        S.R15 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00055368 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x0005536c ADDI
        S.R14 = BitAnd((S.R13 + (1074)), 0xFFFFFFFF)
        -- 0x00055370 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x558b0 else S.pc = 0x55374 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55360] = 5

EsoDoom.AotBlocks[0x55374] = function(S)
        -- 0x00055374 ADDI
        S.R15 = BitAnd((S.R0 + (64)), 0xFFFFFFFF)
        -- 0x00055378 SUB
        S.R14 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0005537c ADDI
        S.R15 = BitAnd((S.R13 + (1042)), 0xFFFFFFFF)
        -- 0x00055380 SLL
        S.R19 = BitAnd((S.R19 * 2^(S.R14 % 0x20)), 0xFFFFFFFF)
        -- 0x00055384 SRL
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R20, S.R15 % 0x20), 0xFFFFFFFF)
        -- 0x00055388 OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R19, S.R15), 0xFFFFFFFF)
        -- 0x0005538c OP_FP
        S.fpu.op_fp(15, 0, 20, 1, 105)
        -- 0x00055390 LUI
        S.R11 = 0xfe100000
        -- 0x00055394 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00055398 FSD
        S.fpu.fsd(15, S.R2 + (16))
        -- 0x0005539c LW
        S.R15 = S.mem[(S.R2 + (20))] or 0
        -- 0x000553a0 LW
        S.R14 = S.mem[(S.R2 + (16))] or 0
        -- 0x000553a4 ADDI
        S.R19 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000553a8 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x000553ac SW
        S.mem[(S.R2 + (16))] = S.R14
        -- 0x000553b0 SW
        S.mem[(S.R2 + (20))] = S.R11
        -- 0x000553b4 AUIPC
        S.R10 = 0x4913b4
        -- 0x000553b8 FLD
        S.fpu.fld(15, S.R10 + (348))
        -- 0x000553bc FLD
        S.fpu.fld(14, S.R2 + (16))
        -- 0x000553c0 AUIPC
        S.R15 = 0x4913c0
        -- 0x000553c4 FLD
        S.fpu.fld(10, S.R15 + (344))
        -- 0x000553c8 AUIPC
        S.R15 = 0x4913c8
        -- 0x000553cc FLD
        S.fpu.fld(11, S.R15 + (344))
        -- 0x000553d0 OP_FP
        S.fpu.op_fp(14, 7, 14, 15, 5)
        -- 0x000553d4 AUIPC
        S.R15 = 0x4913d4
        -- 0x000553d8 FLD
        S.fpu.fld(12, S.R15 + (340))
        -- 0x000553dc OP_FP
        S.fpu.op_fp(15, 0, 13, 0, 105)
        -- 0x000553e0 OP_FP
        S.fpu.op_fp(13, 0, 0, 0, 105)
        -- 0x000553e4 FMADD
        S.fpu.fmadd(14, 7, 14, 10, 1, 11)
        -- 0x000553e8 FMADD
        S.fpu.fmadd(15, 7, 15, 12, 1, 14)
        -- 0x000553ec OP_FP
        S.fpu.op_fp(15, 1, 15, 13, 81)
        -- 0x000553f0 OP_FP
        S.fpu.op_fp(22, 1, 15, 0, 97)
        -- 0x000553f4 BEQ
        if S.R15 == S.R0 then S.pc = 0x55408 else S.pc = 0x553f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55374] = 33

EsoDoom.AotBlocks[0x5538c] = function(S)
        -- 0x0005538c OP_FP
        S.fpu.op_fp(15, 0, 20, 1, 105)
        -- 0x00055390 LUI
        S.R11 = 0xfe100000
        -- 0x00055394 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00055398 FSD
        S.fpu.fsd(15, S.R2 + (16))
        -- 0x0005539c LW
        S.R15 = S.mem[(S.R2 + (20))] or 0
        -- 0x000553a0 LW
        S.R14 = S.mem[(S.R2 + (16))] or 0
        -- 0x000553a4 ADDI
        S.R19 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000553a8 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x000553ac SW
        S.mem[(S.R2 + (16))] = S.R14
        -- 0x000553b0 SW
        S.mem[(S.R2 + (20))] = S.R11
        -- 0x000553b4 AUIPC
        S.R10 = 0x4913b4
        -- 0x000553b8 FLD
        S.fpu.fld(15, S.R10 + (348))
        -- 0x000553bc FLD
        S.fpu.fld(14, S.R2 + (16))
        -- 0x000553c0 AUIPC
        S.R15 = 0x4913c0
        -- 0x000553c4 FLD
        S.fpu.fld(10, S.R15 + (344))
        -- 0x000553c8 AUIPC
        S.R15 = 0x4913c8
        -- 0x000553cc FLD
        S.fpu.fld(11, S.R15 + (344))
        -- 0x000553d0 OP_FP
        S.fpu.op_fp(14, 7, 14, 15, 5)
        -- 0x000553d4 AUIPC
        S.R15 = 0x4913d4
        -- 0x000553d8 FLD
        S.fpu.fld(12, S.R15 + (340))
        -- 0x000553dc OP_FP
        S.fpu.op_fp(15, 0, 13, 0, 105)
        -- 0x000553e0 OP_FP
        S.fpu.op_fp(13, 0, 0, 0, 105)
        -- 0x000553e4 FMADD
        S.fpu.fmadd(14, 7, 14, 10, 1, 11)
        -- 0x000553e8 FMADD
        S.fpu.fmadd(15, 7, 15, 12, 1, 14)
        -- 0x000553ec OP_FP
        S.fpu.op_fp(15, 1, 15, 13, 81)
        -- 0x000553f0 OP_FP
        S.fpu.op_fp(22, 1, 15, 0, 97)
        -- 0x000553f4 BEQ
        if S.R15 == S.R0 then S.pc = 0x55408 else S.pc = 0x553f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5538c] = 27

EsoDoom.AotBlocks[0x553ac] = function(S)
        -- 0x000553ac SW
        S.mem[(S.R2 + (16))] = S.R14
        -- 0x000553b0 SW
        S.mem[(S.R2 + (20))] = S.R11
        -- 0x000553b4 AUIPC
        S.R10 = 0x4913b4
        -- 0x000553b8 FLD
        S.fpu.fld(15, S.R10 + (348))
        -- 0x000553bc FLD
        S.fpu.fld(14, S.R2 + (16))
        -- 0x000553c0 AUIPC
        S.R15 = 0x4913c0
        -- 0x000553c4 FLD
        S.fpu.fld(10, S.R15 + (344))
        -- 0x000553c8 AUIPC
        S.R15 = 0x4913c8
        -- 0x000553cc FLD
        S.fpu.fld(11, S.R15 + (344))
        -- 0x000553d0 OP_FP
        S.fpu.op_fp(14, 7, 14, 15, 5)
        -- 0x000553d4 AUIPC
        S.R15 = 0x4913d4
        -- 0x000553d8 FLD
        S.fpu.fld(12, S.R15 + (340))
        -- 0x000553dc OP_FP
        S.fpu.op_fp(15, 0, 13, 0, 105)
        -- 0x000553e0 OP_FP
        S.fpu.op_fp(13, 0, 0, 0, 105)
        -- 0x000553e4 FMADD
        S.fpu.fmadd(14, 7, 14, 10, 1, 11)
        -- 0x000553e8 FMADD
        S.fpu.fmadd(15, 7, 15, 12, 1, 14)
        -- 0x000553ec OP_FP
        S.fpu.op_fp(15, 1, 15, 13, 81)
        -- 0x000553f0 OP_FP
        S.fpu.op_fp(22, 1, 15, 0, 97)
        -- 0x000553f4 BEQ
        if S.R15 == S.R0 then S.pc = 0x55408 else S.pc = 0x553f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x553ac] = 19

EsoDoom.AotBlocks[0x553f8] = function(S)
        -- 0x000553f8 OP_FP
        S.fpu.op_fp(14, 0, 22, 0, 105)
        -- 0x000553fc OP_FP
        S.fpu.op_fp(15, 2, 14, 15, 81)
        -- 0x00055400 SLTIU
        S.R15 = (S.R15 < 0x1) and 1 or 0
        -- 0x00055404 SUB
        S.R22 = BitAnd((S.R22 - S.R15), 0xFFFFFFFF)
        -- 0x00055408 SUB
        S.R15 = BitAnd((S.R12 - S.R13), 0xFFFFFFFF)
        -- 0x0005540c ADDI
        S.R14 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x00055410 ADDI
        S.R16 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00055414 BLTU
        if S.R14 < S.R22 then S.pc = 0x555f8 else S.pc = 0x55418 end
        return
end
EsoDoom.AotBlockInsnCounts[0x553f8] = 8

EsoDoom.AotBlocks[0x55408] = function(S)
        -- 0x00055408 SUB
        S.R15 = BitAnd((S.R12 - S.R13), 0xFFFFFFFF)
        -- 0x0005540c ADDI
        S.R14 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x00055410 ADDI
        S.R16 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00055414 BLTU
        if S.R14 < S.R22 then S.pc = 0x555f8 else S.pc = 0x55418 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55408] = 4

EsoDoom.AotBlocks[0x55418] = function(S)
        -- 0x00055418 AUIPC
        S.R12 = 0x47c418
        -- 0x0005541c ADDI
        S.R12 = BitAnd((S.R12 + (1504)), 0xFFFFFFFF)
        -- 0x00055420 SLLI
        S.R14 = BitAnd((S.R22 * 8), 0xFFFFFFFF)
        -- 0x00055424 ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x00055428 FLD
        S.fpu.fld(15, S.R14 + (0))
        -- 0x0005542c FLD
        S.fpu.fld(14, S.R2 + (8))
        -- 0x00055430 OP_FP
        S.fpu.op_fp(14, 1, 14, 15, 81)
        -- 0x00055434 BNE
        if S.R14 ~= S.R0 then S.pc = 0x558bc else S.pc = 0x55438 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55418] = 8

EsoDoom.AotBlocks[0x55438] = function(S)
        -- 0x00055438 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5623c else S.pc = 0x5543c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55438] = 1

EsoDoom.AotBlocks[0x5543c] = function(S)
        -- 0x0005543c ADD
        S.R16 = BitAnd((S.R16 + S.R22), 0xFFFFFFFF)
        -- 0x00055440 SW
        S.mem[(S.R2 + (28))] = S.R22
        -- 0x00055444 SW
        S.mem[(S.R2 + (32))] = S.R0
        -- 0x00055448 ADDI
        S.R25 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005544c SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x00055450 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00055454 BLTU
        if S.R15 < S.R18 then S.pc = 0x55624 else S.pc = 0x55458 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5543c] = 7

EsoDoom.AotBlocks[0x5544c] = function(S)
        -- 0x0005544c SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x00055450 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00055454 BLTU
        if S.R15 < S.R18 then S.pc = 0x55624 else S.pc = 0x55458 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5544c] = 3

EsoDoom.AotBlocks[0x55458] = function(S)
        -- 0x00055458 ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0005545c BGE
        do local a = S.R15; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x55888 else S.pc = 0x55460 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55458] = 2

EsoDoom.AotBlocks[0x55460] = function(S)
        -- 0x00055460 ADDI
        S.R18 = BitAnd((S.R18 + (-4)), 0xFFFFFFFF)
        -- 0x00055464 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00055468 BEQ
        if S.R18 == S.R14 then S.pc = 0x5633c else S.pc = 0x5546c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55460] = 3

EsoDoom.AotBlocks[0x5546c] = function(S)
        -- 0x0005546c BEQ
        if S.R18 == S.R15 then S.pc = 0x55af0 else S.pc = 0x55470 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5546c] = 1

EsoDoom.AotBlocks[0x55470] = function(S)
        -- 0x00055470 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00055474 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055478 BEQ
        if S.R18 == S.R15 then S.pc = 0x56024 else S.pc = 0x5547c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55470] = 3

EsoDoom.AotBlocks[0x5547c] = function(S)
        -- 0x0005547c ADDI
        S.R18 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00055480 ADDI
        S.R26 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055484 ADD
        S.R15 = BitAnd((S.R23 + S.R22), 0xFFFFFFFF)
        -- 0x00055488 ADDI
        S.R19 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005548c SW
        S.mem[(S.R2 + (36))] = S.R15
        -- 0x00055490 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00055494 BLT
        do local a = S.R0; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5549c else S.pc = 0x55498 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5547c] = 7

EsoDoom.AotBlocks[0x55484] = function(S)
        -- 0x00055484 ADD
        S.R15 = BitAnd((S.R23 + S.R22), 0xFFFFFFFF)
        -- 0x00055488 ADDI
        S.R19 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005548c SW
        S.mem[(S.R2 + (36))] = S.R15
        -- 0x00055490 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00055494 BLT
        do local a = S.R0; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5549c else S.pc = 0x55498 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55484] = 5

EsoDoom.AotBlocks[0x55498] = function(S)
        -- 0x00055498 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005549c ADDI
        S.R13 = BitAnd((S.R0 + (23)), 0xFFFFFFFF)
        -- 0x000554a0 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000554a4 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000554a8 BLT
        do local a = S.R13; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x554b0 else S.pc = 0x554ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55498] = 5

EsoDoom.AotBlocks[0x5549c] = function(S)
        -- 0x0005549c ADDI
        S.R13 = BitAnd((S.R0 + (23)), 0xFFFFFFFF)
        -- 0x000554a0 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000554a4 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000554a8 BLT
        do local a = S.R13; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x554b0 else S.pc = 0x554ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5549c] = 4

EsoDoom.AotBlocks[0x554ac] = function(S)
        -- 0x000554ac JAL
        S.pc = 0x564e0
        return
end
EsoDoom.AotBlockInsnCounts[0x554ac] = 1

EsoDoom.AotBlocks[0x554b0] = function(S)
        -- 0x000554b0 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x000554b4 ADDI
        S.R13 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x000554b8 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000554bc ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000554c0 BGEU
        if S.R12 >= S.R13 then S.pc = 0x554b0 else S.pc = 0x554c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x554b0] = 5

EsoDoom.AotBlocks[0x554c4] = function(S)
        -- 0x000554c4 SW
        S.mem[(S.R8 + (60))] = S.R11
        -- 0x000554c8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000554cc SW
        S.mem[(S.R2 + (40))] = S.R16
        -- 0x000554d0 JAL
        S.R1 = 0x554d4
        S.pc = 0x575f0
        return
end
EsoDoom.AotBlockInsnCounts[0x554c4] = 4

EsoDoom.AotBlocks[0x554c8] = function(S)
        -- 0x000554c8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000554cc SW
        S.mem[(S.R2 + (40))] = S.R16
        -- 0x000554d0 JAL
        S.R1 = 0x554d4
        S.pc = 0x575f0
        return
end
EsoDoom.AotBlockInsnCounts[0x554c8] = 3

EsoDoom.AotBlocks[0x554d4] = function(S)
        -- 0x000554d4 LW
        S.R16 = S.mem[(S.R2 + (40))] or 0
        -- 0x000554d8 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000554dc BEQ
        if S.R10 == S.R0 then S.pc = 0x563f0 else S.pc = 0x554e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x554d4] = 3

EsoDoom.AotBlocks[0x554e0] = function(S)
        -- 0x000554e0 SW
        S.mem[(S.R8 + (56))] = S.R10
        -- 0x000554e4 SLTIU
        S.R15 = (S.R19 < 0xf) and 1 or 0
        -- 0x000554e8 BEQ
        if S.R15 == S.R0 then S.pc = 0x55ca8 else S.pc = 0x554ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x554e0] = 3

EsoDoom.AotBlocks[0x554ec] = function(S)
        -- 0x000554ec BEQ
        if S.R21 == S.R0 then S.pc = 0x55ca8 else S.pc = 0x554f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x554ec] = 1

EsoDoom.AotBlocks[0x554f0] = function(S)
        -- 0x000554f0 BGE
        do local a = S.R0; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x55e8c else S.pc = 0x554f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x554f0] = 1

EsoDoom.AotBlocks[0x554f4] = function(S)
        -- 0x000554f4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R22, 0xf)
        -- 0x000554f8 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x000554fc AUIPC
        S.R12 = 0x47c4fc
        -- 0x00055500 ADDI
        S.R12 = BitAnd((S.R12 + (1276)), 0xFFFFFFFF)
        -- 0x00055504 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00055508 FLD
        S.fpu.fld(14, S.R15 + (0))
        -- 0x0005550c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R22, 4), 0xFFFFFFFF)
        -- 0x00055510 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x10)
        -- 0x00055514 BEQ
        if S.R14 == S.R0 then S.pc = 0x55f2c else S.pc = 0x55518 end
        return
end
EsoDoom.AotBlockInsnCounts[0x554f4] = 9

EsoDoom.AotBlocks[0x55518] = function(S)
        -- 0x00055518 AUIPC
        S.R14 = 0x47c518
        -- 0x0005551c FLD
        S.fpu.fld(15, S.R14 + (1240))
        -- 0x00055520 FLD
        S.fpu.fld(13, S.R2 + (8))
        -- 0x00055524 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x00055528 ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0005552c OP_FP
        S.fpu.op_fp(15, 7, 13, 15, 13)
        -- 0x00055530 BEQ
        if S.R15 == S.R0 then S.pc = 0x55b30 else S.pc = 0x55534 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55518] = 7

EsoDoom.AotBlocks[0x55530] = function(S)
        -- 0x00055530 BEQ
        if S.R15 == S.R0 then S.pc = 0x55b30 else S.pc = 0x55534 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55530] = 1

EsoDoom.AotBlocks[0x55534] = function(S)
        -- 0x00055534 AUIPC
        S.R14 = 0x47c534
        -- 0x00055538 ADDI
        S.R14 = BitAnd((S.R14 + (1180)), 0xFFFFFFFF)
        -- 0x0005553c JAL
        S.pc = 0x55548
        return
end
EsoDoom.AotBlockInsnCounts[0x55534] = 3

EsoDoom.AotBlocks[0x55540] = function(S)
        -- 0x00055540 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00055544 ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x00055548 ANDI
        S.R12 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0005554c BNE
        if S.R12 ~= S.R0 then S.pc = 0x55560 else S.pc = 0x55550 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55540] = 4

EsoDoom.AotBlocks[0x55548] = function(S)
        -- 0x00055548 ANDI
        S.R12 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0005554c BNE
        if S.R12 ~= S.R0 then S.pc = 0x55560 else S.pc = 0x55550 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55548] = 2

EsoDoom.AotBlocks[0x55550] = function(S)
        -- 0x00055550 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00055554 ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x00055558 ANDI
        S.R12 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0005555c BEQ
        if S.R12 == S.R0 then S.pc = 0x55540 else S.pc = 0x55560 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55550] = 4

EsoDoom.AotBlocks[0x55558] = function(S)
        -- 0x00055558 ANDI
        S.R12 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0005555c BEQ
        if S.R12 == S.R0 then S.pc = 0x55540 else S.pc = 0x55560 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55558] = 2

EsoDoom.AotBlocks[0x55560] = function(S)
        -- 0x00055560 FLD
        S.fpu.fld(13, S.R14 + (0))
        -- 0x00055564 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00055568 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0005556c OP_FP
        S.fpu.op_fp(14, 7, 14, 13, 9)
        -- 0x00055570 BEQ
        if S.R15 == S.R0 then S.pc = 0x55b30 else S.pc = 0x55574 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55560] = 5

EsoDoom.AotBlocks[0x55574] = function(S)
        -- 0x00055574 ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x00055578 JAL
        S.pc = 0x55558
        return
end
EsoDoom.AotBlockInsnCounts[0x55574] = 2

EsoDoom.AotBlocks[0x5557c] = function(S)
        -- 0x0005557c LW
        S.R13 = S.mem[(S.R2 + (24))] or 0
        -- 0x00055580 SLLI
        S.R15 = BitAnd((S.R19 * 4096), 0xFFFFFFFF)
        -- 0x00055584 LUI
        S.R14 = 0x2000
        -- 0x00055588 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 12), 0xFFFFFFFF)
        -- 0x0005558c ADDI
        S.R14 = BitAnd((S.R14 + (1807)), 0xFFFFFFFF)
        -- 0x00055590 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R20), 0xFFFFFFFF)
        -- 0x00055594 SW
        S.mem[(S.R13 + (0))] = S.R14
        -- 0x00055598 BEQ
        if S.R15 == S.R0 then S.pc = 0x555dc else S.pc = 0x5559c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5557c] = 8

EsoDoom.AotBlocks[0x5559c] = function(S)
        -- 0x0005559c AUIPC
        S.R20 = 0x6a59c
        -- 0x000555a0 ADDI
        S.R20 = BitAnd((S.R20 + (744)), 0xFFFFFFFF)
        -- 0x000555a4 BEQ
        if S.R24 == S.R0 then S.pc = 0x55300 else S.pc = 0x555a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5559c] = 3

EsoDoom.AotBlocks[0x555a8] = function(S)
        -- 0x000555a8 AUIPC
        S.R15 = 0x6a5a8
        -- 0x000555ac ADDI
        S.R15 = BitAnd((S.R15 + (735)), 0xFFFFFFFF)
        -- 0x000555b0 SW
        S.mem[(S.R24 + (0))] = S.R15
        -- 0x000555b4 JAL
        S.pc = 0x55300
        return
end
EsoDoom.AotBlockInsnCounts[0x555a8] = 4

EsoDoom.AotBlocks[0x555b8] = function(S)
        -- 0x000555b8 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000555bc LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x000555c0 ADDI
        S.R13 = BitAnd((S.R13 + (-1023)), 0xFFFFFFFF)
        -- 0x000555c4 SLLI
        S.R11 = BitAnd((S.R15 * 4096), 0xFFFFFFFF)
        -- 0x000555c8 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 12), 0xFFFFFFFF)
        -- 0x000555cc LUI
        S.R15 = 0x3ff00000
        -- 0x000555d0 OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R11, S.R15), 0xFFFFFFFF)
        -- 0x000555d4 ADDI
        S.R19 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000555d8 JAL
        S.pc = 0x553ac
        return
end
EsoDoom.AotBlockInsnCounts[0x555b8] = 9

EsoDoom.AotBlocks[0x555dc] = function(S)
        -- 0x000555dc AUIPC
        S.R20 = 0x6a5dc
        -- 0x000555e0 ADDI
        S.R20 = BitAnd((S.R20 + (668)), 0xFFFFFFFF)
        -- 0x000555e4 AUIPC
        S.R15 = 0x6a5e4
        -- 0x000555e8 ADDI
        S.R15 = BitAnd((S.R15 + (668)), 0xFFFFFFFF)
        -- 0x000555ec BEQ
        if S.R24 == S.R0 then S.pc = 0x55300 else S.pc = 0x555f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x555dc] = 5

EsoDoom.AotBlocks[0x555f0] = function(S)
        -- 0x000555f0 SW
        S.mem[(S.R24 + (0))] = S.R15
        -- 0x000555f4 JAL
        S.pc = 0x55300
        return
end
EsoDoom.AotBlockInsnCounts[0x555f0] = 2

EsoDoom.AotBlocks[0x555f8] = function(S)
        -- 0x000555f8 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000555fc SW
        S.mem[(S.R2 + (32))] = S.R14
        -- 0x00055600 ADDI
        S.R25 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055604 BLT
        do local a = S.R16; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5586c else S.pc = 0x55608 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x555f8] = 4

EsoDoom.AotBlocks[0x55600] = function(S)
        -- 0x00055600 ADDI
        S.R25 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055604 BLT
        do local a = S.R16; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5586c else S.pc = 0x55608 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55600] = 2

EsoDoom.AotBlocks[0x55608] = function(S)
        -- 0x00055608 BGE
        do local a = S.R22; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5587c else S.pc = 0x5560c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55608] = 1

