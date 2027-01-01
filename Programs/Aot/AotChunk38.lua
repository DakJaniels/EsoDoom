-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x5004c] = function(S)
        -- 0x0005004c LW
        S.R6 = S.mem[(S.R2 + (28))] or 0
        -- 0x00050050 ADDI
        S.R28 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00050054 ADDI
        S.R17 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00050058 ADDI
        S.R22 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005005c ADDI
        S.R8 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00050060 ADD
        S.R12 = BitAnd((S.R12 + S.R8), 0xFFFFFFFF)
        -- 0x00050064 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00050068 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005006c SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x00050070 SW
        S.mem[(S.R11 + (0))] = S.R22
        -- 0x00050074 SW
        S.mem[(S.R11 + (4))] = S.R8
        -- 0x00050078 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005007c BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4f7cc else S.pc = 0x50080 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5004c] = 13

EsoDoom.AotBlocks[0x50060] = function(S)
        -- 0x00050060 ADD
        S.R12 = BitAnd((S.R12 + S.R8), 0xFFFFFFFF)
        -- 0x00050064 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00050068 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005006c SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x00050070 SW
        S.mem[(S.R11 + (0))] = S.R22
        -- 0x00050074 SW
        S.mem[(S.R11 + (4))] = S.R8
        -- 0x00050078 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005007c BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4f7cc else S.pc = 0x50080 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50060] = 8

EsoDoom.AotBlocks[0x50080] = function(S)
        -- 0x00050080 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00050084 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00050088 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005008c SW
        S.mem[(S.R2 + (64))] = S.R28
        -- 0x00050090 SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x00050094 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x00050098 JAL
        S.R1 = 0x5009c
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x50080] = 7

EsoDoom.AotBlocks[0x5009c] = function(S)
        -- 0x0005009c BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f690 else S.pc = 0x500a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5009c] = 1

EsoDoom.AotBlocks[0x500a0] = function(S)
        -- 0x000500a0 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x000500a4 LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x000500a8 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x000500ac LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x000500b0 LW
        S.R28 = S.mem[(S.R2 + (64))] or 0
        -- 0x000500b4 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000500b8 JAL
        S.pc = 0x4f7d0
        return
end
EsoDoom.AotBlockInsnCounts[0x500a0] = 7

EsoDoom.AotBlocks[0x500a8] = function(S)
        -- 0x000500a8 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x000500ac LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x000500b0 LW
        S.R28 = S.mem[(S.R2 + (64))] or 0
        -- 0x000500b4 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000500b8 JAL
        S.pc = 0x4f7d0
        return
end
EsoDoom.AotBlockInsnCounts[0x500a8] = 5

EsoDoom.AotBlocks[0x500b4] = function(S)
        -- 0x000500b4 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000500b8 JAL
        S.pc = 0x4f7d0
        return
end
EsoDoom.AotBlockInsnCounts[0x500b4] = 2

EsoDoom.AotBlocks[0x500f8] = function(S)
        -- 0x000500f8 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x000500fc BEQ
        if S.R15 == S.R0 then S.pc = 0x50104 else S.pc = 0x50100 end
        return
end
EsoDoom.AotBlockInsnCounts[0x500f8] = 2

EsoDoom.AotBlocks[0x50100] = function(S)
        -- 0x00050100 BNE
        if S.R13 ~= S.R0 then S.pc = 0x5045c else S.pc = 0x50104 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50100] = 1

EsoDoom.AotBlocks[0x50104] = function(S)
        -- 0x00050104 SB
        do local a = S.R2 + (127)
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
        -- 0x00050108 BLT
        do local a = S.R9; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x503b0 else S.pc = 0x5010c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50104] = 2

EsoDoom.AotBlocks[0x5010c] = function(S)
        -- 0x0005010c ANDI
        S.R6 = EsoDoom.BitAnd(S.R6, 0xfffffb7f)
        -- 0x00050110 BNE
        if S.R9 ~= S.R0 then S.pc = 0x50494 else S.pc = 0x50114 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5010c] = 2

EsoDoom.AotBlocks[0x50114] = function(S)
        -- 0x00050114 BNE
        if S.R13 ~= S.R0 then S.pc = 0x50494 else S.pc = 0x50118 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50114] = 1

EsoDoom.AotBlocks[0x50118] = function(S)
        -- 0x00050118 SW
        S.mem[(S.R2 + (24))] = S.R10
        -- 0x0005011c ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00050120 JAL
        S.pc = 0x4f518
        return
end
EsoDoom.AotBlockInsnCounts[0x50118] = 3

EsoDoom.AotBlocks[0x50134] = function(S)
        -- 0x00050134 LBU
        do local a = S.R27 + (1); local m = a % 4
          S.R24 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00050138 ORI
        S.R6 = BitAnd(EsoDoom.BitOr(S.R6, 0x200), 0xFFFFFFFF)
        -- 0x0005013c ADDI
        S.R27 = BitAnd((S.R27 + (1)), 0xFFFFFFFF)
        -- 0x00050140 JAL
        S.pc = 0x4e798
        return
end
EsoDoom.AotBlockInsnCounts[0x50134] = 4

EsoDoom.AotBlocks[0x50144] = function(S)
        -- 0x00050144 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00050148 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005014c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00050150 SW
        S.mem[(S.R2 + (64))] = S.R28
        -- 0x00050154 SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x00050158 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x0005015c JAL
        S.R1 = 0x50160
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x50144] = 7

EsoDoom.AotBlocks[0x50160] = function(S)
        -- 0x00050160 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f690 else S.pc = 0x50164 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50160] = 1

EsoDoom.AotBlocks[0x50164] = function(S)
        -- 0x00050164 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00050168 LW
        S.R28 = S.mem[(S.R2 + (64))] or 0
        -- 0x0005016c LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x00050170 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x00050174 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00050178 JAL
        S.pc = 0x4f030
        return
end
EsoDoom.AotBlockInsnCounts[0x50164] = 6

EsoDoom.AotBlocks[0x501f0] = function(S)
        -- 0x000501f0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000501f4 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000501f8 ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x000501fc ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00050200 SW
        S.mem[(S.R2 + (28))] = S.R9
        -- 0x00050204 ADDI
        S.R22 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00050208 JAL
        S.R1 = 0x5020c
        S.pc = 0x61b00
        return
end
EsoDoom.AotBlockInsnCounts[0x501f0] = 7

EsoDoom.AotBlocks[0x501fc] = function(S)
        -- 0x000501fc ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00050200 SW
        S.mem[(S.R2 + (28))] = S.R9
        -- 0x00050204 ADDI
        S.R22 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00050208 JAL
        S.R1 = 0x5020c
        S.pc = 0x61b00
        return
end
EsoDoom.AotBlockInsnCounts[0x501fc] = 4

EsoDoom.AotBlocks[0x5020c] = function(S)
        -- 0x0005020c ADDI
        S.R25 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00050210 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00050214 ADDI
        S.R18 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00050218 BNE
        if S.R22 ~= S.R0 then S.pc = 0x50220 else S.pc = 0x5021c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5020c] = 4

EsoDoom.AotBlocks[0x5021c] = function(S)
        -- 0x0005021c JAL
        S.pc = 0x5123c
        return
end
EsoDoom.AotBlockInsnCounts[0x5021c] = 1

EsoDoom.AotBlocks[0x50220] = function(S)
        -- 0x00050220 ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00050224 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00050228 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005022c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00050230 JAL
        S.R1 = 0x50234
        S.pc = 0x621ac
        return
end
EsoDoom.AotBlockInsnCounts[0x50220] = 5

EsoDoom.AotBlocks[0x50234] = function(S)
        -- 0x00050234 ADDI
        S.R15 = BitAnd((S.R10 + (48)), 0xFFFFFFFF)
        -- 0x00050238 SB
        do local a = S.R25 + (-1)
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
        -- 0x0005023c LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00050240 ADDI
        S.R26 = BitAnd((S.R25 + (-1)), 0xFFFFFFFF)
        -- 0x00050244 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00050248 BEQ
        if S.R15 == S.R0 then S.pc = 0x501f0 else S.pc = 0x5024c end
        return
end
EsoDoom.AotBlockInsnCounts[0x50234] = 6

EsoDoom.AotBlocks[0x5024c] = function(S)
        -- 0x0005024c LW
        S.R15 = S.mem[(S.R2 + (56))] or 0
        -- 0x00050250 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00050254 ADDI
        S.R14 = BitAnd((S.R15 + (-255)), 0xFFFFFFFF)
        -- 0x00050258 BEQ
        if S.R14 == S.R0 then S.pc = 0x501f0 else S.pc = 0x5025c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5024c] = 4

EsoDoom.AotBlocks[0x5025c] = function(S)
        -- 0x0005025c BNE
        if S.R15 ~= S.R8 then S.pc = 0x501f0 else S.pc = 0x50260 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5025c] = 1

EsoDoom.AotBlocks[0x50260] = function(S)
        -- 0x00050260 BNE
        if S.R18 ~= S.R0 then S.pc = 0x50a00 else S.pc = 0x50264 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50260] = 1

EsoDoom.AotBlocks[0x50264] = function(S)
        -- 0x00050264 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00050268 BLTU
        if S.R15 < S.R9 then S.pc = 0x50a00 else S.pc = 0x5026c end
        return
end
EsoDoom.AotBlockInsnCounts[0x50264] = 2

EsoDoom.AotBlocks[0x5026c] = function(S)
        -- 0x0005026c LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x00050270 ADDI
        S.R15 = BitAnd((S.R2 + (352)), 0xFFFFFFFF)
        -- 0x00050274 LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x00050278 SUB
        S.R13 = BitAnd((S.R15 - S.R26), 0xFFFFFFFF)
        -- 0x0005027c SW
        S.mem[(S.R2 + (32))] = S.R8
        -- 0x00050280 LW
        S.R6 = S.mem[(S.R2 + (64))] or 0
        -- 0x00050284 LW
        S.R8 = S.mem[(S.R2 + (36))] or 0
        -- 0x00050288 LW
        S.R18 = S.mem[(S.R2 + (72))] or 0
        -- 0x0005028c ADDI
        S.R28 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00050290 BLT
        do local a = S.R9; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5088c else S.pc = 0x50294 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5026c] = 10

EsoDoom.AotBlocks[0x50294] = function(S)
        -- 0x00050294 LBU
        do local a = S.R2 + (127); local m = a % 4
          S.R30 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00050298 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005029c SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x000502a0 JAL
        S.pc = 0x4f1f8
        return
end
EsoDoom.AotBlockInsnCounts[0x50294] = 4

EsoDoom.AotBlocks[0x50328] = function(S)
        -- 0x00050328 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005032c ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00050330 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00050334 SW
        S.mem[(S.R2 + (64))] = S.R28
        -- 0x00050338 SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x0005033c SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x00050340 JAL
        S.R1 = 0x50344
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x50328] = 7

EsoDoom.AotBlocks[0x50344] = function(S)
        -- 0x00050344 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f690 else S.pc = 0x50348 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50344] = 1

EsoDoom.AotBlocks[0x50348] = function(S)
        -- 0x00050348 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005034c LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x00050350 LW
        S.R28 = S.mem[(S.R2 + (64))] or 0
        -- 0x00050354 LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x00050358 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005035c ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00050360 JAL
        S.pc = 0x4f764
        return
end
EsoDoom.AotBlockInsnCounts[0x50348] = 7

EsoDoom.AotBlocks[0x50364] = function(S)
        -- 0x00050364 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00050368 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005036c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00050370 SW
        S.mem[(S.R2 + (64))] = S.R28
        -- 0x00050374 SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x00050378 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x0005037c JAL
        S.R1 = 0x50380
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x50364] = 7

EsoDoom.AotBlocks[0x50380] = function(S)
        -- 0x00050380 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f690 else S.pc = 0x50384 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50380] = 1

EsoDoom.AotBlocks[0x50384] = function(S)
        -- 0x00050384 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00050388 LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005038c LW
        S.R28 = S.mem[(S.R2 + (64))] or 0
        -- 0x00050390 LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x00050394 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x00050398 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005039c JAL
        S.pc = 0x4f790
        return
end
EsoDoom.AotBlockInsnCounts[0x50384] = 7

EsoDoom.AotBlocks[0x503b0] = function(S)
        -- 0x000503b0 ANDI
        S.R6 = EsoDoom.BitAnd(S.R6, 0xfffffbff)
        -- 0x000503b4 SW
        S.mem[(S.R2 + (24))] = S.R10
        -- 0x000503b8 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000503bc ADDI
        S.R30 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000503c0 JAL
        S.pc = 0x50000
        return
end
EsoDoom.AotBlockInsnCounts[0x503b0] = 5

EsoDoom.AotBlocks[0x503f0] = function(S)
        -- 0x000503f0 LW
        S.R10 = S.mem[(S.R22 + (88))] or 0
        -- 0x000503f4 JAL
        S.R1 = 0x503f8
        S.pc = 0x54788
        return
end
EsoDoom.AotBlockInsnCounts[0x503f0] = 2

EsoDoom.AotBlocks[0x503f8] = function(S)
        -- 0x000503f8 LH
        do local a = S.R22 + (12); local m = a % 4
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
        -- 0x000503fc JAL
        S.pc = 0x4f6c0
        return
end
EsoDoom.AotBlockInsnCounts[0x503f8] = 2

EsoDoom.AotBlocks[0x50400] = function(S)
        -- 0x00050400 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00050404 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00050408 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005040c SW
        S.mem[(S.R2 + (88))] = S.R13
        -- 0x00050410 SW
        S.mem[(S.R2 + (84))] = S.R28
        -- 0x00050414 SW
        S.mem[(S.R2 + (72))] = S.R16
        -- 0x00050418 SW
        S.mem[(S.R2 + (68))] = S.R6
        -- 0x0005041c SW
        S.mem[(S.R2 + (64))] = S.R17
        -- 0x00050420 JAL
        S.R1 = 0x50424
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x50400] = 9

EsoDoom.AotBlocks[0x50424] = function(S)
        -- 0x00050424 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f690 else S.pc = 0x50428 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50424] = 1

EsoDoom.AotBlocks[0x50428] = function(S)
        -- 0x00050428 LBU
        do local a = S.R2 + (127); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005042c LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00050430 LW
        S.R17 = S.mem[(S.R2 + (64))] or 0
        -- 0x00050434 LW
        S.R6 = S.mem[(S.R2 + (68))] or 0
        -- 0x00050438 LW
        S.R16 = S.mem[(S.R2 + (72))] or 0
        -- 0x0005043c LW
        S.R28 = S.mem[(S.R2 + (84))] or 0
        -- 0x00050440 LW
        S.R13 = S.mem[(S.R2 + (88))] or 0
        -- 0x00050444 BEQ
        if S.R14 == S.R0 then S.pc = 0x50724 else S.pc = 0x50448 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50428] = 8

EsoDoom.AotBlocks[0x50448] = function(S)
        -- 0x00050448 ADDI
        S.R14 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005044c LW
        S.R29 = S.mem[(S.R2 + (180))] or 0
        -- 0x00050450 ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00050454 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00050458 JAL
        S.pc = 0x4e83c
        return
end
EsoDoom.AotBlockInsnCounts[0x50448] = 5

EsoDoom.AotBlocks[0x5045c] = function(S)
        -- 0x0005045c ADDI
        S.R15 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x00050460 SB
        do local a = S.R2 + (129)
          local v = S.R24; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x00050464 SB
        do local a = S.R2 + (127)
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
        -- 0x00050468 SB
        do local a = S.R2 + (128)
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
        -- 0x0005046c BLT
        do local a = S.R9; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50de8 else S.pc = 0x50470 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5045c] = 5

EsoDoom.AotBlocks[0x5046c] = function(S)
        -- 0x0005046c BLT
        do local a = S.R9; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50de8 else S.pc = 0x50470 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5046c] = 1

EsoDoom.AotBlocks[0x50470] = function(S)
        -- 0x00050470 ANDI
        S.R6 = EsoDoom.BitAnd(S.R6, 0xfffffb7f)
        -- 0x00050474 ORI
        S.R6 = BitAnd(EsoDoom.BitOr(S.R6, 0x2), 0xFFFFFFFF)
        -- 0x00050478 ADDI
        S.R16 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0005047c LBU
        do local a = S.R2 + (127); local m = a % 4
          S.R30 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00050480 SW
        S.mem[(S.R2 + (24))] = S.R10
        -- 0x00050484 JAL
        S.pc = 0x50000
        return
end
EsoDoom.AotBlockInsnCounts[0x50470] = 6

EsoDoom.AotBlocks[0x5047c] = function(S)
        -- 0x0005047c LBU
        do local a = S.R2 + (127); local m = a % 4
          S.R30 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00050480 SW
        S.mem[(S.R2 + (24))] = S.R10
        -- 0x00050484 JAL
        S.pc = 0x50000
        return
end
EsoDoom.AotBlockInsnCounts[0x5047c] = 3

EsoDoom.AotBlocks[0x50488] = function(S)
        -- 0x00050488 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005048c JAL
        S.R1 = 0x50490
        S.pc = 0x522a0
        return
end
EsoDoom.AotBlockInsnCounts[0x50488] = 2

EsoDoom.AotBlocks[0x50490] = function(S)
        -- 0x00050490 JAL
        S.pc = 0x4e65c
        return
end
EsoDoom.AotBlockInsnCounts[0x50490] = 1

EsoDoom.AotBlocks[0x50494] = function(S)
        -- 0x00050494 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00050498 JAL
        S.pc = 0x5047c
        return
end
EsoDoom.AotBlockInsnCounts[0x50494] = 2

EsoDoom.AotBlocks[0x5049c] = function(S)
        -- 0x0005049c LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x000504a0 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x000504a4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000504a8 SW
        S.mem[(S.R2 + (64))] = S.R28
        -- 0x000504ac SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x000504b0 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x000504b4 JAL
        S.R1 = 0x504b8
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x5049c] = 7

EsoDoom.AotBlocks[0x504b8] = function(S)
        -- 0x000504b8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f690 else S.pc = 0x504bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x504b8] = 1

EsoDoom.AotBlocks[0x504bc] = function(S)
        -- 0x000504bc LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x000504c0 LW
        S.R28 = S.mem[(S.R2 + (64))] or 0
        -- 0x000504c4 LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x000504c8 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x000504cc ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000504d0 JAL
        S.pc = 0x4eff0
        return
end
EsoDoom.AotBlockInsnCounts[0x504bc] = 6

EsoDoom.AotBlocks[0x50500] = function(S)
        -- 0x00050500 SW
        S.mem[(S.R2 + (28))] = S.R22
        -- 0x00050504 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00050508 ADDI
        S.R25 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x0005050c ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00050510 JAL
        S.pc = 0x50544
        return
end
EsoDoom.AotBlockInsnCounts[0x50500] = 5

EsoDoom.AotBlocks[0x50508] = function(S)
        -- 0x00050508 ADDI
        S.R25 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x0005050c ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00050510 JAL
        S.pc = 0x50544
        return
end
EsoDoom.AotBlockInsnCounts[0x50508] = 3

EsoDoom.AotBlocks[0x50514] = function(S)
        -- 0x00050514 ADDI
        S.R13 = BitAnd((S.R2 + (168)), 0xFFFFFFFF)
        -- 0x00050518 ADDI
        S.R11 = BitAnd((S.R2 + (252)), 0xFFFFFFFF)
        -- 0x0005051c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00050520 JAL
        S.R1 = 0x50524
        S.pc = 0x58914
        return
end
EsoDoom.AotBlockInsnCounts[0x50514] = 4

EsoDoom.AotBlocks[0x50524] = function(S)
        -- 0x00050524 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00050528 BEQ
        if S.R10 == S.R15 then S.pc = 0x51478 else S.pc = 0x5052c end
        return
end
EsoDoom.AotBlockInsnCounts[0x50524] = 2

EsoDoom.AotBlocks[0x5052c] = function(S)
        -- 0x0005052c ADD
        S.R15 = BitAnd((S.R22 + S.R10), 0xFFFFFFFF)
        -- 0x00050530 BLT
        do local a = S.R9; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50554 else S.pc = 0x50534 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5052c] = 2

EsoDoom.AotBlocks[0x50534] = function(S)
        -- 0x00050534 ADDI
        S.R8 = BitAnd((S.R8 + (4)), 0xFFFFFFFF)
        -- 0x00050538 BNE
        if S.R15 ~= S.R9 then S.pc = 0x50540 else S.pc = 0x5053c end
        return
end
EsoDoom.AotBlockInsnCounts[0x50534] = 2

EsoDoom.AotBlocks[0x5053c] = function(S)
        -- 0x0005053c JAL
        S.pc = 0x51580
        return
end
EsoDoom.AotBlockInsnCounts[0x5053c] = 1

EsoDoom.AotBlocks[0x50540] = function(S)
        -- 0x00050540 ADDI
        S.R22 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00050544 LW
        S.R15 = S.mem[(S.R2 + (140))] or 0
        -- 0x00050548 ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0005054c LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00050550 BNE
        if S.R12 ~= S.R0 then S.pc = 0x50514 else S.pc = 0x50554 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50540] = 5

EsoDoom.AotBlocks[0x50544] = function(S)
        -- 0x00050544 LW
        S.R15 = S.mem[(S.R2 + (140))] or 0
        -- 0x00050548 ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0005054c LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00050550 BNE
        if S.R12 ~= S.R0 then S.pc = 0x50514 else S.pc = 0x50554 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50544] = 4

EsoDoom.AotBlocks[0x50554] = function(S)
        -- 0x00050554 ADDI
        S.R13 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00050558 LW
        S.R17 = S.mem[(S.R2 + (16))] or 0
        -- 0x0005055c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00050560 LW
        S.R22 = S.mem[(S.R2 + (28))] or 0
        -- 0x00050564 ADDI
        S.R6 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00050568 BEQ
        if S.R13 == S.R0 then S.pc = 0x510b4 else S.pc = 0x5056c end
        return
end
EsoDoom.AotBlockInsnCounts[0x50554] = 6

EsoDoom.AotBlocks[0x50568] = function(S)
        -- 0x00050568 BEQ
        if S.R13 == S.R0 then S.pc = 0x510b4 else S.pc = 0x5056c end
        return
end
EsoDoom.AotBlockInsnCounts[0x50568] = 1

EsoDoom.AotBlocks[0x5056c] = function(S)
        -- 0x0005056c ADDI
        S.R15 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00050570 BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x51300 else S.pc = 0x50574 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5056c] = 2

EsoDoom.AotBlocks[0x50574] = function(S)
        -- 0x00050574 ADDI
        S.R11 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00050578 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005057c SW
        S.mem[(S.R2 + (28))] = S.R6
        -- 0x00050580 SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x00050584 SW
        S.mem[(S.R2 + (16))] = S.R13
        -- 0x00050588 JAL
        S.R1 = 0x5058c
        S.pc = 0x4bd00
        return
end
EsoDoom.AotBlockInsnCounts[0x50574] = 6

EsoDoom.AotBlocks[0x5058c] = function(S)
        -- 0x0005058c LW
        S.R13 = S.mem[(S.R2 + (16))] or 0
        -- 0x00050590 LW
        S.R17 = S.mem[(S.R2 + (24))] or 0
        -- 0x00050594 LW
        S.R6 = S.mem[(S.R2 + (28))] or 0
        -- 0x00050598 ADDI
        S.R26 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005059c BEQ
        if S.R10 == S.R0 then S.pc = 0x51478 else S.pc = 0x505a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5058c] = 5

EsoDoom.AotBlocks[0x505a0] = function(S)
        -- 0x000505a0 SW
        S.mem[(S.R2 + (16))] = S.R10
        -- 0x000505a4 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000505a8 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000505ac ADDI
        S.R10 = BitAnd((S.R2 + (168)), 0xFFFFFFFF)
        -- 0x000505b0 SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x000505b4 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x000505b8 SW
        S.mem[(S.R2 + (24))] = S.R13
        -- 0x000505bc JAL
        S.R1 = 0x505c0
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x505a0] = 8

EsoDoom.AotBlocks[0x505a4] = function(S)
        -- 0x000505a4 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000505a8 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000505ac ADDI
        S.R10 = BitAnd((S.R2 + (168)), 0xFFFFFFFF)
        -- 0x000505b0 SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x000505b4 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x000505b8 SW
        S.mem[(S.R2 + (24))] = S.R13
        -- 0x000505bc JAL
        S.R1 = 0x505c0
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x505a4] = 7

EsoDoom.AotBlocks[0x505c0] = function(S)
        -- 0x000505c0 LW
        S.R13 = S.mem[(S.R2 + (24))] or 0
        -- 0x000505c4 ADDI
        S.R14 = BitAnd((S.R2 + (168)), 0xFFFFFFFF)
        -- 0x000505c8 ADDI
        S.R12 = BitAnd((S.R2 + (140)), 0xFFFFFFFF)
        -- 0x000505cc ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x000505d0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000505d4 JAL
        S.R1 = 0x505d8
        S.pc = 0x589a8
        return
end
EsoDoom.AotBlockInsnCounts[0x505c0] = 6

EsoDoom.AotBlocks[0x505d8] = function(S)
        -- 0x000505d8 LW
        S.R13 = S.mem[(S.R2 + (24))] or 0
        -- 0x000505dc LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x000505e0 LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x000505e4 BEQ
        if S.R13 == S.R10 then S.pc = 0x505ec else S.pc = 0x505e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x505d8] = 4

EsoDoom.AotBlocks[0x505e8] = function(S)
        -- 0x000505e8 JAL
        S.pc = 0x51838
        return
end
EsoDoom.AotBlockInsnCounts[0x505e8] = 1

EsoDoom.AotBlocks[0x505ec] = function(S)
        -- 0x000505ec ADD
        S.R14 = BitAnd((S.R26 + S.R13), 0xFFFFFFFF)
        -- 0x000505f0 SB
        do local a = S.R14 + (0)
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
        -- 0x000505f4 LBU
        do local a = S.R2 + (127); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000505f8 XORI
        S.R28 = BitAnd(EsoDoom.BitXor(S.R13, 0xffffffff), 0xFFFFFFFF)
        -- 0x000505fc SRAI
        S.R28 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x00050600 AND
        S.R28 = EsoDoom.BitAnd(S.R13, S.R28)
        -- 0x00050604 BEQ
        if S.R14 == S.R0 then S.pc = 0x5060c else S.pc = 0x50608 end
        return
end
EsoDoom.AotBlockInsnCounts[0x505ec] = 7

EsoDoom.AotBlocks[0x50608] = function(S)
        -- 0x00050608 ADDI
        S.R28 = BitAnd((S.R28 + (1)), 0xFFFFFFFF)
        -- 0x0005060c SW
        S.mem[(S.R2 + (24))] = S.R22
        -- 0x00050610 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00050614 SW
        S.mem[(S.R2 + (36))] = S.R0
        -- 0x00050618 SW
        S.mem[(S.R2 + (28))] = S.R0
        -- 0x0005061c ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00050620 JAL
        S.pc = 0x4e81c
        return
end
EsoDoom.AotBlockInsnCounts[0x50608] = 7

EsoDoom.AotBlocks[0x5060c] = function(S)
        -- 0x0005060c SW
        S.mem[(S.R2 + (24))] = S.R22
        -- 0x00050610 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00050614 SW
        S.mem[(S.R2 + (36))] = S.R0
        -- 0x00050618 SW
        S.mem[(S.R2 + (28))] = S.R0
        -- 0x0005061c ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00050620 JAL
        S.pc = 0x4e81c
        return
end
EsoDoom.AotBlockInsnCounts[0x5060c] = 6

EsoDoom.AotBlocks[0x50624] = function(S)
        -- 0x00050624 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x00050628 ADDI
        S.R6 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005062c ADDI
        S.R28 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00050630 ADDI
        S.R9 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00050634 ADDI
        S.R22 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00050638 ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005063c ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x00050640 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00050644 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00050648 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0005064c SW
        S.mem[(S.R8 + (0))] = S.R22
        -- 0x00050650 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x00050654 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00050658 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50660 else S.pc = 0x5065c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50624] = 14

EsoDoom.AotBlocks[0x5063c] = function(S)
        -- 0x0005063c ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x00050640 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00050644 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00050648 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0005064c SW
        S.mem[(S.R8 + (0))] = S.R22
        -- 0x00050650 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x00050654 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00050658 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50660 else S.pc = 0x5065c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5063c] = 8

EsoDoom.AotBlocks[0x5065c] = function(S)
        -- 0x0005065c JAL
        S.pc = 0x4e8d8
        return
end
EsoDoom.AotBlockInsnCounts[0x5065c] = 1

EsoDoom.AotBlocks[0x50660] = function(S)
        -- 0x00050660 JAL
        S.pc = 0x4ebfc
        return
end
EsoDoom.AotBlockInsnCounts[0x50660] = 1

EsoDoom.AotBlocks[0x50690] = function(S)
        -- 0x00050690 ADDI
        S.R24 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00050694 LW
        S.R11 = S.mem[(S.R2 + (180))] or 0
        -- 0x00050698 AUIPC
        S.R22 = 0x47c698
        -- 0x0005069c ADDI
        S.R22 = BitAnd((S.R22 + (592)), 0xFFFFFFFF)
        -- 0x000506a0 BGE
        do local a = S.R24; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x50824 else S.pc = 0x506a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50690] = 5

EsoDoom.AotBlocks[0x506a4] = function(S)
        -- 0x000506a4 ADDI
        S.R15 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000506a8 LW
        S.R22 = S.mem[(S.R2 + (8))] or 0
        -- 0x000506ac ADDI
        S.R8 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000506b0 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000506b4 ADDI
        S.R25 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x000506b8 SW
        S.mem[(S.R2 + (64))] = S.R6
        -- 0x000506bc SW
        S.mem[(S.R2 + (68))] = S.R16
        -- 0x000506c0 SW
        S.mem[(S.R2 + (72))] = S.R28
        -- 0x000506c4 AUIPC
        S.R9 = 0x47c6c4
        -- 0x000506c8 ADDI
        S.R9 = BitAnd((S.R9 + (548)), 0xFFFFFFFF)
        -- 0x000506cc JAL
        S.pc = 0x506d8
        return
end
EsoDoom.AotBlockInsnCounts[0x506a4] = 11

EsoDoom.AotBlocks[0x506d0] = function(S)
        -- 0x000506d0 ADDI
        S.R8 = BitAnd((S.R8 + (-16)), 0xFFFFFFFF)
        -- 0x000506d4 BGE
        do local a = S.R24; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x50808 else S.pc = 0x506d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x506d0] = 2

EsoDoom.AotBlocks[0x506d8] = function(S)
        -- 0x000506d8 ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x000506dc ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x000506e0 SW
        S.mem[(S.R15 + (0))] = S.R9
        -- 0x000506e4 SW
        S.mem[(S.R15 + (4))] = S.R24
        -- 0x000506e8 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x000506ec SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x000506f0 ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x000506f4 BGE
        do local a = S.R13; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x506d0 else S.pc = 0x506f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x506d8] = 8

EsoDoom.AotBlocks[0x506f8] = function(S)
        -- 0x000506f8 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x000506fc ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00050700 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00050704 JAL
        S.R1 = 0x50708
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x506f8] = 4

EsoDoom.AotBlocks[0x50700] = function(S)
        -- 0x00050700 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00050704 JAL
        S.R1 = 0x50708
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x50700] = 2

EsoDoom.AotBlocks[0x50708] = function(S)
        -- 0x00050708 BEQ
        if S.R10 == S.R0 then S.pc = 0x50710 else S.pc = 0x5070c end
        return
end
EsoDoom.AotBlockInsnCounts[0x50708] = 1

EsoDoom.AotBlocks[0x5070c] = function(S)
        -- 0x0005070c JAL
        S.pc = 0x4f694
        return
end
EsoDoom.AotBlockInsnCounts[0x5070c] = 1

EsoDoom.AotBlocks[0x50710] = function(S)
        -- 0x00050710 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00050714 LW
        S.R11 = S.mem[(S.R2 + (180))] or 0
        -- 0x00050718 ADDI
        S.R15 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005071c ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00050720 JAL
        S.pc = 0x506d0
        return
end
EsoDoom.AotBlockInsnCounts[0x50710] = 5

EsoDoom.AotBlocks[0x50724] = function(S)
        -- 0x00050724 BEQ
        if S.R22 == S.R0 then S.pc = 0x50940 else S.pc = 0x50728 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50724] = 1

EsoDoom.AotBlocks[0x50728] = function(S)
        -- 0x00050728 LW
        S.R29 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005072c ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00050730 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00050734 JAL
        S.pc = 0x4e870
        return
end
EsoDoom.AotBlockInsnCounts[0x50728] = 4

EsoDoom.AotBlocks[0x50808] = function(S)
        -- 0x00050808 LW
        S.R6 = S.mem[(S.R2 + (64))] or 0
        -- 0x0005080c LW
        S.R16 = S.mem[(S.R2 + (68))] or 0
        -- 0x00050810 LW
        S.R28 = S.mem[(S.R2 + (72))] or 0
        -- 0x00050814 ADDI
        S.R22 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00050818 ADDI
        S.R17 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0005081c ADDI
        S.R9 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00050820 ADDI
        S.R8 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00050824 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x00050828 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005082c SW
        S.mem[(S.R8 + (0))] = S.R22
        -- 0x00050830 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x00050834 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00050838 SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x0005083c ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00050840 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00050844 BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4fb40 else S.pc = 0x50848 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50808] = 16

EsoDoom.AotBlocks[0x50824] = function(S)
        -- 0x00050824 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x00050828 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005082c SW
        S.mem[(S.R8 + (0))] = S.R22
        -- 0x00050830 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x00050834 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00050838 SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x0005083c ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00050840 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00050844 BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4fb40 else S.pc = 0x50848 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50824] = 9

EsoDoom.AotBlocks[0x50848] = function(S)
        -- 0x00050848 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005084c ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00050850 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00050854 SW
        S.mem[(S.R2 + (84))] = S.R28
        -- 0x00050858 SW
        S.mem[(S.R2 + (72))] = S.R16
        -- 0x0005085c SW
        S.mem[(S.R2 + (68))] = S.R6
        -- 0x00050860 SW
        S.mem[(S.R2 + (64))] = S.R17
        -- 0x00050864 JAL
        S.R1 = 0x50868
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x50848] = 8

EsoDoom.AotBlocks[0x50868] = function(S)
        -- 0x00050868 BEQ
        if S.R10 == S.R0 then S.pc = 0x50870 else S.pc = 0x5086c end
        return
end
EsoDoom.AotBlockInsnCounts[0x50868] = 1

EsoDoom.AotBlocks[0x5086c] = function(S)
        -- 0x0005086c JAL
        S.pc = 0x4f690
        return
end
EsoDoom.AotBlockInsnCounts[0x5086c] = 1

EsoDoom.AotBlocks[0x50870] = function(S)
        -- 0x00050870 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00050874 LW
        S.R28 = S.mem[(S.R2 + (84))] or 0
        -- 0x00050878 LW
        S.R16 = S.mem[(S.R2 + (72))] or 0
        -- 0x0005087c LW
        S.R6 = S.mem[(S.R2 + (68))] or 0
        -- 0x00050880 LW
        S.R17 = S.mem[(S.R2 + (64))] or 0
        -- 0x00050884 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00050888 JAL
        S.pc = 0x4fb40
        return
end
EsoDoom.AotBlockInsnCounts[0x50870] = 7

EsoDoom.AotBlocks[0x5088c] = function(S)
        -- 0x0005088c ADDI
        S.R28 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00050890 JAL
        S.pc = 0x50294
        return
end
EsoDoom.AotBlockInsnCounts[0x5088c] = 2

EsoDoom.AotBlocks[0x508a8] = function(S)
        -- 0x000508a8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R6, 0x1)
        -- 0x000508ac BNE
        if S.R14 ~= S.R0 then S.pc = 0x508b4 else S.pc = 0x508b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x508a8] = 2

EsoDoom.AotBlocks[0x508b0] = function(S)
        -- 0x000508b0 JAL
        S.pc = 0x4e8dc
        return
end
EsoDoom.AotBlockInsnCounts[0x508b0] = 1

EsoDoom.AotBlocks[0x508b4] = function(S)
        -- 0x000508b4 LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x000508b8 LW
        S.R15 = S.mem[(S.R2 + (48))] or 0
        -- 0x000508bc LW
        S.R14 = S.mem[(S.R2 + (52))] or 0
        -- 0x000508c0 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x000508c4 ADD
        S.R12 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x000508c8 SW
        S.mem[(S.R8 + (0))] = S.R14
        -- 0x000508cc SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x000508d0 SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x000508d4 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x000508d8 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000508dc BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x51160 else S.pc = 0x508e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x508b4] = 11

EsoDoom.AotBlocks[0x508e0] = function(S)
        -- 0x000508e0 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x000508e4 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x000508e8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000508ec SW
        S.mem[(S.R2 + (64))] = S.R28
        -- 0x000508f0 SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x000508f4 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x000508f8 JAL
        S.R1 = 0x508fc
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x508e0] = 7

EsoDoom.AotBlocks[0x508fc] = function(S)
        -- 0x000508fc BEQ
        if S.R10 == S.R0 then S.pc = 0x50904 else S.pc = 0x50900 end
        return
end
EsoDoom.AotBlockInsnCounts[0x508fc] = 1

EsoDoom.AotBlocks[0x50900] = function(S)
        -- 0x00050900 JAL
        S.pc = 0x4f690
        return
end
EsoDoom.AotBlockInsnCounts[0x50900] = 1

EsoDoom.AotBlocks[0x50904] = function(S)
        -- 0x00050904 LW
        S.R11 = S.mem[(S.R2 + (132))] or 0
        -- 0x00050908 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005090c LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x00050910 LW
        S.R28 = S.mem[(S.R2 + (64))] or 0
        -- 0x00050914 LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x00050918 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005091c ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00050920 JAL
        S.pc = 0x4ebd0
        return
end
EsoDoom.AotBlockInsnCounts[0x50904] = 8

EsoDoom.AotBlocks[0x50924] = function(S)
        -- 0x00050924 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00050928 ADD
        S.R15 = BitAnd((S.R26 + S.R15), 0xFFFFFFFF)
        -- 0x0005092c SUB
        S.R24 = BitAnd((S.R15 - S.R22), 0xFFFFFFFF)
        -- 0x00050930 SUB
        S.R9 = BitAnd((S.R14 - S.R9), 0xFFFFFFFF)
        -- 0x00050934 BGE
        do local a = S.R9; local b = S.R24
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4fbe0 else S.pc = 0x50938 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50924] = 5

EsoDoom.AotBlocks[0x50938] = function(S)
        -- 0x00050938 ADDI
        S.R24 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005093c JAL
        S.pc = 0x4fbe0
        return
end
EsoDoom.AotBlockInsnCounts[0x50938] = 2

EsoDoom.AotBlocks[0x50940] = function(S)
        -- 0x00050940 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00050944 JAL
        S.pc = 0x4e8a4
        return
end
EsoDoom.AotBlockInsnCounts[0x50940] = 2

EsoDoom.AotBlocks[0x5096c] = function(S)
        -- 0x0005096c JAL
        S.pc = 0x4e72c
        return
end
EsoDoom.AotBlockInsnCounts[0x5096c] = 1

EsoDoom.AotBlocks[0x509e4] = function(S)
        -- 0x000509e4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000509e8 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x000509ec ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000509f0 JAL
        S.R1 = 0x509f4
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x509e4] = 4

EsoDoom.AotBlocks[0x509f4] = function(S)
        -- 0x000509f4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x509fc else S.pc = 0x509f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x509f4] = 1

EsoDoom.AotBlocks[0x509f8] = function(S)
        -- 0x000509f8 JAL
        S.pc = 0x4ea10
        return
end
EsoDoom.AotBlockInsnCounts[0x509f8] = 1

EsoDoom.AotBlocks[0x509fc] = function(S)
        -- 0x000509fc JAL
        S.pc = 0x4f6a8
        return
end
EsoDoom.AotBlockInsnCounts[0x509fc] = 1

EsoDoom.AotBlocks[0x50a00] = function(S)
        -- 0x00050a00 LW
        S.R12 = S.mem[(S.R2 + (80))] or 0
        -- 0x00050a04 LW
        S.R11 = S.mem[(S.R2 + (76))] or 0
        -- 0x00050a08 SUB
        S.R8 = BitAnd((S.R26 - S.R12), 0xFFFFFFFF)
        -- 0x00050a0c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00050a10 JAL
        S.R1 = 0x50a14
        S.pc = 0x542c0
        return
end
EsoDoom.AotBlockInsnCounts[0x50a00] = 5

EsoDoom.AotBlocks[0x50a14] = function(S)
        -- 0x00050a14 LW
        S.R14 = S.mem[(S.R2 + (56))] or 0
        -- 0x00050a18 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00050a1c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00050a20 LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00050a24 ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00050a28 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00050a2c SLTU
        S.R15 = (S.R0 < S.R15) and 1 or 0
        -- 0x00050a30 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00050a34 SW
        S.mem[(S.R2 + (56))] = S.R15
        -- 0x00050a38 JAL
        S.R1 = 0x50a3c
        S.pc = 0x61b00
        return
end
EsoDoom.AotBlockInsnCounts[0x50a14] = 10

EsoDoom.AotBlocks[0x50a3c] = function(S)
        -- 0x00050a3c ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00050a40 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00050a44 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00050a48 ADDI
        S.R18 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00050a4c JAL
        S.R1 = 0x50a50
        S.pc = 0x621ac
        return
end
EsoDoom.AotBlockInsnCounts[0x50a3c] = 5

EsoDoom.AotBlocks[0x50a50] = function(S)
        -- 0x00050a50 ADDI
        S.R15 = BitAnd((S.R10 + (48)), 0xFFFFFFFF)
        -- 0x00050a54 ADDI
        S.R26 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x00050a58 SB
        do local a = S.R8 + (-1)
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
        -- 0x00050a5c ADDI
        S.R8 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00050a60 JAL
        S.pc = 0x5024c
        return
end
EsoDoom.AotBlockInsnCounts[0x50a50] = 5

EsoDoom.AotBlocks[0x50a64] = function(S)
        -- 0x00050a64 LW
        S.R10 = S.mem[(S.R22 + (88))] or 0
        -- 0x00050a68 JAL
        S.R1 = 0x50a6c
        S.pc = 0x54788
        return
end
EsoDoom.AotBlockInsnCounts[0x50a64] = 2

EsoDoom.AotBlocks[0x50a6c] = function(S)
        -- 0x00050a6c JAL
        S.pc = 0x4e968
        return
end
EsoDoom.AotBlockInsnCounts[0x50a6c] = 1

EsoDoom.AotBlocks[0x50b54] = function(S)
        -- 0x00050b54 BEQ
        if S.R29 == S.R0 then S.pc = 0x5122c else S.pc = 0x50b58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50b54] = 1

EsoDoom.AotBlocks[0x50b58] = function(S)
        -- 0x00050b58 ADDI
        S.R14 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x00050b5c SB
        do local a = S.R2 + (127)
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
        -- 0x00050b60 ADDI
        S.R28 = BitAnd((S.R28 + (1)), 0xFFFFFFFF)
        -- 0x00050b64 LW
        S.R15 = S.mem[(S.R2 + (28))] or 0
        -- 0x00050b68 ADDI
        S.R6 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00050b6c SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x00050b70 ADDI
        S.R9 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00050b74 SW
        S.mem[(S.R2 + (36))] = S.R15
        -- 0x00050b78 JAL
        S.pc = 0x4e81c
        return
end
EsoDoom.AotBlockInsnCounts[0x50b58] = 9

EsoDoom.AotBlocks[0x50b64] = function(S)
        -- 0x00050b64 LW
        S.R15 = S.mem[(S.R2 + (28))] or 0
        -- 0x00050b68 ADDI
        S.R6 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00050b6c SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x00050b70 ADDI
        S.R9 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00050b74 SW
        S.mem[(S.R2 + (36))] = S.R15
        -- 0x00050b78 JAL
        S.pc = 0x4e81c
        return
end
EsoDoom.AotBlockInsnCounts[0x50b64] = 6

EsoDoom.AotBlocks[0x50de8] = function(S)
        -- 0x00050de8 ANDI
        S.R6 = EsoDoom.BitAnd(S.R6, 0xfffffbff)
        -- 0x00050dec ORI
        S.R6 = BitAnd(EsoDoom.BitOr(S.R6, 0x2), 0xFFFFFFFF)
        -- 0x00050df0 SW
        S.mem[(S.R2 + (24))] = S.R10
        -- 0x00050df4 ADDI
        S.R16 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00050df8 ADDI
        S.R30 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00050dfc JAL
        S.pc = 0x50000
        return
end
EsoDoom.AotBlockInsnCounts[0x50de8] = 6

EsoDoom.AotBlocks[0x50e00] = function(S)
        -- 0x00050e00 LW
        S.R25 = S.mem[(S.R2 + (28))] or 0
        -- 0x00050e04 LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x00050e08 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R25, S.R15), 0xFFFFFFFF)
        -- 0x00050e0c BEQ
        if S.R14 == S.R0 then S.pc = 0x5182c else S.pc = 0x50e10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50e00] = 4

EsoDoom.AotBlocks[0x50e10] = function(S)
        -- 0x00050e10 LW
        S.R13 = S.mem[(S.R2 + (32))] or 0
        -- 0x00050e14 SW
        S.mem[(S.R2 + (68))] = S.R26
        -- 0x00050e18 SW
        S.mem[(S.R2 + (88))] = S.R27
        -- 0x00050e1c ADD
        S.R9 = BitAnd((S.R26 + S.R13), 0xFFFFFFFF)
        -- 0x00050e20 LW
        S.R27 = S.mem[(S.R2 + (56))] or 0
        -- 0x00050e24 LW
        S.R26 = S.mem[(S.R2 + (80))] or 0
        -- 0x00050e28 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00050e2c ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00050e30 ADDI
        S.R24 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00050e34 AUIPC
        S.R13 = 0x47ce34
        -- 0x00050e38 ADDI
        S.R13 = BitAnd((S.R13 + (-1356)), 0xFFFFFFFF)
        -- 0x00050e3c SW
        S.mem[(S.R2 + (64))] = S.R17
        -- 0x00050e40 SW
        S.mem[(S.R2 + (72))] = S.R6
        -- 0x00050e44 ADDI
        S.R8 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00050e48 SW
        S.mem[(S.R2 + (84))] = S.R28
        -- 0x00050e4c SW
        S.mem[(S.R2 + (28))] = S.R18
        -- 0x00050e50 BLT
        do local a = S.R0; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50ee4 else S.pc = 0x50e54 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50e10] = 17

EsoDoom.AotBlocks[0x50e50] = function(S)
        -- 0x00050e50 BLT
        do local a = S.R0; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50ee4 else S.pc = 0x50e54 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50e50] = 1

EsoDoom.AotBlocks[0x50e54] = function(S)
        -- 0x00050e54 ADDI
        S.R27 = BitAnd((S.R27 + (-1)), 0xFFFFFFFF)
        -- 0x00050e58 ADDI
        S.R25 = BitAnd((S.R25 + (-1)), 0xFFFFFFFF)
        -- 0x00050e5c LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x00050e60 LW
        S.R10 = S.mem[(S.R2 + (76))] or 0
        -- 0x00050e64 ADD
        S.R12 = BitAnd((S.R12 + S.R26), 0xFFFFFFFF)
        -- 0x00050e68 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00050e6c SW
        S.mem[(S.R11 + (0))] = S.R10
        -- 0x00050e70 SW
        S.mem[(S.R11 + (4))] = S.R26
        -- 0x00050e74 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00050e78 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x00050e7c ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x00050e80 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50f98 else S.pc = 0x50e84 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50e54] = 12

EsoDoom.AotBlocks[0x50e5c] = function(S)
        -- 0x00050e5c LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x00050e60 LW
        S.R10 = S.mem[(S.R2 + (76))] or 0
        -- 0x00050e64 ADD
        S.R12 = BitAnd((S.R12 + S.R26), 0xFFFFFFFF)
        -- 0x00050e68 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00050e6c SW
        S.mem[(S.R11 + (0))] = S.R10
        -- 0x00050e70 SW
        S.mem[(S.R11 + (4))] = S.R26
        -- 0x00050e74 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00050e78 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x00050e7c ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x00050e80 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50f98 else S.pc = 0x50e84 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50e5c] = 10

EsoDoom.AotBlocks[0x50e84] = function(S)
        -- 0x00050e84 LBU
        do local a = S.R27 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00050e88 SUB
        S.R18 = BitAnd((S.R9 - S.R22), 0xFFFFFFFF)
        -- 0x00050e8c ADDI
        S.R30 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00050e90 BGE
        do local a = S.R10; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x50e98 else S.pc = 0x50e94 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50e84] = 4

EsoDoom.AotBlocks[0x50e94] = function(S)
        -- 0x00050e94 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00050e98 BGE
        do local a = S.R0; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x50ec4 else S.pc = 0x50e9c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50e94] = 2

EsoDoom.AotBlocks[0x50e98] = function(S)
        -- 0x00050e98 BGE
        do local a = S.R0; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x50ec4 else S.pc = 0x50e9c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50e98] = 1

EsoDoom.AotBlocks[0x50e9c] = function(S)
        -- 0x00050e9c LW
        S.R10 = S.mem[(S.R2 + (180))] or 0
        -- 0x00050ea0 ADD
        S.R12 = BitAnd((S.R12 + S.R18), 0xFFFFFFFF)
        -- 0x00050ea4 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00050ea8 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00050eac SW
        S.mem[(S.R11 + (0))] = S.R22
        -- 0x00050eb0 SW
        S.mem[(S.R11 + (4))] = S.R18
        -- 0x00050eb4 SW
        S.mem[(S.R2 + (180))] = S.R10
        -- 0x00050eb8 BLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x51004 else S.pc = 0x50ebc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50e9c] = 8

EsoDoom.AotBlocks[0x50ebc] = function(S)
        -- 0x00050ebc LBU
        do local a = S.R27 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00050ec0 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x00050ec4 XORI
        S.R31 = BitAnd(EsoDoom.BitXor(S.R18, 0xffffffff), 0xFFFFFFFF)
        -- 0x00050ec8 SRAI
        S.R31 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x00050ecc AND
        S.R15 = EsoDoom.BitAnd(S.R18, S.R31)
        -- 0x00050ed0 SUB
        S.R18 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x00050ed4 BLT
        do local a = S.R0; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50f1c else S.pc = 0x50ed8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50ebc] = 7

EsoDoom.AotBlocks[0x50ec4] = function(S)
        -- 0x00050ec4 XORI
        S.R31 = BitAnd(EsoDoom.BitXor(S.R18, 0xffffffff), 0xFFFFFFFF)
        -- 0x00050ec8 SRAI
        S.R31 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x00050ecc AND
        S.R15 = EsoDoom.BitAnd(S.R18, S.R31)
        -- 0x00050ed0 SUB
        S.R18 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x00050ed4 BLT
        do local a = S.R0; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50f1c else S.pc = 0x50ed8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50ec4] = 5

EsoDoom.AotBlocks[0x50ec8] = function(S)
        -- 0x00050ec8 SRAI
        S.R31 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x00050ecc AND
        S.R15 = EsoDoom.BitAnd(S.R18, S.R31)
        -- 0x00050ed0 SUB
        S.R18 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x00050ed4 BLT
        do local a = S.R0; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50f1c else S.pc = 0x50ed8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50ec8] = 4

EsoDoom.AotBlocks[0x50ed8] = function(S)
        -- 0x00050ed8 ADD
        S.R22 = BitAnd((S.R22 + S.R10), 0xFFFFFFFF)
        -- 0x00050edc BLT
        do local a = S.R0; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50e50 else S.pc = 0x50ee0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50ed8] = 2

EsoDoom.AotBlocks[0x50ee0] = function(S)
        -- 0x00050ee0 BGE
        do local a = S.R0; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x50eec else S.pc = 0x50ee4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50ee0] = 1

EsoDoom.AotBlocks[0x50ee4] = function(S)
        -- 0x00050ee4 ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x00050ee8 JAL
        S.pc = 0x50e5c
        return
end
EsoDoom.AotBlockInsnCounts[0x50ee4] = 2

EsoDoom.AotBlocks[0x50eec] = function(S)
        -- 0x00050eec SW
        S.mem[(S.R2 + (56))] = S.R27
        -- 0x00050ef0 LW
        S.R17 = S.mem[(S.R2 + (64))] or 0
        -- 0x00050ef4 LW
        S.R26 = S.mem[(S.R2 + (68))] or 0
        -- 0x00050ef8 LW
        S.R6 = S.mem[(S.R2 + (72))] or 0
        -- 0x00050efc LW
        S.R28 = S.mem[(S.R2 + (84))] or 0
        -- 0x00050f00 LW
        S.R27 = S.mem[(S.R2 + (88))] or 0
        -- 0x00050f04 LW
        S.R18 = S.mem[(S.R2 + (28))] or 0
        -- 0x00050f08 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00050f0c BLTU
        if S.R30 < S.R22 then S.pc = 0x50f14 else S.pc = 0x50f10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50eec] = 9

EsoDoom.AotBlocks[0x50f0c] = function(S)
        -- 0x00050f0c BLTU
        if S.R30 < S.R22 then S.pc = 0x50f14 else S.pc = 0x50f10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50f0c] = 1

EsoDoom.AotBlocks[0x50f10] = function(S)
        -- 0x00050f10 JAL
        S.pc = 0x4fb50
        return
end
EsoDoom.AotBlockInsnCounts[0x50f10] = 1

EsoDoom.AotBlocks[0x50f14] = function(S)
        -- 0x00050f14 ADDI
        S.R22 = BitAnd((S.R30 + (0)), 0xFFFFFFFF)
        -- 0x00050f18 JAL
        S.pc = 0x4fb50
        return
end
EsoDoom.AotBlockInsnCounts[0x50f14] = 2

EsoDoom.AotBlocks[0x50f1c] = function(S)
        -- 0x00050f1c LW
        S.R10 = S.mem[(S.R2 + (180))] or 0
        -- 0x00050f20 AUIPC
        S.R31 = 0x47cf20
        -- 0x00050f24 ADDI
        S.R31 = BitAnd((S.R31 + (-1592)), 0xFFFFFFFF)
        -- 0x00050f28 BGE
        do local a = S.R24; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x50fdc else S.pc = 0x50f2c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50f1c] = 4

EsoDoom.AotBlocks[0x50f2c] = function(S)
        -- 0x00050f2c SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x00050f30 SW
        S.mem[(S.R2 + (36))] = S.R30
        -- 0x00050f34 ADDI
        S.R8 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00050f38 ADDI
        S.R18 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00050f3c JAL
        S.pc = 0x50f48
        return
end
EsoDoom.AotBlockInsnCounts[0x50f2c] = 5

EsoDoom.AotBlocks[0x50f40] = function(S)
        -- 0x00050f40 ADDI
        S.R8 = BitAnd((S.R8 + (-16)), 0xFFFFFFFF)
        -- 0x00050f44 BGE
        do local a = S.R24; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x50fc4 else S.pc = 0x50f48 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50f40] = 2

EsoDoom.AotBlocks[0x50f48] = function(S)
        -- 0x00050f48 ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x00050f4c ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00050f50 SW
        S.mem[(S.R11 + (0))] = S.R13
        -- 0x00050f54 SW
        S.mem[(S.R11 + (4))] = S.R24
        -- 0x00050f58 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00050f5c SW
        S.mem[(S.R2 + (180))] = S.R10
        -- 0x00050f60 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x00050f64 BGE
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x50f40 else S.pc = 0x50f68 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50f48] = 8

EsoDoom.AotBlocks[0x50f68] = function(S)
        -- 0x00050f68 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00050f6c LW
        S.R10 = S.mem[(S.R2 + (28))] or 0
        -- 0x00050f70 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00050f74 JAL
        S.R1 = 0x50f78
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x50f68] = 4

EsoDoom.AotBlocks[0x50f78] = function(S)
        -- 0x00050f78 BNE
        if S.R10 ~= S.R0 then S.pc = 0x51110 else S.pc = 0x50f7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x50f78] = 1

EsoDoom.AotBlocks[0x50f7c] = function(S)
        -- 0x00050f7c LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00050f80 LW
        S.R10 = S.mem[(S.R2 + (180))] or 0
        -- 0x00050f84 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00050f88 AUIPC
        S.R13 = 0x47cf88
        -- 0x00050f8c ADDI
        S.R13 = BitAnd((S.R13 + (-1696)), 0xFFFFFFFF)
        -- 0x00050f90 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00050f94 JAL
        S.pc = 0x50f40
        return
end
EsoDoom.AotBlockInsnCounts[0x50f7c] = 7

EsoDoom.AotBlocks[0x50f98] = function(S)
        -- 0x00050f98 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00050f9c LW
        S.R10 = S.mem[(S.R2 + (28))] or 0
        -- 0x00050fa0 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00050fa4 JAL
        S.R1 = 0x50fa8
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x50f98] = 4

EsoDoom.AotBlocks[0x50fa8] = function(S)
        -- 0x00050fa8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x51110 else S.pc = 0x50fac end
        return
end
EsoDoom.AotBlockInsnCounts[0x50fa8] = 1

EsoDoom.AotBlocks[0x50fac] = function(S)
        -- 0x00050fac LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00050fb0 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00050fb4 AUIPC
        S.R13 = 0x47cfb4
        -- 0x00050fb8 ADDI
        S.R13 = BitAnd((S.R13 + (-1740)), 0xFFFFFFFF)
        -- 0x00050fbc ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00050fc0 JAL
        S.pc = 0x50e84
        return
end
EsoDoom.AotBlockInsnCounts[0x50fac] = 6

EsoDoom.AotBlocks[0x50fc4] = function(S)
        -- 0x00050fc4 ADDI
        S.R9 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00050fc8 LW
        S.R30 = S.mem[(S.R2 + (36))] or 0
        -- 0x00050fcc ADDI
        S.R18 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00050fd0 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00050fd4 AUIPC
        S.R31 = 0x47cfd4
        -- 0x00050fd8 ADDI
        S.R31 = BitAnd((S.R31 + (-1772)), 0xFFFFFFFF)
        -- 0x00050fdc ADD
        S.R12 = BitAnd((S.R12 + S.R18), 0xFFFFFFFF)
        -- 0x00050fe0 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00050fe4 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00050fe8 SW
        S.mem[(S.R2 + (180))] = S.R10
        -- 0x00050fec SW
        S.mem[(S.R11 + (0))] = S.R31
        -- 0x00050ff0 SW
        S.mem[(S.R11 + (4))] = S.R18
        -- 0x00050ff4 BLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x510d8 else S.pc = 0x50ff8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50fc4] = 13

EsoDoom.AotBlocks[0x50fdc] = function(S)
        -- 0x00050fdc ADD
        S.R12 = BitAnd((S.R12 + S.R18), 0xFFFFFFFF)
        -- 0x00050fe0 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00050fe4 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00050fe8 SW
        S.mem[(S.R2 + (180))] = S.R10
        -- 0x00050fec SW
        S.mem[(S.R11 + (0))] = S.R31
        -- 0x00050ff0 SW
        S.mem[(S.R11 + (4))] = S.R18
        -- 0x00050ff4 BLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x510d8 else S.pc = 0x50ff8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50fdc] = 7

EsoDoom.AotBlocks[0x50ff8] = function(S)
        -- 0x00050ff8 LBU
        do local a = S.R27 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00050ffc ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x00051000 JAL
        S.pc = 0x50ed8
        return
end
EsoDoom.AotBlockInsnCounts[0x50ff8] = 3

EsoDoom.AotBlocks[0x51004] = function(S)
        -- 0x00051004 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051008 LW
        S.R10 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005100c ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00051010 SW
        S.mem[(S.R2 + (36))] = S.R30
        -- 0x00051014 JAL
        S.R1 = 0x51018
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x51004] = 5

EsoDoom.AotBlocks[0x51018] = function(S)
        -- 0x00051018 BNE
        if S.R10 ~= S.R0 then S.pc = 0x51110 else S.pc = 0x5101c end
        return
end
EsoDoom.AotBlockInsnCounts[0x51018] = 1

EsoDoom.AotBlocks[0x5101c] = function(S)
        -- 0x0005101c LBU
        do local a = S.R27 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00051020 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00051024 LW
        S.R30 = S.mem[(S.R2 + (36))] or 0
        -- 0x00051028 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005102c AUIPC
        S.R13 = 0x47d02c
        -- 0x00051030 ADDI
        S.R13 = BitAnd((S.R13 + (-1860)), 0xFFFFFFFF)
        -- 0x00051034 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00051038 JAL
        S.pc = 0x50ec4
        return
end
EsoDoom.AotBlockInsnCounts[0x5101c] = 8

EsoDoom.AotBlocks[0x51074] = function(S)
        -- 0x00051074 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051078 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005107c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00051080 SW
        S.mem[(S.R2 + (64))] = S.R28
        -- 0x00051084 SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x00051088 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x0005108c JAL
        S.R1 = 0x51090
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x51074] = 7

EsoDoom.AotBlocks[0x51090] = function(S)
        -- 0x00051090 BEQ
        if S.R10 == S.R0 then S.pc = 0x51098 else S.pc = 0x51094 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51090] = 1

EsoDoom.AotBlocks[0x51094] = function(S)
        -- 0x00051094 JAL
        S.pc = 0x4f690
        return
end
EsoDoom.AotBlockInsnCounts[0x51094] = 1

EsoDoom.AotBlocks[0x51098] = function(S)
        -- 0x00051098 LW
        S.R11 = S.mem[(S.R2 + (132))] or 0
        -- 0x0005109c LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x000510a0 LW
        S.R28 = S.mem[(S.R2 + (64))] or 0
        -- 0x000510a4 LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x000510a8 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x000510ac ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000510b0 JAL
        S.pc = 0x4eb8c
        return
end
EsoDoom.AotBlockInsnCounts[0x51098] = 7

EsoDoom.AotBlocks[0x510b4] = function(S)
        -- 0x000510b4 LBU
        do local a = S.R2 + (127); local m = a % 4
          S.R28 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000510b8 SW
        S.mem[(S.R2 + (24))] = S.R22
        -- 0x000510bc ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000510c0 SLTU
        S.R28 = (S.R0 < S.R28) and 1 or 0
        -- 0x000510c4 SW
        S.mem[(S.R2 + (36))] = S.R0
        -- 0x000510c8 SW
        S.mem[(S.R2 + (28))] = S.R0
        -- 0x000510cc ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000510d0 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x000510d4 JAL
        S.pc = 0x4e81c
        return
end
EsoDoom.AotBlockInsnCounts[0x510b4] = 9

EsoDoom.AotBlocks[0x510d8] = function(S)
        -- 0x000510d8 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x000510dc LW
        S.R10 = S.mem[(S.R2 + (28))] or 0
        -- 0x000510e0 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x000510e4 SW
        S.mem[(S.R2 + (36))] = S.R30
        -- 0x000510e8 JAL
        S.R1 = 0x510ec
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x510d8] = 5

EsoDoom.AotBlocks[0x510ec] = function(S)
        -- 0x000510ec BNE
        if S.R10 ~= S.R0 then S.pc = 0x51110 else S.pc = 0x510f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x510ec] = 1

EsoDoom.AotBlocks[0x510f0] = function(S)
        -- 0x000510f0 LBU
        do local a = S.R27 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000510f4 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x000510f8 LW
        S.R30 = S.mem[(S.R2 + (36))] or 0
        -- 0x000510fc ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00051100 AUIPC
        S.R13 = 0x47c100
        -- 0x00051104 ADDI
        S.R13 = BitAnd((S.R13 + (2024)), 0xFFFFFFFF)
        -- 0x00051108 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005110c JAL
        S.pc = 0x50ed8
        return
end
EsoDoom.AotBlockInsnCounts[0x510f0] = 8

EsoDoom.AotBlocks[0x51110] = function(S)
        -- 0x00051110 LW
        S.R18 = S.mem[(S.R2 + (28))] or 0
        -- 0x00051114 LW
        S.R22 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051118 JAL
        S.pc = 0x4f694
        return
end
EsoDoom.AotBlockInsnCounts[0x51110] = 3

EsoDoom.AotBlocks[0x5111c] = function(S)
        -- 0x0005111c LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051120 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00051124 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00051128 SW
        S.mem[(S.R2 + (84))] = S.R28
        -- 0x0005112c SW
        S.mem[(S.R2 + (72))] = S.R16
        -- 0x00051130 SW
        S.mem[(S.R2 + (68))] = S.R6
        -- 0x00051134 SW
        S.mem[(S.R2 + (64))] = S.R17
        -- 0x00051138 JAL
        S.R1 = 0x5113c
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x5111c] = 8

EsoDoom.AotBlocks[0x5113c] = function(S)
        -- 0x0005113c BEQ
        if S.R10 == S.R0 then S.pc = 0x51144 else S.pc = 0x51140 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5113c] = 1

EsoDoom.AotBlocks[0x51140] = function(S)
        -- 0x00051140 JAL
        S.pc = 0x4f690
        return
end
EsoDoom.AotBlockInsnCounts[0x51140] = 1

EsoDoom.AotBlocks[0x51144] = function(S)
        -- 0x00051144 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00051148 LW
        S.R28 = S.mem[(S.R2 + (84))] or 0
        -- 0x0005114c LW
        S.R16 = S.mem[(S.R2 + (72))] or 0
        -- 0x00051150 LW
        S.R6 = S.mem[(S.R2 + (68))] or 0
        -- 0x00051154 LW
        S.R17 = S.mem[(S.R2 + (64))] or 0
        -- 0x00051158 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005115c JAL
        S.pc = 0x4fb2c
        return
end
EsoDoom.AotBlockInsnCounts[0x51144] = 7

EsoDoom.AotBlocks[0x51160] = function(S)
        -- 0x00051160 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00051164 JAL
        S.pc = 0x4ebd8
        return
end
EsoDoom.AotBlockInsnCounts[0x51160] = 2

EsoDoom.AotBlocks[0x51168] = function(S)
        -- 0x00051168 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005116c ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00051170 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00051174 SW
        S.mem[(S.R2 + (64))] = S.R28
        -- 0x00051178 SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x0005117c SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x00051180 JAL
        S.R1 = 0x51184
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x51168] = 7

EsoDoom.AotBlocks[0x51184] = function(S)
        -- 0x00051184 BEQ
        if S.R10 == S.R0 then S.pc = 0x5118c else S.pc = 0x51188 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51184] = 1

EsoDoom.AotBlocks[0x51188] = function(S)
        -- 0x00051188 JAL
        S.pc = 0x4f690
        return
end
EsoDoom.AotBlockInsnCounts[0x51188] = 1

EsoDoom.AotBlocks[0x5118c] = function(S)
        -- 0x0005118c LW
        S.R9 = S.mem[(S.R2 + (132))] or 0
        -- 0x00051190 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00051194 LW
        S.R28 = S.mem[(S.R2 + (64))] or 0
        -- 0x00051198 LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x0005119c LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x000511a0 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000511a4 JAL
        S.pc = 0x4fb98
        return
end
EsoDoom.AotBlockInsnCounts[0x5118c] = 7

EsoDoom.AotBlocks[0x5122c] = function(S)
        -- 0x0005122c LBU
        do local a = S.R2 + (127); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00051230 BEQ
        if S.R14 == S.R0 then S.pc = 0x50b64 else S.pc = 0x51234 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5122c] = 2

EsoDoom.AotBlocks[0x51234] = function(S)
        -- 0x00051234 ADDI
        S.R28 = BitAnd((S.R28 + (1)), 0xFFFFFFFF)
        -- 0x00051238 JAL
        S.pc = 0x50b64
        return
end
EsoDoom.AotBlockInsnCounts[0x51234] = 2

EsoDoom.AotBlocks[0x5123c] = function(S)
        -- 0x0005123c LW
        S.R14 = S.mem[(S.R2 + (28))] or 0
        -- 0x00051240 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00051244 BGEU
        if S.R15 >= S.R14 then S.pc = 0x5124c else S.pc = 0x51248 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5123c] = 3

EsoDoom.AotBlocks[0x51248] = function(S)
        -- 0x00051248 JAL
        S.pc = 0x50220
        return
end
EsoDoom.AotBlockInsnCounts[0x51248] = 1

EsoDoom.AotBlocks[0x5124c] = function(S)
        -- 0x0005124c JAL
        S.pc = 0x5026c
        return
end
EsoDoom.AotBlockInsnCounts[0x5124c] = 1

EsoDoom.AotBlocks[0x51260] = function(S)
        -- 0x00051260 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051264 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00051268 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005126c SW
        S.mem[(S.R2 + (64))] = S.R28
        -- 0x00051270 SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x00051274 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x00051278 JAL
        S.R1 = 0x5127c
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x51260] = 7

EsoDoom.AotBlocks[0x5127c] = function(S)
        -- 0x0005127c BEQ
        if S.R10 == S.R0 then S.pc = 0x51284 else S.pc = 0x51280 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5127c] = 1

EsoDoom.AotBlocks[0x51280] = function(S)
        -- 0x00051280 JAL
        S.pc = 0x4f690
        return
end
EsoDoom.AotBlockInsnCounts[0x51280] = 1

EsoDoom.AotBlocks[0x51284] = function(S)
        -- 0x00051284 LW
        S.R9 = S.mem[(S.R2 + (132))] or 0
        -- 0x00051288 LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005128c LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00051290 LW
        S.R28 = S.mem[(S.R2 + (64))] or 0
        -- 0x00051294 LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x00051298 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005129c ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000512a0 SUB
        S.R9 = BitAnd((S.R15 - S.R9), 0xFFFFFFFF)
        -- 0x000512a4 JAL
        S.pc = 0x4fbe0
        return
end
EsoDoom.AotBlockInsnCounts[0x51284] = 9

EsoDoom.AotBlocks[0x51300] = function(S)
        -- 0x00051300 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x00051304 ADDI
        S.R26 = BitAnd((S.R2 + (252)), 0xFFFFFFFF)
        -- 0x00051308 JAL
        S.pc = 0x505a4
        return
end
EsoDoom.AotBlockInsnCounts[0x51300] = 3

EsoDoom.AotBlocks[0x5130c] = function(S)
        -- 0x0005130c ADDI
        S.R14 = BitAnd((S.R0 + (-16)), 0xFFFFFFFF)
        -- 0x00051310 SUB
        S.R9 = BitAnd((S.R0 - S.R11), 0xFFFFFFFF)
        -- 0x00051314 AUIPC
        S.R22 = 0x47c314
        -- 0x00051318 ADDI
        S.R22 = BitAnd((S.R22 + (1492)), 0xFFFFFFFF)
        -- 0x0005131c BGE
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x513b0 else S.pc = 0x51320 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5130c] = 5

EsoDoom.AotBlocks[0x51320] = function(S)
        -- 0x00051320 ADDI
        S.R15 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00051324 ADDI
        S.R24 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00051328 ADDI
        S.R8 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005132c ADDI
        S.R25 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00051330 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x00051334 SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x00051338 AUIPC
        S.R9 = 0x47c338
        -- 0x0005133c ADDI
        S.R9 = BitAnd((S.R9 + (1456)), 0xFFFFFFFF)
        -- 0x00051340 ADDI
        S.R22 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x00051344 JAL
        S.pc = 0x51350
        return
end
EsoDoom.AotBlockInsnCounts[0x51320] = 10

EsoDoom.AotBlocks[0x51348] = function(S)
        -- 0x00051348 ADDI
        S.R8 = BitAnd((S.R8 + (-16)), 0xFFFFFFFF)
        -- 0x0005134c BGE
        do local a = S.R24; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x51398 else S.pc = 0x51350 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x51348] = 2

EsoDoom.AotBlocks[0x51350] = function(S)
        -- 0x00051350 ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x00051354 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00051358 SW
        S.mem[(S.R15 + (0))] = S.R9
        -- 0x0005135c SW
        S.mem[(S.R15 + (4))] = S.R24
        -- 0x00051360 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00051364 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x00051368 ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x0005136c BGE
        do local a = S.R25; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x51348 else S.pc = 0x51370 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x51350] = 8

EsoDoom.AotBlocks[0x51370] = function(S)
        -- 0x00051370 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051374 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00051378 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005137c JAL
        S.R1 = 0x51380
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x51370] = 4

EsoDoom.AotBlocks[0x51380] = function(S)
        -- 0x00051380 BEQ
        if S.R10 == S.R0 then S.pc = 0x51388 else S.pc = 0x51384 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51380] = 1

EsoDoom.AotBlocks[0x51384] = function(S)
        -- 0x00051384 JAL
        S.pc = 0x4f690
        return
end
EsoDoom.AotBlockInsnCounts[0x51384] = 1

EsoDoom.AotBlocks[0x51388] = function(S)
        -- 0x00051388 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005138c LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x00051390 ADDI
        S.R15 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00051394 JAL
        S.pc = 0x51348
        return
end
EsoDoom.AotBlockInsnCounts[0x51388] = 4

EsoDoom.AotBlocks[0x51398] = function(S)
        -- 0x00051398 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005139c LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x000513a0 ADDI
        S.R28 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000513a4 ADDI
        S.R22 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000513a8 ADDI
        S.R9 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000513ac ADDI
        S.R8 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000513b0 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x000513b4 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x000513b8 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x000513bc SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x000513c0 SW
        S.mem[(S.R8 + (0))] = S.R22
        -- 0x000513c4 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x000513c8 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000513cc BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x51160 else S.pc = 0x513d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x51398] = 14

EsoDoom.AotBlocks[0x513b0] = function(S)
        -- 0x000513b0 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x000513b4 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x000513b8 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x000513bc SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x000513c0 SW
        S.mem[(S.R8 + (0))] = S.R22
        -- 0x000513c4 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x000513c8 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000513cc BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x51160 else S.pc = 0x513d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x513b0] = 8

EsoDoom.AotBlocks[0x513d0] = function(S)
        -- 0x000513d0 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x000513d4 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x000513d8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000513dc SW
        S.mem[(S.R2 + (64))] = S.R28
        -- 0x000513e0 SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x000513e4 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x000513e8 JAL
        S.R1 = 0x513ec
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x513d0] = 7

EsoDoom.AotBlocks[0x513ec] = function(S)
        -- 0x000513ec BEQ
        if S.R10 == S.R0 then S.pc = 0x513f4 else S.pc = 0x513f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x513ec] = 1

EsoDoom.AotBlocks[0x513f0] = function(S)
        -- 0x000513f0 JAL
        S.pc = 0x4f690
        return
end
EsoDoom.AotBlockInsnCounts[0x513f0] = 1

EsoDoom.AotBlocks[0x513f4] = function(S)
        -- 0x000513f4 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x000513f8 LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x000513fc LW
        S.R28 = S.mem[(S.R2 + (64))] or 0
        -- 0x00051400 LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x00051404 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x00051408 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005140c JAL
        S.pc = 0x4ebd8
        return
end
EsoDoom.AotBlockInsnCounts[0x513f4] = 7

EsoDoom.AotBlocks[0x51424] = function(S)
        -- 0x00051424 LW
        S.R8 = S.mem[(S.R2 + (408))] or 0
        -- 0x00051428 LW
        S.R9 = S.mem[(S.R2 + (404))] or 0
        -- 0x0005142c LW
        S.R19 = S.mem[(S.R2 + (396))] or 0
        -- 0x00051430 LW
        S.R20 = S.mem[(S.R2 + (392))] or 0
        -- 0x00051434 LW
        S.R21 = S.mem[(S.R2 + (388))] or 0
        -- 0x00051438 LW
        S.R23 = S.mem[(S.R2 + (380))] or 0
        -- 0x0005143c LW
        S.R24 = S.mem[(S.R2 + (376))] or 0
        -- 0x00051440 LW
        S.R25 = S.mem[(S.R2 + (372))] or 0
        -- 0x00051444 LW
        S.R26 = S.mem[(S.R2 + (368))] or 0
        -- 0x00051448 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005144c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00051450 JAL
        S.pc = 0x4f6f0
        return
end
EsoDoom.AotBlockInsnCounts[0x51424] = 12

EsoDoom.AotBlocks[0x51448] = function(S)
        -- 0x00051448 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005144c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00051450 JAL
        S.pc = 0x4f6f0
        return
end
EsoDoom.AotBlockInsnCounts[0x51448] = 3

EsoDoom.AotBlocks[0x51478] = function(S)
        -- 0x00051478 LW
        S.R22 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005147c SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x00051480 LHU
        do local a = S.R22 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x00051484 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x40), 0xFFFFFFFF)
        -- 0x00051488 SH
        do local a = S.R22 + (12)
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
        -- 0x0005148c JAL
        S.pc = 0x4f694
        return
end
EsoDoom.AotBlockInsnCounts[0x51478] = 6

EsoDoom.AotBlocks[0x51580] = function(S)
        -- 0x00051580 LW
        S.R17 = S.mem[(S.R2 + (16))] or 0
        -- 0x00051584 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00051588 LW
        S.R22 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005158c ADDI
        S.R6 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00051590 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00051594 JAL
        S.pc = 0x50568
        return
end
EsoDoom.AotBlockInsnCounts[0x51580] = 6

EsoDoom.AotBlocks[0x51608] = function(S)
        -- 0x00051608 SW
        S.mem[(S.R2 + (24))] = S.R22
        -- 0x0005160c BEQ
        if S.R14 == S.R0 then S.pc = 0x516a4 else S.pc = 0x51610 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51608] = 2

EsoDoom.AotBlocks[0x51610] = function(S)
        -- 0x00051610 ADDI
        S.R28 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00051614 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00051618 SW
        S.mem[(S.R2 + (36))] = S.R0
        -- 0x0005161c ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00051620 SW
        S.mem[(S.R2 + (28))] = S.R0
        -- 0x00051624 ADDI
        S.R24 = BitAnd((S.R0 + (115)), 0xFFFFFFFF)
        -- 0x00051628 JAL
        S.pc = 0x4e81c
        return
end
EsoDoom.AotBlockInsnCounts[0x51610] = 7

EsoDoom.AotBlocks[0x51698] = function(S)
        -- 0x00051698 AUIPC
        S.R22 = 0x47c698
        -- 0x0005169c ADDI
        S.R22 = BitAnd((S.R22 + (592)), 0xFFFFFFFF)
        -- 0x000516a0 JAL
        S.pc = 0x5063c
        return
end
EsoDoom.AotBlockInsnCounts[0x51698] = 3

EsoDoom.AotBlocks[0x516a4] = function(S)
        -- 0x000516a4 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000516a8 ADDI
        S.R28 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000516ac SW
        S.mem[(S.R2 + (36))] = S.R0
        -- 0x000516b0 SW
        S.mem[(S.R2 + (28))] = S.R0
        -- 0x000516b4 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000516b8 ADDI
        S.R24 = BitAnd((S.R0 + (115)), 0xFFFFFFFF)
        -- 0x000516bc JAL
        S.pc = 0x4e81c
        return
end
EsoDoom.AotBlockInsnCounts[0x516a4] = 7

EsoDoom.AotBlocks[0x51760] = function(S)
        -- 0x00051760 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x00051764 BNE
        if S.R14 ~= S.R0 then S.pc = 0x51448 else S.pc = 0x51768 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51760] = 2

EsoDoom.AotBlocks[0x51768] = function(S)
        -- 0x00051768 JAL
        S.pc = 0x4ea54
        return
end
EsoDoom.AotBlockInsnCounts[0x51768] = 1

EsoDoom.AotBlocks[0x51790] = function(S)
        -- 0x00051790 LW
        S.R15 = S.mem[(S.R22 + (100))] or 0
        -- 0x00051794 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00051798 BNE
        if S.R15 ~= S.R0 then S.pc = 0x51448 else S.pc = 0x5179c end
        return
end
EsoDoom.AotBlockInsnCounts[0x51790] = 3

EsoDoom.AotBlocks[0x5179c] = function(S)
        -- 0x0005179c JAL
        S.pc = 0x4ea54
        return
end
EsoDoom.AotBlockInsnCounts[0x5179c] = 1

EsoDoom.AotBlocks[0x517cc] = function(S)
        -- 0x000517cc ADDI
        S.R13 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000517d0 ADD
        S.R13 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x000517d4 XORI
        S.R28 = BitAnd(EsoDoom.BitXor(S.R13, 0xffffffff), 0xFFFFFFFF)
        -- 0x000517d8 SRAI
        S.R28 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x000517dc AND
        S.R28 = EsoDoom.BitAnd(S.R13, S.R28)
        -- 0x000517e0 JAL
        S.pc = 0x50b54
        return
end
EsoDoom.AotBlockInsnCounts[0x517cc] = 6

EsoDoom.AotBlocks[0x5182c] = function(S)
        -- 0x0005182c LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x00051830 ADD
        S.R30 = BitAnd((S.R26 + S.R15), 0xFFFFFFFF)
        -- 0x00051834 JAL
        S.pc = 0x50f0c
        return
end
EsoDoom.AotBlockInsnCounts[0x5182c] = 3

EsoDoom.AotBlocks[0x51838] = function(S)
        -- 0x00051838 LW
        S.R22 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005183c LHU
        do local a = S.R22 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x00051840 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x40), 0xFFFFFFFF)
        -- 0x00051844 SH
        do local a = S.R22 + (12)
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
        -- 0x00051848 JAL
        S.pc = 0x4f694
        return
end
EsoDoom.AotBlockInsnCounts[0x51838] = 5

EsoDoom.AotBlocks[0x51868] = function(S)
        -- 0x00051868 SW
        S.mem[(S.R2 + (36))] = S.R0
        -- 0x0005186c SW
        S.mem[(S.R2 + (28))] = S.R0
        -- 0x00051870 JAL
        S.pc = 0x4e81c
        return
end
EsoDoom.AotBlockInsnCounts[0x51868] = 3

EsoDoom.AotBlocks[0x51884] = function(S)
        -- 0x00051884 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00051888 LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0005188c ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00051890 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00051894 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00051898 JAL
        S.pc = 0x4e600
        return
end
EsoDoom.AotBlockInsnCounts[0x51884] = 6

EsoDoom.AotBlocks[0x5189c] = function(S)
        -- 0x0005189c LHU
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
        -- 0x000518a0 LW
        S.R28 = S.mem[(S.R11 + (100))] or 0
        -- 0x000518a4 LHU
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
        -- 0x000518a8 LW
        S.R17 = S.mem[(S.R11 + (28))] or 0
        -- 0x000518ac LW
        S.R16 = S.mem[(S.R11 + (36))] or 0
        -- 0x000518b0 ADDI
        S.R2 = BitAnd((S.R2 + (-1168)), 0xFFFFFFFF)
        -- 0x000518b4 ADDI
        S.R14 = BitAnd((S.R0 + (1024)), 0xFFFFFFFF)
        -- 0x000518b8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffd)
        -- 0x000518bc SW
        S.mem[(S.R2 + (1160))] = S.R8
        -- 0x000518c0 SW
        S.mem[(S.R2 + (1152))] = S.R18
        -- 0x000518c4 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000518c8 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000518cc ADDI
        S.R11 = BitAnd((S.R2 + (128)), 0xFFFFFFFF)
        -- 0x000518d0 ADDI
        S.R10 = BitAnd((S.R2 + (112)), 0xFFFFFFFF)
        -- 0x000518d4 SW
        S.mem[(S.R2 + (1164))] = S.R1
        -- 0x000518d8 SW
        S.mem[(S.R2 + (1156))] = S.R9
        -- 0x000518dc SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x000518e0 ADDI
        S.R9 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000518e4 SH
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
        -- 0x000518e8 SW
        S.mem[(S.R2 + (124))] = S.R28
        -- 0x000518ec SH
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
        -- 0x000518f0 SW
        S.mem[(S.R2 + (52))] = S.R17
        -- 0x000518f4 SW
        S.mem[(S.R2 + (60))] = S.R16
        -- 0x000518f8 SW
        S.mem[(S.R2 + (24))] = S.R11
        -- 0x000518fc SW
        S.mem[(S.R2 + (40))] = S.R11
        -- 0x00051900 SW
        S.mem[(S.R2 + (32))] = S.R14
        -- 0x00051904 SW
        S.mem[(S.R2 + (44))] = S.R14
        -- 0x00051908 SW
        S.mem[(S.R2 + (48))] = S.R0
        -- 0x0005190c JAL
        S.R1 = 0x51910
        S.pc = 0x5477c
        return
end
EsoDoom.AotBlockInsnCounts[0x5189c] = 29

EsoDoom.AotBlocks[0x51910] = function(S)
        -- 0x00051910 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00051914 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00051918 ADDI
        S.R11 = BitAnd((S.R2 + (24)), 0xFFFFFFFF)
        -- 0x0005191c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00051920 JAL
        S.R1 = 0x51924
        S.pc = 0x4e600
        return
end
EsoDoom.AotBlockInsnCounts[0x51910] = 5

EsoDoom.AotBlocks[0x51924] = function(S)
        -- 0x00051924 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00051928 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x51968 else S.pc = 0x5192c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x51924] = 2

EsoDoom.AotBlocks[0x5192c] = function(S)
        -- 0x0005192c LHU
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
        -- 0x00051930 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x40)
        -- 0x00051934 BEQ
        if S.R15 == S.R0 then S.pc = 0x51944 else S.pc = 0x51938 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5192c] = 3

EsoDoom.AotBlocks[0x51938] = function(S)
        -- 0x00051938 LHU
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
        -- 0x0005193c ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x40), 0xFFFFFFFF)
        -- 0x00051940 SH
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
        -- 0x00051944 LW
        S.R10 = S.mem[(S.R2 + (112))] or 0
        -- 0x00051948 JAL
        S.R1 = 0x5194c
        S.pc = 0x54780
        return
end
EsoDoom.AotBlockInsnCounts[0x51938] = 5

EsoDoom.AotBlocks[0x51944] = function(S)
        -- 0x00051944 LW
        S.R10 = S.mem[(S.R2 + (112))] or 0
        -- 0x00051948 JAL
        S.R1 = 0x5194c
        S.pc = 0x54780
        return
end
EsoDoom.AotBlockInsnCounts[0x51944] = 2

EsoDoom.AotBlocks[0x5194c] = function(S)
        -- 0x0005194c LW
        S.R1 = S.mem[(S.R2 + (1164))] or 0
        -- 0x00051950 LW
        S.R8 = S.mem[(S.R2 + (1160))] or 0
        -- 0x00051954 LW
        S.R18 = S.mem[(S.R2 + (1152))] or 0
        -- 0x00051958 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005195c LW
        S.R9 = S.mem[(S.R2 + (1156))] or 0
        -- 0x00051960 ADDI
        S.R2 = BitAnd((S.R2 + (1168)), 0xFFFFFFFF)
        -- 0x00051964 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5194c] = 7

EsoDoom.AotBlocks[0x51968] = function(S)
        -- 0x00051968 ADDI
        S.R11 = BitAnd((S.R2 + (24)), 0xFFFFFFFF)
        -- 0x0005196c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00051970 JAL
        S.R1 = 0x51974
        S.pc = 0x51d90
        return
end
EsoDoom.AotBlockInsnCounts[0x51968] = 3

EsoDoom.AotBlocks[0x51974] = function(S)
        -- 0x00051974 BEQ
        if S.R10 == S.R0 then S.pc = 0x5192c else S.pc = 0x51978 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51974] = 1

EsoDoom.AotBlocks[0x51978] = function(S)
        -- 0x00051978 ADDI
        S.R9 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005197c JAL
        S.pc = 0x5192c
        return
end
EsoDoom.AotBlockInsnCounts[0x51978] = 2

EsoDoom.AotBlocks[0x51980] = function(S)
        -- 0x00051980 LW
        S.R14 = S.mem[(S.R12 + (8))] or 0
        -- 0x00051984 BNE
        if S.R14 ~= S.R0 then S.pc = 0x51994 else S.pc = 0x51988 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51980] = 2

EsoDoom.AotBlocks[0x51988] = function(S)
        -- 0x00051988 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005198c SW
        S.mem[(S.R12 + (4))] = S.R0
        -- 0x00051990 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51988] = 3

EsoDoom.AotBlocks[0x51994] = function(S)
        -- 0x00051994 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00051998 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0005199c SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x000519a0 JAL
        S.R1 = 0x519a4
        S.pc = 0x52874
        return
end
EsoDoom.AotBlockInsnCounts[0x51994] = 4

EsoDoom.AotBlocks[0x519a4] = function(S)
        -- 0x000519a4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000519a8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000519ac SW
        S.mem[(S.R15 + (8))] = S.R0
        -- 0x000519b0 SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x000519b4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000519b8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x519a4] = 6

EsoDoom.AotBlocks[0x519bc] = function(S)
        -- 0x000519bc ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000519c0 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000519c4 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x000519c8 BEQ
        if S.R11 == S.R0 then S.pc = 0x51aac else S.pc = 0x519cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x519bc] = 4

EsoDoom.AotBlocks[0x519cc] = function(S)
        -- 0x000519cc SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x000519d0 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x000519d4 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000519d8 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000519dc BEQ
        if S.R10 == S.R0 then S.pc = 0x519e8 else S.pc = 0x519e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x519cc] = 5

EsoDoom.AotBlocks[0x519e0] = function(S)
        -- 0x000519e0 LW
        S.R15 = S.mem[(S.R10 + (52))] or 0
        -- 0x000519e4 BEQ
        if S.R15 == S.R0 then S.pc = 0x51ae4 else S.pc = 0x519e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x519e0] = 2

EsoDoom.AotBlocks[0x519e8] = function(S)
        -- 0x000519e8 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x000519ec LH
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
        -- 0x000519f0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x000519f4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x51aa0 else S.pc = 0x519f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x519e8] = 4

EsoDoom.AotBlocks[0x519f8] = function(S)
        -- 0x000519f8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x200)
        -- 0x000519fc BEQ
        if S.R14 == S.R0 then S.pc = 0x51aec else S.pc = 0x51a00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x519f8] = 2

EsoDoom.AotBlocks[0x51a00] = function(S)
        -- 0x00051a00 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00051a04 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00051a08 JAL
        S.R1 = 0x51a0c
        S.pc = 0x51b34
        return
end
EsoDoom.AotBlockInsnCounts[0x51a00] = 3

EsoDoom.AotBlocks[0x51a0c] = function(S)
        -- 0x00051a0c LW
        S.R15 = S.mem[(S.R8 + (44))] or 0
        -- 0x00051a10 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00051a14 BEQ
        if S.R15 == S.R0 then S.pc = 0x51a28 else S.pc = 0x51a18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51a0c] = 3

EsoDoom.AotBlocks[0x51a18] = function(S)
        -- 0x00051a18 LW
        S.R11 = S.mem[(S.R8 + (28))] or 0
        -- 0x00051a1c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00051a20 JALR
        do local t = S.R15 + (0); S.R1 = 0x51a24; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51a18] = 3

EsoDoom.AotBlocks[0x51a28] = function(S)
        -- 0x00051a28 LHU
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
        -- 0x00051a2c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x80)
        -- 0x00051a30 BNE
        if S.R15 ~= S.R0 then S.pc = 0x51ad4 else S.pc = 0x51a34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51a28] = 3

EsoDoom.AotBlocks[0x51a34] = function(S)
        -- 0x00051a34 LW
        S.R11 = S.mem[(S.R8 + (48))] or 0
        -- 0x00051a38 BEQ
        if S.R11 == S.R0 then S.pc = 0x51a50 else S.pc = 0x51a3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x51a34] = 2

EsoDoom.AotBlocks[0x51a3c] = function(S)
        -- 0x00051a3c ADDI
        S.R15 = BitAnd((S.R8 + (64)), 0xFFFFFFFF)
        -- 0x00051a40 BEQ
        if S.R11 == S.R15 then S.pc = 0x51a4c else S.pc = 0x51a44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51a3c] = 2

EsoDoom.AotBlocks[0x51a44] = function(S)
        -- 0x00051a44 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00051a48 JAL
        S.R1 = 0x51a4c
        S.pc = 0x56678
        return
end
EsoDoom.AotBlockInsnCounts[0x51a44] = 2

EsoDoom.AotBlocks[0x51a4c] = function(S)
        -- 0x00051a4c SW
        S.mem[(S.R8 + (48))] = S.R0
        -- 0x00051a50 LW
        S.R11 = S.mem[(S.R8 + (68))] or 0
        -- 0x00051a54 BEQ
        if S.R11 == S.R0 then S.pc = 0x51a64 else S.pc = 0x51a58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51a4c] = 3

EsoDoom.AotBlocks[0x51a50] = function(S)
        -- 0x00051a50 LW
        S.R11 = S.mem[(S.R8 + (68))] or 0
        -- 0x00051a54 BEQ
        if S.R11 == S.R0 then S.pc = 0x51a64 else S.pc = 0x51a58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51a50] = 2

EsoDoom.AotBlocks[0x51a58] = function(S)
        -- 0x00051a58 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00051a5c JAL
        S.R1 = 0x51a60
        S.pc = 0x56678
        return
end
EsoDoom.AotBlockInsnCounts[0x51a58] = 2

EsoDoom.AotBlocks[0x51a60] = function(S)
        -- 0x00051a60 SW
        S.mem[(S.R8 + (68))] = S.R0
        -- 0x00051a64 JAL
        S.R1 = 0x51a68
        S.pc = 0x52300
        return
end
EsoDoom.AotBlockInsnCounts[0x51a60] = 2

EsoDoom.AotBlocks[0x51a64] = function(S)
        -- 0x00051a64 JAL
        S.R1 = 0x51a68
        S.pc = 0x52300
        return
end
EsoDoom.AotBlockInsnCounts[0x51a64] = 1

EsoDoom.AotBlocks[0x51a68] = function(S)
        -- 0x00051a68 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x00051a6c SH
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
        -- 0x00051a70 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00051a74 BEQ
        if S.R15 == S.R0 then S.pc = 0x51b1c else S.pc = 0x51a78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51a68] = 4

EsoDoom.AotBlocks[0x51a78] = function(S)
        -- 0x00051a78 LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x00051a7c JAL
        S.R1 = 0x51a80
        S.pc = 0x54780
        return
end
EsoDoom.AotBlockInsnCounts[0x51a78] = 2

EsoDoom.AotBlocks[0x51a80] = function(S)
        -- 0x00051a80 JAL
        S.R1 = 0x51a84
        S.pc = 0x52308
        return
end
EsoDoom.AotBlockInsnCounts[0x51a80] = 1

EsoDoom.AotBlocks[0x51a84] = function(S)
        -- 0x00051a84 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00051a88 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051a8c LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00051a90 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00051a94 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x00051a98 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00051a9c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51a84] = 7

EsoDoom.AotBlocks[0x51aa0] = function(S)
        -- 0x00051aa0 BNE
        if S.R14 ~= S.R0 then S.pc = 0x51a00 else S.pc = 0x51aa4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51aa0] = 1

EsoDoom.AotBlocks[0x51aa4] = function(S)
        -- 0x00051aa4 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051aa8 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00051aac LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00051ab0 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00051ab4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00051ab8 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x00051abc ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00051ac0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51aa4] = 8

EsoDoom.AotBlocks[0x51aac] = function(S)
        -- 0x00051aac LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00051ab0 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00051ab4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00051ab8 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x00051abc ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00051ac0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51aac] = 6

EsoDoom.AotBlocks[0x51ad4] = function(S)
        -- 0x00051ad4 LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x00051ad8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00051adc JAL
        S.R1 = 0x51ae0
        S.pc = 0x56678
        return
end
EsoDoom.AotBlockInsnCounts[0x51ad4] = 3

EsoDoom.AotBlocks[0x51ae0] = function(S)
        -- 0x00051ae0 JAL
        S.pc = 0x51a34
        return
end
EsoDoom.AotBlockInsnCounts[0x51ae0] = 1

EsoDoom.AotBlocks[0x51ae4] = function(S)
        -- 0x00051ae4 JAL
        S.R1 = 0x51ae8
        S.pc = 0x522a0
        return
end
EsoDoom.AotBlockInsnCounts[0x51ae4] = 1

EsoDoom.AotBlocks[0x51ae8] = function(S)
        -- 0x00051ae8 JAL
        S.pc = 0x519e8
        return
end
EsoDoom.AotBlockInsnCounts[0x51ae8] = 1

EsoDoom.AotBlocks[0x51aec] = function(S)
        -- 0x00051aec LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x00051af0 JAL
        S.R1 = 0x51af4
        S.pc = 0x54784
        return
end
EsoDoom.AotBlockInsnCounts[0x51aec] = 2

EsoDoom.AotBlocks[0x51af4] = function(S)
        -- 0x00051af4 LH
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
        -- 0x00051af8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x51a00 else S.pc = 0x51afc end
        return
end
EsoDoom.AotBlockInsnCounts[0x51af4] = 2

EsoDoom.AotBlocks[0x51afc] = function(S)
        -- 0x00051afc LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x00051b00 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00051b04 BNE
        if S.R15 ~= S.R0 then S.pc = 0x51aa4 else S.pc = 0x51b08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51afc] = 3

EsoDoom.AotBlocks[0x51b08] = function(S)
        -- 0x00051b08 LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x00051b0c JAL
        S.R1 = 0x51b10
        S.pc = 0x54788
        return
end
EsoDoom.AotBlockInsnCounts[0x51b08] = 2

EsoDoom.AotBlocks[0x51b10] = function(S)
        -- 0x00051b10 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051b14 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00051b18 JAL
        S.pc = 0x51aac
        return
end
EsoDoom.AotBlockInsnCounts[0x51b10] = 3

EsoDoom.AotBlocks[0x51b1c] = function(S)
        -- 0x00051b1c LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x00051b20 JAL
        S.R1 = 0x51b24
        S.pc = 0x54788
        return
end
EsoDoom.AotBlockInsnCounts[0x51b1c] = 2

EsoDoom.AotBlocks[0x51b24] = function(S)
        -- 0x00051b24 JAL
        S.pc = 0x51a78
        return
end
EsoDoom.AotBlockInsnCounts[0x51b24] = 1

EsoDoom.AotBlocks[0x51b28] = function(S)
        -- 0x00051b28 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00051b2c LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00051b30 JAL
        S.pc = 0x519bc
        return
end
EsoDoom.AotBlockInsnCounts[0x51b28] = 3

EsoDoom.AotBlocks[0x51b34] = function(S)
        -- 0x00051b34 LH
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
        -- 0x00051b38 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00051b3c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00051b40 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00051b44 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00051b48 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0x8)
        -- 0x00051b4c ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00051b50 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00051b54 BNE
        if S.R15 ~= S.R0 then S.pc = 0x51c78 else S.pc = 0x51b58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51b34] = 9

EsoDoom.AotBlocks[0x51b58] = function(S)
        -- 0x00051b58 LUI
        S.R15 = 0x1000
        -- 0x00051b5c ADDI
        S.R15 = BitAnd((S.R15 + (-2048)), 0xFFFFFFFF)
        -- 0x00051b60 LW
        S.R13 = S.mem[(S.R11 + (4))] or 0
        -- 0x00051b64 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00051b68 SH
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
        -- 0x00051b6c BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x51d04 else S.pc = 0x51b70 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x51b58] = 6

EsoDoom.AotBlocks[0x51b70] = function(S)
        -- 0x00051b70 LW
        S.R16 = S.mem[(S.R8 + (40))] or 0
        -- 0x00051b74 BEQ
        if S.R16 == S.R0 then S.pc = 0x51c60 else S.pc = 0x51b78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51b70] = 2

EsoDoom.AotBlocks[0x51b78] = function(S)
        -- 0x00051b78 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00051b7c SLLI
        S.R13 = BitAnd((S.R14 * 524288), 0xFFFFFFFF)
        -- 0x00051b80 LW
        S.R9 = S.mem[(S.R19 + (0))] or 0
        -- 0x00051b84 SW
        S.mem[(S.R19 + (0))] = S.R0
        -- 0x00051b88 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x51d1c else S.pc = 0x51b8c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x51b78] = 5

EsoDoom.AotBlocks[0x51b8c] = function(S)
        -- 0x00051b8c LW
        S.R11 = S.mem[(S.R8 + (28))] or 0
        -- 0x00051b90 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00051b94 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00051b98 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00051b9c JALR
        do local t = S.R16 + (0); S.R1 = 0x51ba0; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51b8c] = 5

EsoDoom.AotBlocks[0x51bb4] = function(S)
        -- 0x00051bb4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x00051bb8 BEQ
        if S.R15 == S.R0 then S.pc = 0x51bd4 else S.pc = 0x51bbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x51bb4] = 2

EsoDoom.AotBlocks[0x51bbc] = function(S)
        -- 0x00051bbc LW
        S.R14 = S.mem[(S.R8 + (4))] or 0
        -- 0x00051bc0 LW
        S.R15 = S.mem[(S.R8 + (48))] or 0
        -- 0x00051bc4 SUB
        S.R12 = BitAnd((S.R12 - S.R14), 0xFFFFFFFF)
        -- 0x00051bc8 BEQ
        if S.R15 == S.R0 then S.pc = 0x51bd4 else S.pc = 0x51bcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x51bbc] = 4

EsoDoom.AotBlocks[0x51bcc] = function(S)
        -- 0x00051bcc LW
        S.R15 = S.mem[(S.R8 + (60))] or 0
        -- 0x00051bd0 SUB
        S.R12 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x00051bd4 LW
        S.R11 = S.mem[(S.R8 + (28))] or 0
        -- 0x00051bd8 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00051bdc ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00051be0 JALR
        do local t = S.R16 + (0); S.R1 = 0x51be4; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51bcc] = 6

EsoDoom.AotBlocks[0x51bd4] = function(S)
        -- 0x00051bd4 LW
        S.R11 = S.mem[(S.R8 + (28))] or 0
        -- 0x00051bd8 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00051bdc ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00051be0 JALR
        do local t = S.R16 + (0); S.R1 = 0x51be4; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51bd4] = 4

EsoDoom.AotBlocks[0x51c60] = function(S)
        -- 0x00051c60 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00051c64 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00051c68 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00051c6c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00051c70 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00051c74 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51c60] = 6

EsoDoom.AotBlocks[0x51c78] = function(S)
        -- 0x00051c78 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00051c7c LW
        S.R18 = S.mem[(S.R11 + (16))] or 0
        -- 0x00051c80 BEQ
        if S.R18 == S.R0 then S.pc = 0x51d14 else S.pc = 0x51c84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51c78] = 3

EsoDoom.AotBlocks[0x51c84] = function(S)
        -- 0x00051c84 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00051c88 LW
        S.R9 = S.mem[(S.R11 + (0))] or 0
        -- 0x00051c8c ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x00051c90 SW
        S.mem[(S.R11 + (0))] = S.R18
        -- 0x00051c94 SUB
        S.R9 = BitAnd((S.R9 - S.R18), 0xFFFFFFFF)
        -- 0x00051c98 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00051c9c BNE
        if S.R14 ~= S.R0 then S.pc = 0x51ca4 else S.pc = 0x51ca0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51c84] = 7

EsoDoom.AotBlocks[0x51ca0] = function(S)
        -- 0x00051ca0 LW
        S.R15 = S.mem[(S.R11 + (20))] or 0
        -- 0x00051ca4 SW
        S.mem[(S.R8 + (8))] = S.R15
        -- 0x00051ca8 BLT
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x51cb8 else S.pc = 0x51cac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x51ca0] = 3

EsoDoom.AotBlocks[0x51ca4] = function(S)
        -- 0x00051ca4 SW
        S.mem[(S.R8 + (8))] = S.R15
        -- 0x00051ca8 BLT
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x51cb8 else S.pc = 0x51cac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x51ca4] = 2

EsoDoom.AotBlocks[0x51cac] = function(S)
        -- 0x00051cac JAL
        S.pc = 0x51d10
        return
end
EsoDoom.AotBlockInsnCounts[0x51cac] = 1

EsoDoom.AotBlocks[0x51cb8] = function(S)
        -- 0x00051cb8 LW
        S.R15 = S.mem[(S.R8 + (36))] or 0
        -- 0x00051cbc LW
        S.R11 = S.mem[(S.R8 + (28))] or 0
        -- 0x00051cc0 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00051cc4 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00051cc8 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00051ccc JALR
        do local t = S.R15 + (0); S.R1 = 0x51cd0; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51cb8] = 6

EsoDoom.AotBlocks[0x51d04] = function(S)
        -- 0x00051d04 LW
        S.R13 = S.mem[(S.R11 + (60))] or 0
        -- 0x00051d08 BLT
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x51b70 else S.pc = 0x51d0c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x51d04] = 2

EsoDoom.AotBlocks[0x51d0c] = function(S)
        -- 0x00051d0c JAL
        S.pc = 0x51c60
        return
end
EsoDoom.AotBlockInsnCounts[0x51d0c] = 1

EsoDoom.AotBlocks[0x51d10] = function(S)
        -- 0x00051d10 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00051d14 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00051d18 JAL
        S.pc = 0x51c60
        return
end
EsoDoom.AotBlockInsnCounts[0x51d10] = 3

EsoDoom.AotBlocks[0x51d14] = function(S)
        -- 0x00051d14 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00051d18 JAL
        S.pc = 0x51c60
        return
end
EsoDoom.AotBlockInsnCounts[0x51d14] = 2

EsoDoom.AotBlocks[0x51d1c] = function(S)
        -- 0x00051d1c LW
        S.R12 = S.mem[(S.R8 + (80))] or 0
        -- 0x00051d20 JAL
        S.pc = 0x51bb4
        return
end
EsoDoom.AotBlockInsnCounts[0x51d1c] = 2

EsoDoom.AotBlocks[0x51d90] = function(S)
        -- 0x00051d90 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00051d94 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00051d98 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00051d9c BEQ
        if S.R10 == S.R0 then S.pc = 0x51da8 else S.pc = 0x51da0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51d90] = 4

EsoDoom.AotBlocks[0x51da0] = function(S)
        -- 0x00051da0 LW
        S.R15 = S.mem[(S.R10 + (52))] or 0
        -- 0x00051da4 BEQ
        if S.R15 == S.R0 then S.pc = 0x51e40 else S.pc = 0x51da8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51da0] = 2

EsoDoom.AotBlocks[0x51da8] = function(S)
        -- 0x00051da8 LH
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
        -- 0x00051dac ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00051db0 BEQ
        if S.R13 == S.R0 then S.pc = 0x51df4 else S.pc = 0x51db4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51da8] = 3

EsoDoom.AotBlocks[0x51db4] = function(S)
        -- 0x00051db4 LW
        S.R15 = S.mem[(S.R11 + (100))] or 0
        -- 0x00051db8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00051dbc BNE
        if S.R15 ~= S.R0 then S.pc = 0x51dc8 else S.pc = 0x51dc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51db4] = 3

EsoDoom.AotBlocks[0x51dc0] = function(S)
        -- 0x00051dc0 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x200)
        -- 0x00051dc4 BEQ
        if S.R13 == S.R0 then S.pc = 0x51e04 else S.pc = 0x51dc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51dc0] = 2

EsoDoom.AotBlocks[0x51dc8] = function(S)
        -- 0x00051dc8 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00051dcc SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x00051dd0 JAL
        S.R1 = 0x51dd4
        S.pc = 0x51b34
        return
end
EsoDoom.AotBlockInsnCounts[0x51dc8] = 3

EsoDoom.AotBlocks[0x51dd4] = function(S)
        -- 0x00051dd4 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051dd8 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00051ddc LW
        S.R14 = S.mem[(S.R11 + (100))] or 0
        -- 0x00051de0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x00051de4 BNE
        if S.R14 ~= S.R0 then S.pc = 0x51df4 else S.pc = 0x51de8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51dd4] = 5

EsoDoom.AotBlocks[0x51de8] = function(S)
        -- 0x00051de8 LHU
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
        -- 0x00051dec ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x200)
        -- 0x00051df0 BEQ
        if S.R14 == S.R0 then S.pc = 0x51e20 else S.pc = 0x51df4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51de8] = 3

EsoDoom.AotBlocks[0x51df4] = function(S)
        -- 0x00051df4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00051df8 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00051dfc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00051e00 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51df4] = 4

EsoDoom.AotBlocks[0x51e04] = function(S)
        -- 0x00051e04 LW
        S.R10 = S.mem[(S.R11 + (88))] or 0
        -- 0x00051e08 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00051e0c SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x00051e10 JAL
        S.R1 = 0x51e14
        S.pc = 0x54784
        return
end
EsoDoom.AotBlockInsnCounts[0x51e04] = 4

EsoDoom.AotBlocks[0x51e14] = function(S)
        -- 0x00051e14 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x00051e18 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051e1c JAL
        S.pc = 0x51dc8
        return
end
EsoDoom.AotBlockInsnCounts[0x51e14] = 3

EsoDoom.AotBlocks[0x51e20] = function(S)
        -- 0x00051e20 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00051e24 LW
        S.R10 = S.mem[(S.R11 + (88))] or 0
        -- 0x00051e28 JAL
        S.R1 = 0x51e2c
        S.pc = 0x54788
        return
end
EsoDoom.AotBlockInsnCounts[0x51e20] = 3

EsoDoom.AotBlocks[0x51e2c] = function(S)
        -- 0x00051e2c LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051e30 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00051e34 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00051e38 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00051e3c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51e2c] = 5

EsoDoom.AotBlocks[0x51e40] = function(S)
        -- 0x00051e40 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x00051e44 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00051e48 JAL
        S.R1 = 0x51e4c
        S.pc = 0x522a0
        return
end
EsoDoom.AotBlockInsnCounts[0x51e40] = 3

EsoDoom.AotBlocks[0x51e4c] = function(S)
        -- 0x00051e4c LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00051e50 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051e54 JAL
        S.pc = 0x51da8
        return
end
EsoDoom.AotBlockInsnCounts[0x51e4c] = 3

EsoDoom.AotBlocks[0x51e58] = function(S)
        -- 0x00051e58 BEQ
        if S.R10 == S.R0 then S.pc = 0x51f20 else S.pc = 0x51e5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x51e58] = 1

EsoDoom.AotBlocks[0x51e5c] = function(S)
        -- 0x00051e5c LW
        S.R14 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00051e60 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00051e64 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00051e68 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00051e6c BEQ
        if S.R14 == S.R0 then S.pc = 0x51e78 else S.pc = 0x51e70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51e5c] = 5

EsoDoom.AotBlocks[0x51e70] = function(S)
        -- 0x00051e70 LW
        S.R15 = S.mem[(S.R14 + (52))] or 0
        -- 0x00051e74 BEQ
        if S.R15 == S.R0 then S.pc = 0x51ed4 else S.pc = 0x51e78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51e70] = 2

EsoDoom.AotBlocks[0x51e78] = function(S)
        -- 0x00051e78 LH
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
        -- 0x00051e7c ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00051e80 BEQ
        if S.R13 == S.R0 then S.pc = 0x51ec4 else S.pc = 0x51e84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51e78] = 3

EsoDoom.AotBlocks[0x51e84] = function(S)
        -- 0x00051e84 LW
        S.R15 = S.mem[(S.R11 + (100))] or 0
        -- 0x00051e88 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00051e8c BNE
        if S.R15 ~= S.R0 then S.pc = 0x51e98 else S.pc = 0x51e90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51e84] = 3

EsoDoom.AotBlocks[0x51e90] = function(S)
        -- 0x00051e90 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x200)
        -- 0x00051e94 BEQ
        if S.R13 == S.R0 then S.pc = 0x51ef0 else S.pc = 0x51e98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51e90] = 2

EsoDoom.AotBlocks[0x51e98] = function(S)
        -- 0x00051e98 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00051e9c SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x00051ea0 JAL
        S.R1 = 0x51ea4
        S.pc = 0x51b34
        return
end
EsoDoom.AotBlockInsnCounts[0x51e98] = 3

EsoDoom.AotBlocks[0x51ea4] = function(S)
        -- 0x00051ea4 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051ea8 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00051eac LW
        S.R14 = S.mem[(S.R11 + (100))] or 0
        -- 0x00051eb0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x00051eb4 BNE
        if S.R14 ~= S.R0 then S.pc = 0x51ec4 else S.pc = 0x51eb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51ea4] = 5

EsoDoom.AotBlocks[0x51eb8] = function(S)
        -- 0x00051eb8 LHU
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
        -- 0x00051ebc ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x200)
        -- 0x00051ec0 BEQ
        if S.R14 == S.R0 then S.pc = 0x51f0c else S.pc = 0x51ec4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51eb8] = 3

EsoDoom.AotBlocks[0x51ec4] = function(S)
        -- 0x00051ec4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00051ec8 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00051ecc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00051ed0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51ec4] = 4

EsoDoom.AotBlocks[0x51ed4] = function(S)
        -- 0x00051ed4 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00051ed8 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00051edc SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00051ee0 JAL
        S.R1 = 0x51ee4
        S.pc = 0x522a0
        return
end
EsoDoom.AotBlockInsnCounts[0x51ed4] = 4

EsoDoom.AotBlocks[0x51ee4] = function(S)
        -- 0x00051ee4 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00051ee8 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051eec JAL
        S.pc = 0x51e78
        return
end
EsoDoom.AotBlockInsnCounts[0x51ee4] = 3

EsoDoom.AotBlocks[0x51ef0] = function(S)
        -- 0x00051ef0 LW
        S.R10 = S.mem[(S.R11 + (88))] or 0
        -- 0x00051ef4 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00051ef8 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x00051efc JAL
        S.R1 = 0x51f00
        S.pc = 0x54784
        return
end
EsoDoom.AotBlockInsnCounts[0x51ef0] = 4

EsoDoom.AotBlocks[0x51f00] = function(S)
        -- 0x00051f00 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x00051f04 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051f08 JAL
        S.pc = 0x51e98
        return
end
EsoDoom.AotBlockInsnCounts[0x51f00] = 3

EsoDoom.AotBlocks[0x51f0c] = function(S)
        -- 0x00051f0c SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00051f10 LW
        S.R10 = S.mem[(S.R11 + (88))] or 0
        -- 0x00051f14 JAL
        S.R1 = 0x51f18
        S.pc = 0x54788
        return
end
EsoDoom.AotBlockInsnCounts[0x51f0c] = 3

EsoDoom.AotBlocks[0x51f18] = function(S)
        -- 0x00051f18 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051f1c JAL
        S.pc = 0x51ec4
        return
end
EsoDoom.AotBlockInsnCounts[0x51f18] = 2

EsoDoom.AotBlocks[0x51f20] = function(S)
        -- 0x00051f20 AUIPC
        S.R12 = 0x490f20
        -- 0x00051f24 ADDI
        S.R12 = BitAnd((S.R12 + (692)), 0xFFFFFFFF)
        -- 0x00051f28 AUIPC
        S.R11 = 0x51f28
        -- 0x00051f2c ADDI
        S.R11 = BitAnd((S.R11 + (-408)), 0xFFFFFFFF)
        -- 0x00051f30 AUIPC
        S.R10 = 0x490f30
        -- 0x00051f34 ADDI
        S.R10 = BitAnd((S.R10 + (1056)), 0xFFFFFFFF)
        -- 0x00051f38 JAL
        S.pc = 0x52d38
        return
end
EsoDoom.AotBlockInsnCounts[0x51f20] = 7

EsoDoom.AotBlocks[0x51f3c] = function(S)
        -- 0x00051f3c AUIPC
        S.R12 = 0x490f3c
        -- 0x00051f40 ADDI
        S.R12 = BitAnd((S.R12 + (664)), 0xFFFFFFFF)
        -- 0x00051f44 AUIPC
        S.R11 = 0x51f44
        -- 0x00051f48 ADDI
        S.R11 = BitAnd((S.R11 + (-1416)), 0xFFFFFFFF)
        -- 0x00051f4c AUIPC
        S.R10 = 0x490f4c
        -- 0x00051f50 ADDI
        S.R10 = BitAnd((S.R10 + (1028)), 0xFFFFFFFF)
        -- 0x00051f54 JAL
        S.pc = 0x52d38
        return
end
EsoDoom.AotBlockInsnCounts[0x51f3c] = 7

EsoDoom.AotBlocks[0x51f58] = function(S)
        -- 0x00051f58 LW
        S.R11 = S.mem[(S.R10 + (4))] or 0
        -- 0x00051f5c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00051f60 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00051f64 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00051f68 AUIPC
        S.R15 = 0x4cbf68
        -- 0x00051f6c ADDI
        S.R15 = BitAnd((S.R15 + (-204)), 0xFFFFFFFF)
        -- 0x00051f70 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00051f74 BEQ
        if S.R11 == S.R15 then S.pc = 0x51f7c else S.pc = 0x51f78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51f58] = 8

EsoDoom.AotBlocks[0x51f78] = function(S)
        -- 0x00051f78 JAL
        S.R1 = 0x51f7c
        S.pc = 0x519bc
        return
end
EsoDoom.AotBlockInsnCounts[0x51f78] = 1

EsoDoom.AotBlocks[0x51f7c] = function(S)
        -- 0x00051f7c LW
        S.R11 = S.mem[(S.R8 + (8))] or 0
        -- 0x00051f80 AUIPC
        S.R15 = 0x4cbf80
        -- 0x00051f84 ADDI
        S.R15 = BitAnd((S.R15 + (-124)), 0xFFFFFFFF)
        -- 0x00051f88 BEQ
        if S.R11 == S.R15 then S.pc = 0x51f94 else S.pc = 0x51f8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x51f7c] = 4

EsoDoom.AotBlocks[0x51f8c] = function(S)
        -- 0x00051f8c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00051f90 JAL
        S.R1 = 0x51f94
        S.pc = 0x519bc
        return
end
EsoDoom.AotBlockInsnCounts[0x51f8c] = 2

EsoDoom.AotBlocks[0x51f94] = function(S)
        -- 0x00051f94 LW
        S.R11 = S.mem[(S.R8 + (12))] or 0
        -- 0x00051f98 AUIPC
        S.R15 = 0x4cbf98
        -- 0x00051f9c ADDI
        S.R15 = BitAnd((S.R15 + (-44)), 0xFFFFFFFF)
        -- 0x00051fa0 BEQ
        if S.R11 == S.R15 then S.pc = 0x51fb8 else S.pc = 0x51fa4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51f94] = 4

EsoDoom.AotBlocks[0x51fa4] = function(S)
        -- 0x00051fa4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00051fa8 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051fac LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00051fb0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00051fb4 JAL
        S.pc = 0x519bc
        return
end
EsoDoom.AotBlockInsnCounts[0x51fa4] = 5

EsoDoom.AotBlocks[0x51fb8] = function(S)
        -- 0x00051fb8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00051fbc LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051fc0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00051fc4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51fb8] = 4

EsoDoom.AotBlocks[0x51fc8] = function(S)
        -- 0x00051fc8 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00051fcc AUIPC
        S.R15 = 0x51fcc
        -- 0x00051fd0 ADDI
        S.R15 = BitAnd((S.R15 + (-144)), 0xFFFFFFFF)
        -- 0x00051fd4 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00051fd8 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00051fdc SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00051fe0 AUIPC
        S.R8 = 0x4cbfe0
        -- 0x00051fe4 ADDI
        S.R8 = BitAnd((S.R8 + (-324)), 0xFFFFFFFF)
        -- 0x00051fe8 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00051fec SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00051ff0 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x00051ff4 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00051ff8 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00051ffc SW
        S.mem[(S.R3 + (788))] = S.R15
        -- 0x00052000 AUIPC
        S.R10 = 0x4cc000
        -- 0x00052004 ADDI
        S.R10 = BitAnd((S.R10 + (-264)), 0xFFFFFFFF)
        -- 0x00052008 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0005200c SW
        S.mem[(S.R8 + (12))] = S.R15
        -- 0x00052010 SW
        S.mem[(S.R8 + (0))] = S.R0
        -- 0x00052014 SW
        S.mem[(S.R8 + (4))] = S.R0
        -- 0x00052018 SW
        S.mem[(S.R8 + (8))] = S.R0
        -- 0x0005201c SW
        S.mem[(S.R8 + (100))] = S.R0
        -- 0x00052020 SW
        S.mem[(S.R8 + (16))] = S.R0
        -- 0x00052024 SW
        S.mem[(S.R8 + (20))] = S.R0
        -- 0x00052028 SW
        S.mem[(S.R8 + (24))] = S.R0
        -- 0x0005202c JAL
        S.R1 = 0x52030
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x51fc8] = 26

EsoDoom.AotBlocks[0x52030] = function(S)
        -- 0x00052030 AUIPC
        S.R20 = 0x53030
        -- 0x00052034 ADDI
        S.R20 = BitAnd((S.R20 + (1260)), 0xFFFFFFFF)
        -- 0x00052038 AUIPC
        S.R19 = 0x53038
        -- 0x0005203c ADDI
        S.R19 = BitAnd((S.R19 + (1352)), 0xFFFFFFFF)
        -- 0x00052040 AUIPC
        S.R18 = 0x53040
        -- 0x00052044 ADDI
        S.R18 = BitAnd((S.R18 + (1480)), 0xFFFFFFFF)
        -- 0x00052048 AUIPC
        S.R9 = 0x53048
        -- 0x0005204c ADDI
        S.R9 = BitAnd((S.R9 + (1572)), 0xFFFFFFFF)
        -- 0x00052050 AUIPC
        S.R10 = 0x4cc050
        -- 0x00052054 ADDI
        S.R10 = BitAnd((S.R10 + (-348)), 0xFFFFFFFF)
        -- 0x00052058 SW
        S.mem[(S.R8 + (32))] = S.R20
        -- 0x0005205c SW
        S.mem[(S.R8 + (36))] = S.R19
        -- 0x00052060 SW
        S.mem[(S.R8 + (40))] = S.R18
        -- 0x00052064 SW
        S.mem[(S.R8 + (44))] = S.R9
        -- 0x00052068 SW
        S.mem[(S.R8 + (28))] = S.R8
        -- 0x0005206c JAL
        S.R1 = 0x52070
        S.pc = 0x5477c
        return
end
EsoDoom.AotBlockInsnCounts[0x52030] = 16

EsoDoom.AotBlocks[0x52070] = function(S)
        -- 0x00052070 LUI
        S.R15 = 0x10000
        -- 0x00052074 ADDI
        S.R15 = BitAnd((S.R15 + (9)), 0xFFFFFFFF)
        -- 0x00052078 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0005207c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00052080 AUIPC
        S.R10 = 0x4cc080
        -- 0x00052084 ADDI
        S.R10 = BitAnd((S.R10 + (-288)), 0xFFFFFFFF)
        -- 0x00052088 SW
        S.mem[(S.R8 + (116))] = S.R15
        -- 0x0005208c SW
        S.mem[(S.R8 + (104))] = S.R0
        -- 0x00052090 SW
        S.mem[(S.R8 + (108))] = S.R0
        -- 0x00052094 SW
        S.mem[(S.R8 + (112))] = S.R0
        -- 0x00052098 SW
        S.mem[(S.R8 + (204))] = S.R0
        -- 0x0005209c SW
        S.mem[(S.R8 + (120))] = S.R0
        -- 0x000520a0 SW
        S.mem[(S.R8 + (124))] = S.R0
        -- 0x000520a4 SW
        S.mem[(S.R8 + (128))] = S.R0
        -- 0x000520a8 JAL
        S.R1 = 0x520ac
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x52070] = 15

EsoDoom.AotBlocks[0x520ac] = function(S)
        -- 0x000520ac AUIPC
        S.R15 = 0x4cc0ac
        -- 0x000520b0 ADDI
        S.R15 = BitAnd((S.R15 + (-424)), 0xFFFFFFFF)
        -- 0x000520b4 AUIPC
        S.R10 = 0x4cc0b4
        -- 0x000520b8 ADDI
        S.R10 = BitAnd((S.R10 + (-344)), 0xFFFFFFFF)
        -- 0x000520bc SW
        S.mem[(S.R8 + (132))] = S.R15
        -- 0x000520c0 SW
        S.mem[(S.R8 + (136))] = S.R20
        -- 0x000520c4 SW
        S.mem[(S.R8 + (140))] = S.R19
        -- 0x000520c8 SW
        S.mem[(S.R8 + (144))] = S.R18
        -- 0x000520cc SW
        S.mem[(S.R8 + (148))] = S.R9
        -- 0x000520d0 JAL
        S.R1 = 0x520d4
        S.pc = 0x5477c
        return
end
EsoDoom.AotBlockInsnCounts[0x520ac] = 10

EsoDoom.AotBlocks[0x520d4] = function(S)
        -- 0x000520d4 LUI
        S.R15 = 0x20000
        -- 0x000520d8 ADDI
        S.R15 = BitAnd((S.R15 + (18)), 0xFFFFFFFF)
        -- 0x000520dc ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000520e0 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000520e4 AUIPC
        S.R10 = 0x4cc0e4
        -- 0x000520e8 ADDI
        S.R10 = BitAnd((S.R10 + (-284)), 0xFFFFFFFF)
        -- 0x000520ec SW
        S.mem[(S.R8 + (220))] = S.R15
        -- 0x000520f0 SW
        S.mem[(S.R8 + (208))] = S.R0
        -- 0x000520f4 SW
        S.mem[(S.R8 + (212))] = S.R0
        -- 0x000520f8 SW
        S.mem[(S.R8 + (216))] = S.R0
        -- 0x000520fc SW
        S.mem[(S.R8 + (308))] = S.R0
        -- 0x00052100 SW
        S.mem[(S.R8 + (224))] = S.R0
        -- 0x00052104 SW
        S.mem[(S.R8 + (228))] = S.R0
        -- 0x00052108 SW
        S.mem[(S.R8 + (232))] = S.R0
        -- 0x0005210c JAL
        S.R1 = 0x52110
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x520d4] = 15

EsoDoom.AotBlocks[0x520e0] = function(S)
        -- 0x000520e0 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000520e4 AUIPC
        S.R10 = 0x4cc0e4
        -- 0x000520e8 ADDI
        S.R10 = BitAnd((S.R10 + (-284)), 0xFFFFFFFF)
        -- 0x000520ec SW
        S.mem[(S.R8 + (220))] = S.R15
        -- 0x000520f0 SW
        S.mem[(S.R8 + (208))] = S.R0
        -- 0x000520f4 SW
        S.mem[(S.R8 + (212))] = S.R0
        -- 0x000520f8 SW
        S.mem[(S.R8 + (216))] = S.R0
        -- 0x000520fc SW
        S.mem[(S.R8 + (308))] = S.R0
        -- 0x00052100 SW
        S.mem[(S.R8 + (224))] = S.R0
        -- 0x00052104 SW
        S.mem[(S.R8 + (228))] = S.R0
        -- 0x00052108 SW
        S.mem[(S.R8 + (232))] = S.R0
        -- 0x0005210c JAL
        S.R1 = 0x52110
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x520e0] = 12

EsoDoom.AotBlocks[0x52110] = function(S)
        -- 0x00052110 AUIPC
        S.R15 = 0x4cc110
        -- 0x00052114 ADDI
        S.R15 = BitAnd((S.R15 + (-420)), 0xFFFFFFFF)
        -- 0x00052118 SW
        S.mem[(S.R8 + (240))] = S.R20
        -- 0x0005211c SW
        S.mem[(S.R8 + (244))] = S.R19
        -- 0x00052120 SW
        S.mem[(S.R8 + (248))] = S.R18
        -- 0x00052124 SW
        S.mem[(S.R8 + (252))] = S.R9
        -- 0x00052128 SW
        S.mem[(S.R8 + (236))] = S.R15
        -- 0x0005212c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00052130 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00052134 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00052138 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0005213c LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00052140 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00052144 AUIPC
        S.R10 = 0x4cc144
        -- 0x00052148 ADDI
        S.R10 = BitAnd((S.R10 + (-384)), 0xFFFFFFFF)
        -- 0x0005214c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00052150 JAL
        S.pc = 0x5477c
        return
end
EsoDoom.AotBlockInsnCounts[0x52110] = 17

EsoDoom.AotBlocks[0x52154] = function(S)
        -- 0x00052154 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00052158 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0005215c ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00052160 ADDI
        S.R10 = BitAnd((S.R3 + (804)), 0xFFFFFFFF)
        -- 0x00052164 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00052168 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0005216c JAL
        S.R1 = 0x52170
        S.pc = 0x54784
        return
end
EsoDoom.AotBlockInsnCounts[0x52154] = 7

EsoDoom.AotBlocks[0x52170] = function(S)
        -- 0x00052170 LW
        S.R15 = S.mem[(S.R3 + (788))] or 0
        -- 0x00052174 BEQ
        if S.R15 == S.R0 then S.pc = 0x52280 else S.pc = 0x52178 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52170] = 2

EsoDoom.AotBlocks[0x52178] = function(S)
        -- 0x00052178 AUIPC
        S.R16 = 0x491178
        -- 0x0005217c ADDI
        S.R16 = BitAnd((S.R16 + (92)), 0xFFFFFFFF)
        -- 0x00052180 ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00052184 LW
        S.R15 = S.mem[(S.R16 + (4))] or 0
        -- 0x00052188 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0005218c BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5221c else S.pc = 0x52190 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52178] = 6

EsoDoom.AotBlocks[0x52184] = function(S)
        -- 0x00052184 LW
        S.R15 = S.mem[(S.R16 + (4))] or 0
        -- 0x00052188 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0005218c BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5221c else S.pc = 0x52190 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52184] = 3

EsoDoom.AotBlocks[0x52190] = function(S)
        -- 0x00052190 LW
        S.R8 = S.mem[(S.R16 + (8))] or 0
        -- 0x00052194 JAL
        S.pc = 0x521a0
        return
end
EsoDoom.AotBlockInsnCounts[0x52190] = 2

EsoDoom.AotBlocks[0x52198] = function(S)
        -- 0x00052198 ADDI
        S.R8 = BitAnd((S.R8 + (104)), 0xFFFFFFFF)
        -- 0x0005219c BEQ
        if S.R15 == S.R13 then S.pc = 0x5221c else S.pc = 0x521a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52198] = 2

EsoDoom.AotBlocks[0x521a0] = function(S)
        -- 0x000521a0 LH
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
        -- 0x000521a4 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x000521a8 BNE
        if S.R14 ~= S.R0 then S.pc = 0x52198 else S.pc = 0x521ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x521a0] = 3

EsoDoom.AotBlocks[0x521ac] = function(S)
        -- 0x000521ac LUI
        S.R15 = 0xffff0000
        -- 0x000521b0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000521b4 SW
        S.mem[(S.R8 + (12))] = S.R15
        -- 0x000521b8 ADDI
        S.R10 = BitAnd((S.R8 + (88)), 0xFFFFFFFF)
        -- 0x000521bc SW
        S.mem[(S.R8 + (100))] = S.R0
        -- 0x000521c0 JAL
        S.R1 = 0x521c4
        S.pc = 0x5477c
        return
end
EsoDoom.AotBlockInsnCounts[0x521ac] = 6

EsoDoom.AotBlocks[0x521c4] = function(S)
        -- 0x000521c4 ADDI
        S.R10 = BitAnd((S.R3 + (804)), 0xFFFFFFFF)
        -- 0x000521c8 JAL
        S.R1 = 0x521cc
        S.pc = 0x54788
        return
end
EsoDoom.AotBlockInsnCounts[0x521c4] = 2

EsoDoom.AotBlocks[0x521cc] = function(S)
        -- 0x000521cc ADDI
        S.R10 = BitAnd((S.R8 + (92)), 0xFFFFFFFF)
        -- 0x000521d0 SW
        S.mem[(S.R8 + (0))] = S.R0
        -- 0x000521d4 SW
        S.mem[(S.R8 + (8))] = S.R0
        -- 0x000521d8 SW
        S.mem[(S.R8 + (4))] = S.R0
        -- 0x000521dc SW
        S.mem[(S.R8 + (16))] = S.R0
        -- 0x000521e0 SW
        S.mem[(S.R8 + (20))] = S.R0
        -- 0x000521e4 SW
        S.mem[(S.R8 + (24))] = S.R0
        -- 0x000521e8 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000521ec ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000521f0 JAL
        S.R1 = 0x521f4
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x521cc] = 10

EsoDoom.AotBlocks[0x521f4] = function(S)
        -- 0x000521f4 SW
        S.mem[(S.R8 + (48))] = S.R0
        -- 0x000521f8 SW
        S.mem[(S.R8 + (52))] = S.R0
        -- 0x000521fc SW
        S.mem[(S.R8 + (68))] = S.R0
        -- 0x00052200 SW
        S.mem[(S.R8 + (72))] = S.R0
        -- 0x00052204 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00052208 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005220c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00052210 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00052214 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00052218 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x521f4] = 10

EsoDoom.AotBlocks[0x52204] = function(S)
        -- 0x00052204 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00052208 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005220c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00052210 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00052214 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00052218 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52204] = 6

EsoDoom.AotBlocks[0x5221c] = function(S)
        -- 0x0005221c LW
        S.R8 = S.mem[(S.R16 + (0))] or 0
        -- 0x00052220 BEQ
        if S.R8 == S.R0 then S.pc = 0x5222c else S.pc = 0x52224 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5221c] = 2

EsoDoom.AotBlocks[0x52224] = function(S)
        -- 0x00052224 ADDI
        S.R16 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00052228 JAL
        S.pc = 0x52184
        return
end
EsoDoom.AotBlockInsnCounts[0x52224] = 2

EsoDoom.AotBlocks[0x5222c] = function(S)
        -- 0x0005222c ADDI
        S.R11 = BitAnd((S.R0 + (428)), 0xFFFFFFFF)
        -- 0x00052230 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00052234 SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x00052238 JAL
        S.R1 = 0x5223c
        S.pc = 0x4bd00
        return
end
EsoDoom.AotBlockInsnCounts[0x5222c] = 4

EsoDoom.AotBlocks[0x5223c] = function(S)
        -- 0x0005223c LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x00052240 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00052244 BEQ
        if S.R10 == S.R0 then S.pc = 0x52288 else S.pc = 0x52248 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5223c] = 3

EsoDoom.AotBlocks[0x52248] = function(S)
        -- 0x00052248 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0005224c SW
        S.mem[(S.R10 + (4))] = S.R15
        -- 0x00052250 ADDI
        S.R10 = BitAnd((S.R10 + (12)), 0xFFFFFFFF)
        -- 0x00052254 SW
        S.mem[(S.R8 + (0))] = S.R0
        -- 0x00052258 SW
        S.mem[(S.R8 + (8))] = S.R10
        -- 0x0005225c ADDI
        S.R12 = BitAnd((S.R0 + (416)), 0xFFFFFFFF)
        -- 0x00052260 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00052264 SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x00052268 JAL
        S.R1 = 0x5226c
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x52248] = 9

EsoDoom.AotBlocks[0x5226c] = function(S)
        -- 0x0005226c LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x00052270 ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00052274 SW
        S.mem[(S.R16 + (0))] = S.R8
        -- 0x00052278 ADDI
        S.R16 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005227c JAL
        S.pc = 0x52184
        return
end
EsoDoom.AotBlockInsnCounts[0x5226c] = 5

EsoDoom.AotBlocks[0x52280] = function(S)
        -- 0x00052280 JAL
        S.R1 = 0x52284
        S.pc = 0x51fc8
        return
end
EsoDoom.AotBlockInsnCounts[0x52280] = 1

EsoDoom.AotBlocks[0x52284] = function(S)
        -- 0x00052284 JAL
        S.pc = 0x52178
        return
end
EsoDoom.AotBlockInsnCounts[0x52284] = 1

EsoDoom.AotBlocks[0x52288] = function(S)
        -- 0x00052288 SW
        S.mem[(S.R16 + (0))] = S.R0
        -- 0x0005228c ADDI
        S.R10 = BitAnd((S.R3 + (804)), 0xFFFFFFFF)
        -- 0x00052290 JAL
        S.R1 = 0x52294
        S.pc = 0x54788
        return
end
EsoDoom.AotBlockInsnCounts[0x52288] = 3

EsoDoom.AotBlocks[0x52294] = function(S)
        -- 0x00052294 ADDI
        S.R15 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x00052298 SW
        S.mem[(S.R9 + (0))] = S.R15
        -- 0x0005229c JAL
        S.pc = 0x52204
        return
end
EsoDoom.AotBlockInsnCounts[0x52294] = 3

EsoDoom.AotBlocks[0x522a0] = function(S)
        -- 0x000522a0 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000522a4 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x000522a8 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000522ac ADDI
        S.R10 = BitAnd((S.R3 + (804)), 0xFFFFFFFF)
        -- 0x000522b0 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000522b4 JAL
        S.R1 = 0x522b8
        S.pc = 0x54784
        return
end
EsoDoom.AotBlockInsnCounts[0x522a0] = 6

EsoDoom.AotBlocks[0x522b8] = function(S)
        -- 0x000522b8 LW
        S.R15 = S.mem[(S.R8 + (52))] or 0
        -- 0x000522bc BNE
        if S.R15 ~= S.R0 then S.pc = 0x522d4 else S.pc = 0x522c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x522b8] = 2

EsoDoom.AotBlocks[0x522c0] = function(S)
        -- 0x000522c0 LW
        S.R15 = S.mem[(S.R3 + (788))] or 0
        -- 0x000522c4 AUIPC
        S.R14 = 0x522c4
        -- 0x000522c8 ADDI
        S.R14 = BitAnd((S.R14 + (-876)), 0xFFFFFFFF)
        -- 0x000522cc SW
        S.mem[(S.R8 + (52))] = S.R14
        -- 0x000522d0 BEQ
        if S.R15 == S.R0 then S.pc = 0x522e8 else S.pc = 0x522d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x522c0] = 5

EsoDoom.AotBlocks[0x522d4] = function(S)
        -- 0x000522d4 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000522d8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000522dc ADDI
        S.R10 = BitAnd((S.R3 + (804)), 0xFFFFFFFF)
        -- 0x000522e0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000522e4 JAL
        S.pc = 0x54788
        return
end
EsoDoom.AotBlockInsnCounts[0x522d4] = 5

EsoDoom.AotBlocks[0x522e8] = function(S)
        -- 0x000522e8 JAL
        S.R1 = 0x522ec
        S.pc = 0x51fc8
        return
end
EsoDoom.AotBlockInsnCounts[0x522e8] = 1

EsoDoom.AotBlocks[0x522ec] = function(S)
        -- 0x000522ec LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000522f0 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000522f4 ADDI
        S.R10 = BitAnd((S.R3 + (804)), 0xFFFFFFFF)
        -- 0x000522f8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000522fc JAL
        S.pc = 0x54788
        return
end
EsoDoom.AotBlockInsnCounts[0x522ec] = 5

EsoDoom.AotBlocks[0x52300] = function(S)
        -- 0x00052300 ADDI
        S.R10 = BitAnd((S.R3 + (804)), 0xFFFFFFFF)
        -- 0x00052304 JAL
        S.pc = 0x54784
        return
end
EsoDoom.AotBlockInsnCounts[0x52300] = 2

EsoDoom.AotBlocks[0x52308] = function(S)
        -- 0x00052308 ADDI
        S.R10 = BitAnd((S.R3 + (804)), 0xFFFFFFFF)
        -- 0x0005230c JAL
        S.pc = 0x54788
        return
end
EsoDoom.AotBlockInsnCounts[0x52308] = 2

EsoDoom.AotBlocks[0x52310] = function(S)
        -- 0x00052310 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x00052314 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x00052318 ADDI
        S.R19 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005231c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00052320 ADDI
        S.R12 = BitAnd((S.R2 + (28)), 0xFFFFFFFF)
        -- 0x00052324 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x00052328 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x0005232c SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x00052330 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00052334 JAL
        S.R1 = 0x52338
        S.pc = 0x5db90
        return
end
EsoDoom.AotBlockInsnCounts[0x52310] = 10

EsoDoom.AotBlocks[0x52338] = function(S)
        -- 0x00052338 BEQ
        if S.R10 == S.R0 then S.pc = 0x52420 else S.pc = 0x5233c end
        return
end
EsoDoom.AotBlockInsnCounts[0x52338] = 1

EsoDoom.AotBlocks[0x5233c] = function(S)
        -- 0x0005233c SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x00052340 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00052344 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00052348 JAL
        S.R1 = 0x5234c
        S.pc = 0x52154
        return
end
EsoDoom.AotBlockInsnCounts[0x5233c] = 4

EsoDoom.AotBlocks[0x5234c] = function(S)
        -- 0x0005234c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00052350 BEQ
        if S.R10 == S.R0 then S.pc = 0x5241c else S.pc = 0x52354 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5234c] = 2

EsoDoom.AotBlocks[0x52354] = function(S)
        -- 0x00052354 LW
        S.R12 = S.mem[(S.R2 + (28))] or 0
        -- 0x00052358 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0005235c ADDI
        S.R13 = BitAnd((S.R0 + (438)), 0xFFFFFFFF)
        -- 0x00052360 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00052364 JAL
        S.R1 = 0x52368
        S.pc = 0x54484
        return
end
EsoDoom.AotBlockInsnCounts[0x52354] = 5

EsoDoom.AotBlocks[0x52368] = function(S)
        -- 0x00052368 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005236c BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x52478 else S.pc = 0x52370 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52368] = 2

EsoDoom.AotBlocks[0x52370] = function(S)
        -- 0x00052370 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x00052374 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00052378 BNE
        if S.R15 ~= S.R0 then S.pc = 0x52388 else S.pc = 0x5237c end
        return
end
EsoDoom.AotBlockInsnCounts[0x52370] = 3

EsoDoom.AotBlocks[0x5237c] = function(S)
        -- 0x0005237c LHU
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
        -- 0x00052380 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x00052384 BEQ
        if S.R15 == S.R0 then S.pc = 0x52464 else S.pc = 0x52388 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5237c] = 3

EsoDoom.AotBlocks[0x52388] = function(S)
        -- 0x00052388 SLLI
        S.R9 = BitAnd((S.R9 * 65536), 0xFFFFFFFF)
        -- 0x0005238c SRAI
        S.R9 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x00052390 AUIPC
        S.R11 = 0x53390
        -- 0x00052394 ADDI
        S.R11 = BitAnd((S.R11 + (396)), 0xFFFFFFFF)
        -- 0x00052398 AUIPC
        S.R12 = 0x53398
        -- 0x0005239c ADDI
        S.R12 = BitAnd((S.R12 + (488)), 0xFFFFFFFF)
        -- 0x000523a0 AUIPC
        S.R13 = 0x533a0
        -- 0x000523a4 ADDI
        S.R13 = BitAnd((S.R13 + (616)), 0xFFFFFFFF)
        -- 0x000523a8 AUIPC
        S.R15 = 0x533a8
        -- 0x000523ac ADDI
        S.R15 = BitAnd((S.R15 + (708)), 0xFFFFFFFF)
        -- 0x000523b0 SH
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
        -- 0x000523b4 SH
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
        -- 0x000523b8 ANDI
        S.R9 = EsoDoom.BitAnd(S.R9, 0x100)
        -- 0x000523bc SW
        S.mem[(S.R8 + (28))] = S.R8
        -- 0x000523c0 SW
        S.mem[(S.R8 + (32))] = S.R11
        -- 0x000523c4 SW
        S.mem[(S.R8 + (36))] = S.R12
        -- 0x000523c8 SW
        S.mem[(S.R8 + (40))] = S.R13
        -- 0x000523cc SW
        S.mem[(S.R8 + (44))] = S.R15
        -- 0x000523d0 BNE
        if S.R9 ~= S.R0 then S.pc = 0x52440 else S.pc = 0x523d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52388] = 19

EsoDoom.AotBlocks[0x523d4] = function(S)
        -- 0x000523d4 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x000523d8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x000523dc BEQ
        if S.R15 == S.R0 then S.pc = 0x52400 else S.pc = 0x523e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x523d4] = 3

EsoDoom.AotBlocks[0x523e0] = function(S)
        -- 0x000523e0 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x000523e4 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x000523e8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000523ec LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x000523f0 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x000523f4 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x000523f8 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x000523fc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x523e0] = 8

EsoDoom.AotBlocks[0x523e4] = function(S)
        -- 0x000523e4 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x000523e8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000523ec LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x000523f0 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x000523f4 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x000523f8 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x000523fc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x523e4] = 7

EsoDoom.AotBlocks[0x523fc] = function(S)
        -- 0x000523fc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x523fc] = 1

EsoDoom.AotBlocks[0x52400] = function(S)
        -- 0x00052400 LHU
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
        -- 0x00052404 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x00052408 BNE
        if S.R15 ~= S.R0 then S.pc = 0x523e0 else S.pc = 0x5240c end
        return
end
EsoDoom.AotBlockInsnCounts[0x52400] = 3

EsoDoom.AotBlocks[0x5240c] = function(S)
        -- 0x0005240c LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x00052410 JAL
        S.R1 = 0x52414
        S.pc = 0x54788
        return
end
EsoDoom.AotBlockInsnCounts[0x5240c] = 2

EsoDoom.AotBlocks[0x52414] = function(S)
        -- 0x00052414 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00052418 JAL
        S.pc = 0x523e4
        return
end
EsoDoom.AotBlockInsnCounts[0x52414] = 2

EsoDoom.AotBlocks[0x5241c] = function(S)
        -- 0x0005241c LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00052420 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00052424 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00052428 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005242c LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00052430 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00052434 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00052438 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0005243c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5241c] = 9

EsoDoom.AotBlocks[0x52420] = function(S)
        -- 0x00052420 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00052424 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00052428 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005242c LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00052430 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00052434 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00052438 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0005243c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52420] = 8

EsoDoom.AotBlocks[0x52424] = function(S)
        -- 0x00052424 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00052428 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005242c LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00052430 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00052434 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00052438 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0005243c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52424] = 7

EsoDoom.AotBlocks[0x52440] = function(S)
        -- 0x00052440 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00052444 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00052448 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005244c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00052450 JAL
        S.R1 = 0x52454
        S.pc = 0x52864
        return
end
EsoDoom.AotBlockInsnCounts[0x52440] = 5

EsoDoom.AotBlocks[0x52454] = function(S)
        -- 0x00052454 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x00052458 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0005245c BNE
        if S.R15 ~= S.R0 then S.pc = 0x523e0 else S.pc = 0x52460 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52454] = 3

EsoDoom.AotBlocks[0x52460] = function(S)
        -- 0x00052460 JAL
        S.pc = 0x52400
        return
end
EsoDoom.AotBlockInsnCounts[0x52460] = 1

EsoDoom.AotBlocks[0x52464] = function(S)
        -- 0x00052464 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00052468 LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x0005246c JAL
        S.R1 = 0x52470
        S.pc = 0x54784
        return
end
EsoDoom.AotBlockInsnCounts[0x52464] = 3

EsoDoom.AotBlocks[0x52470] = function(S)
        -- 0x00052470 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x00052474 JAL
        S.pc = 0x52388
        return
end
EsoDoom.AotBlockInsnCounts[0x52470] = 2

EsoDoom.AotBlocks[0x52478] = function(S)
        -- 0x00052478 JAL
        S.R1 = 0x5247c
        S.pc = 0x52300
        return
end
EsoDoom.AotBlockInsnCounts[0x52478] = 1

EsoDoom.AotBlocks[0x5247c] = function(S)
        -- 0x0005247c LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x00052480 SH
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
        -- 0x00052484 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00052488 JAL
        S.R1 = 0x5248c
        S.pc = 0x54780
        return
end
EsoDoom.AotBlockInsnCounts[0x5247c] = 4

EsoDoom.AotBlocks[0x5248c] = function(S)
        -- 0x0005248c JAL
        S.R1 = 0x52490
        S.pc = 0x52308
        return
end
EsoDoom.AotBlockInsnCounts[0x5248c] = 1

EsoDoom.AotBlocks[0x52490] = function(S)
        -- 0x00052490 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00052494 JAL
        S.pc = 0x52424
        return
end
EsoDoom.AotBlockInsnCounts[0x52490] = 2

EsoDoom.AotBlocks[0x52498] = function(S)
        -- 0x00052498 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005249c LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000524a0 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000524a4 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000524a8 JAL
        S.pc = 0x52310
        return
end
EsoDoom.AotBlockInsnCounts[0x52498] = 5

EsoDoom.AotBlocks[0x524ac] = function(S)
        -- 0x000524ac ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x000524b0 ADDI
        S.R29 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000524b4 LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000524b8 ADDI
        S.R6 = BitAnd((S.R2 + (40)), 0xFFFFFFFF)
        -- 0x000524bc ADDI
        S.R28 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000524c0 SW
        S.mem[(S.R2 + (40))] = S.R12
        -- 0x000524c4 SW
        S.mem[(S.R2 + (44))] = S.R13
        -- 0x000524c8 ADDI
        S.R11 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x000524cc ADDI
        S.R12 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x000524d0 ADDI
        S.R13 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x000524d4 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000524d8 SW
        S.mem[(S.R2 + (48))] = S.R14
        -- 0x000524dc SW
        S.mem[(S.R2 + (52))] = S.R15
        -- 0x000524e0 SW
        S.mem[(S.R2 + (56))] = S.R16
        -- 0x000524e4 SW
        S.mem[(S.R2 + (60))] = S.R17
        -- 0x000524e8 SW
        S.mem[(S.R2 + (12))] = S.R6
        -- 0x000524ec JAL
        S.R1 = 0x524f0
        S.pc = 0x4e600
        return
end
EsoDoom.AotBlockInsnCounts[0x524ac] = 17

EsoDoom.AotBlocks[0x524f0] = function(S)
        -- 0x000524f0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000524f4 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x000524f8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x524f0] = 3

EsoDoom.AotBlocks[0x524fc] = function(S)
        -- 0x000524fc ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00052500 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00052504 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00052508 ADDI
        S.R18 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005250c ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00052510 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00052514 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00052518 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0005251c SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00052520 SW
        S.mem[(S.R2 + (4))] = S.R25
        -- 0x00052524 SW
        S.mem[(S.R2 + (0))] = S.R26
        -- 0x00052528 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0005252c ADDI
        S.R26 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00052530 ADDI
        S.R25 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00052534 ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00052538 JAL
        S.R1 = 0x5253c
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x524fc] = 16

EsoDoom.AotBlocks[0x5253c] = function(S)
        -- 0x0005253c ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00052540 BEQ
        if S.R10 == S.R0 then S.pc = 0x52650 else S.pc = 0x52544 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5253c] = 2

EsoDoom.AotBlocks[0x52544] = function(S)
        -- 0x00052544 BEQ
        if S.R21 == S.R0 then S.pc = 0x52550 else S.pc = 0x52548 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52544] = 1

EsoDoom.AotBlocks[0x52548] = function(S)
        -- 0x00052548 LW
        S.R15 = S.mem[(S.R21 + (52))] or 0
        -- 0x0005254c BEQ
        if S.R15 == S.R0 then S.pc = 0x526c8 else S.pc = 0x52550 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52548] = 2

EsoDoom.AotBlocks[0x52550] = function(S)
        -- 0x00052550 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x00052554 LH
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
        -- 0x00052558 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0005255c BNE
        if S.R13 ~= S.R0 then S.pc = 0x52678 else S.pc = 0x52560 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52550] = 4

EsoDoom.AotBlocks[0x52560] = function(S)
        -- 0x00052560 ANDI
        S.R13 = EsoDoom.BitAnd(S.R14, 0x200)
        -- 0x00052564 BEQ
        if S.R13 == S.R0 then S.pc = 0x52690 else S.pc = 0x52568 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52560] = 2

EsoDoom.AotBlocks[0x52568] = function(S)
        -- 0x00052568 SLLI
        S.R13 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x0005256c BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x526b8 else S.pc = 0x52570 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52568] = 2

EsoDoom.AotBlocks[0x52570] = function(S)
        -- 0x00052570 LUI
        S.R13 = 0xffffe000
        -- 0x00052574 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00052578 LUI
        S.R12 = 0x2000
        -- 0x0005257c AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R13)
        -- 0x00052580 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00052584 SH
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
        -- 0x00052588 SW
        S.mem[(S.R8 + (100))] = S.R15
        -- 0x0005258c SLLI
        S.R14 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x00052590 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x526b0 else S.pc = 0x52594 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52570] = 9

EsoDoom.AotBlocks[0x52594] = function(S)
        -- 0x00052594 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00052598 LW
        S.R9 = S.mem[(S.R8 + (4))] or 0
        -- 0x0005259c SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x000525a0 ADDI
        S.R14 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000525a4 BGE
        do local a = S.R9; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x525b4 else S.pc = 0x525a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52594] = 5

EsoDoom.AotBlocks[0x525a8] = function(S)
        -- 0x000525a8 SW
        S.mem[(S.R8 + (4))] = S.R0
        -- 0x000525ac ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000525b0 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000525b4 LHU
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
        -- 0x000525b8 ADDI
        S.R19 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000525bc ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x2)
        -- 0x000525c0 BEQ
        if S.R15 == S.R0 then S.pc = 0x525f4 else S.pc = 0x525c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x525a8] = 7

EsoDoom.AotBlocks[0x525b4] = function(S)
        -- 0x000525b4 LHU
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
        -- 0x000525b8 ADDI
        S.R19 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000525bc ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x2)
        -- 0x000525c0 BEQ
        if S.R15 == S.R0 then S.pc = 0x525f4 else S.pc = 0x525c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x525b4] = 4

EsoDoom.AotBlocks[0x525c4] = function(S)
        -- 0x000525c4 JAL
        S.pc = 0x526d4
        return
end
EsoDoom.AotBlockInsnCounts[0x525c4] = 1

EsoDoom.AotBlocks[0x525c8] = function(S)
        -- 0x000525c8 JAL
        S.R1 = 0x525cc
        S.pc = 0x549a4
        return
end
EsoDoom.AotBlockInsnCounts[0x525c8] = 1

EsoDoom.AotBlocks[0x525cc] = function(S)
        -- 0x000525cc LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x000525d0 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000525d4 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000525d8 ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x000525dc SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x000525e0 JAL
        S.R1 = 0x525e4
        S.pc = 0x531e4
        return
end
EsoDoom.AotBlockInsnCounts[0x525cc] = 6

EsoDoom.AotBlocks[0x525e4] = function(S)
        -- 0x000525e4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x527d4 else S.pc = 0x525e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x525e4] = 1

EsoDoom.AotBlocks[0x525e8] = function(S)
        -- 0x000525e8 ADD
        S.R18 = BitAnd((S.R18 + S.R9), 0xFFFFFFFF)
        -- 0x000525ec SUB
        S.R19 = BitAnd((S.R19 - S.R9), 0xFFFFFFFF)
        -- 0x000525f0 LW
        S.R9 = S.mem[(S.R8 + (4))] or 0
        -- 0x000525f4 LW
        S.R11 = S.mem[(S.R8 + (0))] or 0
        -- 0x000525f8 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000525fc ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00052600 BLTU
        if S.R9 < S.R19 then S.pc = 0x525c8 else S.pc = 0x52604 end
        return
end
EsoDoom.AotBlockInsnCounts[0x525e8] = 7

EsoDoom.AotBlocks[0x525f4] = function(S)
        -- 0x000525f4 LW
        S.R11 = S.mem[(S.R8 + (0))] or 0
        -- 0x000525f8 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000525fc ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00052600 BLTU
        if S.R9 < S.R19 then S.pc = 0x525c8 else S.pc = 0x52604 end
        return
end
EsoDoom.AotBlockInsnCounts[0x525f4] = 4

EsoDoom.AotBlocks[0x52604] = function(S)
        -- 0x00052604 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00052608 JAL
        S.R1 = 0x5260c
        S.pc = 0x549a4
        return
end
EsoDoom.AotBlockInsnCounts[0x52604] = 2

EsoDoom.AotBlocks[0x5260c] = function(S)
        -- 0x0005260c LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x00052610 LW
        S.R14 = S.mem[(S.R8 + (4))] or 0
        -- 0x00052614 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00052618 ADD
        S.R15 = BitAnd((S.R15 + S.R19), 0xFFFFFFFF)
        -- 0x0005261c SUB
        S.R14 = BitAnd((S.R14 - S.R19), 0xFFFFFFFF)
        -- 0x00052620 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x00052624 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00052628 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x0005262c ADDI
        S.R20 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00052630 SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x00052634 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00052638 BNE
        if S.R15 ~= S.R0 then S.pc = 0x52650 else S.pc = 0x5263c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5260c] = 12

EsoDoom.AotBlocks[0x52634] = function(S)
        -- 0x00052634 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00052638 BNE
        if S.R15 ~= S.R0 then S.pc = 0x52650 else S.pc = 0x5263c end
        return
end
EsoDoom.AotBlockInsnCounts[0x52634] = 2

EsoDoom.AotBlocks[0x5263c] = function(S)
        -- 0x0005263c LHU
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
        -- 0x00052640 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x00052644 BNE
        if S.R15 ~= S.R0 then S.pc = 0x52650 else S.pc = 0x52648 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5263c] = 3

EsoDoom.AotBlocks[0x52648] = function(S)
        -- 0x00052648 LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x0005264c JAL
        S.R1 = 0x52650
        S.pc = 0x54788
        return
end
EsoDoom.AotBlockInsnCounts[0x52648] = 2

EsoDoom.AotBlocks[0x52650] = function(S)
        -- 0x00052650 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00052654 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00052658 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005265c LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00052660 LW
        S.R25 = S.mem[(S.R2 + (4))] or 0
        -- 0x00052664 LW
        S.R26 = S.mem[(S.R2 + (0))] or 0
        -- 0x00052668 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005266c LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00052670 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00052674 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52650] = 10

EsoDoom.AotBlocks[0x52678] = function(S)
        -- 0x00052678 SLLI
        S.R13 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x0005267c BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x52570 else S.pc = 0x52680 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52678] = 2

EsoDoom.AotBlocks[0x52680] = function(S)
        -- 0x00052680 SLLI
        S.R14 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x00052684 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x52594 else S.pc = 0x52688 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52680] = 2

EsoDoom.AotBlocks[0x52688] = function(S)
        -- 0x00052688 ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005268c JAL
        S.pc = 0x52650
        return
end
EsoDoom.AotBlockInsnCounts[0x52688] = 2

EsoDoom.AotBlocks[0x52690] = function(S)
        -- 0x00052690 LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x00052694 JAL
        S.R1 = 0x52698
        S.pc = 0x54784
        return
end
EsoDoom.AotBlockInsnCounts[0x52690] = 2

EsoDoom.AotBlocks[0x52698] = function(S)
        -- 0x00052698 LH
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
        -- 0x0005269c LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x000526a0 SLLI
        S.R13 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x000526a4 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x52570 else S.pc = 0x526a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52698] = 4

EsoDoom.AotBlocks[0x526a8] = function(S)
        -- 0x000526a8 SLLI
        S.R14 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x000526ac BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x52594 else S.pc = 0x526b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x526a8] = 2

EsoDoom.AotBlocks[0x526b0] = function(S)
        -- 0x000526b0 ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000526b4 JAL
        S.pc = 0x52634
        return
end
EsoDoom.AotBlockInsnCounts[0x526b0] = 2

EsoDoom.AotBlocks[0x526b8] = function(S)
        -- 0x000526b8 SLLI
        S.R14 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x000526bc BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x52594 else S.pc = 0x526c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x526b8] = 2

EsoDoom.AotBlocks[0x526c0] = function(S)
        -- 0x000526c0 ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000526c4 JAL
        S.pc = 0x5263c
        return
end
EsoDoom.AotBlockInsnCounts[0x526c0] = 2

EsoDoom.AotBlocks[0x526c8] = function(S)
        -- 0x000526c8 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000526cc JAL
        S.R1 = 0x526d0
        S.pc = 0x522a0
        return
end
EsoDoom.AotBlockInsnCounts[0x526c8] = 2

EsoDoom.AotBlocks[0x526d0] = function(S)
        -- 0x000526d0 JAL
        S.pc = 0x52550
        return
end
EsoDoom.AotBlockInsnCounts[0x526d0] = 1

EsoDoom.AotBlocks[0x526d4] = function(S)
        -- 0x000526d4 ADDI
        S.R9 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000526d8 BGEU
        if S.R14 >= S.R20 then S.pc = 0x526e0 else S.pc = 0x526dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x526d4] = 2

EsoDoom.AotBlocks[0x526dc] = function(S)
        -- 0x000526dc ADDI
        S.R9 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000526e0 LW
        S.R11 = S.mem[(S.R8 + (0))] or 0
        -- 0x000526e4 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000526e8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000526ec JAL
        S.R1 = 0x526f0
        S.pc = 0x549a4
        return
end
EsoDoom.AotBlockInsnCounts[0x526dc] = 5

EsoDoom.AotBlocks[0x526e0] = function(S)
        -- 0x000526e0 LW
        S.R11 = S.mem[(S.R8 + (0))] or 0
        -- 0x000526e4 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000526e8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000526ec JAL
        S.R1 = 0x526f0
        S.pc = 0x549a4
        return
end
EsoDoom.AotBlockInsnCounts[0x526e0] = 4

EsoDoom.AotBlocks[0x526f0] = function(S)
        -- 0x000526f0 LW
        S.R14 = S.mem[(S.R8 + (0))] or 0
        -- 0x000526f4 LW
        S.R15 = S.mem[(S.R8 + (4))] or 0
        -- 0x000526f8 LW
        S.R11 = S.mem[(S.R8 + (48))] or 0
        -- 0x000526fc ADD
        S.R14 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x00052700 SUB
        S.R15 = BitAnd((S.R15 - S.R9), 0xFFFFFFFF)
        -- 0x00052704 SW
        S.mem[(S.R8 + (0))] = S.R14
        -- 0x00052708 SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x0005270c SUB
        S.R19 = BitAnd((S.R20 - S.R9), 0xFFFFFFFF)
        -- 0x00052710 BEQ
        if S.R11 == S.R0 then S.pc = 0x52838 else S.pc = 0x52714 end
        return
end
EsoDoom.AotBlockInsnCounts[0x526f0] = 9

EsoDoom.AotBlocks[0x52714] = function(S)
        -- 0x00052714 BEQ
        if S.R19 == S.R0 then S.pc = 0x52818 else S.pc = 0x52718 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52714] = 1

EsoDoom.AotBlocks[0x52718] = function(S)
        -- 0x00052718 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x0005271c SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x00052720 SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x00052724 ADDI
        S.R15 = BitAnd((S.R8 + (64)), 0xFFFFFFFF)
        -- 0x00052728 BEQ
        if S.R11 == S.R15 then S.pc = 0x52734 else S.pc = 0x5272c end
        return
end
EsoDoom.AotBlockInsnCounts[0x52718] = 5

EsoDoom.AotBlocks[0x5272c] = function(S)
        -- 0x0005272c ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00052730 JAL
        S.R1 = 0x52734
        S.pc = 0x56678
        return
end
EsoDoom.AotBlockInsnCounts[0x5272c] = 2

EsoDoom.AotBlocks[0x52734] = function(S)
        -- 0x00052734 SW
        S.mem[(S.R8 + (48))] = S.R0
        -- 0x00052738 ADD
        S.R9 = BitAnd((S.R18 + S.R9), 0xFFFFFFFF)
        -- 0x0005273c JAL
        S.pc = 0x52744
        return
end
EsoDoom.AotBlockInsnCounts[0x52734] = 3

EsoDoom.AotBlocks[0x52738] = function(S)
        -- 0x00052738 ADD
        S.R9 = BitAnd((S.R18 + S.R9), 0xFFFFFFFF)
        -- 0x0005273c JAL
        S.pc = 0x52744
        return
end
EsoDoom.AotBlockInsnCounts[0x52738] = 2

EsoDoom.AotBlocks[0x52740] = function(S)
        -- 0x00052740 SUB
        S.R19 = BitAnd((S.R19 - S.R18), 0xFFFFFFFF)
        -- 0x00052744 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00052748 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005274c BEQ
        if S.R19 == S.R0 then S.pc = 0x5280c else S.pc = 0x52750 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52740] = 4

EsoDoom.AotBlocks[0x52744] = function(S)
        -- 0x00052744 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00052748 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005274c BEQ
        if S.R19 == S.R0 then S.pc = 0x5280c else S.pc = 0x52750 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52744] = 3

EsoDoom.AotBlocks[0x52750] = function(S)
        -- 0x00052750 LW
        S.R24 = S.mem[(S.R8 + (16))] or 0
        -- 0x00052754 LW
        S.R22 = S.mem[(S.R8 + (0))] or 0
        -- 0x00052758 LW
        S.R23 = S.mem[(S.R8 + (20))] or 0
        -- 0x0005275c SW
        S.mem[(S.R8 + (16))] = S.R9
        -- 0x00052760 SW
        S.mem[(S.R8 + (0))] = S.R9
        -- 0x00052764 SW
        S.mem[(S.R8 + (20))] = S.R19
        -- 0x00052768 JAL
        S.R1 = 0x5276c
        S.pc = 0x531e4
        return
end
EsoDoom.AotBlockInsnCounts[0x52750] = 7

EsoDoom.AotBlocks[0x5276c] = function(S)
        -- 0x0005276c LW
        S.R18 = S.mem[(S.R8 + (4))] or 0
        -- 0x00052770 SW
        S.mem[(S.R8 + (16))] = S.R24
        -- 0x00052774 SW
        S.mem[(S.R8 + (20))] = S.R23
        -- 0x00052778 SW
        S.mem[(S.R8 + (0))] = S.R22
        -- 0x0005277c SW
        S.mem[(S.R8 + (4))] = S.R0
        -- 0x00052780 ADD
        S.R9 = BitAnd((S.R9 + S.R18), 0xFFFFFFFF)
        -- 0x00052784 BEQ
        if S.R10 == S.R0 then S.pc = 0x52740 else S.pc = 0x52788 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5276c] = 7

EsoDoom.AotBlocks[0x52788] = function(S)
        -- 0x00052788 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x0005278c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00052790 BNE
        if S.R15 ~= S.R0 then S.pc = 0x527a8 else S.pc = 0x52794 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52788] = 3

EsoDoom.AotBlocks[0x52794] = function(S)
        -- 0x00052794 LHU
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
        -- 0x00052798 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x0005279c BNE
        if S.R15 ~= S.R0 then S.pc = 0x527a8 else S.pc = 0x527a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52794] = 3

EsoDoom.AotBlocks[0x527a0] = function(S)
        -- 0x000527a0 LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x000527a4 JAL
        S.R1 = 0x527a8
        S.pc = 0x54788
        return
end
EsoDoom.AotBlockInsnCounts[0x527a0] = 2

EsoDoom.AotBlocks[0x527a8] = function(S)
        -- 0x000527a8 ADD
        S.R10 = BitAnd((S.R18 + S.R20), 0xFFFFFFFF)
        -- 0x000527ac SUB
        S.R10 = BitAnd((S.R10 - S.R19), 0xFFFFFFFF)
        -- 0x000527b0 ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x000527b4 JAL
        S.R1 = 0x527b8
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x527a8] = 4

EsoDoom.AotBlocks[0x527b8] = function(S)
        -- 0x000527b8 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000527bc LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x000527c0 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x000527c4 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x000527c8 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x000527cc LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x000527d0 JAL
        S.pc = 0x52650
        return
end
EsoDoom.AotBlockInsnCounts[0x527b8] = 7

EsoDoom.AotBlocks[0x527d4] = function(S)
        -- 0x000527d4 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x000527d8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x000527dc BNE
        if S.R15 ~= S.R0 then S.pc = 0x527ec else S.pc = 0x527e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x527d4] = 3

EsoDoom.AotBlocks[0x527e0] = function(S)
        -- 0x000527e0 LHU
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
        -- 0x000527e4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x000527e8 BEQ
        if S.R15 == S.R0 then S.pc = 0x5282c else S.pc = 0x527ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x527e0] = 3

EsoDoom.AotBlocks[0x527ec] = function(S)
        -- 0x000527ec ADD
        S.R10 = BitAnd((S.R9 + S.R20), 0xFFFFFFFF)
        -- 0x000527f0 SUB
        S.R10 = BitAnd((S.R10 - S.R19), 0xFFFFFFFF)
        -- 0x000527f4 ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x000527f8 JAL
        S.R1 = 0x527fc
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x527ec] = 4

EsoDoom.AotBlocks[0x527fc] = function(S)
        -- 0x000527fc ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00052800 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00052804 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00052808 JAL
        S.pc = 0x52650
        return
end
EsoDoom.AotBlockInsnCounts[0x527fc] = 4

EsoDoom.AotBlocks[0x5280c] = function(S)
        -- 0x0005280c LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00052810 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00052814 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x00052818 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x0005281c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00052820 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00052824 ADDI
        S.R20 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00052828 JAL
        S.pc = 0x52634
        return
end
EsoDoom.AotBlockInsnCounts[0x5280c] = 8

EsoDoom.AotBlocks[0x52818] = function(S)
        -- 0x00052818 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x0005281c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00052820 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00052824 ADDI
        S.R20 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00052828 JAL
        S.pc = 0x52634
        return
end
EsoDoom.AotBlockInsnCounts[0x52818] = 5

EsoDoom.AotBlocks[0x5282c] = function(S)
        -- 0x0005282c LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x00052830 JAL
        S.R1 = 0x52834
        S.pc = 0x54788
        return
end
EsoDoom.AotBlockInsnCounts[0x5282c] = 2

EsoDoom.AotBlocks[0x52834] = function(S)
        -- 0x00052834 JAL
        S.pc = 0x527ec
        return
end
EsoDoom.AotBlockInsnCounts[0x52834] = 1

EsoDoom.AotBlocks[0x52838] = function(S)
        -- 0x00052838 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x0005283c SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x00052840 SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x00052844 JAL
        S.pc = 0x52738
        return
end
EsoDoom.AotBlockInsnCounts[0x52838] = 4

EsoDoom.AotBlocks[0x52848] = function(S)
        -- 0x00052848 ADDI
        S.R17 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005284c LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00052850 ADDI
        S.R14 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00052854 ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00052858 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005285c ADDI
        S.R11 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00052860 JAL
        S.pc = 0x524fc
        return
end
EsoDoom.AotBlockInsnCounts[0x52848] = 7

EsoDoom.AotBlocks[0x52864] = function(S)
        -- 0x00052864 JAL
        S.pc = 0x53888
        return
end
EsoDoom.AotBlockInsnCounts[0x52864] = 1

EsoDoom.AotBlocks[0x52868] = function(S)
        -- 0x00052868 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005286c LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00052870 JAL
        S.pc = 0x53d8c
        return
end
EsoDoom.AotBlockInsnCounts[0x52868] = 3

EsoDoom.AotBlocks[0x52874] = function(S)
        -- 0x00052874 LW
        S.R15 = S.mem[(S.R12 + (8))] or 0
        -- 0x00052878 BEQ
        if S.R15 == S.R0 then S.pc = 0x52ab0 else S.pc = 0x5287c end
        return
end
EsoDoom.AotBlockInsnCounts[0x52874] = 2

EsoDoom.AotBlocks[0x5287c] = function(S)
        -- 0x0005287c LH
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
        -- 0x00052880 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x00052884 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x00052888 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x0005288c SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x00052890 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x00052894 ANDI
        S.R15 = EsoDoom.BitAnd(S.R13, 0x8)
        -- 0x00052898 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005289c ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000528a0 ADDI
        S.R20 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000528a4 BEQ
        if S.R15 == S.R0 then S.pc = 0x5294c else S.pc = 0x528a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5287c] = 11

EsoDoom.AotBlocks[0x528a8] = function(S)
        -- 0x000528a8 LW
        S.R15 = S.mem[(S.R11 + (16))] or 0
        -- 0x000528ac BEQ
        if S.R15 == S.R0 then S.pc = 0x5294c else S.pc = 0x528b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x528a8] = 2

EsoDoom.AotBlocks[0x528b0] = function(S)
        -- 0x000528b0 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x000528b4 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x000528b8 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x000528bc SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x000528c0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R13, 0x2)
        -- 0x000528c4 LW
        S.R9 = S.mem[(S.R20 + (0))] or 0
        -- 0x000528c8 BEQ
        if S.R15 == S.R0 then S.pc = 0x5297c else S.pc = 0x528cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x528b0] = 7

EsoDoom.AotBlocks[0x528cc] = function(S)
        -- 0x000528cc LUI
        S.R22 = 0x80000000
        -- 0x000528d0 ADDI
        S.R22 = BitAnd((S.R22 + (-1024)), 0xFFFFFFFF)
        -- 0x000528d4 ADDI
        S.R19 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000528d8 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000528dc ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000528e0 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000528e4 BEQ
        if S.R18 == S.R0 then S.pc = 0x52aa0 else S.pc = 0x528e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x528cc] = 7

EsoDoom.AotBlocks[0x528dc] = function(S)
        -- 0x000528dc ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000528e0 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000528e4 BEQ
        if S.R18 == S.R0 then S.pc = 0x52aa0 else S.pc = 0x528e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x528dc] = 3

EsoDoom.AotBlocks[0x528e8] = function(S)
        -- 0x000528e8 ADDI
        S.R13 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000528ec BGEU
        if S.R22 >= S.R18 then S.pc = 0x528f8 else S.pc = 0x528f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x528e8] = 2

EsoDoom.AotBlocks[0x528f0] = function(S)
        -- 0x000528f0 LUI
        S.R13 = 0x80000000
        -- 0x000528f4 ADDI
        S.R13 = BitAnd((S.R13 + (-1024)), 0xFFFFFFFF)
        -- 0x000528f8 LW
        S.R15 = S.mem[(S.R8 + (36))] or 0
        -- 0x000528fc LW
        S.R11 = S.mem[(S.R8 + (28))] or 0
        -- 0x00052900 JALR
        do local t = S.R15 + (0); S.R1 = 0x52904; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x528f0] = 5

EsoDoom.AotBlocks[0x528f8] = function(S)
        -- 0x000528f8 LW
        S.R15 = S.mem[(S.R8 + (36))] or 0
        -- 0x000528fc LW
        S.R11 = S.mem[(S.R8 + (28))] or 0
        -- 0x00052900 JALR
        do local t = S.R15 + (0); S.R1 = 0x52904; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x528f8] = 3

EsoDoom.AotBlocks[0x52920] = function(S)
        -- 0x00052920 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00052924 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00052928 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x0005292c LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00052930 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00052934 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00052938 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0005293c LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00052940 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00052944 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00052948 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52920] = 11

EsoDoom.AotBlocks[0x52934] = function(S)
        -- 0x00052934 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00052938 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0005293c LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00052940 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00052944 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00052948 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52934] = 6

EsoDoom.AotBlocks[0x5294c] = function(S)
        -- 0x0005294c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00052950 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00052954 JAL
        S.R1 = 0x52958
        S.pc = 0x53724
        return
end
EsoDoom.AotBlockInsnCounts[0x5294c] = 3

EsoDoom.AotBlocks[0x52958] = function(S)
        -- 0x00052958 BNE
        if S.R10 ~= S.R0 then S.pc = 0x52bc4 else S.pc = 0x5295c end
        return
end
EsoDoom.AotBlockInsnCounts[0x52958] = 1

EsoDoom.AotBlocks[0x5295c] = function(S)
        -- 0x0005295c LH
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
        -- 0x00052960 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x00052964 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x00052968 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x0005296c SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x00052970 ANDI
        S.R15 = EsoDoom.BitAnd(S.R13, 0x2)
        -- 0x00052974 LW
        S.R9 = S.mem[(S.R20 + (0))] or 0
        -- 0x00052978 BNE
        if S.R15 ~= S.R0 then S.pc = 0x528cc else S.pc = 0x5297c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5295c] = 8

EsoDoom.AotBlocks[0x52964] = function(S)
        -- 0x00052964 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x00052968 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x0005296c SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x00052970 ANDI
        S.R15 = EsoDoom.BitAnd(S.R13, 0x2)
        -- 0x00052974 LW
        S.R9 = S.mem[(S.R20 + (0))] or 0
        -- 0x00052978 BNE
        if S.R15 ~= S.R0 then S.pc = 0x528cc else S.pc = 0x5297c end
        return
end
EsoDoom.AotBlockInsnCounts[0x52964] = 6

EsoDoom.AotBlocks[0x5297c] = function(S)
        -- 0x0005297c SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x00052980 SW
        S.mem[(S.R2 + (24))] = S.R24
        -- 0x00052984 ANDI
        S.R15 = EsoDoom.BitAnd(S.R13, 0x1)
        -- 0x00052988 BNE
        if S.R15 ~= S.R0 then S.pc = 0x52ab8 else S.pc = 0x5298c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5297c] = 4

EsoDoom.AotBlocks[0x5298c] = function(S)
        -- 0x0005298c LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x00052990 LUI
        S.R14 = 0x80000000
        -- 0x00052994 ADDI
        S.R24 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00052998 ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005299c ADDI
        S.R19 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000529a0 BEQ
        if S.R19 == S.R0 then S.pc = 0x52a90 else S.pc = 0x529a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5298c] = 6

EsoDoom.AotBlocks[0x529a0] = function(S)
        -- 0x000529a0 BEQ
        if S.R19 == S.R0 then S.pc = 0x52a90 else S.pc = 0x529a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x529a0] = 1

EsoDoom.AotBlocks[0x529a4] = function(S)
        -- 0x000529a4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R13, 0x200)
        -- 0x000529a8 LW
        S.R18 = S.mem[(S.R8 + (8))] or 0
        -- 0x000529ac ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000529b0 BEQ
        if S.R14 == S.R0 then S.pc = 0x52bcc else S.pc = 0x529b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x529a4] = 4

EsoDoom.AotBlocks[0x529b4] = function(S)
        -- 0x000529b4 ADDI
        S.R23 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000529b8 BLTU
        if S.R19 < S.R18 then S.pc = 0x52c7c else S.pc = 0x529bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x529b4] = 2

EsoDoom.AotBlocks[0x529bc] = function(S)
        -- 0x000529bc ANDI
        S.R14 = EsoDoom.BitAnd(S.R13, 0x480)
        -- 0x000529c0 BEQ
        if S.R14 == S.R0 then S.pc = 0x52a58 else S.pc = 0x529c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x529bc] = 2

EsoDoom.AotBlocks[0x529c4] = function(S)
        -- 0x000529c4 LW
        S.R12 = S.mem[(S.R8 + (20))] or 0
        -- 0x000529c8 LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x000529cc SLLI
        S.R14 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x000529d0 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x000529d4 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x000529d8 SUB
        S.R23 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x000529dc ADD
        S.R18 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x000529e0 ADDI
        S.R15 = BitAnd((S.R23 + (1)), 0xFFFFFFFF)
        -- 0x000529e4 SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 1), 0xFFFFFFFF)
        -- 0x000529e8 ADD
        S.R15 = BitAnd((S.R15 + S.R19), 0xFFFFFFFF)
        -- 0x000529ec ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000529f0 BGEU
        if S.R18 >= S.R15 then S.pc = 0x529fc else S.pc = 0x529f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x529c4] = 12

EsoDoom.AotBlocks[0x529f4] = function(S)
        -- 0x000529f4 ADDI
        S.R18 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000529f8 ADDI
        S.R12 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000529fc ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x400)
        -- 0x00052a00 BEQ
        if S.R13 == S.R0 then S.pc = 0x52cc8 else S.pc = 0x52a04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x529f4] = 4

EsoDoom.AotBlocks[0x529fc] = function(S)
        -- 0x000529fc ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x400)
        -- 0x00052a00 BEQ
        if S.R13 == S.R0 then S.pc = 0x52cc8 else S.pc = 0x52a04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x529fc] = 2

EsoDoom.AotBlocks[0x52a04] = function(S)
        -- 0x00052a04 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00052a08 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00052a0c JAL
        S.R1 = 0x52a10
        S.pc = 0x4bd00
        return
end
EsoDoom.AotBlockInsnCounts[0x52a04] = 3

EsoDoom.AotBlocks[0x52a10] = function(S)
        -- 0x00052a10 BEQ
        if S.R10 == S.R0 then S.pc = 0x52d20 else S.pc = 0x52a14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52a10] = 1

EsoDoom.AotBlocks[0x52a14] = function(S)
        -- 0x00052a14 LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x00052a18 ADDI
        S.R12 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00052a1c SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00052a20 JAL
        S.R1 = 0x52a24
        S.pc = 0x549a4
        return
end
EsoDoom.AotBlockInsnCounts[0x52a14] = 4

EsoDoom.AotBlocks[0x52a24] = function(S)
        -- 0x00052a24 LHU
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
        -- 0x00052a28 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x00052a2c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffb7f)
        -- 0x00052a30 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x80), 0xFFFFFFFF)
        -- 0x00052a34 SH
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
        -- 0x00052a38 SUB
        S.R15 = BitAnd((S.R18 - S.R23), 0xFFFFFFFF)
        -- 0x00052a3c ADD
        S.R10 = BitAnd((S.R14 + S.R23), 0xFFFFFFFF)
        -- 0x00052a40 SW
        S.mem[(S.R8 + (20))] = S.R18
        -- 0x00052a44 SW
        S.mem[(S.R8 + (16))] = S.R14
        -- 0x00052a48 SW
        S.mem[(S.R8 + (0))] = S.R10
        -- 0x00052a4c SW
        S.mem[(S.R8 + (8))] = S.R15
        -- 0x00052a50 ADDI
        S.R18 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00052a54 ADDI
        S.R23 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00052a58 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00052a5c ADDI
        S.R12 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00052a60 JAL
        S.R1 = 0x52a64
        S.pc = 0x547a0
        return
end
EsoDoom.AotBlockInsnCounts[0x52a24] = 16

EsoDoom.AotBlocks[0x52a38] = function(S)
        -- 0x00052a38 SUB
        S.R15 = BitAnd((S.R18 - S.R23), 0xFFFFFFFF)
        -- 0x00052a3c ADD
        S.R10 = BitAnd((S.R14 + S.R23), 0xFFFFFFFF)
        -- 0x00052a40 SW
        S.mem[(S.R8 + (20))] = S.R18
        -- 0x00052a44 SW
        S.mem[(S.R8 + (16))] = S.R14
        -- 0x00052a48 SW
        S.mem[(S.R8 + (0))] = S.R10
        -- 0x00052a4c SW
        S.mem[(S.R8 + (8))] = S.R15
        -- 0x00052a50 ADDI
        S.R18 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00052a54 ADDI
        S.R23 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00052a58 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00052a5c ADDI
        S.R12 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00052a60 JAL
        S.R1 = 0x52a64
        S.pc = 0x547a0
        return
end
EsoDoom.AotBlockInsnCounts[0x52a38] = 11

EsoDoom.AotBlocks[0x52a58] = function(S)
        -- 0x00052a58 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00052a5c ADDI
        S.R12 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00052a60 JAL
        S.R1 = 0x52a64
        S.pc = 0x547a0
        return
end
EsoDoom.AotBlockInsnCounts[0x52a58] = 3

EsoDoom.AotBlocks[0x52a64] = function(S)
        -- 0x00052a64 LW
        S.R14 = S.mem[(S.R8 + (8))] or 0
        -- 0x00052a68 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x00052a6c SUB
        S.R14 = BitAnd((S.R14 - S.R18), 0xFFFFFFFF)
        -- 0x00052a70 SW
        S.mem[(S.R8 + (8))] = S.R14
        -- 0x00052a74 LW
        S.R14 = S.mem[(S.R20 + (8))] or 0
        -- 0x00052a78 ADD
        S.R15 = BitAnd((S.R15 + S.R23), 0xFFFFFFFF)
        -- 0x00052a7c SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x00052a80 SUB
        S.R14 = BitAnd((S.R14 - S.R19), 0xFFFFFFFF)
        -- 0x00052a84 SW
        S.mem[(S.R20 + (8))] = S.R14
        -- 0x00052a88 BEQ
        if S.R14 == S.R0 then S.pc = 0x52d0c else S.pc = 0x52a8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x52a64] = 10

EsoDoom.AotBlocks[0x52a8c] = function(S)
        -- 0x00052a8c LH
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
        -- 0x00052a90 LW
        S.R22 = S.mem[(S.R9 + (0))] or 0
        -- 0x00052a94 LW
        S.R19 = S.mem[(S.R9 + (4))] or 0
        -- 0x00052a98 ADDI
        S.R9 = BitAnd((S.R9 + (8)), 0xFFFFFFFF)
        -- 0x00052a9c JAL
        S.pc = 0x529a0
        return
end
EsoDoom.AotBlockInsnCounts[0x52a8c] = 5

EsoDoom.AotBlocks[0x52a90] = function(S)
        -- 0x00052a90 LW
        S.R22 = S.mem[(S.R9 + (0))] or 0
        -- 0x00052a94 LW
        S.R19 = S.mem[(S.R9 + (4))] or 0
        -- 0x00052a98 ADDI
        S.R9 = BitAnd((S.R9 + (8)), 0xFFFFFFFF)
        -- 0x00052a9c JAL
        S.pc = 0x529a0
        return
end
EsoDoom.AotBlockInsnCounts[0x52a90] = 4

EsoDoom.AotBlocks[0x52aa0] = function(S)
        -- 0x00052aa0 LW
        S.R19 = S.mem[(S.R9 + (0))] or 0
        -- 0x00052aa4 LW
        S.R18 = S.mem[(S.R9 + (4))] or 0
        -- 0x00052aa8 ADDI
        S.R9 = BitAnd((S.R9 + (8)), 0xFFFFFFFF)
        -- 0x00052aac JAL
        S.pc = 0x528dc
        return
end
EsoDoom.AotBlockInsnCounts[0x52aa0] = 4

EsoDoom.AotBlocks[0x52ab0] = function(S)
        -- 0x00052ab0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00052ab4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52ab0] = 2

EsoDoom.AotBlocks[0x52ab8] = function(S)
        -- 0x00052ab8 ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00052abc ADDI
        S.R23 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00052ac0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00052ac4 ADDI
        S.R24 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00052ac8 BEQ
        if S.R22 == S.R0 then S.pc = 0x52b44 else S.pc = 0x52acc end
        return
end
EsoDoom.AotBlockInsnCounts[0x52ab8] = 5

EsoDoom.AotBlocks[0x52acc] = function(S)
        -- 0x00052acc BEQ
        if S.R10 == S.R0 then S.pc = 0x52b58 else S.pc = 0x52ad0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52acc] = 1

EsoDoom.AotBlocks[0x52ad0] = function(S)
        -- 0x00052ad0 ADDI
        S.R15 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00052ad4 ADDI
        S.R19 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00052ad8 BGEU
        if S.R15 >= S.R22 then S.pc = 0x52ae0 else S.pc = 0x52adc end
        return
end
EsoDoom.AotBlockInsnCounts[0x52ad0] = 3

EsoDoom.AotBlocks[0x52ad4] = function(S)
        -- 0x00052ad4 ADDI
        S.R19 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00052ad8 BGEU
        if S.R15 >= S.R22 then S.pc = 0x52ae0 else S.pc = 0x52adc end
        return
end
EsoDoom.AotBlockInsnCounts[0x52ad4] = 2

EsoDoom.AotBlocks[0x52adc] = function(S)
        -- 0x00052adc ADDI
        S.R19 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00052ae0 LW
        S.R13 = S.mem[(S.R8 + (20))] or 0
        -- 0x00052ae4 LW
        S.R18 = S.mem[(S.R8 + (8))] or 0
        -- 0x00052ae8 LW
        S.R10 = S.mem[(S.R8 + (0))] or 0
        -- 0x00052aec LW
        S.R15 = S.mem[(S.R8 + (16))] or 0
        -- 0x00052af0 ADD
        S.R18 = BitAnd((S.R13 + S.R18), 0xFFFFFFFF)
        -- 0x00052af4 BGEU
        if S.R15 >= S.R10 then S.pc = 0x52afc else S.pc = 0x52af8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52adc] = 7

EsoDoom.AotBlocks[0x52ae0] = function(S)
        -- 0x00052ae0 LW
        S.R13 = S.mem[(S.R8 + (20))] or 0
        -- 0x00052ae4 LW
        S.R18 = S.mem[(S.R8 + (8))] or 0
        -- 0x00052ae8 LW
        S.R10 = S.mem[(S.R8 + (0))] or 0
        -- 0x00052aec LW
        S.R15 = S.mem[(S.R8 + (16))] or 0
        -- 0x00052af0 ADD
        S.R18 = BitAnd((S.R13 + S.R18), 0xFFFFFFFF)
        -- 0x00052af4 BGEU
        if S.R15 >= S.R10 then S.pc = 0x52afc else S.pc = 0x52af8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52ae0] = 6

EsoDoom.AotBlocks[0x52af8] = function(S)
        -- 0x00052af8 BLT
        do local a = S.R18; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x52b78 else S.pc = 0x52afc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52af8] = 1

EsoDoom.AotBlocks[0x52afc] = function(S)
        -- 0x00052afc BLT
        do local a = S.R19; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x52c9c else S.pc = 0x52b00 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52afc] = 1

EsoDoom.AotBlocks[0x52b00] = function(S)
        -- 0x00052b00 LW
        S.R15 = S.mem[(S.R8 + (36))] or 0
        -- 0x00052b04 LW
        S.R11 = S.mem[(S.R8 + (28))] or 0
        -- 0x00052b08 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00052b0c ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00052b10 JALR
        do local t = S.R15 + (0); S.R1 = 0x52b14; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52b00] = 5

EsoDoom.AotBlocks[0x52b1c] = function(S)
        -- 0x00052b1c SUB
        S.R23 = BitAnd((S.R23 - S.R18), 0xFFFFFFFF)
        -- 0x00052b20 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00052b24 BEQ
        if S.R23 == S.R0 then S.pc = 0x52c88 else S.pc = 0x52b28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52b1c] = 3

EsoDoom.AotBlocks[0x52b28] = function(S)
        -- 0x00052b28 LW
        S.R15 = S.mem[(S.R20 + (8))] or 0
        -- 0x00052b2c SUB
        S.R15 = BitAnd((S.R15 - S.R18), 0xFFFFFFFF)
        -- 0x00052b30 SW
        S.mem[(S.R20 + (8))] = S.R15
        -- 0x00052b34 BEQ
        if S.R15 == S.R0 then S.pc = 0x52d0c else S.pc = 0x52b38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52b28] = 4

EsoDoom.AotBlocks[0x52b38] = function(S)
        -- 0x00052b38 SUB
        S.R22 = BitAnd((S.R22 - S.R18), 0xFFFFFFFF)
        -- 0x00052b3c ADD
        S.R24 = BitAnd((S.R24 + S.R18), 0xFFFFFFFF)
        -- 0x00052b40 BNE
        if S.R22 ~= S.R0 then S.pc = 0x52acc else S.pc = 0x52b44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52b38] = 3

EsoDoom.AotBlocks[0x52b44] = function(S)
        -- 0x00052b44 LW
        S.R22 = S.mem[(S.R9 + (4))] or 0
        -- 0x00052b48 ADDI
        S.R15 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00052b4c ADDI
        S.R9 = BitAnd((S.R9 + (8)), 0xFFFFFFFF)
        -- 0x00052b50 BEQ
        if S.R22 == S.R0 then S.pc = 0x52b44 else S.pc = 0x52b54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52b44] = 4

EsoDoom.AotBlocks[0x52b54] = function(S)
        -- 0x00052b54 LW
        S.R24 = S.mem[(S.R15 + (0))] or 0
        -- 0x00052b58 ADDI
        S.R12 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00052b5c ADDI
        S.R11 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00052b60 ADDI
        S.R10 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00052b64 JAL
        S.R1 = 0x52b68
        S.pc = 0x53f50
        return
end
EsoDoom.AotBlockInsnCounts[0x52b54] = 5

EsoDoom.AotBlocks[0x52b58] = function(S)
        -- 0x00052b58 ADDI
        S.R12 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00052b5c ADDI
        S.R11 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00052b60 ADDI
        S.R10 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00052b64 JAL
        S.R1 = 0x52b68
        S.pc = 0x53f50
        return
end
EsoDoom.AotBlockInsnCounts[0x52b58] = 4

EsoDoom.AotBlocks[0x52b68] = function(S)
        -- 0x00052b68 BEQ
        if S.R10 == S.R0 then S.pc = 0x52d00 else S.pc = 0x52b6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x52b68] = 1

EsoDoom.AotBlocks[0x52b6c] = function(S)
        -- 0x00052b6c ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00052b70 SUB
        S.R23 = BitAnd((S.R10 - S.R24), 0xFFFFFFFF)
        -- 0x00052b74 JAL
        S.pc = 0x52ad0
        return
end
EsoDoom.AotBlockInsnCounts[0x52b6c] = 3

EsoDoom.AotBlocks[0x52b78] = function(S)
        -- 0x00052b78 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00052b7c ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00052b80 JAL
        S.R1 = 0x52b84
        S.pc = 0x547a0
        return
end
EsoDoom.AotBlockInsnCounts[0x52b78] = 3

EsoDoom.AotBlocks[0x52b84] = function(S)
        -- 0x00052b84 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x00052b88 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00052b8c ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00052b90 ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x00052b94 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x00052b98 JAL
        S.R1 = 0x52b9c
        S.pc = 0x51d90
        return
end
EsoDoom.AotBlockInsnCounts[0x52b84] = 6

EsoDoom.AotBlocks[0x52b9c] = function(S)
        -- 0x00052b9c BEQ
        if S.R10 == S.R0 then S.pc = 0x52b1c else S.pc = 0x52ba0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52b9c] = 1

EsoDoom.AotBlocks[0x52ba0] = function(S)
        -- 0x00052ba0 LH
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
        -- 0x00052ba4 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00052ba8 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x00052bac LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00052bb0 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00052bb4 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00052bb8 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00052bbc ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x40), 0xFFFFFFFF)
        -- 0x00052bc0 SH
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
        -- 0x00052bc4 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00052bc8 JAL
        S.pc = 0x52934
        return
end
EsoDoom.AotBlockInsnCounts[0x52ba0] = 11

EsoDoom.AotBlocks[0x52bac] = function(S)
        -- 0x00052bac LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00052bb0 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00052bb4 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00052bb8 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00052bbc ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x40), 0xFFFFFFFF)
        -- 0x00052bc0 SH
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
        -- 0x00052bc4 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00052bc8 JAL
        S.pc = 0x52934
        return
end
EsoDoom.AotBlockInsnCounts[0x52bac] = 8

EsoDoom.AotBlocks[0x52bc4] = function(S)
        -- 0x00052bc4 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00052bc8 JAL
        S.pc = 0x52934
        return
end
EsoDoom.AotBlockInsnCounts[0x52bc4] = 2

EsoDoom.AotBlocks[0x52bcc] = function(S)
        -- 0x00052bcc LW
        S.R14 = S.mem[(S.R8 + (16))] or 0
        -- 0x00052bd0 BLTU
        if S.R14 < S.R15 then S.pc = 0x52c34 else S.pc = 0x52bd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52bcc] = 2

EsoDoom.AotBlocks[0x52bd4] = function(S)
        -- 0x00052bd4 LW
        S.R11 = S.mem[(S.R8 + (20))] or 0
        -- 0x00052bd8 BLTU
        if S.R19 < S.R11 then S.pc = 0x52c34 else S.pc = 0x52bdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x52bd4] = 2

EsoDoom.AotBlocks[0x52bdc] = function(S)
        -- 0x00052bdc ADDI
        S.R18 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00052be0 BGEU
        if S.R24 >= S.R19 then S.pc = 0x52be8 else S.pc = 0x52be4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52bdc] = 2

EsoDoom.AotBlocks[0x52be4] = function(S)
        -- 0x00052be4 ADDI
        S.R18 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00052be8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00052bec JAL
        S.R1 = 0x52bf0
        S.pc = 0x634e4
        return
end
EsoDoom.AotBlockInsnCounts[0x52be4] = 3

EsoDoom.AotBlocks[0x52be8] = function(S)
        -- 0x00052be8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00052bec JAL
        S.R1 = 0x52bf0
        S.pc = 0x634e4
        return
end
EsoDoom.AotBlockInsnCounts[0x52be8] = 2

EsoDoom.AotBlocks[0x52bf0] = function(S)
        -- 0x00052bf0 LW
        S.R15 = S.mem[(S.R8 + (36))] or 0
        -- 0x00052bf4 LW
        S.R11 = S.mem[(S.R8 + (28))] or 0
        -- 0x00052bf8 SUB
        S.R13 = BitAnd((S.R18 - S.R10), 0xFFFFFFFF)
        -- 0x00052bfc ADDI
        S.R12 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00052c00 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00052c04 JALR
        do local t = S.R15 + (0); S.R1 = 0x52c08; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52bf0] = 6

EsoDoom.AotBlocks[0x52c10] = function(S)
        -- 0x00052c10 LW
        S.R15 = S.mem[(S.R20 + (8))] or 0
        -- 0x00052c14 SUB
        S.R19 = BitAnd((S.R19 - S.R18), 0xFFFFFFFF)
        -- 0x00052c18 SUB
        S.R15 = BitAnd((S.R15 - S.R18), 0xFFFFFFFF)
        -- 0x00052c1c SW
        S.mem[(S.R20 + (8))] = S.R15
        -- 0x00052c20 BEQ
        if S.R15 == S.R0 then S.pc = 0x52d0c else S.pc = 0x52c24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52c10] = 5

EsoDoom.AotBlocks[0x52c24] = function(S)
        -- 0x00052c24 LH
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
        -- 0x00052c28 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x00052c2c ADD
        S.R22 = BitAnd((S.R22 + S.R18), 0xFFFFFFFF)
        -- 0x00052c30 JAL
        S.pc = 0x529a0
        return
end
EsoDoom.AotBlockInsnCounts[0x52c24] = 4

EsoDoom.AotBlocks[0x52c34] = function(S)
        -- 0x00052c34 BGEU
        if S.R19 >= S.R18 then S.pc = 0x52c3c else S.pc = 0x52c38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52c34] = 1

EsoDoom.AotBlocks[0x52c38] = function(S)
        -- 0x00052c38 ADDI
        S.R18 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00052c3c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00052c40 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00052c44 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00052c48 JAL
        S.R1 = 0x52c4c
        S.pc = 0x547a0
        return
end
EsoDoom.AotBlockInsnCounts[0x52c38] = 5

EsoDoom.AotBlocks[0x52c3c] = function(S)
        -- 0x00052c3c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00052c40 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00052c44 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00052c48 JAL
        S.R1 = 0x52c4c
        S.pc = 0x547a0
        return
end
EsoDoom.AotBlockInsnCounts[0x52c3c] = 4

EsoDoom.AotBlocks[0x52c4c] = function(S)
        -- 0x00052c4c LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x00052c50 LW
        S.R14 = S.mem[(S.R8 + (8))] or 0
        -- 0x00052c54 ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x00052c58 SUB
        S.R14 = BitAnd((S.R14 - S.R18), 0xFFFFFFFF)
        -- 0x00052c5c SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x00052c60 SW
        S.mem[(S.R8 + (8))] = S.R14
        -- 0x00052c64 BNE
        if S.R14 ~= S.R0 then S.pc = 0x52c10 else S.pc = 0x52c68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52c4c] = 7

EsoDoom.AotBlocks[0x52c68] = function(S)
        -- 0x00052c68 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00052c6c ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00052c70 JAL
        S.R1 = 0x52c74
        S.pc = 0x51d90
        return
end
EsoDoom.AotBlockInsnCounts[0x52c68] = 3

EsoDoom.AotBlocks[0x52c74] = function(S)
        -- 0x00052c74 BEQ
        if S.R10 == S.R0 then S.pc = 0x52c10 else S.pc = 0x52c78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52c74] = 1

EsoDoom.AotBlocks[0x52c78] = function(S)
        -- 0x00052c78 JAL
        S.pc = 0x52ba0
        return
end
EsoDoom.AotBlockInsnCounts[0x52c78] = 1

EsoDoom.AotBlocks[0x52c7c] = function(S)
        -- 0x00052c7c ADDI
        S.R18 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00052c80 ADDI
        S.R23 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00052c84 JAL
        S.pc = 0x52a58
        return
end
EsoDoom.AotBlockInsnCounts[0x52c7c] = 3

EsoDoom.AotBlocks[0x52c88] = function(S)
        -- 0x00052c88 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00052c8c ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00052c90 JAL
        S.R1 = 0x52c94
        S.pc = 0x51d90
        return
end
EsoDoom.AotBlockInsnCounts[0x52c88] = 3

EsoDoom.AotBlocks[0x52c94] = function(S)
        -- 0x00052c94 BEQ
        if S.R10 == S.R0 then S.pc = 0x52b28 else S.pc = 0x52c98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52c94] = 1

EsoDoom.AotBlocks[0x52c98] = function(S)
        -- 0x00052c98 JAL
        S.pc = 0x52ba0
        return
end
EsoDoom.AotBlockInsnCounts[0x52c98] = 1

EsoDoom.AotBlocks[0x52c9c] = function(S)
        -- 0x00052c9c ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00052ca0 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00052ca4 JAL
        S.R1 = 0x52ca8
        S.pc = 0x547a0
        return
end
EsoDoom.AotBlockInsnCounts[0x52c9c] = 3

EsoDoom.AotBlocks[0x52ca8] = function(S)
        -- 0x00052ca8 LW
        S.R14 = S.mem[(S.R8 + (8))] or 0
        -- 0x00052cac LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x00052cb0 ADDI
        S.R18 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00052cb4 SUB
        S.R14 = BitAnd((S.R14 - S.R19), 0xFFFFFFFF)
        -- 0x00052cb8 ADD
        S.R15 = BitAnd((S.R15 + S.R19), 0xFFFFFFFF)
        -- 0x00052cbc SW
        S.mem[(S.R8 + (8))] = S.R14
        -- 0x00052cc0 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x00052cc4 JAL
        S.pc = 0x52b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x52ca8] = 8

EsoDoom.AotBlocks[0x52cc8] = function(S)
        -- 0x00052cc8 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00052ccc JAL
        S.R1 = 0x52cd0
        S.pc = 0x4c5ac
        return
end
EsoDoom.AotBlockInsnCounts[0x52cc8] = 2

EsoDoom.AotBlocks[0x52cd0] = function(S)
        -- 0x00052cd0 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00052cd4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x52a38 else S.pc = 0x52cd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52cd0] = 2

EsoDoom.AotBlocks[0x52cd8] = function(S)
        -- 0x00052cd8 LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x00052cdc ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00052ce0 JAL
        S.R1 = 0x52ce4
        S.pc = 0x56678
        return
end
EsoDoom.AotBlockInsnCounts[0x52cd8] = 3

EsoDoom.AotBlocks[0x52ce4] = function(S)
        -- 0x00052ce4 LHU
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
        -- 0x00052ce8 ADDI
        S.R14 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x00052cec LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00052cf0 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x00052cf4 SW
        S.mem[(S.R21 + (0))] = S.R14
        -- 0x00052cf8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xffffff7f)
        -- 0x00052cfc JAL
        S.pc = 0x52bac
        return
end
EsoDoom.AotBlockInsnCounts[0x52ce4] = 7

EsoDoom.AotBlocks[0x52d00] = function(S)
        -- 0x00052d00 ADDI
        S.R15 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x00052d04 ADDI
        S.R23 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00052d08 JAL
        S.pc = 0x52ad4
        return
end
EsoDoom.AotBlockInsnCounts[0x52d00] = 3

EsoDoom.AotBlocks[0x52d0c] = function(S)
        -- 0x00052d0c LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00052d10 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x00052d14 JAL
        S.pc = 0x52920
        return
end
EsoDoom.AotBlockInsnCounts[0x52d0c] = 3

EsoDoom.AotBlocks[0x52d20] = function(S)
        -- 0x00052d20 ADDI
        S.R15 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x00052d24 SW
        S.mem[(S.R21 + (0))] = S.R15
        -- 0x00052d28 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00052d2c LH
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
        -- 0x00052d30 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x00052d34 JAL
        S.pc = 0x52bac
        return
end
EsoDoom.AotBlockInsnCounts[0x52d20] = 6

EsoDoom.AotBlocks[0x52d38] = function(S)
        -- 0x00052d38 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00052d3c SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00052d40 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00052d44 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00052d48 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00052d4c SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00052d50 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x00052d54 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00052d58 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00052d5c SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00052d60 ADDI
        S.R21 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00052d64 ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00052d68 ADDI
        S.R23 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00052d6c ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00052d70 ADDI
        S.R19 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00052d74 ADDI
        S.R18 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00052d78 LW
        S.R9 = S.mem[(S.R21 + (4))] or 0
        -- 0x00052d7c ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x00052d80 BLT
        do local a = S.R9; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x52db4 else S.pc = 0x52d84 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52d38] = 19

EsoDoom.AotBlocks[0x52d78] = function(S)
        -- 0x00052d78 LW
        S.R9 = S.mem[(S.R21 + (4))] or 0
        -- 0x00052d7c ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x00052d80 BLT
        do local a = S.R9; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x52db4 else S.pc = 0x52d84 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52d78] = 3

EsoDoom.AotBlocks[0x52d84] = function(S)
        -- 0x00052d84 LW
        S.R8 = S.mem[(S.R21 + (8))] or 0
        -- 0x00052d88 LHU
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
        -- 0x00052d8c BGEU
        if S.R19 >= S.R15 then S.pc = 0x52da8 else S.pc = 0x52d90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52d84] = 3

EsoDoom.AotBlocks[0x52d88] = function(S)
        -- 0x00052d88 LHU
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
        -- 0x00052d8c BGEU
        if S.R19 >= S.R15 then S.pc = 0x52da8 else S.pc = 0x52d90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52d88] = 2

EsoDoom.AotBlocks[0x52d90] = function(S)
        -- 0x00052d90 LH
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
        -- 0x00052d94 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00052d98 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00052d9c BEQ
        if S.R15 == S.R18 then S.pc = 0x52da8 else S.pc = 0x52da0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52d90] = 4

EsoDoom.AotBlocks[0x52da0] = function(S)
        -- 0x00052da0 JALR
        do local t = S.R23 + (0); S.R1 = 0x52da4; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52da0] = 1

EsoDoom.AotBlocks[0x52da8] = function(S)
        -- 0x00052da8 ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x00052dac ADDI
        S.R8 = BitAnd((S.R8 + (104)), 0xFFFFFFFF)
        -- 0x00052db0 BNE
        if S.R9 ~= S.R18 then S.pc = 0x52d88 else S.pc = 0x52db4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52da8] = 3

EsoDoom.AotBlocks[0x52db4] = function(S)
        -- 0x00052db4 LW
        S.R21 = S.mem[(S.R21 + (0))] or 0
        -- 0x00052db8 BNE
        if S.R21 ~= S.R0 then S.pc = 0x52d78 else S.pc = 0x52dbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x52db4] = 2

EsoDoom.AotBlocks[0x52dbc] = function(S)
        -- 0x00052dbc LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00052dc0 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00052dc4 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00052dc8 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00052dcc LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00052dd0 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00052dd4 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00052dd8 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00052ddc ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00052de0 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00052de4 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00052de8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52dbc] = 12

EsoDoom.AotBlocks[0x52dec] = function(S)
        -- 0x00052dec ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x00052df0 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x00052df4 SW
        S.mem[(S.R2 + (28))] = S.R11
        -- 0x00052df8 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00052dfc ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00052e00 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00052e04 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x00052e08 SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x00052e0c SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x00052e10 ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00052e14 ADDI
        S.R19 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00052e18 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x00052e1c ADDI
        S.R18 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00052e20 JAL
        S.R1 = 0x52e24
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x52dec] = 14

EsoDoom.AotBlocks[0x52e24] = function(S)
        -- 0x00052e24 ADDI
        S.R14 = BitAnd((S.R2 + (28)), 0xFFFFFFFF)
        -- 0x00052e28 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00052e2c SW
        S.mem[(S.R2 + (32))] = S.R10
        -- 0x00052e30 SW
        S.mem[(S.R2 + (44))] = S.R10
        -- 0x00052e34 SW
        S.mem[(S.R2 + (36))] = S.R14
        -- 0x00052e38 SW
        S.mem[(S.R2 + (40))] = S.R15
        -- 0x00052e3c ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00052e40 BEQ
        if S.R9 == S.R0 then S.pc = 0x52e4c else S.pc = 0x52e44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52e24] = 8

EsoDoom.AotBlocks[0x52e44] = function(S)
        -- 0x00052e44 LW
        S.R15 = S.mem[(S.R9 + (52))] or 0
        -- 0x00052e48 BEQ
        if S.R15 == S.R0 then S.pc = 0x52fb0 else S.pc = 0x52e4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x52e44] = 2

EsoDoom.AotBlocks[0x52e4c] = function(S)
        -- 0x00052e4c LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x00052e50 LH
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
        -- 0x00052e54 ANDI
        S.R12 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00052e58 BEQ
        if S.R12 == S.R0 then S.pc = 0x52ebc else S.pc = 0x52e5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x52e4c] = 4

EsoDoom.AotBlocks[0x52e5c] = function(S)
        -- 0x00052e5c SLLI
        S.R12 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x00052e60 BLT
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x52f44 else S.pc = 0x52e64 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52e5c] = 2

EsoDoom.AotBlocks[0x52e64] = function(S)
        -- 0x00052e64 LUI
        S.R12 = 0xffffe000
        -- 0x00052e68 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00052e6c LUI
        S.R11 = 0x2000
        -- 0x00052e70 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R12)
        -- 0x00052e74 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R11), 0xFFFFFFFF)
        -- 0x00052e78 SW
        S.mem[(S.R8 + (100))] = S.R15
        -- 0x00052e7c SH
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
        -- 0x00052e80 SLLI
        S.R14 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x00052e84 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x52ed4 else S.pc = 0x52e88 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52e64] = 9

EsoDoom.AotBlocks[0x52e80] = function(S)
        -- 0x00052e80 SLLI
        S.R14 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x00052e84 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x52ed4 else S.pc = 0x52e88 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52e80] = 2

EsoDoom.AotBlocks[0x52e88] = function(S)
        -- 0x00052e88 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00052e8c BNE
        if S.R15 ~= S.R0 then S.pc = 0x52e9c else S.pc = 0x52e90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52e88] = 2

EsoDoom.AotBlocks[0x52e90] = function(S)
        -- 0x00052e90 LHU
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
        -- 0x00052e94 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x00052e98 BEQ
        if S.R15 == S.R0 then S.pc = 0x52f74 else S.pc = 0x52e9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x52e90] = 3

EsoDoom.AotBlocks[0x52e9c] = function(S)
        -- 0x00052e9c LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00052ea0 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x00052ea4 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x00052ea8 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x00052eac LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x00052eb0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00052eb4 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00052eb8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52e9c] = 8

EsoDoom.AotBlocks[0x52ebc] = function(S)
        -- 0x00052ebc ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x200)
        -- 0x00052ec0 BEQ
        if S.R12 == S.R0 then S.pc = 0x52f50 else S.pc = 0x52ec4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52ebc] = 2

EsoDoom.AotBlocks[0x52ec4] = function(S)
        -- 0x00052ec4 SLLI
        S.R12 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x00052ec8 BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x52e64 else S.pc = 0x52ecc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52ec4] = 2

EsoDoom.AotBlocks[0x52ecc] = function(S)
        -- 0x00052ecc SLLI
        S.R14 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x00052ed0 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x52e90 else S.pc = 0x52ed4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52ecc] = 2

EsoDoom.AotBlocks[0x52ed4] = function(S)
        -- 0x00052ed4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00052ed8 ADDI
        S.R12 = BitAnd((S.R2 + (36)), 0xFFFFFFFF)
        -- 0x00052edc ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00052ee0 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00052ee4 JAL
        S.R1 = 0x52ee8
        S.pc = 0x52874
        return
end
EsoDoom.AotBlockInsnCounts[0x52ed4] = 5

EsoDoom.AotBlocks[0x52ee8] = function(S)
        -- 0x00052ee8 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x00052eec LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00052ef0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00052ef4 BEQ
        if S.R10 == S.R0 then S.pc = 0x52f80 else S.pc = 0x52ef8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52ee8] = 4

EsoDoom.AotBlocks[0x52ef8] = function(S)
        -- 0x00052ef8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x52f18 else S.pc = 0x52efc end
        return
end
EsoDoom.AotBlockInsnCounts[0x52ef8] = 1

EsoDoom.AotBlocks[0x52efc] = function(S)
        -- 0x00052efc LHU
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
        -- 0x00052f00 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x00052f04 BNE
        if S.R15 ~= S.R0 then S.pc = 0x52f18 else S.pc = 0x52f08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52efc] = 3

EsoDoom.AotBlocks[0x52f08] = function(S)
        -- 0x00052f08 LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x00052f0c SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00052f10 JAL
        S.R1 = 0x52f14
        S.pc = 0x54788
        return
end
EsoDoom.AotBlockInsnCounts[0x52f08] = 3

EsoDoom.AotBlocks[0x52f14] = function(S)
        -- 0x00052f14 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00052f18 LW
        S.R10 = S.mem[(S.R2 + (44))] or 0
        -- 0x00052f1c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00052f20 SUB
        S.R10 = BitAnd((S.R13 - S.R10), 0xFFFFFFFF)
        -- 0x00052f24 JAL
        S.R1 = 0x52f28
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x52f14] = 5

EsoDoom.AotBlocks[0x52f18] = function(S)
        -- 0x00052f18 LW
        S.R10 = S.mem[(S.R2 + (44))] or 0
        -- 0x00052f1c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00052f20 SUB
        S.R10 = BitAnd((S.R13 - S.R10), 0xFFFFFFFF)
        -- 0x00052f24 JAL
        S.R1 = 0x52f28
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x52f18] = 4

EsoDoom.AotBlocks[0x52f28] = function(S)
        -- 0x00052f28 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00052f2c LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x00052f30 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x00052f34 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x00052f38 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x00052f3c ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00052f40 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52f28] = 7

EsoDoom.AotBlocks[0x52f44] = function(S)
        -- 0x00052f44 SLLI
        S.R14 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x00052f48 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x52e9c else S.pc = 0x52f4c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52f44] = 2

EsoDoom.AotBlocks[0x52f4c] = function(S)
        -- 0x00052f4c JAL
        S.pc = 0x52ed4
        return
end
EsoDoom.AotBlockInsnCounts[0x52f4c] = 1

EsoDoom.AotBlocks[0x52f50] = function(S)
        -- 0x00052f50 LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x00052f54 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00052f58 JAL
        S.R1 = 0x52f5c
        S.pc = 0x54784
        return
end
EsoDoom.AotBlockInsnCounts[0x52f50] = 3

EsoDoom.AotBlocks[0x52f5c] = function(S)
        -- 0x00052f5c LH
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
        -- 0x00052f60 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x00052f64 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00052f68 SLLI
        S.R12 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x00052f6c BLT
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x52e80 else S.pc = 0x52f70 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52f5c] = 5

EsoDoom.AotBlocks[0x52f70] = function(S)
        -- 0x00052f70 JAL
        S.pc = 0x52e64
        return
end
EsoDoom.AotBlockInsnCounts[0x52f70] = 1

EsoDoom.AotBlocks[0x52f74] = function(S)
        -- 0x00052f74 LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x00052f78 JAL
        S.R1 = 0x52f7c
        S.pc = 0x54788
        return
end
EsoDoom.AotBlockInsnCounts[0x52f74] = 2

EsoDoom.AotBlocks[0x52f7c] = function(S)
        -- 0x00052f7c JAL
        S.pc = 0x52e9c
        return
end
EsoDoom.AotBlockInsnCounts[0x52f7c] = 1

EsoDoom.AotBlocks[0x52f80] = function(S)
        -- 0x00052f80 BNE
        if S.R15 ~= S.R0 then S.pc = 0x52f90 else S.pc = 0x52f84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52f80] = 1

EsoDoom.AotBlocks[0x52f84] = function(S)
        -- 0x00052f84 LHU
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
        -- 0x00052f88 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x00052f8c BEQ
        if S.R15 == S.R0 then S.pc = 0x52fc4 else S.pc = 0x52f90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52f84] = 3

EsoDoom.AotBlocks[0x52f90] = function(S)
        -- 0x00052f90 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00052f94 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00052f98 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x00052f9c LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x00052fa0 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x00052fa4 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x00052fa8 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00052fac JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52f90] = 8

EsoDoom.AotBlocks[0x52f94] = function(S)
        -- 0x00052f94 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00052f98 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x00052f9c LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x00052fa0 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x00052fa4 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x00052fa8 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00052fac JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52f94] = 7

EsoDoom.AotBlocks[0x52fb0] = function(S)
        -- 0x00052fb0 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00052fb4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00052fb8 JAL
        S.R1 = 0x52fbc
        S.pc = 0x522a0
        return
end
EsoDoom.AotBlockInsnCounts[0x52fb0] = 3

EsoDoom.AotBlocks[0x52fbc] = function(S)
        -- 0x00052fbc LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00052fc0 JAL
        S.pc = 0x52e4c
        return
end
EsoDoom.AotBlockInsnCounts[0x52fbc] = 2

EsoDoom.AotBlocks[0x52fc4] = function(S)
        -- 0x00052fc4 LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x00052fc8 JAL
        S.R1 = 0x52fcc
        S.pc = 0x54788
        return
end
EsoDoom.AotBlockInsnCounts[0x52fc4] = 2

EsoDoom.AotBlocks[0x52fcc] = function(S)
        -- 0x00052fcc ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00052fd0 JAL
        S.pc = 0x52f94
        return
end
EsoDoom.AotBlockInsnCounts[0x52fcc] = 2

EsoDoom.AotBlocks[0x52fd4] = function(S)
        -- 0x00052fd4 ADDI
        S.R17 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00052fd8 LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00052fdc ADDI
        S.R14 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00052fe0 ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00052fe4 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00052fe8 ADDI
        S.R11 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00052fec JAL
        S.pc = 0x52dec
        return
end
EsoDoom.AotBlockInsnCounts[0x52fd4] = 7

EsoDoom.AotBlocks[0x52ff0] = function(S)
        -- 0x00052ff0 LW
        S.R6 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00052ff4 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x00052ff8 SW
        S.mem[(S.R2 + (40))] = S.R12
        -- 0x00052ffc SW
        S.mem[(S.R2 + (44))] = S.R13
        -- 0x00053000 SW
        S.mem[(S.R2 + (36))] = S.R11
        -- 0x00053004 SW
        S.mem[(S.R2 + (48))] = S.R14
        -- 0x00053008 SW
        S.mem[(S.R2 + (52))] = S.R15
        -- 0x0005300c SW
        S.mem[(S.R2 + (56))] = S.R16
        -- 0x00053010 SW
        S.mem[(S.R2 + (60))] = S.R17
        -- 0x00053014 LW
        S.R11 = S.mem[(S.R6 + (8))] or 0
        -- 0x00053018 ADDI
        S.R13 = BitAnd((S.R2 + (36)), 0xFFFFFFFF)
        -- 0x0005301c ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00053020 ADDI
        S.R10 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x00053024 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00053028 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x0005302c JAL
        S.R1 = 0x53030
        S.pc = 0x4e600
        return
end
EsoDoom.AotBlockInsnCounts[0x52ff0] = 16

EsoDoom.AotBlocks[0x53030] = function(S)
        -- 0x00053030 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00053034 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00053038 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53030] = 3

EsoDoom.AotBlocks[0x5303c] = function(S)
        -- 0x0005303c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00053040 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00053044 LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x00053048 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005304c JAL
        S.pc = 0x5ddb4
        return
end
EsoDoom.AotBlockInsnCounts[0x5303c] = 5

EsoDoom.AotBlocks[0x53050] = function(S)
        -- 0x00053050 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00053054 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00053058 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005305c ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00053060 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00053064 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00053068 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005306c JAL
        S.R1 = 0x53070
        S.pc = 0x54acc
        return
end
EsoDoom.AotBlockInsnCounts[0x53050] = 8

EsoDoom.AotBlocks[0x53070] = function(S)
        -- 0x00053070 LW
        S.R15 = S.mem[(S.R9 + (52))] or 0
        -- 0x00053074 ADDI
        S.R16 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00053078 AUIPC
        S.R11 = 0x64078
        -- 0x0005307c ADDI
        S.R11 = BitAnd((S.R11 + (1076)), 0xFFFFFFFF)
        -- 0x00053080 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00053084 ADDI
        S.R13 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00053088 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0005308c SW
        S.mem[(S.R2 + (16))] = S.R8
        -- 0x00053090 SW
        S.mem[(S.R2 + (20))] = S.R10
        -- 0x00053094 SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x00053098 SW
        S.mem[(S.R2 + (24))] = S.R11
        -- 0x0005309c SW
        S.mem[(S.R2 + (28))] = S.R12
        -- 0x000530a0 SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x000530a4 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x000530a8 LW
        S.R8 = S.mem[(S.R9 + (8))] or 0
        -- 0x000530ac BEQ
        if S.R15 == S.R0 then S.pc = 0x531a4 else S.pc = 0x530b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53070] = 16

EsoDoom.AotBlocks[0x530b0] = function(S)
        -- 0x000530b0 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x000530b4 LH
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
        -- 0x000530b8 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x000530bc BEQ
        if S.R13 == S.R0 then S.pc = 0x53138 else S.pc = 0x530c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x530b0] = 4

EsoDoom.AotBlocks[0x530c0] = function(S)
        -- 0x000530c0 SLLI
        S.R13 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x000530c4 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x53158 else S.pc = 0x530c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x530c0] = 2

EsoDoom.AotBlocks[0x530c8] = function(S)
        -- 0x000530c8 LUI
        S.R13 = 0xffffe000
        -- 0x000530cc ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x000530d0 LUI
        S.R12 = 0x2000
        -- 0x000530d4 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R13)
        -- 0x000530d8 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x000530dc SW
        S.mem[(S.R8 + (100))] = S.R15
        -- 0x000530e0 SH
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
        -- 0x000530e4 SLLI
        S.R14 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x000530e8 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x531b0 else S.pc = 0x530ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x530c8] = 9

EsoDoom.AotBlocks[0x530e4] = function(S)
        -- 0x000530e4 SLLI
        S.R14 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x000530e8 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x531b0 else S.pc = 0x530ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x530e4] = 2

EsoDoom.AotBlocks[0x530ec] = function(S)
        -- 0x000530ec ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000530f0 ADDI
        S.R12 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x000530f4 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000530f8 JAL
        S.R1 = 0x530fc
        S.pc = 0x52874
        return
end
EsoDoom.AotBlockInsnCounts[0x530ec] = 4

EsoDoom.AotBlocks[0x530fc] = function(S)
        -- 0x000530fc SLTU
        S.R14 = (S.R0 < S.R10) and 1 or 0
        -- 0x00053100 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x00053104 SUB
        S.R14 = BitAnd((S.R0 - S.R14), 0xFFFFFFFF)
        -- 0x00053108 ORI
        S.R9 = BitAnd(EsoDoom.BitOr(S.R14, 0xa), 0xFFFFFFFF)
        -- 0x0005310c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00053110 BNE
        if S.R15 ~= S.R0 then S.pc = 0x53120 else S.pc = 0x53114 end
        return
end
EsoDoom.AotBlockInsnCounts[0x530fc] = 6

EsoDoom.AotBlocks[0x5310c] = function(S)
        -- 0x0005310c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00053110 BNE
        if S.R15 ~= S.R0 then S.pc = 0x53120 else S.pc = 0x53114 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5310c] = 2

EsoDoom.AotBlocks[0x53114] = function(S)
        -- 0x00053114 LHU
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
        -- 0x00053118 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x0005311c BEQ
        if S.R15 == S.R0 then S.pc = 0x53168 else S.pc = 0x53120 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53114] = 3

EsoDoom.AotBlocks[0x53120] = function(S)
        -- 0x00053120 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00053124 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00053128 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005312c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00053130 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00053134 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53120] = 6

EsoDoom.AotBlocks[0x53138] = function(S)
        -- 0x00053138 ANDI
        S.R13 = EsoDoom.BitAnd(S.R14, 0x200)
        -- 0x0005313c BEQ
        if S.R13 == S.R0 then S.pc = 0x53188 else S.pc = 0x53140 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53138] = 2

EsoDoom.AotBlocks[0x53140] = function(S)
        -- 0x00053140 SLLI
        S.R13 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x00053144 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x530c8 else S.pc = 0x53148 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x53140] = 2

EsoDoom.AotBlocks[0x53148] = function(S)
        -- 0x00053148 SLLI
        S.R14 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x0005314c BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x530ec else S.pc = 0x53150 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x53148] = 2

EsoDoom.AotBlocks[0x53150] = function(S)
        -- 0x00053150 ADDI
        S.R9 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00053154 JAL
        S.pc = 0x53114
        return
end
EsoDoom.AotBlockInsnCounts[0x53150] = 2

EsoDoom.AotBlocks[0x53158] = function(S)
        -- 0x00053158 SLLI
        S.R14 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x0005315c BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x530ec else S.pc = 0x53160 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x53158] = 2

EsoDoom.AotBlocks[0x53160] = function(S)
        -- 0x00053160 ADDI
        S.R9 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00053164 JAL
        S.pc = 0x53120
        return
end
EsoDoom.AotBlockInsnCounts[0x53160] = 2

EsoDoom.AotBlocks[0x53168] = function(S)
        -- 0x00053168 LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x0005316c JAL
        S.R1 = 0x53170
        S.pc = 0x54788
        return
end
EsoDoom.AotBlockInsnCounts[0x53168] = 2

EsoDoom.AotBlocks[0x53170] = function(S)
        -- 0x00053170 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00053174 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00053178 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005317c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00053180 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00053184 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53170] = 6

EsoDoom.AotBlocks[0x53188] = function(S)
        -- 0x00053188 LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x0005318c JAL
        S.R1 = 0x53190
        S.pc = 0x54784
        return
end
EsoDoom.AotBlockInsnCounts[0x53188] = 2

EsoDoom.AotBlocks[0x53190] = function(S)
        -- 0x00053190 LH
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
        -- 0x00053194 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x00053198 SLLI
        S.R13 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x0005319c BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x530e4 else S.pc = 0x531a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x53190] = 4

EsoDoom.AotBlocks[0x531a0] = function(S)
        -- 0x000531a0 JAL
        S.pc = 0x530c8
        return
end
EsoDoom.AotBlockInsnCounts[0x531a0] = 1

EsoDoom.AotBlocks[0x531a4] = function(S)
        -- 0x000531a4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000531a8 JAL
        S.R1 = 0x531ac
        S.pc = 0x522a0
        return
end
EsoDoom.AotBlockInsnCounts[0x531a4] = 2

EsoDoom.AotBlocks[0x531ac] = function(S)
        -- 0x000531ac JAL
        S.pc = 0x530b0
        return
end
EsoDoom.AotBlockInsnCounts[0x531ac] = 1

EsoDoom.AotBlocks[0x531b0] = function(S)
        -- 0x000531b0 ADDI
        S.R9 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000531b4 JAL
        S.pc = 0x5310c
        return
end
EsoDoom.AotBlockInsnCounts[0x531b0] = 2

EsoDoom.AotBlocks[0x531b8] = function(S)
        -- 0x000531b8 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000531bc LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000531c0 JAL
        S.pc = 0x53050
        return
end
EsoDoom.AotBlockInsnCounts[0x531b8] = 3

EsoDoom.AotBlocks[0x531c4] = function(S)
        -- 0x000531c4 LHU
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
        -- 0x000531c8 ADDI
        S.R14 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000531cc AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x000531d0 BEQ
        if S.R15 == S.R14 then S.pc = 0x531dc else S.pc = 0x531d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x531c4] = 4

EsoDoom.AotBlocks[0x531d4] = function(S)
        -- 0x000531d4 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000531d8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x531d4] = 2

EsoDoom.AotBlocks[0x531dc] = function(S)
        -- 0x000531dc LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000531e0 JAL
        S.pc = 0x51d90
        return
end
EsoDoom.AotBlockInsnCounts[0x531dc] = 2

EsoDoom.AotBlocks[0x531e4] = function(S)
        -- 0x000531e4 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000531e8 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x000531ec SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x000531f0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000531f4 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000531f8 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000531fc BEQ
        if S.R10 == S.R0 then S.pc = 0x53208 else S.pc = 0x53200 end
        return
end
EsoDoom.AotBlockInsnCounts[0x531e4] = 7

EsoDoom.AotBlocks[0x53200] = function(S)
        -- 0x00053200 LW
        S.R15 = S.mem[(S.R10 + (52))] or 0
        -- 0x00053204 BEQ
        if S.R15 == S.R0 then S.pc = 0x5333c else S.pc = 0x53208 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53200] = 2

EsoDoom.AotBlocks[0x53208] = function(S)
        -- 0x00053208 LH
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
        -- 0x0005320c SW
        S.mem[(S.R8 + (4))] = S.R0
        -- 0x00053210 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x20)
        -- 0x00053214 BNE
        if S.R14 ~= S.R0 then S.pc = 0x53354 else S.pc = 0x53218 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53208] = 4

EsoDoom.AotBlocks[0x53218] = function(S)
        -- 0x00053218 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x0005321c BNE
        if S.R14 ~= S.R0 then S.pc = 0x53288 else S.pc = 0x53220 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53218] = 2

EsoDoom.AotBlocks[0x53220] = function(S)
        -- 0x00053220 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x10)
        -- 0x00053224 BEQ
        if S.R14 == S.R0 then S.pc = 0x5335c else S.pc = 0x53228 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53220] = 2

EsoDoom.AotBlocks[0x53228] = function(S)
        -- 0x00053228 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x8)
        -- 0x0005322c BNE
        if S.R14 ~= S.R0 then S.pc = 0x53308 else S.pc = 0x53230 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53228] = 2

EsoDoom.AotBlocks[0x53230] = function(S)
        -- 0x00053230 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x4), 0xFFFFFFFF)
        -- 0x00053234 SH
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
        -- 0x00053238 LW
        S.R15 = S.mem[(S.R8 + (16))] or 0
        -- 0x0005323c BEQ
        if S.R15 == S.R0 then S.pc = 0x5332c else S.pc = 0x53240 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53230] = 4

EsoDoom.AotBlocks[0x53238] = function(S)
        -- 0x00053238 LW
        S.R15 = S.mem[(S.R8 + (16))] or 0
        -- 0x0005323c BEQ
        if S.R15 == S.R0 then S.pc = 0x5332c else S.pc = 0x53240 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53238] = 2

EsoDoom.AotBlocks[0x53240] = function(S)
        -- 0x00053240 LH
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
        -- 0x00053244 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x3)
        -- 0x00053248 BNE
        if S.R14 ~= S.R0 then S.pc = 0x532bc else S.pc = 0x5324c end
        return
end
EsoDoom.AotBlockInsnCounts[0x53240] = 3

EsoDoom.AotBlocks[0x5324c] = function(S)
        -- 0x0005324c LW
        S.R12 = S.mem[(S.R8 + (16))] or 0
        -- 0x00053250 LW
        S.R15 = S.mem[(S.R8 + (32))] or 0
        -- 0x00053254 LW
        S.R13 = S.mem[(S.R8 + (20))] or 0
        -- 0x00053258 LW
        S.R11 = S.mem[(S.R8 + (28))] or 0
        -- 0x0005325c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00053260 SW
        S.mem[(S.R8 + (0))] = S.R12
        -- 0x00053264 JALR
        do local t = S.R15 + (0); S.R1 = 0x53268; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5324c] = 7

EsoDoom.AotBlocks[0x53270] = function(S)
        -- 0x00053270 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00053274 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00053278 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0005327c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00053280 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00053284 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53270] = 6

EsoDoom.AotBlocks[0x53274] = function(S)
        -- 0x00053274 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00053278 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0005327c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00053280 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00053284 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53274] = 5

EsoDoom.AotBlocks[0x53280] = function(S)
        -- 0x00053280 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00053284 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53280] = 2

EsoDoom.AotBlocks[0x53288] = function(S)
        -- 0x00053288 LW
        S.R11 = S.mem[(S.R8 + (48))] or 0
        -- 0x0005328c BEQ
        if S.R11 == S.R0 then S.pc = 0x53238 else S.pc = 0x53290 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53288] = 2

EsoDoom.AotBlocks[0x53290] = function(S)
        -- 0x00053290 ADDI
        S.R15 = BitAnd((S.R8 + (64)), 0xFFFFFFFF)
        -- 0x00053294 BEQ
        if S.R11 == S.R15 then S.pc = 0x532a0 else S.pc = 0x53298 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53290] = 2

EsoDoom.AotBlocks[0x53298] = function(S)
        -- 0x00053298 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005329c JAL
        S.R1 = 0x532a0
        S.pc = 0x56678
        return
end
EsoDoom.AotBlockInsnCounts[0x53298] = 2

EsoDoom.AotBlocks[0x532a0] = function(S)
        -- 0x000532a0 LW
        S.R15 = S.mem[(S.R8 + (60))] or 0
        -- 0x000532a4 SW
        S.mem[(S.R8 + (48))] = S.R0
        -- 0x000532a8 SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x000532ac BEQ
        if S.R15 == S.R0 then S.pc = 0x53238 else S.pc = 0x532b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x532a0] = 4

EsoDoom.AotBlocks[0x532b0] = function(S)
        -- 0x000532b0 LW
        S.R15 = S.mem[(S.R8 + (56))] or 0
        -- 0x000532b4 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x000532b8 JAL
        S.pc = 0x53270
        return
end
EsoDoom.AotBlockInsnCounts[0x532b0] = 3

EsoDoom.AotBlocks[0x532bc] = function(S)
        -- 0x000532bc ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000532c0 SH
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
        -- 0x000532c4 AUIPC
        S.R12 = 0x4912c4
        -- 0x000532c8 ADDI
        S.R12 = BitAnd((S.R12 + (-240)), 0xFFFFFFFF)
        -- 0x000532cc AUIPC
        S.R11 = 0x532cc
        -- 0x000532d0 ADDI
        S.R11 = BitAnd((S.R11 + (-264)), 0xFFFFFFFF)
        -- 0x000532d4 AUIPC
        S.R10 = 0x4912d4
        -- 0x000532d8 ADDI
        S.R10 = BitAnd((S.R10 + (124)), 0xFFFFFFFF)
        -- 0x000532dc SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000532e0 JAL
        S.R1 = 0x532e4
        S.pc = 0x52d38
        return
end
EsoDoom.AotBlockInsnCounts[0x532bc] = 10

EsoDoom.AotBlocks[0x532e4] = function(S)
        -- 0x000532e4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000532e8 ADDI
        S.R14 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000532ec SH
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
        -- 0x000532f0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x9)
        -- 0x000532f4 BNE
        if S.R15 ~= S.R14 then S.pc = 0x5324c else S.pc = 0x532f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x532e4] = 5

EsoDoom.AotBlocks[0x532f8] = function(S)
        -- 0x000532f8 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000532fc ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00053300 JAL
        S.R1 = 0x53304
        S.pc = 0x51b34
        return
end
EsoDoom.AotBlockInsnCounts[0x532f8] = 3

EsoDoom.AotBlocks[0x53304] = function(S)
        -- 0x00053304 JAL
        S.pc = 0x5324c
        return
end
EsoDoom.AotBlockInsnCounts[0x53304] = 1

EsoDoom.AotBlocks[0x53308] = function(S)
        -- 0x00053308 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005330c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00053310 JAL
        S.R1 = 0x53314
        S.pc = 0x51d90
        return
end
EsoDoom.AotBlockInsnCounts[0x53308] = 3

EsoDoom.AotBlocks[0x53314] = function(S)
        -- 0x00053314 BNE
        if S.R10 ~= S.R0 then S.pc = 0x53354 else S.pc = 0x53318 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53314] = 1

EsoDoom.AotBlocks[0x53318] = function(S)
        -- 0x00053318 LHU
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
        -- 0x0005331c SW
        S.mem[(S.R8 + (8))] = S.R0
        -- 0x00053320 SW
        S.mem[(S.R8 + (24))] = S.R0
        -- 0x00053324 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffff7)
        -- 0x00053328 JAL
        S.pc = 0x53230
        return
end
EsoDoom.AotBlockInsnCounts[0x53318] = 5

EsoDoom.AotBlocks[0x5332c] = function(S)
        -- 0x0005332c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00053330 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00053334 JAL
        S.R1 = 0x53338
        S.pc = 0x5dc3c
        return
end
EsoDoom.AotBlockInsnCounts[0x5332c] = 3

EsoDoom.AotBlocks[0x53338] = function(S)
        -- 0x00053338 JAL
        S.pc = 0x53240
        return
end
EsoDoom.AotBlockInsnCounts[0x53338] = 1

EsoDoom.AotBlocks[0x5333c] = function(S)
        -- 0x0005333c JAL
        S.R1 = 0x53340
        S.pc = 0x522a0
        return
end
EsoDoom.AotBlockInsnCounts[0x5333c] = 1

EsoDoom.AotBlocks[0x53340] = function(S)
        -- 0x00053340 JAL
        S.pc = 0x53208
        return
end
EsoDoom.AotBlockInsnCounts[0x53340] = 1

EsoDoom.AotBlocks[0x53354] = function(S)
        -- 0x00053354 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00053358 JAL
        S.pc = 0x53274
        return
end
EsoDoom.AotBlockInsnCounts[0x53354] = 2

EsoDoom.AotBlocks[0x5335c] = function(S)
        -- 0x0005335c ADDI
        S.R14 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00053360 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x40), 0xFFFFFFFF)
        -- 0x00053364 SW
        S.mem[(S.R9 + (0))] = S.R14
        -- 0x00053368 SH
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
        -- 0x0005336c ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00053370 JAL
        S.pc = 0x53274
        return
end
EsoDoom.AotBlockInsnCounts[0x5335c] = 6

EsoDoom.AotBlocks[0x53388] = function(S)
        -- 0x00053388 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005338c LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00053390 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00053394 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00053398 JAL
        S.R1 = 0x5339c
        S.pc = 0x545d4
        return
end
EsoDoom.AotBlockInsnCounts[0x53388] = 5

EsoDoom.AotBlocks[0x5339c] = function(S)
        -- 0x0005339c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000533a0 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x000533a4 SLTIU
        S.R10 = (S.R10 < 0x1) and 1 or 0
        -- 0x000533a8 SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x000533ac ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000533b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5339c] = 6

EsoDoom.AotBlocks[0x533b4] = function(S)
        -- 0x000533b4 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000533b8 LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000533bc ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000533c0 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000533c4 JAL
        S.pc = 0x5453c
        return
end
EsoDoom.AotBlockInsnCounts[0x533b4] = 5

EsoDoom.AotBlocks[0x533c8] = function(S)
        -- 0x000533c8 ADDI
        S.R2 = BitAnd((S.R2 + (-160)), 0xFFFFFFFF)
        -- 0x000533cc SW
        S.mem[(S.R2 + (116))] = S.R9
        -- 0x000533d0 SW
        S.mem[(S.R2 + (124))] = S.R1
        -- 0x000533d4 SW
        S.mem[(S.R2 + (140))] = S.R13
        -- 0x000533d8 SW
        S.mem[(S.R2 + (144))] = S.R14
        -- 0x000533dc SW
        S.mem[(S.R2 + (148))] = S.R15
        -- 0x000533e0 SW
        S.mem[(S.R2 + (152))] = S.R16
        -- 0x000533e4 SW
        S.mem[(S.R2 + (156))] = S.R17
        -- 0x000533e8 LW
        S.R9 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000533ec BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x53484 else S.pc = 0x533f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x533c8] = 10

EsoDoom.AotBlocks[0x533f0] = function(S)
        -- 0x000533f0 SLTU
        S.R14 = (S.R0 < S.R11) and 1 or 0
        -- 0x000533f4 LUI
        S.R16 = 0xffff0000
        -- 0x000533f8 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000533fc SUB
        S.R14 = BitAnd((S.R11 - S.R14), 0xFFFFFFFF)
        -- 0x00053400 SW
        S.mem[(S.R2 + (120))] = S.R8
        -- 0x00053404 ADDI
        S.R13 = BitAnd((S.R2 + (140)), 0xFFFFFFFF)
        -- 0x00053408 ADDI
        S.R16 = BitAnd((S.R16 + (520)), 0xFFFFFFFF)
        -- 0x0005340c ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00053410 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00053414 ADDI
        S.R11 = BitAnd((S.R2 + (8)), 0xFFFFFFFF)
        -- 0x00053418 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x0005341c SW
        S.mem[(S.R2 + (24))] = S.R15
        -- 0x00053420 SW
        S.mem[(S.R2 + (108))] = S.R0
        -- 0x00053424 SW
        S.mem[(S.R2 + (16))] = S.R14
        -- 0x00053428 SW
        S.mem[(S.R2 + (28))] = S.R14
        -- 0x0005342c SW
        S.mem[(S.R2 + (20))] = S.R16
        -- 0x00053430 SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x00053434 JAL
        S.R1 = 0x53438
        S.pc = 0x589b8
        return
end
EsoDoom.AotBlockInsnCounts[0x533f0] = 18

EsoDoom.AotBlocks[0x53438] = function(S)
        -- 0x00053438 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005343c BLT
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x53474 else S.pc = 0x53440 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x53438] = 2

EsoDoom.AotBlocks[0x53440] = function(S)
        -- 0x00053440 BNE
        if S.R8 ~= S.R0 then S.pc = 0x53458 else S.pc = 0x53444 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53440] = 1

EsoDoom.AotBlocks[0x53444] = function(S)
        -- 0x00053444 LW
        S.R8 = S.mem[(S.R2 + (120))] or 0
        -- 0x00053448 LW
        S.R1 = S.mem[(S.R2 + (124))] or 0
        -- 0x0005344c LW
        S.R9 = S.mem[(S.R2 + (116))] or 0
        -- 0x00053450 ADDI
        S.R2 = BitAnd((S.R2 + (160)), 0xFFFFFFFF)
        -- 0x00053454 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53444] = 5

EsoDoom.AotBlocks[0x53448] = function(S)
        -- 0x00053448 LW
        S.R1 = S.mem[(S.R2 + (124))] or 0
        -- 0x0005344c LW
        S.R9 = S.mem[(S.R2 + (116))] or 0
        -- 0x00053450 ADDI
        S.R2 = BitAnd((S.R2 + (160)), 0xFFFFFFFF)
        -- 0x00053454 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53448] = 4

EsoDoom.AotBlocks[0x53458] = function(S)
        -- 0x00053458 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005345c SB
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
        -- 0x00053460 LW
        S.R8 = S.mem[(S.R2 + (120))] or 0
        -- 0x00053464 LW
        S.R1 = S.mem[(S.R2 + (124))] or 0
        -- 0x00053468 LW
        S.R9 = S.mem[(S.R2 + (116))] or 0
        -- 0x0005346c ADDI
        S.R2 = BitAnd((S.R2 + (160)), 0xFFFFFFFF)
        -- 0x00053470 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53458] = 7

EsoDoom.AotBlocks[0x53474] = function(S)
        -- 0x00053474 ADDI
        S.R15 = BitAnd((S.R0 + (139)), 0xFFFFFFFF)
        -- 0x00053478 SW
        S.mem[(S.R9 + (0))] = S.R15
        -- 0x0005347c BEQ
        if S.R8 == S.R0 then S.pc = 0x53444 else S.pc = 0x53480 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53474] = 3

EsoDoom.AotBlocks[0x53480] = function(S)
        -- 0x00053480 JAL
        S.pc = 0x53458
        return
end
EsoDoom.AotBlockInsnCounts[0x53480] = 1

EsoDoom.AotBlocks[0x53484] = function(S)
        -- 0x00053484 ADDI
        S.R15 = BitAnd((S.R0 + (139)), 0xFFFFFFFF)
        -- 0x00053488 SW
        S.mem[(S.R9 + (0))] = S.R15
        -- 0x0005348c ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00053490 JAL
        S.pc = 0x53448
        return
end
EsoDoom.AotBlockInsnCounts[0x53484] = 4

EsoDoom.AotBlocks[0x53494] = function(S)
        -- 0x00053494 ADDI
        S.R2 = BitAnd((S.R2 + (-176)), 0xFFFFFFFF)
        -- 0x00053498 ADDI
        S.R6 = BitAnd((S.R0 + (516)), 0xFFFFFFFF)
        -- 0x0005349c SW
        S.mem[(S.R2 + (140))] = S.R1
        -- 0x000534a0 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x000534a4 SW
        S.mem[(S.R2 + (152))] = S.R12
        -- 0x000534a8 SW
        S.mem[(S.R2 + (156))] = S.R13
        -- 0x000534ac SW
        S.mem[(S.R2 + (160))] = S.R14
        -- 0x000534b0 SW
        S.mem[(S.R2 + (164))] = S.R15
        -- 0x000534b4 SW
        S.mem[(S.R2 + (168))] = S.R16
        -- 0x000534b8 SW
        S.mem[(S.R2 + (172))] = S.R17
        -- 0x000534bc SH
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
        -- 0x000534c0 SW
        S.mem[(S.R2 + (124))] = S.R0
        -- 0x000534c4 SW
        S.mem[(S.R2 + (24))] = S.R10
        -- 0x000534c8 SW
        S.mem[(S.R2 + (40))] = S.R10
        -- 0x000534cc JAL
        S.R1 = 0x534d0
        S.pc = 0x54acc
        return
end
EsoDoom.AotBlockInsnCounts[0x53494] = 15

EsoDoom.AotBlocks[0x534d0] = function(S)
        -- 0x000534d0 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000534d4 LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x000534d8 LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000534dc ADDI
        S.R13 = BitAnd((S.R2 + (152)), 0xFFFFFFFF)
        -- 0x000534e0 AUIPC
        S.R16 = 0x534e0
        -- 0x000534e4 ADDI
        S.R16 = BitAnd((S.R16 + (152)), 0xFFFFFFFF)
        -- 0x000534e8 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000534ec ADDI
        S.R11 = BitAnd((S.R2 + (24)), 0xFFFFFFFF)
        -- 0x000534f0 SW
        S.mem[(S.R2 + (72))] = S.R0
        -- 0x000534f4 SW
        S.mem[(S.R2 + (92))] = S.R0
        -- 0x000534f8 SW
        S.mem[(S.R2 + (28))] = S.R15
        -- 0x000534fc SW
        S.mem[(S.R2 + (44))] = S.R15
        -- 0x00053500 SW
        S.mem[(S.R2 + (56))] = S.R16
        -- 0x00053504 SH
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
        -- 0x00053508 SW
        S.mem[(S.R2 + (20))] = S.R13
        -- 0x0005350c JAL
        S.R1 = 0x53510
        S.pc = 0x5ba38
        return
end
EsoDoom.AotBlockInsnCounts[0x534d0] = 16

EsoDoom.AotBlocks[0x53510] = function(S)
        -- 0x00053510 LW
        S.R1 = S.mem[(S.R2 + (140))] or 0
        -- 0x00053514 ADDI
        S.R2 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00053518 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53510] = 3

EsoDoom.AotBlocks[0x5351c] = function(S)
        -- 0x0005351c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00053520 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00053524 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00053528 LH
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
        -- 0x0005352c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00053530 JAL
        S.R1 = 0x53534
        S.pc = 0x544e0
        return
end
EsoDoom.AotBlockInsnCounts[0x5351c] = 6

EsoDoom.AotBlocks[0x53534] = function(S)
        -- 0x00053534 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x53554 else S.pc = 0x53538 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x53534] = 1

EsoDoom.AotBlocks[0x53538] = function(S)
        -- 0x00053538 LW
        S.R15 = S.mem[(S.R8 + (80))] or 0
        -- 0x0005353c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00053540 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00053544 SW
        S.mem[(S.R8 + (80))] = S.R15
        -- 0x00053548 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005354c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00053550 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53538] = 7

EsoDoom.AotBlocks[0x53554] = function(S)
        -- 0x00053554 LHU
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
        -- 0x00053558 LUI
        S.R14 = 0xfffff000
        -- 0x0005355c ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00053560 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x00053564 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00053568 SH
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
        -- 0x0005356c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00053570 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00053574 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53554] = 9

EsoDoom.AotBlocks[0x53578] = function(S)
        -- 0x00053578 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005357c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53578] = 2

EsoDoom.AotBlocks[0x53580] = function(S)
        -- 0x00053580 LH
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
        -- 0x00053584 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00053588 ADDI
        S.R6 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0005358c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00053590 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x100)
        -- 0x00053594 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00053598 ADDI
        S.R17 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005359c ADDI
        S.R16 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000535a0 BNE
        if S.R13 ~= S.R0 then S.pc = 0x535d0 else S.pc = 0x535a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53580] = 9

EsoDoom.AotBlocks[0x535a4] = function(S)
        -- 0x000535a4 LUI
        S.R13 = 0xfffff000
        -- 0x000535a8 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x000535ac LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000535b0 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R13)
        -- 0x000535b4 LH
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
        -- 0x000535b8 SH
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
        -- 0x000535bc ADDI
        S.R13 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x000535c0 ADDI
        S.R12 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x000535c4 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x000535c8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000535cc JAL
        S.pc = 0x54624
        return
end
EsoDoom.AotBlockInsnCounts[0x535a4] = 11

EsoDoom.AotBlocks[0x535d0] = function(S)
        -- 0x000535d0 LH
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
        -- 0x000535d4 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x000535d8 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000535dc ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000535e0 SW
        S.mem[(S.R2 + (12))] = S.R6
        -- 0x000535e4 SW
        S.mem[(S.R2 + (0))] = S.R14
        -- 0x000535e8 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x000535ec JAL
        S.R1 = 0x535f0
        S.pc = 0x54428
        return
end
EsoDoom.AotBlockInsnCounts[0x535d0] = 8

EsoDoom.AotBlocks[0x535f0] = function(S)
        -- 0x000535f0 LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x000535f4 LW
        S.R6 = S.mem[(S.R2 + (12))] or 0
        -- 0x000535f8 LW
        S.R17 = S.mem[(S.R2 + (8))] or 0
        -- 0x000535fc LH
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
        -- 0x00053600 LW
        S.R16 = S.mem[(S.R2 + (4))] or 0
        -- 0x00053604 JAL
        S.pc = 0x535a4
        return
end
EsoDoom.AotBlockInsnCounts[0x535f0] = 6

EsoDoom.AotBlocks[0x53608] = function(S)
        -- 0x00053608 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0005360c SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00053610 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00053614 LH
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
        -- 0x00053618 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0005361c JAL
        S.R1 = 0x53620
        S.pc = 0x54428
        return
end
EsoDoom.AotBlockInsnCounts[0x53608] = 6

EsoDoom.AotBlocks[0x53620] = function(S)
        -- 0x00053620 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00053624 LH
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
        -- 0x00053628 BEQ
        if S.R10 == S.R14 then S.pc = 0x5364c else S.pc = 0x5362c end
        return
end
EsoDoom.AotBlockInsnCounts[0x53620] = 3

EsoDoom.AotBlocks[0x5362c] = function(S)
        -- 0x0005362c LUI
        S.R14 = 0x1000
        -- 0x00053630 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00053634 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00053638 SW
        S.mem[(S.R8 + (80))] = S.R10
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
        -- 0x0005364c ADDI
        S.R14 = BitAnd((S.R10 + (-2048)), 0xFFFFFFFF)
        -- 0x00053650 ADDI
        S.R14 = BitAnd((S.R14 + (-2048)), 0xFFFFFFFF)
        -- 0x00053654 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x00053658 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005365c SH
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
        -- 0x00053660 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00053664 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00053668 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5364c] = 8

EsoDoom.AotBlocks[0x5366c] = function(S)
        -- 0x0005366c LH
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
        -- 0x00053670 JAL
        S.pc = 0x54380
        return
end
EsoDoom.AotBlockInsnCounts[0x5366c] = 2

EsoDoom.AotBlocks[0x53674] = function(S)
        -- 0x00053674 ADDI
        S.R2 = BitAnd((S.R2 + (-128)), 0xFFFFFFFF)
        -- 0x00053678 SW
        S.mem[(S.R2 + (116))] = S.R9
        -- 0x0005367c SW
        S.mem[(S.R2 + (124))] = S.R1
        -- 0x00053680 LW
        S.R9 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00053684 BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x53714 else S.pc = 0x53688 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x53674] = 5

EsoDoom.AotBlocks[0x53688] = function(S)
        -- 0x00053688 SLTU
        S.R14 = (S.R0 < S.R11) and 1 or 0
        -- 0x0005368c LUI
        S.R16 = 0xffff0000
        -- 0x00053690 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00053694 SUB
        S.R14 = BitAnd((S.R11 - S.R14), 0xFFFFFFFF)
        -- 0x00053698 SW
        S.mem[(S.R2 + (120))] = S.R8
        -- 0x0005369c ADDI
        S.R16 = BitAnd((S.R16 + (520)), 0xFFFFFFFF)
        -- 0x000536a0 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000536a4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000536a8 ADDI
        S.R11 = BitAnd((S.R2 + (8)), 0xFFFFFFFF)
        -- 0x000536ac SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x000536b0 SW
        S.mem[(S.R2 + (24))] = S.R15
        -- 0x000536b4 SW
        S.mem[(S.R2 + (108))] = S.R0
        -- 0x000536b8 SW
        S.mem[(S.R2 + (16))] = S.R14
        -- 0x000536bc SW
        S.mem[(S.R2 + (28))] = S.R14
        -- 0x000536c0 SW
        S.mem[(S.R2 + (20))] = S.R16
        -- 0x000536c4 JAL
        S.R1 = 0x536c8
        S.pc = 0x589b8
        return
end
EsoDoom.AotBlockInsnCounts[0x53688] = 16

EsoDoom.AotBlocks[0x536c8] = function(S)
        -- 0x000536c8 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000536cc BLT
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x53704 else S.pc = 0x536d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x536c8] = 2

EsoDoom.AotBlocks[0x536d0] = function(S)
        -- 0x000536d0 BNE
        if S.R8 ~= S.R0 then S.pc = 0x536e8 else S.pc = 0x536d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x536d0] = 1

EsoDoom.AotBlocks[0x536d4] = function(S)
        -- 0x000536d4 LW
        S.R8 = S.mem[(S.R2 + (120))] or 0
        -- 0x000536d8 LW
        S.R1 = S.mem[(S.R2 + (124))] or 0
        -- 0x000536dc LW
        S.R9 = S.mem[(S.R2 + (116))] or 0
        -- 0x000536e0 ADDI
        S.R2 = BitAnd((S.R2 + (128)), 0xFFFFFFFF)
        -- 0x000536e4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x536d4] = 5

EsoDoom.AotBlocks[0x536d8] = function(S)
        -- 0x000536d8 LW
        S.R1 = S.mem[(S.R2 + (124))] or 0
        -- 0x000536dc LW
        S.R9 = S.mem[(S.R2 + (116))] or 0
        -- 0x000536e0 ADDI
        S.R2 = BitAnd((S.R2 + (128)), 0xFFFFFFFF)
        -- 0x000536e4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x536d8] = 4

EsoDoom.AotBlocks[0x536e8] = function(S)
        -- 0x000536e8 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x000536ec SB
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
        -- 0x000536f0 LW
        S.R8 = S.mem[(S.R2 + (120))] or 0
        -- 0x000536f4 LW
        S.R1 = S.mem[(S.R2 + (124))] or 0
        -- 0x000536f8 LW
        S.R9 = S.mem[(S.R2 + (116))] or 0
        -- 0x000536fc ADDI
        S.R2 = BitAnd((S.R2 + (128)), 0xFFFFFFFF)
        -- 0x00053700 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x536e8] = 7

EsoDoom.AotBlocks[0x53704] = function(S)
        -- 0x00053704 ADDI
        S.R15 = BitAnd((S.R0 + (139)), 0xFFFFFFFF)
        -- 0x00053708 SW
        S.mem[(S.R9 + (0))] = S.R15
        -- 0x0005370c BEQ
        if S.R8 == S.R0 then S.pc = 0x536d4 else S.pc = 0x53710 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53704] = 3

EsoDoom.AotBlocks[0x53710] = function(S)
        -- 0x00053710 JAL
        S.pc = 0x536e8
        return
end
EsoDoom.AotBlockInsnCounts[0x53710] = 1

EsoDoom.AotBlocks[0x53714] = function(S)
        -- 0x00053714 ADDI
        S.R15 = BitAnd((S.R0 + (139)), 0xFFFFFFFF)
        -- 0x00053718 SW
        S.mem[(S.R9 + (0))] = S.R15
        -- 0x0005371c ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00053720 JAL
        S.pc = 0x536d8
        return
end
EsoDoom.AotBlockInsnCounts[0x53714] = 4

EsoDoom.AotBlocks[0x53724] = function(S)
        -- 0x00053724 LW
        S.R14 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00053728 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0005372c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00053730 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00053734 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00053738 BEQ
        if S.R14 == S.R0 then S.pc = 0x53744 else S.pc = 0x5373c end
        return
end
EsoDoom.AotBlockInsnCounts[0x53724] = 6

EsoDoom.AotBlocks[0x5373c] = function(S)
        -- 0x0005373c LW
        S.R13 = S.mem[(S.R14 + (52))] or 0
        -- 0x00053740 BEQ
        if S.R13 == S.R0 then S.pc = 0x53854 else S.pc = 0x53744 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5373c] = 2

EsoDoom.AotBlocks[0x53744] = function(S)
        -- 0x00053744 LH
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
        -- 0x00053748 ANDI
        S.R13 = EsoDoom.BitAnd(S.R14, 0x8)
        -- 0x0005374c BEQ
        if S.R13 == S.R0 then S.pc = 0x53788 else S.pc = 0x53750 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53744] = 3

EsoDoom.AotBlocks[0x53750] = function(S)
        -- 0x00053750 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00053754 BEQ
        if S.R13 == S.R0 then S.pc = 0x537a8 else S.pc = 0x53758 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53750] = 2

EsoDoom.AotBlocks[0x53758] = function(S)
        -- 0x00053758 LH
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
        -- 0x0005375c ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x00053760 BEQ
        if S.R12 == S.R0 then S.pc = 0x537dc else S.pc = 0x53764 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53758] = 3

EsoDoom.AotBlocks[0x53764] = function(S)
        -- 0x00053764 LW
        S.R12 = S.mem[(S.R15 + (20))] or 0
        -- 0x00053768 SW
        S.mem[(S.R15 + (8))] = S.R0
        -- 0x0005376c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00053770 SUB
        S.R12 = BitAnd((S.R0 - S.R12), 0xFFFFFFFF)
        -- 0x00053774 SW
        S.mem[(S.R15 + (24))] = S.R12
        -- 0x00053778 BEQ
        if S.R13 == S.R0 then S.pc = 0x537f8 else S.pc = 0x5377c end
        return
end
EsoDoom.AotBlockInsnCounts[0x53764] = 6

EsoDoom.AotBlocks[0x5377c] = function(S)
        -- 0x0005377c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00053780 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00053784 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5377c] = 3

EsoDoom.AotBlocks[0x53788] = function(S)
        -- 0x00053788 ANDI
        S.R13 = EsoDoom.BitAnd(S.R14, 0x10)
        -- 0x0005378c BEQ
        if S.R13 == S.R0 then S.pc = 0x53870 else S.pc = 0x53790 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53788] = 2

EsoDoom.AotBlocks[0x53790] = function(S)
        -- 0x00053790 ANDI
        S.R13 = EsoDoom.BitAnd(S.R14, 0x4)
        -- 0x00053794 BNE
        if S.R13 ~= S.R0 then S.pc = 0x53810 else S.pc = 0x53798 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53790] = 2

EsoDoom.AotBlocks[0x53798] = function(S)
        -- 0x00053798 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x0005379c ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, 0x8), 0xFFFFFFFF)
        -- 0x000537a0 SH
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
        -- 0x000537a4 BNE
        if S.R13 ~= S.R0 then S.pc = 0x53758 else S.pc = 0x537a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53798] = 4

EsoDoom.AotBlocks[0x5379c] = function(S)
        -- 0x0005379c ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, 0x8), 0xFFFFFFFF)
        -- 0x000537a0 SH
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
        -- 0x000537a4 BNE
        if S.R13 ~= S.R0 then S.pc = 0x53758 else S.pc = 0x537a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5379c] = 3

EsoDoom.AotBlocks[0x537a8] = function(S)
        -- 0x000537a8 LW
        S.R14 = S.mem[(S.R15 + (12))] or 0
        -- 0x000537ac ADDI
        S.R11 = BitAnd((S.R0 + (512)), 0xFFFFFFFF)
        -- 0x000537b0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x280)
        -- 0x000537b4 BEQ
        if S.R14 == S.R11 then S.pc = 0x53758 else S.pc = 0x537b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x537a8] = 4

EsoDoom.AotBlocks[0x537b8] = function(S)
        -- 0x000537b8 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000537bc ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000537c0 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x000537c4 JAL
        S.R1 = 0x537c8
        S.pc = 0x5dc3c
        return
end
EsoDoom.AotBlockInsnCounts[0x537b8] = 4

EsoDoom.AotBlocks[0x537c8] = function(S)
        -- 0x000537c8 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x000537cc LH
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
        -- 0x000537d0 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x000537d4 ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x000537d8 BNE
        if S.R12 ~= S.R0 then S.pc = 0x53764 else S.pc = 0x537dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x537c8] = 5

EsoDoom.AotBlocks[0x537dc] = function(S)
        -- 0x000537dc ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x2)
        -- 0x000537e0 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000537e4 BNE
        if S.R12 ~= S.R0 then S.pc = 0x537ec else S.pc = 0x537e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x537dc] = 3

EsoDoom.AotBlocks[0x537e8] = function(S)
        -- 0x000537e8 LW
        S.R11 = S.mem[(S.R15 + (20))] or 0
        -- 0x000537ec SW
        S.mem[(S.R15 + (8))] = S.R11
        -- 0x000537f0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000537f4 BNE
        if S.R13 ~= S.R0 then S.pc = 0x5377c else S.pc = 0x537f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x537e8] = 4

EsoDoom.AotBlocks[0x537ec] = function(S)
        -- 0x000537ec SW
        S.mem[(S.R15 + (8))] = S.R11
        -- 0x000537f0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000537f4 BNE
        if S.R13 ~= S.R0 then S.pc = 0x5377c else S.pc = 0x537f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x537ec] = 3

EsoDoom.AotBlocks[0x537f8] = function(S)
        -- 0x000537f8 ANDI
        S.R13 = EsoDoom.BitAnd(S.R14, 0x80)
        -- 0x000537fc BEQ
        if S.R13 == S.R0 then S.pc = 0x5377c else S.pc = 0x53800 end
        return
end
EsoDoom.AotBlockInsnCounts[0x537f8] = 2

EsoDoom.AotBlocks[0x53800] = function(S)
        -- 0x00053800 ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, 0x40), 0xFFFFFFFF)
        -- 0x00053804 SH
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
        -- 0x00053808 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005380c JAL
        S.pc = 0x5377c
        return
end
EsoDoom.AotBlockInsnCounts[0x53800] = 4

EsoDoom.AotBlocks[0x53810] = function(S)
        -- 0x00053810 LW
        S.R11 = S.mem[(S.R15 + (48))] or 0
        -- 0x00053814 BEQ
        if S.R11 == S.R0 then S.pc = 0x53840 else S.pc = 0x53818 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53810] = 2

EsoDoom.AotBlocks[0x53818] = function(S)
        -- 0x00053818 ADDI
        S.R13 = BitAnd((S.R15 + (64)), 0xFFFFFFFF)
        -- 0x0005381c BEQ
        if S.R11 == S.R13 then S.pc = 0x5383c else S.pc = 0x53820 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53818] = 2

EsoDoom.AotBlocks[0x53820] = function(S)
        -- 0x00053820 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00053824 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00053828 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x0005382c JAL
        S.R1 = 0x53830
        S.pc = 0x56678
        return
end
EsoDoom.AotBlockInsnCounts[0x53820] = 4

EsoDoom.AotBlocks[0x53830] = function(S)
        -- 0x00053830 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00053834 LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x00053838 LH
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
        -- 0x0005383c SW
        S.mem[(S.R15 + (48))] = S.R0
        -- 0x00053840 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00053844 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xffffffdb)
        -- 0x00053848 SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x0005384c SW
        S.mem[(S.R15 + (0))] = S.R13
        -- 0x00053850 JAL
        S.pc = 0x5379c
        return
end
EsoDoom.AotBlockInsnCounts[0x53830] = 9

EsoDoom.AotBlocks[0x5383c] = function(S)
        -- 0x0005383c SW
        S.mem[(S.R15 + (48))] = S.R0
        -- 0x00053840 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00053844 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xffffffdb)
        -- 0x00053848 SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x0005384c SW
        S.mem[(S.R15 + (0))] = S.R13
        -- 0x00053850 JAL
        S.pc = 0x5379c
        return
end
EsoDoom.AotBlockInsnCounts[0x5383c] = 6

EsoDoom.AotBlocks[0x53840] = function(S)
        -- 0x00053840 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00053844 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xffffffdb)
        -- 0x00053848 SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x0005384c SW
        S.mem[(S.R15 + (0))] = S.R13
        -- 0x00053850 JAL
        S.pc = 0x5379c
        return
end
EsoDoom.AotBlockInsnCounts[0x53840] = 5

EsoDoom.AotBlocks[0x53854] = function(S)
        -- 0x00053854 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00053858 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005385c SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x00053860 JAL
        S.R1 = 0x53864
        S.pc = 0x522a0
        return
end
EsoDoom.AotBlockInsnCounts[0x53854] = 4

EsoDoom.AotBlocks[0x53864] = function(S)
        -- 0x00053864 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00053868 LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005386c JAL
        S.pc = 0x53744
        return
end
EsoDoom.AotBlockInsnCounts[0x53864] = 3

EsoDoom.AotBlocks[0x53870] = function(S)
        -- 0x00053870 ADDI
        S.R13 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00053874 ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, 0x40), 0xFFFFFFFF)
        -- 0x00053878 SW
        S.mem[(S.R12 + (0))] = S.R13
        -- 0x0005387c SH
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
        -- 0x00053880 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00053884 JAL
        S.pc = 0x5377c
        return
end
EsoDoom.AotBlockInsnCounts[0x53870] = 6

EsoDoom.AotBlocks[0x53888] = function(S)
        -- 0x00053888 ADDI
        S.R2 = BitAnd((S.R2 + (-144)), 0xFFFFFFFF)
        -- 0x0005388c SW
        S.mem[(S.R2 + (136))] = S.R8
        -- 0x00053890 SW
        S.mem[(S.R2 + (132))] = S.R9
        -- 0x00053894 SW
        S.mem[(S.R2 + (128))] = S.R18
        -- 0x00053898 SW
        S.mem[(S.R2 + (124))] = S.R19
        -- 0x0005389c SW
        S.mem[(S.R2 + (140))] = S.R1
        -- 0x000538a0 SW
        S.mem[(S.R2 + (120))] = S.R20
        -- 0x000538a4 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000538a8 ADDI
        S.R19 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000538ac ADDI
        S.R9 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000538b0 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000538b4 BEQ
        if S.R10 == S.R0 then S.pc = 0x538c0 else S.pc = 0x538b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53888] = 12

EsoDoom.AotBlocks[0x538b8] = function(S)
        -- 0x000538b8 LW
        S.R15 = S.mem[(S.R10 + (52))] or 0
        -- 0x000538bc BEQ
        if S.R15 == S.R0 then S.pc = 0x53cd8 else S.pc = 0x538c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x538b8] = 2

EsoDoom.AotBlocks[0x538c0] = function(S)
        -- 0x000538c0 LW
        S.R14 = S.mem[(S.R8 + (100))] or 0
        -- 0x000538c4 LH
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
        -- 0x000538c8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x000538cc BNE
        if S.R14 ~= S.R0 then S.pc = 0x538d8 else S.pc = 0x538d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x538c0] = 4

EsoDoom.AotBlocks[0x538d0] = function(S)
        -- 0x000538d0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x000538d4 BEQ
        if S.R14 == S.R0 then S.pc = 0x53b80 else S.pc = 0x538d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x538d0] = 2

EsoDoom.AotBlocks[0x538d8] = function(S)
        -- 0x000538d8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x108)
        -- 0x000538dc ADDI
        S.R14 = BitAnd((S.R0 + (264)), 0xFFFFFFFF)
        -- 0x000538e0 BEQ
        if S.R15 == S.R14 then S.pc = 0x53b98 else S.pc = 0x538e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x538d8] = 3

EsoDoom.AotBlocks[0x538e4] = function(S)
        -- 0x000538e4 LW
        S.R20 = S.mem[(S.R8 + (40))] or 0
        -- 0x000538e8 BEQ
        if S.R20 == S.R0 then S.pc = 0x53d74 else S.pc = 0x538ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x538e4] = 2

EsoDoom.AotBlocks[0x538ec] = function(S)
        -- 0x000538ec ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000538f0 BEQ
        if S.R9 == S.R15 then S.pc = 0x53a3c else S.pc = 0x538f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x538ec] = 2

EsoDoom.AotBlocks[0x538f4] = function(S)
        -- 0x000538f4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R9, 0xfffffffd)
        -- 0x000538f8 BEQ
        if S.R15 == S.R0 then S.pc = 0x53948 else S.pc = 0x538fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x538f4] = 2

EsoDoom.AotBlocks[0x538fc] = function(S)
        -- 0x000538fc ADDI
        S.R15 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x00053900 SW
        S.mem[(S.R18 + (0))] = S.R15
        -- 0x00053904 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x00053908 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0005390c BNE
        if S.R15 ~= S.R0 then S.pc = 0x53924 else S.pc = 0x53910 end
        return
end
EsoDoom.AotBlockInsnCounts[0x538fc] = 5

EsoDoom.AotBlocks[0x53910] = function(S)
        -- 0x00053910 LHU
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
        -- 0x00053914 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x00053918 BNE
        if S.R15 ~= S.R0 then S.pc = 0x53924 else S.pc = 0x5391c end
        return
end
EsoDoom.AotBlockInsnCounts[0x53910] = 3

EsoDoom.AotBlocks[0x5391c] = function(S)
        -- 0x0005391c LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x00053920 JAL
        S.R1 = 0x53924
        S.pc = 0x54788
        return
end
EsoDoom.AotBlockInsnCounts[0x5391c] = 2

EsoDoom.AotBlocks[0x53924] = function(S)
        -- 0x00053924 LW
        S.R1 = S.mem[(S.R2 + (140))] or 0
        -- 0x00053928 LW
        S.R8 = S.mem[(S.R2 + (136))] or 0
        -- 0x0005392c LW
        S.R9 = S.mem[(S.R2 + (132))] or 0
        -- 0x00053930 LW
        S.R18 = S.mem[(S.R2 + (128))] or 0
        -- 0x00053934 LW
        S.R19 = S.mem[(S.R2 + (124))] or 0
        -- 0x00053938 LW
        S.R20 = S.mem[(S.R2 + (120))] or 0
        -- 0x0005393c ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00053940 ADDI
        S.R2 = BitAnd((S.R2 + (144)), 0xFFFFFFFF)
        -- 0x00053944 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53924] = 9

EsoDoom.AotBlocks[0x53948] = function(S)
        -- 0x00053948 LW
        S.R13 = S.mem[(S.R8 + (16))] or 0
        -- 0x0005394c ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00053950 BEQ
        if S.R13 == S.R0 then S.pc = 0x53aac else S.pc = 0x53954 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53948] = 3

EsoDoom.AotBlocks[0x53954] = function(S)
        -- 0x00053954 LH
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
        -- 0x00053958 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R14, 1), 0xFFFFFFFF)
        -- 0x0005395c ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x40d)
        -- 0x00053960 BNE
        if S.R13 ~= S.R0 then S.pc = 0x53988 else S.pc = 0x53964 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53954] = 4

EsoDoom.AotBlocks[0x53964] = function(S)
        -- 0x00053964 ANDI
        S.R13 = EsoDoom.BitAnd(S.R14, 0x400)
        -- 0x00053968 BNE
        if S.R13 ~= S.R0 then S.pc = 0x53b1c else S.pc = 0x5396c end
        return
end
EsoDoom.AotBlockInsnCounts[0x53964] = 2

EsoDoom.AotBlocks[0x5396c] = function(S)
        -- 0x0005396c AUIPC
        S.R13 = 0x5396c
        -- 0x00053970 ADDI
        S.R13 = BitAnd((S.R13 + (-868)), 0xFFFFFFFF)
        -- 0x00053974 BEQ
        if S.R20 == S.R13 then S.pc = 0x53acc else S.pc = 0x53978 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5396c] = 3

EsoDoom.AotBlocks[0x53978] = function(S)
        -- 0x00053978 LUI
        S.R15 = 0x1000
        -- 0x0005397c ADDI
        S.R15 = BitAnd((S.R15 + (-2048)), 0xFFFFFFFF)
        -- 0x00053980 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00053984 SH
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
        -- 0x00053988 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005398c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00053990 JAL
        S.R1 = 0x53994
        S.pc = 0x51d90
        return
end
EsoDoom.AotBlockInsnCounts[0x53978] = 7

EsoDoom.AotBlocks[0x53988] = function(S)
        -- 0x00053988 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005398c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00053990 JAL
        S.R1 = 0x53994
        S.pc = 0x51d90
        return
end
EsoDoom.AotBlockInsnCounts[0x53988] = 3

EsoDoom.AotBlocks[0x53994] = function(S)
        -- 0x00053994 BNE
        if S.R10 ~= S.R0 then S.pc = 0x53d64 else S.pc = 0x53998 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53994] = 1

EsoDoom.AotBlocks[0x53998] = function(S)
        -- 0x00053998 LW
        S.R11 = S.mem[(S.R8 + (28))] or 0
        -- 0x0005399c ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000539a0 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000539a4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000539a8 JALR
        do local t = S.R20 + (0); S.R1 = 0x539ac; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53998] = 5

EsoDoom.AotBlocks[0x539f8] = function(S)
        -- 0x000539f8 ADDI
        S.R10 = BitAnd((S.R8 + (92)), 0xFFFFFFFF)
        -- 0x000539fc JAL
        S.R1 = 0x53a00
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x539f8] = 2

EsoDoom.AotBlocks[0x53a00] = function(S)
        -- 0x00053a00 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x00053a04 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00053a08 BNE
        if S.R15 ~= S.R0 then S.pc = 0x53a18 else S.pc = 0x53a0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x53a00] = 3

EsoDoom.AotBlocks[0x53a0c] = function(S)
        -- 0x00053a0c LHU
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
        -- 0x00053a10 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x00053a14 BEQ
        if S.R15 == S.R0 then S.pc = 0x53ba8 else S.pc = 0x53a18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53a0c] = 3

EsoDoom.AotBlocks[0x53a18] = function(S)
        -- 0x00053a18 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00053a1c LW
        S.R1 = S.mem[(S.R2 + (140))] or 0
        -- 0x00053a20 LW
        S.R8 = S.mem[(S.R2 + (136))] or 0
        -- 0x00053a24 LW
        S.R9 = S.mem[(S.R2 + (132))] or 0
        -- 0x00053a28 LW
        S.R18 = S.mem[(S.R2 + (128))] or 0
        -- 0x00053a2c LW
        S.R19 = S.mem[(S.R2 + (124))] or 0
        -- 0x00053a30 LW
        S.R20 = S.mem[(S.R2 + (120))] or 0
        -- 0x00053a34 ADDI
        S.R2 = BitAnd((S.R2 + (144)), 0xFFFFFFFF)
        -- 0x00053a38 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53a18] = 9

EsoDoom.AotBlocks[0x53a1c] = function(S)
        -- 0x00053a1c LW
        S.R1 = S.mem[(S.R2 + (140))] or 0
        -- 0x00053a20 LW
        S.R8 = S.mem[(S.R2 + (136))] or 0
        -- 0x00053a24 LW
        S.R9 = S.mem[(S.R2 + (132))] or 0
        -- 0x00053a28 LW
        S.R18 = S.mem[(S.R2 + (128))] or 0
        -- 0x00053a2c LW
        S.R19 = S.mem[(S.R2 + (124))] or 0
        -- 0x00053a30 LW
        S.R20 = S.mem[(S.R2 + (120))] or 0
        -- 0x00053a34 ADDI
        S.R2 = BitAnd((S.R2 + (144)), 0xFFFFFFFF)
        -- 0x00053a38 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53a1c] = 8

EsoDoom.AotBlocks[0x53a3c] = function(S)
        -- 0x00053a3c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00053a40 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00053a44 JAL
        S.R1 = 0x53a48
        S.pc = 0x51d90
        return
end
EsoDoom.AotBlockInsnCounts[0x53a3c] = 3

EsoDoom.AotBlocks[0x53a48] = function(S)
        -- 0x00053a48 LH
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
        -- 0x00053a4c SLLI
        S.R15 = BitAnd((S.R14 * 524288), 0xFFFFFFFF)
        -- 0x00053a50 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x53b54 else S.pc = 0x53a54 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x53a48] = 3

EsoDoom.AotBlocks[0x53a54] = function(S)
        -- 0x00053a54 LW
        S.R11 = S.mem[(S.R8 + (28))] or 0
        -- 0x00053a58 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00053a5c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00053a60 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00053a64 JALR
        do local t = S.R20 + (0); S.R1 = 0x53a68; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53a54] = 5

EsoDoom.AotBlocks[0x53a84] = function(S)
        -- 0x00053a84 LW
        S.R12 = S.mem[(S.R8 + (4))] or 0
        -- 0x00053a88 LW
        S.R14 = S.mem[(S.R8 + (48))] or 0
        -- 0x00053a8c SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00053a90 BEQ
        if S.R14 == S.R0 then S.pc = 0x53a9c else S.pc = 0x53a94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53a84] = 4

EsoDoom.AotBlocks[0x53a94] = function(S)
        -- 0x00053a94 LW
        S.R14 = S.mem[(S.R8 + (60))] or 0
        -- 0x00053a98 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00053a9c ADDI
        S.R16 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00053aa0 ADD
        S.R19 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x00053aa4 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00053aa8 BNE
        if S.R13 ~= S.R0 then S.pc = 0x53954 else S.pc = 0x53aac end
        return
end
EsoDoom.AotBlockInsnCounts[0x53a94] = 6

EsoDoom.AotBlocks[0x53a9c] = function(S)
        -- 0x00053a9c ADDI
        S.R16 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00053aa0 ADD
        S.R19 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x00053aa4 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00053aa8 BNE
        if S.R13 ~= S.R0 then S.pc = 0x53954 else S.pc = 0x53aac end
        return
end
EsoDoom.AotBlockInsnCounts[0x53a9c] = 4

EsoDoom.AotBlocks[0x53aac] = function(S)
        -- 0x00053aac ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00053ab0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00053ab4 SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x00053ab8 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00053abc JAL
        S.R1 = 0x53ac0
        S.pc = 0x5dc3c
        return
end
EsoDoom.AotBlockInsnCounts[0x53aac] = 5

EsoDoom.AotBlocks[0x53ac0] = function(S)
        -- 0x00053ac0 LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x00053ac4 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00053ac8 JAL
        S.pc = 0x53954
        return
end
EsoDoom.AotBlockInsnCounts[0x53ac0] = 3

EsoDoom.AotBlocks[0x53acc] = function(S)
        -- 0x00053acc LH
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
        -- 0x00053ad0 BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x53978 else S.pc = 0x53ad4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x53acc] = 2

EsoDoom.AotBlocks[0x53ad4] = function(S)
        -- 0x00053ad4 ADDI
        S.R12 = BitAnd((S.R2 + (24)), 0xFFFFFFFF)
        -- 0x00053ad8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00053adc SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00053ae0 SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x00053ae4 JAL
        S.R1 = 0x53ae8
        S.pc = 0x543d0
        return
end
EsoDoom.AotBlockInsnCounts[0x53ad4] = 5

EsoDoom.AotBlocks[0x53ae8] = function(S)
        -- 0x00053ae8 LH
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
        -- 0x00053aec BNE
        if S.R10 ~= S.R0 then S.pc = 0x53978 else S.pc = 0x53af0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53ae8] = 2

EsoDoom.AotBlocks[0x53af0] = function(S)
        -- 0x00053af0 LW
        S.R13 = S.mem[(S.R2 + (28))] or 0
        -- 0x00053af4 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00053af8 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00053afc SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 12), 0xFFFFFFFF)
        -- 0x00053b00 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xf)
        -- 0x00053b04 LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x00053b08 BNE
        if S.R12 ~= S.R11 then S.pc = 0x53978 else S.pc = 0x53b0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x53af0] = 7

EsoDoom.AotBlocks[0x53b0c] = function(S)
        -- 0x00053b0c ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, 0x400), 0xFFFFFFFF)
        -- 0x00053b10 ADDI
        S.R13 = BitAnd((S.R0 + (1024)), 0xFFFFFFFF)
        -- 0x00053b14 SH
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
        -- 0x00053b18 SW
        S.mem[(S.R8 + (76))] = S.R13
        -- 0x00053b1c ADDI
        S.R14 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00053b20 BNE
        if S.R9 ~= S.R0 then S.pc = 0x53ca4 else S.pc = 0x53b24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53b0c] = 6

EsoDoom.AotBlocks[0x53b1c] = function(S)
        -- 0x00053b1c ADDI
        S.R14 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00053b20 BNE
        if S.R9 ~= S.R0 then S.pc = 0x53ca4 else S.pc = 0x53b24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53b1c] = 2

EsoDoom.AotBlocks[0x53b24] = function(S)
        -- 0x00053b24 BNE
        if S.R16 ~= S.R0 then S.pc = 0x53bb8 else S.pc = 0x53b28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53b24] = 1

EsoDoom.AotBlocks[0x53b28] = function(S)
        -- 0x00053b28 LHU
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
        -- 0x00053b2c SLLI
        S.R13 = BitAnd((S.R15 * 524288), 0xFFFFFFFF)
        -- 0x00053b30 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x53cf8 else S.pc = 0x53b34 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x53b28] = 3

EsoDoom.AotBlocks[0x53b34] = function(S)
        -- 0x00053b34 LW
        S.R10 = S.mem[(S.R8 + (80))] or 0
        -- 0x00053b38 LW
        S.R12 = S.mem[(S.R8 + (4))] or 0
        -- 0x00053b3c LW
        S.R11 = S.mem[(S.R8 + (48))] or 0
        -- 0x00053b40 SUB
        S.R15 = BitAnd((S.R10 - S.R12), 0xFFFFFFFF)
        -- 0x00053b44 BEQ
        if S.R11 == S.R0 then S.pc = 0x53ce0 else S.pc = 0x53b48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53b34] = 5

EsoDoom.AotBlocks[0x53b48] = function(S)
        -- 0x00053b48 LW
        S.R13 = S.mem[(S.R8 + (60))] or 0
        -- 0x00053b4c SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00053b50 JAL
        S.pc = 0x53bc8
        return
end
EsoDoom.AotBlockInsnCounts[0x53b48] = 3

EsoDoom.AotBlocks[0x53b54] = function(S)
        -- 0x00053b54 ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x4)
        -- 0x00053b58 LW
        S.R15 = S.mem[(S.R8 + (80))] or 0
        -- 0x00053b5c LW
        S.R13 = S.mem[(S.R8 + (16))] or 0
        -- 0x00053b60 BNE
        if S.R12 ~= S.R0 then S.pc = 0x53a84 else S.pc = 0x53b64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53b54] = 4

EsoDoom.AotBlocks[0x53b64] = function(S)
        -- 0x00053b64 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x8)
        -- 0x00053b68 BEQ
        if S.R14 == S.R0 then S.pc = 0x53a9c else S.pc = 0x53b6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x53b64] = 2

EsoDoom.AotBlocks[0x53b6c] = function(S)
        -- 0x00053b6c LW
        S.R14 = S.mem[(S.R8 + (0))] or 0
        -- 0x00053b70 BEQ
        if S.R14 == S.R0 then S.pc = 0x53a9c else S.pc = 0x53b74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53b6c] = 2

EsoDoom.AotBlocks[0x53b74] = function(S)
        -- 0x00053b74 SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x00053b78 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00053b7c JAL
        S.pc = 0x53a9c
        return
end
EsoDoom.AotBlockInsnCounts[0x53b74] = 3

EsoDoom.AotBlocks[0x53b80] = function(S)
        -- 0x00053b80 LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x00053b84 JAL
        S.R1 = 0x53b88
        S.pc = 0x54784
        return
end
EsoDoom.AotBlockInsnCounts[0x53b80] = 2

EsoDoom.AotBlocks[0x53b88] = function(S)
        -- 0x00053b88 LH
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
        -- 0x00053b8c ADDI
        S.R14 = BitAnd((S.R0 + (264)), 0xFFFFFFFF)
        -- 0x00053b90 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x108)
        -- 0x00053b94 BNE
        if S.R15 ~= S.R14 then S.pc = 0x538e4 else S.pc = 0x53b98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53b88] = 4

EsoDoom.AotBlocks[0x53b98] = function(S)
        -- 0x00053b98 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00053b9c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00053ba0 JAL
        S.R1 = 0x53ba4
        S.pc = 0x51d90
        return
end
EsoDoom.AotBlockInsnCounts[0x53b98] = 3

EsoDoom.AotBlocks[0x53ba4] = function(S)
        -- 0x00053ba4 JAL
        S.pc = 0x538e4
        return
end
EsoDoom.AotBlockInsnCounts[0x53ba4] = 1

EsoDoom.AotBlocks[0x53ba8] = function(S)
        -- 0x00053ba8 LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x00053bac JAL
        S.R1 = 0x53bb0
        S.pc = 0x54788
        return
end
EsoDoom.AotBlockInsnCounts[0x53ba8] = 2

EsoDoom.AotBlocks[0x53bb0] = function(S)
        -- 0x00053bb0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00053bb4 JAL
        S.pc = 0x53a1c
        return
end
EsoDoom.AotBlockInsnCounts[0x53bb0] = 2

EsoDoom.AotBlocks[0x53bb8] = function(S)
        -- 0x00053bb8 LW
        S.R11 = S.mem[(S.R8 + (48))] or 0
        -- 0x00053bbc LW
        S.R12 = S.mem[(S.R8 + (4))] or 0
        -- 0x00053bc0 BEQ
        if S.R11 == S.R0 then S.pc = 0x53ce0 else S.pc = 0x53bc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53bb8] = 3

EsoDoom.AotBlocks[0x53bc4] = function(S)
        -- 0x00053bc4 LW
        S.R13 = S.mem[(S.R8 + (60))] or 0
        -- 0x00053bc8 LW
        S.R10 = S.mem[(S.R8 + (56))] or 0
        -- 0x00053bcc LW
        S.R16 = S.mem[(S.R8 + (16))] or 0
        -- 0x00053bd0 ADD
        S.R12 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00053bd4 SUB
        S.R10 = BitAnd((S.R10 - S.R16), 0xFFFFFFFF)
        -- 0x00053bd8 SUB
        S.R15 = BitAnd((S.R12 - S.R10), 0xFFFFFFFF)
        -- 0x00053bdc ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x00053be0 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x53bec else S.pc = 0x53be4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x53bc4] = 8

EsoDoom.AotBlocks[0x53bc8] = function(S)
        -- 0x00053bc8 LW
        S.R10 = S.mem[(S.R8 + (56))] or 0
        -- 0x00053bcc LW
        S.R16 = S.mem[(S.R8 + (16))] or 0
        -- 0x00053bd0 ADD
        S.R12 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00053bd4 SUB
        S.R10 = BitAnd((S.R10 - S.R16), 0xFFFFFFFF)
        -- 0x00053bd8 SUB
        S.R15 = BitAnd((S.R12 - S.R10), 0xFFFFFFFF)
        -- 0x00053bdc ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x00053be0 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x53bec else S.pc = 0x53be4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x53bc8] = 7

EsoDoom.AotBlocks[0x53be0] = function(S)
        -- 0x00053be0 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x53bec else S.pc = 0x53be4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x53be0] = 1

EsoDoom.AotBlocks[0x53be4] = function(S)
        -- 0x00053be4 ADD
        S.R12 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00053be8 BLTU
        if S.R14 < S.R12 then S.pc = 0x53d20 else S.pc = 0x53bec end
        return
end
EsoDoom.AotBlockInsnCounts[0x53be4] = 2

EsoDoom.AotBlocks[0x53bec] = function(S)
        -- 0x00053bec LW
        S.R12 = S.mem[(S.R8 + (76))] or 0
        -- 0x00053bf0 LW
        S.R11 = S.mem[(S.R8 + (28))] or 0
        -- 0x00053bf4 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00053bf8 SUB
        S.R12 = BitAnd((S.R0 - S.R12), 0xFFFFFFFF)
        -- 0x00053bfc AND
        S.R12 = EsoDoom.BitAnd(S.R12, S.R14)
        -- 0x00053c00 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00053c04 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00053c08 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x00053c0c JALR
        do local t = S.R20 + (0); S.R1 = 0x53c10; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53bec] = 9

EsoDoom.AotBlocks[0x53ca4] = function(S)
        -- 0x00053ca4 LH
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
        -- 0x00053ca8 ADDI
        S.R12 = BitAnd((S.R2 + (24)), 0xFFFFFFFF)
        -- 0x00053cac ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00053cb0 SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x00053cb4 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00053cb8 JAL
        S.R1 = 0x53cbc
        S.pc = 0x543d0
        return
end
EsoDoom.AotBlockInsnCounts[0x53ca4] = 6

EsoDoom.AotBlocks[0x53cbc] = function(S)
        -- 0x00053cbc BNE
        if S.R10 ~= S.R0 then S.pc = 0x53988 else S.pc = 0x53cc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53cbc] = 1

EsoDoom.AotBlocks[0x53cc0] = function(S)
        -- 0x00053cc0 LW
        S.R14 = S.mem[(S.R2 + (40))] or 0
        -- 0x00053cc4 LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x00053cc8 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00053ccc ADD
        S.R14 = BitAnd((S.R19 + S.R14), 0xFFFFFFFF)
        -- 0x00053cd0 BNE
        if S.R16 ~= S.R0 then S.pc = 0x53bb8 else S.pc = 0x53cd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53cc0] = 5

EsoDoom.AotBlocks[0x53cd4] = function(S)
        -- 0x00053cd4 JAL
        S.pc = 0x53b28
        return
end
EsoDoom.AotBlockInsnCounts[0x53cd4] = 1

EsoDoom.AotBlocks[0x53cd8] = function(S)
        -- 0x00053cd8 JAL
        S.R1 = 0x53cdc
        S.pc = 0x522a0
        return
end
EsoDoom.AotBlockInsnCounts[0x53cd8] = 1

EsoDoom.AotBlocks[0x53cdc] = function(S)
        -- 0x00053cdc JAL
        S.pc = 0x538c0
        return
end
EsoDoom.AotBlockInsnCounts[0x53cdc] = 1

EsoDoom.AotBlocks[0x53ce0] = function(S)
        -- 0x00053ce0 LW
        S.R13 = S.mem[(S.R8 + (0))] or 0
        -- 0x00053ce4 LW
        S.R16 = S.mem[(S.R8 + (16))] or 0
        -- 0x00053ce8 SUB
        S.R13 = BitAnd((S.R13 - S.R16), 0xFFFFFFFF)
        -- 0x00053cec SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00053cf0 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x00053cf4 JAL
        S.pc = 0x53be0
        return
end
EsoDoom.AotBlockInsnCounts[0x53ce0] = 6

EsoDoom.AotBlocks[0x53cf8] = function(S)
        -- 0x00053cf8 LW
        S.R11 = S.mem[(S.R8 + (28))] or 0
        -- 0x00053cfc ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00053d00 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00053d04 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00053d08 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00053d0c JALR
        do local t = S.R20 + (0); S.R1 = 0x53d10; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53cf8] = 6

EsoDoom.AotBlocks[0x53d20] = function(S)
        -- 0x00053d20 SUB
        S.R15 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00053d24 ADD
        S.R16 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x00053d28 SUB
        S.R13 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x00053d2c SW
        S.mem[(S.R8 + (0))] = S.R16
        -- 0x00053d30 SW
        S.mem[(S.R8 + (4))] = S.R13
        -- 0x00053d34 BEQ
        if S.R11 == S.R0 then S.pc = 0x53d4c else S.pc = 0x53d38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53d20] = 6

EsoDoom.AotBlocks[0x53d38] = function(S)
        -- 0x00053d38 ADDI
        S.R15 = BitAnd((S.R8 + (64)), 0xFFFFFFFF)
        -- 0x00053d3c BEQ
        if S.R11 == S.R15 then S.pc = 0x53d48 else S.pc = 0x53d40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53d38] = 2

EsoDoom.AotBlocks[0x53d40] = function(S)
        -- 0x00053d40 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00053d44 JAL
        S.R1 = 0x53d48
        S.pc = 0x56678
        return
end
EsoDoom.AotBlockInsnCounts[0x53d40] = 2

EsoDoom.AotBlocks[0x53d48] = function(S)
        -- 0x00053d48 SW
        S.mem[(S.R8 + (48))] = S.R0
        -- 0x00053d4c LHU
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
        -- 0x00053d50 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00053d54 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00053d58 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xffffffdf)
        -- 0x00053d5c SH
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
        -- 0x00053d60 JAL
        S.pc = 0x539f8
        return
end
EsoDoom.AotBlockInsnCounts[0x53d48] = 7

EsoDoom.AotBlocks[0x53d4c] = function(S)
        -- 0x00053d4c LHU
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
        -- 0x00053d50 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00053d54 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00053d58 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xffffffdf)
        -- 0x00053d5c SH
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
        -- 0x00053d60 JAL
        S.pc = 0x539f8
        return
end
EsoDoom.AotBlockInsnCounts[0x53d4c] = 6

EsoDoom.AotBlocks[0x53d64] = function(S)
        -- 0x00053d64 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x00053d68 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00053d6c BNE
        if S.R15 ~= S.R0 then S.pc = 0x53924 else S.pc = 0x53d70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53d64] = 3

EsoDoom.AotBlocks[0x53d70] = function(S)
        -- 0x00053d70 JAL
        S.pc = 0x53910
        return
end
EsoDoom.AotBlockInsnCounts[0x53d70] = 1

EsoDoom.AotBlocks[0x53d74] = function(S)
        -- 0x00053d74 ADDI
        S.R15 = BitAnd((S.R0 + (29)), 0xFFFFFFFF)
        -- 0x00053d78 SW
        S.mem[(S.R18 + (0))] = S.R15
        -- 0x00053d7c LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x00053d80 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00053d84 BNE
        if S.R15 ~= S.R0 then S.pc = 0x53924 else S.pc = 0x53d88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53d74] = 5

EsoDoom.AotBlocks[0x53d88] = function(S)
        -- 0x00053d88 JAL
        S.pc = 0x53910
        return
end
EsoDoom.AotBlockInsnCounts[0x53d88] = 1

EsoDoom.AotBlocks[0x53d8c] = function(S)
        -- 0x00053d8c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00053d90 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00053d94 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00053d98 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00053d9c BEQ
        if S.R10 == S.R0 then S.pc = 0x53da8 else S.pc = 0x53da0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53d8c] = 5

EsoDoom.AotBlocks[0x53da0] = function(S)
        -- 0x00053da0 LW
        S.R14 = S.mem[(S.R10 + (52))] or 0
        -- 0x00053da4 BEQ
        if S.R14 == S.R0 then S.pc = 0x53eec else S.pc = 0x53da8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53da0] = 2

EsoDoom.AotBlocks[0x53da8] = function(S)
        -- 0x00053da8 LW
        S.R14 = S.mem[(S.R15 + (100))] or 0
        -- 0x00053dac ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x00053db0 BNE
        if S.R14 ~= S.R0 then S.pc = 0x53dc0 else S.pc = 0x53db4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53da8] = 3

EsoDoom.AotBlocks[0x53db4] = function(S)
        -- 0x00053db4 LHU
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
        -- 0x00053db8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x200)
        -- 0x00053dbc BEQ
        if S.R14 == S.R0 then S.pc = 0x53eb0 else S.pc = 0x53dc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53db4] = 3

EsoDoom.AotBlocks[0x53dc0] = function(S)
        -- 0x00053dc0 LW
        S.R16 = S.mem[(S.R15 + (40))] or 0
        -- 0x00053dc4 BEQ
        if S.R16 == S.R0 then S.pc = 0x53f04 else S.pc = 0x53dc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53dc0] = 2

EsoDoom.AotBlocks[0x53dc8] = function(S)
        -- 0x00053dc8 LW
        S.R14 = S.mem[(S.R15 + (12))] or 0
        -- 0x00053dcc ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00053dd0 LH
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
        -- 0x00053dd4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xc)
        -- 0x00053dd8 BEQ
        if S.R14 == S.R11 then S.pc = 0x53e80 else S.pc = 0x53ddc end
        return
end
EsoDoom.AotBlockInsnCounts[0x53dc8] = 5

EsoDoom.AotBlocks[0x53ddc] = function(S)
        -- 0x00053ddc SLLI
        S.R14 = BitAnd((S.R13 * 524288), 0xFFFFFFFF)
        -- 0x00053de0 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x53e54 else S.pc = 0x53de4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x53ddc] = 2

EsoDoom.AotBlocks[0x53de4] = function(S)
        -- 0x00053de4 LW
        S.R11 = S.mem[(S.R15 + (28))] or 0
        -- 0x00053de8 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00053dec ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00053df0 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00053df4 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00053df8 JALR
        do local t = S.R16 + (0); S.R1 = 0x53dfc; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53de4] = 6

EsoDoom.AotBlocks[0x53df4] = function(S)
        -- 0x00053df4 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00053df8 JALR
        do local t = S.R16 + (0); S.R1 = 0x53dfc; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53df4] = 2

EsoDoom.AotBlocks[0x53e18] = function(S)
        -- 0x00053e18 LW
        S.R11 = S.mem[(S.R15 + (4))] or 0
        -- 0x00053e1c LW
        S.R12 = S.mem[(S.R15 + (48))] or 0
        -- 0x00053e20 SUB
        S.R14 = BitAnd((S.R14 - S.R11), 0xFFFFFFFF)
        -- 0x00053e24 BEQ
        if S.R12 == S.R0 then S.pc = 0x53e30 else S.pc = 0x53e28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53e18] = 4

EsoDoom.AotBlocks[0x53e28] = function(S)
        -- 0x00053e28 LW
        S.R12 = S.mem[(S.R15 + (60))] or 0
        -- 0x00053e2c SUB
        S.R14 = BitAnd((S.R14 - S.R12), 0xFFFFFFFF)
        -- 0x00053e30 LW
        S.R12 = S.mem[(S.R15 + (100))] or 0
        -- 0x00053e34 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x1)
        -- 0x00053e38 BNE
        if S.R12 ~= S.R0 then S.pc = 0x53e44 else S.pc = 0x53e3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x53e28] = 5

EsoDoom.AotBlocks[0x53e30] = function(S)
        -- 0x00053e30 LW
        S.R12 = S.mem[(S.R15 + (100))] or 0
        -- 0x00053e34 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x1)
        -- 0x00053e38 BNE
        if S.R12 ~= S.R0 then S.pc = 0x53e44 else S.pc = 0x53e3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x53e30] = 3

EsoDoom.AotBlocks[0x53e3c] = function(S)
        -- 0x00053e3c ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x200)
        -- 0x00053e40 BEQ
        if S.R13 == S.R0 then S.pc = 0x53ecc else S.pc = 0x53e44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53e3c] = 2

EsoDoom.AotBlocks[0x53e44] = function(S)
        -- 0x00053e44 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00053e48 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00053e4c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00053e50 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53e44] = 4

EsoDoom.AotBlocks[0x53e54] = function(S)
        -- 0x00053e54 ANDI
        S.R12 = EsoDoom.BitAnd(S.R13, 0x4)
        -- 0x00053e58 LW
        S.R14 = S.mem[(S.R15 + (80))] or 0
        -- 0x00053e5c BNE
        if S.R12 ~= S.R0 then S.pc = 0x53e18 else S.pc = 0x53e60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53e54] = 3

EsoDoom.AotBlocks[0x53e60] = function(S)
        -- 0x00053e60 ANDI
        S.R12 = EsoDoom.BitAnd(S.R13, 0x8)
        -- 0x00053e64 BEQ
        if S.R12 == S.R0 then S.pc = 0x53e30 else S.pc = 0x53e68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53e60] = 2

EsoDoom.AotBlocks[0x53e68] = function(S)
        -- 0x00053e68 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00053e6c BEQ
        if S.R12 == S.R0 then S.pc = 0x53e30 else S.pc = 0x53e70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53e68] = 2

EsoDoom.AotBlocks[0x53e70] = function(S)
        -- 0x00053e70 LW
        S.R11 = S.mem[(S.R15 + (16))] or 0
        -- 0x00053e74 SUB
        S.R12 = BitAnd((S.R12 - S.R11), 0xFFFFFFFF)
        -- 0x00053e78 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00053e7c JAL
        S.pc = 0x53e30
        return
end
EsoDoom.AotBlockInsnCounts[0x53e70] = 4

EsoDoom.AotBlocks[0x53e80] = function(S)
        -- 0x00053e80 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00053e84 BEQ
        if S.R14 == S.R0 then S.pc = 0x53ddc else S.pc = 0x53e88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53e80] = 2

EsoDoom.AotBlocks[0x53e88] = function(S)
        -- 0x00053e88 LW
        S.R11 = S.mem[(S.R15 + (16))] or 0
        -- 0x00053e8c SUB
        S.R14 = BitAnd((S.R14 - S.R11), 0xFFFFFFFF)
        -- 0x00053e90 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x53ddc else S.pc = 0x53e94 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x53e88] = 3

EsoDoom.AotBlocks[0x53e94] = function(S)
        -- 0x00053e94 ANDI
        S.R14 = EsoDoom.BitAnd(S.R13, 0x100)
        -- 0x00053e98 BEQ
        if S.R14 == S.R0 then S.pc = 0x53ddc else S.pc = 0x53e9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x53e94] = 2

EsoDoom.AotBlocks[0x53e9c] = function(S)
        -- 0x00053e9c LW
        S.R11 = S.mem[(S.R15 + (28))] or 0
        -- 0x00053ea0 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00053ea4 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00053ea8 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00053eac JAL
        S.pc = 0x53df4
        return
end
EsoDoom.AotBlockInsnCounts[0x53e9c] = 5

EsoDoom.AotBlocks[0x53eb0] = function(S)
        -- 0x00053eb0 LW
        S.R10 = S.mem[(S.R15 + (88))] or 0
        -- 0x00053eb4 SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x00053eb8 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00053ebc JAL
        S.R1 = 0x53ec0
        S.pc = 0x54784
        return
end
EsoDoom.AotBlockInsnCounts[0x53eb0] = 4

EsoDoom.AotBlocks[0x53ec0] = function(S)
        -- 0x00053ec0 LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x00053ec4 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00053ec8 JAL
        S.pc = 0x53dc0
        return
end
EsoDoom.AotBlockInsnCounts[0x53ec0] = 3

EsoDoom.AotBlocks[0x53ecc] = function(S)
        -- 0x00053ecc LW
        S.R10 = S.mem[(S.R15 + (88))] or 0
        -- 0x00053ed0 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00053ed4 JAL
        S.R1 = 0x53ed8
        S.pc = 0x54788
        return
end
EsoDoom.AotBlockInsnCounts[0x53ecc] = 3

EsoDoom.AotBlocks[0x53ed8] = function(S)
        -- 0x00053ed8 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00053edc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00053ee0 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00053ee4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00053ee8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53ed8] = 5

EsoDoom.AotBlocks[0x53eec] = function(S)
        -- 0x00053eec SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x00053ef0 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00053ef4 JAL
        S.R1 = 0x53ef8
        S.pc = 0x522a0
        return
end
EsoDoom.AotBlockInsnCounts[0x53eec] = 3

EsoDoom.AotBlocks[0x53ef8] = function(S)
        -- 0x00053ef8 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00053efc LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x00053f00 JAL
        S.pc = 0x53da8
        return
end
EsoDoom.AotBlockInsnCounts[0x53ef8] = 3

EsoDoom.AotBlocks[0x53f04] = function(S)
        -- 0x00053f04 ADDI
        S.R14 = BitAnd((S.R0 + (29)), 0xFFFFFFFF)
        -- 0x00053f08 SW
        S.mem[(S.R12 + (0))] = S.R14
        -- 0x00053f0c LW
        S.R14 = S.mem[(S.R15 + (100))] or 0
        -- 0x00053f10 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x00053f14 BNE
        if S.R14 ~= S.R0 then S.pc = 0x53f24 else S.pc = 0x53f18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53f04] = 5

EsoDoom.AotBlocks[0x53f18] = function(S)
        -- 0x00053f18 LHU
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
        -- 0x00053f1c ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x200)
        -- 0x00053f20 BEQ
        if S.R14 == S.R0 then S.pc = 0x53f2c else S.pc = 0x53f24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53f18] = 3

EsoDoom.AotBlocks[0x53f24] = function(S)
        -- 0x00053f24 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00053f28 JAL
        S.pc = 0x53e44
        return
end
EsoDoom.AotBlockInsnCounts[0x53f24] = 2

EsoDoom.AotBlocks[0x53f2c] = function(S)
        -- 0x00053f2c LW
        S.R10 = S.mem[(S.R15 + (88))] or 0
        -- 0x00053f30 JAL
        S.R1 = 0x53f34
        S.pc = 0x54788
        return
end
EsoDoom.AotBlockInsnCounts[0x53f2c] = 2

EsoDoom.AotBlocks[0x53f34] = function(S)
        -- 0x00053f34 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00053f38 JAL
        S.pc = 0x53e44
        return
end
EsoDoom.AotBlockInsnCounts[0x53f34] = 2

EsoDoom.AotBlocks[0x53f50] = function(S)
        -- 0x00053f50 ANDI
        S.R15 = EsoDoom.BitAnd(S.R10, 0x3)
        -- 0x00053f54 ANDI
        S.R14 = EsoDoom.BitAnd(S.R11, 0xff)
        -- 0x00053f58 BEQ
        if S.R15 == S.R0 then S.pc = 0x53f78 else S.pc = 0x53f5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x53f50] = 3

EsoDoom.AotBlocks[0x53f5c] = function(S)
        -- 0x00053f5c BEQ
        if S.R12 == S.R0 then S.pc = 0x53fec else S.pc = 0x53f60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53f5c] = 1

EsoDoom.AotBlocks[0x53f60] = function(S)
        -- 0x00053f60 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00053f64 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00053f68 BEQ
        if S.R15 == S.R14 then S.pc = 0x53fe8 else S.pc = 0x53f6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x53f60] = 3

EsoDoom.AotBlocks[0x53f6c] = function(S)
        -- 0x00053f6c ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00053f70 ANDI
        S.R15 = EsoDoom.BitAnd(S.R10, 0x3)
        -- 0x00053f74 BNE
        if S.R15 ~= S.R0 then S.pc = 0x53f5c else S.pc = 0x53f78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53f6c] = 3

EsoDoom.AotBlocks[0x53f74] = function(S)
        -- 0x00053f74 BNE
        if S.R15 ~= S.R0 then S.pc = 0x53f5c else S.pc = 0x53f78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53f74] = 1

EsoDoom.AotBlocks[0x53f78] = function(S)
        -- 0x00053f78 ADDI
        S.R16 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00053f7c BGEU
        if S.R16 >= S.R12 then S.pc = 0x53fcc else S.pc = 0x53f80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53f78] = 2

EsoDoom.AotBlocks[0x53f80] = function(S)
        -- 0x00053f80 ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0xff)
        -- 0x00053f84 SLLI
        S.R15 = BitAnd((S.R11 * 256), 0xFFFFFFFF)
        -- 0x00053f88 ADD
        S.R11 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00053f8c SLLI
        S.R15 = BitAnd((S.R11 * 65536), 0xFFFFFFFF)
        -- 0x00053f90 LUI
        S.R6 = 0xfeff0000
        -- 0x00053f94 LUI
        S.R17 = 0x80808000
        -- 0x00053f98 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x00053f9c ADDI
        S.R6 = BitAnd((S.R6 + (-257)), 0xFFFFFFFF)
        -- 0x00053fa0 ADDI
        S.R17 = BitAnd((S.R17 + (128)), 0xFFFFFFFF)
        -- 0x00053fa4 LW
        S.R15 = S.mem[(S.R10 + (0))] or 0
        -- 0x00053fa8 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R11, S.R15), 0xFFFFFFFF)
        -- 0x00053fac ADD
        S.R13 = BitAnd((S.R15 + S.R6), 0xFFFFFFFF)
        -- 0x00053fb0 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0xffffffff), 0xFFFFFFFF)
        -- 0x00053fb4 AND
        S.R15 = EsoDoom.BitAnd(S.R13, S.R15)
        -- 0x00053fb8 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R17)
        -- 0x00053fbc BNE
        if S.R15 ~= S.R0 then S.pc = 0x53fd0 else S.pc = 0x53fc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53f80] = 16

EsoDoom.AotBlocks[0x53fa4] = function(S)
        -- 0x00053fa4 LW
        S.R15 = S.mem[(S.R10 + (0))] or 0
        -- 0x00053fa8 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R11, S.R15), 0xFFFFFFFF)
        -- 0x00053fac ADD
        S.R13 = BitAnd((S.R15 + S.R6), 0xFFFFFFFF)
        -- 0x00053fb0 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0xffffffff), 0xFFFFFFFF)
        -- 0x00053fb4 AND
        S.R15 = EsoDoom.BitAnd(S.R13, S.R15)
        -- 0x00053fb8 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R17)
        -- 0x00053fbc BNE
        if S.R15 ~= S.R0 then S.pc = 0x53fd0 else S.pc = 0x53fc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53fa4] = 7

EsoDoom.AotBlocks[0x53fc0] = function(S)
        -- 0x00053fc0 ADDI
        S.R12 = BitAnd((S.R12 + (-4)), 0xFFFFFFFF)
        -- 0x00053fc4 ADDI
        S.R10 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x00053fc8 BLTU
        if S.R16 < S.R12 then S.pc = 0x53fa4 else S.pc = 0x53fcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x53fc0] = 3

EsoDoom.AotBlocks[0x53fcc] = function(S)
        -- 0x00053fcc BEQ
        if S.R12 == S.R0 then S.pc = 0x53fec else S.pc = 0x53fd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53fcc] = 1

EsoDoom.AotBlocks[0x53fd0] = function(S)
        -- 0x00053fd0 ADD
        S.R12 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x00053fd4 JAL
        S.pc = 0x53fe0
        return
end
EsoDoom.AotBlockInsnCounts[0x53fd0] = 2

EsoDoom.AotBlocks[0x53fd8] = function(S)
        -- 0x00053fd8 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00053fdc BEQ
        if S.R10 == S.R12 then S.pc = 0x53fec else S.pc = 0x53fe0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53fd8] = 2

EsoDoom.AotBlocks[0x53fe0] = function(S)
        -- 0x00053fe0 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00053fe4 BNE
        if S.R15 ~= S.R14 then S.pc = 0x53fd8 else S.pc = 0x53fe8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53fe0] = 2

EsoDoom.AotBlocks[0x53fe8] = function(S)
        -- 0x00053fe8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53fe8] = 1

EsoDoom.AotBlocks[0x53fec] = function(S)
        -- 0x00053fec ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00053ff0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53fec] = 2

EsoDoom.AotBlocks[0x53ff4] = function(S)
        -- 0x00053ff4 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00053ff8 AUIPC
        S.R16 = 0x47bff8
        -- 0x00053ffc ADDI
        S.R16 = BitAnd((S.R16 + (1665)), 0xFFFFFFFF)
        -- 0x00054000 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00054004 JAL
        S.pc = 0x54018
        return
end
EsoDoom.AotBlockInsnCounts[0x53ff4] = 5

EsoDoom.AotBlocks[0x54000] = function(S)
        -- 0x00054000 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00054004 JAL
        S.pc = 0x54018
        return
end
EsoDoom.AotBlockInsnCounts[0x54000] = 2

EsoDoom.AotBlocks[0x54008] = function(S)
        -- 0x00054008 BNE
        if S.R15 ~= S.R10 then S.pc = 0x54058 else S.pc = 0x5400c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54008] = 1

EsoDoom.AotBlocks[0x5400c] = function(S)
        -- 0x0005400c BEQ
        if S.R10 == S.R0 then S.pc = 0x54054 else S.pc = 0x54010 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5400c] = 1

EsoDoom.AotBlocks[0x54010] = function(S)
        -- 0x00054010 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00054014 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00054018 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005401c ADD
        S.R14 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x00054020 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054024 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x00054028 BNE
        if S.R14 ~= S.R12 then S.pc = 0x54030 else S.pc = 0x5402c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54010] = 7

EsoDoom.AotBlocks[0x54018] = function(S)
        -- 0x00054018 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005401c ADD
        S.R14 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x00054020 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054024 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x00054028 BNE
        if S.R14 ~= S.R12 then S.pc = 0x54030 else S.pc = 0x5402c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54018] = 5

EsoDoom.AotBlocks[0x5402c] = function(S)
        -- 0x0005402c ADDI
        S.R15 = BitAnd((S.R15 + (32)), 0xFFFFFFFF)
        -- 0x00054030 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054034 ADD
        S.R14 = BitAnd((S.R16 + S.R10), 0xFFFFFFFF)
        -- 0x00054038 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005403c SUB
        S.R17 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00054040 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x00054044 BNE
        if S.R14 ~= S.R12 then S.pc = 0x54008 else S.pc = 0x54048 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5402c] = 7

EsoDoom.AotBlocks[0x54030] = function(S)
        -- 0x00054030 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054034 ADD
        S.R14 = BitAnd((S.R16 + S.R10), 0xFFFFFFFF)
        -- 0x00054038 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005403c SUB
        S.R17 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00054040 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x00054044 BNE
        if S.R14 ~= S.R12 then S.pc = 0x54008 else S.pc = 0x54048 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54030] = 6

EsoDoom.AotBlocks[0x54048] = function(S)
        -- 0x00054048 ADDI
        S.R14 = BitAnd((S.R10 + (32)), 0xFFFFFFFF)
        -- 0x0005404c SUB
        S.R10 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00054050 BEQ
        if S.R15 == S.R14 then S.pc = 0x54010 else S.pc = 0x54054 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54048] = 3

EsoDoom.AotBlocks[0x54054] = function(S)
        -- 0x00054054 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54054] = 1

EsoDoom.AotBlocks[0x54058] = function(S)
        -- 0x00054058 ADDI
        S.R10 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0005405c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54058] = 2

EsoDoom.AotBlocks[0x54060] = function(S)
        -- 0x00054060 ANDI
        S.R13 = EsoDoom.BitAnd(S.R11, 0xff)
        -- 0x00054064 ANDI
        S.R15 = EsoDoom.BitAnd(S.R10, 0x3)
        -- 0x00054068 BEQ
        if S.R13 == S.R0 then S.pc = 0x54128 else S.pc = 0x5406c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54060] = 3

EsoDoom.AotBlocks[0x5406c] = function(S)
        -- 0x0005406c BEQ
        if S.R15 == S.R0 then S.pc = 0x54088 else S.pc = 0x54070 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5406c] = 1

EsoDoom.AotBlocks[0x54070] = function(S)
        -- 0x00054070 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054074 BEQ
        if S.R15 == S.R0 then S.pc = 0x54120 else S.pc = 0x54078 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54070] = 2

EsoDoom.AotBlocks[0x54078] = function(S)
        -- 0x00054078 BEQ
        if S.R15 == S.R13 then S.pc = 0x54124 else S.pc = 0x5407c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54078] = 1

EsoDoom.AotBlocks[0x5407c] = function(S)
        -- 0x0005407c ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00054080 ANDI
        S.R15 = EsoDoom.BitAnd(S.R10, 0x3)
        -- 0x00054084 BNE
        if S.R15 ~= S.R0 then S.pc = 0x54070 else S.pc = 0x54088 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5407c] = 3

EsoDoom.AotBlocks[0x54088] = function(S)
        -- 0x00054088 ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0xff)
        -- 0x0005408c SLLI
        S.R17 = BitAnd((S.R11 * 256), 0xFFFFFFFF)
        -- 0x00054090 LW
        S.R14 = S.mem[(S.R10 + (0))] or 0
        -- 0x00054094 ADD
        S.R17 = BitAnd((S.R17 + S.R11), 0xFFFFFFFF)
        -- 0x00054098 SLLI
        S.R15 = BitAnd((S.R17 * 65536), 0xFFFFFFFF)
        -- 0x0005409c ADD
        S.R17 = BitAnd((S.R17 + S.R15), 0xFFFFFFFF)
        -- 0x000540a0 LUI
        S.R16 = 0xfeff0000
        -- 0x000540a4 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R17, S.R14), 0xFFFFFFFF)
        -- 0x000540a8 ADDI
        S.R16 = BitAnd((S.R16 + (-257)), 0xFFFFFFFF)
        -- 0x000540ac ADD
        S.R11 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x000540b0 XORI
        S.R12 = BitAnd(EsoDoom.BitXor(S.R15, 0xffffffff), 0xFFFFFFFF)
        -- 0x000540b4 ADD
        S.R15 = BitAnd((S.R14 + S.R16), 0xFFFFFFFF)
        -- 0x000540b8 XORI
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, 0xffffffff), 0xFFFFFFFF)
        -- 0x000540bc AND
        S.R12 = EsoDoom.BitAnd(S.R11, S.R12)
        -- 0x000540c0 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x000540c4 LUI
        S.R6 = 0x80808000
        -- 0x000540c8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x000540cc ADDI
        S.R6 = BitAnd((S.R6 + (128)), 0xFFFFFFFF)
        -- 0x000540d0 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R6)
        -- 0x000540d4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x54118 else S.pc = 0x540d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54088] = 20

EsoDoom.AotBlocks[0x540d8] = function(S)
        -- 0x000540d8 LW
        S.R14 = S.mem[(S.R10 + (4))] or 0
        -- 0x000540dc ADDI
        S.R10 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x000540e0 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R14, S.R17), 0xFFFFFFFF)
        -- 0x000540e4 XORI
        S.R11 = BitAnd(EsoDoom.BitXor(S.R15, 0xffffffff), 0xFFFFFFFF)
        -- 0x000540e8 ADD
        S.R12 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x000540ec ADD
        S.R15 = BitAnd((S.R14 + S.R16), 0xFFFFFFFF)
        -- 0x000540f0 XORI
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, 0xffffffff), 0xFFFFFFFF)
        -- 0x000540f4 AND
        S.R12 = EsoDoom.BitAnd(S.R11, S.R12)
        -- 0x000540f8 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x000540fc OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00054100 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R6)
        -- 0x00054104 BEQ
        if S.R15 == S.R0 then S.pc = 0x540d8 else S.pc = 0x54108 end
        return
end
EsoDoom.AotBlockInsnCounts[0x540d8] = 12

EsoDoom.AotBlocks[0x54108] = function(S)
        -- 0x00054108 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005410c BEQ
        if S.R15 == S.R0 then S.pc = 0x54120 else S.pc = 0x54110 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54108] = 2

EsoDoom.AotBlocks[0x54110] = function(S)
        -- 0x00054110 BEQ
        if S.R13 == S.R15 then S.pc = 0x5419c else S.pc = 0x54114 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54110] = 1

EsoDoom.AotBlocks[0x54114] = function(S)
        -- 0x00054114 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00054118 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005411c BNE
        if S.R15 ~= S.R0 then S.pc = 0x54110 else S.pc = 0x54120 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54114] = 3

EsoDoom.AotBlocks[0x54118] = function(S)
        -- 0x00054118 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005411c BNE
        if S.R15 ~= S.R0 then S.pc = 0x54110 else S.pc = 0x54120 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54118] = 2

EsoDoom.AotBlocks[0x54120] = function(S)
        -- 0x00054120 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00054124 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54120] = 2

EsoDoom.AotBlocks[0x54124] = function(S)
        -- 0x00054124 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54124] = 1

EsoDoom.AotBlocks[0x54128] = function(S)
        -- 0x00054128 BEQ
        if S.R15 == S.R0 then S.pc = 0x54140 else S.pc = 0x5412c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54128] = 1

EsoDoom.AotBlocks[0x5412c] = function(S)
        -- 0x0005412c LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054130 BEQ
        if S.R15 == S.R0 then S.pc = 0x54124 else S.pc = 0x54134 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5412c] = 2

EsoDoom.AotBlocks[0x54134] = function(S)
        -- 0x00054134 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00054138 ANDI
        S.R15 = EsoDoom.BitAnd(S.R10, 0x3)
        -- 0x0005413c BNE
        if S.R15 ~= S.R0 then S.pc = 0x5412c else S.pc = 0x54140 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54134] = 3

EsoDoom.AotBlocks[0x54140] = function(S)
        -- 0x00054140 LW
        S.R14 = S.mem[(S.R10 + (0))] or 0
        -- 0x00054144 LUI
        S.R12 = 0xfeff0000
        -- 0x00054148 ADDI
        S.R12 = BitAnd((S.R12 + (-257)), 0xFFFFFFFF)
        -- 0x0005414c ADD
        S.R15 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00054150 LUI
        S.R13 = 0x80808000
        -- 0x00054154 XORI
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, 0xffffffff), 0xFFFFFFFF)
        -- 0x00054158 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x0005415c ADDI
        S.R13 = BitAnd((S.R13 + (128)), 0xFFFFFFFF)
        -- 0x00054160 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R13)
        -- 0x00054164 BNE
        if S.R15 ~= S.R0 then S.pc = 0x54184 else S.pc = 0x54168 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54140] = 10

EsoDoom.AotBlocks[0x54168] = function(S)
        -- 0x00054168 LW
        S.R14 = S.mem[(S.R10 + (4))] or 0
        -- 0x0005416c ADDI
        S.R10 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x00054170 ADD
        S.R15 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00054174 XORI
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, 0xffffffff), 0xFFFFFFFF)
        -- 0x00054178 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x0005417c AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R13)
        -- 0x00054180 BEQ
        if S.R15 == S.R0 then S.pc = 0x54168 else S.pc = 0x54184 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54168] = 7

EsoDoom.AotBlocks[0x54184] = function(S)
        -- 0x00054184 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054188 BEQ
        if S.R15 == S.R0 then S.pc = 0x54124 else S.pc = 0x5418c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54184] = 2

EsoDoom.AotBlocks[0x5418c] = function(S)
        -- 0x0005418c LBU
        do local a = S.R10 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054190 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00054194 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5418c else S.pc = 0x54198 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5418c] = 3

EsoDoom.AotBlocks[0x54198] = function(S)
        -- 0x00054198 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54198] = 1

EsoDoom.AotBlocks[0x5419c] = function(S)
        -- 0x0005419c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5419c] = 1

EsoDoom.AotBlocks[0x541a0] = function(S)
        -- 0x000541a0 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000541a4 BEQ
        if S.R12 == S.R0 then S.pc = 0x541fc else S.pc = 0x541a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x541a0] = 2

EsoDoom.AotBlocks[0x541a8] = function(S)
        -- 0x000541a8 ADD
        S.R12 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x000541ac AUIPC
        S.R17 = 0x47c1ac
        -- 0x000541b0 ADDI
        S.R17 = BitAnd((S.R17 + (1229)), 0xFFFFFFFF)
        -- 0x000541b4 ADDI
        S.R16 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000541b8 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000541bc ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000541c0 ADD
        S.R13 = BitAnd((S.R17 + S.R15), 0xFFFFFFFF)
        -- 0x000541c4 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000541c8 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x3)
        -- 0x000541cc BNE
        if S.R13 ~= S.R16 then S.pc = 0x541d4 else S.pc = 0x541d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x541a8] = 10

EsoDoom.AotBlocks[0x541b8] = function(S)
        -- 0x000541b8 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000541bc ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000541c0 ADD
        S.R13 = BitAnd((S.R17 + S.R15), 0xFFFFFFFF)
        -- 0x000541c4 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000541c8 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x3)
        -- 0x000541cc BNE
        if S.R13 ~= S.R16 then S.pc = 0x541d4 else S.pc = 0x541d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x541b8] = 6

EsoDoom.AotBlocks[0x541d0] = function(S)
        -- 0x000541d0 ADDI
        S.R15 = BitAnd((S.R15 + (32)), 0xFFFFFFFF)
        -- 0x000541d4 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000541d8 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x000541dc ADD
        S.R13 = BitAnd((S.R17 + S.R10), 0xFFFFFFFF)
        -- 0x000541e0 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000541e4 SUB
        S.R6 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x000541e8 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x3)
        -- 0x000541ec BEQ
        if S.R13 == S.R16 then S.pc = 0x5420c else S.pc = 0x541f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x541d0] = 8

EsoDoom.AotBlocks[0x541d4] = function(S)
        -- 0x000541d4 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000541d8 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x000541dc ADD
        S.R13 = BitAnd((S.R17 + S.R10), 0xFFFFFFFF)
        -- 0x000541e0 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000541e4 SUB
        S.R6 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x000541e8 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x3)
        -- 0x000541ec BEQ
        if S.R13 == S.R16 then S.pc = 0x5420c else S.pc = 0x541f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x541d4] = 7

EsoDoom.AotBlocks[0x541f0] = function(S)
        -- 0x000541f0 BNE
        if S.R15 ~= S.R10 then S.pc = 0x54204 else S.pc = 0x541f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x541f0] = 1

EsoDoom.AotBlocks[0x541f4] = function(S)
        -- 0x000541f4 BEQ
        if S.R10 == S.R0 then S.pc = 0x54208 else S.pc = 0x541f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x541f4] = 1

EsoDoom.AotBlocks[0x541f8] = function(S)
        -- 0x000541f8 BNE
        if S.R14 ~= S.R12 then S.pc = 0x541b8 else S.pc = 0x541fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x541f8] = 1

EsoDoom.AotBlocks[0x541fc] = function(S)
        -- 0x000541fc ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00054200 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x541fc] = 2

EsoDoom.AotBlocks[0x54204] = function(S)
        -- 0x00054204 ADDI
        S.R10 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x00054208 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54204] = 2

EsoDoom.AotBlocks[0x54208] = function(S)
        -- 0x00054208 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54208] = 1

EsoDoom.AotBlocks[0x5420c] = function(S)
        -- 0x0005420c ADDI
        S.R13 = BitAnd((S.R10 + (32)), 0xFFFFFFFF)
        -- 0x00054210 SUB
        S.R10 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00054214 BEQ
        if S.R15 == S.R13 then S.pc = 0x541f8 else S.pc = 0x54218 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5420c] = 3

EsoDoom.AotBlocks[0x54218] = function(S)
        -- 0x00054218 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54218] = 1

EsoDoom.AotBlocks[0x5421c] = function(S)
        -- 0x0005421c BEQ
        if S.R12 == S.R0 then S.pc = 0x542b0 else S.pc = 0x54220 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5421c] = 1

EsoDoom.AotBlocks[0x54220] = function(S)
        -- 0x00054220 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R10, S.R11), 0xFFFFFFFF)
        -- 0x00054224 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x3)
        -- 0x00054228 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5427c else S.pc = 0x5422c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54220] = 3

EsoDoom.AotBlocks[0x5422c] = function(S)
        -- 0x0005422c LUI
        S.R6 = 0xfeff0000
        -- 0x00054230 LUI
        S.R17 = 0x80808000
        -- 0x00054234 ADDI
        S.R28 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00054238 ADDI
        S.R6 = BitAnd((S.R6 + (-257)), 0xFFFFFFFF)
        -- 0x0005423c ADDI
        S.R17 = BitAnd((S.R17 + (128)), 0xFFFFFFFF)
        -- 0x00054240 BLTU
        if S.R28 < S.R12 then S.pc = 0x54260 else S.pc = 0x54244 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5422c] = 6

EsoDoom.AotBlocks[0x54244] = function(S)
        -- 0x00054244 JAL
        S.pc = 0x5427c
        return
end
EsoDoom.AotBlockInsnCounts[0x54244] = 1

EsoDoom.AotBlocks[0x54248] = function(S)
        -- 0x00054248 ADDI
        S.R12 = BitAnd((S.R12 + (-4)), 0xFFFFFFFF)
        -- 0x0005424c BEQ
        if S.R12 == S.R0 then S.pc = 0x542b0 else S.pc = 0x54250 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54248] = 2

EsoDoom.AotBlocks[0x54250] = function(S)
        -- 0x00054250 BNE
        if S.R15 ~= S.R0 then S.pc = 0x542b0 else S.pc = 0x54254 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54250] = 1

EsoDoom.AotBlocks[0x54254] = function(S)
        -- 0x00054254 ADDI
        S.R10 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x00054258 ADDI
        S.R11 = BitAnd((S.R11 + (4)), 0xFFFFFFFF)
        -- 0x0005425c BGEU
        if S.R28 >= S.R12 then S.pc = 0x5427c else S.pc = 0x54260 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54254] = 3

EsoDoom.AotBlocks[0x54260] = function(S)
        -- 0x00054260 LW
        S.R14 = S.mem[(S.R10 + (0))] or 0
        -- 0x00054264 LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x00054268 ADD
        S.R15 = BitAnd((S.R14 + S.R6), 0xFFFFFFFF)
        -- 0x0005426c XORI
        S.R16 = BitAnd(EsoDoom.BitXor(S.R14, 0xffffffff), 0xFFFFFFFF)
        -- 0x00054270 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R16)
        -- 0x00054274 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R17)
        -- 0x00054278 BEQ
        if S.R14 == S.R13 then S.pc = 0x54248 else S.pc = 0x5427c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54260] = 7

EsoDoom.AotBlocks[0x5427c] = function(S)
        -- 0x0005427c LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054280 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054284 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00054288 ADD
        S.R12 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x0005428c BEQ
        if S.R15 == S.R14 then S.pc = 0x542a8 else S.pc = 0x54290 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5427c] = 5

EsoDoom.AotBlocks[0x54290] = function(S)
        -- 0x00054290 JAL
        S.pc = 0x542b8
        return
end
EsoDoom.AotBlockInsnCounts[0x54290] = 1

EsoDoom.AotBlocks[0x54294] = function(S)
        -- 0x00054294 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00054298 BEQ
        if S.R15 == S.R0 then S.pc = 0x542b0 else S.pc = 0x5429c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54294] = 2

EsoDoom.AotBlocks[0x5429c] = function(S)
        -- 0x0005429c LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000542a0 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000542a4 BNE
        if S.R15 ~= S.R14 then S.pc = 0x542b8 else S.pc = 0x542a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5429c] = 3

EsoDoom.AotBlocks[0x542a8] = function(S)
        -- 0x000542a8 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x000542ac BNE
        if S.R10 ~= S.R12 then S.pc = 0x54294 else S.pc = 0x542b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x542a8] = 2

EsoDoom.AotBlocks[0x542b0] = function(S)
        -- 0x000542b0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000542b4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x542b0] = 2

EsoDoom.AotBlocks[0x542b8] = function(S)
        -- 0x000542b8 SUB
        S.R10 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x000542bc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x542b8] = 2

EsoDoom.AotBlocks[0x542c0] = function(S)
        -- 0x000542c0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x000542c4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x3)
        -- 0x000542c8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x542d4 else S.pc = 0x542cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x542c0] = 3

EsoDoom.AotBlocks[0x542cc] = function(S)
        -- 0x000542cc SLTIU
        S.R15 = (S.R12 < 0x4) and 1 or 0
        -- 0x000542d0 BEQ
        if S.R15 == S.R0 then S.pc = 0x5431c else S.pc = 0x542d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x542cc] = 2

EsoDoom.AotBlocks[0x542d4] = function(S)
        -- 0x000542d4 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000542d8 JAL
        S.pc = 0x542f4
        return
end
EsoDoom.AotBlockInsnCounts[0x542d4] = 2

EsoDoom.AotBlocks[0x542dc] = function(S)
        -- 0x000542dc LBU
        do local a = S.R11 + (-1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000542e0 ADDI
        S.R16 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x000542e4 SB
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
        -- 0x000542e8 BEQ
        if S.R13 == S.R0 then S.pc = 0x54304 else S.pc = 0x542ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x542dc] = 4

EsoDoom.AotBlocks[0x542ec] = function(S)
        -- 0x000542ec ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000542f0 ADDI
        S.R12 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x000542f4 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x000542f8 ADDI
        S.R15 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000542fc BNE
        if S.R12 ~= S.R0 then S.pc = 0x542dc else S.pc = 0x54300 end
        return
end
EsoDoom.AotBlockInsnCounts[0x542ec] = 5

EsoDoom.AotBlocks[0x542f4] = function(S)
        -- 0x000542f4 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x000542f8 ADDI
        S.R15 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000542fc BNE
        if S.R12 ~= S.R0 then S.pc = 0x542dc else S.pc = 0x54300 end
        return
end
EsoDoom.AotBlockInsnCounts[0x542f4] = 3

EsoDoom.AotBlocks[0x54300] = function(S)
        -- 0x00054300 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54300] = 1

EsoDoom.AotBlocks[0x54304] = function(S)
        -- 0x00054304 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00054308 BEQ
        if S.R16 == S.R0 then S.pc = 0x54364 else S.pc = 0x5430c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54304] = 2

EsoDoom.AotBlocks[0x5430c] = function(S)
        -- 0x0005430c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00054310 SB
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
        -- 0x00054314 BNE
        if S.R15 ~= S.R14 then S.pc = 0x5430c else S.pc = 0x54318 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5430c] = 3

EsoDoom.AotBlocks[0x54318] = function(S)
        -- 0x00054318 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54318] = 1

EsoDoom.AotBlocks[0x5431c] = function(S)
        -- 0x0005431c LUI
        S.R6 = 0xfeff0000
        -- 0x00054320 LUI
        S.R17 = 0x80808000
        -- 0x00054324 ADDI
        S.R6 = BitAnd((S.R6 + (-257)), 0xFFFFFFFF)
        -- 0x00054328 ADDI
        S.R17 = BitAnd((S.R17 + (128)), 0xFFFFFFFF)
        -- 0x0005432c ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00054330 ADDI
        S.R28 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00054334 LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x00054338 ADD
        S.R15 = BitAnd((S.R13 + S.R6), 0xFFFFFFFF)
        -- 0x0005433c XORI
        S.R16 = BitAnd(EsoDoom.BitXor(S.R13, 0xffffffff), 0xFFFFFFFF)
        -- 0x00054340 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R16)
        -- 0x00054344 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R17)
        -- 0x00054348 BNE
        if S.R15 ~= S.R0 then S.pc = 0x542f4 else S.pc = 0x5434c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5431c] = 12

EsoDoom.AotBlocks[0x54334] = function(S)
        -- 0x00054334 LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x00054338 ADD
        S.R15 = BitAnd((S.R13 + S.R6), 0xFFFFFFFF)
        -- 0x0005433c XORI
        S.R16 = BitAnd(EsoDoom.BitXor(S.R13, 0xffffffff), 0xFFFFFFFF)
        -- 0x00054340 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R16)
        -- 0x00054344 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R17)
        -- 0x00054348 BNE
        if S.R15 ~= S.R0 then S.pc = 0x542f4 else S.pc = 0x5434c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54334] = 6

EsoDoom.AotBlocks[0x5434c] = function(S)
        -- 0x0005434c ADDI
        S.R12 = BitAnd((S.R12 + (-4)), 0xFFFFFFFF)
        -- 0x00054350 SW
        S.mem[(S.R14 + (0))] = S.R13
        -- 0x00054354 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00054358 ADDI
        S.R11 = BitAnd((S.R11 + (4)), 0xFFFFFFFF)
        -- 0x0005435c BLTU
        if S.R28 < S.R12 then S.pc = 0x54334 else S.pc = 0x54360 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5434c] = 5

EsoDoom.AotBlocks[0x54360] = function(S)
        -- 0x00054360 JAL
        S.pc = 0x542f4
        return
end
EsoDoom.AotBlockInsnCounts[0x54360] = 1

EsoDoom.AotBlocks[0x54364] = function(S)
        -- 0x00054364 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54364] = 1

EsoDoom.AotBlocks[0x54368] = function(S)
        -- 0x00054368 AUIPC
        S.R10 = 0x491368
        -- 0x0005436c LBU
        do local a = S.R10 + (-96); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054370 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54368] = 3

EsoDoom.AotBlocks[0x54374] = function(S)
        -- 0x00054374 AUIPC
        S.R10 = 0x491374
        -- 0x00054378 ADDI
        S.R10 = BitAnd((S.R10 + (-164)), 0xFFFFFFFF)
        -- 0x0005437c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54374] = 3

EsoDoom.AotBlocks[0x54380] = function(S)
        -- 0x00054380 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00054384 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00054388 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005438c ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00054390 SW
        S.mem[(S.R3 + (792))] = S.R0
        -- 0x00054394 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00054398 JAL
        S.R1 = 0x5439c
        S.pc = 0x6359c
        return
end
EsoDoom.AotBlockInsnCounts[0x54380] = 7

EsoDoom.AotBlocks[0x5439c] = function(S)
        -- 0x0005439c ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000543a0 BEQ
        if S.R10 == S.R15 then S.pc = 0x543b4 else S.pc = 0x543a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5439c] = 2

EsoDoom.AotBlocks[0x543a4] = function(S)
        -- 0x000543a4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000543a8 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000543ac ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000543b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x543a4] = 4

EsoDoom.AotBlocks[0x543b4] = function(S)
        -- 0x000543b4 LW
        S.R15 = S.mem[(S.R3 + (792))] or 0
        -- 0x000543b8 BEQ
        if S.R15 == S.R0 then S.pc = 0x543a4 else S.pc = 0x543bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x543b4] = 2

EsoDoom.AotBlocks[0x543bc] = function(S)
        -- 0x000543bc LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000543c0 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x000543c4 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000543c8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000543cc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x543bc] = 5

EsoDoom.AotBlocks[0x543d0] = function(S)
        -- 0x000543d0 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000543d4 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000543d8 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x000543dc ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000543e0 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000543e4 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000543e8 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000543ec SW
        S.mem[(S.R3 + (792))] = S.R0
        -- 0x000543f0 JAL
        S.R1 = 0x543f4
        S.pc = 0x6360c
        return
end
EsoDoom.AotBlockInsnCounts[0x543d0] = 9

EsoDoom.AotBlocks[0x543f4] = function(S)
        -- 0x000543f4 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000543f8 BEQ
        if S.R10 == S.R15 then S.pc = 0x5440c else S.pc = 0x543fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x543f4] = 2

EsoDoom.AotBlocks[0x543fc] = function(S)
        -- 0x000543fc LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00054400 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00054404 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00054408 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x543fc] = 4

EsoDoom.AotBlocks[0x5440c] = function(S)
        -- 0x0005440c LW
        S.R15 = S.mem[(S.R3 + (792))] or 0
        -- 0x00054410 BEQ
        if S.R15 == S.R0 then S.pc = 0x543fc else S.pc = 0x54414 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5440c] = 2

EsoDoom.AotBlocks[0x54414] = function(S)
        -- 0x00054414 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00054418 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x0005441c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00054420 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00054424 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54414] = 5

EsoDoom.AotBlocks[0x54428] = function(S)
        -- 0x00054428 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005442c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00054430 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00054434 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00054438 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005443c ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00054440 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00054444 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00054448 SW
        S.mem[(S.R3 + (792))] = S.R0
        -- 0x0005444c JAL
        S.R1 = 0x54450
        S.pc = 0x63790
        return
end
EsoDoom.AotBlockInsnCounts[0x54428] = 10

EsoDoom.AotBlocks[0x54450] = function(S)
        -- 0x00054450 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00054454 BEQ
        if S.R10 == S.R15 then S.pc = 0x54468 else S.pc = 0x54458 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54450] = 2

EsoDoom.AotBlocks[0x54458] = function(S)
        -- 0x00054458 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005445c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00054460 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00054464 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54458] = 4

EsoDoom.AotBlocks[0x54468] = function(S)
        -- 0x00054468 LW
        S.R15 = S.mem[(S.R3 + (792))] or 0
        -- 0x0005446c BEQ
        if S.R15 == S.R0 then S.pc = 0x54458 else S.pc = 0x54470 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54468] = 2

EsoDoom.AotBlocks[0x54470] = function(S)
        -- 0x00054470 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00054474 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x00054478 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005447c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00054480 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54470] = 5

EsoDoom.AotBlocks[0x54484] = function(S)
        -- 0x00054484 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00054488 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0005448c SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00054490 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00054494 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00054498 ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0005449c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000544a0 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000544a4 SW
        S.mem[(S.R3 + (792))] = S.R0
        -- 0x000544a8 JAL
        S.R1 = 0x544ac
        S.pc = 0x637d0
        return
end
EsoDoom.AotBlockInsnCounts[0x54484] = 10

EsoDoom.AotBlocks[0x544ac] = function(S)
        -- 0x000544ac ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000544b0 BEQ
        if S.R10 == S.R15 then S.pc = 0x544c4 else S.pc = 0x544b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x544ac] = 2

EsoDoom.AotBlocks[0x544b4] = function(S)
        -- 0x000544b4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000544b8 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000544bc ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000544c0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x544b4] = 4

EsoDoom.AotBlocks[0x544c4] = function(S)
        -- 0x000544c4 LW
        S.R15 = S.mem[(S.R3 + (792))] or 0
        -- 0x000544c8 BEQ
        if S.R15 == S.R0 then S.pc = 0x544b4 else S.pc = 0x544cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x544c4] = 2

EsoDoom.AotBlocks[0x544cc] = function(S)
        -- 0x000544cc LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000544d0 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x000544d4 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000544d8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000544dc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x544cc] = 5

EsoDoom.AotBlocks[0x544e0] = function(S)
        -- 0x000544e0 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000544e4 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000544e8 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x000544ec ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000544f0 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000544f4 ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000544f8 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000544fc SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00054500 SW
        S.mem[(S.R3 + (792))] = S.R0
        -- 0x00054504 JAL
        S.R1 = 0x54508
        S.pc = 0x63810
        return
end
EsoDoom.AotBlockInsnCounts[0x544e0] = 10

EsoDoom.AotBlocks[0x54508] = function(S)
        -- 0x00054508 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005450c BEQ
        if S.R10 == S.R15 then S.pc = 0x54520 else S.pc = 0x54510 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54508] = 2

EsoDoom.AotBlocks[0x54510] = function(S)
        -- 0x00054510 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00054514 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00054518 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0005451c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54510] = 4

EsoDoom.AotBlocks[0x54514] = function(S)
        -- 0x00054514 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00054518 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0005451c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54514] = 3

EsoDoom.AotBlocks[0x54520] = function(S)
        -- 0x00054520 LW
        S.R15 = S.mem[(S.R3 + (792))] or 0
        -- 0x00054524 BEQ
        if S.R15 == S.R0 then S.pc = 0x54510 else S.pc = 0x54528 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54520] = 2

EsoDoom.AotBlocks[0x54528] = function(S)
        -- 0x00054528 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005452c SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x00054530 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00054534 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00054538 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54528] = 5

EsoDoom.AotBlocks[0x5453c] = function(S)
        -- 0x0005453c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00054540 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00054544 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00054548 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005454c SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x00054550 JAL
        S.R1 = 0x54554
        S.pc = 0x5e2dc
        return
end
EsoDoom.AotBlockInsnCounts[0x5453c] = 6

EsoDoom.AotBlocks[0x54554] = function(S)
        -- 0x00054554 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00054558 BEQ
        if S.R10 == S.R15 then S.pc = 0x54574 else S.pc = 0x5455c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54554] = 2

EsoDoom.AotBlocks[0x5455c] = function(S)
        -- 0x0005455c LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00054560 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00054564 JAL
        S.R1 = 0x54568
        S.pc = 0x545d4
        return
end
EsoDoom.AotBlockInsnCounts[0x5455c] = 3

EsoDoom.AotBlocks[0x54568] = function(S)
        -- 0x00054568 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0005456c SLTIU
        S.R10 = (S.R10 < 0x1) and 1 or 0
        -- 0x00054570 SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x00054574 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00054578 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0005457c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00054580 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54568] = 7

EsoDoom.AotBlocks[0x54574] = function(S)
        -- 0x00054574 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00054578 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0005457c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00054580 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54574] = 4

EsoDoom.AotBlocks[0x54584] = function(S)
        -- 0x00054584 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00054588 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0005458c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00054590 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00054594 SW
        S.mem[(S.R3 + (792))] = S.R0
        -- 0x00054598 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0005459c JAL
        S.R1 = 0x545a0
        S.pc = 0x63850
        return
end
EsoDoom.AotBlockInsnCounts[0x54584] = 7

EsoDoom.AotBlocks[0x545a0] = function(S)
        -- 0x000545a0 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000545a4 BEQ
        if S.R10 == S.R15 then S.pc = 0x545b8 else S.pc = 0x545a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x545a0] = 2

EsoDoom.AotBlocks[0x545a8] = function(S)
        -- 0x000545a8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000545ac LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000545b0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000545b4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x545a8] = 4

EsoDoom.AotBlocks[0x545b8] = function(S)
        -- 0x000545b8 LW
        S.R15 = S.mem[(S.R3 + (792))] or 0
        -- 0x000545bc BEQ
        if S.R15 == S.R0 then S.pc = 0x545a8 else S.pc = 0x545c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x545b8] = 2

EsoDoom.AotBlocks[0x545c0] = function(S)
        -- 0x000545c0 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000545c4 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x000545c8 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000545cc ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000545d0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x545c0] = 5

EsoDoom.AotBlocks[0x545d4] = function(S)
        -- 0x000545d4 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000545d8 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x000545dc ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000545e0 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000545e4 SW
        S.mem[(S.R3 + (792))] = S.R0
        -- 0x000545e8 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000545ec JAL
        S.R1 = 0x545f0
        S.pc = 0x638cc
        return
end
EsoDoom.AotBlockInsnCounts[0x545d4] = 7

EsoDoom.AotBlocks[0x545f0] = function(S)
        -- 0x000545f0 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000545f4 BEQ
        if S.R10 == S.R15 then S.pc = 0x54608 else S.pc = 0x545f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x545f0] = 2

EsoDoom.AotBlocks[0x545f8] = function(S)
        -- 0x000545f8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000545fc LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00054600 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00054604 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x545f8] = 4

EsoDoom.AotBlocks[0x54608] = function(S)
        -- 0x00054608 LW
        S.R15 = S.mem[(S.R3 + (792))] or 0
        -- 0x0005460c BEQ
        if S.R15 == S.R0 then S.pc = 0x545f8 else S.pc = 0x54610 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54608] = 2

EsoDoom.AotBlocks[0x54610] = function(S)
        -- 0x00054610 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00054614 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x00054618 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005461c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00054620 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54610] = 5

EsoDoom.AotBlocks[0x54624] = function(S)
        -- 0x00054624 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00054628 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0005462c SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00054630 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00054634 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00054638 ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0005463c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00054640 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00054644 SW
        S.mem[(S.R3 + (792))] = S.R0
        -- 0x00054648 JAL
        S.R1 = 0x5464c
        S.pc = 0x6390c
        return
end
EsoDoom.AotBlockInsnCounts[0x54624] = 10

EsoDoom.AotBlocks[0x5464c] = function(S)
        -- 0x0005464c ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00054650 BEQ
        if S.R10 == S.R15 then S.pc = 0x54664 else S.pc = 0x54654 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5464c] = 2

EsoDoom.AotBlocks[0x54654] = function(S)
        -- 0x00054654 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00054658 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005465c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00054660 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54654] = 4

EsoDoom.AotBlocks[0x54664] = function(S)
        -- 0x00054664 LW
        S.R15 = S.mem[(S.R3 + (792))] or 0
        -- 0x00054668 BEQ
        if S.R15 == S.R0 then S.pc = 0x54654 else S.pc = 0x5466c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54664] = 2

EsoDoom.AotBlocks[0x5466c] = function(S)
        -- 0x0005466c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00054670 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x00054674 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00054678 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0005467c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5466c] = 5

EsoDoom.AotBlocks[0x54680] = function(S)
        -- 0x00054680 LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00054684 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54680] = 2

EsoDoom.AotBlocks[0x54688] = function(S)
        -- 0x00054688 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0005468c SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00054690 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x00054694 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00054698 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x0005469c AUIPC
        S.R18 = 0x48469c
        -- 0x000546a0 ADDI
        S.R18 = BitAnd((S.R18 + (-1692)), 0xFFFFFFFF)
        -- 0x000546a4 AUIPC
        S.R8 = 0x4846a4
        -- 0x000546a8 ADDI
        S.R8 = BitAnd((S.R8 + (-1700)), 0xFFFFFFFF)
        -- 0x000546ac BEQ
        if S.R18 == S.R8 then S.pc = 0x546d0 else S.pc = 0x546b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54688] = 10

EsoDoom.AotBlocks[0x546b0] = function(S)
        -- 0x000546b0 SUB
        S.R18 = BitAnd((S.R18 - S.R8), 0xFFFFFFFF)
        -- 0x000546b4 SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x000546b8 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000546bc LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x000546c0 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x000546c4 ADDI
        S.R8 = BitAnd((S.R8 + (4)), 0xFFFFFFFF)
        -- 0x000546c8 JALR
        do local t = S.R15 + (0); S.R1 = 0x546cc; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x546b0] = 7

EsoDoom.AotBlocks[0x546d0] = function(S)
        -- 0x000546d0 AUIPC
        S.R18 = 0x4846d0
        -- 0x000546d4 ADDI
        S.R18 = BitAnd((S.R18 + (-1736)), 0xFFFFFFFF)
        -- 0x000546d8 AUIPC
        S.R8 = 0x4846d8
        -- 0x000546dc ADDI
        S.R8 = BitAnd((S.R8 + (-1752)), 0xFFFFFFFF)
        -- 0x000546e0 BEQ
        if S.R18 == S.R8 then S.pc = 0x54704 else S.pc = 0x546e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x546d0] = 5

EsoDoom.AotBlocks[0x546e4] = function(S)
        -- 0x000546e4 SUB
        S.R18 = BitAnd((S.R18 - S.R8), 0xFFFFFFFF)
        -- 0x000546e8 SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x000546ec ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000546f0 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x000546f4 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x000546f8 ADDI
        S.R8 = BitAnd((S.R8 + (4)), 0xFFFFFFFF)
        -- 0x000546fc JALR
        do local t = S.R15 + (0); S.R1 = 0x54700; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x546e4] = 7

EsoDoom.AotBlocks[0x54704] = function(S)
        -- 0x00054704 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00054708 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005470c LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00054710 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x00054714 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00054718 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54704] = 6

EsoDoom.AotBlocks[0x5471c] = function(S)
        -- 0x0005471c AUIPC
        S.R15 = 0x48471c
        -- 0x00054720 ADDI
        S.R15 = BitAnd((S.R15 + (-1808)), 0xFFFFFFFF)
        -- 0x00054724 AUIPC
        S.R14 = 0x484724
        -- 0x00054728 ADDI
        S.R14 = BitAnd((S.R14 + (-1820)), 0xFFFFFFFF)
        -- 0x0005472c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00054730 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00054734 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x00054738 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0005473c SRAI
        S.R9 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00054740 BEQ
        if S.R9 == S.R0 then S.pc = 0x5476c else S.pc = 0x54744 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5471c] = 10

EsoDoom.AotBlocks[0x54744] = function(S)
        -- 0x00054744 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00054748 AUIPC
        S.R8 = 0x484748
        -- 0x0005474c ADDI
        S.R8 = BitAnd((S.R8 + (-1860)), 0xFFFFFFFF)
        -- 0x00054750 ADD
        S.R8 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00054754 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x00054758 ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0005475c ADDI
        S.R8 = BitAnd((S.R8 + (-4)), 0xFFFFFFFF)
        -- 0x00054760 JALR
        do local t = S.R15 + (0); S.R1 = 0x54764; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54744] = 8

EsoDoom.AotBlocks[0x5476c] = function(S)
        -- 0x0005476c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00054770 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00054774 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00054778 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5476c] = 4

EsoDoom.AotBlocks[0x5477c] = function(S)
        -- 0x0005477c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5477c] = 1

EsoDoom.AotBlocks[0x54780] = function(S)
        -- 0x00054780 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54780] = 1

EsoDoom.AotBlocks[0x54784] = function(S)
        -- 0x00054784 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54784] = 1

EsoDoom.AotBlocks[0x54788] = function(S)
        -- 0x00054788 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54788] = 1

EsoDoom.AotBlocks[0x5478c] = function(S)
        -- 0x0005478c ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00054790 LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00054794 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00054798 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005479c JAL
        S.pc = 0x5e234
        return
end
EsoDoom.AotBlockInsnCounts[0x5478c] = 5

EsoDoom.AotBlocks[0x547a0] = function(S)
        -- 0x000547a0 BGEU
        if S.R11 >= S.R10 then S.pc = 0x547cc else S.pc = 0x547a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x547a0] = 1

EsoDoom.AotBlocks[0x547a4] = function(S)
        -- 0x000547a4 ADD
        S.R15 = BitAnd((S.R11 + S.R12), 0xFFFFFFFF)
        -- 0x000547a8 BGEU
        if S.R10 >= S.R15 then S.pc = 0x547cc else S.pc = 0x547ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x547a4] = 2

EsoDoom.AotBlocks[0x547ac] = function(S)
        -- 0x000547ac BEQ
        if S.R12 == S.R0 then S.pc = 0x547fc else S.pc = 0x547b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x547ac] = 1

EsoDoom.AotBlocks[0x547b0] = function(S)
        -- 0x000547b0 ADD
        S.R12 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x000547b4 LBU
        do local a = S.R15 + (-1); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000547b8 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x000547bc ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x000547c0 SB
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
        -- 0x000547c4 BNE
        if S.R10 ~= S.R12 then S.pc = 0x547b4 else S.pc = 0x547c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x547b0] = 6

EsoDoom.AotBlocks[0x547b4] = function(S)
        -- 0x000547b4 LBU
        do local a = S.R15 + (-1); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000547b8 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x000547bc ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x000547c0 SB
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
        -- 0x000547c4 BNE
        if S.R10 ~= S.R12 then S.pc = 0x547b4 else S.pc = 0x547c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x547b4] = 5

EsoDoom.AotBlocks[0x547c8] = function(S)
        -- 0x000547c8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x547c8] = 1

EsoDoom.AotBlocks[0x547cc] = function(S)
        -- 0x000547cc ADDI
        S.R15 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x000547d0 BLTU
        if S.R15 < S.R12 then S.pc = 0x54800 else S.pc = 0x547d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x547cc] = 2

EsoDoom.AotBlocks[0x547d4] = function(S)
        -- 0x000547d4 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000547d8 ADDI
        S.R13 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x000547dc BEQ
        if S.R12 == S.R0 then S.pc = 0x548bc else S.pc = 0x547e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x547d4] = 3

EsoDoom.AotBlocks[0x547d8] = function(S)
        -- 0x000547d8 ADDI
        S.R13 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x000547dc BEQ
        if S.R12 == S.R0 then S.pc = 0x548bc else S.pc = 0x547e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x547d8] = 2

EsoDoom.AotBlocks[0x547e0] = function(S)
        -- 0x000547e0 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x000547e4 ADD
        S.R13 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000547e8 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000547ec ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000547f0 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x000547f4 SB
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
        -- 0x000547f8 BNE
        if S.R15 ~= S.R13 then S.pc = 0x547e8 else S.pc = 0x547fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x547e0] = 7

EsoDoom.AotBlocks[0x547e8] = function(S)
        -- 0x000547e8 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000547ec ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000547f0 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x000547f4 SB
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
        -- 0x000547f8 BNE
        if S.R15 ~= S.R13 then S.pc = 0x547e8 else S.pc = 0x547fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x547e8] = 5

EsoDoom.AotBlocks[0x547fc] = function(S)
        -- 0x000547fc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x547fc] = 1

EsoDoom.AotBlocks[0x54800] = function(S)
        -- 0x00054800 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R10, S.R11), 0xFFFFFFFF)
        -- 0x00054804 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x3)
        -- 0x00054808 ADDI
        S.R17 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005480c BNE
        if S.R15 ~= S.R0 then S.pc = 0x548b0 else S.pc = 0x54810 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54800] = 4

EsoDoom.AotBlocks[0x54810] = function(S)
        -- 0x00054810 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R12, 4), 0xFFFFFFFF)
        -- 0x00054814 SLLI
        S.R16 = BitAnd((S.R15 * 16), 0xFFFFFFFF)
        -- 0x00054818 ADD
        S.R16 = BitAnd((S.R10 + S.R16), 0xFFFFFFFF)
        -- 0x0005481c ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00054820 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00054824 LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x00054828 ADDI
        S.R11 = BitAnd((S.R11 + (16)), 0xFFFFFFFF)
        -- 0x0005482c ADDI
        S.R14 = BitAnd((S.R14 + (16)), 0xFFFFFFFF)
        -- 0x00054830 SW
        S.mem[(S.R14 + (-16))] = S.R13
        -- 0x00054834 LW
        S.R13 = S.mem[(S.R11 + (-12))] or 0
        -- 0x00054838 SW
        S.mem[(S.R14 + (-12))] = S.R13
        -- 0x0005483c LW
        S.R13 = S.mem[(S.R11 + (-8))] or 0
        -- 0x00054840 SW
        S.mem[(S.R14 + (-8))] = S.R13
        -- 0x00054844 LW
        S.R13 = S.mem[(S.R11 + (-4))] or 0
        -- 0x00054848 SW
        S.mem[(S.R14 + (-4))] = S.R13
        -- 0x0005484c BNE
        if S.R14 ~= S.R16 then S.pc = 0x54824 else S.pc = 0x54850 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54810] = 16

EsoDoom.AotBlocks[0x54824] = function(S)
        -- 0x00054824 LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x00054828 ADDI
        S.R11 = BitAnd((S.R11 + (16)), 0xFFFFFFFF)
        -- 0x0005482c ADDI
        S.R14 = BitAnd((S.R14 + (16)), 0xFFFFFFFF)
        -- 0x00054830 SW
        S.mem[(S.R14 + (-16))] = S.R13
        -- 0x00054834 LW
        S.R13 = S.mem[(S.R11 + (-12))] or 0
        -- 0x00054838 SW
        S.mem[(S.R14 + (-12))] = S.R13
        -- 0x0005483c LW
        S.R13 = S.mem[(S.R11 + (-8))] or 0
        -- 0x00054840 SW
        S.mem[(S.R14 + (-8))] = S.R13
        -- 0x00054844 LW
        S.R13 = S.mem[(S.R11 + (-4))] or 0
        -- 0x00054848 SW
        S.mem[(S.R14 + (-4))] = S.R13
        -- 0x0005484c BNE
        if S.R14 ~= S.R16 then S.pc = 0x54824 else S.pc = 0x54850 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54824] = 11

EsoDoom.AotBlocks[0x54850] = function(S)
        -- 0x00054850 SLLI
        S.R15 = BitAnd((S.R15 * 16), 0xFFFFFFFF)
        -- 0x00054854 ADD
        S.R14 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x00054858 ADDI
        S.R11 = BitAnd((S.R14 + (16)), 0xFFFFFFFF)
        -- 0x0005485c ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00054860 ANDI
        S.R16 = EsoDoom.BitAnd(S.R12, 0xc)
        -- 0x00054864 ADDI
        S.R15 = BitAnd((S.R15 + (16)), 0xFFFFFFFF)
        -- 0x00054868 ADDI
        S.R28 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005486c ANDI
        S.R13 = EsoDoom.BitAnd(S.R12, 0xf)
        -- 0x00054870 BEQ
        if S.R16 == S.R0 then S.pc = 0x548c0 else S.pc = 0x54874 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54850] = 9

EsoDoom.AotBlocks[0x54874] = function(S)
        -- 0x00054874 ADDI
        S.R13 = BitAnd((S.R13 + (-4)), 0xFFFFFFFF)
        -- 0x00054878 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0xfffffffc)
        -- 0x0005487c ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00054880 ADDI
        S.R14 = BitAnd((S.R14 + (20)), 0xFFFFFFFF)
        -- 0x00054884 SUB
        S.R16 = BitAnd((S.R10 - S.R17), 0xFFFFFFFF)
        -- 0x00054888 LW
        S.R6 = S.mem[(S.R11 + (0))] or 0
        -- 0x0005488c ADD
        S.R17 = BitAnd((S.R11 + S.R16), 0xFFFFFFFF)
        -- 0x00054890 ADDI
        S.R11 = BitAnd((S.R11 + (4)), 0xFFFFFFFF)
        -- 0x00054894 SW
        S.mem[(S.R17 + (0))] = S.R6
        -- 0x00054898 BNE
        if S.R11 ~= S.R14 then S.pc = 0x54888 else S.pc = 0x5489c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54874] = 10

EsoDoom.AotBlocks[0x54888] = function(S)
        -- 0x00054888 LW
        S.R6 = S.mem[(S.R11 + (0))] or 0
        -- 0x0005488c ADD
        S.R17 = BitAnd((S.R11 + S.R16), 0xFFFFFFFF)
        -- 0x00054890 ADDI
        S.R11 = BitAnd((S.R11 + (4)), 0xFFFFFFFF)
        -- 0x00054894 SW
        S.mem[(S.R17 + (0))] = S.R6
        -- 0x00054898 BNE
        if S.R11 ~= S.R14 then S.pc = 0x54888 else S.pc = 0x5489c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54888] = 5

EsoDoom.AotBlocks[0x5489c] = function(S)
        -- 0x0005489c ADDI
        S.R14 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x000548a0 ADD
        S.R11 = BitAnd((S.R14 + S.R28), 0xFFFFFFFF)
        -- 0x000548a4 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000548a8 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x3)
        -- 0x000548ac JAL
        S.pc = 0x547d8
        return
end
EsoDoom.AotBlockInsnCounts[0x5489c] = 5

EsoDoom.AotBlocks[0x548b0] = function(S)
        -- 0x000548b0 ADDI
        S.R13 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x000548b4 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000548b8 JAL
        S.pc = 0x547e0
        return
end
EsoDoom.AotBlockInsnCounts[0x548b0] = 3

EsoDoom.AotBlocks[0x548bc] = function(S)
        -- 0x000548bc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x548bc] = 1

EsoDoom.AotBlocks[0x548c0] = function(S)
        -- 0x000548c0 ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000548c4 JAL
        S.pc = 0x547d8
        return
end
EsoDoom.AotBlockInsnCounts[0x548c0] = 2

EsoDoom.AotBlocks[0x548c8] = function(S)
        -- 0x000548c8 ADDI
        S.R6 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x000548cc ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000548d0 BGEU
        if S.R6 >= S.R12 then S.pc = 0x5490c else S.pc = 0x548d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x548c8] = 3

EsoDoom.AotBlocks[0x548d4] = function(S)
        -- 0x000548d4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xf)
        -- 0x000548d8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x54978 else S.pc = 0x548dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x548d4] = 2

EsoDoom.AotBlocks[0x548dc] = function(S)
        -- 0x000548dc BNE
        if S.R11 ~= S.R0 then S.pc = 0x54960 else S.pc = 0x548e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x548dc] = 1

EsoDoom.AotBlocks[0x548e0] = function(S)
        -- 0x000548e0 ANDI
        S.R13 = EsoDoom.BitAnd(S.R12, 0xfffffff0)
        -- 0x000548e4 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xf)
        -- 0x000548e8 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x000548ec SW
        S.mem[(S.R14 + (0))] = S.R11
        -- 0x000548f0 SW
        S.mem[(S.R14 + (4))] = S.R11
        -- 0x000548f4 SW
        S.mem[(S.R14 + (8))] = S.R11
        -- 0x000548f8 SW
        S.mem[(S.R14 + (12))] = S.R11
        -- 0x000548fc ADDI
        S.R14 = BitAnd((S.R14 + (16)), 0xFFFFFFFF)
        -- 0x00054900 BLTU
        if S.R14 < S.R13 then S.pc = 0x548ec else S.pc = 0x54904 end
        return
end
EsoDoom.AotBlockInsnCounts[0x548e0] = 9

EsoDoom.AotBlocks[0x548ec] = function(S)
        -- 0x000548ec SW
        S.mem[(S.R14 + (0))] = S.R11
        -- 0x000548f0 SW
        S.mem[(S.R14 + (4))] = S.R11
        -- 0x000548f4 SW
        S.mem[(S.R14 + (8))] = S.R11
        -- 0x000548f8 SW
        S.mem[(S.R14 + (12))] = S.R11
        -- 0x000548fc ADDI
        S.R14 = BitAnd((S.R14 + (16)), 0xFFFFFFFF)
        -- 0x00054900 BLTU
        if S.R14 < S.R13 then S.pc = 0x548ec else S.pc = 0x54904 end
        return
end
EsoDoom.AotBlockInsnCounts[0x548ec] = 6

EsoDoom.AotBlocks[0x54904] = function(S)
        -- 0x00054904 BNE
        if S.R12 ~= S.R0 then S.pc = 0x5490c else S.pc = 0x54908 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54904] = 1

EsoDoom.AotBlocks[0x54908] = function(S)
        -- 0x00054908 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54908] = 1

EsoDoom.AotBlocks[0x5490c] = function(S)
        -- 0x0005490c SUB
        S.R13 = BitAnd((S.R6 - S.R12), 0xFFFFFFFF)
        -- 0x00054910 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00054914 AUIPC
        S.R5 = 0x54914
        -- 0x00054918 ADD
        S.R13 = BitAnd((S.R13 + S.R5), 0xFFFFFFFF)
        -- 0x0005491c JALR
        do local t = S.R13 + (12); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5490c] = 5

EsoDoom.AotBlocks[0x54960] = function(S)
        -- 0x00054960 ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0xff)
        -- 0x00054964 SLLI
        S.R13 = BitAnd((S.R11 * 256), 0xFFFFFFFF)
        -- 0x00054968 OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R11, S.R13), 0xFFFFFFFF)
        -- 0x0005496c SLLI
        S.R13 = BitAnd((S.R11 * 65536), 0xFFFFFFFF)
        -- 0x00054970 OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R11, S.R13), 0xFFFFFFFF)
        -- 0x00054974 JAL
        S.pc = 0x548e0
        return
end
EsoDoom.AotBlockInsnCounts[0x54960] = 6

EsoDoom.AotBlocks[0x54978] = function(S)
        -- 0x00054978 SLLI
        S.R13 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0005497c AUIPC
        S.R5 = 0x5497c
        -- 0x00054980 ADD
        S.R13 = BitAnd((S.R13 + S.R5), 0xFFFFFFFF)
        -- 0x00054984 ADDI
        S.R5 = BitAnd((S.R1 + (0)), 0xFFFFFFFF)
        -- 0x00054988 JALR
        do local t = S.R13 + (-96); S.R1 = 0x5498c; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54978] = 5

EsoDoom.AotBlocks[0x549a4] = function(S)
        -- 0x000549a4 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x000549a8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x3)
        -- 0x000549ac ADD
        S.R17 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x000549b0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x54a1c else S.pc = 0x549b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x549a4] = 4

EsoDoom.AotBlocks[0x549b4] = function(S)
        -- 0x000549b4 SLTIU
        S.R12 = (S.R12 < 0x4) and 1 or 0
        -- 0x000549b8 BNE
        if S.R12 ~= S.R0 then S.pc = 0x54a1c else S.pc = 0x549bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x549b4] = 2

EsoDoom.AotBlocks[0x549bc] = function(S)
        -- 0x000549bc ANDI
        S.R15 = EsoDoom.BitAnd(S.R10, 0x3)
        -- 0x000549c0 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000549c4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x54a98 else S.pc = 0x549c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x549bc] = 3

EsoDoom.AotBlocks[0x549c8] = function(S)
        -- 0x000549c8 ANDI
        S.R12 = EsoDoom.BitAnd(S.R17, 0xfffffffc)
        -- 0x000549cc SUB
        S.R13 = BitAnd((S.R12 - S.R14), 0xFFFFFFFF)
        -- 0x000549d0 ADDI
        S.R15 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x000549d4 BLT
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x54a3c else S.pc = 0x549d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x549c8] = 4

EsoDoom.AotBlocks[0x549d8] = function(S)
        -- 0x000549d8 ADDI
        S.R13 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000549dc ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000549e0 BGEU
        if S.R14 >= S.R12 then S.pc = 0x54a14 else S.pc = 0x549e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x549d8] = 3

EsoDoom.AotBlocks[0x549e4] = function(S)
        -- 0x000549e4 LW
        S.R16 = S.mem[(S.R13 + (0))] or 0
        -- 0x000549e8 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x000549ec ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x000549f0 SW
        S.mem[(S.R15 + (-4))] = S.R16
        -- 0x000549f4 BLTU
        if S.R15 < S.R12 then S.pc = 0x549e4 else S.pc = 0x549f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x549e4] = 5

EsoDoom.AotBlocks[0x549f8] = function(S)
        -- 0x000549f8 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x000549fc SUB
        S.R12 = BitAnd((S.R12 - S.R14), 0xFFFFFFFF)
        -- 0x00054a00 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xfffffffc)
        -- 0x00054a04 ADDI
        S.R11 = BitAnd((S.R11 + (4)), 0xFFFFFFFF)
        -- 0x00054a08 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00054a0c ADD
        S.R11 = BitAnd((S.R11 + S.R12), 0xFFFFFFFF)
        -- 0x00054a10 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00054a14 BLTU
        if S.R14 < S.R17 then S.pc = 0x54a24 else S.pc = 0x54a18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x549f8] = 8

EsoDoom.AotBlocks[0x54a14] = function(S)
        -- 0x00054a14 BLTU
        if S.R14 < S.R17 then S.pc = 0x54a24 else S.pc = 0x54a18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54a14] = 1

EsoDoom.AotBlocks[0x54a18] = function(S)
        -- 0x00054a18 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54a18] = 1

EsoDoom.AotBlocks[0x54a1c] = function(S)
        -- 0x00054a1c ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00054a20 BGEU
        if S.R10 >= S.R17 then S.pc = 0x54a18 else S.pc = 0x54a24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54a1c] = 2

EsoDoom.AotBlocks[0x54a24] = function(S)
        -- 0x00054a24 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054a28 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00054a2c ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00054a30 SB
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
        -- 0x00054a34 BNE
        if S.R17 ~= S.R14 then S.pc = 0x54a24 else S.pc = 0x54a38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54a24] = 5

EsoDoom.AotBlocks[0x54a38] = function(S)
        -- 0x00054a38 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54a38] = 1

