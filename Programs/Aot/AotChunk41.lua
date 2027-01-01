-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x5f3c8] = function(S)
        -- 0x0005f3c8 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x0005f3cc ADDI
        S.R11 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0005f3d0 SW
        S.mem[(S.R12 + (0))] = S.R11
        -- 0x0005f3d4 SB
        do local a = S.R13 + (-1)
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
        -- 0x0005f3d8 LW
        S.R15 = S.mem[(S.R12 + (4))] or 0
        -- 0x0005f3dc ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005f3e0 SW
        S.mem[(S.R12 + (4))] = S.R15
        -- 0x0005f3e4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005f3e8 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005f3ec ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0005f3f0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f3c8] = 11

EsoDoom.AotBlocks[0x5f3e4] = function(S)
        -- 0x0005f3e4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005f3e8 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005f3ec ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0005f3f0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f3e4] = 4

EsoDoom.AotBlocks[0x5f3f4] = function(S)
        -- 0x0005f3f4 LW
        S.R10 = S.mem[(S.R12 + (16))] or 0
        -- 0x0005f3f8 LW
        S.R15 = S.mem[(S.R12 + (0))] or 0
        -- 0x0005f3fc BEQ
        if S.R10 == S.R0 then S.pc = 0x5f40c else S.pc = 0x5f400 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f3f4] = 3

EsoDoom.AotBlocks[0x5f400] = function(S)
        -- 0x0005f400 BGEU
        if S.R10 >= S.R15 then S.pc = 0x5f40c else S.pc = 0x5f404 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f400] = 1

EsoDoom.AotBlocks[0x5f404] = function(S)
        -- 0x0005f404 LBU
        do local a = S.R15 + (-1); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005f408 BEQ
        if S.R10 == S.R14 then S.pc = 0x5f440 else S.pc = 0x5f40c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f404] = 2

EsoDoom.AotBlocks[0x5f40c] = function(S)
        -- 0x0005f40c ADDI
        S.R6 = BitAnd((S.R12 + (64)), 0xFFFFFFFF)
        -- 0x0005f410 ADDI
        S.R17 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0005f414 ADDI
        S.R16 = BitAnd((S.R12 + (66)), 0xFFFFFFFF)
        -- 0x0005f418 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005f41c SW
        S.mem[(S.R12 + (4))] = S.R10
        -- 0x0005f420 SW
        S.mem[(S.R12 + (60))] = S.R13
        -- 0x0005f424 SW
        S.mem[(S.R12 + (56))] = S.R15
        -- 0x0005f428 SB
        do local a = S.R12 + (66)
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
        -- 0x0005f42c SW
        S.mem[(S.R12 + (48))] = S.R6
        -- 0x0005f430 SW
        S.mem[(S.R12 + (52))] = S.R17
        -- 0x0005f434 SW
        S.mem[(S.R12 + (0))] = S.R16
        -- 0x0005f438 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005f43c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f40c] = 13

EsoDoom.AotBlocks[0x5f440] = function(S)
        -- 0x0005f440 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0005f444 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0005f448 SW
        S.mem[(S.R12 + (0))] = S.R15
        -- 0x0005f44c SW
        S.mem[(S.R12 + (4))] = S.R13
        -- 0x0005f450 JAL
        S.pc = 0x5f394
        return
end
EsoDoom.AotBlockInsnCounts[0x5f440] = 5

EsoDoom.AotBlocks[0x5f454] = function(S)
        -- 0x0005f454 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005f458 JAL
        S.pc = 0x5f394
        return
end
EsoDoom.AotBlockInsnCounts[0x5f454] = 2

EsoDoom.AotBlocks[0x5f45c] = function(S)
        -- 0x0005f45c ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005f460 JAL
        S.pc = 0x5f3e4
        return
end
EsoDoom.AotBlockInsnCounts[0x5f45c] = 2

EsoDoom.AotBlocks[0x5f464] = function(S)
        -- 0x0005f464 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005f468 LW
        S.R11 = S.mem[(S.R11 + (48))] or 0
        -- 0x0005f46c BEQ
        if S.R11 == S.R0 then S.pc = 0x5f4f0 else S.pc = 0x5f470 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f464] = 3

EsoDoom.AotBlocks[0x5f470] = function(S)
        -- 0x0005f470 ADDI
        S.R14 = BitAnd((S.R15 + (64)), 0xFFFFFFFF)
        -- 0x0005f474 BEQ
        if S.R11 == S.R14 then S.pc = 0x5f4b4 else S.pc = 0x5f478 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f470] = 2

EsoDoom.AotBlocks[0x5f478] = function(S)
        -- 0x0005f478 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0005f47c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0005f480 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0005f484 JAL
        S.R1 = 0x5f488
        S.pc = 0x56678
        return
end
EsoDoom.AotBlockInsnCounts[0x5f478] = 4

EsoDoom.AotBlocks[0x5f488] = function(S)
        -- 0x0005f488 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005f48c LW
        S.R14 = S.mem[(S.R15 + (60))] or 0
        -- 0x0005f490 SW
        S.mem[(S.R15 + (48))] = S.R0
        -- 0x0005f494 SW
        S.mem[(S.R15 + (4))] = S.R14
        -- 0x0005f498 BEQ
        if S.R14 == S.R0 then S.pc = 0x5f4d4 else S.pc = 0x5f49c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f488] = 5

EsoDoom.AotBlocks[0x5f49c] = function(S)
        -- 0x0005f49c LW
        S.R14 = S.mem[(S.R15 + (56))] or 0
        -- 0x0005f4a0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005f4a4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005f4a8 SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x0005f4ac ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0005f4b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f49c] = 6

EsoDoom.AotBlocks[0x5f4a4] = function(S)
        -- 0x0005f4a4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005f4a8 SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x0005f4ac ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0005f4b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f4a4] = 4

EsoDoom.AotBlocks[0x5f4b4] = function(S)
        -- 0x0005f4b4 LW
        S.R14 = S.mem[(S.R15 + (60))] or 0
        -- 0x0005f4b8 SW
        S.mem[(S.R15 + (48))] = S.R0
        -- 0x0005f4bc SW
        S.mem[(S.R15 + (4))] = S.R14
        -- 0x0005f4c0 BEQ
        if S.R14 == S.R0 then S.pc = 0x5f4f0 else S.pc = 0x5f4c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f4b4] = 4

EsoDoom.AotBlocks[0x5f4c4] = function(S)
        -- 0x0005f4c4 LW
        S.R14 = S.mem[(S.R15 + (56))] or 0
        -- 0x0005f4c8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005f4cc SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x0005f4d0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f4c4] = 4

EsoDoom.AotBlocks[0x5f4cc] = function(S)
        -- 0x0005f4cc SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x0005f4d0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f4cc] = 2

EsoDoom.AotBlocks[0x5f4d4] = function(S)
        -- 0x0005f4d4 LHU
        do local a = S.R15 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R13 = h end
        -- 0x0005f4d8 LW
        S.R14 = S.mem[(S.R15 + (16))] or 0
        -- 0x0005f4dc SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x0005f4e0 ORI
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, 0x20), 0xFFFFFFFF)
        -- 0x0005f4e4 SH
        do local a = S.R15 + (12)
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
        -- 0x0005f4e8 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005f4ec JAL
        S.pc = 0x5f4a4
        return
end
EsoDoom.AotBlockInsnCounts[0x5f4d4] = 7

EsoDoom.AotBlocks[0x5f4f0] = function(S)
        -- 0x0005f4f0 LHU
        do local a = S.R15 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R13 = h end
        -- 0x0005f4f4 LW
        S.R14 = S.mem[(S.R15 + (16))] or 0
        -- 0x0005f4f8 SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x0005f4fc ORI
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, 0x20), 0xFFFFFFFF)
        -- 0x0005f500 SH
        do local a = S.R15 + (12)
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
        -- 0x0005f504 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005f508 JAL
        S.pc = 0x5f4cc
        return
end
EsoDoom.AotBlockInsnCounts[0x5f4f0] = 7

EsoDoom.AotBlocks[0x5f50c] = function(S)
        -- 0x0005f50c ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0005f510 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0005f514 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0005f518 ADDI
        S.R18 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005f51c ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005f520 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005f524 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0005f528 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0005f52c SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0005f530 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x0005f534 SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x0005f538 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0005f53c ADDI
        S.R24 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005f540 ADDI
        S.R23 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0005f544 ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005f548 JAL
        S.R1 = 0x5f54c
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x5f50c] = 16

EsoDoom.AotBlocks[0x5f54c] = function(S)
        -- 0x0005f54c ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005f550 BEQ
        if S.R10 == S.R0 then S.pc = 0x5f604 else S.pc = 0x5f554 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f54c] = 2

EsoDoom.AotBlocks[0x5f554] = function(S)
        -- 0x0005f554 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0005f558 LW
        S.R9 = S.mem[(S.R8 + (4))] or 0
        -- 0x0005f55c SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x0005f560 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x0005f564 LW
        S.R11 = S.mem[(S.R8 + (0))] or 0
        -- 0x0005f568 ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005f56c ADDI
        S.R21 = BitAnd((S.R8 + (64)), 0xFFFFFFFF)
        -- 0x0005f570 BGEU
        if S.R9 >= S.R10 then S.pc = 0x5f5d0 else S.pc = 0x5f574 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f554] = 8

EsoDoom.AotBlocks[0x5f574] = function(S)
        -- 0x0005f574 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005f578 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005f57c JAL
        S.R1 = 0x5f580
        S.pc = 0x549a4
        return
end
EsoDoom.AotBlockInsnCounts[0x5f574] = 3

EsoDoom.AotBlocks[0x5f580] = function(S)
        -- 0x0005f580 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x0005f584 LW
        S.R14 = S.mem[(S.R8 + (48))] or 0
        -- 0x0005f588 SW
        S.mem[(S.R8 + (4))] = S.R0
        -- 0x0005f58c ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x0005f590 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x0005f594 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005f598 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005f59c BEQ
        if S.R14 == S.R0 then S.pc = 0x5f62c else S.pc = 0x5f5a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f580] = 8

EsoDoom.AotBlocks[0x5f5a0] = function(S)
        -- 0x0005f5a0 BEQ
        if S.R14 == S.R21 then S.pc = 0x5f5a8 else S.pc = 0x5f5a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f5a0] = 1

EsoDoom.AotBlocks[0x5f5a4] = function(S)
        -- 0x0005f5a4 JAL
        S.R1 = 0x5f5a8
        S.pc = 0x56678
        return
end
EsoDoom.AotBlockInsnCounts[0x5f5a4] = 1

EsoDoom.AotBlocks[0x5f5a8] = function(S)
        -- 0x0005f5a8 LW
        S.R15 = S.mem[(S.R8 + (60))] or 0
        -- 0x0005f5ac SW
        S.mem[(S.R8 + (48))] = S.R0
        -- 0x0005f5b0 ADD
        S.R18 = BitAnd((S.R18 + S.R9), 0xFFFFFFFF)
        -- 0x0005f5b4 SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x0005f5b8 BEQ
        if S.R15 == S.R0 then S.pc = 0x5f62c else S.pc = 0x5f5bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f5a8] = 5

EsoDoom.AotBlocks[0x5f5bc] = function(S)
        -- 0x0005f5bc LW
        S.R11 = S.mem[(S.R8 + (56))] or 0
        -- 0x0005f5c0 SUB
        S.R22 = BitAnd((S.R22 - S.R9), 0xFFFFFFFF)
        -- 0x0005f5c4 ADDI
        S.R9 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005f5c8 SW
        S.mem[(S.R8 + (0))] = S.R11
        -- 0x0005f5cc BLTU
        if S.R15 < S.R22 then S.pc = 0x5f574 else S.pc = 0x5f5d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f5bc] = 5

EsoDoom.AotBlocks[0x5f5d0] = function(S)
        -- 0x0005f5d0 ADDI
        S.R12 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005f5d4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005f5d8 JAL
        S.R1 = 0x5f5dc
        S.pc = 0x549a4
        return
end
EsoDoom.AotBlockInsnCounts[0x5f5d0] = 3

EsoDoom.AotBlocks[0x5f5dc] = function(S)
        -- 0x0005f5dc LW
        S.R14 = S.mem[(S.R8 + (4))] or 0
        -- 0x0005f5e0 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x0005f5e4 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0005f5e8 SUB
        S.R14 = BitAnd((S.R14 - S.R22), 0xFFFFFFFF)
        -- 0x0005f5ec ADD
        S.R15 = BitAnd((S.R15 + S.R22), 0xFFFFFFFF)
        -- 0x0005f5f0 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0005f5f4 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0005f5f8 ADDI
        S.R19 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005f5fc SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x0005f600 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x0005f604 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0005f608 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0005f60c LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005f610 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0005f614 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005f618 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005f61c ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0005f620 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005f624 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0005f628 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f5dc] = 20

EsoDoom.AotBlocks[0x5f604] = function(S)
        -- 0x0005f604 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0005f608 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0005f60c LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005f610 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0005f614 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005f618 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005f61c ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0005f620 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005f624 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0005f628 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f604] = 10

EsoDoom.AotBlocks[0x5f62c] = function(S)
        -- 0x0005f62c LHU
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
        -- 0x0005f630 LW
        S.R14 = S.mem[(S.R8 + (16))] or 0
        -- 0x0005f634 ADD
        S.R10 = BitAnd((S.R9 + S.R19), 0xFFFFFFFF)
        -- 0x0005f638 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x20), 0xFFFFFFFF)
        -- 0x0005f63c SUB
        S.R10 = BitAnd((S.R10 - S.R22), 0xFFFFFFFF)
        -- 0x0005f640 SW
        S.mem[(S.R8 + (4))] = S.R0
        -- 0x0005f644 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005f648 SH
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
        -- 0x0005f64c SW
        S.mem[(S.R8 + (0))] = S.R14
        -- 0x0005f650 JAL
        S.R1 = 0x5f654
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x5f62c] = 10

EsoDoom.AotBlocks[0x5f654] = function(S)
        -- 0x0005f654 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005f658 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0005f65c LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0005f660 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0005f664 JAL
        S.pc = 0x5f604
        return
end
EsoDoom.AotBlockInsnCounts[0x5f654] = 5

EsoDoom.AotBlocks[0x5f668] = function(S)
        -- 0x0005f668 ADDI
        S.R2 = BitAnd((S.R2 + (-336)), 0xFFFFFFFF)
        -- 0x0005f66c SW
        S.mem[(S.R2 + (328))] = S.R8
        -- 0x0005f670 SW
        S.mem[(S.R2 + (312))] = S.R20
        -- 0x0005f674 SW
        S.mem[(S.R2 + (304))] = S.R22
        -- 0x0005f678 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005f67c ADDI
        S.R20 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005f680 ADDI
        S.R22 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005f684 ADDI
        S.R10 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0005f688 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0005f68c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005f690 SW
        S.mem[(S.R2 + (288))] = S.R26
        -- 0x0005f694 SW
        S.mem[(S.R2 + (332))] = S.R1
        -- 0x0005f698 ADDI
        S.R26 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0005f69c JAL
        S.R1 = 0x5f6a0
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x5f668] = 14

EsoDoom.AotBlocks[0x5f6a0] = function(S)
        -- 0x0005f6a0 BEQ
        if S.R8 == S.R0 then S.pc = 0x5f6b0 else S.pc = 0x5f6a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f6a0] = 1

EsoDoom.AotBlocks[0x5f6a4] = function(S)
        -- 0x0005f6a4 LW
        S.R15 = S.mem[(S.R8 + (52))] or 0
        -- 0x0005f6a8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5f6b0 else S.pc = 0x5f6ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f6a4] = 2

EsoDoom.AotBlocks[0x5f6ac] = function(S)
        -- 0x0005f6ac JAL
        S.pc = 0x60ba0
        return
end
EsoDoom.AotBlockInsnCounts[0x5f6ac] = 1

EsoDoom.AotBlocks[0x5f6b0] = function(S)
        -- 0x0005f6b0 LW
        S.R14 = S.mem[(S.R20 + (100))] or 0
        -- 0x0005f6b4 LH
        do local a = S.R20 + (12); local m = a % 4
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
        -- 0x0005f6b8 ANDI
        S.R13 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x0005f6bc BEQ
        if S.R13 == S.R0 then S.pc = 0x5fa8c else S.pc = 0x5f6c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f6b0] = 4

EsoDoom.AotBlocks[0x5f6c0] = function(S)
        -- 0x0005f6c0 SLLI
        S.R13 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x0005f6c4 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x60650 else S.pc = 0x5f6c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f6c0] = 2

EsoDoom.AotBlocks[0x5f6c8] = function(S)
        -- 0x0005f6c8 LUI
        S.R13 = 0xffffe000
        -- 0x0005f6cc ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0005f6d0 LUI
        S.R12 = 0x2000
        -- 0x0005f6d4 AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R13)
        -- 0x0005f6d8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x0005f6dc SW
        S.mem[(S.R20 + (100))] = S.R14
        -- 0x0005f6e0 SH
        do local a = S.R20 + (12)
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
        -- 0x0005f6e4 SLLI
        S.R15 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x0005f6e8 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f6f0 else S.pc = 0x5f6ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f6c8] = 9

EsoDoom.AotBlocks[0x5f6e4] = function(S)
        -- 0x0005f6e4 SLLI
        S.R15 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x0005f6e8 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f6f0 else S.pc = 0x5f6ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f6e4] = 2

EsoDoom.AotBlocks[0x5f6ec] = function(S)
        -- 0x0005f6ec JAL
        S.pc = 0x60e60
        return
end
EsoDoom.AotBlockInsnCounts[0x5f6ec] = 1

EsoDoom.AotBlocks[0x5f6f0] = function(S)
        -- 0x0005f6f0 LH
        do local a = S.R20 + (12); local m = a % 4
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
        -- 0x0005f6f4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x8)
        -- 0x0005f6f8 BEQ
        if S.R14 == S.R0 then S.pc = 0x5f95c else S.pc = 0x5f6fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f6f0] = 3

EsoDoom.AotBlocks[0x5f6f4] = function(S)
        -- 0x0005f6f4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x8)
        -- 0x0005f6f8 BEQ
        if S.R14 == S.R0 then S.pc = 0x5f95c else S.pc = 0x5f6fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f6f4] = 2

EsoDoom.AotBlocks[0x5f6fc] = function(S)
        -- 0x0005f6fc LW
        S.R14 = S.mem[(S.R20 + (16))] or 0
        -- 0x0005f700 BEQ
        if S.R14 == S.R0 then S.pc = 0x5f95c else S.pc = 0x5f704 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f6fc] = 2

EsoDoom.AotBlocks[0x5f704] = function(S)
        -- 0x0005f704 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x1a)
        -- 0x0005f708 ADDI
        S.R13 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0005f70c BEQ
        if S.R14 == S.R13 then S.pc = 0x5f980 else S.pc = 0x5f710 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f704] = 3

EsoDoom.AotBlocks[0x5f710] = function(S)
        -- 0x0005f710 SW
        S.mem[(S.R2 + (308))] = S.R21
        -- 0x0005f714 ADDI
        S.R21 = BitAnd((S.R2 + (108)), 0xFFFFFFFF)
        -- 0x0005f718 SW
        S.mem[(S.R2 + (324))] = S.R9
        -- 0x0005f71c SW
        S.mem[(S.R2 + (320))] = S.R18
        -- 0x0005f720 SW
        S.mem[(S.R2 + (316))] = S.R19
        -- 0x0005f724 SW
        S.mem[(S.R2 + (300))] = S.R23
        -- 0x0005f728 SW
        S.mem[(S.R2 + (284))] = S.R27
        -- 0x0005f72c SW
        S.mem[(S.R2 + (12))] = S.R20
        -- 0x0005f730 SW
        S.mem[(S.R2 + (296))] = S.R24
        -- 0x0005f734 SW
        S.mem[(S.R2 + (292))] = S.R25
        -- 0x0005f738 SW
        S.mem[(S.R2 + (104))] = S.R0
        -- 0x0005f73c SW
        S.mem[(S.R2 + (100))] = S.R0
        -- 0x0005f740 SW
        S.mem[(S.R2 + (96))] = S.R21
        -- 0x0005f744 ADDI
        S.R27 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005f748 SW
        S.mem[(S.R2 + (36))] = S.R0
        -- 0x0005f74c SW
        S.mem[(S.R2 + (40))] = S.R0
        -- 0x0005f750 SW
        S.mem[(S.R2 + (44))] = S.R0
        -- 0x0005f754 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x0005f758 AUIPC
        S.R9 = 0x491758
        -- 0x0005f75c ADDI
        S.R9 = BitAnd((S.R9 + (-1400)), 0xFFFFFFFF)
        -- 0x0005f760 ADDI
        S.R19 = BitAnd((S.R0 + (37)), 0xFFFFFFFF)
        -- 0x0005f764 AUIPC
        S.R23 = 0x480764
        -- 0x0005f768 ADDI
        S.R23 = BitAnd((S.R23 + (-496)), 0xFFFFFFFF)
        -- 0x0005f76c ADDI
        S.R18 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005f770 ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005f774 ADDI
        S.R25 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005f778 LW
        S.R22 = S.mem[(S.R9 + (228))] or 0
        -- 0x0005f77c JAL
        S.R1 = 0x5f780
        S.pc = 0x54368
        return
end
EsoDoom.AotBlockInsnCounts[0x5f710] = 28

EsoDoom.AotBlocks[0x5f774] = function(S)
        -- 0x0005f774 ADDI
        S.R25 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005f778 LW
        S.R22 = S.mem[(S.R9 + (228))] or 0
        -- 0x0005f77c JAL
        S.R1 = 0x5f780
        S.pc = 0x54368
        return
end
EsoDoom.AotBlockInsnCounts[0x5f774] = 3

EsoDoom.AotBlocks[0x5f780] = function(S)
        -- 0x0005f780 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005f784 ADDI
        S.R14 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0005f788 ADDI
        S.R12 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0005f78c ADDI
        S.R11 = BitAnd((S.R2 + (72)), 0xFFFFFFFF)
        -- 0x0005f790 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005f794 JALR
        do local t = S.R22 + (0); S.R1 = 0x5f798; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f780] = 6

EsoDoom.AotBlocks[0x5f7d8] = function(S)
        -- 0x0005f7d8 ADDI
        S.R20 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x0005f7dc ADDI
        S.R15 = BitAnd((S.R12 + (-32)), 0xFFFFFFFF)
        -- 0x0005f7e0 BLTU
        if S.R24 < S.R15 then S.pc = 0x5f82c else S.pc = 0x5f7e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f7d8] = 3

EsoDoom.AotBlocks[0x5f7dc] = function(S)
        -- 0x0005f7dc ADDI
        S.R15 = BitAnd((S.R12 + (-32)), 0xFFFFFFFF)
        -- 0x0005f7e0 BLTU
        if S.R24 < S.R15 then S.pc = 0x5f82c else S.pc = 0x5f7e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f7dc] = 2

EsoDoom.AotBlocks[0x5f7e4] = function(S)
        -- 0x0005f7e4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0005f7e8 ADD
        S.R15 = BitAnd((S.R15 + S.R23), 0xFFFFFFFF)
        -- 0x0005f7ec LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0005f7f0 ADD
        S.R15 = BitAnd((S.R15 + S.R23), 0xFFFFFFFF)
        -- 0x0005f7f4 JALR
        do local t = S.R15 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f7e4] = 5

EsoDoom.AotBlocks[0x5f82c] = function(S)
        -- 0x0005f82c ADDI
        S.R17 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005f830 ADDI
        S.R6 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0005f834 BEQ
        if S.R12 == S.R0 then S.pc = 0x5fa50 else S.pc = 0x5f838 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f82c] = 3

EsoDoom.AotBlocks[0x5f838] = function(S)
        -- 0x0005f838 ADDI
        S.R29 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005f83c SB
        do local a = S.R2 + (172)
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
        -- 0x0005f840 SB
        do local a = S.R2 + (67)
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
        -- 0x0005f844 ADDI
        S.R25 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x0005f848 SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x0005f84c ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005f850 ADDI
        S.R28 = BitAnd((S.R2 + (172)), 0xFFFFFFFF)
        -- 0x0005f854 LW
        S.R10 = S.mem[(S.R2 + (104))] or 0
        -- 0x0005f858 LW
        S.R11 = S.mem[(S.R2 + (100))] or 0
        -- 0x0005f85c ANDI
        S.R31 = EsoDoom.BitAnd(S.R6, 0x84)
        -- 0x0005f860 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005f864 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005f868 BNE
        if S.R31 ~= S.R0 then S.pc = 0x5f8e0 else S.pc = 0x5f86c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f838] = 13

EsoDoom.AotBlocks[0x5f854] = function(S)
        -- 0x0005f854 LW
        S.R10 = S.mem[(S.R2 + (104))] or 0
        -- 0x0005f858 LW
        S.R11 = S.mem[(S.R2 + (100))] or 0
        -- 0x0005f85c ANDI
        S.R31 = EsoDoom.BitAnd(S.R6, 0x84)
        -- 0x0005f860 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005f864 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005f868 BNE
        if S.R31 ~= S.R0 then S.pc = 0x5f8e0 else S.pc = 0x5f86c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f854] = 6

EsoDoom.AotBlocks[0x5f86c] = function(S)
        -- 0x0005f86c SUB
        S.R22 = BitAnd((S.R17 - S.R25), 0xFFFFFFFF)
        -- 0x0005f870 BLT
        do local a = S.R0; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x60510 else S.pc = 0x5f874 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f86c] = 2

EsoDoom.AotBlocks[0x5f874] = function(S)
        -- 0x0005f874 LBU
        do local a = S.R2 + (67); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005f878 BEQ
        if S.R11 == S.R0 then S.pc = 0x5f8e8 else S.pc = 0x5f87c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f874] = 2

EsoDoom.AotBlocks[0x5f87c] = function(S)
        -- 0x0005f87c ADDI
        S.R31 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005f880 ADDI
        S.R30 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005f884 ADDI
        S.R11 = BitAnd((S.R2 + (67)), 0xFFFFFFFF)
        -- 0x0005f888 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0005f88c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005f890 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005f894 SW
        S.mem[(S.R27 + (0))] = S.R11
        -- 0x0005f898 SW
        S.mem[(S.R27 + (4))] = S.R15
        -- 0x0005f89c SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x0005f8a0 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x0005f8a4 ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005f8a8 ADDI
        S.R27 = BitAnd((S.R27 + (8)), 0xFFFFFFFF)
        -- 0x0005f8ac BLT
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5fac0 else S.pc = 0x5f8b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f87c] = 13

EsoDoom.AotBlocks[0x5f884] = function(S)
        -- 0x0005f884 ADDI
        S.R11 = BitAnd((S.R2 + (67)), 0xFFFFFFFF)
        -- 0x0005f888 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0005f88c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005f890 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005f894 SW
        S.mem[(S.R27 + (0))] = S.R11
        -- 0x0005f898 SW
        S.mem[(S.R27 + (4))] = S.R15
        -- 0x0005f89c SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x0005f8a0 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x0005f8a4 ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005f8a8 ADDI
        S.R27 = BitAnd((S.R27 + (8)), 0xFFFFFFFF)
        -- 0x0005f8ac BLT
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5fac0 else S.pc = 0x5f8b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f884] = 11

EsoDoom.AotBlocks[0x5f8b0] = function(S)
        -- 0x0005f8b0 BEQ
        if S.R30 == S.R0 then S.pc = 0x5f8e0 else S.pc = 0x5f8b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f8b0] = 1

EsoDoom.AotBlocks[0x5f8b4] = function(S)
        -- 0x0005f8b4 ADDI
        S.R11 = BitAnd((S.R2 + (68)), 0xFFFFFFFF)
        -- 0x0005f8b8 SW
        S.mem[(S.R27 + (0))] = S.R11
        -- 0x0005f8bc ADDI
        S.R12 = BitAnd((S.R12 + (2)), 0xFFFFFFFF)
        -- 0x0005f8c0 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0005f8c4 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005f8c8 SW
        S.mem[(S.R27 + (4))] = S.R11
        -- 0x0005f8cc SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x0005f8d0 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x0005f8d4 ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005f8d8 ADDI
        S.R27 = BitAnd((S.R27 + (8)), 0xFFFFFFFF)
        -- 0x0005f8dc BLT
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x60464 else S.pc = 0x5f8e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f8b4] = 11

EsoDoom.AotBlocks[0x5f8e0] = function(S)
        -- 0x0005f8e0 ADDI
        S.R11 = BitAnd((S.R0 + (128)), 0xFFFFFFFF)
        -- 0x0005f8e4 BEQ
        if S.R31 == S.R11 then S.pc = 0x60150 else S.pc = 0x5f8e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f8e0] = 2

EsoDoom.AotBlocks[0x5f8e8] = function(S)
        -- 0x0005f8e8 SUB
        S.R22 = BitAnd((S.R13 - S.R29), 0xFFFFFFFF)
        -- 0x0005f8ec BLT
        do local a = S.R0; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x6028c else S.pc = 0x5f8f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f8e8] = 2

EsoDoom.AotBlocks[0x5f8f0] = function(S)
        -- 0x0005f8f0 ADD
        S.R12 = BitAnd((S.R29 + S.R12), 0xFFFFFFFF)
        -- 0x0005f8f4 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005f8f8 SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x0005f8fc SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x0005f900 SW
        S.mem[(S.R27 + (0))] = S.R28
        -- 0x0005f904 SW
        S.mem[(S.R27 + (4))] = S.R29
        -- 0x0005f908 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005f90c ADDI
        S.R15 = BitAnd((S.R27 + (8)), 0xFFFFFFFF)
        -- 0x0005f910 BLT
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x603a8 else S.pc = 0x5f914 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f8f0] = 9

EsoDoom.AotBlocks[0x5f914] = function(S)
        -- 0x0005f914 ANDI
        S.R6 = EsoDoom.BitAnd(S.R6, 0x4)
        -- 0x0005f918 BEQ
        if S.R6 == S.R0 then S.pc = 0x5f924 else S.pc = 0x5f91c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f914] = 2

EsoDoom.AotBlocks[0x5f91c] = function(S)
        -- 0x0005f91c SUB
        S.R22 = BitAnd((S.R17 - S.R25), 0xFFFFFFFF)
        -- 0x0005f920 BLT
        do local a = S.R0; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5fb1c else S.pc = 0x5f924 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f91c] = 2

EsoDoom.AotBlocks[0x5f924] = function(S)
        -- 0x0005f924 BGE
        do local a = S.R17; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f92c else S.pc = 0x5f928 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f924] = 1

EsoDoom.AotBlocks[0x5f928] = function(S)
        -- 0x0005f928 ADDI
        S.R17 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0005f92c LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x0005f930 ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x0005f934 SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x0005f938 BNE
        if S.R12 ~= S.R0 then S.pc = 0x603d8 else S.pc = 0x5f93c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f928] = 5

EsoDoom.AotBlocks[0x5f92c] = function(S)
        -- 0x0005f92c LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x0005f930 ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x0005f934 SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x0005f938 BNE
        if S.R12 ~= S.R0 then S.pc = 0x603d8 else S.pc = 0x5f93c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f92c] = 4

EsoDoom.AotBlocks[0x5f93c] = function(S)
        -- 0x0005f93c LW
        S.R15 = S.mem[(S.R2 + (20))] or 0
        -- 0x0005f940 SW
        S.mem[(S.R2 + (100))] = S.R0
        -- 0x0005f944 BEQ
        if S.R15 == S.R0 then S.pc = 0x5f954 else S.pc = 0x5f948 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f93c] = 3

EsoDoom.AotBlocks[0x5f948] = function(S)
        -- 0x0005f948 LW
        S.R11 = S.mem[(S.R2 + (20))] or 0
        -- 0x0005f94c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005f950 JAL
        S.R1 = 0x5f954
        S.pc = 0x56678
        return
end
EsoDoom.AotBlockInsnCounts[0x5f948] = 3

EsoDoom.AotBlocks[0x5f954] = function(S)
        -- 0x0005f954 ADDI
        S.R27 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005f958 JAL
        S.pc = 0x5f774
        return
end
EsoDoom.AotBlockInsnCounts[0x5f954] = 2

EsoDoom.AotBlocks[0x5f95c] = function(S)
        -- 0x0005f95c ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005f960 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005f964 JAL
        S.R1 = 0x5f968
        S.pc = 0x53724
        return
end
EsoDoom.AotBlockInsnCounts[0x5f95c] = 3

EsoDoom.AotBlocks[0x5f968] = function(S)
        -- 0x0005f968 BEQ
        if S.R10 == S.R0 then S.pc = 0x5f970 else S.pc = 0x5f96c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f968] = 1

EsoDoom.AotBlocks[0x5f96c] = function(S)
        -- 0x0005f96c JAL
        S.pc = 0x60e7c
        return
end
EsoDoom.AotBlockInsnCounts[0x5f96c] = 1

EsoDoom.AotBlocks[0x5f970] = function(S)
        -- 0x0005f970 LH
        do local a = S.R20 + (12); local m = a % 4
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
        -- 0x0005f974 ADDI
        S.R13 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0005f978 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x1a)
        -- 0x0005f97c BNE
        if S.R14 ~= S.R13 then S.pc = 0x5f710 else S.pc = 0x5f980 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f970] = 4

EsoDoom.AotBlocks[0x5f980] = function(S)
        -- 0x0005f980 LH
        do local a = S.R20 + (14); local m = a % 4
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
        -- 0x0005f984 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5f710 else S.pc = 0x5f988 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f980] = 2

EsoDoom.AotBlocks[0x5f988] = function(S)
        -- 0x0005f988 LW
        S.R14 = S.mem[(S.R20 + (100))] or 0
        -- 0x0005f98c ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x0005f990 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5f9a0 else S.pc = 0x5f994 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f988] = 3

EsoDoom.AotBlocks[0x5f994] = function(S)
        -- 0x0005f994 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x0005f998 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5f9a0 else S.pc = 0x5f99c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f994] = 2

EsoDoom.AotBlocks[0x5f99c] = function(S)
        -- 0x0005f99c JAL
        S.pc = 0x60d38
        return
end
EsoDoom.AotBlockInsnCounts[0x5f99c] = 1

EsoDoom.AotBlocks[0x5f9a0] = function(S)
        -- 0x0005f9a0 ADDI
        S.R13 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x0005f9a4 ADDI
        S.R12 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005f9a8 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005f9ac ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005f9b0 JAL
        S.R1 = 0x5f9b4
        S.pc = 0x60ec8
        return
end
EsoDoom.AotBlockInsnCounts[0x5f9a0] = 5

EsoDoom.AotBlocks[0x5f9b4] = function(S)
        -- 0x0005f9b4 LW
        S.R1 = S.mem[(S.R2 + (332))] or 0
        -- 0x0005f9b8 LW
        S.R8 = S.mem[(S.R2 + (328))] or 0
        -- 0x0005f9bc SW
        S.mem[(S.R2 + (16))] = S.R10
        -- 0x0005f9c0 LW
        S.R10 = S.mem[(S.R2 + (16))] or 0
        -- 0x0005f9c4 LW
        S.R20 = S.mem[(S.R2 + (312))] or 0
        -- 0x0005f9c8 LW
        S.R22 = S.mem[(S.R2 + (304))] or 0
        -- 0x0005f9cc LW
        S.R26 = S.mem[(S.R2 + (288))] or 0
        -- 0x0005f9d0 ADDI
        S.R2 = BitAnd((S.R2 + (336)), 0xFFFFFFFF)
        -- 0x0005f9d4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f9b4] = 9

EsoDoom.AotBlocks[0x5fa50] = function(S)
        -- 0x0005fa50 LW
        S.R15 = S.mem[(S.R2 + (104))] or 0
        -- 0x0005fa54 LW
        S.R20 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005fa58 BEQ
        if S.R15 == S.R0 then S.pc = 0x5fa60 else S.pc = 0x5fa5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fa50] = 3

EsoDoom.AotBlocks[0x5fa5c] = function(S)
        -- 0x0005fa5c JAL
        S.pc = 0x60ddc
        return
end
EsoDoom.AotBlockInsnCounts[0x5fa5c] = 1

EsoDoom.AotBlocks[0x5fa60] = function(S)
        -- 0x0005fa60 LH
        do local a = S.R20 + (12); local m = a % 4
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
        -- 0x0005fa64 SW
        S.mem[(S.R2 + (100))] = S.R0
        -- 0x0005fa68 JAL
        S.pc = 0x60408
        return
end
EsoDoom.AotBlockInsnCounts[0x5fa60] = 3

EsoDoom.AotBlocks[0x5fa8c] = function(S)
        -- 0x0005fa8c ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x0005fa90 BEQ
        if S.R13 == S.R0 then S.pc = 0x5fd9c else S.pc = 0x5fa94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fa8c] = 2

EsoDoom.AotBlocks[0x5fa94] = function(S)
        -- 0x0005fa94 SLLI
        S.R13 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x0005fa98 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f6c8 else S.pc = 0x5fa9c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fa94] = 2

EsoDoom.AotBlocks[0x5fa9c] = function(S)
        -- 0x0005fa9c SLLI
        S.R13 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x0005faa0 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f6f4 else S.pc = 0x5faa4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fa9c] = 2

EsoDoom.AotBlocks[0x5faa4] = function(S)
        -- 0x0005faa4 LHU
        do local a = S.R20 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x0005faa8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x0005faac BEQ
        if S.R15 == S.R0 then S.pc = 0x5fab4 else S.pc = 0x5fab0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5faa4] = 3

EsoDoom.AotBlocks[0x5fab0] = function(S)
        -- 0x0005fab0 JAL
        S.pc = 0x60e18
        return
end
EsoDoom.AotBlockInsnCounts[0x5fab0] = 1

EsoDoom.AotBlocks[0x5fab4] = function(S)
        -- 0x0005fab4 LW
        S.R10 = S.mem[(S.R20 + (88))] or 0
        -- 0x0005fab8 JAL
        S.R1 = 0x5fabc
        S.pc = 0x54788
        return
end
EsoDoom.AotBlockInsnCounts[0x5fab4] = 2

EsoDoom.AotBlocks[0x5fabc] = function(S)
        -- 0x0005fabc JAL
        S.pc = 0x60e18
        return
end
EsoDoom.AotBlockInsnCounts[0x5fabc] = 1

EsoDoom.AotBlocks[0x5fac0] = function(S)
        -- 0x0005fac0 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005fac4 ADDI
        S.R12 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x0005fac8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005facc SW
        S.mem[(S.R2 + (60))] = S.R29
        -- 0x0005fad0 SW
        S.mem[(S.R2 + (56))] = S.R13
        -- 0x0005fad4 SW
        S.mem[(S.R2 + (52))] = S.R6
        -- 0x0005fad8 SW
        S.mem[(S.R2 + (48))] = S.R28
        -- 0x0005fadc SW
        S.mem[(S.R2 + (32))] = S.R31
        -- 0x0005fae0 SW
        S.mem[(S.R2 + (28))] = S.R30
        -- 0x0005fae4 SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x0005fae8 JAL
        S.R1 = 0x5faec
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x5fac0] = 11

EsoDoom.AotBlocks[0x5faec] = function(S)
        -- 0x0005faec BNE
        if S.R10 ~= S.R0 then S.pc = 0x603ec else S.pc = 0x5faf0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5faec] = 1

EsoDoom.AotBlocks[0x5faf0] = function(S)
        -- 0x0005faf0 LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x0005faf4 LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x0005faf8 LW
        S.R29 = S.mem[(S.R2 + (60))] or 0
        -- 0x0005fafc LW
        S.R13 = S.mem[(S.R2 + (56))] or 0
        -- 0x0005fb00 LW
        S.R6 = S.mem[(S.R2 + (52))] or 0
        -- 0x0005fb04 LW
        S.R28 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005fb08 LW
        S.R31 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005fb0c LW
        S.R30 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005fb10 LW
        S.R17 = S.mem[(S.R2 + (24))] or 0
        -- 0x0005fb14 ADDI
        S.R27 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005fb18 JAL
        S.pc = 0x5f8b0
        return
end
EsoDoom.AotBlockInsnCounts[0x5faf0] = 11

EsoDoom.AotBlocks[0x5fb1c] = function(S)
        -- 0x0005fb1c ADDI
        S.R13 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005fb20 LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x0005fb24 AUIPC
        S.R31 = 0x480b24
        -- 0x0005fb28 ADDI
        S.R31 = BitAnd((S.R31 + (-1076)), 0xFFFFFFFF)
        -- 0x0005fb2c BGE
        do local a = S.R13; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5fbb0 else S.pc = 0x5fb30 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fb1c] = 5

EsoDoom.AotBlocks[0x5fb30] = function(S)
        -- 0x0005fb30 ADDI
        S.R24 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005fb34 ADDI
        S.R27 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005fb38 ADDI
        S.R22 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005fb3c SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x0005fb40 AUIPC
        S.R20 = 0x480b40
        -- 0x0005fb44 ADDI
        S.R20 = BitAnd((S.R20 + (-1104)), 0xFFFFFFFF)
        -- 0x0005fb48 JAL
        S.pc = 0x5fb54
        return
end
EsoDoom.AotBlockInsnCounts[0x5fb30] = 7

EsoDoom.AotBlocks[0x5fb4c] = function(S)
        -- 0x0005fb4c ADDI
        S.R24 = BitAnd((S.R24 + (-16)), 0xFFFFFFFF)
        -- 0x0005fb50 BGE
        do local a = S.R13; local b = S.R24
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5fba0 else S.pc = 0x5fb54 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fb4c] = 2

EsoDoom.AotBlocks[0x5fb54] = function(S)
        -- 0x0005fb54 ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x0005fb58 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005fb5c SW
        S.mem[(S.R15 + (0))] = S.R20
        -- 0x0005fb60 SW
        S.mem[(S.R15 + (4))] = S.R13
        -- 0x0005fb64 SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x0005fb68 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x0005fb6c ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x0005fb70 BGE
        do local a = S.R27; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5fb4c else S.pc = 0x5fb74 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fb54] = 8

EsoDoom.AotBlocks[0x5fb74] = function(S)
        -- 0x0005fb74 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005fb78 ADDI
        S.R12 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x0005fb7c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005fb80 JAL
        S.R1 = 0x5fb84
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x5fb74] = 4

EsoDoom.AotBlocks[0x5fb84] = function(S)
        -- 0x0005fb84 BNE
        if S.R10 ~= S.R0 then S.pc = 0x603ec else S.pc = 0x5fb88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fb84] = 1

EsoDoom.AotBlocks[0x5fb88] = function(S)
        -- 0x0005fb88 ADDI
        S.R13 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005fb8c ADDI
        S.R24 = BitAnd((S.R24 + (-16)), 0xFFFFFFFF)
        -- 0x0005fb90 LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x0005fb94 LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x0005fb98 ADDI
        S.R15 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005fb9c BLT
        do local a = S.R13; local b = S.R24
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5fb54 else S.pc = 0x5fba0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fb88] = 6

EsoDoom.AotBlocks[0x5fba0] = function(S)
        -- 0x0005fba0 LW
        S.R17 = S.mem[(S.R2 + (24))] or 0
        -- 0x0005fba4 ADDI
        S.R31 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005fba8 ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005fbac ADDI
        S.R22 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005fbb0 ADD
        S.R12 = BitAnd((S.R12 + S.R22), 0xFFFFFFFF)
        -- 0x0005fbb4 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005fbb8 SW
        S.mem[(S.R15 + (0))] = S.R31
        -- 0x0005fbbc SW
        S.mem[(S.R15 + (4))] = S.R22
        -- 0x0005fbc0 SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x0005fbc4 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x0005fbc8 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005fbcc BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f924 else S.pc = 0x5fbd0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fba0] = 12

EsoDoom.AotBlocks[0x5fbb0] = function(S)
        -- 0x0005fbb0 ADD
        S.R12 = BitAnd((S.R12 + S.R22), 0xFFFFFFFF)
        -- 0x0005fbb4 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005fbb8 SW
        S.mem[(S.R15 + (0))] = S.R31
        -- 0x0005fbbc SW
        S.mem[(S.R15 + (4))] = S.R22
        -- 0x0005fbc0 SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x0005fbc4 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x0005fbc8 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005fbcc BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f924 else S.pc = 0x5fbd0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fbb0] = 8

EsoDoom.AotBlocks[0x5fbd0] = function(S)
        -- 0x0005fbd0 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005fbd4 ADDI
        S.R12 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x0005fbd8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005fbdc SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x0005fbe0 JAL
        S.R1 = 0x5fbe4
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x5fbd0] = 5

EsoDoom.AotBlocks[0x5fbe4] = function(S)
        -- 0x0005fbe4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x603ec else S.pc = 0x5fbe8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fbe4] = 1

EsoDoom.AotBlocks[0x5fbe8] = function(S)
        -- 0x0005fbe8 LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x0005fbec LW
        S.R17 = S.mem[(S.R2 + (24))] or 0
        -- 0x0005fbf0 JAL
        S.pc = 0x5f924
        return
end
EsoDoom.AotBlockInsnCounts[0x5fbe8] = 3

EsoDoom.AotBlocks[0x5fc34] = function(S)
        -- 0x0005fc34 BLT
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5fde8 else S.pc = 0x5fc38 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fc34] = 1

EsoDoom.AotBlocks[0x5fc38] = function(S)
        -- 0x0005fc38 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5fe08 else S.pc = 0x5fc3c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fc38] = 1

EsoDoom.AotBlocks[0x5fc3c] = function(S)
        -- 0x0005fc3c ANDI
        S.R6 = EsoDoom.BitAnd(S.R6, 0xffffff7f)
        -- 0x0005fc40 BNE
        if S.R13 ~= S.R0 then S.pc = 0x5fe08 else S.pc = 0x5fc44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fc3c] = 2

EsoDoom.AotBlocks[0x5fc44] = function(S)
        -- 0x0005fc44 OR
        S.R12 = BitAnd(EsoDoom.BitOr(S.R14, S.R22), 0xFFFFFFFF)
        -- 0x0005fc48 BNE
        if S.R12 ~= S.R0 then S.pc = 0x5fe08 else S.pc = 0x5fc4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fc44] = 2

EsoDoom.AotBlocks[0x5fc4c] = function(S)
        -- 0x0005fc4c LBU
        do local a = S.R2 + (67); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005fc50 SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x0005fc54 ADDI
        S.R29 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005fc58 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005fc5c ADDI
        S.R28 = BitAnd((S.R2 + (272)), 0xFFFFFFFF)
        -- 0x0005fc60 BEQ
        if S.R14 == S.R0 then S.pc = 0x5ff78 else S.pc = 0x5fc64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fc4c] = 6

EsoDoom.AotBlocks[0x5fc64] = function(S)
        -- 0x0005fc64 ADDI
        S.R25 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005fc68 LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x0005fc6c LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x0005fc70 ANDI
        S.R31 = EsoDoom.BitAnd(S.R6, 0x84)
        -- 0x0005fc74 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005fc78 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005fc7c BEQ
        if S.R31 == S.R0 then S.pc = 0x5f86c else S.pc = 0x5fc80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fc64] = 7

EsoDoom.AotBlocks[0x5fc68] = function(S)
        -- 0x0005fc68 LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x0005fc6c LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x0005fc70 ANDI
        S.R31 = EsoDoom.BitAnd(S.R6, 0x84)
        -- 0x0005fc74 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005fc78 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005fc7c BEQ
        if S.R31 == S.R0 then S.pc = 0x5f86c else S.pc = 0x5fc80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fc68] = 6

EsoDoom.AotBlocks[0x5fc80] = function(S)
        -- 0x0005fc80 ADDI
        S.R30 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005fc84 JAL
        S.pc = 0x5f884
        return
end
EsoDoom.AotBlockInsnCounts[0x5fc80] = 2

EsoDoom.AotBlocks[0x5fd9c] = function(S)
        -- 0x0005fd9c LW
        S.R10 = S.mem[(S.R20 + (88))] or 0
        -- 0x0005fda0 JAL
        S.R1 = 0x5fda4
        S.pc = 0x54784
        return
end
EsoDoom.AotBlockInsnCounts[0x5fd9c] = 2

EsoDoom.AotBlocks[0x5fda4] = function(S)
        -- 0x0005fda4 LH
        do local a = S.R20 + (12); local m = a % 4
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
        -- 0x0005fda8 LW
        S.R14 = S.mem[(S.R20 + (100))] or 0
        -- 0x0005fdac SLLI
        S.R13 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x0005fdb0 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5f6e4 else S.pc = 0x5fdb4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fda4] = 4

EsoDoom.AotBlocks[0x5fdb4] = function(S)
        -- 0x0005fdb4 JAL
        S.pc = 0x5f6c8
        return
end
EsoDoom.AotBlockInsnCounts[0x5fdb4] = 1

EsoDoom.AotBlocks[0x5fde8] = function(S)
        -- 0x0005fde8 SLTU
        S.R12 = (S.R0 < S.R14) and 1 or 0
        -- 0x0005fdec SUB
        S.R29 = BitAnd((S.R0 - S.R22), 0xFFFFFFFF)
        -- 0x0005fdf0 SUB
        S.R22 = BitAnd((S.R29 - S.R12), 0xFFFFFFFF)
        -- 0x0005fdf4 ADDI
        S.R12 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x0005fdf8 SB
        do local a = S.R2 + (67)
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
        -- 0x0005fdfc SUB
        S.R14 = BitAnd((S.R0 - S.R14), 0xFFFFFFFF)
        -- 0x0005fe00 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5fe08 else S.pc = 0x5fe04 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fde8] = 7

EsoDoom.AotBlocks[0x5fe04] = function(S)
        -- 0x0005fe04 ANDI
        S.R6 = EsoDoom.BitAnd(S.R6, 0xffffff7f)
        -- 0x0005fe08 BNE
        if S.R22 ~= S.R0 then S.pc = 0x609ac else S.pc = 0x5fe0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fe04] = 2

EsoDoom.AotBlocks[0x5fe08] = function(S)
        -- 0x0005fe08 BNE
        if S.R22 ~= S.R0 then S.pc = 0x609ac else S.pc = 0x5fe0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fe08] = 1

EsoDoom.AotBlocks[0x5fe0c] = function(S)
        -- 0x0005fe0c ADDI
        S.R12 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0005fe10 BLTU
        if S.R12 < S.R14 then S.pc = 0x609ac else S.pc = 0x5fe14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fe0c] = 2

EsoDoom.AotBlocks[0x5fe14] = function(S)
        -- 0x0005fe14 ADDI
        S.R14 = BitAnd((S.R14 + (48)), 0xFFFFFFFF)
        -- 0x0005fe18 SB
        do local a = S.R2 + (271)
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
        -- 0x0005fe1c ADDI
        S.R25 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0005fe20 BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x606f4 else S.pc = 0x5fe24 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fe14] = 4

EsoDoom.AotBlocks[0x5fe24] = function(S)
        -- 0x0005fe24 LBU
        do local a = S.R2 + (67); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005fe28 BNE
        if S.R14 ~= S.R0 then S.pc = 0x6063c else S.pc = 0x5fe2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fe24] = 2

EsoDoom.AotBlocks[0x5fe2c] = function(S)
        -- 0x0005fe2c SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x0005fe30 ADDI
        S.R29 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005fe34 ADDI
        S.R28 = BitAnd((S.R2 + (271)), 0xFFFFFFFF)
        -- 0x0005fe38 JAL
        S.pc = 0x5f854
        return
end
EsoDoom.AotBlockInsnCounts[0x5fe2c] = 4

EsoDoom.AotBlocks[0x5fe90] = function(S)
        -- 0x0005fe90 SB
        do local a = S.R2 + (67)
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
        -- 0x0005fe94 ANDI
        S.R6 = EsoDoom.BitAnd(S.R25, 0xfffffbff)
        -- 0x0005fe98 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x604b8 else S.pc = 0x5fe9c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fe90] = 3

EsoDoom.AotBlocks[0x5fe9c] = function(S)
        -- 0x0005fe9c OR
        S.R12 = BitAnd(EsoDoom.BitOr(S.R14, S.R11), 0xFFFFFFFF)
        -- 0x0005fea0 ANDI
        S.R6 = EsoDoom.BitAnd(S.R25, 0xfffffb7f)
        -- 0x0005fea4 BNE
        if S.R12 ~= S.R0 then S.pc = 0x604b8 else S.pc = 0x5fea8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fe9c] = 3

EsoDoom.AotBlocks[0x5fea8] = function(S)
        -- 0x0005fea8 BNE
        if S.R13 ~= S.R0 then S.pc = 0x604b8 else S.pc = 0x5feac end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fea8] = 1

EsoDoom.AotBlocks[0x5feac] = function(S)
        -- 0x0005feac ANDI
        S.R25 = EsoDoom.BitAnd(S.R25, 0x1)
        -- 0x0005feb0 BEQ
        if S.R25 == S.R0 then S.pc = 0x60628 else S.pc = 0x5feb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5feac] = 2

EsoDoom.AotBlocks[0x5feb4] = function(S)
        -- 0x0005feb4 ADDI
        S.R14 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x0005feb8 SB
        do local a = S.R2 + (271)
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
        -- 0x0005febc ADDI
        S.R29 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0005fec0 SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x0005fec4 ADDI
        S.R28 = BitAnd((S.R2 + (271)), 0xFFFFFFFF)
        -- 0x0005fec8 JAL
        S.pc = 0x5f854
        return
end
EsoDoom.AotBlockInsnCounts[0x5feb4] = 6

EsoDoom.AotBlocks[0x5ff78] = function(S)
        -- 0x0005ff78 ADDI
        S.R25 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005ff7c JAL
        S.pc = 0x5f854
        return
end
EsoDoom.AotBlockInsnCounts[0x5ff78] = 2

EsoDoom.AotBlocks[0x5ffc8] = function(S)
        -- 0x0005ffc8 SW
        S.mem[(S.R2 + (36))] = S.R14
        -- 0x0005ffcc LW
        S.R13 = S.mem[(S.R2 + (20))] or 0
        -- 0x0005ffd0 BEQ
        if S.R15 == S.R0 then S.pc = 0x5f7d8 else S.pc = 0x5ffd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ffc8] = 3

EsoDoom.AotBlocks[0x5ffd4] = function(S)
        -- 0x0005ffd4 BEQ
        if S.R14 == S.R0 then S.pc = 0x5f7d8 else S.pc = 0x5ffd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ffd4] = 1

EsoDoom.AotBlocks[0x5ffd8] = function(S)
        -- 0x0005ffd8 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005ffdc BEQ
        if S.R15 == S.R0 then S.pc = 0x5f7d8 else S.pc = 0x5ffe0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ffd8] = 2

EsoDoom.AotBlocks[0x5ffe0] = function(S)
        -- 0x0005ffe0 ORI
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, 0x400), 0xFFFFFFFF)
        -- 0x0005ffe4 JAL
        S.pc = 0x5f7d8
        return
end
EsoDoom.AotBlockInsnCounts[0x5ffe0] = 2

EsoDoom.AotBlocks[0x5fff8] = function(S)
        -- 0x0005fff8 ADDI
        S.R15 = BitAnd((S.R0 + (42)), 0xFFFFFFFF)
        -- 0x0005fffc ADDI
        S.R11 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x00060000 BEQ
        if S.R12 == S.R15 then S.pc = 0x60e8c else S.pc = 0x60004 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fff8] = 3

EsoDoom.AotBlocks[0x60000] = function(S)
        -- 0x00060000 BEQ
        if S.R12 == S.R15 then S.pc = 0x60e8c else S.pc = 0x60004 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60000] = 1

EsoDoom.AotBlocks[0x60004] = function(S)
        -- 0x00060004 ADDI
        S.R15 = BitAnd((S.R12 + (-48)), 0xFFFFFFFF)
        -- 0x00060008 ADDI
        S.R10 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0006000c ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00060010 BLTU
        if S.R10 < S.R15 then S.pc = 0x60038 else S.pc = 0x60014 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60004] = 4

EsoDoom.AotBlocks[0x60008] = function(S)
        -- 0x00060008 ADDI
        S.R10 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0006000c ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00060010 BLTU
        if S.R10 < S.R15 then S.pc = 0x60038 else S.pc = 0x60014 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60008] = 3

EsoDoom.AotBlocks[0x6000c] = function(S)
        -- 0x0006000c ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00060010 BLTU
        if S.R10 < S.R15 then S.pc = 0x60038 else S.pc = 0x60014 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6000c] = 2

EsoDoom.AotBlocks[0x60010] = function(S)
        -- 0x00060010 BLTU
        if S.R10 < S.R15 then S.pc = 0x60038 else S.pc = 0x60014 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60010] = 1

EsoDoom.AotBlocks[0x60014] = function(S)
        -- 0x00060014 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00060018 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0006001c ADD
        S.R13 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00060020 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00060024 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00060028 ADDI
        S.R15 = BitAnd((S.R12 + (-48)), 0xFFFFFFFF)
        -- 0x0006002c ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00060030 BGEU
        if S.R10 >= S.R15 then S.pc = 0x60014 else S.pc = 0x60034 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60014] = 8

EsoDoom.AotBlocks[0x60020] = function(S)
        -- 0x00060020 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00060024 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00060028 ADDI
        S.R15 = BitAnd((S.R12 + (-48)), 0xFFFFFFFF)
        -- 0x0006002c ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00060030 BGEU
        if S.R10 >= S.R15 then S.pc = 0x60014 else S.pc = 0x60034 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60020] = 5

EsoDoom.AotBlocks[0x60024] = function(S)
        -- 0x00060024 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00060028 ADDI
        S.R15 = BitAnd((S.R12 + (-48)), 0xFFFFFFFF)
        -- 0x0006002c ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00060030 BGEU
        if S.R10 >= S.R15 then S.pc = 0x60014 else S.pc = 0x60034 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60024] = 4

EsoDoom.AotBlocks[0x60034] = function(S)
        -- 0x00060034 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x607a8 else S.pc = 0x60038 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60034] = 1

EsoDoom.AotBlocks[0x60038] = function(S)
        -- 0x00060038 ADDI
        S.R20 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0006003c JAL
        S.pc = 0x5f7dc
        return
end
EsoDoom.AotBlockInsnCounts[0x60038] = 2

EsoDoom.AotBlocks[0x60058] = function(S)
        -- 0x00060058 ADDI
        S.R15 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0006005c SB
        do local a = S.R2 + (67)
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
        -- 0x00060060 JAL
        S.pc = 0x5f7d8
        return
end
EsoDoom.AotBlockInsnCounts[0x60058] = 3

EsoDoom.AotBlocks[0x60068] = function(S)
        -- 0x00060068 ADDI
        S.R14 = BitAnd((S.R14 + (-2000)), 0xFFFFFFFF)
        -- 0x0006006c SH
        do local a = S.R2 + (68)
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
        -- 0x00060070 SB
        do local a = S.R2 + (67)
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
        -- 0x00060074 LW
        S.R14 = S.mem[(S.R26 + (0))] or 0
        -- 0x00060078 ADDI
        S.R17 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0006007c ADDI
        S.R12 = BitAnd((S.R26 + (4)), 0xFFFFFFFF)
        -- 0x00060080 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00060084 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x60704 else S.pc = 0x60088 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60068] = 8

EsoDoom.AotBlocks[0x6006c] = function(S)
        -- 0x0006006c SH
        do local a = S.R2 + (68)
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
        -- 0x00060070 SB
        do local a = S.R2 + (67)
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
        -- 0x00060074 LW
        S.R14 = S.mem[(S.R26 + (0))] or 0
        -- 0x00060078 ADDI
        S.R17 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0006007c ADDI
        S.R12 = BitAnd((S.R26 + (4)), 0xFFFFFFFF)
        -- 0x00060080 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00060084 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x60704 else S.pc = 0x60088 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x6006c] = 7

EsoDoom.AotBlocks[0x60080] = function(S)
        -- 0x00060080 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00060084 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x60704 else S.pc = 0x60088 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60080] = 2

EsoDoom.AotBlocks[0x60088] = function(S)
        -- 0x00060088 ANDI
        S.R6 = EsoDoom.BitAnd(S.R25, 0xffffff7f)
        -- 0x0006008c ORI
        S.R6 = BitAnd(EsoDoom.BitOr(S.R6, 0x2), 0xFFFFFFFF)
        -- 0x00060090 ADDI
        S.R26 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00060094 BNE
        if S.R14 ~= S.R0 then S.pc = 0x60e6c else S.pc = 0x60098 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60088] = 4

EsoDoom.AotBlocks[0x60098] = function(S)
        -- 0x00060098 BNE
        if S.R13 ~= S.R0 then S.pc = 0x60e6c else S.pc = 0x6009c end
        return
end
EsoDoom.AotBlockInsnCounts[0x60098] = 1

EsoDoom.AotBlocks[0x6009c] = function(S)
        -- 0x0006009c LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x000600a0 LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x000600a4 ADDI
        S.R25 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000600a8 ANDI
        S.R31 = EsoDoom.BitAnd(S.R6, 0x84)
        -- 0x000600ac ADDI
        S.R28 = BitAnd((S.R2 + (272)), 0xFFFFFFFF)
        -- 0x000600b0 ADDI
        S.R29 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000600b4 ADDI
        S.R25 = BitAnd((S.R25 + (2)), 0xFFFFFFFF)
        -- 0x000600b8 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000600bc ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000600c0 BEQ
        if S.R31 == S.R0 then S.pc = 0x6077c else S.pc = 0x600c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6009c] = 10

EsoDoom.AotBlocks[0x600a0] = function(S)
        -- 0x000600a0 LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x000600a4 ADDI
        S.R25 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000600a8 ANDI
        S.R31 = EsoDoom.BitAnd(S.R6, 0x84)
        -- 0x000600ac ADDI
        S.R28 = BitAnd((S.R2 + (272)), 0xFFFFFFFF)
        -- 0x000600b0 ADDI
        S.R29 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000600b4 ADDI
        S.R25 = BitAnd((S.R25 + (2)), 0xFFFFFFFF)
        -- 0x000600b8 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000600bc ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000600c0 BEQ
        if S.R31 == S.R0 then S.pc = 0x6077c else S.pc = 0x600c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x600a0] = 9

EsoDoom.AotBlocks[0x600c4] = function(S)
        -- 0x000600c4 SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x000600c8 JAL
        S.pc = 0x5f8b4
        return
end
EsoDoom.AotBlockInsnCounts[0x600c4] = 2

EsoDoom.AotBlocks[0x600f4] = function(S)
        -- 0x000600f4 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x000600f8 ADDI
        S.R26 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000600fc ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00060100 JAL
        S.pc = 0x5fe90
        return
end
EsoDoom.AotBlockInsnCounts[0x600f4] = 4

EsoDoom.AotBlocks[0x60100] = function(S)
        -- 0x00060100 JAL
        S.pc = 0x5fe90
        return
end
EsoDoom.AotBlockInsnCounts[0x60100] = 1

EsoDoom.AotBlocks[0x6011c] = function(S)
        -- 0x0006011c BNE
        if S.R14 ~= S.R0 then S.pc = 0x60c80 else S.pc = 0x60120 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6011c] = 1

EsoDoom.AotBlocks[0x60120] = function(S)
        -- 0x00060120 ANDI
        S.R6 = EsoDoom.BitAnd(S.R25, 0x200)
        -- 0x00060124 BEQ
        if S.R6 == S.R0 then S.pc = 0x60bac else S.pc = 0x60128 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60120] = 2

EsoDoom.AotBlocks[0x60128] = function(S)
        -- 0x00060128 LW
        S.R14 = S.mem[(S.R26 + (0))] or 0
        -- 0x0006012c LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00060130 ADDI
        S.R26 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00060134 SB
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
        -- 0x00060138 JAL
        S.pc = 0x5f774
        return
end
EsoDoom.AotBlockInsnCounts[0x60128] = 5

EsoDoom.AotBlocks[0x60148] = function(S)
        -- 0x00060148 ORI
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, 0x10), 0xFFFFFFFF)
        -- 0x0006014c JAL
        S.pc = 0x5f7d8
        return
end
EsoDoom.AotBlockInsnCounts[0x60148] = 2

EsoDoom.AotBlocks[0x6014c] = function(S)
        -- 0x0006014c JAL
        S.pc = 0x5f7d8
        return
end
EsoDoom.AotBlockInsnCounts[0x6014c] = 1

EsoDoom.AotBlocks[0x60150] = function(S)
        -- 0x00060150 SUB
        S.R22 = BitAnd((S.R17 - S.R25), 0xFFFFFFFF)
        -- 0x00060154 BGE
        do local a = S.R0; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f8e8 else S.pc = 0x60158 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60150] = 2

EsoDoom.AotBlocks[0x60158] = function(S)
        -- 0x00060158 ADDI
        S.R31 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0006015c AUIPC
        S.R24 = 0x48015c
        -- 0x00060160 ADDI
        S.R24 = BitAnd((S.R24 + (1412)), 0xFFFFFFFF)
        -- 0x00060164 BGE
        do local a = S.R31; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x6021c else S.pc = 0x60168 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60158] = 4

EsoDoom.AotBlocks[0x60168] = function(S)
        -- 0x00060168 ADDI
        S.R15 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0006016c ADDI
        S.R5 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00060170 ADDI
        S.R27 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00060174 SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x00060178 ADDI
        S.R26 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0006017c SW
        S.mem[(S.R2 + (28))] = S.R28
        -- 0x00060180 ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00060184 SW
        S.mem[(S.R2 + (32))] = S.R6
        -- 0x00060188 SW
        S.mem[(S.R2 + (48))] = S.R13
        -- 0x0006018c AUIPC
        S.R22 = 0x48018c
        -- 0x00060190 ADDI
        S.R22 = BitAnd((S.R22 + (1364)), 0xFFFFFFFF)
        -- 0x00060194 ADDI
        S.R24 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x00060198 JAL
        S.pc = 0x601a4
        return
end
EsoDoom.AotBlockInsnCounts[0x60168] = 13

EsoDoom.AotBlocks[0x60170] = function(S)
        -- 0x00060170 ADDI
        S.R27 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00060174 SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x00060178 ADDI
        S.R26 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0006017c SW
        S.mem[(S.R2 + (28))] = S.R28
        -- 0x00060180 ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00060184 SW
        S.mem[(S.R2 + (32))] = S.R6
        -- 0x00060188 SW
        S.mem[(S.R2 + (48))] = S.R13
        -- 0x0006018c AUIPC
        S.R22 = 0x48018c
        -- 0x00060190 ADDI
        S.R22 = BitAnd((S.R22 + (1364)), 0xFFFFFFFF)
        -- 0x00060194 ADDI
        S.R24 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x00060198 JAL
        S.pc = 0x601a4
        return
end
EsoDoom.AotBlockInsnCounts[0x60170] = 11

EsoDoom.AotBlocks[0x6019c] = function(S)
        -- 0x0006019c ADDI
        S.R20 = BitAnd((S.R20 + (-16)), 0xFFFFFFFF)
        -- 0x000601a0 BGE
        do local a = S.R31; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x601f4 else S.pc = 0x601a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x6019c] = 2

EsoDoom.AotBlocks[0x601a4] = function(S)
        -- 0x000601a4 ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x000601a8 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000601ac SW
        S.mem[(S.R15 + (0))] = S.R22
        -- 0x000601b0 SW
        S.mem[(S.R15 + (4))] = S.R31
        -- 0x000601b4 SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x000601b8 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x000601bc ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x000601c0 BGE
        do local a = S.R5; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x6019c else S.pc = 0x601c4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x601a4] = 8

EsoDoom.AotBlocks[0x601c4] = function(S)
        -- 0x000601c4 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x000601c8 ADDI
        S.R12 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x000601cc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000601d0 JAL
        S.R1 = 0x601d4
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x601c4] = 4

EsoDoom.AotBlocks[0x601d4] = function(S)
        -- 0x000601d4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x603ec else S.pc = 0x601d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x601d4] = 1

EsoDoom.AotBlocks[0x601d8] = function(S)
        -- 0x000601d8 ADDI
        S.R31 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x000601dc ADDI
        S.R20 = BitAnd((S.R20 + (-16)), 0xFFFFFFFF)
        -- 0x000601e0 LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x000601e4 LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x000601e8 ADDI
        S.R15 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000601ec ADDI
        S.R5 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000601f0 BLT
        do local a = S.R31; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x601a4 else S.pc = 0x601f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x601d8] = 7

EsoDoom.AotBlocks[0x601e8] = function(S)
        -- 0x000601e8 ADDI
        S.R15 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000601ec ADDI
        S.R5 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000601f0 BLT
        do local a = S.R31; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x601a4 else S.pc = 0x601f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x601e8] = 3

EsoDoom.AotBlocks[0x601f4] = function(S)
        -- 0x000601f4 LW
        S.R17 = S.mem[(S.R2 + (24))] or 0
        -- 0x000601f8 LW
        S.R28 = S.mem[(S.R2 + (28))] or 0
        -- 0x000601fc LW
        S.R6 = S.mem[(S.R2 + (32))] or 0
        -- 0x00060200 LW
        S.R13 = S.mem[(S.R2 + (48))] or 0
        -- 0x00060204 ADDI
        S.R29 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00060208 ADDI
        S.R24 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0006020c ADDI
        S.R22 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00060210 ADDI
        S.R20 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00060214 ADDI
        S.R26 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00060218 ADDI
        S.R27 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0006021c ADD
        S.R12 = BitAnd((S.R12 + S.R22), 0xFFFFFFFF)
        -- 0x00060220 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00060224 SW
        S.mem[(S.R27 + (0))] = S.R24
        -- 0x00060228 SW
        S.mem[(S.R27 + (4))] = S.R22
        -- 0x0006022c SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x00060230 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x00060234 ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00060238 ADDI
        S.R27 = BitAnd((S.R27 + (8)), 0xFFFFFFFF)
        -- 0x0006023c BGE
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f8e8 else S.pc = 0x60240 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x601f4] = 19

EsoDoom.AotBlocks[0x60200] = function(S)
        -- 0x00060200 LW
        S.R13 = S.mem[(S.R2 + (48))] or 0
        -- 0x00060204 ADDI
        S.R29 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00060208 ADDI
        S.R24 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0006020c ADDI
        S.R22 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00060210 ADDI
        S.R20 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00060214 ADDI
        S.R26 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00060218 ADDI
        S.R27 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0006021c ADD
        S.R12 = BitAnd((S.R12 + S.R22), 0xFFFFFFFF)
        -- 0x00060220 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00060224 SW
        S.mem[(S.R27 + (0))] = S.R24
        -- 0x00060228 SW
        S.mem[(S.R27 + (4))] = S.R22
        -- 0x0006022c SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x00060230 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x00060234 ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00060238 ADDI
        S.R27 = BitAnd((S.R27 + (8)), 0xFFFFFFFF)
        -- 0x0006023c BGE
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f8e8 else S.pc = 0x60240 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60200] = 16

EsoDoom.AotBlocks[0x60208] = function(S)
        -- 0x00060208 ADDI
        S.R24 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0006020c ADDI
        S.R22 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00060210 ADDI
        S.R20 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00060214 ADDI
        S.R26 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00060218 ADDI
        S.R27 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0006021c ADD
        S.R12 = BitAnd((S.R12 + S.R22), 0xFFFFFFFF)
        -- 0x00060220 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00060224 SW
        S.mem[(S.R27 + (0))] = S.R24
        -- 0x00060228 SW
        S.mem[(S.R27 + (4))] = S.R22
        -- 0x0006022c SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x00060230 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x00060234 ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00060238 ADDI
        S.R27 = BitAnd((S.R27 + (8)), 0xFFFFFFFF)
        -- 0x0006023c BGE
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f8e8 else S.pc = 0x60240 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60208] = 14

EsoDoom.AotBlocks[0x6021c] = function(S)
        -- 0x0006021c ADD
        S.R12 = BitAnd((S.R12 + S.R22), 0xFFFFFFFF)
        -- 0x00060220 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00060224 SW
        S.mem[(S.R27 + (0))] = S.R24
        -- 0x00060228 SW
        S.mem[(S.R27 + (4))] = S.R22
        -- 0x0006022c SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x00060230 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x00060234 ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00060238 ADDI
        S.R27 = BitAnd((S.R27 + (8)), 0xFFFFFFFF)
        -- 0x0006023c BGE
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f8e8 else S.pc = 0x60240 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x6021c] = 9

EsoDoom.AotBlocks[0x60240] = function(S)
        -- 0x00060240 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00060244 ADDI
        S.R12 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x00060248 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0006024c SW
        S.mem[(S.R2 + (52))] = S.R29
        -- 0x00060250 SW
        S.mem[(S.R2 + (48))] = S.R13
        -- 0x00060254 SW
        S.mem[(S.R2 + (32))] = S.R6
        -- 0x00060258 SW
        S.mem[(S.R2 + (28))] = S.R28
        -- 0x0006025c SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x00060260 JAL
        S.R1 = 0x60264
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x60240] = 9

EsoDoom.AotBlocks[0x60254] = function(S)
        -- 0x00060254 SW
        S.mem[(S.R2 + (32))] = S.R6
        -- 0x00060258 SW
        S.mem[(S.R2 + (28))] = S.R28
        -- 0x0006025c SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x00060260 JAL
        S.R1 = 0x60264
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x60254] = 4

EsoDoom.AotBlocks[0x60258] = function(S)
        -- 0x00060258 SW
        S.mem[(S.R2 + (28))] = S.R28
        -- 0x0006025c SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x00060260 JAL
        S.R1 = 0x60264
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x60258] = 3

EsoDoom.AotBlocks[0x60264] = function(S)
        -- 0x00060264 BNE
        if S.R10 ~= S.R0 then S.pc = 0x603ec else S.pc = 0x60268 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60264] = 1

EsoDoom.AotBlocks[0x60268] = function(S)
        -- 0x00060268 LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x0006026c LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x00060270 LW
        S.R29 = S.mem[(S.R2 + (52))] or 0
        -- 0x00060274 LW
        S.R13 = S.mem[(S.R2 + (48))] or 0
        -- 0x00060278 LW
        S.R6 = S.mem[(S.R2 + (32))] or 0
        -- 0x0006027c LW
        S.R28 = S.mem[(S.R2 + (28))] or 0
        -- 0x00060280 LW
        S.R17 = S.mem[(S.R2 + (24))] or 0
        -- 0x00060284 ADDI
        S.R27 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00060288 JAL
        S.pc = 0x5f8e8
        return
end
EsoDoom.AotBlockInsnCounts[0x60268] = 9

EsoDoom.AotBlocks[0x6028c] = function(S)
        -- 0x0006028c AUIPC
        S.R24 = 0x48028c
        -- 0x00060290 ADDI
        S.R24 = BitAnd((S.R24 + (1108)), 0xFFFFFFFF)
        -- 0x00060294 BGE
        do local a = S.R18; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x60340 else S.pc = 0x60298 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x6028c] = 3

EsoDoom.AotBlocks[0x60298] = function(S)
        -- 0x00060298 ADDI
        S.R15 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0006029c ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000602a0 ADDI
        S.R27 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x000602a4 SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x000602a8 ADDI
        S.R26 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000602ac SW
        S.mem[(S.R2 + (28))] = S.R28
        -- 0x000602b0 ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000602b4 SW
        S.mem[(S.R2 + (32))] = S.R6
        -- 0x000602b8 AUIPC
        S.R22 = 0x4802b8
        -- 0x000602bc ADDI
        S.R22 = BitAnd((S.R22 + (1064)), 0xFFFFFFFF)
        -- 0x000602c0 ADDI
        S.R24 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x000602c4 JAL
        S.pc = 0x602d0
        return
end
EsoDoom.AotBlockInsnCounts[0x60298] = 12

EsoDoom.AotBlocks[0x602c8] = function(S)
        -- 0x000602c8 ADDI
        S.R20 = BitAnd((S.R20 + (-16)), 0xFFFFFFFF)
        -- 0x000602cc BGE
        do local a = S.R18; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x6031c else S.pc = 0x602d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x602c8] = 2

EsoDoom.AotBlocks[0x602d0] = function(S)
        -- 0x000602d0 ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x000602d4 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000602d8 SW
        S.mem[(S.R15 + (0))] = S.R22
        -- 0x000602dc SW
        S.mem[(S.R15 + (4))] = S.R18
        -- 0x000602e0 SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x000602e4 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x000602e8 ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x000602ec BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x602c8 else S.pc = 0x602f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x602d0] = 8

EsoDoom.AotBlocks[0x602f0] = function(S)
        -- 0x000602f0 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x000602f4 ADDI
        S.R12 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x000602f8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000602fc JAL
        S.R1 = 0x60300
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x602f0] = 4

EsoDoom.AotBlocks[0x60300] = function(S)
        -- 0x00060300 BNE
        if S.R10 ~= S.R0 then S.pc = 0x603ec else S.pc = 0x60304 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60300] = 1

EsoDoom.AotBlocks[0x60304] = function(S)
        -- 0x00060304 ADDI
        S.R20 = BitAnd((S.R20 + (-16)), 0xFFFFFFFF)
        -- 0x00060308 LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x0006030c LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x00060310 ADDI
        S.R15 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00060314 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00060318 BLT
        do local a = S.R18; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x602d0 else S.pc = 0x6031c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60304] = 6

EsoDoom.AotBlocks[0x6031c] = function(S)
        -- 0x0006031c LW
        S.R17 = S.mem[(S.R2 + (24))] or 0
        -- 0x00060320 LW
        S.R28 = S.mem[(S.R2 + (28))] or 0
        -- 0x00060324 LW
        S.R6 = S.mem[(S.R2 + (32))] or 0
        -- 0x00060328 ADDI
        S.R29 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0006032c ADDI
        S.R24 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00060330 ADDI
        S.R22 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00060334 ADDI
        S.R20 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00060338 ADDI
        S.R26 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0006033c ADDI
        S.R27 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00060340 ADD
        S.R12 = BitAnd((S.R12 + S.R22), 0xFFFFFFFF)
        -- 0x00060344 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00060348 SW
        S.mem[(S.R27 + (0))] = S.R24
        -- 0x0006034c SW
        S.mem[(S.R27 + (4))] = S.R22
        -- 0x00060350 SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x00060354 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x00060358 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0006035c ADDI
        S.R27 = BitAnd((S.R27 + (8)), 0xFFFFFFFF)
        -- 0x00060360 BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f8f0 else S.pc = 0x60364 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x6031c] = 18

EsoDoom.AotBlocks[0x60340] = function(S)
        -- 0x00060340 ADD
        S.R12 = BitAnd((S.R12 + S.R22), 0xFFFFFFFF)
        -- 0x00060344 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00060348 SW
        S.mem[(S.R27 + (0))] = S.R24
        -- 0x0006034c SW
        S.mem[(S.R27 + (4))] = S.R22
        -- 0x00060350 SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x00060354 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x00060358 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0006035c ADDI
        S.R27 = BitAnd((S.R27 + (8)), 0xFFFFFFFF)
        -- 0x00060360 BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f8f0 else S.pc = 0x60364 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60340] = 9

EsoDoom.AotBlocks[0x60364] = function(S)
        -- 0x00060364 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00060368 ADDI
        S.R12 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x0006036c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00060370 SW
        S.mem[(S.R2 + (48))] = S.R29
        -- 0x00060374 SW
        S.mem[(S.R2 + (32))] = S.R6
        -- 0x00060378 SW
        S.mem[(S.R2 + (28))] = S.R28
        -- 0x0006037c SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x00060380 JAL
        S.R1 = 0x60384
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x60364] = 8

EsoDoom.AotBlocks[0x60368] = function(S)
        -- 0x00060368 ADDI
        S.R12 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x0006036c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00060370 SW
        S.mem[(S.R2 + (48))] = S.R29
        -- 0x00060374 SW
        S.mem[(S.R2 + (32))] = S.R6
        -- 0x00060378 SW
        S.mem[(S.R2 + (28))] = S.R28
        -- 0x0006037c SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x00060380 JAL
        S.R1 = 0x60384
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x60368] = 7

EsoDoom.AotBlocks[0x60384] = function(S)
        -- 0x00060384 BNE
        if S.R10 ~= S.R0 then S.pc = 0x603ec else S.pc = 0x60388 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60384] = 1

EsoDoom.AotBlocks[0x60388] = function(S)
        -- 0x00060388 LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x0006038c LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x00060390 LW
        S.R29 = S.mem[(S.R2 + (48))] or 0
        -- 0x00060394 LW
        S.R6 = S.mem[(S.R2 + (32))] or 0
        -- 0x00060398 LW
        S.R28 = S.mem[(S.R2 + (28))] or 0
        -- 0x0006039c LW
        S.R17 = S.mem[(S.R2 + (24))] or 0
        -- 0x000603a0 ADDI
        S.R27 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000603a4 JAL
        S.pc = 0x5f8f0
        return
end
EsoDoom.AotBlockInsnCounts[0x60388] = 8

EsoDoom.AotBlocks[0x603a8] = function(S)
        -- 0x000603a8 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x000603ac ADDI
        S.R12 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x000603b0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000603b4 SW
        S.mem[(S.R2 + (28))] = S.R6
        -- 0x000603b8 SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x000603bc JAL
        S.R1 = 0x603c0
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x603a8] = 6

EsoDoom.AotBlocks[0x603c0] = function(S)
        -- 0x000603c0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x603ec else S.pc = 0x603c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x603c0] = 1

EsoDoom.AotBlocks[0x603c4] = function(S)
        -- 0x000603c4 LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x000603c8 LW
        S.R6 = S.mem[(S.R2 + (28))] or 0
        -- 0x000603cc LW
        S.R17 = S.mem[(S.R2 + (24))] or 0
        -- 0x000603d0 ADDI
        S.R15 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000603d4 JAL
        S.pc = 0x5f914
        return
end
EsoDoom.AotBlockInsnCounts[0x603c4] = 5

EsoDoom.AotBlocks[0x603d8] = function(S)
        -- 0x000603d8 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x000603dc ADDI
        S.R12 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x000603e0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000603e4 JAL
        S.R1 = 0x603e8
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x603d8] = 4

EsoDoom.AotBlocks[0x603e8] = function(S)
        -- 0x000603e8 BEQ
        if S.R10 == S.R0 then S.pc = 0x5f93c else S.pc = 0x603ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x603e8] = 1

EsoDoom.AotBlocks[0x603ec] = function(S)
        -- 0x000603ec LW
        S.R24 = S.mem[(S.R2 + (20))] or 0
        -- 0x000603f0 LW
        S.R20 = S.mem[(S.R2 + (12))] or 0
        -- 0x000603f4 BEQ
        if S.R24 == S.R0 then S.pc = 0x60404 else S.pc = 0x603f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x603ec] = 3

EsoDoom.AotBlocks[0x603f8] = function(S)
        -- 0x000603f8 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x000603fc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00060400 JAL
        S.R1 = 0x60404
        S.pc = 0x56678
        return
end
EsoDoom.AotBlockInsnCounts[0x603f8] = 3

EsoDoom.AotBlocks[0x60404] = function(S)
        -- 0x00060404 LH
        do local a = S.R20 + (12); local m = a % 4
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
        -- 0x00060408 LW
        S.R14 = S.mem[(S.R20 + (100))] or 0
        -- 0x0006040c ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x00060410 BNE
        if S.R14 ~= S.R0 then S.pc = 0x6041c else S.pc = 0x60414 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60404] = 4

EsoDoom.AotBlocks[0x60408] = function(S)
        -- 0x00060408 LW
        S.R14 = S.mem[(S.R20 + (100))] or 0
        -- 0x0006040c ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x00060410 BNE
        if S.R14 ~= S.R0 then S.pc = 0x6041c else S.pc = 0x60414 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60408] = 3

EsoDoom.AotBlocks[0x60414] = function(S)
        -- 0x00060414 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x00060418 BEQ
        if S.R14 == S.R0 then S.pc = 0x60b90 else S.pc = 0x6041c end
        return
end
EsoDoom.AotBlockInsnCounts[0x60414] = 2

EsoDoom.AotBlocks[0x6041c] = function(S)
        -- 0x0006041c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x40)
        -- 0x00060420 BNE
        if S.R15 ~= S.R0 then S.pc = 0x60df8 else S.pc = 0x60424 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6041c] = 2

EsoDoom.AotBlocks[0x60424] = function(S)
        -- 0x00060424 LW
        S.R9 = S.mem[(S.R2 + (324))] or 0
        -- 0x00060428 LW
        S.R18 = S.mem[(S.R2 + (320))] or 0
        -- 0x0006042c LW
        S.R19 = S.mem[(S.R2 + (316))] or 0
        -- 0x00060430 LW
        S.R21 = S.mem[(S.R2 + (308))] or 0
        -- 0x00060434 LW
        S.R23 = S.mem[(S.R2 + (300))] or 0
        -- 0x00060438 LW
        S.R24 = S.mem[(S.R2 + (296))] or 0
        -- 0x0006043c LW
        S.R25 = S.mem[(S.R2 + (292))] or 0
        -- 0x00060440 LW
        S.R27 = S.mem[(S.R2 + (284))] or 0
        -- 0x00060444 LW
        S.R1 = S.mem[(S.R2 + (332))] or 0
        -- 0x00060448 LW
        S.R8 = S.mem[(S.R2 + (328))] or 0
        -- 0x0006044c LW
        S.R10 = S.mem[(S.R2 + (16))] or 0
        -- 0x00060450 LW
        S.R20 = S.mem[(S.R2 + (312))] or 0
        -- 0x00060454 LW
        S.R22 = S.mem[(S.R2 + (304))] or 0
        -- 0x00060458 LW
        S.R26 = S.mem[(S.R2 + (288))] or 0
        -- 0x0006045c ADDI
        S.R2 = BitAnd((S.R2 + (336)), 0xFFFFFFFF)
        -- 0x00060460 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60424] = 16

EsoDoom.AotBlocks[0x60444] = function(S)
        -- 0x00060444 LW
        S.R1 = S.mem[(S.R2 + (332))] or 0
        -- 0x00060448 LW
        S.R8 = S.mem[(S.R2 + (328))] or 0
        -- 0x0006044c LW
        S.R10 = S.mem[(S.R2 + (16))] or 0
        -- 0x00060450 LW
        S.R20 = S.mem[(S.R2 + (312))] or 0
        -- 0x00060454 LW
        S.R22 = S.mem[(S.R2 + (304))] or 0
        -- 0x00060458 LW
        S.R26 = S.mem[(S.R2 + (288))] or 0
        -- 0x0006045c ADDI
        S.R2 = BitAnd((S.R2 + (336)), 0xFFFFFFFF)
        -- 0x00060460 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60444] = 8

EsoDoom.AotBlocks[0x60464] = function(S)
        -- 0x00060464 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00060468 ADDI
        S.R12 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x0006046c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00060470 SW
        S.mem[(S.R2 + (56))] = S.R29
        -- 0x00060474 SW
        S.mem[(S.R2 + (52))] = S.R13
        -- 0x00060478 SW
        S.mem[(S.R2 + (48))] = S.R6
        -- 0x0006047c SW
        S.mem[(S.R2 + (32))] = S.R28
        -- 0x00060480 SW
        S.mem[(S.R2 + (28))] = S.R31
        -- 0x00060484 SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x00060488 JAL
        S.R1 = 0x6048c
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x60464] = 10

EsoDoom.AotBlocks[0x6048c] = function(S)
        -- 0x0006048c BNE
        if S.R10 ~= S.R0 then S.pc = 0x603ec else S.pc = 0x60490 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6048c] = 1

EsoDoom.AotBlocks[0x60490] = function(S)
        -- 0x00060490 LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x00060494 LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x00060498 LW
        S.R29 = S.mem[(S.R2 + (56))] or 0
        -- 0x0006049c LW
        S.R13 = S.mem[(S.R2 + (52))] or 0
        -- 0x000604a0 LW
        S.R6 = S.mem[(S.R2 + (48))] or 0
        -- 0x000604a4 LW
        S.R28 = S.mem[(S.R2 + (32))] or 0
        -- 0x000604a8 LW
        S.R31 = S.mem[(S.R2 + (28))] or 0
        -- 0x000604ac LW
        S.R17 = S.mem[(S.R2 + (24))] or 0
        -- 0x000604b0 ADDI
        S.R27 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000604b4 JAL
        S.pc = 0x5f8e0
        return
end
EsoDoom.AotBlockInsnCounts[0x60490] = 10

EsoDoom.AotBlocks[0x604b8] = function(S)
        -- 0x000604b8 ADDI
        S.R28 = BitAnd((S.R2 + (272)), 0xFFFFFFFF)
        -- 0x000604bc SLLI
        S.R15 = BitAnd((S.R11 * 536870912), 0xFFFFFFFF)
        -- 0x000604c0 ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x7)
        -- 0x000604c4 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 3), 0xFFFFFFFF)
        -- 0x000604c8 ADDI
        S.R29 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x000604cc ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000604d0 ADDI
        S.R12 = BitAnd((S.R12 + (48)), 0xFFFFFFFF)
        -- 0x000604d4 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 3), 0xFFFFFFFF)
        -- 0x000604d8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R11), 0xFFFFFFFF)
        -- 0x000604dc SB
        do local a = S.R28 + (-1)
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
        -- 0x000604e0 ADDI
        S.R28 = BitAnd((S.R28 + (-1)), 0xFFFFFFFF)
        -- 0x000604e4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x604bc else S.pc = 0x604e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x604b8] = 12

EsoDoom.AotBlocks[0x604bc] = function(S)
        -- 0x000604bc SLLI
        S.R15 = BitAnd((S.R11 * 536870912), 0xFFFFFFFF)
        -- 0x000604c0 ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x7)
        -- 0x000604c4 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 3), 0xFFFFFFFF)
        -- 0x000604c8 ADDI
        S.R29 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x000604cc ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000604d0 ADDI
        S.R12 = BitAnd((S.R12 + (48)), 0xFFFFFFFF)
        -- 0x000604d4 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 3), 0xFFFFFFFF)
        -- 0x000604d8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R11), 0xFFFFFFFF)
        -- 0x000604dc SB
        do local a = S.R28 + (-1)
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
        -- 0x000604e0 ADDI
        S.R28 = BitAnd((S.R28 + (-1)), 0xFFFFFFFF)
        -- 0x000604e4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x604bc else S.pc = 0x604e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x604bc] = 11

EsoDoom.AotBlocks[0x604e8] = function(S)
        -- 0x000604e8 ADDI
        S.R12 = BitAnd((S.R12 + (-48)), 0xFFFFFFFF)
        -- 0x000604ec BEQ
        if S.R12 == S.R0 then S.pc = 0x604f8 else S.pc = 0x604f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x604e8] = 2

EsoDoom.AotBlocks[0x604f0] = function(S)
        -- 0x000604f0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R6, 0x1)
        -- 0x000604f4 BNE
        if S.R14 ~= S.R0 then S.pc = 0x606c8 else S.pc = 0x604f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x604f0] = 2

EsoDoom.AotBlocks[0x604f8] = function(S)
        -- 0x000604f8 ADDI
        S.R15 = BitAnd((S.R2 + (272)), 0xFFFFFFFF)
        -- 0x000604fc SUB
        S.R29 = BitAnd((S.R15 - S.R28), 0xFFFFFFFF)
        -- 0x00060500 ADDI
        S.R25 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00060504 BLT
        do local a = S.R13; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x60694 else S.pc = 0x60508 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x604f8] = 4

EsoDoom.AotBlocks[0x60500] = function(S)
        -- 0x00060500 ADDI
        S.R25 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00060504 BLT
        do local a = S.R13; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x60694 else S.pc = 0x60508 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60500] = 2

EsoDoom.AotBlocks[0x60508] = function(S)
        -- 0x00060508 SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x0006050c JAL
        S.pc = 0x5f854
        return
end
EsoDoom.AotBlockInsnCounts[0x60508] = 2

EsoDoom.AotBlocks[0x60510] = function(S)
        -- 0x00060510 ADDI
        S.R30 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00060514 ADDI
        S.R5 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00060518 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0006051c ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00060520 AUIPC
        S.R31 = 0x480520
        -- 0x00060524 ADDI
        S.R31 = BitAnd((S.R31 + (464)), 0xFFFFFFFF)
        -- 0x00060528 BGE
        do local a = S.R5; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x605e4 else S.pc = 0x6052c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60510] = 7

EsoDoom.AotBlocks[0x60514] = function(S)
        -- 0x00060514 ADDI
        S.R5 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00060518 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0006051c ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00060520 AUIPC
        S.R31 = 0x480520
        -- 0x00060524 ADDI
        S.R31 = BitAnd((S.R31 + (464)), 0xFFFFFFFF)
        -- 0x00060528 BGE
        do local a = S.R5; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x605e4 else S.pc = 0x6052c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60514] = 6

EsoDoom.AotBlocks[0x6052c] = function(S)
        -- 0x0006052c ADDI
        S.R15 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00060530 ADDI
        S.R24 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00060534 ADDI
        S.R27 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00060538 SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x0006053c ADDI
        S.R26 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00060540 SW
        S.mem[(S.R2 + (28))] = S.R30
        -- 0x00060544 ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00060548 SW
        S.mem[(S.R2 + (32))] = S.R28
        -- 0x0006054c SW
        S.mem[(S.R2 + (48))] = S.R6
        -- 0x00060550 SW
        S.mem[(S.R2 + (52))] = S.R13
        -- 0x00060554 SW
        S.mem[(S.R2 + (56))] = S.R29
        -- 0x00060558 AUIPC
        S.R22 = 0x480558
        -- 0x0006055c ADDI
        S.R22 = BitAnd((S.R22 + (408)), 0xFFFFFFFF)
        -- 0x00060560 JAL
        S.pc = 0x6056c
        return
end
EsoDoom.AotBlockInsnCounts[0x6052c] = 14

EsoDoom.AotBlocks[0x60564] = function(S)
        -- 0x00060564 ADDI
        S.R20 = BitAnd((S.R20 + (-16)), 0xFFFFFFFF)
        -- 0x00060568 BGE
        do local a = S.R5; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x605b8 else S.pc = 0x6056c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60564] = 2

EsoDoom.AotBlocks[0x60568] = function(S)
        -- 0x00060568 BGE
        do local a = S.R5; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x605b8 else S.pc = 0x6056c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60568] = 1

EsoDoom.AotBlocks[0x6056c] = function(S)
        -- 0x0006056c ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x00060570 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00060574 SW
        S.mem[(S.R15 + (0))] = S.R22
        -- 0x00060578 SW
        S.mem[(S.R15 + (4))] = S.R5
        -- 0x0006057c SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x00060580 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x00060584 ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x00060588 BGE
        do local a = S.R24; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x60564 else S.pc = 0x6058c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x6056c] = 8

EsoDoom.AotBlocks[0x6058c] = function(S)
        -- 0x0006058c LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00060590 ADDI
        S.R12 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x00060594 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00060598 JAL
        S.R1 = 0x6059c
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x6058c] = 4

EsoDoom.AotBlocks[0x6059c] = function(S)
        -- 0x0006059c BNE
        if S.R10 ~= S.R0 then S.pc = 0x603ec else S.pc = 0x605a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6059c] = 1

EsoDoom.AotBlocks[0x605a0] = function(S)
        -- 0x000605a0 ADDI
        S.R5 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x000605a4 ADDI
        S.R20 = BitAnd((S.R20 + (-16)), 0xFFFFFFFF)
        -- 0x000605a8 LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x000605ac LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x000605b0 ADDI
        S.R15 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000605b4 BLT
        do local a = S.R5; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x6056c else S.pc = 0x605b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x605a0] = 6

EsoDoom.AotBlocks[0x605b8] = function(S)
        -- 0x000605b8 LW
        S.R17 = S.mem[(S.R2 + (24))] or 0
        -- 0x000605bc LW
        S.R30 = S.mem[(S.R2 + (28))] or 0
        -- 0x000605c0 LW
        S.R28 = S.mem[(S.R2 + (32))] or 0
        -- 0x000605c4 LW
        S.R6 = S.mem[(S.R2 + (48))] or 0
        -- 0x000605c8 LW
        S.R13 = S.mem[(S.R2 + (52))] or 0
        -- 0x000605cc LW
        S.R29 = S.mem[(S.R2 + (56))] or 0
        -- 0x000605d0 ADDI
        S.R31 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000605d4 ADDI
        S.R22 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000605d8 ADDI
        S.R20 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x000605dc ADDI
        S.R26 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x000605e0 ADDI
        S.R27 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000605e4 ADD
        S.R12 = BitAnd((S.R22 + S.R12), 0xFFFFFFFF)
        -- 0x000605e8 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000605ec SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x000605f0 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x000605f4 SW
        S.mem[(S.R27 + (0))] = S.R31
        -- 0x000605f8 SW
        S.mem[(S.R27 + (4))] = S.R22
        -- 0x000605fc ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00060600 BLT
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x60adc else S.pc = 0x60604 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x605b8] = 19

EsoDoom.AotBlocks[0x605c4] = function(S)
        -- 0x000605c4 LW
        S.R6 = S.mem[(S.R2 + (48))] or 0
        -- 0x000605c8 LW
        S.R13 = S.mem[(S.R2 + (52))] or 0
        -- 0x000605cc LW
        S.R29 = S.mem[(S.R2 + (56))] or 0
        -- 0x000605d0 ADDI
        S.R31 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000605d4 ADDI
        S.R22 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000605d8 ADDI
        S.R20 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x000605dc ADDI
        S.R26 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x000605e0 ADDI
        S.R27 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000605e4 ADD
        S.R12 = BitAnd((S.R22 + S.R12), 0xFFFFFFFF)
        -- 0x000605e8 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000605ec SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x000605f0 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x000605f4 SW
        S.mem[(S.R27 + (0))] = S.R31
        -- 0x000605f8 SW
        S.mem[(S.R27 + (4))] = S.R22
        -- 0x000605fc ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00060600 BLT
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x60adc else S.pc = 0x60604 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x605c4] = 16

EsoDoom.AotBlocks[0x605e4] = function(S)
        -- 0x000605e4 ADD
        S.R12 = BitAnd((S.R22 + S.R12), 0xFFFFFFFF)
        -- 0x000605e8 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000605ec SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x000605f0 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x000605f4 SW
        S.mem[(S.R27 + (0))] = S.R31
        -- 0x000605f8 SW
        S.mem[(S.R27 + (4))] = S.R22
        -- 0x000605fc ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00060600 BLT
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x60adc else S.pc = 0x60604 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x605e4] = 8

EsoDoom.AotBlocks[0x60600] = function(S)
        -- 0x00060600 BLT
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x60adc else S.pc = 0x60604 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60600] = 1

EsoDoom.AotBlocks[0x60604] = function(S)
        -- 0x00060604 LBU
        do local a = S.R2 + (67); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00060608 ADDI
        S.R27 = BitAnd((S.R27 + (8)), 0xFFFFFFFF)
        -- 0x0006060c BNE
        if S.R11 ~= S.R0 then S.pc = 0x6065c else S.pc = 0x60610 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60604] = 3

EsoDoom.AotBlocks[0x60608] = function(S)
        -- 0x00060608 ADDI
        S.R27 = BitAnd((S.R27 + (8)), 0xFFFFFFFF)
        -- 0x0006060c BNE
        if S.R11 ~= S.R0 then S.pc = 0x6065c else S.pc = 0x60610 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60608] = 2

EsoDoom.AotBlocks[0x60610] = function(S)
        -- 0x00060610 BEQ
        if S.R30 == S.R0 then S.pc = 0x5f8e8 else S.pc = 0x60614 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60610] = 1

EsoDoom.AotBlocks[0x60614] = function(S)
        -- 0x00060614 ADDI
        S.R31 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00060618 JAL
        S.pc = 0x5f8b4
        return
end
EsoDoom.AotBlockInsnCounts[0x60614] = 2

EsoDoom.AotBlocks[0x60618] = function(S)
        -- 0x00060618 JAL
        S.pc = 0x5f8b4
        return
end
EsoDoom.AotBlockInsnCounts[0x60618] = 1

EsoDoom.AotBlocks[0x60628] = function(S)
        -- 0x00060628 ADDI
        S.R29 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0006062c ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00060630 SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x00060634 ADDI
        S.R28 = BitAnd((S.R2 + (272)), 0xFFFFFFFF)
        -- 0x00060638 JAL
        S.pc = 0x5f854
        return
end
EsoDoom.AotBlockInsnCounts[0x60628] = 5

EsoDoom.AotBlocks[0x6062c] = function(S)
        -- 0x0006062c ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00060630 SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x00060634 ADDI
        S.R28 = BitAnd((S.R2 + (272)), 0xFFFFFFFF)
        -- 0x00060638 JAL
        S.pc = 0x5f854
        return
end
EsoDoom.AotBlockInsnCounts[0x6062c] = 4

EsoDoom.AotBlocks[0x6063c] = function(S)
        -- 0x0006063c ADDI
        S.R25 = BitAnd((S.R25 + (1)), 0xFFFFFFFF)
        -- 0x00060640 SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x00060644 ADDI
        S.R29 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00060648 ADDI
        S.R28 = BitAnd((S.R2 + (271)), 0xFFFFFFFF)
        -- 0x0006064c JAL
        S.pc = 0x5fc68
        return
end
EsoDoom.AotBlockInsnCounts[0x6063c] = 5

EsoDoom.AotBlocks[0x60648] = function(S)
        -- 0x00060648 ADDI
        S.R28 = BitAnd((S.R2 + (271)), 0xFFFFFFFF)
        -- 0x0006064c JAL
        S.pc = 0x5fc68
        return
end
EsoDoom.AotBlockInsnCounts[0x60648] = 2

EsoDoom.AotBlocks[0x60650] = function(S)
        -- 0x00060650 SLLI
        S.R13 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x00060654 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f6f4 else S.pc = 0x60658 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60650] = 2

EsoDoom.AotBlocks[0x60658] = function(S)
        -- 0x00060658 JAL
        S.pc = 0x60e18
        return
end
EsoDoom.AotBlockInsnCounts[0x60658] = 1

EsoDoom.AotBlocks[0x6065c] = function(S)
        -- 0x0006065c ADDI
        S.R31 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00060660 JAL
        S.pc = 0x5f884
        return
end
EsoDoom.AotBlockInsnCounts[0x6065c] = 2

EsoDoom.AotBlocks[0x6066c] = function(S)
        -- 0x0006066c SRAI
        S.R22 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00060670 ADDI
        S.R12 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00060674 JAL
        S.pc = 0x5fc34
        return
end
EsoDoom.AotBlockInsnCounts[0x6066c] = 3

EsoDoom.AotBlocks[0x60680] = function(S)
        -- 0x00060680 ADDI
        S.R26 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00060684 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00060688 SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x0006068c SW
        S.mem[(S.R14 + (4))] = S.R12
        -- 0x00060690 JAL
        S.pc = 0x5f774
        return
end
EsoDoom.AotBlockInsnCounts[0x60680] = 5

EsoDoom.AotBlocks[0x6068c] = function(S)
        -- 0x0006068c SW
        S.mem[(S.R14 + (4))] = S.R12
        -- 0x00060690 JAL
        S.pc = 0x5f774
        return
end
EsoDoom.AotBlockInsnCounts[0x6068c] = 2

EsoDoom.AotBlocks[0x60694] = function(S)
        -- 0x00060694 ADDI
        S.R25 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x00060698 SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x0006069c JAL
        S.pc = 0x5f854
        return
end
EsoDoom.AotBlockInsnCounts[0x60694] = 3

EsoDoom.AotBlocks[0x606c8] = function(S)
        -- 0x000606c8 ADDI
        S.R14 = BitAnd((S.R29 + (-2)), 0xFFFFFFFF)
        -- 0x000606cc ADDI
        S.R12 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x000606d0 ADDI
        S.R15 = BitAnd((S.R2 + (272)), 0xFFFFFFFF)
        -- 0x000606d4 SUB
        S.R29 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x000606d8 SB
        do local a = S.R28 + (-1)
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
        -- 0x000606dc ADDI
        S.R25 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000606e0 BGE
        do local a = S.R13; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x606e8 else S.pc = 0x606e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x606c8] = 7

EsoDoom.AotBlocks[0x606e4] = function(S)
        -- 0x000606e4 ADDI
        S.R25 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x000606e8 ADDI
        S.R28 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000606ec SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x000606f0 JAL
        S.pc = 0x5f854
        return
end
EsoDoom.AotBlockInsnCounts[0x606e4] = 4

EsoDoom.AotBlocks[0x606e8] = function(S)
        -- 0x000606e8 ADDI
        S.R28 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000606ec SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x000606f0 JAL
        S.pc = 0x5f854
        return
end
EsoDoom.AotBlockInsnCounts[0x606e8] = 3

EsoDoom.AotBlocks[0x606f4] = function(S)
        -- 0x000606f4 LBU
        do local a = S.R2 + (67); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000606f8 ADDI
        S.R25 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000606fc BEQ
        if S.R14 == S.R0 then S.pc = 0x5fe2c else S.pc = 0x60700 end
        return
end
EsoDoom.AotBlockInsnCounts[0x606f4] = 3

EsoDoom.AotBlocks[0x60700] = function(S)
        -- 0x00060700 JAL
        S.pc = 0x6063c
        return
end
EsoDoom.AotBlockInsnCounts[0x60700] = 1

EsoDoom.AotBlocks[0x60704] = function(S)
        -- 0x00060704 ORI
        S.R6 = BitAnd(EsoDoom.BitOr(S.R25, 0x2), 0xFFFFFFFF)
        -- 0x00060708 ADDI
        S.R26 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0006070c ADDI
        S.R30 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00060710 AUIPC
        S.R10 = 0x6a710
        -- 0x00060714 ADDI
        S.R10 = BitAnd((S.R10 + (316)), 0xFFFFFFFF)
        -- 0x00060718 ADDI
        S.R28 = BitAnd((S.R2 + (272)), 0xFFFFFFFF)
        -- 0x0006071c ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xf)
        -- 0x00060720 ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00060724 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00060728 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 4), 0xFFFFFFFF)
        -- 0x0006072c ADDI
        S.R28 = BitAnd((S.R28 + (-1)), 0xFFFFFFFF)
        -- 0x00060730 SB
        do local a = S.R28 + (0)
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
        -- 0x00060734 SLLI
        S.R15 = BitAnd((S.R11 * 268435456), 0xFFFFFFFF)
        -- 0x00060738 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0006073c SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 4), 0xFFFFFFFF)
        -- 0x00060740 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R11), 0xFFFFFFFF)
        -- 0x00060744 BNE
        if S.R15 ~= S.R0 then S.pc = 0x6071c else S.pc = 0x60748 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60704] = 17

EsoDoom.AotBlocks[0x60708] = function(S)
        -- 0x00060708 ADDI
        S.R26 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0006070c ADDI
        S.R30 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00060710 AUIPC
        S.R10 = 0x6a710
        -- 0x00060714 ADDI
        S.R10 = BitAnd((S.R10 + (316)), 0xFFFFFFFF)
        -- 0x00060718 ADDI
        S.R28 = BitAnd((S.R2 + (272)), 0xFFFFFFFF)
        -- 0x0006071c ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xf)
        -- 0x00060720 ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00060724 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00060728 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 4), 0xFFFFFFFF)
        -- 0x0006072c ADDI
        S.R28 = BitAnd((S.R28 + (-1)), 0xFFFFFFFF)
        -- 0x00060730 SB
        do local a = S.R28 + (0)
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
        -- 0x00060734 SLLI
        S.R15 = BitAnd((S.R11 * 268435456), 0xFFFFFFFF)
        -- 0x00060738 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0006073c SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 4), 0xFFFFFFFF)
        -- 0x00060740 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R11), 0xFFFFFFFF)
        -- 0x00060744 BNE
        if S.R15 ~= S.R0 then S.pc = 0x6071c else S.pc = 0x60748 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60708] = 16

EsoDoom.AotBlocks[0x60718] = function(S)
        -- 0x00060718 ADDI
        S.R28 = BitAnd((S.R2 + (272)), 0xFFFFFFFF)
        -- 0x0006071c ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xf)
        -- 0x00060720 ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00060724 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00060728 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 4), 0xFFFFFFFF)
        -- 0x0006072c ADDI
        S.R28 = BitAnd((S.R28 + (-1)), 0xFFFFFFFF)
        -- 0x00060730 SB
        do local a = S.R28 + (0)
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
        -- 0x00060734 SLLI
        S.R15 = BitAnd((S.R11 * 268435456), 0xFFFFFFFF)
        -- 0x00060738 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0006073c SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 4), 0xFFFFFFFF)
        -- 0x00060740 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R11), 0xFFFFFFFF)
        -- 0x00060744 BNE
        if S.R15 ~= S.R0 then S.pc = 0x6071c else S.pc = 0x60748 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60718] = 12

EsoDoom.AotBlocks[0x6071c] = function(S)
        -- 0x0006071c ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xf)
        -- 0x00060720 ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00060724 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00060728 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 4), 0xFFFFFFFF)
        -- 0x0006072c ADDI
        S.R28 = BitAnd((S.R28 + (-1)), 0xFFFFFFFF)
        -- 0x00060730 SB
        do local a = S.R28 + (0)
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
        -- 0x00060734 SLLI
        S.R15 = BitAnd((S.R11 * 268435456), 0xFFFFFFFF)
        -- 0x00060738 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0006073c SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 4), 0xFFFFFFFF)
        -- 0x00060740 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R11), 0xFFFFFFFF)
        -- 0x00060744 BNE
        if S.R15 ~= S.R0 then S.pc = 0x6071c else S.pc = 0x60748 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6071c] = 11

EsoDoom.AotBlocks[0x60748] = function(S)
        -- 0x00060748 ADDI
        S.R15 = BitAnd((S.R2 + (272)), 0xFFFFFFFF)
        -- 0x0006074c SUB
        S.R29 = BitAnd((S.R15 - S.R28), 0xFFFFFFFF)
        -- 0x00060750 ADDI
        S.R25 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x00060754 BGE
        do local a = S.R29; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x6075c else S.pc = 0x60758 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60748] = 4

EsoDoom.AotBlocks[0x60758] = function(S)
        -- 0x00060758 ADDI
        S.R25 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0006075c BEQ
        if S.R30 == S.R0 then S.pc = 0x6082c else S.pc = 0x60760 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60758] = 2

EsoDoom.AotBlocks[0x6075c] = function(S)
        -- 0x0006075c BEQ
        if S.R30 == S.R0 then S.pc = 0x6082c else S.pc = 0x60760 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6075c] = 1

EsoDoom.AotBlocks[0x60760] = function(S)
        -- 0x00060760 LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x00060764 LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x00060768 ANDI
        S.R31 = EsoDoom.BitAnd(S.R6, 0x84)
        -- 0x0006076c ADDI
        S.R25 = BitAnd((S.R25 + (2)), 0xFFFFFFFF)
        -- 0x00060770 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00060774 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00060778 BNE
        if S.R31 ~= S.R0 then S.pc = 0x600c4 else S.pc = 0x6077c end
        return
end
EsoDoom.AotBlockInsnCounts[0x60760] = 7

EsoDoom.AotBlocks[0x6077c] = function(S)
        -- 0x0006077c SUB
        S.R22 = BitAnd((S.R17 - S.R25), 0xFFFFFFFF)
        -- 0x00060780 SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x00060784 BGE
        do local a = S.R0; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f8b4 else S.pc = 0x60788 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x6077c] = 3

EsoDoom.AotBlocks[0x60788] = function(S)
        -- 0x00060788 ADDI
        S.R30 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0006078c JAL
        S.pc = 0x60514
        return
end
EsoDoom.AotBlockInsnCounts[0x60788] = 2

EsoDoom.AotBlocks[0x607a8] = function(S)
        -- 0x000607a8 ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000607ac ADDI
        S.R20 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000607b0 JAL
        S.pc = 0x5f7dc
        return
end
EsoDoom.AotBlockInsnCounts[0x607a8] = 3

EsoDoom.AotBlocks[0x607d8] = function(S)
        -- 0x000607d8 ADDI
        S.R6 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x000607dc AUIPC
        S.R10 = 0x6a7dc
        -- 0x000607e0 ADDI
        S.R10 = BitAnd((S.R10 + (132)), 0xFFFFFFFF)
        -- 0x000607e4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R6, 0x20)
        -- 0x000607e8 BEQ
        if S.R14 == S.R0 then S.pc = 0x60a98 else S.pc = 0x607ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x607d8] = 5

EsoDoom.AotBlocks[0x607dc] = function(S)
        -- 0x000607dc AUIPC
        S.R10 = 0x6a7dc
        -- 0x000607e0 ADDI
        S.R10 = BitAnd((S.R10 + (132)), 0xFFFFFFFF)
        -- 0x000607e4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R6, 0x20)
        -- 0x000607e8 BEQ
        if S.R14 == S.R0 then S.pc = 0x60a98 else S.pc = 0x607ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x607dc] = 4

EsoDoom.AotBlocks[0x607ec] = function(S)
        -- 0x000607ec ADDI
        S.R11 = BitAnd((S.R26 + (7)), 0xFFFFFFFF)
        -- 0x000607f0 ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0xfffffff8)
        -- 0x000607f4 LW
        S.R14 = S.mem[(S.R11 + (0))] or 0
        -- 0x000607f8 ADDI
        S.R26 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x000607fc LW
        S.R11 = S.mem[(S.R11 + (4))] or 0
        -- 0x00060800 ANDI
        S.R28 = EsoDoom.BitAnd(S.R6, 0x1)
        -- 0x00060804 OR
        S.R29 = BitAnd(EsoDoom.BitOr(S.R14, S.R11), 0xFFFFFFFF)
        -- 0x00060808 BEQ
        if S.R28 == S.R0 then S.pc = 0x60810 else S.pc = 0x6080c end
        return
end
EsoDoom.AotBlockInsnCounts[0x607ec] = 8

EsoDoom.AotBlocks[0x60800] = function(S)
        -- 0x00060800 ANDI
        S.R28 = EsoDoom.BitAnd(S.R6, 0x1)
        -- 0x00060804 OR
        S.R29 = BitAnd(EsoDoom.BitOr(S.R14, S.R11), 0xFFFFFFFF)
        -- 0x00060808 BEQ
        if S.R28 == S.R0 then S.pc = 0x60810 else S.pc = 0x6080c end
        return
end
EsoDoom.AotBlockInsnCounts[0x60800] = 3

EsoDoom.AotBlocks[0x60808] = function(S)
        -- 0x00060808 BEQ
        if S.R28 == S.R0 then S.pc = 0x60810 else S.pc = 0x6080c end
        return
end
EsoDoom.AotBlockInsnCounts[0x60808] = 1

EsoDoom.AotBlocks[0x6080c] = function(S)
        -- 0x0006080c BNE
        if S.R29 ~= S.R0 then S.pc = 0x60b48 else S.pc = 0x60810 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6080c] = 1

EsoDoom.AotBlocks[0x60810] = function(S)
        -- 0x00060810 SB
        do local a = S.R2 + (67)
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
        -- 0x00060814 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x60ad0 else S.pc = 0x60818 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60810] = 2

EsoDoom.AotBlocks[0x60818] = function(S)
        -- 0x00060818 ANDI
        S.R6 = EsoDoom.BitAnd(S.R6, 0xfffffb7f)
        -- 0x0006081c BNE
        if S.R13 ~= S.R0 then S.pc = 0x60e58 else S.pc = 0x60820 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60818] = 2

EsoDoom.AotBlocks[0x60820] = function(S)
        -- 0x00060820 BNE
        if S.R29 ~= S.R0 then S.pc = 0x60e58 else S.pc = 0x60824 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60820] = 1

EsoDoom.AotBlocks[0x60824] = function(S)
        -- 0x00060824 ADDI
        S.R28 = BitAnd((S.R2 + (272)), 0xFFFFFFFF)
        -- 0x00060828 ADDI
        S.R25 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0006082c LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x00060830 LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x00060834 ANDI
        S.R31 = EsoDoom.BitAnd(S.R6, 0x84)
        -- 0x00060838 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0006083c ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00060840 BEQ
        if S.R31 == S.R0 then S.pc = 0x60ea8 else S.pc = 0x60844 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60824] = 8

EsoDoom.AotBlocks[0x6082c] = function(S)
        -- 0x0006082c LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x00060830 LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x00060834 ANDI
        S.R31 = EsoDoom.BitAnd(S.R6, 0x84)
        -- 0x00060838 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0006083c ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00060840 BEQ
        if S.R31 == S.R0 then S.pc = 0x60ea8 else S.pc = 0x60844 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6082c] = 6

EsoDoom.AotBlocks[0x60844] = function(S)
        -- 0x00060844 LBU
        do local a = S.R2 + (67); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00060848 SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x0006084c ADDI
        S.R30 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00060850 BEQ
        if S.R11 == S.R0 then S.pc = 0x60858 else S.pc = 0x60854 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60844] = 4

EsoDoom.AotBlocks[0x60854] = function(S)
        -- 0x00060854 JAL
        S.pc = 0x5f884
        return
end
EsoDoom.AotBlockInsnCounts[0x60854] = 1

EsoDoom.AotBlocks[0x60858] = function(S)
        -- 0x00060858 JAL
        S.pc = 0x5f8e0
        return
end
EsoDoom.AotBlockInsnCounts[0x60858] = 1

EsoDoom.AotBlocks[0x609ac] = function(S)
        -- 0x000609ac ANDI
        S.R15 = EsoDoom.BitAnd(S.R6, 0x400)
        -- 0x000609b0 SW
        S.mem[(S.R2 + (52))] = S.R20
        -- 0x000609b4 ADDI
        S.R24 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000609b8 SW
        S.mem[(S.R2 + (20))] = S.R15
        -- 0x000609bc ADDI
        S.R25 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000609c0 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x000609c4 SW
        S.mem[(S.R2 + (32))] = S.R6
        -- 0x000609c8 SW
        S.mem[(S.R2 + (48))] = S.R13
        -- 0x000609cc ADDI
        S.R20 = BitAnd((S.R2 + (272)), 0xFFFFFFFF)
        -- 0x000609d0 SW
        S.mem[(S.R2 + (56))] = S.R26
        -- 0x000609d4 ADDI
        S.R22 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000609d8 SW
        S.mem[(S.R2 + (60))] = S.R8
        -- 0x000609dc JAL
        S.pc = 0x60a0c
        return
end
EsoDoom.AotBlockInsnCounts[0x609ac] = 13

EsoDoom.AotBlocks[0x609e0] = function(S)
        -- 0x000609e0 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000609e4 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x000609e8 ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x000609ec ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000609f0 SW
        S.mem[(S.R2 + (24))] = S.R22
        -- 0x000609f4 ADDI
        S.R26 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x000609f8 JAL
        S.R1 = 0x609fc
        S.pc = 0x61b00
        return
end
EsoDoom.AotBlockInsnCounts[0x609e0] = 7

EsoDoom.AotBlocks[0x609fc] = function(S)
        -- 0x000609fc ADDI
        S.R20 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00060a00 ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00060a04 ADDI
        S.R24 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00060a08 BEQ
        if S.R26 == S.R0 then S.pc = 0x60da8 else S.pc = 0x60a0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x609fc] = 4

EsoDoom.AotBlocks[0x60a0c] = function(S)
        -- 0x00060a0c ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00060a10 ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00060a14 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00060a18 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00060a1c JAL
        S.R1 = 0x60a20
        S.pc = 0x621ac
        return
end
EsoDoom.AotBlockInsnCounts[0x60a0c] = 5

EsoDoom.AotBlocks[0x60a20] = function(S)
        -- 0x00060a20 LW
        S.R15 = S.mem[(S.R2 + (20))] or 0
        -- 0x00060a24 ADDI
        S.R13 = BitAnd((S.R10 + (48)), 0xFFFFFFFF)
        -- 0x00060a28 SB
        do local a = S.R20 + (-1)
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
        -- 0x00060a2c ADDI
        S.R8 = BitAnd((S.R20 + (-1)), 0xFFFFFFFF)
        -- 0x00060a30 ADDI
        S.R25 = BitAnd((S.R25 + (1)), 0xFFFFFFFF)
        -- 0x00060a34 BEQ
        if S.R15 == S.R0 then S.pc = 0x609e0 else S.pc = 0x60a38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60a20] = 6

EsoDoom.AotBlocks[0x60a38] = function(S)
        -- 0x00060a38 LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x00060a3c LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00060a40 BNE
        if S.R15 ~= S.R25 then S.pc = 0x609e0 else S.pc = 0x60a44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60a38] = 3

EsoDoom.AotBlocks[0x60a44] = function(S)
        -- 0x00060a44 ADDI
        S.R15 = BitAnd((S.R15 + (-255)), 0xFFFFFFFF)
        -- 0x00060a48 BEQ
        if S.R15 == S.R0 then S.pc = 0x609e0 else S.pc = 0x60a4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x60a44] = 2

EsoDoom.AotBlocks[0x60a4c] = function(S)
        -- 0x00060a4c BNE
        if S.R24 ~= S.R0 then S.pc = 0x60d44 else S.pc = 0x60a50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60a4c] = 1

EsoDoom.AotBlocks[0x60a50] = function(S)
        -- 0x00060a50 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00060a54 BLTU
        if S.R15 < S.R22 then S.pc = 0x60d44 else S.pc = 0x60a58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60a50] = 2

EsoDoom.AotBlocks[0x60a58] = function(S)
        -- 0x00060a58 LW
        S.R13 = S.mem[(S.R2 + (48))] or 0
        -- 0x00060a5c ADDI
        S.R28 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00060a60 ADDI
        S.R15 = BitAnd((S.R2 + (272)), 0xFFFFFFFF)
        -- 0x00060a64 SUB
        S.R29 = BitAnd((S.R15 - S.R28), 0xFFFFFFFF)
        -- 0x00060a68 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x00060a6c LW
        S.R6 = S.mem[(S.R2 + (32))] or 0
        -- 0x00060a70 LW
        S.R20 = S.mem[(S.R2 + (52))] or 0
        -- 0x00060a74 LW
        S.R26 = S.mem[(S.R2 + (56))] or 0
        -- 0x00060a78 LW
        S.R8 = S.mem[(S.R2 + (60))] or 0
        -- 0x00060a7c LBU
        do local a = S.R2 + (67); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00060a80 ADDI
        S.R25 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00060a84 BGE
        do local a = S.R13; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x60a8c else S.pc = 0x60a88 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60a58] = 12

EsoDoom.AotBlocks[0x60a88] = function(S)
        -- 0x00060a88 ADDI
        S.R25 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x00060a8c SLTU
        S.R14 = (S.R0 < S.R14) and 1 or 0
        -- 0x00060a90 ADD
        S.R25 = BitAnd((S.R25 + S.R14), 0xFFFFFFFF)
        -- 0x00060a94 JAL
        S.pc = 0x6082c
        return
end
EsoDoom.AotBlockInsnCounts[0x60a88] = 4

EsoDoom.AotBlocks[0x60a8c] = function(S)
        -- 0x00060a8c SLTU
        S.R14 = (S.R0 < S.R14) and 1 or 0
        -- 0x00060a90 ADD
        S.R25 = BitAnd((S.R25 + S.R14), 0xFFFFFFFF)
        -- 0x00060a94 JAL
        S.pc = 0x6082c
        return
end
EsoDoom.AotBlockInsnCounts[0x60a8c] = 3

EsoDoom.AotBlocks[0x60a98] = function(S)
        -- 0x00060a98 ANDI
        S.R11 = EsoDoom.BitAnd(S.R6, 0x10)
        -- 0x00060a9c LW
        S.R14 = S.mem[(S.R26 + (0))] or 0
        -- 0x00060aa0 ADDI
        S.R26 = BitAnd((S.R26 + (4)), 0xFFFFFFFF)
        -- 0x00060aa4 BNE
        if S.R11 ~= S.R0 then S.pc = 0x60ac8 else S.pc = 0x60aa8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60a98] = 4

EsoDoom.AotBlocks[0x60aa8] = function(S)
        -- 0x00060aa8 ANDI
        S.R11 = EsoDoom.BitAnd(S.R6, 0x40)
        -- 0x00060aac BEQ
        if S.R11 == S.R0 then S.pc = 0x60ac0 else S.pc = 0x60ab0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60aa8] = 2

EsoDoom.AotBlocks[0x60ab0] = function(S)
        -- 0x00060ab0 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00060ab4 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00060ab8 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00060abc JAL
        S.pc = 0x60800
        return
end
EsoDoom.AotBlockInsnCounts[0x60ab0] = 4

EsoDoom.AotBlocks[0x60ac0] = function(S)
        -- 0x00060ac0 ANDI
        S.R11 = EsoDoom.BitAnd(S.R6, 0x200)
        -- 0x00060ac4 BNE
        if S.R11 ~= S.R0 then S.pc = 0x60ca4 else S.pc = 0x60ac8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60ac0] = 2

EsoDoom.AotBlocks[0x60ac8] = function(S)
        -- 0x00060ac8 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00060acc JAL
        S.pc = 0x60800
        return
end
EsoDoom.AotBlockInsnCounts[0x60ac8] = 2

EsoDoom.AotBlocks[0x60ad0] = function(S)
        -- 0x00060ad0 ANDI
        S.R6 = EsoDoom.BitAnd(S.R6, 0xfffffbff)
        -- 0x00060ad4 ADDI
        S.R30 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00060ad8 JAL
        S.pc = 0x60718
        return
end
EsoDoom.AotBlockInsnCounts[0x60ad0] = 3

EsoDoom.AotBlocks[0x60adc] = function(S)
        -- 0x00060adc LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00060ae0 ADDI
        S.R12 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x00060ae4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00060ae8 SW
        S.mem[(S.R2 + (56))] = S.R29
        -- 0x00060aec SW
        S.mem[(S.R2 + (52))] = S.R13
        -- 0x00060af0 SW
        S.mem[(S.R2 + (48))] = S.R6
        -- 0x00060af4 SW
        S.mem[(S.R2 + (32))] = S.R28
        -- 0x00060af8 SW
        S.mem[(S.R2 + (28))] = S.R30
        -- 0x00060afc SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x00060b00 JAL
        S.R1 = 0x60b04
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x60adc] = 10

EsoDoom.AotBlocks[0x60b04] = function(S)
        -- 0x00060b04 ADDI
        S.R31 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00060b08 BNE
        if S.R10 ~= S.R0 then S.pc = 0x603ec else S.pc = 0x60b0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x60b04] = 2

EsoDoom.AotBlocks[0x60b0c] = function(S)
        -- 0x00060b0c LBU
        do local a = S.R2 + (67); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00060b10 LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x00060b14 LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x00060b18 LW
        S.R17 = S.mem[(S.R2 + (24))] or 0
        -- 0x00060b1c LW
        S.R30 = S.mem[(S.R2 + (28))] or 0
        -- 0x00060b20 LW
        S.R28 = S.mem[(S.R2 + (32))] or 0
        -- 0x00060b24 LW
        S.R6 = S.mem[(S.R2 + (48))] or 0
        -- 0x00060b28 LW
        S.R13 = S.mem[(S.R2 + (52))] or 0
        -- 0x00060b2c LW
        S.R29 = S.mem[(S.R2 + (56))] or 0
        -- 0x00060b30 ADDI
        S.R27 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00060b34 BEQ
        if S.R15 == S.R0 then S.pc = 0x60b3c else S.pc = 0x60b38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60b0c] = 11

EsoDoom.AotBlocks[0x60b38] = function(S)
        -- 0x00060b38 JAL
        S.pc = 0x5f884
        return
end
EsoDoom.AotBlockInsnCounts[0x60b38] = 1

EsoDoom.AotBlocks[0x60b3c] = function(S)
        -- 0x00060b3c BEQ
        if S.R30 == S.R0 then S.pc = 0x60b44 else S.pc = 0x60b40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60b3c] = 1

EsoDoom.AotBlocks[0x60b40] = function(S)
        -- 0x00060b40 JAL
        S.pc = 0x5f8b4
        return
end
EsoDoom.AotBlockInsnCounts[0x60b40] = 1

EsoDoom.AotBlocks[0x60b44] = function(S)
        -- 0x00060b44 JAL
        S.pc = 0x5f8e8
        return
end
EsoDoom.AotBlockInsnCounts[0x60b44] = 1

EsoDoom.AotBlocks[0x60b48] = function(S)
        -- 0x00060b48 SB
        do local a = S.R2 + (69)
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
        -- 0x00060b4c ADDI
        S.R12 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x00060b50 SB
        do local a = S.R2 + (67)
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
        -- 0x00060b54 SB
        do local a = S.R2 + (68)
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
        -- 0x00060b58 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x60c54 else S.pc = 0x60b5c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60b48] = 5

EsoDoom.AotBlocks[0x60b5c] = function(S)
        -- 0x00060b5c ANDI
        S.R6 = EsoDoom.BitAnd(S.R6, 0xfffffb7f)
        -- 0x00060b60 ORI
        S.R6 = BitAnd(EsoDoom.BitOr(S.R6, 0x2), 0xFFFFFFFF)
        -- 0x00060b64 ADDI
        S.R30 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00060b68 JAL
        S.pc = 0x60718
        return
end
EsoDoom.AotBlockInsnCounts[0x60b5c] = 4

EsoDoom.AotBlocks[0x60b90] = function(S)
        -- 0x00060b90 LW
        S.R10 = S.mem[(S.R20 + (88))] or 0
        -- 0x00060b94 JAL
        S.R1 = 0x60b98
        S.pc = 0x54788
        return
end
EsoDoom.AotBlockInsnCounts[0x60b90] = 2

EsoDoom.AotBlocks[0x60b98] = function(S)
        -- 0x00060b98 LH
        do local a = S.R20 + (12); local m = a % 4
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
        -- 0x00060b9c JAL
        S.pc = 0x6041c
        return
end
EsoDoom.AotBlockInsnCounts[0x60b98] = 2

EsoDoom.AotBlocks[0x60ba0] = function(S)
        -- 0x00060ba0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00060ba4 JAL
        S.R1 = 0x60ba8
        S.pc = 0x522a0
        return
end
EsoDoom.AotBlockInsnCounts[0x60ba0] = 2

EsoDoom.AotBlocks[0x60ba8] = function(S)
        -- 0x00060ba8 JAL
        S.pc = 0x5f6b0
        return
end
EsoDoom.AotBlockInsnCounts[0x60ba8] = 1

EsoDoom.AotBlocks[0x60bac] = function(S)
        -- 0x00060bac LW
        S.R14 = S.mem[(S.R26 + (0))] or 0
        -- 0x00060bb0 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00060bb4 ADDI
        S.R26 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00060bb8 SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x00060bbc JAL
        S.pc = 0x5f774
        return
end
EsoDoom.AotBlockInsnCounts[0x60bac] = 5

EsoDoom.AotBlocks[0x60bbc] = function(S)
        -- 0x00060bbc JAL
        S.pc = 0x5f774
        return
end
EsoDoom.AotBlockInsnCounts[0x60bbc] = 1

EsoDoom.AotBlocks[0x60c54] = function(S)
        -- 0x00060c54 ANDI
        S.R6 = EsoDoom.BitAnd(S.R6, 0xfffffbff)
        -- 0x00060c58 ORI
        S.R6 = BitAnd(EsoDoom.BitOr(S.R6, 0x2), 0xFFFFFFFF)
        -- 0x00060c5c ADDI
        S.R30 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00060c60 JAL
        S.pc = 0x60718
        return
end
EsoDoom.AotBlockInsnCounts[0x60c54] = 4

EsoDoom.AotBlocks[0x60c80] = function(S)
        -- 0x00060c80 LW
        S.R14 = S.mem[(S.R26 + (0))] or 0
        -- 0x00060c84 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00060c88 ADDI
        S.R26 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00060c8c SH
        do local a = S.R14 + (0)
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
        -- 0x00060c90 JAL
        S.pc = 0x5f774
        return
end
EsoDoom.AotBlockInsnCounts[0x60c80] = 5

EsoDoom.AotBlocks[0x60ca4] = function(S)
        -- 0x00060ca4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xff)
        -- 0x00060ca8 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00060cac JAL
        S.pc = 0x60800
        return
end
EsoDoom.AotBlockInsnCounts[0x60ca4] = 3

EsoDoom.AotBlocks[0x60d38] = function(S)
        -- 0x00060d38 LW
        S.R10 = S.mem[(S.R20 + (88))] or 0
        -- 0x00060d3c JAL
        S.R1 = 0x60d40
        S.pc = 0x54788
        return
end
EsoDoom.AotBlockInsnCounts[0x60d38] = 2

EsoDoom.AotBlocks[0x60d40] = function(S)
        -- 0x00060d40 JAL
        S.pc = 0x5f9a0
        return
end
EsoDoom.AotBlockInsnCounts[0x60d40] = 1

EsoDoom.AotBlocks[0x60d44] = function(S)
        -- 0x00060d44 LW
        S.R12 = S.mem[(S.R2 + (40))] or 0
        -- 0x00060d48 LW
        S.R11 = S.mem[(S.R2 + (44))] or 0
        -- 0x00060d4c ADDI
        S.R25 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00060d50 SUB
        S.R20 = BitAnd((S.R8 - S.R12), 0xFFFFFFFF)
        -- 0x00060d54 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00060d58 JAL
        S.R1 = 0x60d5c
        S.pc = 0x542c0
        return
end
EsoDoom.AotBlockInsnCounts[0x60d44] = 6

EsoDoom.AotBlocks[0x60d5c] = function(S)
        -- 0x00060d5c LW
        S.R14 = S.mem[(S.R2 + (36))] or 0
        -- 0x00060d60 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00060d64 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00060d68 LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00060d6c ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00060d70 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00060d74 SLTU
        S.R15 = (S.R0 < S.R15) and 1 or 0
        -- 0x00060d78 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00060d7c SW
        S.mem[(S.R2 + (36))] = S.R15
        -- 0x00060d80 JAL
        S.R1 = 0x60d84
        S.pc = 0x61b00
        return
end
EsoDoom.AotBlockInsnCounts[0x60d5c] = 10

EsoDoom.AotBlocks[0x60d84] = function(S)
        -- 0x00060d84 ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00060d88 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00060d8c ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00060d90 ADDI
        S.R24 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00060d94 JAL
        S.R1 = 0x60d98
        S.pc = 0x621ac
        return
end
EsoDoom.AotBlockInsnCounts[0x60d84] = 5

EsoDoom.AotBlocks[0x60d98] = function(S)
        -- 0x00060d98 ADDI
        S.R15 = BitAnd((S.R10 + (48)), 0xFFFFFFFF)
        -- 0x00060d9c ADDI
        S.R8 = BitAnd((S.R20 + (-1)), 0xFFFFFFFF)
        -- 0x00060da0 SB
        do local a = S.R20 + (-1)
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
        -- 0x00060da4 JAL
        S.pc = 0x60a38
        return
end
EsoDoom.AotBlockInsnCounts[0x60d98] = 4

EsoDoom.AotBlocks[0x60da8] = function(S)
        -- 0x00060da8 LW
        S.R15 = S.mem[(S.R2 + (24))] or 0
        -- 0x00060dac ADDI
        S.R13 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00060db0 BLTU
        if S.R13 < S.R15 then S.pc = 0x60a0c else S.pc = 0x60db4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60da8] = 3

EsoDoom.AotBlocks[0x60db4] = function(S)
        -- 0x00060db4 JAL
        S.pc = 0x60a58
        return
end
EsoDoom.AotBlockInsnCounts[0x60db4] = 1

EsoDoom.AotBlocks[0x60ddc] = function(S)
        -- 0x00060ddc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00060de0 ADDI
        S.R12 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x00060de4 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00060de8 JAL
        S.R1 = 0x60dec
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x60ddc] = 4

EsoDoom.AotBlocks[0x60dec] = function(S)
        -- 0x00060dec BNE
        if S.R10 ~= S.R0 then S.pc = 0x60df4 else S.pc = 0x60df0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60dec] = 1

EsoDoom.AotBlocks[0x60df0] = function(S)
        -- 0x00060df0 JAL
        S.pc = 0x5fa60
        return
end
EsoDoom.AotBlockInsnCounts[0x60df0] = 1

EsoDoom.AotBlocks[0x60df4] = function(S)
        -- 0x00060df4 JAL
        S.pc = 0x60404
        return
end
EsoDoom.AotBlockInsnCounts[0x60df4] = 1

EsoDoom.AotBlocks[0x60df8] = function(S)
        -- 0x00060df8 LW
        S.R9 = S.mem[(S.R2 + (324))] or 0
        -- 0x00060dfc LW
        S.R18 = S.mem[(S.R2 + (320))] or 0
        -- 0x00060e00 LW
        S.R19 = S.mem[(S.R2 + (316))] or 0
        -- 0x00060e04 LW
        S.R21 = S.mem[(S.R2 + (308))] or 0
        -- 0x00060e08 LW
        S.R23 = S.mem[(S.R2 + (300))] or 0
        -- 0x00060e0c LW
        S.R24 = S.mem[(S.R2 + (296))] or 0
        -- 0x00060e10 LW
        S.R25 = S.mem[(S.R2 + (292))] or 0
        -- 0x00060e14 LW
        S.R27 = S.mem[(S.R2 + (284))] or 0
        -- 0x00060e18 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00060e1c SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x00060e20 JAL
        S.pc = 0x60444
        return
end
EsoDoom.AotBlockInsnCounts[0x60df8] = 11

EsoDoom.AotBlocks[0x60e18] = function(S)
        -- 0x00060e18 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00060e1c SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x00060e20 JAL
        S.pc = 0x60444
        return
end
EsoDoom.AotBlockInsnCounts[0x60e18] = 3

EsoDoom.AotBlocks[0x60e58] = function(S)
        -- 0x00060e58 ADDI
        S.R30 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00060e5c JAL
        S.pc = 0x60718
        return
end
EsoDoom.AotBlockInsnCounts[0x60e58] = 2

EsoDoom.AotBlocks[0x60e60] = function(S)
        -- 0x00060e60 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x00060e64 BNE
        if S.R14 ~= S.R0 then S.pc = 0x60e18 else S.pc = 0x60e68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60e60] = 2

EsoDoom.AotBlocks[0x60e68] = function(S)
        -- 0x00060e68 JAL
        S.pc = 0x5faa4
        return
end
EsoDoom.AotBlockInsnCounts[0x60e68] = 1

EsoDoom.AotBlocks[0x60e6c] = function(S)
        -- 0x00060e6c ADDI
        S.R30 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00060e70 AUIPC
        S.R10 = 0x6ae70
        -- 0x00060e74 ADDI
        S.R10 = BitAnd((S.R10 + (-1572)), 0xFFFFFFFF)
        -- 0x00060e78 JAL
        S.pc = 0x60718
        return
end
EsoDoom.AotBlockInsnCounts[0x60e6c] = 4

EsoDoom.AotBlocks[0x60e7c] = function(S)
        -- 0x00060e7c LW
        S.R15 = S.mem[(S.R20 + (100))] or 0
        -- 0x00060e80 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00060e84 BNE
        if S.R15 ~= S.R0 then S.pc = 0x60e18 else S.pc = 0x60e88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60e7c] = 3

EsoDoom.AotBlocks[0x60e88] = function(S)
        -- 0x00060e88 JAL
        S.pc = 0x5faa4
        return
end
EsoDoom.AotBlockInsnCounts[0x60e88] = 1

EsoDoom.AotBlocks[0x60e8c] = function(S)
        -- 0x00060e8c LW
        S.R13 = S.mem[(S.R26 + (0))] or 0
        -- 0x00060e90 ADDI
        S.R26 = BitAnd((S.R26 + (4)), 0xFFFFFFFF)
        -- 0x00060e94 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x60e9c else S.pc = 0x60e98 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60e8c] = 3

EsoDoom.AotBlocks[0x60e98] = function(S)
        -- 0x00060e98 ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00060e9c LBU
        do local a = S.R20 + (1); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00060ea0 ADDI
        S.R20 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00060ea4 JAL
        S.pc = 0x5f7d8
        return
end
EsoDoom.AotBlockInsnCounts[0x60e98] = 4

EsoDoom.AotBlocks[0x60e9c] = function(S)
        -- 0x00060e9c LBU
        do local a = S.R20 + (1); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00060ea0 ADDI
        S.R20 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00060ea4 JAL
        S.pc = 0x5f7d8
        return
end
EsoDoom.AotBlockInsnCounts[0x60e9c] = 3

EsoDoom.AotBlocks[0x60ea8] = function(S)
        -- 0x00060ea8 SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x00060eac JAL
        S.pc = 0x5f86c
        return
end
EsoDoom.AotBlockInsnCounts[0x60ea8] = 2

EsoDoom.AotBlocks[0x60ec8] = function(S)
        -- 0x00060ec8 LHU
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
        -- 0x00060ecc LW
        S.R28 = S.mem[(S.R11 + (100))] or 0
        -- 0x00060ed0 LHU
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
        -- 0x00060ed4 LW
        S.R17 = S.mem[(S.R11 + (28))] or 0
        -- 0x00060ed8 LW
        S.R16 = S.mem[(S.R11 + (36))] or 0
        -- 0x00060edc ADDI
        S.R2 = BitAnd((S.R2 + (-1168)), 0xFFFFFFFF)
        -- 0x00060ee0 ADDI
        S.R14 = BitAnd((S.R0 + (1024)), 0xFFFFFFFF)
        -- 0x00060ee4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffd)
        -- 0x00060ee8 SW
        S.mem[(S.R2 + (1160))] = S.R8
        -- 0x00060eec SW
        S.mem[(S.R2 + (1152))] = S.R18
        -- 0x00060ef0 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00060ef4 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00060ef8 ADDI
        S.R11 = BitAnd((S.R2 + (128)), 0xFFFFFFFF)
        -- 0x00060efc ADDI
        S.R10 = BitAnd((S.R2 + (112)), 0xFFFFFFFF)
        -- 0x00060f00 SW
        S.mem[(S.R2 + (1164))] = S.R1
        -- 0x00060f04 SW
        S.mem[(S.R2 + (1156))] = S.R9
        -- 0x00060f08 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00060f0c ADDI
        S.R9 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00060f10 SH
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
        -- 0x00060f14 SW
        S.mem[(S.R2 + (124))] = S.R28
        -- 0x00060f18 SH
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
        -- 0x00060f1c SW
        S.mem[(S.R2 + (52))] = S.R17
        -- 0x00060f20 SW
        S.mem[(S.R2 + (60))] = S.R16
        -- 0x00060f24 SW
        S.mem[(S.R2 + (24))] = S.R11
        -- 0x00060f28 SW
        S.mem[(S.R2 + (40))] = S.R11
        -- 0x00060f2c SW
        S.mem[(S.R2 + (32))] = S.R14
        -- 0x00060f30 SW
        S.mem[(S.R2 + (44))] = S.R14
        -- 0x00060f34 SW
        S.mem[(S.R2 + (48))] = S.R0
        -- 0x00060f38 JAL
        S.R1 = 0x60f3c
        S.pc = 0x5477c
        return
end
EsoDoom.AotBlockInsnCounts[0x60ec8] = 29

EsoDoom.AotBlocks[0x60f3c] = function(S)
        -- 0x00060f3c LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00060f40 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00060f44 ADDI
        S.R11 = BitAnd((S.R2 + (24)), 0xFFFFFFFF)
        -- 0x00060f48 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00060f4c JAL
        S.R1 = 0x60f50
        S.pc = 0x5f668
        return
end
EsoDoom.AotBlockInsnCounts[0x60f3c] = 5

EsoDoom.AotBlocks[0x60f50] = function(S)
        -- 0x00060f50 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00060f54 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x60f94 else S.pc = 0x60f58 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60f50] = 2

EsoDoom.AotBlocks[0x60f58] = function(S)
        -- 0x00060f58 LHU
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
        -- 0x00060f5c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x40)
        -- 0x00060f60 BEQ
        if S.R15 == S.R0 then S.pc = 0x60f70 else S.pc = 0x60f64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60f58] = 3

EsoDoom.AotBlocks[0x60f64] = function(S)
        -- 0x00060f64 LHU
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
        -- 0x00060f68 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x40), 0xFFFFFFFF)
        -- 0x00060f6c SH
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
        -- 0x00060f70 LW
        S.R10 = S.mem[(S.R2 + (112))] or 0
        -- 0x00060f74 JAL
        S.R1 = 0x60f78
        S.pc = 0x54780
        return
end
EsoDoom.AotBlockInsnCounts[0x60f64] = 5

EsoDoom.AotBlocks[0x60f70] = function(S)
        -- 0x00060f70 LW
        S.R10 = S.mem[(S.R2 + (112))] or 0
        -- 0x00060f74 JAL
        S.R1 = 0x60f78
        S.pc = 0x54780
        return
end
EsoDoom.AotBlockInsnCounts[0x60f70] = 2

EsoDoom.AotBlocks[0x60f78] = function(S)
        -- 0x00060f78 LW
        S.R1 = S.mem[(S.R2 + (1164))] or 0
        -- 0x00060f7c LW
        S.R8 = S.mem[(S.R2 + (1160))] or 0
        -- 0x00060f80 LW
        S.R18 = S.mem[(S.R2 + (1152))] or 0
        -- 0x00060f84 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00060f88 LW
        S.R9 = S.mem[(S.R2 + (1156))] or 0
        -- 0x00060f8c ADDI
        S.R2 = BitAnd((S.R2 + (1168)), 0xFFFFFFFF)
        -- 0x00060f90 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60f78] = 7

EsoDoom.AotBlocks[0x60f94] = function(S)
        -- 0x00060f94 ADDI
        S.R11 = BitAnd((S.R2 + (24)), 0xFFFFFFFF)
        -- 0x00060f98 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00060f9c JAL
        S.R1 = 0x60fa0
        S.pc = 0x51d90
        return
end
EsoDoom.AotBlockInsnCounts[0x60f94] = 3

EsoDoom.AotBlocks[0x60fa0] = function(S)
        -- 0x00060fa0 BEQ
        if S.R10 == S.R0 then S.pc = 0x60f58 else S.pc = 0x60fa4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60fa0] = 1

EsoDoom.AotBlocks[0x60fa4] = function(S)
        -- 0x00060fa4 ADDI
        S.R9 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00060fa8 JAL
        S.pc = 0x60f58
        return
end
EsoDoom.AotBlockInsnCounts[0x60fa4] = 2

EsoDoom.AotBlocks[0x60fac] = function(S)
        -- 0x00060fac ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00060fb0 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00060fb4 LW
        S.R18 = S.mem[(S.R11 + (8))] or 0
        -- 0x00060fb8 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00060fbc SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00060fc0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00060fc4 ADDI
        S.R17 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00060fc8 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00060fcc LW
        S.R10 = S.mem[(S.R11 + (0))] or 0
        -- 0x00060fd0 ADDI
        S.R9 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00060fd4 ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00060fd8 BLTU
        if S.R13 < S.R18 then S.pc = 0x610c4 else S.pc = 0x60fdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x60fac] = 12

EsoDoom.AotBlocks[0x60fdc] = function(S)
        -- 0x00060fdc LH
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
        -- 0x00060fe0 ANDI
        S.R13 = EsoDoom.BitAnd(S.R14, 0x480)
        -- 0x00060fe4 BNE
        if S.R13 ~= S.R0 then S.pc = 0x6102c else S.pc = 0x60fe8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60fdc] = 3

EsoDoom.AotBlocks[0x60fe8] = function(S)
        -- 0x00060fe8 ADDI
        S.R9 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00060fec ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00060ff0 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00060ff4 JAL
        S.R1 = 0x60ff8
        S.pc = 0x547a0
        return
end
EsoDoom.AotBlockInsnCounts[0x60fe8] = 4

EsoDoom.AotBlocks[0x60fec] = function(S)
        -- 0x00060fec ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00060ff0 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00060ff4 JAL
        S.R1 = 0x60ff8
        S.pc = 0x547a0
        return
end
EsoDoom.AotBlockInsnCounts[0x60fec] = 3

EsoDoom.AotBlocks[0x60ff8] = function(S)
        -- 0x00060ff8 LW
        S.R14 = S.mem[(S.R8 + (8))] or 0
        -- 0x00060ffc LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x00061000 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00061004 SUB
        S.R14 = BitAnd((S.R14 - S.R18), 0xFFFFFFFF)
        -- 0x00061008 ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x0006100c SW
        S.mem[(S.R8 + (8))] = S.R14
        -- 0x00061010 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x00061014 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00061018 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0006101c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00061020 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00061024 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00061028 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60ff8] = 13

EsoDoom.AotBlocks[0x61014] = function(S)
        -- 0x00061014 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00061018 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0006101c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00061020 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00061024 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00061028 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61014] = 6

EsoDoom.AotBlocks[0x6102c] = function(S)
        -- 0x0006102c LW
        S.R16 = S.mem[(S.R11 + (20))] or 0
        -- 0x00061030 LW
        S.R11 = S.mem[(S.R11 + (16))] or 0
        -- 0x00061034 ADDI
        S.R13 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00061038 SLLI
        S.R12 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x0006103c ADD
        S.R12 = BitAnd((S.R12 + S.R16), 0xFFFFFFFF)
        -- 0x00061040 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x00061044 ADD
        S.R18 = BitAnd((S.R18 + S.R12), 0xFFFFFFFF)
        -- 0x00061048 SUB
        S.R16 = BitAnd((S.R10 - S.R11), 0xFFFFFFFF)
        -- 0x0006104c SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 1), 0xFFFFFFFF)
        -- 0x00061050 ADD
        S.R13 = BitAnd((S.R13 + S.R16), 0xFFFFFFFF)
        -- 0x00061054 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061058 BGEU
        if S.R18 >= S.R13 then S.pc = 0x61064 else S.pc = 0x6105c end
        return
end
EsoDoom.AotBlockInsnCounts[0x6102c] = 12

EsoDoom.AotBlocks[0x6105c] = function(S)
        -- 0x0006105c ADDI
        S.R18 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00061060 ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00061064 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x400)
        -- 0x00061068 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0006106c SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x00061070 BEQ
        if S.R14 == S.R0 then S.pc = 0x610cc else S.pc = 0x61074 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6105c] = 6

EsoDoom.AotBlocks[0x61064] = function(S)
        -- 0x00061064 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x400)
        -- 0x00061068 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0006106c SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x00061070 BEQ
        if S.R14 == S.R0 then S.pc = 0x610cc else S.pc = 0x61074 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61064] = 4

EsoDoom.AotBlocks[0x61074] = function(S)
        -- 0x00061074 ADDI
        S.R10 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00061078 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0006107c SW
        S.mem[(S.R2 + (4))] = S.R17
        -- 0x00061080 JAL
        S.R1 = 0x61084
        S.pc = 0x4bd00
        return
end
EsoDoom.AotBlockInsnCounts[0x61074] = 4

EsoDoom.AotBlocks[0x61084] = function(S)
        -- 0x00061084 LW
        S.R17 = S.mem[(S.R2 + (4))] or 0
        -- 0x00061088 BEQ
        if S.R10 == S.R0 then S.pc = 0x61118 else S.pc = 0x6108c end
        return
end
EsoDoom.AotBlockInsnCounts[0x61084] = 2

EsoDoom.AotBlocks[0x6108c] = function(S)
        -- 0x0006108c LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x00061090 LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x00061094 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00061098 ADDI
        S.R12 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0006109c SW
        S.mem[(S.R2 + (4))] = S.R16
        -- 0x000610a0 JAL
        S.R1 = 0x610a4
        S.pc = 0x549a4
        return
end
EsoDoom.AotBlockInsnCounts[0x6108c] = 6

EsoDoom.AotBlocks[0x610a4] = function(S)
        -- 0x000610a4 LHU
        do local a = S.R8 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R13 = h end
        -- 0x000610a8 LW
        S.R16 = S.mem[(S.R2 + (4))] or 0
        -- 0x000610ac LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x000610b0 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0xfffffb7f)
        -- 0x000610b4 ORI
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, 0x80), 0xFFFFFFFF)
        -- 0x000610b8 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000610bc SH
        do local a = S.R8 + (12)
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
        -- 0x000610c0 JAL
        S.pc = 0x610e8
        return
end
EsoDoom.AotBlockInsnCounts[0x610a4] = 8

EsoDoom.AotBlocks[0x610c4] = function(S)
        -- 0x000610c4 ADDI
        S.R18 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000610c8 JAL
        S.pc = 0x60fec
        return
end
EsoDoom.AotBlockInsnCounts[0x610c4] = 2

EsoDoom.AotBlocks[0x610cc] = function(S)
        -- 0x000610cc ADDI
        S.R10 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x000610d0 SW
        S.mem[(S.R2 + (4))] = S.R17
        -- 0x000610d4 JAL
        S.R1 = 0x610d8
        S.pc = 0x4c5ac
        return
end
EsoDoom.AotBlockInsnCounts[0x610cc] = 3

EsoDoom.AotBlocks[0x610d8] = function(S)
        -- 0x000610d8 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x000610dc LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000610e0 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000610e4 BEQ
        if S.R10 == S.R0 then S.pc = 0x61108 else S.pc = 0x610e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x610d8] = 4

EsoDoom.AotBlocks[0x610e8] = function(S)
        -- 0x000610e8 ADD
        S.R10 = BitAnd((S.R14 + S.R16), 0xFFFFFFFF)
        -- 0x000610ec SUB
        S.R16 = BitAnd((S.R18 - S.R16), 0xFFFFFFFF)
        -- 0x000610f0 SW
        S.mem[(S.R8 + (20))] = S.R18
        -- 0x000610f4 SW
        S.mem[(S.R8 + (16))] = S.R14
        -- 0x000610f8 SW
        S.mem[(S.R8 + (0))] = S.R10
        -- 0x000610fc SW
        S.mem[(S.R8 + (8))] = S.R16
        -- 0x00061100 ADDI
        S.R18 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00061104 JAL
        S.pc = 0x60fec
        return
end
EsoDoom.AotBlockInsnCounts[0x610e8] = 8

EsoDoom.AotBlocks[0x61108] = function(S)
        -- 0x00061108 LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x0006110c LW
        S.R10 = S.mem[(S.R2 + (4))] or 0
        -- 0x00061110 JAL
        S.R1 = 0x61114
        S.pc = 0x56678
        return
end
EsoDoom.AotBlockInsnCounts[0x61108] = 3

EsoDoom.AotBlocks[0x61114] = function(S)
        -- 0x00061114 LW
        S.R17 = S.mem[(S.R2 + (4))] or 0
        -- 0x00061118 LHU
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
        -- 0x0006111c ADDI
        S.R14 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x00061120 SW
        S.mem[(S.R17 + (0))] = S.R14
        -- 0x00061124 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x40), 0xFFFFFFFF)
        -- 0x00061128 SH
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
        -- 0x0006112c ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00061130 JAL
        S.pc = 0x61014
        return
end
EsoDoom.AotBlockInsnCounts[0x61114] = 8

EsoDoom.AotBlocks[0x61118] = function(S)
        -- 0x00061118 LHU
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
        -- 0x0006111c ADDI
        S.R14 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x00061120 SW
        S.mem[(S.R17 + (0))] = S.R14
        -- 0x00061124 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x40), 0xFFFFFFFF)
        -- 0x00061128 SH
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
        -- 0x0006112c ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00061130 JAL
        S.pc = 0x61014
        return
end
EsoDoom.AotBlockInsnCounts[0x61118] = 7

EsoDoom.AotBlocks[0x61134] = function(S)
        -- 0x00061134 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00061138 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0006113c ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00061140 LW
        S.R11 = S.mem[(S.R11 + (48))] or 0
        -- 0x00061144 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00061148 ADDI
        S.R15 = BitAnd((S.R8 + (64)), 0xFFFFFFFF)
        -- 0x0006114c BEQ
        if S.R11 == S.R15 then S.pc = 0x611b8 else S.pc = 0x61150 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61134] = 7

EsoDoom.AotBlocks[0x61150] = function(S)
        -- 0x00061150 LW
        S.R15 = S.mem[(S.R8 + (52))] or 0
        -- 0x00061154 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00061158 SLLI
        S.R9 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0006115c ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00061160 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00061164 JAL
        S.R1 = 0x61168
        S.pc = 0x4c5ac
        return
end
EsoDoom.AotBlockInsnCounts[0x61150] = 6

EsoDoom.AotBlocks[0x61168] = function(S)
        -- 0x00061168 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0006116c BEQ
        if S.R10 == S.R0 then S.pc = 0x611f4 else S.pc = 0x61170 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61168] = 2

EsoDoom.AotBlocks[0x61170] = function(S)
        -- 0x00061170 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00061174 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x00061178 ADD
        S.R14 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0006117c ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00061180 ADDI
        S.R12 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00061184 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00061188 JAL
        S.R1 = 0x6118c
        S.pc = 0x549a4
        return
end
EsoDoom.AotBlockInsnCounts[0x61170] = 7

EsoDoom.AotBlocks[0x6118c] = function(S)
        -- 0x0006118c LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x00061190 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00061194 SW
        S.mem[(S.R8 + (52))] = S.R9
        -- 0x00061198 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0006119c SW
        S.mem[(S.R8 + (0))] = S.R14
        -- 0x000611a0 SW
        S.mem[(S.R8 + (48))] = S.R11
        -- 0x000611a4 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000611a8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000611ac LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000611b0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000611b4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6118c] = 11

EsoDoom.AotBlocks[0x611a4] = function(S)
        -- 0x000611a4 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000611a8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000611ac LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000611b0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000611b4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x611a4] = 5

EsoDoom.AotBlocks[0x611a8] = function(S)
        -- 0x000611a8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000611ac LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000611b0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000611b4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x611a8] = 4

EsoDoom.AotBlocks[0x611b8] = function(S)
        -- 0x000611b8 ADDI
        S.R11 = BitAnd((S.R0 + (1024)), 0xFFFFFFFF)
        -- 0x000611bc JAL
        S.R1 = 0x611c0
        S.pc = 0x4bd00
        return
end
EsoDoom.AotBlockInsnCounts[0x611b8] = 2

EsoDoom.AotBlocks[0x611c0] = function(S)
        -- 0x000611c0 BEQ
        if S.R10 == S.R0 then S.pc = 0x611f8 else S.pc = 0x611c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x611c0] = 1

EsoDoom.AotBlocks[0x611c4] = function(S)
        -- 0x000611c4 LBU
        do local a = S.R8 + (66); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000611c8 ADDI
        S.R14 = BitAnd((S.R0 + (1024)), 0xFFFFFFFF)
        -- 0x000611cc SW
        S.mem[(S.R8 + (52))] = S.R14
        -- 0x000611d0 SW
        S.mem[(S.R8 + (48))] = S.R10
        -- 0x000611d4 SB
        do local a = S.R10 + (1023)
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
        -- 0x000611d8 LBU
        do local a = S.R8 + (65); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000611dc ADDI
        S.R15 = BitAnd((S.R10 + (1021)), 0xFFFFFFFF)
        -- 0x000611e0 SB
        do local a = S.R10 + (1022)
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
        -- 0x000611e4 LBU
        do local a = S.R8 + (64); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000611e8 SB
        do local a = S.R10 + (1021)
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
        -- 0x000611ec SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x000611f0 JAL
        S.pc = 0x611a4
        return
end
EsoDoom.AotBlockInsnCounts[0x611c4] = 12

EsoDoom.AotBlocks[0x611f4] = function(S)
        -- 0x000611f4 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000611f8 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000611fc JAL
        S.pc = 0x611a8
        return
end
EsoDoom.AotBlockInsnCounts[0x611f4] = 3

EsoDoom.AotBlocks[0x611f8] = function(S)
        -- 0x000611f8 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000611fc JAL
        S.pc = 0x611a8
        return
end
EsoDoom.AotBlockInsnCounts[0x611f8] = 2

EsoDoom.AotBlocks[0x61200] = function(S)
        -- 0x00061200 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00061204 ADDI
        S.R10 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00061208 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0006120c JAL
        S.R1 = 0x61210
        S.pc = 0x612a0
        return
end
EsoDoom.AotBlockInsnCounts[0x61200] = 4

EsoDoom.AotBlocks[0x61210] = function(S)
        -- 0x00061210 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00061214 JAL
        S.R1 = 0x61218
        S.pc = 0x635dc
        return
end
EsoDoom.AotBlockInsnCounts[0x61210] = 2

EsoDoom.AotBlocks[0x61218] = function(S)
        -- 0x00061218 LUI
        S.R15 = 0xe0000
        -- 0x0006121c ADDI
        S.R15 = BitAnd((S.R15 + (495)), 0xFFFFFFFF)
        -- 0x00061220 BLTU
        if S.R15 < S.R10 then S.pc = 0x61280 else S.pc = 0x61224 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61218] = 3

EsoDoom.AotBlocks[0x61224] = function(S)
        -- 0x00061224 LUI
        S.R16 = 0x1000
        -- 0x00061228 ADDI
        S.R16 = BitAnd((S.R16 + (-1799)), 0xFFFFFFFF)
        -- 0x0006122c ADDI
        S.R17 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00061230 AUIPC
        S.R6 = 0x480230
        -- 0x00061234 ADDI
        S.R6 = BitAnd((S.R6 + (1232)), 0xFFFFFFFF)
        -- 0x00061238 ADD
        S.R14 = BitAnd((S.R17 + S.R16), 0xFFFFFFFF)
        -- 0x0006123c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00061240 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00061244 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00061248 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffe)
        -- 0x0006124c ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00061250 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00061254 ADD
        S.R15 = BitAnd((S.R6 + S.R15), 0xFFFFFFFF)
        -- 0x00061258 LHU
        do local a = S.R15 + (0); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R12 = h end
        -- 0x0006125c LHU
        do local a = S.R15 + (2); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R14 = h end
        -- 0x00061260 LHU
        do local a = S.R15 + (4); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R13 = h end
        -- 0x00061264 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 8), 0xFFFFFFFF)
        -- 0x00061268 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x0006126c OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00061270 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00061274 BGEU
        if S.R13 >= S.R10 then S.pc = 0x61288 else S.pc = 0x61278 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61224] = 21

EsoDoom.AotBlocks[0x61238] = function(S)
        -- 0x00061238 ADD
        S.R14 = BitAnd((S.R17 + S.R16), 0xFFFFFFFF)
        -- 0x0006123c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00061240 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00061244 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00061248 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffe)
        -- 0x0006124c ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00061250 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00061254 ADD
        S.R15 = BitAnd((S.R6 + S.R15), 0xFFFFFFFF)
        -- 0x00061258 LHU
        do local a = S.R15 + (0); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R12 = h end
        -- 0x0006125c LHU
        do local a = S.R15 + (2); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R14 = h end
        -- 0x00061260 LHU
        do local a = S.R15 + (4); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R13 = h end
        -- 0x00061264 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 8), 0xFFFFFFFF)
        -- 0x00061268 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x0006126c OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00061270 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00061274 BGEU
        if S.R13 >= S.R10 then S.pc = 0x61288 else S.pc = 0x61278 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61238] = 16

EsoDoom.AotBlocks[0x61278] = function(S)
        -- 0x00061278 ADDI
        S.R17 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0006127c BGE
        do local a = S.R16; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x61238 else S.pc = 0x61280 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x61278] = 2

EsoDoom.AotBlocks[0x61280] = function(S)
        -- 0x00061280 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00061284 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61280] = 2

EsoDoom.AotBlocks[0x61288] = function(S)
        -- 0x00061288 BGEU
        if S.R10 >= S.R14 then S.pc = 0x61298 else S.pc = 0x6128c end
        return
end
EsoDoom.AotBlockInsnCounts[0x61288] = 1

EsoDoom.AotBlocks[0x6128c] = function(S)
        -- 0x0006128c ADDI
        S.R16 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x00061290 BGE
        do local a = S.R16; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x61238 else S.pc = 0x61294 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x6128c] = 2

EsoDoom.AotBlocks[0x61294] = function(S)
        -- 0x00061294 JAL
        S.pc = 0x61280
        return
end
EsoDoom.AotBlockInsnCounts[0x61294] = 1

EsoDoom.AotBlocks[0x61298] = function(S)
        -- 0x00061298 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0006129c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61298] = 2

EsoDoom.AotBlocks[0x612a0] = function(S)
        -- 0x000612a0 ADDI
        S.R15 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x000612a4 LW
        S.R16 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000612a8 BLTU
        if S.R15 < S.R10 then S.pc = 0x61338 else S.pc = 0x612ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x612a0] = 3

EsoDoom.AotBlocks[0x612ac] = function(S)
        -- 0x000612ac LW
        S.R15 = S.mem[(S.R16 + (312))] or 0
        -- 0x000612b0 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000612b4 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000612b8 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000612bc BEQ
        if S.R15 == S.R0 then S.pc = 0x612f8 else S.pc = 0x612c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x612ac] = 5

EsoDoom.AotBlocks[0x612c0] = function(S)
        -- 0x000612c0 SLLI
        S.R14 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x000612c4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000612c8 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x000612cc BEQ
        if S.R14 == S.R0 then S.pc = 0x612f8 else S.pc = 0x612d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x612c0] = 4

EsoDoom.AotBlocks[0x612d0] = function(S)
        -- 0x000612d0 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000612d4 BEQ
        if S.R14 == S.R13 then S.pc = 0x612e8 else S.pc = 0x612d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x612d0] = 2

EsoDoom.AotBlocks[0x612d8] = function(S)
        -- 0x000612d8 ADDI
        S.R12 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000612dc BEQ
        if S.R14 == S.R12 then S.pc = 0x61320 else S.pc = 0x612e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x612d8] = 2

EsoDoom.AotBlocks[0x612e0] = function(S)
        -- 0x000612e0 SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x000612e4 JALR
        do local t = S.R14 + (0); S.R1 = 0x612e8; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x612e0] = 2

EsoDoom.AotBlocks[0x612e8] = function(S)
        -- 0x000612e8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000612ec ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000612f0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000612f4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x612e8] = 4

EsoDoom.AotBlocks[0x612f8] = function(S)
        -- 0x000612f8 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x000612fc SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x00061300 SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x00061304 JAL
        S.R1 = 0x61308
        S.pc = 0x613a0
        return
end
EsoDoom.AotBlockInsnCounts[0x612f8] = 4

EsoDoom.AotBlocks[0x61308] = function(S)
        -- 0x00061308 LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x0006130c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00061310 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061314 LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x00061318 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0006131c JAL
        S.pc = 0x61348
        return
end
EsoDoom.AotBlockInsnCounts[0x61308] = 6

EsoDoom.AotBlocks[0x61320] = function(S)
        -- 0x00061320 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00061324 ADDI
        S.R15 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x00061328 SW
        S.mem[(S.R16 + (0))] = S.R15
        -- 0x0006132c ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00061330 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00061334 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61320] = 6

EsoDoom.AotBlocks[0x61338] = function(S)
        -- 0x00061338 ADDI
        S.R15 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x0006133c SW
        S.mem[(S.R16 + (0))] = S.R15
        -- 0x00061340 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00061344 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61338] = 4

EsoDoom.AotBlocks[0x61348] = function(S)
        -- 0x00061348 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0006134c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00061350 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00061354 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00061358 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0006135c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00061360 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00061364 SW
        S.mem[(S.R3 + (792))] = S.R0
        -- 0x00061368 JAL
        S.R1 = 0x6136c
        S.pc = 0x6372c
        return
end
EsoDoom.AotBlockInsnCounts[0x61348] = 9

EsoDoom.AotBlocks[0x6136c] = function(S)
        -- 0x0006136c ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00061370 BEQ
        if S.R10 == S.R15 then S.pc = 0x61384 else S.pc = 0x61374 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6136c] = 2

EsoDoom.AotBlocks[0x61374] = function(S)
        -- 0x00061374 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00061378 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0006137c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00061380 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61374] = 4

EsoDoom.AotBlocks[0x61384] = function(S)
        -- 0x00061384 LW
        S.R15 = S.mem[(S.R3 + (792))] or 0
        -- 0x00061388 BEQ
        if S.R15 == S.R0 then S.pc = 0x61374 else S.pc = 0x6138c end
        return
end
EsoDoom.AotBlockInsnCounts[0x61384] = 2

EsoDoom.AotBlocks[0x6138c] = function(S)
        -- 0x0006138c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00061390 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x00061394 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00061398 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0006139c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6138c] = 5

EsoDoom.AotBlocks[0x613a0] = function(S)
        -- 0x000613a0 JAL
        S.pc = 0x6366c
        return
end
EsoDoom.AotBlockInsnCounts[0x613a0] = 1

EsoDoom.AotBlocks[0x613a4] = function(S)
        -- 0x000613a4 OP_FP
        S.fpu.op_fp(15, 0, 0, 0, 105)
        -- 0x000613a8 OP_FP
        S.fpu.op_fp(15, 1, 10, 15, 81)
        -- 0x000613ac BNE
        if S.R15 ~= S.R0 then S.pc = 0x613b4 else S.pc = 0x613b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x613a4] = 3

EsoDoom.AotBlocks[0x613b0] = function(S)
        -- 0x000613b0 JAL
        S.pc = 0x613e0
        return
end
EsoDoom.AotBlockInsnCounts[0x613b0] = 1

EsoDoom.AotBlocks[0x613b4] = function(S)
        -- 0x000613b4 OP_FP
        S.fpu.op_fp(10, 1, 10, 10, 17)
        -- 0x000613b8 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000613bc SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000613c0 JAL
        S.R1 = 0x613c4
        S.pc = 0x613e0
        return
end
EsoDoom.AotBlockInsnCounts[0x613b4] = 4

EsoDoom.AotBlocks[0x613c4] = function(S)
        -- 0x000613c4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000613c8 SLTU
        S.R15 = (S.R0 < S.R10) and 1 or 0
        -- 0x000613cc SUB
        S.R11 = BitAnd((S.R0 - S.R11), 0xFFFFFFFF)
        -- 0x000613d0 SUB
        S.R11 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x000613d4 SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x000613d8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000613dc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x613c4] = 7

EsoDoom.AotBlocks[0x613e0] = function(S)
        -- 0x000613e0 AUIPC
        S.R15 = 0x4913e0
        -- 0x000613e4 FLD
        S.fpu.fld(15, S.R15 + (376))
        -- 0x000613e8 AUIPC
        S.R15 = 0x4913e8
        -- 0x000613ec FLD
        S.fpu.fld(14, S.R15 + (376))
        -- 0x000613f0 OP_FP
        S.fpu.op_fp(15, 7, 10, 15, 9)
        -- 0x000613f4 OP_FP
        S.fpu.op_fp(11, 1, 15, 1, 97)
        -- 0x000613f8 OP_FP
        S.fpu.op_fp(15, 0, 11, 1, 105)
        -- 0x000613fc FNMSUB
        S.fpu.fnmsub(15, 7, 15, 14, 1, 10)
        -- 0x00061400 OP_FP
        S.fpu.op_fp(10, 1, 15, 1, 97)
        -- 0x00061404 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x613e0] = 10

EsoDoom.AotBlocks[0x61408] = function(S)
        -- 0x00061408 OP_FP
        S.fpu.op_fp(10, 0, 11, 0, 105)
        -- 0x0006140c OP_FP
        S.fpu.op_fp(15, 0, 10, 1, 105)
        -- 0x00061410 AUIPC
        S.R15 = 0x491410
        -- 0x00061414 FLD
        S.fpu.fld(14, S.R15 + (336))
        -- 0x00061418 FMADD
        S.fpu.fmadd(10, 7, 10, 14, 1, 15)
        -- 0x0006141c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61408] = 6

EsoDoom.AotBlocks[0x61420] = function(S)
        -- 0x00061420 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x00061424 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x00061428 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x0006142c SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x00061430 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x00061434 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00061438 ADDI
        S.R16 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0006143c ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00061440 BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x615ec else S.pc = 0x61444 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x61420] = 9

EsoDoom.AotBlocks[0x61444] = function(S)
        -- 0x00061444 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x6145c else S.pc = 0x61448 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x61444] = 1

EsoDoom.AotBlocks[0x61448] = function(S)
        -- 0x00061448 SLTU
        S.R14 = (S.R0 < S.R12) and 1 or 0
        -- 0x0006144c SUB
        S.R13 = BitAnd((S.R0 - S.R13), 0xFFFFFFFF)
        -- 0x00061450 XORI
        S.R8 = BitAnd(EsoDoom.BitXor(S.R8, 0xffffffff), 0xFFFFFFFF)
        -- 0x00061454 SUB
        S.R13 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x00061458 SUB
        S.R12 = BitAnd((S.R0 - S.R12), 0xFFFFFFFF)
        -- 0x0006145c ADDI
        S.R18 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00061460 ADDI
        S.R9 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00061464 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00061468 BNE
        if S.R13 ~= S.R0 then S.pc = 0x615b0 else S.pc = 0x6146c end
        return
end
EsoDoom.AotBlockInsnCounts[0x61448] = 9

EsoDoom.AotBlocks[0x6145c] = function(S)
        -- 0x0006145c ADDI
        S.R18 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00061460 ADDI
        S.R9 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00061464 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00061468 BNE
        if S.R13 ~= S.R0 then S.pc = 0x615b0 else S.pc = 0x6146c end
        return
end
EsoDoom.AotBlockInsnCounts[0x6145c] = 4

EsoDoom.AotBlocks[0x6146c] = function(S)
        -- 0x0006146c SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x00061470 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x00061474 SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x00061478 BGEU
        if S.R15 >= S.R12 then S.pc = 0x61810 else S.pc = 0x6147c end
        return
end
EsoDoom.AotBlockInsnCounts[0x6146c] = 4

EsoDoom.AotBlocks[0x6147c] = function(S)
        -- 0x0006147c LUI
        S.R13 = 0x10000
        -- 0x00061480 BLTU
        if S.R12 < S.R13 then S.pc = 0x61a24 else S.pc = 0x61484 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6147c] = 2

EsoDoom.AotBlocks[0x61484] = function(S)
        -- 0x00061484 LUI
        S.R13 = 0x1000000
        -- 0x00061488 ADDI
        S.R10 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x0006148c BGEU
        if S.R12 >= S.R13 then S.pc = 0x61494 else S.pc = 0x61490 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61484] = 3

EsoDoom.AotBlocks[0x61490] = function(S)
        -- 0x00061490 ADDI
        S.R10 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00061494 SRL
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R12, S.R10 % 0x20), 0xFFFFFFFF)
        -- 0x00061498 AUIPC
        S.R13 = 0x484498
        -- 0x0006149c ADDI
        S.R13 = BitAnd((S.R13 + (-1980)), 0xFFFFFFFF)
        -- 0x000614a0 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x000614a4 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000614a8 ADDI
        S.R11 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x000614ac ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x000614b0 BEQ
        if S.R13 == S.R11 then S.pc = 0x614cc else S.pc = 0x614b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61490] = 9

EsoDoom.AotBlocks[0x61494] = function(S)
        -- 0x00061494 SRL
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R12, S.R10 % 0x20), 0xFFFFFFFF)
        -- 0x00061498 AUIPC
        S.R13 = 0x484498
        -- 0x0006149c ADDI
        S.R13 = BitAnd((S.R13 + (-1980)), 0xFFFFFFFF)
        -- 0x000614a0 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x000614a4 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000614a8 ADDI
        S.R11 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x000614ac ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x000614b0 BEQ
        if S.R13 == S.R11 then S.pc = 0x614cc else S.pc = 0x614b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61494] = 8

EsoDoom.AotBlocks[0x614b4] = function(S)
        -- 0x000614b4 SUB
        S.R11 = BitAnd((S.R11 - S.R13), 0xFFFFFFFF)
        -- 0x000614b8 SLL
        S.R14 = BitAnd((S.R15 * 2^(S.R11 % 0x20)), 0xFFFFFFFF)
        -- 0x000614bc SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R16, S.R13 % 0x20), 0xFFFFFFFF)
        -- 0x000614c0 SLL
        S.R18 = BitAnd((S.R12 * 2^(S.R11 % 0x20)), 0xFFFFFFFF)
        -- 0x000614c4 SLL
        S.R9 = BitAnd((S.R16 * 2^(S.R11 % 0x20)), 0xFFFFFFFF)
        -- 0x000614c8 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R13, S.R14), 0xFFFFFFFF)
        -- 0x000614cc SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R18, 16), 0xFFFFFFFF)
        -- 0x000614d0 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000614d4 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000614d8 SLLI
        S.R20 = BitAnd((S.R18 * 65536), 0xFFFFFFFF)
        -- 0x000614dc SW
        S.mem[(S.R2 + (0))] = S.R14
        -- 0x000614e0 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R20, 16), 0xFFFFFFFF)
        -- 0x000614e4 JAL
        S.R1 = 0x614e8
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x614b4] = 13

EsoDoom.AotBlocks[0x614cc] = function(S)
        -- 0x000614cc SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R18, 16), 0xFFFFFFFF)
        -- 0x000614d0 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000614d4 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000614d8 SLLI
        S.R20 = BitAnd((S.R18 * 65536), 0xFFFFFFFF)
        -- 0x000614dc SW
        S.mem[(S.R2 + (0))] = S.R14
        -- 0x000614e0 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R20, 16), 0xFFFFFFFF)
        -- 0x000614e4 JAL
        S.R1 = 0x614e8
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x614cc] = 7

EsoDoom.AotBlocks[0x614e8] = function(S)
        -- 0x000614e8 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000614ec ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000614f0 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000614f4 JAL
        S.R1 = 0x614f8
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x614e8] = 4

EsoDoom.AotBlocks[0x614f8] = function(S)
        -- 0x000614f8 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000614fc LW
        S.R10 = S.mem[(S.R2 + (0))] or 0
        -- 0x00061500 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061504 SW
        S.mem[(S.R2 + (0))] = S.R15
        -- 0x00061508 JAL
        S.R1 = 0x6150c
        S.pc = 0x634b0
        return
end
EsoDoom.AotBlockInsnCounts[0x614f8] = 5

EsoDoom.AotBlocks[0x6150c] = function(S)
        -- 0x0006150c LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x00061510 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00061514 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x00061518 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x0006151c BGEU
        if S.R15 >= S.R14 then S.pc = 0x61534 else S.pc = 0x61520 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6150c] = 5

EsoDoom.AotBlocks[0x61520] = function(S)
        -- 0x00061520 ADD
        S.R13 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x00061524 ADDI
        S.R15 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00061528 BGEU
        if S.R13 >= S.R14 then S.pc = 0x61530 else S.pc = 0x6152c end
        return
end
EsoDoom.AotBlockInsnCounts[0x61520] = 3

EsoDoom.AotBlocks[0x6152c] = function(S)
        -- 0x0006152c BGEU
        if S.R13 >= S.R18 then S.pc = 0x61abc else S.pc = 0x61530 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6152c] = 1

EsoDoom.AotBlocks[0x61530] = function(S)
        -- 0x00061530 ADDI
        S.R21 = BitAnd((S.R21 + (-1)), 0xFFFFFFFF)
        -- 0x00061534 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00061538 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0006153c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061540 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00061544 JAL
        S.R1 = 0x61548
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x61530] = 6

EsoDoom.AotBlocks[0x61534] = function(S)
        -- 0x00061534 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00061538 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0006153c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061540 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00061544 JAL
        S.R1 = 0x61548
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x61534] = 5

EsoDoom.AotBlocks[0x61548] = function(S)
        -- 0x00061548 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0006154c SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x00061550 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00061554 JAL
        S.R1 = 0x61558
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x61548] = 4

EsoDoom.AotBlocks[0x61558] = function(S)
        -- 0x00061558 SW
        S.mem[(S.R2 + (0))] = S.R10
        -- 0x0006155c LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x00061560 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061564 SLLI
        S.R9 = BitAnd((S.R9 * 65536), 0xFFFFFFFF)
        -- 0x00061568 JAL
        S.R1 = 0x6156c
        S.pc = 0x634b0
        return
end
EsoDoom.AotBlockInsnCounts[0x61558] = 5

EsoDoom.AotBlocks[0x6156c] = function(S)
        -- 0x0006156c LW
        S.R12 = S.mem[(S.R2 + (0))] or 0
        -- 0x00061570 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x00061574 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00061578 OR
        S.R9 = BitAnd(EsoDoom.BitOr(S.R9, S.R10), 0xFFFFFFFF)
        -- 0x0006157c LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x00061580 BGEU
        if S.R9 >= S.R12 then S.pc = 0x61594 else S.pc = 0x61584 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6156c] = 6

EsoDoom.AotBlocks[0x61584] = function(S)
        -- 0x00061584 ADD
        S.R9 = BitAnd((S.R18 + S.R9), 0xFFFFFFFF)
        -- 0x00061588 BGEU
        if S.R9 >= S.R12 then S.pc = 0x61590 else S.pc = 0x6158c end
        return
end
EsoDoom.AotBlockInsnCounts[0x61584] = 2

EsoDoom.AotBlocks[0x6158c] = function(S)
        -- 0x0006158c BGEU
        if S.R9 >= S.R18 then S.pc = 0x61ab4 else S.pc = 0x61590 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6158c] = 1

EsoDoom.AotBlocks[0x61590] = function(S)
        -- 0x00061590 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00061594 SLLI
        S.R10 = BitAnd((S.R21 * 65536), 0xFFFFFFFF)
        -- 0x00061598 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x0006159c LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x000615a0 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x000615a4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R13), 0xFFFFFFFF)
        -- 0x000615a8 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000615ac JAL
        S.pc = 0x615bc
        return
end
EsoDoom.AotBlockInsnCounts[0x61590] = 8

EsoDoom.AotBlocks[0x61594] = function(S)
        -- 0x00061594 SLLI
        S.R10 = BitAnd((S.R21 * 65536), 0xFFFFFFFF)
        -- 0x00061598 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x0006159c LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x000615a0 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x000615a4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R13), 0xFFFFFFFF)
        -- 0x000615a8 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000615ac JAL
        S.pc = 0x615bc
        return
end
EsoDoom.AotBlockInsnCounts[0x61594] = 7

EsoDoom.AotBlocks[0x615b0] = function(S)
        -- 0x000615b0 BGEU
        if S.R15 >= S.R13 then S.pc = 0x61604 else S.pc = 0x615b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x615b0] = 1

EsoDoom.AotBlocks[0x615b4] = function(S)
        -- 0x000615b4 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000615b8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000615bc ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000615c0 BEQ
        if S.R8 == S.R0 then S.pc = 0x615d4 else S.pc = 0x615c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x615b4] = 4

EsoDoom.AotBlocks[0x615bc] = function(S)
        -- 0x000615bc ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000615c0 BEQ
        if S.R8 == S.R0 then S.pc = 0x615d4 else S.pc = 0x615c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x615bc] = 2

EsoDoom.AotBlocks[0x615c4] = function(S)
        -- 0x000615c4 SUB
        S.R11 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x000615c8 SLTU
        S.R15 = (S.R0 < S.R10) and 1 or 0
        -- 0x000615cc SUB
        S.R11 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x000615d0 SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x000615d4 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x000615d8 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x000615dc LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x000615e0 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x000615e4 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x000615e8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x615c4] = 10

EsoDoom.AotBlocks[0x615d4] = function(S)
        -- 0x000615d4 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x000615d8 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x000615dc LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x000615e0 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x000615e4 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x000615e8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x615d4] = 6

EsoDoom.AotBlocks[0x615ec] = function(S)
        -- 0x000615ec SUB
        S.R15 = BitAnd((S.R0 - S.R11), 0xFFFFFFFF)
        -- 0x000615f0 SLTU
        S.R14 = (S.R0 < S.R10) and 1 or 0
        -- 0x000615f4 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x000615f8 SUB
        S.R16 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x000615fc ADDI
        S.R8 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00061600 JAL
        S.pc = 0x61444
        return
end
EsoDoom.AotBlockInsnCounts[0x615ec] = 6

EsoDoom.AotBlocks[0x61604] = function(S)
        -- 0x00061604 LUI
        S.R14 = 0x10000
        -- 0x00061608 BLTU
        if S.R13 < S.R14 then S.pc = 0x61a40 else S.pc = 0x6160c end
        return
end
EsoDoom.AotBlockInsnCounts[0x61604] = 2

EsoDoom.AotBlocks[0x6160c] = function(S)
        -- 0x0006160c LUI
        S.R14 = 0x1000000
        -- 0x00061610 ADDI
        S.R11 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x00061614 BGEU
        if S.R13 >= S.R14 then S.pc = 0x6161c else S.pc = 0x61618 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6160c] = 3

EsoDoom.AotBlocks[0x61618] = function(S)
        -- 0x00061618 ADDI
        S.R11 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0006161c AUIPC
        S.R14 = 0x48361c
        -- 0x00061620 ADDI
        S.R14 = BitAnd((S.R14 + (1728)), 0xFFFFFFFF)
        -- 0x00061624 SRL
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R13, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x00061628 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0006162c LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00061630 ADDI
        S.R17 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00061634 ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x00061638 BEQ
        if S.R14 == S.R17 then S.pc = 0x61a50 else S.pc = 0x6163c end
        return
end
EsoDoom.AotBlockInsnCounts[0x61618] = 9

EsoDoom.AotBlocks[0x6161c] = function(S)
        -- 0x0006161c AUIPC
        S.R14 = 0x48361c
        -- 0x00061620 ADDI
        S.R14 = BitAnd((S.R14 + (1728)), 0xFFFFFFFF)
        -- 0x00061624 SRL
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R13, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x00061628 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0006162c LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00061630 ADDI
        S.R17 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00061634 ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x00061638 BEQ
        if S.R14 == S.R17 then S.pc = 0x61a50 else S.pc = 0x6163c end
        return
end
EsoDoom.AotBlockInsnCounts[0x6161c] = 8

EsoDoom.AotBlocks[0x6163c] = function(S)
        -- 0x0006163c SUB
        S.R9 = BitAnd((S.R17 - S.R14), 0xFFFFFFFF)
        -- 0x00061640 SRL
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R12, S.R14 % 0x20), 0xFFFFFFFF)
        -- 0x00061644 SLL
        S.R13 = BitAnd((S.R13 * 2^(S.R9 % 0x20)), 0xFFFFFFFF)
        -- 0x00061648 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R11, S.R13), 0xFFFFFFFF)
        -- 0x0006164c SRL
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R15, S.R14 % 0x20), 0xFFFFFFFF)
        -- 0x00061650 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x00061654 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00061658 SLL
        S.R15 = BitAnd((S.R15 * 2^(S.R9 % 0x20)), 0xFFFFFFFF)
        -- 0x0006165c SRL
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R16, S.R14 % 0x20), 0xFFFFFFFF)
        -- 0x00061660 SLLI
        S.R18 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00061664 ADDI
        S.R10 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x00061668 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0006166c SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x00061670 SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x00061674 SW
        S.mem[(S.R2 + (4))] = S.R6
        -- 0x00061678 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R18, 16), 0xFFFFFFFF)
        -- 0x0006167c SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x00061680 SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x00061684 OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00061688 SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x0006168c SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x00061690 SLL
        S.R22 = BitAnd((S.R12 * 2^(S.R9 % 0x20)), 0xFFFFFFFF)
        -- 0x00061694 JAL
        S.R1 = 0x61698
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x6163c] = 23

EsoDoom.AotBlocks[0x61698] = function(S)
        -- 0x00061698 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0006169c ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000616a0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000616a4 JAL
        S.R1 = 0x616a8
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x61698] = 4

EsoDoom.AotBlocks[0x616a8] = function(S)
        -- 0x000616a8 ADDI
        S.R23 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000616ac ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000616b0 LW
        S.R10 = S.mem[(S.R2 + (4))] or 0
        -- 0x000616b4 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000616b8 JAL
        S.R1 = 0x616bc
        S.pc = 0x634b0
        return
end
EsoDoom.AotBlockInsnCounts[0x616a8] = 5

EsoDoom.AotBlocks[0x616bc] = function(S)
        -- 0x000616bc SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x000616c0 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R20, 16), 0xFFFFFFFF)
        -- 0x000616c4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x000616c8 LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x000616cc LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x000616d0 BGEU
        if S.R15 >= S.R18 then S.pc = 0x616e8 else S.pc = 0x616d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x616bc] = 6

EsoDoom.AotBlocks[0x616d4] = function(S)
        -- 0x000616d4 ADD
        S.R14 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x000616d8 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000616dc BGEU
        if S.R14 >= S.R18 then S.pc = 0x616e4 else S.pc = 0x616e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x616d4] = 3

EsoDoom.AotBlocks[0x616e0] = function(S)
        -- 0x000616e0 BGEU
        if S.R14 >= S.R13 then S.pc = 0x61af4 else S.pc = 0x616e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x616e0] = 1

EsoDoom.AotBlocks[0x616e4] = function(S)
        -- 0x000616e4 ADDI
        S.R21 = BitAnd((S.R21 + (-1)), 0xFFFFFFFF)
        -- 0x000616e8 SUB
        S.R18 = BitAnd((S.R15 - S.R18), 0xFFFFFFFF)
        -- 0x000616ec ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000616f0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000616f4 SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x000616f8 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x000616fc JAL
        S.R1 = 0x61700
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x616e4] = 7

EsoDoom.AotBlocks[0x616e8] = function(S)
        -- 0x000616e8 SUB
        S.R18 = BitAnd((S.R15 - S.R18), 0xFFFFFFFF)
        -- 0x000616ec ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000616f0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000616f4 SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x000616f8 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x000616fc JAL
        S.R1 = 0x61700
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x616e8] = 6

EsoDoom.AotBlocks[0x61700] = function(S)
        -- 0x00061700 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061704 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x00061708 ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0006170c JAL
        S.R1 = 0x61710
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x61700] = 4

EsoDoom.AotBlocks[0x61710] = function(S)
        -- 0x00061710 SW
        S.mem[(S.R2 + (0))] = S.R10
        -- 0x00061714 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061718 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0006171c JAL
        S.R1 = 0x61720
        S.pc = 0x634b0
        return
end
EsoDoom.AotBlockInsnCounts[0x61710] = 4

EsoDoom.AotBlocks[0x61720] = function(S)
        -- 0x00061720 SLLI
        S.R14 = BitAnd((S.R20 * 65536), 0xFFFFFFFF)
        -- 0x00061724 LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x00061728 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x0006172c SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00061730 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R10), 0xFFFFFFFF)
        -- 0x00061734 LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x00061738 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x0006173c BGEU
        if S.R14 >= S.R15 then S.pc = 0x61758 else S.pc = 0x61740 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61720] = 8

EsoDoom.AotBlocks[0x61740] = function(S)
        -- 0x00061740 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00061744 ADD
        S.R11 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00061748 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0006174c BGEU
        if S.R11 >= S.R15 then S.pc = 0x61754 else S.pc = 0x61750 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61740] = 4

EsoDoom.AotBlocks[0x61750] = function(S)
        -- 0x00061750 BGEU
        if S.R11 >= S.R13 then S.pc = 0x61adc else S.pc = 0x61754 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61750] = 1

EsoDoom.AotBlocks[0x61754] = function(S)
        -- 0x00061754 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00061758 SLLI
        S.R28 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x0006175c SLLI
        S.R10 = BitAnd((S.R21 * 65536), 0xFFFFFFFF)
        -- 0x00061760 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R28, 16), 0xFFFFFFFF)
        -- 0x00061764 SLLI
        S.R11 = BitAnd((S.R22 * 65536), 0xFFFFFFFF)
        -- 0x00061768 SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x0006176c SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x00061770 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R10, S.R12), 0xFFFFFFFF)
        -- 0x00061774 ADDI
        S.R10 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x00061778 JAL
        S.R1 = 0x6177c
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x61754] = 10

EsoDoom.AotBlocks[0x61758] = function(S)
        -- 0x00061758 SLLI
        S.R28 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x0006175c SLLI
        S.R10 = BitAnd((S.R21 * 65536), 0xFFFFFFFF)
        -- 0x00061760 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R28, 16), 0xFFFFFFFF)
        -- 0x00061764 SLLI
        S.R11 = BitAnd((S.R22 * 65536), 0xFFFFFFFF)
        -- 0x00061768 SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x0006176c SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x00061770 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R10, S.R12), 0xFFFFFFFF)
        -- 0x00061774 ADDI
        S.R10 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x00061778 JAL
        S.R1 = 0x6177c
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x61758] = 9

EsoDoom.AotBlocks[0x6177c] = function(S)
        -- 0x0006177c ADDI
        S.R29 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061780 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R22, 16), 0xFFFFFFFF)
        -- 0x00061784 ADDI
        S.R10 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x00061788 JAL
        S.R1 = 0x6178c
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x6177c] = 4

EsoDoom.AotBlocks[0x6178c] = function(S)
        -- 0x0006178c SLLI
        S.R11 = BitAnd((S.R22 * 65536), 0xFFFFFFFF)
        -- 0x00061790 ADDI
        S.R28 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061794 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x00061798 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0006179c JAL
        S.R1 = 0x617a0
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x6178c] = 5

EsoDoom.AotBlocks[0x617a0] = function(S)
        -- 0x000617a0 ADDI
        S.R30 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000617a4 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R22, 16), 0xFFFFFFFF)
        -- 0x000617a8 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000617ac JAL
        S.R1 = 0x617b0
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x617a0] = 4

EsoDoom.AotBlocks[0x617b0] = function(S)
        -- 0x000617b0 ADD
        S.R28 = BitAnd((S.R28 + S.R30), 0xFFFFFFFF)
        -- 0x000617b4 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R29, 16), 0xFFFFFFFF)
        -- 0x000617b8 ADD
        S.R13 = BitAnd((S.R13 + S.R28), 0xFFFFFFFF)
        -- 0x000617bc BGEU
        if S.R13 >= S.R30 then S.pc = 0x617c8 else S.pc = 0x617c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x617b0] = 4

EsoDoom.AotBlocks[0x617c0] = function(S)
        -- 0x000617c0 LUI
        S.R12 = 0x10000
        -- 0x000617c4 ADD
        S.R10 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x000617c8 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x000617cc ADD
        S.R12 = BitAnd((S.R12 + S.R10), 0xFFFFFFFF)
        -- 0x000617d0 BLTU
        if S.R14 < S.R12 then S.pc = 0x617f0 else S.pc = 0x617d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x617c0] = 5

EsoDoom.AotBlocks[0x617c8] = function(S)
        -- 0x000617c8 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x000617cc ADD
        S.R12 = BitAnd((S.R12 + S.R10), 0xFFFFFFFF)
        -- 0x000617d0 BLTU
        if S.R14 < S.R12 then S.pc = 0x617f0 else S.pc = 0x617d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x617c8] = 3

EsoDoom.AotBlocks[0x617d4] = function(S)
        -- 0x000617d4 SLLI
        S.R29 = BitAnd((S.R29 * 65536), 0xFFFFFFFF)
        -- 0x000617d8 SRLI
        S.R29 = BitAnd(EsoDoom.BitRShift(S.R29, 16), 0xFFFFFFFF)
        -- 0x000617dc SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x000617e0 SLL
        S.R10 = BitAnd((S.R16 * 2^(S.R9 % 0x20)), 0xFFFFFFFF)
        -- 0x000617e4 ADD
        S.R13 = BitAnd((S.R13 + S.R29), 0xFFFFFFFF)
        -- 0x000617e8 BGEU
        if S.R10 >= S.R13 then S.pc = 0x61ac8 else S.pc = 0x617ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x617d4] = 6

EsoDoom.AotBlocks[0x617ec] = function(S)
        -- 0x000617ec BNE
        if S.R14 ~= S.R12 then S.pc = 0x61ac8 else S.pc = 0x617f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x617ec] = 1

EsoDoom.AotBlocks[0x617f0] = function(S)
        -- 0x000617f0 ADDI
        S.R10 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x000617f4 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x000617f8 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x000617fc LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00061800 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00061804 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00061808 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0006180c JAL
        S.pc = 0x615bc
        return
end
EsoDoom.AotBlockInsnCounts[0x617f0] = 8

EsoDoom.AotBlocks[0x617f4] = function(S)
        -- 0x000617f4 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x000617f8 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x000617fc LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00061800 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00061804 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00061808 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0006180c JAL
        S.pc = 0x615bc
        return
end
EsoDoom.AotBlockInsnCounts[0x617f4] = 7

EsoDoom.AotBlocks[0x61810] = function(S)
        -- 0x00061810 BEQ
        if S.R12 == S.R0 then S.pc = 0x61a34 else S.pc = 0x61814 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61810] = 1

EsoDoom.AotBlocks[0x61814] = function(S)
        -- 0x00061814 LUI
        S.R14 = 0x10000
        -- 0x00061818 BGEU
        if S.R12 >= S.R14 then S.pc = 0x61a80 else S.pc = 0x6181c end
        return
end
EsoDoom.AotBlockInsnCounts[0x61814] = 2

EsoDoom.AotBlocks[0x6181c] = function(S)
        -- 0x0006181c SLTIU
        S.R11 = (S.R12 < 0x100) and 1 or 0
        -- 0x00061820 SLTIU
        S.R11 = (S.R11 < 0x1) and 1 or 0
        -- 0x00061824 SLLI
        S.R11 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x00061828 SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R12, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x0006182c AUIPC
        S.R14 = 0x48382c
        -- 0x00061830 ADDI
        S.R14 = BitAnd((S.R14 + (1200)), 0xFFFFFFFF)
        -- 0x00061834 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00061838 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0006183c ADDI
        S.R14 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00061840 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00061844 BEQ
        if S.R13 == S.R14 then S.pc = 0x61a68 else S.pc = 0x61848 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6181c] = 11

EsoDoom.AotBlocks[0x6182c] = function(S)
        -- 0x0006182c AUIPC
        S.R14 = 0x48382c
        -- 0x00061830 ADDI
        S.R14 = BitAnd((S.R14 + (1200)), 0xFFFFFFFF)
        -- 0x00061834 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00061838 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0006183c ADDI
        S.R14 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00061840 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00061844 BEQ
        if S.R13 == S.R14 then S.pc = 0x61a68 else S.pc = 0x61848 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6182c] = 7

EsoDoom.AotBlocks[0x61848] = function(S)
        -- 0x00061848 SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0006184c SLL
        S.R18 = BitAnd((S.R12 * 2^(S.R14 % 0x20)), 0xFFFFFFFF)
        -- 0x00061850 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R18, 16), 0xFFFFFFFF)
        -- 0x00061854 SRL
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R15, S.R13 % 0x20), 0xFFFFFFFF)
        -- 0x00061858 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0006185c SLL
        S.R15 = BitAnd((S.R15 * 2^(S.R14 % 0x20)), 0xFFFFFFFF)
        -- 0x00061860 SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R16, S.R13 % 0x20), 0xFFFFFFFF)
        -- 0x00061864 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061868 SLLI
        S.R20 = BitAnd((S.R18 * 65536), 0xFFFFFFFF)
        -- 0x0006186c OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R13, S.R15), 0xFFFFFFFF)
        -- 0x00061870 SLL
        S.R9 = BitAnd((S.R16 * 2^(S.R14 % 0x20)), 0xFFFFFFFF)
        -- 0x00061874 SW
        S.mem[(S.R2 + (0))] = S.R12
        -- 0x00061878 SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x0006187c SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R20, 16), 0xFFFFFFFF)
        -- 0x00061880 JAL
        S.R1 = 0x61884
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x61848] = 15

EsoDoom.AotBlocks[0x61884] = function(S)
        -- 0x00061884 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061888 ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0006188c ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00061890 JAL
        S.R1 = 0x61894
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x61884] = 4

EsoDoom.AotBlocks[0x61894] = function(S)
        -- 0x00061894 LW
        S.R12 = S.mem[(S.R2 + (0))] or 0
        -- 0x00061898 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0006189c SW
        S.mem[(S.R2 + (0))] = S.R10
        -- 0x000618a0 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000618a4 JAL
        S.R1 = 0x618a8
        S.pc = 0x634b0
        return
end
EsoDoom.AotBlockInsnCounts[0x61894] = 5

EsoDoom.AotBlocks[0x618a8] = function(S)
        -- 0x000618a8 LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x000618ac SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x000618b0 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R21, 16), 0xFFFFFFFF)
        -- 0x000618b4 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R10), 0xFFFFFFFF)
        -- 0x000618b8 BGEU
        if S.R14 >= S.R15 then S.pc = 0x618d0 else S.pc = 0x618bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x618a8] = 5

EsoDoom.AotBlocks[0x618bc] = function(S)
        -- 0x000618bc ADD
        S.R13 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x000618c0 ADDI
        S.R14 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000618c4 BGEU
        if S.R13 >= S.R15 then S.pc = 0x618cc else S.pc = 0x618c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x618bc] = 3

EsoDoom.AotBlocks[0x618c8] = function(S)
        -- 0x000618c8 BGEU
        if S.R13 >= S.R18 then S.pc = 0x61ad0 else S.pc = 0x618cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x618c8] = 1

EsoDoom.AotBlocks[0x618cc] = function(S)
        -- 0x000618cc ADDI
        S.R22 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x000618d0 SUB
        S.R15 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x000618d4 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000618d8 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000618dc SW
        S.mem[(S.R2 + (0))] = S.R15
        -- 0x000618e0 JAL
        S.R1 = 0x618e4
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x618cc] = 6

EsoDoom.AotBlocks[0x618d0] = function(S)
        -- 0x000618d0 SUB
        S.R15 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x000618d4 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000618d8 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000618dc SW
        S.mem[(S.R2 + (0))] = S.R15
        -- 0x000618e0 JAL
        S.R1 = 0x618e4
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x618d0] = 5

EsoDoom.AotBlocks[0x618e4] = function(S)
        -- 0x000618e4 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000618e8 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x000618ec ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000618f0 JAL
        S.R1 = 0x618f4
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x618e4] = 4

EsoDoom.AotBlocks[0x618f4] = function(S)
        -- 0x000618f4 LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x000618f8 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000618fc SW
        S.mem[(S.R2 + (0))] = S.R10
        -- 0x00061900 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00061904 JAL
        S.R1 = 0x61908
        S.pc = 0x634b0
        return
end
EsoDoom.AotBlockInsnCounts[0x618f4] = 5

EsoDoom.AotBlocks[0x61908] = function(S)
        -- 0x00061908 SLLI
        S.R13 = BitAnd((S.R21 * 65536), 0xFFFFFFFF)
        -- 0x0006190c LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x00061910 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00061914 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00061918 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R10), 0xFFFFFFFF)
        -- 0x0006191c LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x00061920 BGEU
        if S.R13 >= S.R14 then S.pc = 0x61938 else S.pc = 0x61924 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61908] = 7

EsoDoom.AotBlocks[0x61924] = function(S)
        -- 0x00061924 ADD
        S.R15 = BitAnd((S.R18 + S.R13), 0xFFFFFFFF)
        -- 0x00061928 ADDI
        S.R13 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0006192c BGEU
        if S.R15 >= S.R14 then S.pc = 0x61934 else S.pc = 0x61930 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61924] = 3

EsoDoom.AotBlocks[0x61930] = function(S)
        -- 0x00061930 BGEU
        if S.R15 >= S.R18 then S.pc = 0x61ae8 else S.pc = 0x61934 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61930] = 1

EsoDoom.AotBlocks[0x61934] = function(S)
        -- 0x00061934 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00061938 SLLI
        S.R11 = BitAnd((S.R22 * 65536), 0xFFFFFFFF)
        -- 0x0006193c LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00061940 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R11, S.R12), 0xFFFFFFFF)
        -- 0x00061944 SUB
        S.R13 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x00061948 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0006194c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061950 SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x00061954 SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x00061958 JAL
        S.R1 = 0x6195c
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x61934] = 10

EsoDoom.AotBlocks[0x61938] = function(S)
        -- 0x00061938 SLLI
        S.R11 = BitAnd((S.R22 * 65536), 0xFFFFFFFF)
        -- 0x0006193c LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00061940 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R11, S.R12), 0xFFFFFFFF)
        -- 0x00061944 SUB
        S.R13 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x00061948 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0006194c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061950 SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x00061954 SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x00061958 JAL
        S.R1 = 0x6195c
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x61938] = 9

EsoDoom.AotBlocks[0x61948] = function(S)
        -- 0x00061948 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0006194c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061950 SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x00061954 SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x00061958 JAL
        S.R1 = 0x6195c
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x61948] = 5

EsoDoom.AotBlocks[0x6195c] = function(S)
        -- 0x0006195c ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00061960 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061964 JAL
        S.R1 = 0x61968
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x6195c] = 3

EsoDoom.AotBlocks[0x61968] = function(S)
        -- 0x00061968 LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x0006196c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061970 SW
        S.mem[(S.R2 + (0))] = S.R10
        -- 0x00061974 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00061978 JAL
        S.R1 = 0x6197c
        S.pc = 0x634b0
        return
end
EsoDoom.AotBlockInsnCounts[0x61968] = 5

EsoDoom.AotBlocks[0x6197c] = function(S)
        -- 0x0006197c LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x00061980 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00061984 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x00061988 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R10), 0xFFFFFFFF)
        -- 0x0006198c LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x00061990 BGEU
        if S.R13 >= S.R14 then S.pc = 0x619a8 else S.pc = 0x61994 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6197c] = 6

EsoDoom.AotBlocks[0x61994] = function(S)
        -- 0x00061994 ADD
        S.R12 = BitAnd((S.R18 + S.R13), 0xFFFFFFFF)
        -- 0x00061998 ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0006199c BGEU
        if S.R12 >= S.R14 then S.pc = 0x619a4 else S.pc = 0x619a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61994] = 3

EsoDoom.AotBlocks[0x619a0] = function(S)
        -- 0x000619a0 BGEU
        if S.R12 >= S.R18 then S.pc = 0x61aa8 else S.pc = 0x619a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x619a0] = 1

EsoDoom.AotBlocks[0x619a4] = function(S)
        -- 0x000619a4 ADDI
        S.R21 = BitAnd((S.R21 + (-1)), 0xFFFFFFFF)
        -- 0x000619a8 SUB
        S.R13 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x000619ac ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000619b0 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000619b4 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000619b8 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x000619bc JAL
        S.R1 = 0x619c0
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x619a4] = 7

EsoDoom.AotBlocks[0x619a8] = function(S)
        -- 0x000619a8 SUB
        S.R13 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x000619ac ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000619b0 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000619b4 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000619b8 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x000619bc JAL
        S.R1 = 0x619c0
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x619a8] = 6

EsoDoom.AotBlocks[0x619c0] = function(S)
        -- 0x000619c0 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000619c4 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x000619c8 JAL
        S.R1 = 0x619cc
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x619c0] = 3

EsoDoom.AotBlocks[0x619cc] = function(S)
        -- 0x000619cc SW
        S.mem[(S.R2 + (0))] = S.R10
        -- 0x000619d0 LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x000619d4 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000619d8 SLLI
        S.R9 = BitAnd((S.R9 * 65536), 0xFFFFFFFF)
        -- 0x000619dc JAL
        S.R1 = 0x619e0
        S.pc = 0x634b0
        return
end
EsoDoom.AotBlockInsnCounts[0x619cc] = 5

EsoDoom.AotBlocks[0x619e0] = function(S)
        -- 0x000619e0 LW
        S.R16 = S.mem[(S.R2 + (0))] or 0
        -- 0x000619e4 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x000619e8 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x000619ec OR
        S.R9 = BitAnd(EsoDoom.BitOr(S.R9, S.R10), 0xFFFFFFFF)
        -- 0x000619f0 LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x000619f4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000619f8 BGEU
        if S.R9 >= S.R16 then S.pc = 0x61a0c else S.pc = 0x619fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x619e0] = 7

EsoDoom.AotBlocks[0x619fc] = function(S)
        -- 0x000619fc ADD
        S.R9 = BitAnd((S.R18 + S.R9), 0xFFFFFFFF)
        -- 0x00061a00 BGEU
        if S.R9 >= S.R16 then S.pc = 0x61a08 else S.pc = 0x61a04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x619fc] = 2

EsoDoom.AotBlocks[0x61a04] = function(S)
        -- 0x00061a04 BGEU
        if S.R9 >= S.R18 then S.pc = 0x61aa0 else S.pc = 0x61a08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61a04] = 1

EsoDoom.AotBlocks[0x61a08] = function(S)
        -- 0x00061a08 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00061a0c SLLI
        S.R10 = BitAnd((S.R21 * 65536), 0xFFFFFFFF)
        -- 0x00061a10 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00061a14 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00061a18 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00061a1c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R12), 0xFFFFFFFF)
        -- 0x00061a20 JAL
        S.pc = 0x615bc
        return
end
EsoDoom.AotBlockInsnCounts[0x61a08] = 7

EsoDoom.AotBlocks[0x61a0c] = function(S)
        -- 0x00061a0c SLLI
        S.R10 = BitAnd((S.R21 * 65536), 0xFFFFFFFF)
        -- 0x00061a10 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00061a14 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00061a18 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00061a1c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R12), 0xFFFFFFFF)
        -- 0x00061a20 JAL
        S.pc = 0x615bc
        return
end
EsoDoom.AotBlockInsnCounts[0x61a0c] = 6

EsoDoom.AotBlocks[0x61a24] = function(S)
        -- 0x00061a24 SLTIU
        S.R10 = (S.R12 < 0x100) and 1 or 0
        -- 0x00061a28 SLTIU
        S.R10 = (S.R10 < 0x1) and 1 or 0
        -- 0x00061a2c SLLI
        S.R10 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x00061a30 JAL
        S.pc = 0x61494
        return
end
EsoDoom.AotBlockInsnCounts[0x61a24] = 4

EsoDoom.AotBlocks[0x61a34] = function(S)
        -- 0x00061a34 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00061a38 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00061a3c JAL
        S.pc = 0x6182c
        return
end
EsoDoom.AotBlockInsnCounts[0x61a34] = 3

EsoDoom.AotBlocks[0x61a40] = function(S)
        -- 0x00061a40 SLTIU
        S.R11 = (S.R13 < 0x100) and 1 or 0
        -- 0x00061a44 SLTIU
        S.R11 = (S.R11 < 0x1) and 1 or 0
        -- 0x00061a48 SLLI
        S.R11 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x00061a4c JAL
        S.pc = 0x6161c
        return
end
EsoDoom.AotBlockInsnCounts[0x61a40] = 4

EsoDoom.AotBlocks[0x61a50] = function(S)
        -- 0x00061a50 SLTU
        S.R12 = (S.R16 < S.R12) and 1 or 0
        -- 0x00061a54 SLTU
        S.R11 = (S.R13 < S.R15) and 1 or 0
        -- 0x00061a58 SLTIU
        S.R12 = (S.R12 < 0x1) and 1 or 0
        -- 0x00061a5c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R11, S.R12), 0xFFFFFFFF)
        -- 0x00061a60 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00061a64 JAL
        S.pc = 0x615bc
        return
end
EsoDoom.AotBlockInsnCounts[0x61a50] = 6

EsoDoom.AotBlocks[0x61a68] = function(S)
        -- 0x00061a68 SLLI
        S.R20 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x00061a6c SUB
        S.R13 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00061a70 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x00061a74 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R20, 16), 0xFFFFFFFF)
        -- 0x00061a78 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00061a7c JAL
        S.pc = 0x61948
        return
end
EsoDoom.AotBlockInsnCounts[0x61a68] = 6

EsoDoom.AotBlocks[0x61a80] = function(S)
        -- 0x00061a80 LUI
        S.R14 = 0x1000000
        -- 0x00061a84 BGEU
        if S.R12 >= S.R14 then S.pc = 0x61a94 else S.pc = 0x61a88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61a80] = 2

EsoDoom.AotBlocks[0x61a88] = function(S)
        -- 0x00061a88 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x00061a8c ADDI
        S.R11 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00061a90 JAL
        S.pc = 0x6182c
        return
end
EsoDoom.AotBlockInsnCounts[0x61a88] = 3

EsoDoom.AotBlocks[0x61a94] = function(S)
        -- 0x00061a94 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R12, 24), 0xFFFFFFFF)
        -- 0x00061a98 ADDI
        S.R11 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x00061a9c JAL
        S.pc = 0x6182c
        return
end
EsoDoom.AotBlockInsnCounts[0x61a94] = 3

EsoDoom.AotBlocks[0x61aa0] = function(S)
        -- 0x00061aa0 ADDI
        S.R12 = BitAnd((S.R12 + (-2)), 0xFFFFFFFF)
        -- 0x00061aa4 JAL
        S.pc = 0x61a0c
        return
end
EsoDoom.AotBlockInsnCounts[0x61aa0] = 2

EsoDoom.AotBlocks[0x61aa8] = function(S)
        -- 0x00061aa8 ADDI
        S.R21 = BitAnd((S.R21 + (-2)), 0xFFFFFFFF)
        -- 0x00061aac ADD
        S.R13 = BitAnd((S.R12 + S.R18), 0xFFFFFFFF)
        -- 0x00061ab0 JAL
        S.pc = 0x619a8
        return
end
EsoDoom.AotBlockInsnCounts[0x61aa8] = 3

EsoDoom.AotBlocks[0x61ab4] = function(S)
        -- 0x00061ab4 ADDI
        S.R13 = BitAnd((S.R13 + (-2)), 0xFFFFFFFF)
        -- 0x00061ab8 JAL
        S.pc = 0x61594
        return
end
EsoDoom.AotBlockInsnCounts[0x61ab4] = 2

EsoDoom.AotBlocks[0x61abc] = function(S)
        -- 0x00061abc ADDI
        S.R21 = BitAnd((S.R21 + (-2)), 0xFFFFFFFF)
        -- 0x00061ac0 ADD
        S.R15 = BitAnd((S.R13 + S.R18), 0xFFFFFFFF)
        -- 0x00061ac4 JAL
        S.pc = 0x61534
        return
end
EsoDoom.AotBlockInsnCounts[0x61abc] = 3

EsoDoom.AotBlocks[0x61ac8] = function(S)
        -- 0x00061ac8 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00061acc JAL
        S.pc = 0x617f4
        return
end
EsoDoom.AotBlockInsnCounts[0x61ac8] = 2

EsoDoom.AotBlocks[0x61ad0] = function(S)
        -- 0x00061ad0 ADDI
        S.R22 = BitAnd((S.R22 + (-2)), 0xFFFFFFFF)
        -- 0x00061ad4 ADD
        S.R14 = BitAnd((S.R13 + S.R18), 0xFFFFFFFF)
        -- 0x00061ad8 JAL
        S.pc = 0x618d0
        return
end
EsoDoom.AotBlockInsnCounts[0x61ad0] = 3

EsoDoom.AotBlocks[0x61adc] = function(S)
        -- 0x00061adc ADDI
        S.R12 = BitAnd((S.R12 + (-2)), 0xFFFFFFFF)
        -- 0x00061ae0 ADD
        S.R14 = BitAnd((S.R11 + S.R13), 0xFFFFFFFF)
        -- 0x00061ae4 JAL
        S.pc = 0x61758
        return
end
EsoDoom.AotBlockInsnCounts[0x61adc] = 3

EsoDoom.AotBlocks[0x61ae8] = function(S)
        -- 0x00061ae8 ADDI
        S.R12 = BitAnd((S.R12 + (-2)), 0xFFFFFFFF)
        -- 0x00061aec ADD
        S.R13 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x00061af0 JAL
        S.pc = 0x61938
        return
end
EsoDoom.AotBlockInsnCounts[0x61ae8] = 3

EsoDoom.AotBlocks[0x61af4] = function(S)
        -- 0x00061af4 ADDI
        S.R21 = BitAnd((S.R21 + (-2)), 0xFFFFFFFF)
        -- 0x00061af8 ADD
        S.R15 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00061afc JAL
        S.pc = 0x616e8
        return
end
EsoDoom.AotBlockInsnCounts[0x61af4] = 3

EsoDoom.AotBlocks[0x61b00] = function(S)
        -- 0x00061b00 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00061b04 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00061b08 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061b0c ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00061b10 BNE
        if S.R13 ~= S.R0 then S.pc = 0x61c80 else S.pc = 0x61b14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61b00] = 5

EsoDoom.AotBlocks[0x61b14] = function(S)
        -- 0x00061b14 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00061b18 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00061b1c SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00061b20 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00061b24 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00061b28 ADDI
        S.R9 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00061b2c ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00061b30 BGEU
        if S.R11 >= S.R12 then S.pc = 0x61ec4 else S.pc = 0x61b34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61b14] = 8

EsoDoom.AotBlocks[0x61b34] = function(S)
        -- 0x00061b34 LUI
        S.R15 = 0x10000
        -- 0x00061b38 ADDI
        S.R16 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00061b3c BLTU
        if S.R12 < S.R15 then S.pc = 0x620cc else S.pc = 0x61b40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61b34] = 3

EsoDoom.AotBlocks[0x61b40] = function(S)
        -- 0x00061b40 LUI
        S.R15 = 0x1000000
        -- 0x00061b44 ADDI
        S.R11 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x00061b48 BGEU
        if S.R12 >= S.R15 then S.pc = 0x61b50 else S.pc = 0x61b4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x61b40] = 3

EsoDoom.AotBlocks[0x61b4c] = function(S)
        -- 0x00061b4c ADDI
        S.R11 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00061b50 SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R12, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x00061b54 AUIPC
        S.R15 = 0x483b54
        -- 0x00061b58 ADDI
        S.R15 = BitAnd((S.R15 + (392)), 0xFFFFFFFF)
        -- 0x00061b5c ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00061b60 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00061b64 ADDI
        S.R13 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00061b68 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00061b6c BEQ
        if S.R15 == S.R13 then S.pc = 0x61b88 else S.pc = 0x61b70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61b4c] = 9

EsoDoom.AotBlocks[0x61b50] = function(S)
        -- 0x00061b50 SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R12, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x00061b54 AUIPC
        S.R15 = 0x483b54
        -- 0x00061b58 ADDI
        S.R15 = BitAnd((S.R15 + (392)), 0xFFFFFFFF)
        -- 0x00061b5c ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00061b60 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00061b64 ADDI
        S.R13 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00061b68 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00061b6c BEQ
        if S.R15 == S.R13 then S.pc = 0x61b88 else S.pc = 0x61b70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61b50] = 8

EsoDoom.AotBlocks[0x61b70] = function(S)
        -- 0x00061b70 SUB
        S.R13 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x00061b74 SLL
        S.R16 = BitAnd((S.R10 * 2^(S.R13 % 0x20)), 0xFFFFFFFF)
        -- 0x00061b78 SRL
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R14, S.R15 % 0x20), 0xFFFFFFFF)
        -- 0x00061b7c SLL
        S.R9 = BitAnd((S.R12 * 2^(S.R13 % 0x20)), 0xFFFFFFFF)
        -- 0x00061b80 SLL
        S.R8 = BitAnd((S.R14 * 2^(S.R13 % 0x20)), 0xFFFFFFFF)
        -- 0x00061b84 OR
        S.R16 = BitAnd(EsoDoom.BitOr(S.R15, S.R16), 0xFFFFFFFF)
        -- 0x00061b88 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x00061b8c ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00061b90 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061b94 SLLI
        S.R19 = BitAnd((S.R9 * 65536), 0xFFFFFFFF)
        -- 0x00061b98 SW
        S.mem[(S.R2 + (0))] = S.R16
        -- 0x00061b9c SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R19, 16), 0xFFFFFFFF)
        -- 0x00061ba0 JAL
        S.R1 = 0x61ba4
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x61b70] = 13

EsoDoom.AotBlocks[0x61b88] = function(S)
        -- 0x00061b88 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x00061b8c ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00061b90 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061b94 SLLI
        S.R19 = BitAnd((S.R9 * 65536), 0xFFFFFFFF)
        -- 0x00061b98 SW
        S.mem[(S.R2 + (0))] = S.R16
        -- 0x00061b9c SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R19, 16), 0xFFFFFFFF)
        -- 0x00061ba0 JAL
        S.R1 = 0x61ba4
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x61b88] = 7

EsoDoom.AotBlocks[0x61ba4] = function(S)
        -- 0x00061ba4 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061ba8 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061bac ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061bb0 JAL
        S.R1 = 0x61bb4
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x61ba4] = 4

EsoDoom.AotBlocks[0x61bb4] = function(S)
        -- 0x00061bb4 LW
        S.R16 = S.mem[(S.R2 + (0))] or 0
        -- 0x00061bb8 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061bbc SW
        S.mem[(S.R2 + (0))] = S.R10
        -- 0x00061bc0 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00061bc4 JAL
        S.R1 = 0x61bc8
        S.pc = 0x634b0
        return
end
EsoDoom.AotBlockInsnCounts[0x61bb4] = 5

EsoDoom.AotBlocks[0x61bc8] = function(S)
        -- 0x00061bc8 LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x00061bcc SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00061bd0 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x00061bd4 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R10), 0xFFFFFFFF)
        -- 0x00061bd8 BGEU
        if S.R14 >= S.R15 then S.pc = 0x61bf0 else S.pc = 0x61bdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x61bc8] = 5

EsoDoom.AotBlocks[0x61bdc] = function(S)
        -- 0x00061bdc ADD
        S.R13 = BitAnd((S.R9 + S.R14), 0xFFFFFFFF)
        -- 0x00061be0 ADDI
        S.R14 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00061be4 BGEU
        if S.R13 >= S.R15 then S.pc = 0x61bec else S.pc = 0x61be8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61bdc] = 3

EsoDoom.AotBlocks[0x61be8] = function(S)
        -- 0x00061be8 BGEU
        if S.R13 >= S.R9 then S.pc = 0x62168 else S.pc = 0x61bec end
        return
end
EsoDoom.AotBlockInsnCounts[0x61be8] = 1

EsoDoom.AotBlocks[0x61bec] = function(S)
        -- 0x00061bec ADDI
        S.R20 = BitAnd((S.R20 + (-1)), 0xFFFFFFFF)
        -- 0x00061bf0 SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00061bf4 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00061bf8 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061bfc SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00061c00 JAL
        S.R1 = 0x61c04
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x61bec] = 6

EsoDoom.AotBlocks[0x61bf0] = function(S)
        -- 0x00061bf0 SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00061bf4 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00061bf8 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061bfc SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00061c00 JAL
        S.R1 = 0x61c04
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x61bf0] = 5

EsoDoom.AotBlocks[0x61c04] = function(S)
        -- 0x00061c04 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061c08 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x00061c0c ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061c10 JAL
        S.R1 = 0x61c14
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x61c04] = 4

EsoDoom.AotBlocks[0x61c14] = function(S)
        -- 0x00061c14 SW
        S.mem[(S.R2 + (0))] = S.R10
        -- 0x00061c18 LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x00061c1c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061c20 SLLI
        S.R8 = BitAnd((S.R8 * 65536), 0xFFFFFFFF)
        -- 0x00061c24 JAL
        S.R1 = 0x61c28
        S.pc = 0x634b0
        return
end
EsoDoom.AotBlockInsnCounts[0x61c14] = 5

EsoDoom.AotBlocks[0x61c28] = function(S)
        -- 0x00061c28 LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x00061c2c SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x00061c30 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00061c34 OR
        S.R8 = BitAnd(EsoDoom.BitOr(S.R8, S.R10), 0xFFFFFFFF)
        -- 0x00061c38 LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x00061c3c BGEU
        if S.R8 >= S.R13 then S.pc = 0x61c50 else S.pc = 0x61c40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61c28] = 6

EsoDoom.AotBlocks[0x61c40] = function(S)
        -- 0x00061c40 ADD
        S.R8 = BitAnd((S.R9 + S.R8), 0xFFFFFFFF)
        -- 0x00061c44 BGEU
        if S.R8 >= S.R13 then S.pc = 0x61c4c else S.pc = 0x61c48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61c40] = 2

EsoDoom.AotBlocks[0x61c48] = function(S)
        -- 0x00061c48 BGEU
        if S.R8 >= S.R9 then S.pc = 0x62160 else S.pc = 0x61c4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x61c48] = 1

EsoDoom.AotBlocks[0x61c4c] = function(S)
        -- 0x00061c4c ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00061c50 SLLI
        S.R13 = BitAnd((S.R20 * 65536), 0xFFFFFFFF)
        -- 0x00061c54 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x00061c58 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00061c5c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00061c60 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00061c64 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00061c68 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00061c6c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00061c70 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00061c74 ADDI
        S.R11 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00061c78 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00061c7c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61c4c] = 13

EsoDoom.AotBlocks[0x61c50] = function(S)
        -- 0x00061c50 SLLI
        S.R13 = BitAnd((S.R20 * 65536), 0xFFFFFFFF)
        -- 0x00061c54 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x00061c58 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00061c5c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00061c60 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00061c64 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00061c68 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00061c6c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00061c70 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00061c74 ADDI
        S.R11 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00061c78 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00061c7c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61c50] = 12

EsoDoom.AotBlocks[0x61c5c] = function(S)
        -- 0x00061c5c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00061c60 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00061c64 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00061c68 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00061c6c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00061c70 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00061c74 ADDI
        S.R11 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00061c78 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00061c7c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61c5c] = 9

EsoDoom.AotBlocks[0x61c80] = function(S)
        -- 0x00061c80 BGEU
        if S.R11 >= S.R13 then S.pc = 0x61c9c else S.pc = 0x61c84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61c80] = 1

EsoDoom.AotBlocks[0x61c84] = function(S)
        -- 0x00061c84 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00061c88 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00061c8c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00061c90 ADDI
        S.R11 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00061c94 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00061c98 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61c84] = 6

EsoDoom.AotBlocks[0x61c8c] = function(S)
        -- 0x00061c8c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00061c90 ADDI
        S.R11 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00061c94 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00061c98 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61c8c] = 4

EsoDoom.AotBlocks[0x61c9c] = function(S)
        -- 0x00061c9c SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00061ca0 LUI
        S.R15 = 0x10000
        -- 0x00061ca4 BLTU
        if S.R13 < S.R15 then S.pc = 0x620e8 else S.pc = 0x61ca8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61c9c] = 3

EsoDoom.AotBlocks[0x61ca8] = function(S)
        -- 0x00061ca8 LUI
        S.R15 = 0x1000000
        -- 0x00061cac ADDI
        S.R11 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x00061cb0 BGEU
        if S.R13 >= S.R15 then S.pc = 0x61cb8 else S.pc = 0x61cb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61ca8] = 3

EsoDoom.AotBlocks[0x61cb4] = function(S)
        -- 0x00061cb4 ADDI
        S.R11 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00061cb8 AUIPC
        S.R15 = 0x483cb8
        -- 0x00061cbc ADDI
        S.R15 = BitAnd((S.R15 + (36)), 0xFFFFFFFF)
        -- 0x00061cc0 SRL
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R13, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x00061cc4 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x00061cc8 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00061ccc ADDI
        S.R9 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00061cd0 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00061cd4 BEQ
        if S.R15 == S.R9 then S.pc = 0x620f8 else S.pc = 0x61cd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61cb4] = 9

EsoDoom.AotBlocks[0x61cb8] = function(S)
        -- 0x00061cb8 AUIPC
        S.R15 = 0x483cb8
        -- 0x00061cbc ADDI
        S.R15 = BitAnd((S.R15 + (36)), 0xFFFFFFFF)
        -- 0x00061cc0 SRL
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R13, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x00061cc4 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x00061cc8 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00061ccc ADDI
        S.R9 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00061cd0 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00061cd4 BEQ
        if S.R15 == S.R9 then S.pc = 0x620f8 else S.pc = 0x61cd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61cb8] = 8

EsoDoom.AotBlocks[0x61cd8] = function(S)
        -- 0x00061cd8 SUB
        S.R9 = BitAnd((S.R9 - S.R15), 0xFFFFFFFF)
        -- 0x00061cdc SRL
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R12, S.R15 % 0x20), 0xFFFFFFFF)
        -- 0x00061ce0 SLL
        S.R13 = BitAnd((S.R13 * 2^(S.R9 % 0x20)), 0xFFFFFFFF)
        -- 0x00061ce4 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R11, S.R13), 0xFFFFFFFF)
        -- 0x00061ce8 SRL
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R10, S.R15 % 0x20), 0xFFFFFFFF)
        -- 0x00061cec SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00061cf0 SRL
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R14, S.R15 % 0x20), 0xFFFFFFFF)
        -- 0x00061cf4 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00061cf8 SLL
        S.R10 = BitAnd((S.R10 * 2^(S.R9 % 0x20)), 0xFFFFFFFF)
        -- 0x00061cfc SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00061d00 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00061d04 SLLI
        S.R8 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00061d08 OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x00061d0c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061d10 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00061d14 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00061d18 SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x00061d1c SW
        S.mem[(S.R2 + (4))] = S.R16
        -- 0x00061d20 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x00061d24 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00061d28 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00061d2c SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00061d30 SLL
        S.R21 = BitAnd((S.R12 * 2^(S.R9 % 0x20)), 0xFFFFFFFF)
        -- 0x00061d34 JAL
        S.R1 = 0x61d38
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x61cd8] = 24

EsoDoom.AotBlocks[0x61d14] = function(S)
        -- 0x00061d14 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00061d18 SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x00061d1c SW
        S.mem[(S.R2 + (4))] = S.R16
        -- 0x00061d20 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x00061d24 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00061d28 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00061d2c SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00061d30 SLL
        S.R21 = BitAnd((S.R12 * 2^(S.R9 % 0x20)), 0xFFFFFFFF)
        -- 0x00061d34 JAL
        S.R1 = 0x61d38
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x61d14] = 9

EsoDoom.AotBlocks[0x61d38] = function(S)
        -- 0x00061d38 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061d3c ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061d40 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00061d44 JAL
        S.R1 = 0x61d48
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x61d38] = 4

EsoDoom.AotBlocks[0x61d48] = function(S)
        -- 0x00061d48 ADDI
        S.R22 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00061d4c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061d50 LW
        S.R10 = S.mem[(S.R2 + (4))] or 0
        -- 0x00061d54 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061d58 JAL
        S.R1 = 0x61d5c
        S.pc = 0x634b0
        return
end
EsoDoom.AotBlockInsnCounts[0x61d48] = 5

EsoDoom.AotBlocks[0x61d5c] = function(S)
        -- 0x00061d5c SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00061d60 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R19, 16), 0xFFFFFFFF)
        -- 0x00061d64 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x00061d68 LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x00061d6c LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00061d70 BGEU
        if S.R15 >= S.R8 then S.pc = 0x61d88 else S.pc = 0x61d74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61d5c] = 6

EsoDoom.AotBlocks[0x61d74] = function(S)
        -- 0x00061d74 ADD
        S.R12 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00061d78 ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00061d7c BGEU
        if S.R12 >= S.R8 then S.pc = 0x61d84 else S.pc = 0x61d80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61d74] = 3

EsoDoom.AotBlocks[0x61d80] = function(S)
        -- 0x00061d80 BGEU
        if S.R12 >= S.R13 then S.pc = 0x621a0 else S.pc = 0x61d84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61d80] = 1

EsoDoom.AotBlocks[0x61d84] = function(S)
        -- 0x00061d84 ADDI
        S.R20 = BitAnd((S.R20 + (-1)), 0xFFFFFFFF)
        -- 0x00061d88 SUB
        S.R8 = BitAnd((S.R15 - S.R8), 0xFFFFFFFF)
        -- 0x00061d8c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061d90 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00061d94 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00061d98 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00061d9c JAL
        S.R1 = 0x61da0
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x61d84] = 7

EsoDoom.AotBlocks[0x61d88] = function(S)
        -- 0x00061d88 SUB
        S.R8 = BitAnd((S.R15 - S.R8), 0xFFFFFFFF)
        -- 0x00061d8c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061d90 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00061d94 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00061d98 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00061d9c JAL
        S.R1 = 0x61da0
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x61d88] = 6

EsoDoom.AotBlocks[0x61da0] = function(S)
        -- 0x00061da0 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061da4 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x00061da8 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00061dac JAL
        S.R1 = 0x61db0
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x61da0] = 4

EsoDoom.AotBlocks[0x61db0] = function(S)
        -- 0x00061db0 SW
        S.mem[(S.R2 + (0))] = S.R10
        -- 0x00061db4 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061db8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00061dbc JAL
        S.R1 = 0x61dc0
        S.pc = 0x634b0
        return
end
EsoDoom.AotBlockInsnCounts[0x61db0] = 4

EsoDoom.AotBlocks[0x61dc0] = function(S)
        -- 0x00061dc0 SLLI
        S.R15 = BitAnd((S.R19 * 65536), 0xFFFFFFFF)
        -- 0x00061dc4 LW
        S.R17 = S.mem[(S.R2 + (0))] or 0
        -- 0x00061dc8 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00061dcc SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00061dd0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x00061dd4 LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x00061dd8 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00061ddc BGEU
        if S.R15 >= S.R17 then S.pc = 0x61df8 else S.pc = 0x61de0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61dc0] = 8

EsoDoom.AotBlocks[0x61de0] = function(S)
        -- 0x00061de0 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00061de4 ADD
        S.R11 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00061de8 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00061dec BGEU
        if S.R11 >= S.R17 then S.pc = 0x61df4 else S.pc = 0x61df0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61de0] = 4

EsoDoom.AotBlocks[0x61df0] = function(S)
        -- 0x00061df0 BGEU
        if S.R11 >= S.R13 then S.pc = 0x62188 else S.pc = 0x61df4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61df0] = 1

EsoDoom.AotBlocks[0x61df4] = function(S)
        -- 0x00061df4 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00061df8 SLLI
        S.R6 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x00061dfc SLLI
        S.R10 = BitAnd((S.R20 * 65536), 0xFFFFFFFF)
        -- 0x00061e00 SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R6, 16), 0xFFFFFFFF)
        -- 0x00061e04 SLLI
        S.R11 = BitAnd((S.R21 * 65536), 0xFFFFFFFF)
        -- 0x00061e08 SUB
        S.R17 = BitAnd((S.R15 - S.R17), 0xFFFFFFFF)
        -- 0x00061e0c SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x00061e10 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R10, S.R12), 0xFFFFFFFF)
        -- 0x00061e14 ADDI
        S.R10 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x00061e18 JAL
        S.R1 = 0x61e1c
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x61df4] = 10

EsoDoom.AotBlocks[0x61df8] = function(S)
        -- 0x00061df8 SLLI
        S.R6 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x00061dfc SLLI
        S.R10 = BitAnd((S.R20 * 65536), 0xFFFFFFFF)
        -- 0x00061e00 SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R6, 16), 0xFFFFFFFF)
        -- 0x00061e04 SLLI
        S.R11 = BitAnd((S.R21 * 65536), 0xFFFFFFFF)
        -- 0x00061e08 SUB
        S.R17 = BitAnd((S.R15 - S.R17), 0xFFFFFFFF)
        -- 0x00061e0c SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x00061e10 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R10, S.R12), 0xFFFFFFFF)
        -- 0x00061e14 ADDI
        S.R10 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x00061e18 JAL
        S.R1 = 0x61e1c
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x61df8] = 9

EsoDoom.AotBlocks[0x61e1c] = function(S)
        -- 0x00061e1c ADDI
        S.R28 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061e20 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R21, 16), 0xFFFFFFFF)
        -- 0x00061e24 ADDI
        S.R10 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x00061e28 JAL
        S.R1 = 0x61e2c
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x61e1c] = 4

EsoDoom.AotBlocks[0x61e2c] = function(S)
        -- 0x00061e2c SLLI
        S.R11 = BitAnd((S.R21 * 65536), 0xFFFFFFFF)
        -- 0x00061e30 ADDI
        S.R6 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061e34 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x00061e38 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00061e3c JAL
        S.R1 = 0x61e40
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x61e2c] = 5

EsoDoom.AotBlocks[0x61e40] = function(S)
        -- 0x00061e40 ADDI
        S.R29 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061e44 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R21, 16), 0xFFFFFFFF)
        -- 0x00061e48 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00061e4c JAL
        S.R1 = 0x61e50
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x61e40] = 4

EsoDoom.AotBlocks[0x61e50] = function(S)
        -- 0x00061e50 ADD
        S.R6 = BitAnd((S.R6 + S.R29), 0xFFFFFFFF)
        -- 0x00061e54 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R28, 16), 0xFFFFFFFF)
        -- 0x00061e58 ADD
        S.R13 = BitAnd((S.R13 + S.R6), 0xFFFFFFFF)
        -- 0x00061e5c BGEU
        if S.R13 >= S.R29 then S.pc = 0x61e68 else S.pc = 0x61e60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61e50] = 4

EsoDoom.AotBlocks[0x61e60] = function(S)
        -- 0x00061e60 LUI
        S.R12 = 0x10000
        -- 0x00061e64 ADD
        S.R10 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x00061e68 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00061e6c ADD
        S.R12 = BitAnd((S.R12 + S.R10), 0xFFFFFFFF)
        -- 0x00061e70 BLTU
        if S.R17 < S.R12 then S.pc = 0x61e90 else S.pc = 0x61e74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61e60] = 5

EsoDoom.AotBlocks[0x61e68] = function(S)
        -- 0x00061e68 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00061e6c ADD
        S.R12 = BitAnd((S.R12 + S.R10), 0xFFFFFFFF)
        -- 0x00061e70 BLTU
        if S.R17 < S.R12 then S.pc = 0x61e90 else S.pc = 0x61e74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61e68] = 3

EsoDoom.AotBlocks[0x61e74] = function(S)
        -- 0x00061e74 SLLI
        S.R28 = BitAnd((S.R28 * 65536), 0xFFFFFFFF)
        -- 0x00061e78 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R28, 16), 0xFFFFFFFF)
        -- 0x00061e7c SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00061e80 SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R9 % 0x20)), 0xFFFFFFFF)
        -- 0x00061e84 ADD
        S.R13 = BitAnd((S.R13 + S.R28), 0xFFFFFFFF)
        -- 0x00061e88 BGEU
        if S.R14 >= S.R13 then S.pc = 0x62174 else S.pc = 0x61e8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x61e74] = 6

EsoDoom.AotBlocks[0x61e8c] = function(S)
        -- 0x00061e8c BNE
        if S.R17 ~= S.R12 then S.pc = 0x62174 else S.pc = 0x61e90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61e8c] = 1

EsoDoom.AotBlocks[0x61e90] = function(S)
        -- 0x00061e90 ADDI
        S.R10 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00061e94 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00061e98 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00061e9c ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00061ea0 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00061ea4 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00061ea8 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00061eac LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00061eb0 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00061eb4 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00061eb8 ADDI
        S.R11 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00061ebc ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00061ec0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61e90] = 13

EsoDoom.AotBlocks[0x61e94] = function(S)
        -- 0x00061e94 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00061e98 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00061e9c ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00061ea0 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00061ea4 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00061ea8 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00061eac LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00061eb0 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00061eb4 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00061eb8 ADDI
        S.R11 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00061ebc ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00061ec0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61e94] = 12

EsoDoom.AotBlocks[0x61ec4] = function(S)
        -- 0x00061ec4 BEQ
        if S.R12 == S.R0 then S.pc = 0x620dc else S.pc = 0x61ec8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61ec4] = 1

EsoDoom.AotBlocks[0x61ec8] = function(S)
        -- 0x00061ec8 LUI
        S.R15 = 0x10000
        -- 0x00061ecc BGEU
        if S.R12 >= S.R15 then S.pc = 0x6212c else S.pc = 0x61ed0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61ec8] = 2

EsoDoom.AotBlocks[0x61ed0] = function(S)
        -- 0x00061ed0 SLTIU
        S.R11 = (S.R12 < 0x100) and 1 or 0
        -- 0x00061ed4 SLTIU
        S.R11 = (S.R11 < 0x1) and 1 or 0
        -- 0x00061ed8 SLLI
        S.R11 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x00061edc SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R12, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x00061ee0 AUIPC
        S.R15 = 0x483ee0
        -- 0x00061ee4 ADDI
        S.R15 = BitAnd((S.R15 + (-516)), 0xFFFFFFFF)
        -- 0x00061ee8 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00061eec LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00061ef0 ADDI
        S.R15 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00061ef4 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00061ef8 BEQ
        if S.R13 == S.R15 then S.pc = 0x62114 else S.pc = 0x61efc end
        return
end
EsoDoom.AotBlockInsnCounts[0x61ed0] = 11

EsoDoom.AotBlocks[0x61ee0] = function(S)
        -- 0x00061ee0 AUIPC
        S.R15 = 0x483ee0
        -- 0x00061ee4 ADDI
        S.R15 = BitAnd((S.R15 + (-516)), 0xFFFFFFFF)
        -- 0x00061ee8 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00061eec LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00061ef0 ADDI
        S.R15 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00061ef4 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00061ef8 BEQ
        if S.R13 == S.R15 then S.pc = 0x62114 else S.pc = 0x61efc end
        return
end
EsoDoom.AotBlockInsnCounts[0x61ee0] = 7

EsoDoom.AotBlocks[0x61efc] = function(S)
        -- 0x00061efc SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00061f00 SLL
        S.R9 = BitAnd((S.R12 * 2^(S.R15 % 0x20)), 0xFFFFFFFF)
        -- 0x00061f04 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x00061f08 SRL
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R10, S.R13 % 0x20), 0xFFFFFFFF)
        -- 0x00061f0c SLL
        S.R16 = BitAnd((S.R10 * 2^(S.R15 % 0x20)), 0xFFFFFFFF)
        -- 0x00061f10 SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R14, S.R13 % 0x20), 0xFFFFFFFF)
        -- 0x00061f14 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00061f18 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061f1c SLLI
        S.R19 = BitAnd((S.R9 * 65536), 0xFFFFFFFF)
        -- 0x00061f20 SLL
        S.R8 = BitAnd((S.R14 * 2^(S.R15 % 0x20)), 0xFFFFFFFF)
        -- 0x00061f24 OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R13, S.R16), 0xFFFFFFFF)
        -- 0x00061f28 SW
        S.mem[(S.R2 + (0))] = S.R12
        -- 0x00061f2c SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00061f30 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R19, 16), 0xFFFFFFFF)
        -- 0x00061f34 JAL
        S.R1 = 0x61f38
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x61efc] = 15

EsoDoom.AotBlocks[0x61f38] = function(S)
        -- 0x00061f38 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061f3c ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061f40 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061f44 JAL
        S.R1 = 0x61f48
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x61f38] = 4

EsoDoom.AotBlocks[0x61f48] = function(S)
        -- 0x00061f48 LW
        S.R12 = S.mem[(S.R2 + (0))] or 0
        -- 0x00061f4c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061f50 SW
        S.mem[(S.R2 + (0))] = S.R10
        -- 0x00061f54 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00061f58 JAL
        S.R1 = 0x61f5c
        S.pc = 0x634b0
        return
end
EsoDoom.AotBlockInsnCounts[0x61f48] = 5

EsoDoom.AotBlocks[0x61f5c] = function(S)
        -- 0x00061f5c LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x00061f60 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00061f64 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R20, 16), 0xFFFFFFFF)
        -- 0x00061f68 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x00061f6c BGEU
        if S.R15 >= S.R14 then S.pc = 0x61f84 else S.pc = 0x61f70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61f5c] = 5

EsoDoom.AotBlocks[0x61f70] = function(S)
        -- 0x00061f70 ADD
        S.R13 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00061f74 ADDI
        S.R15 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00061f78 BGEU
        if S.R13 >= S.R14 then S.pc = 0x61f80 else S.pc = 0x61f7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x61f70] = 3

EsoDoom.AotBlocks[0x61f7c] = function(S)
        -- 0x00061f7c BGEU
        if S.R13 >= S.R9 then S.pc = 0x6217c else S.pc = 0x61f80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61f7c] = 1

EsoDoom.AotBlocks[0x61f80] = function(S)
        -- 0x00061f80 ADDI
        S.R21 = BitAnd((S.R21 + (-1)), 0xFFFFFFFF)
        -- 0x00061f84 SUB
        S.R14 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00061f88 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00061f8c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061f90 SW
        S.mem[(S.R2 + (0))] = S.R14
        -- 0x00061f94 JAL
        S.R1 = 0x61f98
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x61f80] = 6

EsoDoom.AotBlocks[0x61f84] = function(S)
        -- 0x00061f84 SUB
        S.R14 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00061f88 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00061f8c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061f90 SW
        S.mem[(S.R2 + (0))] = S.R14
        -- 0x00061f94 JAL
        S.R1 = 0x61f98
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x61f84] = 5

EsoDoom.AotBlocks[0x61f98] = function(S)
        -- 0x00061f98 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061f9c SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x00061fa0 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061fa4 JAL
        S.R1 = 0x61fa8
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x61f98] = 4

EsoDoom.AotBlocks[0x61fa8] = function(S)
        -- 0x00061fa8 LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x00061fac ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061fb0 SW
        S.mem[(S.R2 + (0))] = S.R10
        -- 0x00061fb4 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00061fb8 JAL
        S.R1 = 0x61fbc
        S.pc = 0x634b0
        return
end
EsoDoom.AotBlockInsnCounts[0x61fa8] = 5

EsoDoom.AotBlocks[0x61fbc] = function(S)
        -- 0x00061fbc SLLI
        S.R14 = BitAnd((S.R20 * 65536), 0xFFFFFFFF)
        -- 0x00061fc0 LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x00061fc4 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00061fc8 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00061fcc OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R10), 0xFFFFFFFF)
        -- 0x00061fd0 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x00061fd4 BGEU
        if S.R14 >= S.R15 then S.pc = 0x61fec else S.pc = 0x61fd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61fbc] = 7

EsoDoom.AotBlocks[0x61fd8] = function(S)
        -- 0x00061fd8 ADD
        S.R12 = BitAnd((S.R9 + S.R14), 0xFFFFFFFF)
        -- 0x00061fdc ADDI
        S.R14 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00061fe0 BGEU
        if S.R12 >= S.R15 then S.pc = 0x61fe8 else S.pc = 0x61fe4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61fd8] = 3

EsoDoom.AotBlocks[0x61fe4] = function(S)
        -- 0x00061fe4 BGEU
        if S.R12 >= S.R9 then S.pc = 0x62194 else S.pc = 0x61fe8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61fe4] = 1

EsoDoom.AotBlocks[0x61fe8] = function(S)
        -- 0x00061fe8 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00061fec SLLI
        S.R16 = BitAnd((S.R21 * 65536), 0xFFFFFFFF)
        -- 0x00061ff0 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00061ff4 OR
        S.R16 = BitAnd(EsoDoom.BitOr(S.R16, S.R13), 0xFFFFFFFF)
        -- 0x00061ff8 SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00061ffc ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00062000 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00062004 SW
        S.mem[(S.R2 + (4))] = S.R16
        -- 0x00062008 SW
        S.mem[(S.R2 + (0))] = S.R14
        -- 0x0006200c JAL
        S.R1 = 0x62010
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x61fe8] = 10

EsoDoom.AotBlocks[0x61fec] = function(S)
        -- 0x00061fec SLLI
        S.R16 = BitAnd((S.R21 * 65536), 0xFFFFFFFF)
        -- 0x00061ff0 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00061ff4 OR
        S.R16 = BitAnd(EsoDoom.BitOr(S.R16, S.R13), 0xFFFFFFFF)
        -- 0x00061ff8 SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00061ffc ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00062000 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00062004 SW
        S.mem[(S.R2 + (4))] = S.R16
        -- 0x00062008 SW
        S.mem[(S.R2 + (0))] = S.R14
        -- 0x0006200c JAL
        S.R1 = 0x62010
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x61fec] = 9

EsoDoom.AotBlocks[0x61ffc] = function(S)
        -- 0x00061ffc ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00062000 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00062004 SW
        S.mem[(S.R2 + (4))] = S.R16
        -- 0x00062008 SW
        S.mem[(S.R2 + (0))] = S.R14
        -- 0x0006200c JAL
        S.R1 = 0x62010
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x61ffc] = 5

EsoDoom.AotBlocks[0x62010] = function(S)
        -- 0x00062010 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00062014 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00062018 JAL
        S.R1 = 0x6201c
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x62010] = 3

EsoDoom.AotBlocks[0x6201c] = function(S)
        -- 0x0006201c LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x00062020 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00062024 SW
        S.mem[(S.R2 + (0))] = S.R10
        -- 0x00062028 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0006202c JAL
        S.R1 = 0x62030
        S.pc = 0x634b0
        return
end
EsoDoom.AotBlockInsnCounts[0x6201c] = 5

EsoDoom.AotBlocks[0x62030] = function(S)
        -- 0x00062030 LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x00062034 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00062038 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x0006203c OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R10), 0xFFFFFFFF)
        -- 0x00062040 LW
        S.R16 = S.mem[(S.R2 + (4))] or 0
        -- 0x00062044 BGEU
        if S.R14 >= S.R15 then S.pc = 0x6205c else S.pc = 0x62048 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62030] = 6

EsoDoom.AotBlocks[0x62048] = function(S)
        -- 0x00062048 ADD
        S.R13 = BitAnd((S.R9 + S.R14), 0xFFFFFFFF)
        -- 0x0006204c ADDI
        S.R14 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00062050 BGEU
        if S.R13 >= S.R15 then S.pc = 0x62058 else S.pc = 0x62054 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62048] = 3

EsoDoom.AotBlocks[0x62054] = function(S)
        -- 0x00062054 BGEU
        if S.R13 >= S.R9 then S.pc = 0x62154 else S.pc = 0x62058 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62054] = 1

EsoDoom.AotBlocks[0x62058] = function(S)
        -- 0x00062058 ADDI
        S.R20 = BitAnd((S.R20 + (-1)), 0xFFFFFFFF)
        -- 0x0006205c SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00062060 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00062064 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00062068 SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x0006206c SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00062070 JAL
        S.R1 = 0x62074
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x62058] = 7

EsoDoom.AotBlocks[0x6205c] = function(S)
        -- 0x0006205c SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00062060 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00062064 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00062068 SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x0006206c SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00062070 JAL
        S.R1 = 0x62074
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x6205c] = 6

EsoDoom.AotBlocks[0x62074] = function(S)
        -- 0x00062074 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00062078 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x0006207c JAL
        S.R1 = 0x62080
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x62074] = 3

EsoDoom.AotBlocks[0x62080] = function(S)
        -- 0x00062080 SW
        S.mem[(S.R2 + (0))] = S.R10
        -- 0x00062084 LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x00062088 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0006208c SLLI
        S.R8 = BitAnd((S.R8 * 65536), 0xFFFFFFFF)
        -- 0x00062090 JAL
        S.R1 = 0x62094
        S.pc = 0x634b0
        return
end
EsoDoom.AotBlockInsnCounts[0x62080] = 5

EsoDoom.AotBlocks[0x62094] = function(S)
        -- 0x00062094 LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x00062098 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x0006209c SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x000620a0 OR
        S.R8 = BitAnd(EsoDoom.BitOr(S.R8, S.R10), 0xFFFFFFFF)
        -- 0x000620a4 LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x000620a8 LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x000620ac BGEU
        if S.R8 >= S.R13 then S.pc = 0x620c0 else S.pc = 0x620b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62094] = 7

EsoDoom.AotBlocks[0x620b0] = function(S)
        -- 0x000620b0 ADD
        S.R8 = BitAnd((S.R9 + S.R8), 0xFFFFFFFF)
        -- 0x000620b4 BGEU
        if S.R8 >= S.R13 then S.pc = 0x620bc else S.pc = 0x620b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x620b0] = 2

EsoDoom.AotBlocks[0x620b8] = function(S)
        -- 0x000620b8 BGEU
        if S.R8 >= S.R9 then S.pc = 0x6214c else S.pc = 0x620bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x620b8] = 1

EsoDoom.AotBlocks[0x620bc] = function(S)
        -- 0x000620bc ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x000620c0 SLLI
        S.R13 = BitAnd((S.R20 * 65536), 0xFFFFFFFF)
        -- 0x000620c4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x000620c8 JAL
        S.pc = 0x61c5c
        return
end
EsoDoom.AotBlockInsnCounts[0x620bc] = 4

EsoDoom.AotBlocks[0x620c0] = function(S)
        -- 0x000620c0 SLLI
        S.R13 = BitAnd((S.R20 * 65536), 0xFFFFFFFF)
        -- 0x000620c4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x000620c8 JAL
        S.pc = 0x61c5c
        return
end
EsoDoom.AotBlockInsnCounts[0x620c0] = 3

EsoDoom.AotBlocks[0x620cc] = function(S)
        -- 0x000620cc SLTIU
        S.R11 = (S.R12 < 0x100) and 1 or 0
        -- 0x000620d0 SLTIU
        S.R11 = (S.R11 < 0x1) and 1 or 0
        -- 0x000620d4 SLLI
        S.R11 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x000620d8 JAL
        S.pc = 0x61b50
        return
end
EsoDoom.AotBlockInsnCounts[0x620cc] = 4

EsoDoom.AotBlocks[0x620dc] = function(S)
        -- 0x000620dc ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000620e0 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000620e4 JAL
        S.pc = 0x61ee0
        return
end
EsoDoom.AotBlockInsnCounts[0x620dc] = 3

EsoDoom.AotBlocks[0x620e8] = function(S)
        -- 0x000620e8 SLTIU
        S.R11 = (S.R13 < 0x100) and 1 or 0
        -- 0x000620ec SLTIU
        S.R11 = (S.R11 < 0x1) and 1 or 0
        -- 0x000620f0 SLLI
        S.R11 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x000620f4 JAL
        S.pc = 0x61cb8
        return
end
EsoDoom.AotBlockInsnCounts[0x620e8] = 4

EsoDoom.AotBlocks[0x620f8] = function(S)
        -- 0x000620f8 SLTU
        S.R12 = (S.R14 < S.R12) and 1 or 0
        -- 0x000620fc SLTIU
        S.R12 = (S.R12 < 0x1) and 1 or 0
        -- 0x00062100 SLTU
        S.R13 = (S.R13 < S.R10) and 1 or 0
        -- 0x00062104 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00062108 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x0006210c ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062110 JAL
        S.pc = 0x61c8c
        return
end
EsoDoom.AotBlockInsnCounts[0x620f8] = 7

EsoDoom.AotBlocks[0x62114] = function(S)
        -- 0x00062114 SLLI
        S.R19 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x00062118 SUB
        S.R14 = BitAnd((S.R10 - S.R12), 0xFFFFFFFF)
        -- 0x0006211c SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x00062120 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R19, 16), 0xFFFFFFFF)
        -- 0x00062124 ADDI
        S.R16 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00062128 JAL
        S.pc = 0x61ffc
        return
end
EsoDoom.AotBlockInsnCounts[0x62114] = 6

EsoDoom.AotBlocks[0x6212c] = function(S)
        -- 0x0006212c LUI
        S.R15 = 0x1000000
        -- 0x00062130 BGEU
        if S.R12 >= S.R15 then S.pc = 0x62140 else S.pc = 0x62134 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6212c] = 2

EsoDoom.AotBlocks[0x62134] = function(S)
        -- 0x00062134 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x00062138 ADDI
        S.R11 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0006213c JAL
        S.pc = 0x61ee0
        return
end
EsoDoom.AotBlockInsnCounts[0x62134] = 3

EsoDoom.AotBlocks[0x62140] = function(S)
        -- 0x00062140 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R12, 24), 0xFFFFFFFF)
        -- 0x00062144 ADDI
        S.R11 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x00062148 JAL
        S.pc = 0x61ee0
        return
end
EsoDoom.AotBlockInsnCounts[0x62140] = 3

EsoDoom.AotBlocks[0x6214c] = function(S)
        -- 0x0006214c ADDI
        S.R12 = BitAnd((S.R12 + (-2)), 0xFFFFFFFF)
        -- 0x00062150 JAL
        S.pc = 0x620c0
        return
end
EsoDoom.AotBlockInsnCounts[0x6214c] = 2

EsoDoom.AotBlocks[0x62154] = function(S)
        -- 0x00062154 ADDI
        S.R20 = BitAnd((S.R20 + (-2)), 0xFFFFFFFF)
        -- 0x00062158 ADD
        S.R14 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x0006215c JAL
        S.pc = 0x6205c
        return
end
EsoDoom.AotBlockInsnCounts[0x62154] = 3

EsoDoom.AotBlocks[0x62160] = function(S)
        -- 0x00062160 ADDI
        S.R12 = BitAnd((S.R12 + (-2)), 0xFFFFFFFF)
        -- 0x00062164 JAL
        S.pc = 0x61c50
        return
end
EsoDoom.AotBlockInsnCounts[0x62160] = 2

EsoDoom.AotBlocks[0x62168] = function(S)
        -- 0x00062168 ADDI
        S.R20 = BitAnd((S.R20 + (-2)), 0xFFFFFFFF)
        -- 0x0006216c ADD
        S.R14 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x00062170 JAL
        S.pc = 0x61bf0
        return
end
EsoDoom.AotBlockInsnCounts[0x62168] = 3

EsoDoom.AotBlocks[0x62174] = function(S)
        -- 0x00062174 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00062178 JAL
        S.pc = 0x61e94
        return
end
EsoDoom.AotBlockInsnCounts[0x62174] = 2

EsoDoom.AotBlocks[0x6217c] = function(S)
        -- 0x0006217c ADDI
        S.R21 = BitAnd((S.R21 + (-2)), 0xFFFFFFFF)
        -- 0x00062180 ADD
        S.R15 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x00062184 JAL
        S.pc = 0x61f84
        return
end
EsoDoom.AotBlockInsnCounts[0x6217c] = 3

EsoDoom.AotBlocks[0x62188] = function(S)
        -- 0x00062188 ADDI
        S.R12 = BitAnd((S.R12 + (-2)), 0xFFFFFFFF)
        -- 0x0006218c ADD
        S.R15 = BitAnd((S.R11 + S.R13), 0xFFFFFFFF)
        -- 0x00062190 JAL
        S.pc = 0x61df8
        return
end
EsoDoom.AotBlockInsnCounts[0x62188] = 3

EsoDoom.AotBlocks[0x62194] = function(S)
        -- 0x00062194 ADDI
        S.R13 = BitAnd((S.R13 + (-2)), 0xFFFFFFFF)
        -- 0x00062198 ADD
        S.R14 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x0006219c JAL
        S.pc = 0x61fec
        return
end
EsoDoom.AotBlockInsnCounts[0x62194] = 3

EsoDoom.AotBlocks[0x621a0] = function(S)
        -- 0x000621a0 ADDI
        S.R20 = BitAnd((S.R20 + (-2)), 0xFFFFFFFF)
        -- 0x000621a4 ADD
        S.R15 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x000621a8 JAL
        S.pc = 0x61d88
        return
end
EsoDoom.AotBlockInsnCounts[0x621a0] = 3

EsoDoom.AotBlocks[0x621ac] = function(S)
        -- 0x000621ac ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x000621b0 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x000621b4 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000621b8 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000621bc BNE
        if S.R13 ~= S.R0 then S.pc = 0x6232c else S.pc = 0x621c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x621ac] = 5

EsoDoom.AotBlocks[0x621c0] = function(S)
        -- 0x000621c0 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x000621c4 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x000621c8 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x000621cc SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x000621d0 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x000621d4 ADDI
        S.R9 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000621d8 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000621dc BGEU
        if S.R11 >= S.R12 then S.pc = 0x62584 else S.pc = 0x621e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x621c0] = 8

EsoDoom.AotBlocks[0x621e0] = function(S)
        -- 0x000621e0 LUI
        S.R13 = 0x10000
        -- 0x000621e4 ADDI
        S.R16 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000621e8 BLTU
        if S.R12 < S.R13 then S.pc = 0x62754 else S.pc = 0x621ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x621e0] = 3

EsoDoom.AotBlocks[0x621ec] = function(S)
        -- 0x000621ec LUI
        S.R13 = 0x1000000
        -- 0x000621f0 ADDI
        S.R11 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x000621f4 BGEU
        if S.R12 >= S.R13 then S.pc = 0x621fc else S.pc = 0x621f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x621ec] = 3

EsoDoom.AotBlocks[0x621f8] = function(S)
        -- 0x000621f8 ADDI
        S.R11 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x000621fc SRL
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R12, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x00062200 AUIPC
        S.R13 = 0x484200
        -- 0x00062204 ADDI
        S.R13 = BitAnd((S.R13 + (-1316)), 0xFFFFFFFF)
        -- 0x00062208 ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0006220c LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00062210 ADDI
        S.R10 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00062214 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00062218 SUB
        S.R8 = BitAnd((S.R10 - S.R13), 0xFFFFFFFF)
        -- 0x0006221c BEQ
        if S.R13 == S.R10 then S.pc = 0x62234 else S.pc = 0x62220 end
        return
end
EsoDoom.AotBlockInsnCounts[0x621f8] = 10

EsoDoom.AotBlocks[0x621fc] = function(S)
        -- 0x000621fc SRL
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R12, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x00062200 AUIPC
        S.R13 = 0x484200
        -- 0x00062204 ADDI
        S.R13 = BitAnd((S.R13 + (-1316)), 0xFFFFFFFF)
        -- 0x00062208 ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0006220c LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00062210 ADDI
        S.R10 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00062214 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00062218 SUB
        S.R8 = BitAnd((S.R10 - S.R13), 0xFFFFFFFF)
        -- 0x0006221c BEQ
        if S.R13 == S.R10 then S.pc = 0x62234 else S.pc = 0x62220 end
        return
end
EsoDoom.AotBlockInsnCounts[0x621fc] = 9

EsoDoom.AotBlocks[0x62220] = function(S)
        -- 0x00062220 SLL
        S.R16 = BitAnd((S.R14 * 2^(S.R8 % 0x20)), 0xFFFFFFFF)
        -- 0x00062224 SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R15, S.R13 % 0x20), 0xFFFFFFFF)
        -- 0x00062228 OR
        S.R16 = BitAnd(EsoDoom.BitOr(S.R13, S.R16), 0xFFFFFFFF)
        -- 0x0006222c SLL
        S.R9 = BitAnd((S.R12 * 2^(S.R8 % 0x20)), 0xFFFFFFFF)
        -- 0x00062230 SLL
        S.R18 = BitAnd((S.R15 * 2^(S.R8 % 0x20)), 0xFFFFFFFF)
        -- 0x00062234 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x00062238 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0006223c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00062240 SLLI
        S.R20 = BitAnd((S.R9 * 65536), 0xFFFFFFFF)
        -- 0x00062244 SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x00062248 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R20, 16), 0xFFFFFFFF)
        -- 0x0006224c JAL
        S.R1 = 0x62250
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x62220] = 12

EsoDoom.AotBlocks[0x62234] = function(S)
        -- 0x00062234 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x00062238 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0006223c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00062240 SLLI
        S.R20 = BitAnd((S.R9 * 65536), 0xFFFFFFFF)
        -- 0x00062244 SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x00062248 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R20, 16), 0xFFFFFFFF)
        -- 0x0006224c JAL
        S.R1 = 0x62250
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x62234] = 7

EsoDoom.AotBlocks[0x62250] = function(S)
        -- 0x00062250 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00062254 JAL
        S.R1 = 0x62258
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x62250] = 2

EsoDoom.AotBlocks[0x62258] = function(S)
        -- 0x00062258 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x0006225c LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x00062260 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00062264 JAL
        S.R1 = 0x62268
        S.pc = 0x634b0
        return
end
EsoDoom.AotBlockInsnCounts[0x62258] = 4

EsoDoom.AotBlocks[0x62268] = function(S)
        -- 0x00062268 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x0006226c SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00062270 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R18, 16), 0xFFFFFFFF)
        -- 0x00062274 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x00062278 BGEU
        if S.R15 >= S.R13 then S.pc = 0x6229c else S.pc = 0x6227c end
        return
end
EsoDoom.AotBlockInsnCounts[0x62268] = 5

EsoDoom.AotBlocks[0x6227c] = function(S)
        -- 0x0006227c ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00062280 SLTU
        S.R12 = (S.R15 < S.R9) and 1 or 0
        -- 0x00062284 SLTU
        S.R14 = (S.R15 < S.R13) and 1 or 0
        -- 0x00062288 SLTIU
        S.R12 = (S.R12 < 0x1) and 1 or 0
        -- 0x0006228c AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R12)
        -- 0x00062290 SUB
        S.R14 = BitAnd((S.R0 - S.R14), 0xFFFFFFFF)
        -- 0x00062294 AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R9)
        -- 0x00062298 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0006229c SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x000622a0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000622a4 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000622a8 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x000622ac JAL
        S.R1 = 0x622b0
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x6227c] = 13

EsoDoom.AotBlocks[0x6229c] = function(S)
        -- 0x0006229c SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x000622a0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000622a4 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000622a8 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x000622ac JAL
        S.R1 = 0x622b0
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x6229c] = 5

EsoDoom.AotBlocks[0x622b0] = function(S)
        -- 0x000622b0 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000622b4 JAL
        S.R1 = 0x622b8
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x622b0] = 2

EsoDoom.AotBlocks[0x622b8] = function(S)
        -- 0x000622b8 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x000622bc LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x000622c0 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000622c4 JAL
        S.R1 = 0x622c8
        S.pc = 0x634b0
        return
end
EsoDoom.AotBlockInsnCounts[0x622b8] = 4

EsoDoom.AotBlocks[0x622c8] = function(S)
        -- 0x000622c8 SLLI
        S.R15 = BitAnd((S.R18 * 65536), 0xFFFFFFFF)
        -- 0x000622cc LW
        S.R14 = S.mem[(S.R2 + (4))] or 0
        -- 0x000622d0 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000622d4 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x000622d8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x000622dc BGEU
        if S.R10 >= S.R14 then S.pc = 0x62300 else S.pc = 0x622e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x622c8] = 6

EsoDoom.AotBlocks[0x622e0] = function(S)
        -- 0x000622e0 ADD
        S.R10 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x000622e4 SLTU
        S.R13 = (S.R10 < S.R9) and 1 or 0
        -- 0x000622e8 SLTU
        S.R15 = (S.R10 < S.R14) and 1 or 0
        -- 0x000622ec SLTIU
        S.R13 = (S.R13 < 0x1) and 1 or 0
        -- 0x000622f0 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R13)
        -- 0x000622f4 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x000622f8 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R9)
        -- 0x000622fc ADD
        S.R10 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00062300 SUB
        S.R10 = BitAnd((S.R10 - S.R14), 0xFFFFFFFF)
        -- 0x00062304 SRL
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, S.R8 % 0x20), 0xFFFFFFFF)
        -- 0x00062308 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x0006230c LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00062310 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00062314 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00062318 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x0006231c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062320 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00062324 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00062328 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x622e0] = 19

EsoDoom.AotBlocks[0x62300] = function(S)
        -- 0x00062300 SUB
        S.R10 = BitAnd((S.R10 - S.R14), 0xFFFFFFFF)
        -- 0x00062304 SRL
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, S.R8 % 0x20), 0xFFFFFFFF)
        -- 0x00062308 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x0006230c LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00062310 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00062314 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00062318 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x0006231c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062320 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00062324 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00062328 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62300] = 11

EsoDoom.AotBlocks[0x62320] = function(S)
        -- 0x00062320 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00062324 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00062328 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62320] = 3

EsoDoom.AotBlocks[0x6232c] = function(S)
        -- 0x0006232c ADDI
        S.R6 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00062330 BLTU
        if S.R11 < S.R13 then S.pc = 0x62320 else S.pc = 0x62334 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6232c] = 2

EsoDoom.AotBlocks[0x62334] = function(S)
        -- 0x00062334 ADDI
        S.R17 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00062338 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x0006233c LUI
        S.R11 = 0x10000
        -- 0x00062340 BLTU
        if S.R13 < S.R11 then S.pc = 0x62770 else S.pc = 0x62344 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62334] = 4

EsoDoom.AotBlocks[0x62344] = function(S)
        -- 0x00062344 LUI
        S.R10 = 0x1000000
        -- 0x00062348 ADDI
        S.R11 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x0006234c BGEU
        if S.R13 >= S.R10 then S.pc = 0x62354 else S.pc = 0x62350 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62344] = 3

EsoDoom.AotBlocks[0x62350] = function(S)
        -- 0x00062350 ADDI
        S.R11 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00062354 SRL
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R13, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x00062358 AUIPC
        S.R10 = 0x484358
        -- 0x0006235c ADDI
        S.R10 = BitAnd((S.R10 + (-1660)), 0xFFFFFFFF)
        -- 0x00062360 ADD
        S.R10 = BitAnd((S.R10 + S.R16), 0xFFFFFFFF)
        -- 0x00062364 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R9 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00062368 ADDI
        S.R16 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0006236c ADD
        S.R9 = BitAnd((S.R9 + S.R11), 0xFFFFFFFF)
        -- 0x00062370 BEQ
        if S.R9 == S.R16 then S.pc = 0x62780 else S.pc = 0x62374 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62350] = 9

EsoDoom.AotBlocks[0x62354] = function(S)
        -- 0x00062354 SRL
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R13, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x00062358 AUIPC
        S.R10 = 0x484358
        -- 0x0006235c ADDI
        S.R10 = BitAnd((S.R10 + (-1660)), 0xFFFFFFFF)
        -- 0x00062360 ADD
        S.R10 = BitAnd((S.R10 + S.R16), 0xFFFFFFFF)
        -- 0x00062364 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R9 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00062368 ADDI
        S.R16 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0006236c ADD
        S.R9 = BitAnd((S.R9 + S.R11), 0xFFFFFFFF)
        -- 0x00062370 BEQ
        if S.R9 == S.R16 then S.pc = 0x62780 else S.pc = 0x62374 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62354] = 8

EsoDoom.AotBlocks[0x62374] = function(S)
        -- 0x00062374 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x00062378 SUB
        S.R8 = BitAnd((S.R16 - S.R9), 0xFFFFFFFF)
        -- 0x0006237c SRL
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R12, S.R9 % 0x20), 0xFFFFFFFF)
        -- 0x00062380 SLL
        S.R13 = BitAnd((S.R13 * 2^(S.R8 % 0x20)), 0xFFFFFFFF)
        -- 0x00062384 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x00062388 OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R6, S.R13), 0xFFFFFFFF)
        -- 0x0006238c SRL
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, S.R9 % 0x20), 0xFFFFFFFF)
        -- 0x00062390 SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R14, S.R9 % 0x20), 0xFFFFFFFF)
        -- 0x00062394 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x00062398 SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R8 % 0x20)), 0xFFFFFFFF)
        -- 0x0006239c SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R18, 16), 0xFFFFFFFF)
        -- 0x000623a0 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x000623a4 SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x000623a8 OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R10, S.R14), 0xFFFFFFFF)
        -- 0x000623ac ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000623b0 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000623b4 SLLI
        S.R21 = BitAnd((S.R18 * 65536), 0xFFFFFFFF)
        -- 0x000623b8 SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x000623bc SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x000623c0 SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x000623c4 SW
        S.mem[(S.R2 + (24))] = S.R24
        -- 0x000623c8 SLL
        S.R23 = BitAnd((S.R12 * 2^(S.R8 % 0x20)), 0xFFFFFFFF)
        -- 0x000623cc SLL
        S.R24 = BitAnd((S.R15 * 2^(S.R8 % 0x20)), 0xFFFFFFFF)
        -- 0x000623d0 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R21, 16), 0xFFFFFFFF)
        -- 0x000623d4 JAL
        S.R1 = 0x623d8
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x62374] = 25

EsoDoom.AotBlocks[0x623d0] = function(S)
        -- 0x000623d0 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R21, 16), 0xFFFFFFFF)
        -- 0x000623d4 JAL
        S.R1 = 0x623d8
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x623d0] = 2

EsoDoom.AotBlocks[0x623d8] = function(S)
        -- 0x000623d8 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000623dc ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000623e0 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000623e4 JAL
        S.R1 = 0x623e8
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x623d8] = 4

EsoDoom.AotBlocks[0x623e8] = function(S)
        -- 0x000623e8 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x000623ec ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000623f0 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x000623f4 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000623f8 JAL
        S.R1 = 0x623fc
        S.pc = 0x634b0
        return
end
EsoDoom.AotBlockInsnCounts[0x623e8] = 5

EsoDoom.AotBlocks[0x623fc] = function(S)
        -- 0x000623fc LW
        S.R14 = S.mem[(S.R2 + (4))] or 0
        -- 0x00062400 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00062404 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R20, 16), 0xFFFFFFFF)
        -- 0x00062408 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x0006240c BGEU
        if S.R15 >= S.R14 then S.pc = 0x62424 else S.pc = 0x62410 end
        return
end
EsoDoom.AotBlockInsnCounts[0x623fc] = 5

EsoDoom.AotBlocks[0x62410] = function(S)
        -- 0x00062410 ADD
        S.R13 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x00062414 ADDI
        S.R15 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00062418 BGEU
        if S.R13 >= S.R14 then S.pc = 0x62420 else S.pc = 0x6241c end
        return
end
EsoDoom.AotBlockInsnCounts[0x62410] = 3

EsoDoom.AotBlocks[0x6241c] = function(S)
        -- 0x0006241c BGEU
        if S.R13 >= S.R18 then S.pc = 0x627ec else S.pc = 0x62420 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6241c] = 1

EsoDoom.AotBlocks[0x62420] = function(S)
        -- 0x00062420 ADDI
        S.R22 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x00062424 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00062428 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0006242c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00062430 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00062434 JAL
        S.R1 = 0x62438
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x62420] = 6

EsoDoom.AotBlocks[0x62424] = function(S)
        -- 0x00062424 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00062428 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0006242c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00062430 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00062434 JAL
        S.R1 = 0x62438
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x62424] = 5

EsoDoom.AotBlocks[0x62438] = function(S)
        -- 0x00062438 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0006243c SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00062440 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00062444 JAL
        S.R1 = 0x62448
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x62438] = 4

EsoDoom.AotBlocks[0x62448] = function(S)
        -- 0x00062448 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x0006244c LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00062450 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00062454 JAL
        S.R1 = 0x62458
        S.pc = 0x634b0
        return
end
EsoDoom.AotBlockInsnCounts[0x62448] = 4

EsoDoom.AotBlocks[0x62458] = function(S)
        -- 0x00062458 SLLI
        S.R15 = BitAnd((S.R20 * 65536), 0xFFFFFFFF)
        -- 0x0006245c LW
        S.R17 = S.mem[(S.R2 + (4))] or 0
        -- 0x00062460 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00062464 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00062468 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x0006246c LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00062470 BGEU
        if S.R15 >= S.R17 then S.pc = 0x62488 else S.pc = 0x62474 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62458] = 7

EsoDoom.AotBlocks[0x62474] = function(S)
        -- 0x00062474 ADD
        S.R12 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x00062478 ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0006247c BGEU
        if S.R12 >= S.R17 then S.pc = 0x62484 else S.pc = 0x62480 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62474] = 3

EsoDoom.AotBlocks[0x62480] = function(S)
        -- 0x00062480 BGEU
        if S.R12 >= S.R18 then S.pc = 0x627e0 else S.pc = 0x62484 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62480] = 1

EsoDoom.AotBlocks[0x62484] = function(S)
        -- 0x00062484 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00062488 SUB
        S.R17 = BitAnd((S.R15 - S.R17), 0xFFFFFFFF)
        -- 0x0006248c SLLI
        S.R15 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00062490 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00062494 SLLI
        S.R14 = BitAnd((S.R22 * 65536), 0xFFFFFFFF)
        -- 0x00062498 SLLI
        S.R11 = BitAnd((S.R23 * 65536), 0xFFFFFFFF)
        -- 0x0006249c OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x000624a0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000624a4 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x000624a8 JAL
        S.R1 = 0x624ac
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x62484] = 10

EsoDoom.AotBlocks[0x62488] = function(S)
        -- 0x00062488 SUB
        S.R17 = BitAnd((S.R15 - S.R17), 0xFFFFFFFF)
        -- 0x0006248c SLLI
        S.R15 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00062490 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00062494 SLLI
        S.R14 = BitAnd((S.R22 * 65536), 0xFFFFFFFF)
        -- 0x00062498 SLLI
        S.R11 = BitAnd((S.R23 * 65536), 0xFFFFFFFF)
        -- 0x0006249c OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x000624a0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000624a4 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x000624a8 JAL
        S.R1 = 0x624ac
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x62488] = 9

EsoDoom.AotBlocks[0x624ac] = function(S)
        -- 0x000624ac ADDI
        S.R28 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000624b0 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R23, 16), 0xFFFFFFFF)
        -- 0x000624b4 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000624b8 JAL
        S.R1 = 0x624bc
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x624ac] = 4

EsoDoom.AotBlocks[0x624bc] = function(S)
        -- 0x000624bc SLLI
        S.R11 = BitAnd((S.R23 * 65536), 0xFFFFFFFF)
        -- 0x000624c0 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000624c4 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x000624c8 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x000624cc JAL
        S.R1 = 0x624d0
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x624bc] = 5

EsoDoom.AotBlocks[0x624d0] = function(S)
        -- 0x000624d0 ADDI
        S.R30 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000624d4 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R23, 16), 0xFFFFFFFF)
        -- 0x000624d8 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x000624dc JAL
        S.R1 = 0x624e0
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x624d0] = 4

EsoDoom.AotBlocks[0x624e0] = function(S)
        -- 0x000624e0 ADD
        S.R15 = BitAnd((S.R15 + S.R30), 0xFFFFFFFF)
        -- 0x000624e4 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R28, 16), 0xFFFFFFFF)
        -- 0x000624e8 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000624ec BGEU
        if S.R15 >= S.R30 then S.pc = 0x624f8 else S.pc = 0x624f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x624e0] = 4

EsoDoom.AotBlocks[0x624f0] = function(S)
        -- 0x000624f0 LUI
        S.R14 = 0x10000
        -- 0x000624f4 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x000624f8 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000624fc SLLI
        S.R28 = BitAnd((S.R28 * 65536), 0xFFFFFFFF)
        -- 0x00062500 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R28, 16), 0xFFFFFFFF)
        -- 0x00062504 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00062508 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0006250c ADD
        S.R15 = BitAnd((S.R15 + S.R28), 0xFFFFFFFF)
        -- 0x00062510 BLTU
        if S.R17 < S.R14 then S.pc = 0x62520 else S.pc = 0x62514 end
        return
end
EsoDoom.AotBlockInsnCounts[0x624f0] = 9

EsoDoom.AotBlocks[0x624f8] = function(S)
        -- 0x000624f8 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000624fc SLLI
        S.R28 = BitAnd((S.R28 * 65536), 0xFFFFFFFF)
        -- 0x00062500 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R28, 16), 0xFFFFFFFF)
        -- 0x00062504 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00062508 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0006250c ADD
        S.R15 = BitAnd((S.R15 + S.R28), 0xFFFFFFFF)
        -- 0x00062510 BLTU
        if S.R17 < S.R14 then S.pc = 0x62520 else S.pc = 0x62514 end
        return
end
EsoDoom.AotBlockInsnCounts[0x624f8] = 7

EsoDoom.AotBlocks[0x62514] = function(S)
        -- 0x00062514 SUB
        S.R11 = BitAnd((S.R17 - S.R14), 0xFFFFFFFF)
        -- 0x00062518 BNE
        if S.R17 ~= S.R14 then S.pc = 0x62538 else S.pc = 0x6251c end
        return
end
EsoDoom.AotBlockInsnCounts[0x62514] = 2

EsoDoom.AotBlocks[0x6251c] = function(S)
        -- 0x0006251c BGEU
        if S.R24 >= S.R15 then S.pc = 0x62538 else S.pc = 0x62520 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6251c] = 1

EsoDoom.AotBlocks[0x62520] = function(S)
        -- 0x00062520 SUB
        S.R12 = BitAnd((S.R15 - S.R23), 0xFFFFFFFF)
        -- 0x00062524 SLTU
        S.R15 = (S.R15 < S.R12) and 1 or 0
        -- 0x00062528 ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x0006252c SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00062530 SUB
        S.R11 = BitAnd((S.R17 - S.R14), 0xFFFFFFFF)
        -- 0x00062534 ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00062538 SUB
        S.R15 = BitAnd((S.R24 - S.R15), 0xFFFFFFFF)
        -- 0x0006253c SLTU
        S.R18 = (S.R24 < S.R15) and 1 or 0
        -- 0x00062540 SUB
        S.R11 = BitAnd((S.R11 - S.R18), 0xFFFFFFFF)
        -- 0x00062544 SLL
        S.R9 = BitAnd((S.R11 * 2^(S.R9 % 0x20)), 0xFFFFFFFF)
        -- 0x00062548 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0006254c SRL
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, S.R8 % 0x20), 0xFFFFFFFF)
        -- 0x00062550 SRL
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, S.R8 % 0x20), 0xFFFFFFFF)
        -- 0x00062554 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00062558 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x0006255c LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00062560 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00062564 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00062568 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x0006256c LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00062570 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x00062574 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R9, S.R15), 0xFFFFFFFF)
        -- 0x00062578 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x0006257c ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00062580 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62520] = 25

EsoDoom.AotBlocks[0x62538] = function(S)
        -- 0x00062538 SUB
        S.R15 = BitAnd((S.R24 - S.R15), 0xFFFFFFFF)
        -- 0x0006253c SLTU
        S.R18 = (S.R24 < S.R15) and 1 or 0
        -- 0x00062540 SUB
        S.R11 = BitAnd((S.R11 - S.R18), 0xFFFFFFFF)
        -- 0x00062544 SLL
        S.R9 = BitAnd((S.R11 * 2^(S.R9 % 0x20)), 0xFFFFFFFF)
        -- 0x00062548 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0006254c SRL
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, S.R8 % 0x20), 0xFFFFFFFF)
        -- 0x00062550 SRL
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, S.R8 % 0x20), 0xFFFFFFFF)
        -- 0x00062554 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00062558 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x0006255c LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00062560 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00062564 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00062568 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x0006256c LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00062570 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x00062574 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R9, S.R15), 0xFFFFFFFF)
        -- 0x00062578 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x0006257c ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00062580 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62538] = 19

EsoDoom.AotBlocks[0x62584] = function(S)
        -- 0x00062584 BEQ
        if S.R12 == S.R0 then S.pc = 0x62764 else S.pc = 0x62588 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62584] = 1

EsoDoom.AotBlocks[0x62588] = function(S)
        -- 0x00062588 LUI
        S.R13 = 0x10000
        -- 0x0006258c BGEU
        if S.R12 >= S.R13 then S.pc = 0x627ac else S.pc = 0x62590 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62588] = 2

EsoDoom.AotBlocks[0x62590] = function(S)
        -- 0x00062590 SLTIU
        S.R11 = (S.R12 < 0x100) and 1 or 0
        -- 0x00062594 SLTIU
        S.R11 = (S.R11 < 0x1) and 1 or 0
        -- 0x00062598 SLLI
        S.R11 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x0006259c SRL
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R12, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x000625a0 AUIPC
        S.R13 = 0x4835a0
        -- 0x000625a4 ADDI
        S.R13 = BitAnd((S.R13 + (1852)), 0xFFFFFFFF)
        -- 0x000625a8 ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x000625ac LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000625b0 ADDI
        S.R10 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x000625b4 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x000625b8 SUB
        S.R8 = BitAnd((S.R10 - S.R13), 0xFFFFFFFF)
        -- 0x000625bc BEQ
        if S.R13 == S.R10 then S.pc = 0x62798 else S.pc = 0x625c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62590] = 12

EsoDoom.AotBlocks[0x625a0] = function(S)
        -- 0x000625a0 AUIPC
        S.R13 = 0x4835a0
        -- 0x000625a4 ADDI
        S.R13 = BitAnd((S.R13 + (1852)), 0xFFFFFFFF)
        -- 0x000625a8 ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x000625ac LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000625b0 ADDI
        S.R10 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x000625b4 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x000625b8 SUB
        S.R8 = BitAnd((S.R10 - S.R13), 0xFFFFFFFF)
        -- 0x000625bc BEQ
        if S.R13 == S.R10 then S.pc = 0x62798 else S.pc = 0x625c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x625a0] = 8

EsoDoom.AotBlocks[0x625c0] = function(S)
        -- 0x000625c0 SLL
        S.R9 = BitAnd((S.R12 * 2^(S.R8 % 0x20)), 0xFFFFFFFF)
        -- 0x000625c4 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x000625c8 SRL
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R14, S.R13 % 0x20), 0xFFFFFFFF)
        -- 0x000625cc ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000625d0 SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R15, S.R13 % 0x20), 0xFFFFFFFF)
        -- 0x000625d4 SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R8 % 0x20)), 0xFFFFFFFF)
        -- 0x000625d8 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000625dc SLLI
        S.R20 = BitAnd((S.R9 * 65536), 0xFFFFFFFF)
        -- 0x000625e0 SLL
        S.R18 = BitAnd((S.R15 * 2^(S.R8 % 0x20)), 0xFFFFFFFF)
        -- 0x000625e4 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x000625e8 SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x000625ec SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R20, 16), 0xFFFFFFFF)
        -- 0x000625f0 OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R13, S.R14), 0xFFFFFFFF)
        -- 0x000625f4 JAL
        S.R1 = 0x625f8
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x625c0] = 14

EsoDoom.AotBlocks[0x625f8] = function(S)
        -- 0x000625f8 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000625fc JAL
        S.R1 = 0x62600
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x625f8] = 2

EsoDoom.AotBlocks[0x62600] = function(S)
        -- 0x00062600 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x00062604 LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x00062608 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0006260c JAL
        S.R1 = 0x62610
        S.pc = 0x634b0
        return
end
EsoDoom.AotBlockInsnCounts[0x62600] = 4

EsoDoom.AotBlocks[0x62610] = function(S)
        -- 0x00062610 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x00062614 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00062618 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R21, 16), 0xFFFFFFFF)
        -- 0x0006261c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x00062620 BGEU
        if S.R15 >= S.R13 then S.pc = 0x62644 else S.pc = 0x62624 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62610] = 5

EsoDoom.AotBlocks[0x62624] = function(S)
        -- 0x00062624 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00062628 SLTU
        S.R12 = (S.R15 < S.R9) and 1 or 0
        -- 0x0006262c SLTU
        S.R14 = (S.R15 < S.R13) and 1 or 0
        -- 0x00062630 SLTIU
        S.R12 = (S.R12 < 0x1) and 1 or 0
        -- 0x00062634 AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R12)
        -- 0x00062638 SUB
        S.R14 = BitAnd((S.R0 - S.R14), 0xFFFFFFFF)
        -- 0x0006263c AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R9)
        -- 0x00062640 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00062644 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00062648 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0006264c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00062650 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00062654 JAL
        S.R1 = 0x62658
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x62624] = 13

EsoDoom.AotBlocks[0x62644] = function(S)
        -- 0x00062644 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00062648 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0006264c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00062650 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00062654 JAL
        S.R1 = 0x62658
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x62644] = 5

EsoDoom.AotBlocks[0x62658] = function(S)
        -- 0x00062658 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0006265c JAL
        S.R1 = 0x62660
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x62658] = 2

EsoDoom.AotBlocks[0x62660] = function(S)
        -- 0x00062660 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x00062664 LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x00062668 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0006266c JAL
        S.R1 = 0x62670
        S.pc = 0x634b0
        return
end
EsoDoom.AotBlockInsnCounts[0x62660] = 4

EsoDoom.AotBlocks[0x62670] = function(S)
        -- 0x00062670 SLLI
        S.R15 = BitAnd((S.R21 * 65536), 0xFFFFFFFF)
        -- 0x00062674 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x00062678 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0006267c SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00062680 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x00062684 BGEU
        if S.R15 >= S.R13 then S.pc = 0x626a8 else S.pc = 0x62688 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62670] = 6

EsoDoom.AotBlocks[0x62688] = function(S)
        -- 0x00062688 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x0006268c SLTU
        S.R12 = (S.R15 < S.R9) and 1 or 0
        -- 0x00062690 SLTU
        S.R14 = (S.R15 < S.R13) and 1 or 0
        -- 0x00062694 SLTIU
        S.R12 = (S.R12 < 0x1) and 1 or 0
        -- 0x00062698 AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R12)
        -- 0x0006269c SUB
        S.R14 = BitAnd((S.R0 - S.R14), 0xFFFFFFFF)
        -- 0x000626a0 AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R9)
        -- 0x000626a4 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000626a8 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x000626ac SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x000626b0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000626b4 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000626b8 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x000626bc JAL
        S.R1 = 0x626c0
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x62688] = 14

EsoDoom.AotBlocks[0x626a8] = function(S)
        -- 0x000626a8 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x000626ac SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x000626b0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000626b4 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000626b8 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x000626bc JAL
        S.R1 = 0x626c0
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x626a8] = 6

EsoDoom.AotBlocks[0x626b0] = function(S)
        -- 0x000626b0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000626b4 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000626b8 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x000626bc JAL
        S.R1 = 0x626c0
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x626b0] = 4

EsoDoom.AotBlocks[0x626c0] = function(S)
        -- 0x000626c0 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000626c4 JAL
        S.R1 = 0x626c8
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x626c0] = 2

EsoDoom.AotBlocks[0x626c8] = function(S)
        -- 0x000626c8 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x000626cc LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x000626d0 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000626d4 JAL
        S.R1 = 0x626d8
        S.pc = 0x634b0
        return
end
EsoDoom.AotBlockInsnCounts[0x626c8] = 4

EsoDoom.AotBlocks[0x626d8] = function(S)
        -- 0x000626d8 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x000626dc SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x000626e0 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R18, 16), 0xFFFFFFFF)
        -- 0x000626e4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x000626e8 BGEU
        if S.R15 >= S.R13 then S.pc = 0x6270c else S.pc = 0x626ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x626d8] = 5

EsoDoom.AotBlocks[0x626ec] = function(S)
        -- 0x000626ec ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x000626f0 SLTU
        S.R12 = (S.R15 < S.R9) and 1 or 0
        -- 0x000626f4 SLTU
        S.R14 = (S.R15 < S.R13) and 1 or 0
        -- 0x000626f8 SLTIU
        S.R12 = (S.R12 < 0x1) and 1 or 0
        -- 0x000626fc AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R12)
        -- 0x00062700 SUB
        S.R14 = BitAnd((S.R0 - S.R14), 0xFFFFFFFF)
        -- 0x00062704 AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R9)
        -- 0x00062708 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0006270c SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00062710 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00062714 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00062718 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x0006271c JAL
        S.R1 = 0x62720
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x626ec] = 13

EsoDoom.AotBlocks[0x6270c] = function(S)
        -- 0x0006270c SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00062710 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00062714 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00062718 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x0006271c JAL
        S.R1 = 0x62720
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x6270c] = 5

EsoDoom.AotBlocks[0x62720] = function(S)
        -- 0x00062720 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00062724 JAL
        S.R1 = 0x62728
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x62720] = 2

EsoDoom.AotBlocks[0x62728] = function(S)
        -- 0x00062728 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x0006272c LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x00062730 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00062734 SLLI
        S.R18 = BitAnd((S.R18 * 65536), 0xFFFFFFFF)
        -- 0x00062738 JAL
        S.R1 = 0x6273c
        S.pc = 0x634b0
        return
end
EsoDoom.AotBlockInsnCounts[0x62728] = 5

EsoDoom.AotBlocks[0x6273c] = function(S)
        -- 0x0006273c LW
        S.R14 = S.mem[(S.R2 + (4))] or 0
        -- 0x00062740 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R18, 16), 0xFFFFFFFF)
        -- 0x00062744 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00062748 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R18, S.R10), 0xFFFFFFFF)
        -- 0x0006274c BGEU
        if S.R10 >= S.R14 then S.pc = 0x62300 else S.pc = 0x62750 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6273c] = 5

EsoDoom.AotBlocks[0x62750] = function(S)
        -- 0x00062750 JAL
        S.pc = 0x622e0
        return
end
EsoDoom.AotBlockInsnCounts[0x62750] = 1

EsoDoom.AotBlocks[0x62754] = function(S)
        -- 0x00062754 SLTIU
        S.R11 = (S.R12 < 0x100) and 1 or 0
        -- 0x00062758 SLTIU
        S.R11 = (S.R11 < 0x1) and 1 or 0
        -- 0x0006275c SLLI
        S.R11 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x00062760 JAL
        S.pc = 0x621fc
        return
end
EsoDoom.AotBlockInsnCounts[0x62754] = 4

EsoDoom.AotBlocks[0x62764] = function(S)
        -- 0x00062764 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062768 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0006276c JAL
        S.pc = 0x625a0
        return
end
EsoDoom.AotBlockInsnCounts[0x62764] = 3

EsoDoom.AotBlocks[0x62770] = function(S)
        -- 0x00062770 SLTIU
        S.R11 = (S.R13 < 0x100) and 1 or 0
        -- 0x00062774 SLTIU
        S.R11 = (S.R11 < 0x1) and 1 or 0
        -- 0x00062778 SLLI
        S.R11 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x0006277c JAL
        S.pc = 0x62354
        return
end
EsoDoom.AotBlockInsnCounts[0x62770] = 4

EsoDoom.AotBlocks[0x62780] = function(S)
        -- 0x00062780 BLTU
        if S.R13 < S.R14 then S.pc = 0x627cc else S.pc = 0x62784 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62780] = 1

EsoDoom.AotBlocks[0x62784] = function(S)
        -- 0x00062784 BGEU
        if S.R15 >= S.R12 then S.pc = 0x627cc else S.pc = 0x62788 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62784] = 1

EsoDoom.AotBlocks[0x62788] = function(S)
        -- 0x00062788 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x0006278c ADDI
        S.R10 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x00062790 ADDI
        S.R11 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00062794 JAL
        S.pc = 0x62320
        return
end
EsoDoom.AotBlockInsnCounts[0x62788] = 4

EsoDoom.AotBlocks[0x62798] = function(S)
        -- 0x00062798 SLLI
        S.R20 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x0006279c SUB
        S.R15 = BitAnd((S.R14 - S.R12), 0xFFFFFFFF)
        -- 0x000627a0 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x000627a4 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R20, 16), 0xFFFFFFFF)
        -- 0x000627a8 JAL
        S.pc = 0x626b0
        return
end
EsoDoom.AotBlockInsnCounts[0x62798] = 5

EsoDoom.AotBlocks[0x627ac] = function(S)
        -- 0x000627ac LUI
        S.R13 = 0x1000000
        -- 0x000627b0 BGEU
        if S.R12 >= S.R13 then S.pc = 0x627c0 else S.pc = 0x627b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x627ac] = 2

EsoDoom.AotBlocks[0x627b4] = function(S)
        -- 0x000627b4 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x000627b8 ADDI
        S.R11 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x000627bc JAL
        S.pc = 0x625a0
        return
end
EsoDoom.AotBlockInsnCounts[0x627b4] = 3

EsoDoom.AotBlocks[0x627c0] = function(S)
        -- 0x000627c0 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R12, 24), 0xFFFFFFFF)
        -- 0x000627c4 ADDI
        S.R11 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x000627c8 JAL
        S.pc = 0x625a0
        return
end
EsoDoom.AotBlockInsnCounts[0x627c0] = 3

EsoDoom.AotBlocks[0x627cc] = function(S)
        -- 0x000627cc SUB
        S.R6 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x000627d0 SLTU
        S.R17 = (S.R15 < S.R6) and 1 or 0
        -- 0x000627d4 SUB
        S.R13 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x000627d8 SUB
        S.R17 = BitAnd((S.R13 - S.R17), 0xFFFFFFFF)
        -- 0x000627dc JAL
        S.pc = 0x62788
        return
end
EsoDoom.AotBlockInsnCounts[0x627cc] = 5

EsoDoom.AotBlocks[0x627e0] = function(S)
        -- 0x000627e0 ADDI
        S.R13 = BitAnd((S.R13 + (-2)), 0xFFFFFFFF)
        -- 0x000627e4 ADD
        S.R15 = BitAnd((S.R12 + S.R18), 0xFFFFFFFF)
        -- 0x000627e8 JAL
        S.pc = 0x62488
        return
end
EsoDoom.AotBlockInsnCounts[0x627e0] = 3

EsoDoom.AotBlocks[0x627ec] = function(S)
        -- 0x000627ec ADDI
        S.R22 = BitAnd((S.R22 + (-2)), 0xFFFFFFFF)
        -- 0x000627f0 ADD
        S.R15 = BitAnd((S.R13 + S.R18), 0xFFFFFFFF)
        -- 0x000627f4 JAL
        S.pc = 0x62424
        return
end
EsoDoom.AotBlockInsnCounts[0x627ec] = 3

EsoDoom.AotBlocks[0x627f8] = function(S)
        -- 0x000627f8 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x000627fc FSD
        S.fpu.fsd(10, S.R2 + (8))
        -- 0x00062800 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x00062804 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x00062808 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0006280c LW
        S.R9 = S.mem[(S.R2 + (12))] or 0
        -- 0x00062810 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x00062814 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00062818 CSRRS
        do local csr = S.bootState.CPU:ReadCSR(2)
          S.bootState.CPU:WriteCSR(2, EsoDoom.BitOr(csr, S.R0))
          S.R15 = csr
        end
        -- 0x0006281c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R9, 20), 0xFFFFFFFF)
        -- 0x00062820 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x7ff)
        -- 0x00062824 SLLI
        S.R14 = BitAnd((S.R9 * 4096), 0xFFFFFFFF)
        -- 0x00062828 ADDI
        S.R10 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0006282c SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 12), 0xFFFFFFFF)
        -- 0x00062830 SW
        S.mem[(S.R2 + (48))] = S.R8
        -- 0x00062834 SW
        S.mem[(S.R2 + (60))] = S.R0
        -- 0x00062838 SW
        S.mem[(S.R2 + (56))] = S.R0
        -- 0x0006283c ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0x7fe)
        -- 0x00062840 SW
        S.mem[(S.R2 + (52))] = S.R14
        -- 0x00062844 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R9, 31), 0xFFFFFFFF)
        -- 0x00062848 BEQ
        if S.R10 == S.R0 then S.pc = 0x628b8 else S.pc = 0x6284c end
        return
end
EsoDoom.AotBlockInsnCounts[0x627f8] = 21

EsoDoom.AotBlocks[0x6284c] = function(S)
        -- 0x0006284c LUI
        S.R10 = 0x4000
        -- 0x00062850 ADDI
        S.R10 = BitAnd((S.R10 + (-1024)), 0xFFFFFFFF)
        -- 0x00062854 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00062858 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R8, 4), 0xFFFFFFFF)
        -- 0x0006285c SLLI
        S.R10 = BitAnd((S.R14 * 268435456), 0xFFFFFFFF)
        -- 0x00062860 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R13), 0xFFFFFFFF)
        -- 0x00062864 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 4), 0xFFFFFFFF)
        -- 0x00062868 SLLI
        S.R12 = BitAnd((S.R8 * 268435456), 0xFFFFFFFF)
        -- 0x0006286c ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062870 SH
        do local a = S.R2 + (44)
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
        -- 0x00062874 SLLI
        S.R15 = BitAnd((S.R15 * 131072), 0xFFFFFFFF)
        -- 0x00062878 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x0006287c SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00062880 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00062884 SLLI
        S.R13 = BitAnd((S.R17 * 2147483648), 0xFFFFFFFF)
        -- 0x00062888 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x0006288c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00062890 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00062894 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x00062898 SW
        S.mem[(S.R11 + (8))] = S.R10
        -- 0x0006289c SW
        S.mem[(S.R11 + (0))] = S.R16
        -- 0x000628a0 SW
        S.mem[(S.R11 + (4))] = S.R12
        -- 0x000628a4 SW
        S.mem[(S.R11 + (12))] = S.R15
        -- 0x000628a8 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x000628ac ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000628b0 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x000628b4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6284c] = 27

EsoDoom.AotBlocks[0x62870] = function(S)
        -- 0x00062870 SH
        do local a = S.R2 + (44)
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
        -- 0x00062874 SLLI
        S.R15 = BitAnd((S.R15 * 131072), 0xFFFFFFFF)
        -- 0x00062878 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x0006287c SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00062880 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00062884 SLLI
        S.R13 = BitAnd((S.R17 * 2147483648), 0xFFFFFFFF)
        -- 0x00062888 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x0006288c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00062890 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00062894 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x00062898 SW
        S.mem[(S.R11 + (8))] = S.R10
        -- 0x0006289c SW
        S.mem[(S.R11 + (0))] = S.R16
        -- 0x000628a0 SW
        S.mem[(S.R11 + (4))] = S.R12
        -- 0x000628a4 SW
        S.mem[(S.R11 + (12))] = S.R15
        -- 0x000628a8 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x000628ac ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000628b0 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x000628b4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62870] = 18

EsoDoom.AotBlocks[0x62890] = function(S)
        -- 0x00062890 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00062894 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x00062898 SW
        S.mem[(S.R11 + (8))] = S.R10
        -- 0x0006289c SW
        S.mem[(S.R11 + (0))] = S.R16
        -- 0x000628a0 SW
        S.mem[(S.R11 + (4))] = S.R12
        -- 0x000628a4 SW
        S.mem[(S.R11 + (12))] = S.R15
        -- 0x000628a8 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x000628ac ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000628b0 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x000628b4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62890] = 10

EsoDoom.AotBlocks[0x628b8] = function(S)
        -- 0x000628b8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R14, S.R8), 0xFFFFFFFF)
        -- 0x000628bc BNE
        if S.R15 ~= S.R0 then S.pc = 0x62940 else S.pc = 0x628c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x628b8] = 2

EsoDoom.AotBlocks[0x628c0] = function(S)
        -- 0x000628c0 BEQ
        if S.R10 == S.R0 then S.pc = 0x62994 else S.pc = 0x628c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x628c0] = 1

EsoDoom.AotBlocks[0x628c4] = function(S)
        -- 0x000628c4 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x000628c8 SW
        S.mem[(S.R2 + (28))] = S.R9
        -- 0x000628cc SW
        S.mem[(S.R2 + (20))] = S.R11
        -- 0x000628d0 SW
        S.mem[(S.R2 + (8))] = S.R17
        -- 0x000628d4 BEQ
        if S.R14 == S.R0 then S.pc = 0x629c0 else S.pc = 0x628d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x628c4] = 5

EsoDoom.AotBlocks[0x628d8] = function(S)
        -- 0x000628d8 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000628dc JAL
        S.R1 = 0x628e0
        S.pc = 0x63514
        return
end
EsoDoom.AotBlockInsnCounts[0x628d8] = 2

EsoDoom.AotBlocks[0x628e0] = function(S)
        -- 0x000628e0 ADDI
        S.R6 = BitAnd((S.R10 + (49)), 0xFFFFFFFF)
        -- 0x000628e4 ANDI
        S.R28 = EsoDoom.BitAnd(S.R6, 0x1f)
        -- 0x000628e8 LW
        S.R17 = S.mem[(S.R2 + (8))] or 0
        -- 0x000628ec LW
        S.R11 = S.mem[(S.R2 + (20))] or 0
        -- 0x000628f0 SRAI
        S.R6 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R6, 5), 0xFFFFFFFF)
        -- 0x000628f4 BEQ
        if S.R28 == S.R0 then S.pc = 0x62a84 else S.pc = 0x628f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x628e0] = 6

EsoDoom.AotBlocks[0x628f8] = function(S)
        -- 0x000628f8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000628fc ADDI
        S.R5 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00062900 SLLI
        S.R30 = BitAnd((S.R6 * 4), 0xFFFFFFFF)
        -- 0x00062904 ADDI
        S.R15 = BitAnd((S.R2 + (60)), 0xFFFFFFFF)
        -- 0x00062908 SUB
        S.R5 = BitAnd((S.R5 - S.R28), 0xFFFFFFFF)
        -- 0x0006290c SUB
        S.R15 = BitAnd((S.R15 - S.R30), 0xFFFFFFFF)
        -- 0x00062910 ADDI
        S.R16 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00062914 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00062918 LW
        S.R29 = S.mem[(S.R15 + (-4))] or 0
        -- 0x0006291c ADD
        S.R31 = BitAnd((S.R15 + S.R30), 0xFFFFFFFF)
        -- 0x00062920 SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R28 % 0x20)), 0xFFFFFFFF)
        -- 0x00062924 SRL
        S.R29 = BitAnd(EsoDoom.BitRShift(S.R29, S.R5 % 0x20), 0xFFFFFFFF)
        -- 0x00062928 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R29), 0xFFFFFFFF)
        -- 0x0006292c SW
        S.mem[(S.R31 + (0))] = S.R14
        -- 0x00062930 ADDI
        S.R15 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x00062934 BNE
        if S.R16 ~= S.R15 then S.pc = 0x62914 else S.pc = 0x62938 end
        return
end
EsoDoom.AotBlockInsnCounts[0x628f8] = 16

EsoDoom.AotBlocks[0x628fc] = function(S)
        -- 0x000628fc ADDI
        S.R5 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00062900 SLLI
        S.R30 = BitAnd((S.R6 * 4), 0xFFFFFFFF)
        -- 0x00062904 ADDI
        S.R15 = BitAnd((S.R2 + (60)), 0xFFFFFFFF)
        -- 0x00062908 SUB
        S.R5 = BitAnd((S.R5 - S.R28), 0xFFFFFFFF)
        -- 0x0006290c SUB
        S.R15 = BitAnd((S.R15 - S.R30), 0xFFFFFFFF)
        -- 0x00062910 ADDI
        S.R16 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00062914 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00062918 LW
        S.R29 = S.mem[(S.R15 + (-4))] or 0
        -- 0x0006291c ADD
        S.R31 = BitAnd((S.R15 + S.R30), 0xFFFFFFFF)
        -- 0x00062920 SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R28 % 0x20)), 0xFFFFFFFF)
        -- 0x00062924 SRL
        S.R29 = BitAnd(EsoDoom.BitRShift(S.R29, S.R5 % 0x20), 0xFFFFFFFF)
        -- 0x00062928 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R29), 0xFFFFFFFF)
        -- 0x0006292c SW
        S.mem[(S.R31 + (0))] = S.R14
        -- 0x00062930 ADDI
        S.R15 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x00062934 BNE
        if S.R16 ~= S.R15 then S.pc = 0x62914 else S.pc = 0x62938 end
        return
end
EsoDoom.AotBlockInsnCounts[0x628fc] = 15

EsoDoom.AotBlocks[0x62914] = function(S)
        -- 0x00062914 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00062918 LW
        S.R29 = S.mem[(S.R15 + (-4))] or 0
        -- 0x0006291c ADD
        S.R31 = BitAnd((S.R15 + S.R30), 0xFFFFFFFF)
        -- 0x00062920 SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R28 % 0x20)), 0xFFFFFFFF)
        -- 0x00062924 SRL
        S.R29 = BitAnd(EsoDoom.BitRShift(S.R29, S.R5 % 0x20), 0xFFFFFFFF)
        -- 0x00062928 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R29), 0xFFFFFFFF)
        -- 0x0006292c SW
        S.mem[(S.R31 + (0))] = S.R14
        -- 0x00062930 ADDI
        S.R15 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x00062934 BNE
        if S.R16 ~= S.R15 then S.pc = 0x62914 else S.pc = 0x62938 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62914] = 9

EsoDoom.AotBlocks[0x62938] = function(S)
        -- 0x00062938 ADDI
        S.R15 = BitAnd((S.R6 + (-1)), 0xFFFFFFFF)
        -- 0x0006293c JAL
        S.pc = 0x629f0
        return
end
EsoDoom.AotBlockInsnCounts[0x62938] = 2

EsoDoom.AotBlocks[0x62940] = function(S)
        -- 0x00062940 BEQ
        if S.R10 == S.R0 then S.pc = 0x629a8 else S.pc = 0x62944 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62940] = 1

EsoDoom.AotBlocks[0x62944] = function(S)
        -- 0x00062944 LUI
        S.R13 = 0x8000
        -- 0x00062948 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R14, 4), 0xFFFFFFFF)
        -- 0x0006294c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00062950 SH
        do local a = S.R2 + (44)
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
        -- 0x00062954 LW
        S.R15 = S.mem[(S.R2 + (44))] or 0
        -- 0x00062958 LUI
        S.R10 = 0x7fff0000
        -- 0x0006295c SLLI
        S.R13 = BitAnd((S.R17 * 2147483648), 0xFFFFFFFF)
        -- 0x00062960 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x00062964 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00062968 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x0006296c SRLI
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R8, 4), 0xFFFFFFFF)
        -- 0x00062970 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00062974 SLLI
        S.R10 = BitAnd((S.R14 * 268435456), 0xFFFFFFFF)
        -- 0x00062978 LUI
        S.R13 = 0x80000
        -- 0x0006297c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R16), 0xFFFFFFFF)
        -- 0x00062980 SLLI
        S.R12 = BitAnd((S.R8 * 268435456), 0xFFFFFFFF)
        -- 0x00062984 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062988 BGEU
        if S.R14 >= S.R13 then S.pc = 0x62890 else S.pc = 0x6298c end
        return
end
EsoDoom.AotBlockInsnCounts[0x62944] = 18

EsoDoom.AotBlocks[0x6298c] = function(S)
        -- 0x0006298c CSRRSI
        do local csr = S.bootState.CPU:ReadCSR(1)
          S.bootState.CPU:WriteCSR(1, EsoDoom.BitOr(csr, 16))
        end
        -- 0x00062990 JAL
        S.pc = 0x62890
        return
end
EsoDoom.AotBlockInsnCounts[0x6298c] = 2

EsoDoom.AotBlocks[0x62994] = function(S)
        -- 0x00062994 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062998 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0006299c ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000629a0 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000629a4 JAL
        S.pc = 0x62870
        return
end
EsoDoom.AotBlockInsnCounts[0x62994] = 5

EsoDoom.AotBlocks[0x629a8] = function(S)
        -- 0x000629a8 LUI
        S.R15 = 0x8000
        -- 0x000629ac ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x000629b0 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000629b4 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000629b8 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000629bc JAL
        S.pc = 0x62870
        return
end
EsoDoom.AotBlockInsnCounts[0x629a8] = 6

EsoDoom.AotBlocks[0x629c0] = function(S)
        -- 0x000629c0 JAL
        S.R1 = 0x629c4
        S.pc = 0x63514
        return
end
EsoDoom.AotBlockInsnCounts[0x629c0] = 1

EsoDoom.AotBlocks[0x629c4] = function(S)
        -- 0x000629c4 ADDI
        S.R6 = BitAnd((S.R10 + (81)), 0xFFFFFFFF)
        -- 0x000629c8 ANDI
        S.R28 = EsoDoom.BitAnd(S.R6, 0x1f)
        -- 0x000629cc LW
        S.R17 = S.mem[(S.R2 + (8))] or 0
        -- 0x000629d0 LW
        S.R11 = S.mem[(S.R2 + (20))] or 0
        -- 0x000629d4 SRAI
        S.R6 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R6, 5), 0xFFFFFFFF)
        -- 0x000629d8 BEQ
        if S.R28 == S.R0 then S.pc = 0x62a50 else S.pc = 0x629dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x629c4] = 6

EsoDoom.AotBlocks[0x629dc] = function(S)
        -- 0x000629dc ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000629e0 ADDI
        S.R10 = BitAnd((S.R10 + (32)), 0xFFFFFFFF)
        -- 0x000629e4 ADDI
        S.R16 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x000629e8 ADDI
        S.R30 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x000629ec BEQ
        if S.R6 == S.R15 then S.pc = 0x628fc else S.pc = 0x629f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x629dc] = 5

EsoDoom.AotBlocks[0x629f0] = function(S)
        -- 0x000629f0 ADD
        S.R30 = BitAnd((S.R16 + S.R30), 0xFFFFFFFF)
        -- 0x000629f4 SLL
        S.R28 = BitAnd((S.R8 * 2^(S.R28 % 0x20)), 0xFFFFFFFF)
        -- 0x000629f8 SW
        S.mem[(S.R30 + (0))] = S.R28
        -- 0x000629fc ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00062a00 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00062a04 ADDI
        S.R14 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00062a08 BLTU
        if S.R15 < S.R14 then S.pc = 0x62a1c else S.pc = 0x62a0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x629f0] = 7

EsoDoom.AotBlocks[0x629fc] = function(S)
        -- 0x000629fc ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00062a00 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00062a04 ADDI
        S.R14 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00062a08 BLTU
        if S.R15 < S.R14 then S.pc = 0x62a1c else S.pc = 0x62a0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x629fc] = 4

EsoDoom.AotBlocks[0x62a0c] = function(S)
        -- 0x00062a0c SW
        S.mem[(S.R2 + (48))] = S.R0
        -- 0x00062a10 SW
        S.mem[(S.R16 + (4))] = S.R0
        -- 0x00062a14 ADDI
        S.R15 = BitAnd((S.R15 + (-8)), 0xFFFFFFFF)
        -- 0x00062a18 ADDI
        S.R16 = BitAnd((S.R2 + (56)), 0xFFFFFFFF)
        -- 0x00062a1c ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00062a20 BLTU
        if S.R15 < S.R14 then S.pc = 0x62a28 else S.pc = 0x62a24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62a0c] = 6

EsoDoom.AotBlocks[0x62a1c] = function(S)
        -- 0x00062a1c ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00062a20 BLTU
        if S.R15 < S.R14 then S.pc = 0x62a28 else S.pc = 0x62a24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62a1c] = 2

EsoDoom.AotBlocks[0x62a24] = function(S)
        -- 0x00062a24 SW
        S.mem[(S.R16 + (0))] = S.R0
        -- 0x00062a28 LUI
        S.R15 = 0x4000
        -- 0x00062a2c ADDI
        S.R15 = BitAnd((S.R15 + (-1012)), 0xFFFFFFFF)
        -- 0x00062a30 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00062a34 SLLI
        S.R15 = BitAnd((S.R15 * 131072), 0xFFFFFFFF)
        -- 0x00062a38 LW
        S.R14 = S.mem[(S.R2 + (60))] or 0
        -- 0x00062a3c LW
        S.R10 = S.mem[(S.R2 + (56))] or 0
        -- 0x00062a40 LW
        S.R12 = S.mem[(S.R2 + (52))] or 0
        -- 0x00062a44 LW
        S.R16 = S.mem[(S.R2 + (48))] or 0
        -- 0x00062a48 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 17), 0xFFFFFFFF)
        -- 0x00062a4c JAL
        S.pc = 0x62870
        return
end
EsoDoom.AotBlockInsnCounts[0x62a24] = 11

EsoDoom.AotBlocks[0x62a28] = function(S)
        -- 0x00062a28 LUI
        S.R15 = 0x4000
        -- 0x00062a2c ADDI
        S.R15 = BitAnd((S.R15 + (-1012)), 0xFFFFFFFF)
        -- 0x00062a30 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00062a34 SLLI
        S.R15 = BitAnd((S.R15 * 131072), 0xFFFFFFFF)
        -- 0x00062a38 LW
        S.R14 = S.mem[(S.R2 + (60))] or 0
        -- 0x00062a3c LW
        S.R10 = S.mem[(S.R2 + (56))] or 0
        -- 0x00062a40 LW
        S.R12 = S.mem[(S.R2 + (52))] or 0
        -- 0x00062a44 LW
        S.R16 = S.mem[(S.R2 + (48))] or 0
        -- 0x00062a48 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 17), 0xFFFFFFFF)
        -- 0x00062a4c JAL
        S.pc = 0x62870
        return
end
EsoDoom.AotBlockInsnCounts[0x62a28] = 10

EsoDoom.AotBlocks[0x62a50] = function(S)
        -- 0x00062a50 ADDI
        S.R10 = BitAnd((S.R0 + (47)), 0xFFFFFFFF)
        -- 0x00062a54 SLLI
        S.R12 = BitAnd((S.R6 * 4), 0xFFFFFFFF)
        -- 0x00062a58 ADDI
        S.R15 = BitAnd((S.R2 + (60)), 0xFFFFFFFF)
        -- 0x00062a5c SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00062a60 ADDI
        S.R16 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00062a64 ADDI
        S.R28 = BitAnd((S.R2 + (44)), 0xFFFFFFFF)
        -- 0x00062a68 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00062a6c ADD
        S.R14 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00062a70 ADDI
        S.R15 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x00062a74 SW
        S.mem[(S.R14 + (0))] = S.R13
        -- 0x00062a78 BNE
        if S.R28 ~= S.R15 then S.pc = 0x62a68 else S.pc = 0x62a7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x62a50] = 11

EsoDoom.AotBlocks[0x62a54] = function(S)
        -- 0x00062a54 SLLI
        S.R12 = BitAnd((S.R6 * 4), 0xFFFFFFFF)
        -- 0x00062a58 ADDI
        S.R15 = BitAnd((S.R2 + (60)), 0xFFFFFFFF)
        -- 0x00062a5c SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00062a60 ADDI
        S.R16 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00062a64 ADDI
        S.R28 = BitAnd((S.R2 + (44)), 0xFFFFFFFF)
        -- 0x00062a68 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00062a6c ADD
        S.R14 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00062a70 ADDI
        S.R15 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x00062a74 SW
        S.mem[(S.R14 + (0))] = S.R13
        -- 0x00062a78 BNE
        if S.R28 ~= S.R15 then S.pc = 0x62a68 else S.pc = 0x62a7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x62a54] = 10

EsoDoom.AotBlocks[0x62a68] = function(S)
        -- 0x00062a68 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00062a6c ADD
        S.R14 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00062a70 ADDI
        S.R15 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x00062a74 SW
        S.mem[(S.R14 + (0))] = S.R13
        -- 0x00062a78 BNE
        if S.R28 ~= S.R15 then S.pc = 0x62a68 else S.pc = 0x62a7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x62a68] = 5

EsoDoom.AotBlocks[0x62a7c] = function(S)
        -- 0x00062a7c ADDI
        S.R15 = BitAnd((S.R6 + (-1)), 0xFFFFFFFF)
        -- 0x00062a80 JAL
        S.pc = 0x629fc
        return
end
EsoDoom.AotBlockInsnCounts[0x62a7c] = 2

EsoDoom.AotBlocks[0x62a84] = function(S)
        -- 0x00062a84 ADDI
        S.R10 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x00062a88 JAL
        S.pc = 0x62a54
        return
end
EsoDoom.AotBlockInsnCounts[0x62a84] = 2

EsoDoom.AotBlocks[0x62a8c] = function(S)
        -- 0x00062a8c ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x00062a90 LW
        S.R12 = S.mem[(S.R10 + (0))] or 0
        -- 0x00062a94 LW
        S.R11 = S.mem[(S.R10 + (4))] or 0
        -- 0x00062a98 LW
        S.R14 = S.mem[(S.R10 + (8))] or 0
        -- 0x00062a9c LW
        S.R15 = S.mem[(S.R10 + (12))] or 0
        -- 0x00062aa0 CSRRS
        do local csr = S.bootState.CPU:ReadCSR(2)
          S.bootState.CPU:WriteCSR(2, EsoDoom.BitOr(csr, S.R0))
          S.R6 = csr
        end
        -- 0x00062aa4 SLLI
        S.R13 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00062aa8 SRLI
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00062aac SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00062ab0 SW
        S.mem[(S.R2 + (24))] = S.R14
        -- 0x00062ab4 SW
        S.mem[(S.R2 + (40))] = S.R14
        -- 0x00062ab8 SLLI
        S.R14 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00062abc SW
        S.mem[(S.R2 + (28))] = S.R15
        -- 0x00062ac0 SW
        S.mem[(S.R2 + (16))] = S.R12
        -- 0x00062ac4 SW
        S.mem[(S.R2 + (20))] = S.R11
        -- 0x00062ac8 SW
        S.mem[(S.R2 + (36))] = S.R11
        -- 0x00062acc SW
        S.mem[(S.R2 + (32))] = S.R12
        -- 0x00062ad0 SW
        S.mem[(S.R2 + (44))] = S.R13
        -- 0x00062ad4 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R14, 17), 0xFFFFFFFF)
        -- 0x00062ad8 ADDI
        S.R28 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00062adc ADDI
        S.R17 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00062ae0 ADDI
        S.R15 = BitAnd((S.R2 + (44)), 0xFFFFFFFF)
        -- 0x00062ae4 SLLI
        S.R11 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x00062ae8 LW
        S.R13 = S.mem[(S.R15 + (-4))] or 0
        -- 0x00062aec ADDI
        S.R15 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x00062af0 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R13, 29), 0xFFFFFFFF)
        -- 0x00062af4 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R11), 0xFFFFFFFF)
        -- 0x00062af8 SW
        S.mem[(S.R15 + (4))] = S.R14
        -- 0x00062afc BNE
        if S.R17 ~= S.R15 then S.pc = 0x62ae4 else S.pc = 0x62b00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62a8c] = 29

EsoDoom.AotBlocks[0x62ae4] = function(S)
        -- 0x00062ae4 SLLI
        S.R11 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x00062ae8 LW
        S.R13 = S.mem[(S.R15 + (-4))] or 0
        -- 0x00062aec ADDI
        S.R15 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x00062af0 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R13, 29), 0xFFFFFFFF)
        -- 0x00062af4 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R11), 0xFFFFFFFF)
        -- 0x00062af8 SW
        S.mem[(S.R15 + (4))] = S.R14
        -- 0x00062afc BNE
        if S.R17 ~= S.R15 then S.pc = 0x62ae4 else S.pc = 0x62b00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62ae4] = 7

EsoDoom.AotBlocks[0x62b00] = function(S)
        -- 0x00062b00 LUI
        S.R14 = 0x8000
        -- 0x00062b04 SLLI
        S.R12 = BitAnd((S.R12 * 8), 0xFFFFFFFF)
        -- 0x00062b08 ADDI
        S.R14 = BitAnd((S.R14 + (-2)), 0xFFFFFFFF)
        -- 0x00062b0c ADDI
        S.R11 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00062b10 SW
        S.mem[(S.R2 + (32))] = S.R12
        -- 0x00062b14 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R14)
        -- 0x00062b18 LUI
        S.R13 = 0x8000
        -- 0x00062b1c BEQ
        if S.R11 == S.R0 then S.pc = 0x62b68 else S.pc = 0x62b20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62b00] = 8

EsoDoom.AotBlocks[0x62b20] = function(S)
        -- 0x00062b20 LUI
        S.R14 = 0xffffc000
        -- 0x00062b24 ADDI
        S.R14 = BitAnd((S.R14 + (1024)), 0xFFFFFFFF)
        -- 0x00062b28 ADD
        S.R14 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00062b2c ADDI
        S.R13 = BitAnd((S.R0 + (2046)), 0xFFFFFFFF)
        -- 0x00062b30 BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x62c48 else S.pc = 0x62b34 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62b20] = 5

EsoDoom.AotBlocks[0x62b34] = function(S)
        -- 0x00062b34 BEQ
        if S.R6 == S.R0 then S.pc = 0x62f70 else S.pc = 0x62b38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62b34] = 1

EsoDoom.AotBlocks[0x62b38] = function(S)
        -- 0x00062b38 ADDI
        S.R15 = BitAnd((S.R6 + (-3)), 0xFFFFFFFF)
        -- 0x00062b3c BNE
        if S.R15 ~= S.R0 then S.pc = 0x62ed4 else S.pc = 0x62b40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62b38] = 2

EsoDoom.AotBlocks[0x62b40] = function(S)
        -- 0x00062b40 BNE
        if S.R16 ~= S.R0 then S.pc = 0x62ed4 else S.pc = 0x62b44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62b40] = 1

EsoDoom.AotBlocks[0x62b44] = function(S)
        -- 0x00062b44 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062b48 LUI
        S.R13 = 0x7ff00000
        -- 0x00062b4c SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x00062b50 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00062b54 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00062b58 ADDI
        S.R28 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00062b5c CSRRS
        do local csr = S.bootState.CPU:ReadCSR(1)
          S.bootState.CPU:WriteCSR(1, EsoDoom.BitOr(csr, S.R28))
        end
        -- 0x00062b60 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00062b64 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62b44] = 9

EsoDoom.AotBlocks[0x62b60] = function(S)
        -- 0x00062b60 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00062b64 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62b60] = 2

EsoDoom.AotBlocks[0x62b68] = function(S)
        -- 0x00062b68 LW
        S.R28 = S.mem[(S.R2 + (36))] or 0
        -- 0x00062b6c LW
        S.R17 = S.mem[(S.R2 + (40))] or 0
        -- 0x00062b70 LW
        S.R14 = S.mem[(S.R2 + (44))] or 0
        -- 0x00062b74 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R17, S.R28), 0xFFFFFFFF)
        -- 0x00062b78 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00062b7c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00062b80 BNE
        if S.R10 ~= S.R0 then S.pc = 0x62bac else S.pc = 0x62b84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62b68] = 7

EsoDoom.AotBlocks[0x62b84] = function(S)
        -- 0x00062b84 BNE
        if S.R15 ~= S.R0 then S.pc = 0x62cc0 else S.pc = 0x62b88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62b84] = 1

EsoDoom.AotBlocks[0x62b88] = function(S)
        -- 0x00062b88 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062b8c ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062b90 SLLI
        S.R16 = BitAnd((S.R16 * 2147483648), 0xFFFFFFFF)
        -- 0x00062b94 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R16, S.R14), 0xFFFFFFFF)
        -- 0x00062b98 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00062b9c SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00062ba0 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00062ba4 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00062ba8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62b88] = 9

EsoDoom.AotBlocks[0x62b90] = function(S)
        -- 0x00062b90 SLLI
        S.R16 = BitAnd((S.R16 * 2147483648), 0xFFFFFFFF)
        -- 0x00062b94 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R16, S.R14), 0xFFFFFFFF)
        -- 0x00062b98 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00062b9c SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00062ba0 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00062ba4 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00062ba8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62b90] = 7

EsoDoom.AotBlocks[0x62ba4] = function(S)
        -- 0x00062ba4 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00062ba8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62ba4] = 2

EsoDoom.AotBlocks[0x62bac] = function(S)
        -- 0x00062bac BEQ
        if S.R15 == S.R0 then S.pc = 0x62f50 else S.pc = 0x62bb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62bac] = 1

EsoDoom.AotBlocks[0x62bb0] = function(S)
        -- 0x00062bb0 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00062bb4 BNE
        if S.R10 ~= S.R13 then S.pc = 0x62bc8 else S.pc = 0x62bb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62bb0] = 2

EsoDoom.AotBlocks[0x62bb8] = function(S)
        -- 0x00062bb8 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R14, 18), 0xFFFFFFFF)
        -- 0x00062bbc ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0x1)
        -- 0x00062bc0 XORI
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, 0x1), 0xFFFFFFFF)
        -- 0x00062bc4 SLLI
        S.R11 = BitAnd((S.R11 * 16), 0xFFFFFFFF)
        -- 0x00062bc8 SLLI
        S.R15 = BitAnd((S.R14 * 16), 0xFFFFFFFF)
        -- 0x00062bcc SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R17, 28), 0xFFFFFFFF)
        -- 0x00062bd0 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00062bd4 LUI
        S.R10 = 0x800000
        -- 0x00062bd8 AND
        S.R10 = EsoDoom.BitAnd(S.R14, S.R10)
        -- 0x00062bdc BEQ
        if S.R10 == S.R0 then S.pc = 0x62f00 else S.pc = 0x62be0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62bb8] = 10

EsoDoom.AotBlocks[0x62bc8] = function(S)
        -- 0x00062bc8 SLLI
        S.R15 = BitAnd((S.R14 * 16), 0xFFFFFFFF)
        -- 0x00062bcc SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R17, 28), 0xFFFFFFFF)
        -- 0x00062bd0 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00062bd4 LUI
        S.R10 = 0x800000
        -- 0x00062bd8 AND
        S.R10 = EsoDoom.BitAnd(S.R14, S.R10)
        -- 0x00062bdc BEQ
        if S.R10 == S.R0 then S.pc = 0x62f00 else S.pc = 0x62be0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62bc8] = 6

EsoDoom.AotBlocks[0x62be0] = function(S)
        -- 0x00062be0 LUI
        S.R13 = 0xff800000
        -- 0x00062be4 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00062be8 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R28, 28), 0xFFFFFFFF)
        -- 0x00062bec SLLI
        S.R17 = BitAnd((S.R17 * 16), 0xFFFFFFFF)
        -- 0x00062bf0 AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R13)
        -- 0x00062bf4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R17), 0xFFFFFFFF)
        -- 0x00062bf8 LUI
        S.R13 = 0x400000
        -- 0x00062bfc OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x00062c00 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffff8)
        -- 0x00062c04 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062c08 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x00062c0c SLLI
        S.R10 = BitAnd((S.R13 * 536870912), 0xFFFFFFFF)
        -- 0x00062c10 SLLI
        S.R12 = BitAnd((S.R13 * 512), 0xFFFFFFFF)
        -- 0x00062c14 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00062c18 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R12, 12), 0xFFFFFFFF)
        -- 0x00062c1c SLLI
        S.R14 = BitAnd((S.R14 * 1048576), 0xFFFFFFFF)
        -- 0x00062c20 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00062c24 SLLI
        S.R16 = BitAnd((S.R16 * 2147483648), 0xFFFFFFFF)
        -- 0x00062c28 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R14, S.R16), 0xFFFFFFFF)
        -- 0x00062c2c SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00062c30 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00062c34 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00062c38 BEQ
        if S.R11 == S.R0 then S.pc = 0x62ba4 else S.pc = 0x62c3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x62be0] = 23

EsoDoom.AotBlocks[0x62c08] = function(S)
        -- 0x00062c08 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x00062c0c SLLI
        S.R10 = BitAnd((S.R13 * 536870912), 0xFFFFFFFF)
        -- 0x00062c10 SLLI
        S.R12 = BitAnd((S.R13 * 512), 0xFFFFFFFF)
        -- 0x00062c14 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00062c18 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R12, 12), 0xFFFFFFFF)
        -- 0x00062c1c SLLI
        S.R14 = BitAnd((S.R14 * 1048576), 0xFFFFFFFF)
        -- 0x00062c20 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00062c24 SLLI
        S.R16 = BitAnd((S.R16 * 2147483648), 0xFFFFFFFF)
        -- 0x00062c28 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R14, S.R16), 0xFFFFFFFF)
        -- 0x00062c2c SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00062c30 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00062c34 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00062c38 BEQ
        if S.R11 == S.R0 then S.pc = 0x62ba4 else S.pc = 0x62c3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x62c08] = 13

EsoDoom.AotBlocks[0x62c1c] = function(S)
        -- 0x00062c1c SLLI
        S.R14 = BitAnd((S.R14 * 1048576), 0xFFFFFFFF)
        -- 0x00062c20 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00062c24 SLLI
        S.R16 = BitAnd((S.R16 * 2147483648), 0xFFFFFFFF)
        -- 0x00062c28 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R14, S.R16), 0xFFFFFFFF)
        -- 0x00062c2c SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00062c30 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00062c34 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00062c38 BEQ
        if S.R11 == S.R0 then S.pc = 0x62ba4 else S.pc = 0x62c3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x62c1c] = 8

EsoDoom.AotBlocks[0x62c3c] = function(S)
        -- 0x00062c3c ADDI
        S.R28 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00062c40 CSRRS
        do local csr = S.bootState.CPU:ReadCSR(1)
          S.bootState.CPU:WriteCSR(1, EsoDoom.BitOr(csr, S.R28))
        end
        -- 0x00062c44 JAL
        S.pc = 0x62b60
        return
end
EsoDoom.AotBlockInsnCounts[0x62c3c] = 3

EsoDoom.AotBlocks[0x62c48] = function(S)
        -- 0x00062c48 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x62d1c else S.pc = 0x62c4c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62c48] = 1

EsoDoom.AotBlocks[0x62c4c] = function(S)
        -- 0x00062c4c LW
        S.R13 = S.mem[(S.R2 + (36))] or 0
        -- 0x00062c50 LW
        S.R11 = S.mem[(S.R2 + (40))] or 0
        -- 0x00062c54 LW
        S.R17 = S.mem[(S.R2 + (44))] or 0
        -- 0x00062c58 SLLI
        S.R15 = BitAnd((S.R13 * 16), 0xFFFFFFFF)
        -- 0x00062c5c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00062c60 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 28), 0xFFFFFFFF)
        -- 0x00062c64 SLLI
        S.R12 = BitAnd((S.R11 * 16), 0xFFFFFFFF)
        -- 0x00062c68 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x00062c6c SLTU
        S.R15 = (S.R0 < S.R15) and 1 or 0
        -- 0x00062c70 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00062c74 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 28), 0xFFFFFFFF)
        -- 0x00062c78 SLLI
        S.R12 = BitAnd((S.R17 * 16), 0xFFFFFFFF)
        -- 0x00062c7c ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x7)
        -- 0x00062c80 OR
        S.R12 = BitAnd(EsoDoom.BitOr(S.R12, S.R11), 0xFFFFFFFF)
        -- 0x00062c84 BNE
        if S.R13 ~= S.R0 then S.pc = 0x62e5c else S.pc = 0x62c88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62c4c] = 15

EsoDoom.AotBlocks[0x62c88] = function(S)
        -- 0x00062c88 SLLI
        S.R13 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x00062c8c BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x631c0 else S.pc = 0x62c90 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62c88] = 2

EsoDoom.AotBlocks[0x62c90] = function(S)
        -- 0x00062c90 LUI
        S.R28 = 0xffffc000
        -- 0x00062c94 ADDI
        S.R28 = BitAnd((S.R28 + (1025)), 0xFFFFFFFF)
        -- 0x00062c98 ADD
        S.R28 = BitAnd((S.R10 + S.R28), 0xFFFFFFFF)
        -- 0x00062c9c ADDI
        S.R14 = BitAnd((S.R0 + (2047)), 0xFFFFFFFF)
        -- 0x00062ca0 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062ca4 BNE
        if S.R28 ~= S.R14 then S.pc = 0x62e48 else S.pc = 0x62ca8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62c90] = 6

EsoDoom.AotBlocks[0x62ca8] = function(S)
        -- 0x00062ca8 BNE
        if S.R6 ~= S.R0 then S.pc = 0x62eb8 else S.pc = 0x62cac end
        return
end
EsoDoom.AotBlockInsnCounts[0x62ca8] = 1

EsoDoom.AotBlocks[0x62cac] = function(S)
        -- 0x00062cac ADDI
        S.R15 = BitAnd((S.R0 + (2047)), 0xFFFFFFFF)
        -- 0x00062cb0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062cb4 ADDI
        S.R28 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00062cb8 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062cbc JAL
        S.pc = 0x62cf8
        return
end
EsoDoom.AotBlockInsnCounts[0x62cac] = 5

EsoDoom.AotBlocks[0x62cc0] = function(S)
        -- 0x00062cc0 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00062cc4 BEQ
        if S.R6 == S.R15 then S.pc = 0x630dc else S.pc = 0x62cc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62cc0] = 2

EsoDoom.AotBlocks[0x62cc8] = function(S)
        -- 0x00062cc8 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00062ccc BEQ
        if S.R6 == S.R15 then S.pc = 0x630cc else S.pc = 0x62cd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62cc8] = 2

EsoDoom.AotBlocks[0x62cd0] = function(S)
        -- 0x00062cd0 ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00062cd4 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062cd8 BNE
        if S.R6 ~= S.R0 then S.pc = 0x63064 else S.pc = 0x62cdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x62cd0] = 3

EsoDoom.AotBlocks[0x62cdc] = function(S)
        -- 0x00062cdc SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x00062ce0 SLLI
        S.R14 = BitAnd((S.R12 * 536870912), 0xFFFFFFFF)
        -- 0x00062ce4 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00062ce8 SLLI
        S.R15 = BitAnd((S.R12 * 512), 0xFFFFFFFF)
        -- 0x00062cec SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R15, 12), 0xFFFFFFFF)
        -- 0x00062cf0 ADDI
        S.R28 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00062cf4 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062cf8 SLLI
        S.R15 = BitAnd((S.R15 * 1048576), 0xFFFFFFFF)
        -- 0x00062cfc OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00062d00 SLLI
        S.R16 = BitAnd((S.R16 * 2147483648), 0xFFFFFFFF)
        -- 0x00062d04 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R15, S.R16), 0xFFFFFFFF)
        -- 0x00062d08 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00062d0c SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00062d10 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00062d14 CSRRS
        do local csr = S.bootState.CPU:ReadCSR(1)
          S.bootState.CPU:WriteCSR(1, EsoDoom.BitOr(csr, S.R28))
        end
        -- 0x00062d18 JAL
        S.pc = 0x62b60
        return
end
EsoDoom.AotBlockInsnCounts[0x62cdc] = 16

EsoDoom.AotBlocks[0x62cf8] = function(S)
        -- 0x00062cf8 SLLI
        S.R15 = BitAnd((S.R15 * 1048576), 0xFFFFFFFF)
        -- 0x00062cfc OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00062d00 SLLI
        S.R16 = BitAnd((S.R16 * 2147483648), 0xFFFFFFFF)
        -- 0x00062d04 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R15, S.R16), 0xFFFFFFFF)
        -- 0x00062d08 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00062d0c SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00062d10 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00062d14 CSRRS
        do local csr = S.bootState.CPU:ReadCSR(1)
          S.bootState.CPU:WriteCSR(1, EsoDoom.BitOr(csr, S.R28))
        end
        -- 0x00062d18 JAL
        S.pc = 0x62b60
        return
end
EsoDoom.AotBlockInsnCounts[0x62cf8] = 9

EsoDoom.AotBlocks[0x62d1c] = function(S)
        -- 0x00062d1c ADDI
        S.R13 = BitAnd((S.R0 + (-52)), 0xFFFFFFFF)
        -- 0x00062d20 BLT
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x62f10 else S.pc = 0x62d24 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62d1c] = 2

EsoDoom.AotBlocks[0x62d24] = function(S)
        -- 0x00062d24 ADDI
        S.R13 = BitAnd((S.R0 + (61)), 0xFFFFFFFF)
        -- 0x00062d28 SUB
        S.R14 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x00062d2c LW
        S.R31 = S.mem[(S.R2 + (44))] or 0
        -- 0x00062d30 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 5), 0xFFFFFFFF)
        -- 0x00062d34 LUI
        S.R13 = 0x80000
        -- 0x00062d38 SLLI
        S.R5 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00062d3c OR
        S.R31 = BitAnd(EsoDoom.BitOr(S.R31, S.R13), 0xFFFFFFFF)
        -- 0x00062d40 ADD
        S.R11 = BitAnd((S.R17 + S.R5), 0xFFFFFFFF)
        -- 0x00062d44 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1f)
        -- 0x00062d48 ADDI
        S.R29 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00062d4c SW
        S.mem[(S.R2 + (44))] = S.R31
        -- 0x00062d50 ADDI
        S.R13 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00062d54 ADDI
        S.R30 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062d58 LW
        S.R10 = S.mem[(S.R13 + (0))] or 0
        -- 0x00062d5c ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x00062d60 OR
        S.R30 = BitAnd(EsoDoom.BitOr(S.R30, S.R10), 0xFFFFFFFF)
        -- 0x00062d64 BNE
        if S.R11 ~= S.R13 then S.pc = 0x62d58 else S.pc = 0x62d68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62d24] = 17

EsoDoom.AotBlocks[0x62d58] = function(S)
        -- 0x00062d58 LW
        S.R10 = S.mem[(S.R13 + (0))] or 0
        -- 0x00062d5c ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x00062d60 OR
        S.R30 = BitAnd(EsoDoom.BitOr(S.R30, S.R10), 0xFFFFFFFF)
        -- 0x00062d64 BNE
        if S.R11 ~= S.R13 then S.pc = 0x62d58 else S.pc = 0x62d68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62d58] = 4

EsoDoom.AotBlocks[0x62d68] = function(S)
        -- 0x00062d68 ADDI
        S.R10 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00062d6c SUB
        S.R13 = BitAnd((S.R10 - S.R12), 0xFFFFFFFF)
        -- 0x00062d70 BNE
        if S.R14 ~= S.R0 then S.pc = 0x62f98 else S.pc = 0x62d74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62d68] = 3

EsoDoom.AotBlocks[0x62d74] = function(S)
        -- 0x00062d74 LW
        S.R11 = S.mem[(S.R11 + (0))] or 0
        -- 0x00062d78 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00062d7c ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00062d80 SW
        S.mem[(S.R15 + (-4))] = S.R11
        -- 0x00062d84 BLT
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x62da0 else S.pc = 0x62d88 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62d74] = 5

EsoDoom.AotBlocks[0x62d88] = function(S)
        -- 0x00062d88 ADD
        S.R11 = BitAnd((S.R15 + S.R5), 0xFFFFFFFF)
        -- 0x00062d8c LW
        S.R11 = S.mem[(S.R11 + (0))] or 0
        -- 0x00062d90 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00062d94 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00062d98 SW
        S.mem[(S.R15 + (-4))] = S.R11
        -- 0x00062d9c BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x62d88 else S.pc = 0x62da0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62d88] = 6

EsoDoom.AotBlocks[0x62da0] = function(S)
        -- 0x00062da0 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00062da4 SUB
        S.R12 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00062da8 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00062dac SUB
        S.R14 = BitAnd((S.R14 - S.R12), 0xFFFFFFFF)
        -- 0x00062db0 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00062db4 SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00062db8 ADDI
        S.R13 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00062dbc ADD
        S.R15 = BitAnd((S.R17 + S.R12), 0xFFFFFFFF)
        -- 0x00062dc0 BLTU
        if S.R14 < S.R13 then S.pc = 0x62dd4 else S.pc = 0x62dc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62da0] = 9

EsoDoom.AotBlocks[0x62da8] = function(S)
        -- 0x00062da8 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00062dac SUB
        S.R14 = BitAnd((S.R14 - S.R12), 0xFFFFFFFF)
        -- 0x00062db0 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00062db4 SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00062db8 ADDI
        S.R13 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00062dbc ADD
        S.R15 = BitAnd((S.R17 + S.R12), 0xFFFFFFFF)
        -- 0x00062dc0 BLTU
        if S.R14 < S.R13 then S.pc = 0x62dd4 else S.pc = 0x62dc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62da8] = 7

EsoDoom.AotBlocks[0x62dc4] = function(S)
        -- 0x00062dc4 SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x00062dc8 SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x00062dcc ADDI
        S.R14 = BitAnd((S.R14 + (-8)), 0xFFFFFFFF)
        -- 0x00062dd0 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00062dd4 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00062dd8 BLTU
        if S.R14 < S.R13 then S.pc = 0x62de0 else S.pc = 0x62ddc end
        return
end
EsoDoom.AotBlockInsnCounts[0x62dc4] = 6

EsoDoom.AotBlocks[0x62dd4] = function(S)
        -- 0x00062dd4 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00062dd8 BLTU
        if S.R14 < S.R13 then S.pc = 0x62de0 else S.pc = 0x62ddc end
        return
end
EsoDoom.AotBlockInsnCounts[0x62dd4] = 2

EsoDoom.AotBlocks[0x62ddc] = function(S)
        -- 0x00062ddc SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x00062de0 LW
        S.R14 = S.mem[(S.R2 + (32))] or 0
        -- 0x00062de4 LW
        S.R12 = S.mem[(S.R2 + (36))] or 0
        -- 0x00062de8 SLTU
        S.R15 = (S.R0 < S.R30) and 1 or 0
        -- 0x00062dec OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00062df0 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00062df4 BEQ
        if S.R14 == S.R0 then S.pc = 0x62b88 else S.pc = 0x62df8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62ddc] = 7

EsoDoom.AotBlocks[0x62de0] = function(S)
        -- 0x00062de0 LW
        S.R14 = S.mem[(S.R2 + (32))] or 0
        -- 0x00062de4 LW
        S.R12 = S.mem[(S.R2 + (36))] or 0
        -- 0x00062de8 SLTU
        S.R15 = (S.R0 < S.R30) and 1 or 0
        -- 0x00062dec OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00062df0 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00062df4 BEQ
        if S.R14 == S.R0 then S.pc = 0x62b88 else S.pc = 0x62df8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62de0] = 6

EsoDoom.AotBlocks[0x62df8] = function(S)
        -- 0x00062df8 SLLI
        S.R11 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00062dfc SLLI
        S.R13 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x00062e00 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00062e04 ANDI
        S.R10 = EsoDoom.BitAnd(S.R11, 0x7)
        -- 0x00062e08 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00062e0c ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x7)
        -- 0x00062e10 BNE
        if S.R10 ~= S.R0 then S.pc = 0x62f24 else S.pc = 0x62e14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62df8] = 7

EsoDoom.AotBlocks[0x62e14] = function(S)
        -- 0x00062e14 SLLI
        S.R11 = BitAnd((S.R14 * 128), 0xFFFFFFFF)
        -- 0x00062e18 BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x6308c else S.pc = 0x62e1c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62e14] = 2

EsoDoom.AotBlocks[0x62e1c] = function(S)
        -- 0x00062e1c BEQ
        if S.R13 == S.R0 then S.pc = 0x6306c else S.pc = 0x62e20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62e1c] = 1

EsoDoom.AotBlocks[0x62e20] = function(S)
        -- 0x00062e20 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00062e24 BEQ
        if S.R6 == S.R14 then S.pc = 0x63200 else S.pc = 0x62e28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62e20] = 2

EsoDoom.AotBlocks[0x62e28] = function(S)
        -- 0x00062e28 BLT
        do local a = S.R14; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x62e38 else S.pc = 0x62e2c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62e28] = 1

EsoDoom.AotBlocks[0x62e2c] = function(S)
        -- 0x00062e2c BEQ
        if S.R6 == S.R0 then S.pc = 0x631e0 else S.pc = 0x62e30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62e2c] = 1

EsoDoom.AotBlocks[0x62e30] = function(S)
        -- 0x00062e30 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00062e34 BEQ
        if S.R6 == S.R14 then S.pc = 0x631c8 else S.pc = 0x62e38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62e30] = 2

EsoDoom.AotBlocks[0x62e38] = function(S)
        -- 0x00062e38 SLLI
        S.R14 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x00062e3c ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00062e40 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00062e44 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x62cdc else S.pc = 0x62e48 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62e38] = 4

EsoDoom.AotBlocks[0x62e48] = function(S)
        -- 0x00062e48 LUI
        S.R13 = 0xff800000
        -- 0x00062e4c ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00062e50 ANDI
        S.R14 = EsoDoom.BitAnd(S.R28, 0x7ff)
        -- 0x00062e54 AND
        S.R13 = EsoDoom.BitAnd(S.R12, S.R13)
        -- 0x00062e58 JAL
        S.pc = 0x62c08
        return
end
EsoDoom.AotBlockInsnCounts[0x62e48] = 5

EsoDoom.AotBlocks[0x62e5c] = function(S)
        -- 0x00062e5c ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00062e60 BEQ
        if S.R6 == S.R13 then S.pc = 0x630f8 else S.pc = 0x62e64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62e5c] = 2

EsoDoom.AotBlocks[0x62e64] = function(S)
        -- 0x00062e64 ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00062e68 BEQ
        if S.R6 == S.R13 then S.pc = 0x62e9c else S.pc = 0x62e6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x62e64] = 2

EsoDoom.AotBlocks[0x62e6c] = function(S)
        -- 0x00062e6c BEQ
        if S.R6 == S.R0 then S.pc = 0x63008 else S.pc = 0x62e70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62e6c] = 1

EsoDoom.AotBlocks[0x62e70] = function(S)
        -- 0x00062e70 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00062e74 SLLI
        S.R13 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x00062e78 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x63118 else S.pc = 0x62e7c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62e70] = 3

EsoDoom.AotBlocks[0x62e74] = function(S)
        -- 0x00062e74 SLLI
        S.R13 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x00062e78 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x63118 else S.pc = 0x62e7c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62e74] = 2

EsoDoom.AotBlocks[0x62e7c] = function(S)
        -- 0x00062e7c ADDI
        S.R28 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00062e80 ADDI
        S.R14 = BitAnd((S.R0 + (2047)), 0xFFFFFFFF)
        -- 0x00062e84 BNE
        if S.R28 ~= S.R14 then S.pc = 0x62e48 else S.pc = 0x62e88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62e7c] = 3

EsoDoom.AotBlocks[0x62e88] = function(S)
        -- 0x00062e88 LUI
        S.R15 = 0x7ff00000
        -- 0x00062e8c SLLI
        S.R16 = BitAnd((S.R16 * 2147483648), 0xFFFFFFFF)
        -- 0x00062e90 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00062e94 ADDI
        S.R12 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00062e98 JAL
        S.pc = 0x62f7c
        return
end
EsoDoom.AotBlockInsnCounts[0x62e88] = 5

EsoDoom.AotBlocks[0x62e9c] = function(S)
        -- 0x00062e9c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00062ea0 BEQ
        if S.R16 == S.R0 then S.pc = 0x63100 else S.pc = 0x62ea4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62e9c] = 2

EsoDoom.AotBlocks[0x62ea0] = function(S)
        -- 0x00062ea0 BEQ
        if S.R16 == S.R0 then S.pc = 0x63100 else S.pc = 0x62ea4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62ea0] = 1

EsoDoom.AotBlocks[0x62ea4] = function(S)
        -- 0x00062ea4 SLLI
        S.R13 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x00062ea8 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x63118 else S.pc = 0x62eac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62ea4] = 2

EsoDoom.AotBlocks[0x62eac] = function(S)
        -- 0x00062eac ADDI
        S.R28 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00062eb0 ADDI
        S.R14 = BitAnd((S.R0 + (2047)), 0xFFFFFFFF)
        -- 0x00062eb4 BNE
        if S.R28 ~= S.R14 then S.pc = 0x62e48 else S.pc = 0x62eb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62eac] = 3

EsoDoom.AotBlocks[0x62eb8] = function(S)
        -- 0x00062eb8 ADDI
        S.R15 = BitAnd((S.R6 + (-3)), 0xFFFFFFFF)
        -- 0x00062ebc BNE
        if S.R15 ~= S.R0 then S.pc = 0x62ec4 else S.pc = 0x62ec0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62eb8] = 2

EsoDoom.AotBlocks[0x62ec0] = function(S)
        -- 0x00062ec0 BEQ
        if S.R16 == S.R0 then S.pc = 0x62cac else S.pc = 0x62ec4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62ec0] = 1

EsoDoom.AotBlocks[0x62ec4] = function(S)
        -- 0x00062ec4 ADDI
        S.R6 = BitAnd((S.R6 + (-2)), 0xFFFFFFFF)
        -- 0x00062ec8 BNE
        if S.R6 ~= S.R0 then S.pc = 0x62e88 else S.pc = 0x62ecc end
        return
end
EsoDoom.AotBlockInsnCounts[0x62ec4] = 2

EsoDoom.AotBlocks[0x62ecc] = function(S)
        -- 0x00062ecc BNE
        if S.R16 ~= S.R0 then S.pc = 0x62cac else S.pc = 0x62ed0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62ecc] = 1

EsoDoom.AotBlocks[0x62ed0] = function(S)
        -- 0x00062ed0 JAL
        S.pc = 0x62e88
        return
end
EsoDoom.AotBlockInsnCounts[0x62ed0] = 1

EsoDoom.AotBlocks[0x62ed4] = function(S)
        -- 0x00062ed4 ADDI
        S.R15 = BitAnd((S.R6 + (-2)), 0xFFFFFFFF)
        -- 0x00062ed8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x63040 else S.pc = 0x62edc end
        return
end
EsoDoom.AotBlockInsnCounts[0x62ed4] = 2

EsoDoom.AotBlocks[0x62edc] = function(S)
        -- 0x00062edc BEQ
        if S.R16 == S.R0 then S.pc = 0x63040 else S.pc = 0x62ee0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62edc] = 1

EsoDoom.AotBlocks[0x62ee0] = function(S)
        -- 0x00062ee0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062ee4 LUI
        S.R13 = 0xfff00000
        -- 0x00062ee8 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x00062eec SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00062ef0 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00062ef4 ADDI
        S.R28 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00062ef8 CSRRS
        do local csr = S.bootState.CPU:ReadCSR(1)
          S.bootState.CPU:WriteCSR(1, EsoDoom.BitOr(csr, S.R28))
        end
        -- 0x00062efc JAL
        S.pc = 0x62b60
        return
end
EsoDoom.AotBlockInsnCounts[0x62ee0] = 8

EsoDoom.AotBlocks[0x62f00] = function(S)
        -- 0x00062f00 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062f04 ADDI
        S.R14 = BitAnd((S.R0 + (2047)), 0xFFFFFFFF)
        -- 0x00062f08 LUI
        S.R15 = 0x80000
        -- 0x00062f0c JAL
        S.pc = 0x62c1c
        return
end
EsoDoom.AotBlockInsnCounts[0x62f00] = 4

EsoDoom.AotBlocks[0x62f10] = function(S)
        -- 0x00062f10 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00062f14 ADDI
        S.R13 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00062f18 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062f1c ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00062f20 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062f24 ADDI
        S.R10 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00062f28 BEQ
        if S.R6 == S.R10 then S.pc = 0x63218 else S.pc = 0x62f2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x62f10] = 7

EsoDoom.AotBlocks[0x62f24] = function(S)
        -- 0x00062f24 ADDI
        S.R10 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00062f28 BEQ
        if S.R6 == S.R10 then S.pc = 0x63218 else S.pc = 0x62f2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x62f24] = 2

EsoDoom.AotBlocks[0x62f2c] = function(S)
        -- 0x00062f2c ADDI
        S.R10 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00062f30 BEQ
        if S.R6 == S.R10 then S.pc = 0x632a0 else S.pc = 0x62f34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62f2c] = 2

EsoDoom.AotBlocks[0x62f34] = function(S)
        -- 0x00062f34 BEQ
        if S.R6 == S.R0 then S.pc = 0x63260 else S.pc = 0x62f38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62f34] = 1

EsoDoom.AotBlocks[0x62f38] = function(S)
        -- 0x00062f38 SLLI
        S.R11 = BitAnd((S.R14 * 128), 0xFFFFFFFF)
        -- 0x00062f3c BGE
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x6323c else S.pc = 0x62f40 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62f38] = 2

EsoDoom.AotBlocks[0x62f40] = function(S)
        -- 0x00062f40 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00062f44 BEQ
        if S.R13 == S.R0 then S.pc = 0x63098 else S.pc = 0x62f48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62f40] = 2

EsoDoom.AotBlocks[0x62f48] = function(S)
        -- 0x00062f48 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062f4c JAL
        S.pc = 0x62e70
        return
end
EsoDoom.AotBlockInsnCounts[0x62f48] = 2

EsoDoom.AotBlocks[0x62f50] = function(S)
        -- 0x00062f50 SLLI
        S.R16 = BitAnd((S.R16 * 2147483648), 0xFFFFFFFF)
        -- 0x00062f54 LUI
        S.R15 = 0x7ff00000
        -- 0x00062f58 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062f5c OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R16, S.R15), 0xFFFFFFFF)
        -- 0x00062f60 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x00062f64 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00062f68 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00062f6c JAL
        S.pc = 0x62ba4
        return
end
EsoDoom.AotBlockInsnCounts[0x62f50] = 8

EsoDoom.AotBlocks[0x62f70] = function(S)
        -- 0x00062f70 SLLI
        S.R16 = BitAnd((S.R16 * 2147483648), 0xFFFFFFFF)
        -- 0x00062f74 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062f78 LUI
        S.R15 = 0x7ff00000
        -- 0x00062f7c OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R16, S.R15), 0xFFFFFFFF)
        -- 0x00062f80 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x00062f84 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00062f88 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00062f8c ADDI
        S.R28 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00062f90 CSRRS
        do local csr = S.bootState.CPU:ReadCSR(1)
          S.bootState.CPU:WriteCSR(1, EsoDoom.BitOr(csr, S.R28))
        end
        -- 0x00062f94 JAL
        S.pc = 0x62b60
        return
end
EsoDoom.AotBlockInsnCounts[0x62f70] = 10

EsoDoom.AotBlocks[0x62f7c] = function(S)
        -- 0x00062f7c OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R16, S.R15), 0xFFFFFFFF)
        -- 0x00062f80 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x00062f84 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00062f88 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00062f8c ADDI
        S.R28 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00062f90 CSRRS
        do local csr = S.bootState.CPU:ReadCSR(1)
          S.bootState.CPU:WriteCSR(1, EsoDoom.BitOr(csr, S.R28))
        end
        -- 0x00062f94 JAL
        S.pc = 0x62b60
        return
end
EsoDoom.AotBlockInsnCounts[0x62f7c] = 7

EsoDoom.AotBlocks[0x62f98] = function(S)
        -- 0x00062f98 ADD
        S.R5 = BitAnd((S.R17 + S.R5), 0xFFFFFFFF)
        -- 0x00062f9c LW
        S.R11 = S.mem[(S.R5 + (0))] or 0
        -- 0x00062fa0 ADDI
        S.R5 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00062fa4 SUB
        S.R5 = BitAnd((S.R5 - S.R14), 0xFFFFFFFF)
        -- 0x00062fa8 SLL
        S.R11 = BitAnd((S.R11 * 2^(S.R5 % 0x20)), 0xFFFFFFFF)
        -- 0x00062fac OR
        S.R30 = BitAnd(EsoDoom.BitOr(S.R30, S.R11), 0xFFFFFFFF)
        -- 0x00062fb0 BEQ
        if S.R12 == S.R10 then S.pc = 0x63150 else S.pc = 0x62fb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62f98] = 7

EsoDoom.AotBlocks[0x62fb4] = function(S)
        -- 0x00062fb4 SW
        S.mem[(S.R2 + (60))] = S.R8
        -- 0x00062fb8 ADDI
        S.R7 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062fbc LW
        S.R11 = S.mem[(S.R29 + (0))] or 0
        -- 0x00062fc0 LW
        S.R10 = S.mem[(S.R29 + (4))] or 0
        -- 0x00062fc4 ADDI
        S.R8 = BitAnd((S.R7 + (1)), 0xFFFFFFFF)
        -- 0x00062fc8 SRL
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, S.R14 % 0x20), 0xFFFFFFFF)
        -- 0x00062fcc SLL
        S.R10 = BitAnd((S.R10 * 2^(S.R5 % 0x20)), 0xFFFFFFFF)
        -- 0x00062fd0 OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x00062fd4 SW
        S.mem[(S.R15 + (0))] = S.R11
        -- 0x00062fd8 ADDI
        S.R29 = BitAnd((S.R29 + (4)), 0xFFFFFFFF)
        -- 0x00062fdc ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00062fe0 ADDI
        S.R7 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00062fe4 BLT
        do local a = S.R8; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x62fbc else S.pc = 0x62fe8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62fb4] = 13

EsoDoom.AotBlocks[0x62fbc] = function(S)
        -- 0x00062fbc LW
        S.R11 = S.mem[(S.R29 + (0))] or 0
        -- 0x00062fc0 LW
        S.R10 = S.mem[(S.R29 + (4))] or 0
        -- 0x00062fc4 ADDI
        S.R8 = BitAnd((S.R7 + (1)), 0xFFFFFFFF)
        -- 0x00062fc8 SRL
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, S.R14 % 0x20), 0xFFFFFFFF)
        -- 0x00062fcc SLL
        S.R10 = BitAnd((S.R10 * 2^(S.R5 % 0x20)), 0xFFFFFFFF)
        -- 0x00062fd0 OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x00062fd4 SW
        S.mem[(S.R15 + (0))] = S.R11
        -- 0x00062fd8 ADDI
        S.R29 = BitAnd((S.R29 + (4)), 0xFFFFFFFF)
        -- 0x00062fdc ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00062fe0 ADDI
        S.R7 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00062fe4 BLT
        do local a = S.R8; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x62fbc else S.pc = 0x62fe8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62fbc] = 11

EsoDoom.AotBlocks[0x62fe8] = function(S)
        -- 0x00062fe8 LW
        S.R8 = S.mem[(S.R2 + (60))] or 0
        -- 0x00062fec ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00062ff0 SUB
        S.R12 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00062ff4 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00062ff8 ADD
        S.R13 = BitAnd((S.R17 + S.R13), 0xFFFFFFFF)
        -- 0x00062ffc SRL
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R31, S.R14 % 0x20), 0xFFFFFFFF)
        -- 0x00063000 SW
        S.mem[(S.R13 + (0))] = S.R31
        -- 0x00063004 JAL
        S.pc = 0x62da8
        return
end
EsoDoom.AotBlockInsnCounts[0x62fe8] = 8

EsoDoom.AotBlocks[0x62ff4] = function(S)
        -- 0x00062ff4 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00062ff8 ADD
        S.R13 = BitAnd((S.R17 + S.R13), 0xFFFFFFFF)
        -- 0x00062ffc SRL
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R31, S.R14 % 0x20), 0xFFFFFFFF)
        -- 0x00063000 SW
        S.mem[(S.R13 + (0))] = S.R31
        -- 0x00063004 JAL
        S.pc = 0x62da8
        return
end
EsoDoom.AotBlockInsnCounts[0x62ff4] = 5

EsoDoom.AotBlocks[0x63008] = function(S)
        -- 0x00063008 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x0006300c ADDI
        S.R11 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00063010 BEQ
        if S.R13 == S.R11 then S.pc = 0x63208 else S.pc = 0x63014 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63008] = 3

EsoDoom.AotBlocks[0x63014] = function(S)
        -- 0x00063014 ADD
        S.R13 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00063018 SLTU
        S.R15 = (S.R13 < S.R15) and 1 or 0
        -- 0x0006301c ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00063020 ADDI
        S.R15 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00063024 SLLI
        S.R13 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x00063028 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x63190 else S.pc = 0x6302c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63014] = 6

EsoDoom.AotBlocks[0x6302c] = function(S)
        -- 0x0006302c ADDI
        S.R28 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00063030 ADDI
        S.R14 = BitAnd((S.R0 + (2047)), 0xFFFFFFFF)
        -- 0x00063034 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00063038 BEQ
        if S.R28 == S.R14 then S.pc = 0x62cac else S.pc = 0x6303c end
        return
end
EsoDoom.AotBlockInsnCounts[0x6302c] = 4

EsoDoom.AotBlocks[0x6303c] = function(S)
        -- 0x0006303c JAL
        S.pc = 0x62e48
        return
end
EsoDoom.AotBlockInsnCounts[0x6303c] = 1

EsoDoom.AotBlocks[0x63040] = function(S)
        -- 0x00063040 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00063044 BEQ
        if S.R6 == S.R15 then S.pc = 0x631a8 else S.pc = 0x63048 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63040] = 2

EsoDoom.AotBlocks[0x63048] = function(S)
        -- 0x00063048 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0006304c ADDI
        S.R12 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00063050 BEQ
        if S.R6 == S.R15 then S.pc = 0x63198 else S.pc = 0x63054 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63048] = 3

EsoDoom.AotBlocks[0x63054] = function(S)
        -- 0x00063054 ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00063058 ADDI
        S.R14 = BitAnd((S.R0 + (2046)), 0xFFFFFFFF)
        -- 0x0006305c ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00063060 JAL
        S.pc = 0x62e74
        return
end
EsoDoom.AotBlockInsnCounts[0x63054] = 4

EsoDoom.AotBlocks[0x63064] = function(S)
        -- 0x00063064 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00063068 JAL
        S.pc = 0x62cdc
        return
end
EsoDoom.AotBlockInsnCounts[0x63064] = 2

EsoDoom.AotBlocks[0x6306c] = function(S)
        -- 0x0006306c SLLI
        S.R14 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x00063070 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x630b4 else S.pc = 0x63074 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x6306c] = 2

EsoDoom.AotBlocks[0x63074] = function(S)
        -- 0x00063074 LUI
        S.R13 = 0xff800000
        -- 0x00063078 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0006307c AND
        S.R13 = EsoDoom.BitAnd(S.R12, S.R13)
        -- 0x00063080 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00063084 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00063088 JAL
        S.pc = 0x62c08
        return
end
EsoDoom.AotBlockInsnCounts[0x63074] = 6

EsoDoom.AotBlocks[0x6308c] = function(S)
        -- 0x0006308c ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00063090 BNE
        if S.R13 ~= S.R0 then S.pc = 0x62e5c else S.pc = 0x63094 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6308c] = 2

EsoDoom.AotBlocks[0x63094] = function(S)
        -- 0x00063094 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00063098 SLLI
        S.R14 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x0006309c BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x63134 else S.pc = 0x630a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63094] = 3

EsoDoom.AotBlocks[0x63098] = function(S)
        -- 0x00063098 SLLI
        S.R14 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x0006309c BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x63134 else S.pc = 0x630a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63098] = 2

EsoDoom.AotBlocks[0x630a0] = function(S)
        -- 0x000630a0 LUI
        S.R13 = 0xff800000
        -- 0x000630a4 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x000630a8 AND
        S.R13 = EsoDoom.BitAnd(S.R12, S.R13)
        -- 0x000630ac ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000630b0 JAL
        S.pc = 0x62c08
        return
end
EsoDoom.AotBlockInsnCounts[0x630a0] = 5

EsoDoom.AotBlocks[0x630b4] = function(S)
        -- 0x000630b4 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x000630b8 SLLI
        S.R13 = BitAnd((S.R12 * 512), 0xFFFFFFFF)
        -- 0x000630bc SLLI
        S.R15 = BitAnd((S.R12 * 536870912), 0xFFFFFFFF)
        -- 0x000630c0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x000630c4 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R13, 12), 0xFFFFFFFF)
        -- 0x000630c8 JAL
        S.pc = 0x62b90
        return
end
EsoDoom.AotBlockInsnCounts[0x630b4] = 6

EsoDoom.AotBlocks[0x630cc] = function(S)
        -- 0x000630cc BEQ
        if S.R16 == S.R0 then S.pc = 0x630ec else S.pc = 0x630d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x630cc] = 1

EsoDoom.AotBlocks[0x630d0] = function(S)
        -- 0x000630d0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000630d4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000630d8 JAL
        S.pc = 0x62e38
        return
end
EsoDoom.AotBlockInsnCounts[0x630d0] = 3

EsoDoom.AotBlocks[0x630dc] = function(S)
        -- 0x000630dc BNE
        if S.R16 ~= S.R0 then S.pc = 0x630ec else S.pc = 0x630e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x630dc] = 1

EsoDoom.AotBlocks[0x630e0] = function(S)
        -- 0x000630e0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000630e4 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000630e8 JAL
        S.pc = 0x62cdc
        return
end
EsoDoom.AotBlockInsnCounts[0x630e0] = 3

EsoDoom.AotBlocks[0x630ec] = function(S)
        -- 0x000630ec ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000630f0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000630f4 JAL
        S.pc = 0x62cdc
        return
end
EsoDoom.AotBlockInsnCounts[0x630ec] = 3

EsoDoom.AotBlocks[0x630f8] = function(S)
        -- 0x000630f8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000630fc BEQ
        if S.R16 == S.R0 then S.pc = 0x62ea4 else S.pc = 0x63100 end
        return
end
EsoDoom.AotBlockInsnCounts[0x630f8] = 2

EsoDoom.AotBlocks[0x63100] = function(S)
        -- 0x00063100 ADDI
        S.R13 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x00063104 SLTU
        S.R15 = (S.R13 < S.R15) and 1 or 0
        -- 0x00063108 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0006310c ADDI
        S.R15 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00063110 SLLI
        S.R13 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x00063114 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x62eac else S.pc = 0x63118 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63100] = 6

EsoDoom.AotBlocks[0x63118] = function(S)
        -- 0x00063118 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x0006311c SLLI
        S.R10 = BitAnd((S.R12 * 536870912), 0xFFFFFFFF)
        -- 0x00063120 SLLI
        S.R13 = BitAnd((S.R12 * 512), 0xFFFFFFFF)
        -- 0x00063124 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00063128 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x7ff)
        -- 0x0006312c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R13, 12), 0xFFFFFFFF)
        -- 0x00063130 JAL
        S.pc = 0x62c1c
        return
end
EsoDoom.AotBlockInsnCounts[0x63118] = 7

EsoDoom.AotBlocks[0x63134] = function(S)
        -- 0x00063134 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x00063138 SLLI
        S.R14 = BitAnd((S.R12 * 512), 0xFFFFFFFF)
        -- 0x0006313c SLLI
        S.R10 = BitAnd((S.R12 * 536870912), 0xFFFFFFFF)
        -- 0x00063140 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00063144 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R14, 12), 0xFFFFFFFF)
        -- 0x00063148 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0006314c JAL
        S.pc = 0x62c1c
        return
end
EsoDoom.AotBlockInsnCounts[0x63134] = 7

EsoDoom.AotBlocks[0x63150] = function(S)
        -- 0x00063150 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00063154 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00063158 JAL
        S.pc = 0x62ff4
        return
end
EsoDoom.AotBlockInsnCounts[0x63150] = 3

EsoDoom.AotBlocks[0x6315c] = function(S)
        -- 0x0006315c SLTIU
        S.R11 = (S.R11 < 0xfffffff8) and 1 or 0
        -- 0x00063160 SLTIU
        S.R11 = (S.R11 < 0x1) and 1 or 0
        -- 0x00063164 ADD
        S.R14 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x00063168 SLLI
        S.R11 = BitAnd((S.R14 * 128), 0xFFFFFFFF)
        -- 0x0006316c BGE
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x6335c else S.pc = 0x63170 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x6315c] = 5

EsoDoom.AotBlocks[0x63170] = function(S)
        -- 0x00063170 BEQ
        if S.R13 == S.R0 then S.pc = 0x6331c else S.pc = 0x63174 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63170] = 1

EsoDoom.AotBlocks[0x63174] = function(S)
        -- 0x00063174 ADDI
        S.R14 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x00063178 SLTU
        S.R15 = (S.R14 < S.R15) and 1 or 0
        -- 0x0006317c ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00063180 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00063184 SLLI
        S.R14 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x00063188 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x63324 else S.pc = 0x6318c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63174] = 6

EsoDoom.AotBlocks[0x63184] = function(S)
        -- 0x00063184 SLLI
        S.R14 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x00063188 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x63324 else S.pc = 0x6318c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63184] = 2

EsoDoom.AotBlocks[0x6318c] = function(S)
        -- 0x0006318c ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00063190 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00063194 JAL
        S.pc = 0x63118
        return
end
EsoDoom.AotBlockInsnCounts[0x6318c] = 3

EsoDoom.AotBlocks[0x63190] = function(S)
        -- 0x00063190 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00063194 JAL
        S.pc = 0x63118
        return
end
EsoDoom.AotBlockInsnCounts[0x63190] = 2

EsoDoom.AotBlocks[0x63198] = function(S)
        -- 0x00063198 ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0006319c ADDI
        S.R14 = BitAnd((S.R0 + (2046)), 0xFFFFFFFF)
        -- 0x000631a0 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000631a4 JAL
        S.pc = 0x62ea0
        return
end
EsoDoom.AotBlockInsnCounts[0x63198] = 4

EsoDoom.AotBlocks[0x631a8] = function(S)
        -- 0x000631a8 ADDI
        S.R12 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000631ac ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000631b0 ADDI
        S.R14 = BitAnd((S.R0 + (2046)), 0xFFFFFFFF)
        -- 0x000631b4 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000631b8 BEQ
        if S.R16 == S.R0 then S.pc = 0x62ea4 else S.pc = 0x631bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x631a8] = 5

EsoDoom.AotBlocks[0x631bc] = function(S)
        -- 0x000631bc JAL
        S.pc = 0x63100
        return
end
EsoDoom.AotBlockInsnCounts[0x631bc] = 1

EsoDoom.AotBlocks[0x631c0] = function(S)
        -- 0x000631c0 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000631c4 JAL
        S.pc = 0x63118
        return
end
EsoDoom.AotBlockInsnCounts[0x631c0] = 2

EsoDoom.AotBlocks[0x631c8] = function(S)
        -- 0x000631c8 BEQ
        if S.R16 == S.R0 then S.pc = 0x62e38 else S.pc = 0x631cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x631c8] = 1

EsoDoom.AotBlocks[0x631cc] = function(S)
        -- 0x000631cc ADDI
        S.R14 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x000631d0 SLTU
        S.R15 = (S.R14 < S.R15) and 1 or 0
        -- 0x000631d4 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x000631d8 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000631dc JAL
        S.pc = 0x62e38
        return
end
EsoDoom.AotBlockInsnCounts[0x631cc] = 5

EsoDoom.AotBlocks[0x631e0] = function(S)
        -- 0x000631e0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x000631e4 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000631e8 BEQ
        if S.R14 == S.R13 then S.pc = 0x62e38 else S.pc = 0x631ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x631e0] = 3

EsoDoom.AotBlocks[0x631ec] = function(S)
        -- 0x000631ec ADD
        S.R14 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000631f0 SLTU
        S.R15 = (S.R14 < S.R15) and 1 or 0
        -- 0x000631f4 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x000631f8 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000631fc JAL
        S.pc = 0x62e38
        return
end
EsoDoom.AotBlockInsnCounts[0x631ec] = 5

EsoDoom.AotBlocks[0x63200] = function(S)
        -- 0x00063200 BNE
        if S.R16 ~= S.R0 then S.pc = 0x62e38 else S.pc = 0x63204 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63200] = 1

EsoDoom.AotBlocks[0x63204] = function(S)
        -- 0x00063204 JAL
        S.pc = 0x631cc
        return
end
EsoDoom.AotBlockInsnCounts[0x63204] = 1

EsoDoom.AotBlocks[0x63208] = function(S)
        -- 0x00063208 SLLI
        S.R13 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x0006320c BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x6302c else S.pc = 0x63210 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63208] = 2

EsoDoom.AotBlocks[0x63210] = function(S)
        -- 0x00063210 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00063214 JAL
        S.pc = 0x63118
        return
end
EsoDoom.AotBlockInsnCounts[0x63210] = 2

EsoDoom.AotBlocks[0x63218] = function(S)
        -- 0x00063218 BNE
        if S.R16 ~= S.R0 then S.pc = 0x632c4 else S.pc = 0x6321c end
        return
end
EsoDoom.AotBlockInsnCounts[0x63218] = 1

EsoDoom.AotBlocks[0x6321c] = function(S)
        -- 0x0006321c SLLI
        S.R11 = BitAnd((S.R14 * 128), 0xFFFFFFFF)
        -- 0x00063220 BGE
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x6323c else S.pc = 0x63224 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x6321c] = 2

EsoDoom.AotBlocks[0x63224] = function(S)
        -- 0x00063224 BEQ
        if S.R13 == S.R0 then S.pc = 0x6331c else S.pc = 0x63228 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63224] = 1

EsoDoom.AotBlocks[0x63228] = function(S)
        -- 0x00063228 SLLI
        S.R14 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x0006322c BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x6318c else S.pc = 0x63230 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63228] = 2

EsoDoom.AotBlocks[0x63230] = function(S)
        -- 0x00063230 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00063234 ADDI
        S.R11 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x00063238 JAL
        S.pc = 0x62e48
        return
end
EsoDoom.AotBlockInsnCounts[0x63230] = 3

EsoDoom.AotBlocks[0x6323c] = function(S)
        -- 0x0006323c BNE
        if S.R13 ~= S.R0 then S.pc = 0x62e38 else S.pc = 0x63240 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6323c] = 1

EsoDoom.AotBlocks[0x63240] = function(S)
        -- 0x00063240 SLLI
        S.R14 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x00063244 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x62cdc else S.pc = 0x63248 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63240] = 2

EsoDoom.AotBlocks[0x63248] = function(S)
        -- 0x00063248 LUI
        S.R13 = 0xff800000
        -- 0x0006324c ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00063250 AND
        S.R13 = EsoDoom.BitAnd(S.R12, S.R13)
        -- 0x00063254 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00063258 ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0006325c JAL
        S.pc = 0x62c08
        return
end
EsoDoom.AotBlockInsnCounts[0x63248] = 6

EsoDoom.AotBlocks[0x63254] = function(S)
        -- 0x00063254 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00063258 ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0006325c JAL
        S.pc = 0x62c08
        return
end
EsoDoom.AotBlockInsnCounts[0x63254] = 3

EsoDoom.AotBlocks[0x63260] = function(S)
        -- 0x00063260 ANDI
        S.R17 = EsoDoom.BitAnd(S.R11, 0xf)
        -- 0x00063264 ADDI
        S.R10 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00063268 BEQ
        if S.R17 == S.R10 then S.pc = 0x63384 else S.pc = 0x6326c end
        return
end
EsoDoom.AotBlockInsnCounts[0x63260] = 3

EsoDoom.AotBlocks[0x6326c] = function(S)
        -- 0x0006326c SLTIU
        S.R11 = (S.R11 < 0xfffffffc) and 1 or 0
        -- 0x00063270 SLTIU
        S.R11 = (S.R11 < 0x1) and 1 or 0
        -- 0x00063274 ADD
        S.R14 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x00063278 SLLI
        S.R11 = BitAnd((S.R14 * 128), 0xFFFFFFFF)
        -- 0x0006327c BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x63364 else S.pc = 0x63280 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x6326c] = 5

EsoDoom.AotBlocks[0x63280] = function(S)
        -- 0x00063280 BEQ
        if S.R13 == S.R0 then S.pc = 0x63240 else S.pc = 0x63284 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63280] = 1

EsoDoom.AotBlocks[0x63284] = function(S)
        -- 0x00063284 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x00063288 BEQ
        if S.R14 == S.R10 then S.pc = 0x62e38 else S.pc = 0x6328c end
        return
end
EsoDoom.AotBlockInsnCounts[0x63284] = 2

EsoDoom.AotBlocks[0x6328c] = function(S)
        -- 0x0006328c ADDI
        S.R14 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00063290 SLTU
        S.R15 = (S.R14 < S.R15) and 1 or 0
        -- 0x00063294 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00063298 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0006329c JAL
        S.pc = 0x62e38
        return
end
EsoDoom.AotBlockInsnCounts[0x6328c] = 5

EsoDoom.AotBlocks[0x632a0] = function(S)
        -- 0x000632a0 BEQ
        if S.R16 == S.R0 then S.pc = 0x6315c else S.pc = 0x632a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x632a0] = 1

EsoDoom.AotBlocks[0x632a4] = function(S)
        -- 0x000632a4 SLLI
        S.R11 = BitAnd((S.R14 * 128), 0xFFFFFFFF)
        -- 0x000632a8 BGE
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x6323c else S.pc = 0x632ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x632a4] = 2

EsoDoom.AotBlocks[0x632ac] = function(S)
        -- 0x000632ac SLLI
        S.R14 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x000632b0 BEQ
        if S.R13 == S.R0 then S.pc = 0x632e0 else S.pc = 0x632b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x632ac] = 2

EsoDoom.AotBlocks[0x632b4] = function(S)
        -- 0x000632b4 ADDI
        S.R11 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x000632b8 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x62e48 else S.pc = 0x632bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x632b4] = 2

EsoDoom.AotBlocks[0x632bc] = function(S)
        -- 0x000632bc ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000632c0 JAL
        S.pc = 0x63118
        return
end
EsoDoom.AotBlockInsnCounts[0x632bc] = 2

EsoDoom.AotBlocks[0x632c4] = function(S)
        -- 0x000632c4 SLTIU
        S.R11 = (S.R11 < 0xfffffff8) and 1 or 0
        -- 0x000632c8 SLTIU
        S.R11 = (S.R11 < 0x1) and 1 or 0
        -- 0x000632cc ADD
        S.R14 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x000632d0 SLLI
        S.R11 = BitAnd((S.R14 * 128), 0xFFFFFFFF)
        -- 0x000632d4 BGE
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x6335c else S.pc = 0x632d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x632c4] = 5

EsoDoom.AotBlocks[0x632d8] = function(S)
        -- 0x000632d8 BNE
        if S.R13 ~= S.R0 then S.pc = 0x63174 else S.pc = 0x632dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x632d8] = 1

EsoDoom.AotBlocks[0x632dc] = function(S)
        -- 0x000632dc SLLI
        S.R14 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x000632e0 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x632fc else S.pc = 0x632e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x632dc] = 2

EsoDoom.AotBlocks[0x632e0] = function(S)
        -- 0x000632e0 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x632fc else S.pc = 0x632e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x632e0] = 1

EsoDoom.AotBlocks[0x632e4] = function(S)
        -- 0x000632e4 LUI
        S.R13 = 0xff800000
        -- 0x000632e8 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x000632ec AND
        S.R13 = EsoDoom.BitAnd(S.R12, S.R13)
        -- 0x000632f0 ADDI
        S.R11 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x000632f4 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000632f8 JAL
        S.pc = 0x62c08
        return
end
EsoDoom.AotBlockInsnCounts[0x632e4] = 6

EsoDoom.AotBlocks[0x632fc] = function(S)
        -- 0x000632fc SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x00063300 SLLI
        S.R14 = BitAnd((S.R12 * 536870912), 0xFFFFFFFF)
        -- 0x00063304 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00063308 SLLI
        S.R15 = BitAnd((S.R12 * 512), 0xFFFFFFFF)
        -- 0x0006330c SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R15, 12), 0xFFFFFFFF)
        -- 0x00063310 ADDI
        S.R16 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00063314 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00063318 JAL
        S.pc = 0x62cf8
        return
end
EsoDoom.AotBlockInsnCounts[0x632fc] = 8

EsoDoom.AotBlocks[0x6331c] = function(S)
        -- 0x0006331c SLLI
        S.R14 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x00063320 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x6333c else S.pc = 0x63324 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x6331c] = 2

EsoDoom.AotBlocks[0x63324] = function(S)
        -- 0x00063324 LUI
        S.R13 = 0xff800000
        -- 0x00063328 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0006332c ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00063330 AND
        S.R13 = EsoDoom.BitAnd(S.R12, S.R13)
        -- 0x00063334 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00063338 JAL
        S.pc = 0x62c08
        return
end
EsoDoom.AotBlockInsnCounts[0x63324] = 6

EsoDoom.AotBlocks[0x6333c] = function(S)
        -- 0x0006333c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x00063340 SLLI
        S.R14 = BitAnd((S.R12 * 536870912), 0xFFFFFFFF)
        -- 0x00063344 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00063348 SLLI
        S.R15 = BitAnd((S.R12 * 512), 0xFFFFFFFF)
        -- 0x0006334c SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R15, 12), 0xFFFFFFFF)
        -- 0x00063350 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00063354 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00063358 JAL
        S.pc = 0x62cf8
        return
end
EsoDoom.AotBlockInsnCounts[0x6333c] = 8

EsoDoom.AotBlocks[0x6335c] = function(S)
        -- 0x0006335c BNE
        if S.R13 ~= S.R0 then S.pc = 0x631cc else S.pc = 0x63360 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6335c] = 1

EsoDoom.AotBlocks[0x63360] = function(S)
        -- 0x00063360 JAL
        S.pc = 0x63240
        return
end
EsoDoom.AotBlockInsnCounts[0x63360] = 1

EsoDoom.AotBlocks[0x63364] = function(S)
        -- 0x00063364 BEQ
        if S.R13 == S.R0 then S.pc = 0x6331c else S.pc = 0x63368 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63364] = 1

EsoDoom.AotBlocks[0x63368] = function(S)
        -- 0x00063368 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x0006336c BEQ
        if S.R14 == S.R10 then S.pc = 0x63184 else S.pc = 0x63370 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63368] = 2

EsoDoom.AotBlocks[0x63370] = function(S)
        -- 0x00063370 ADDI
        S.R14 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00063374 SLTU
        S.R15 = (S.R14 < S.R15) and 1 or 0
        -- 0x00063378 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0006337c ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00063380 JAL
        S.pc = 0x63184
        return
end
EsoDoom.AotBlockInsnCounts[0x63370] = 5

EsoDoom.AotBlocks[0x63384] = function(S)
        -- 0x00063384 SLLI
        S.R11 = BitAnd((S.R14 * 128), 0xFFFFFFFF)
        -- 0x00063388 BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x6339c else S.pc = 0x6338c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63384] = 2

EsoDoom.AotBlocks[0x6338c] = function(S)
        -- 0x0006338c BEQ
        if S.R13 == S.R0 then S.pc = 0x63240 else S.pc = 0x63390 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6338c] = 1

EsoDoom.AotBlocks[0x63390] = function(S)
        -- 0x00063390 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x00063394 BNE
        if S.R14 ~= S.R17 then S.pc = 0x6328c else S.pc = 0x63398 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63390] = 2

EsoDoom.AotBlocks[0x63398] = function(S)
        -- 0x00063398 JAL
        S.pc = 0x62e38
        return
end
EsoDoom.AotBlockInsnCounts[0x63398] = 1

EsoDoom.AotBlocks[0x6339c] = function(S)
        -- 0x0006339c BEQ
        if S.R13 == S.R0 then S.pc = 0x6331c else S.pc = 0x633a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6339c] = 1

EsoDoom.AotBlocks[0x633a0] = function(S)
        -- 0x000633a0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x000633a4 BNE
        if S.R14 ~= S.R17 then S.pc = 0x63370 else S.pc = 0x633a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x633a0] = 2

EsoDoom.AotBlocks[0x633a8] = function(S)
        -- 0x000633a8 JAL
        S.pc = 0x63184
        return
end
EsoDoom.AotBlockInsnCounts[0x633a8] = 1

EsoDoom.AotBlocks[0x633ac] = function(S)
        -- 0x000633ac ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000633b0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000633b4 ANDI
        S.R13 = EsoDoom.BitAnd(S.R11, 0x1)
        -- 0x000633b8 BEQ
        if S.R13 == S.R0 then S.pc = 0x633c0 else S.pc = 0x633bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x633ac] = 4

EsoDoom.AotBlocks[0x633b4] = function(S)
        -- 0x000633b4 ANDI
        S.R13 = EsoDoom.BitAnd(S.R11, 0x1)
        -- 0x000633b8 BEQ
        if S.R13 == S.R0 then S.pc = 0x633c0 else S.pc = 0x633bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x633b4] = 2

EsoDoom.AotBlocks[0x633bc] = function(S)
        -- 0x000633bc ADD
        S.R10 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x000633c0 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 1), 0xFFFFFFFF)
        -- 0x000633c4 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x000633c8 BNE
        if S.R11 ~= S.R0 then S.pc = 0x633b4 else S.pc = 0x633cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x633bc] = 4

EsoDoom.AotBlocks[0x633c0] = function(S)
        -- 0x000633c0 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 1), 0xFFFFFFFF)
        -- 0x000633c4 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x000633c8 BNE
        if S.R11 ~= S.R0 then S.pc = 0x633b4 else S.pc = 0x633cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x633c0] = 3

EsoDoom.AotBlocks[0x633cc] = function(S)
        -- 0x000633cc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x633cc] = 1

EsoDoom.AotBlocks[0x633d0] = function(S)
        -- 0x000633d0 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000633d4 ADDI
        S.R5 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000633d8 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000633dc ADDI
        S.R7 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000633e0 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000633e4 ADDI
        S.R14 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000633e8 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000633ec ADDI
        S.R6 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000633f0 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000633f4 ADD
        S.R17 = BitAnd((S.R16 + S.R13), 0xFFFFFFFF)
        -- 0x000633f8 ANDI
        S.R29 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x000633fc ADD
        S.R30 = BitAnd((S.R6 + S.R15), 0xFFFFFFFF)
        -- 0x00063400 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00063404 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 1), 0xFFFFFFFF)
        -- 0x00063408 SLTU
        S.R31 = (S.R17 < S.R16) and 1 or 0
        -- 0x0006340c SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00063410 BEQ
        if S.R29 == S.R0 then S.pc = 0x6341c else S.pc = 0x63414 end
        return
end
EsoDoom.AotBlockInsnCounts[0x633d0] = 17

EsoDoom.AotBlocks[0x633f4] = function(S)
        -- 0x000633f4 ADD
        S.R17 = BitAnd((S.R16 + S.R13), 0xFFFFFFFF)
        -- 0x000633f8 ANDI
        S.R29 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x000633fc ADD
        S.R30 = BitAnd((S.R6 + S.R15), 0xFFFFFFFF)
        -- 0x00063400 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00063404 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 1), 0xFFFFFFFF)
        -- 0x00063408 SLTU
        S.R31 = (S.R17 < S.R16) and 1 or 0
        -- 0x0006340c SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00063410 BEQ
        if S.R29 == S.R0 then S.pc = 0x6341c else S.pc = 0x63414 end
        return
end
EsoDoom.AotBlockInsnCounts[0x633f4] = 8

EsoDoom.AotBlocks[0x63414] = function(S)
        -- 0x00063414 ADDI
        S.R16 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00063418 ADD
        S.R6 = BitAnd((S.R31 + S.R30), 0xFFFFFFFF)
        -- 0x0006341c SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00063420 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R28), 0xFFFFFFFF)
        -- 0x00063424 BNE
        if S.R14 ~= S.R0 then S.pc = 0x633f4 else S.pc = 0x63428 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63414] = 5

EsoDoom.AotBlocks[0x6341c] = function(S)
        -- 0x0006341c SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00063420 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R28), 0xFFFFFFFF)
        -- 0x00063424 BNE
        if S.R14 ~= S.R0 then S.pc = 0x633f4 else S.pc = 0x63428 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6341c] = 3

EsoDoom.AotBlocks[0x63428] = function(S)
        -- 0x00063428 BEQ
        if S.R11 == S.R0 then S.pc = 0x63438 else S.pc = 0x6342c end
        return
end
EsoDoom.AotBlockInsnCounts[0x63428] = 1

EsoDoom.AotBlocks[0x6342c] = function(S)
        -- 0x0006342c ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00063430 JAL
        S.R1 = 0x63434
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x6342c] = 2

EsoDoom.AotBlocks[0x63434] = function(S)
        -- 0x00063434 ADD
        S.R6 = BitAnd((S.R10 + S.R6), 0xFFFFFFFF)
        -- 0x00063438 BEQ
        if S.R5 == S.R0 then S.pc = 0x6344c else S.pc = 0x6343c end
        return
end
EsoDoom.AotBlockInsnCounts[0x63434] = 2

EsoDoom.AotBlocks[0x63438] = function(S)
        -- 0x00063438 BEQ
        if S.R5 == S.R0 then S.pc = 0x6344c else S.pc = 0x6343c end
        return
end
EsoDoom.AotBlockInsnCounts[0x63438] = 1

EsoDoom.AotBlocks[0x6343c] = function(S)
        -- 0x0006343c ADDI
        S.R10 = BitAnd((S.R7 + (0)), 0xFFFFFFFF)
        -- 0x00063440 ADDI
        S.R11 = BitAnd((S.R5 + (0)), 0xFFFFFFFF)
        -- 0x00063444 JAL
        S.R1 = 0x63448
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x6343c] = 3

EsoDoom.AotBlocks[0x63448] = function(S)
        -- 0x00063448 ADD
        S.R6 = BitAnd((S.R10 + S.R6), 0xFFFFFFFF)
        -- 0x0006344c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00063450 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00063454 ADDI
        S.R11 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x00063458 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0006345c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63448] = 6

EsoDoom.AotBlocks[0x6344c] = function(S)
        -- 0x0006344c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00063450 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00063454 ADDI
        S.R11 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x00063458 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0006345c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6344c] = 5

EsoDoom.AotBlocks[0x63460] = function(S)
        -- 0x00063460 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x634c0 else S.pc = 0x63464 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63460] = 1

EsoDoom.AotBlocks[0x63464] = function(S)
        -- 0x00063464 BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x634d0 else S.pc = 0x63468 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63464] = 1

EsoDoom.AotBlocks[0x63468] = function(S)
        -- 0x00063468 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0006346c ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00063470 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00063474 BEQ
        if S.R12 == S.R0 then S.pc = 0x634ac else S.pc = 0x63478 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63468] = 4

EsoDoom.AotBlocks[0x63478] = function(S)
        -- 0x00063478 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0006347c BGEU
        if S.R12 >= S.R11 then S.pc = 0x63490 else S.pc = 0x63480 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63478] = 2

EsoDoom.AotBlocks[0x63480] = function(S)
        -- 0x00063480 BGE
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x63490 else S.pc = 0x63484 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63480] = 1

EsoDoom.AotBlocks[0x63484] = function(S)
        -- 0x00063484 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x00063488 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0006348c BLTU
        if S.R12 < S.R11 then S.pc = 0x63480 else S.pc = 0x63490 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63484] = 3

EsoDoom.AotBlocks[0x63490] = function(S)
        -- 0x00063490 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00063494 BLTU
        if S.R11 < S.R12 then S.pc = 0x634a0 else S.pc = 0x63498 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63490] = 2

EsoDoom.AotBlocks[0x63494] = function(S)
        -- 0x00063494 BLTU
        if S.R11 < S.R12 then S.pc = 0x634a0 else S.pc = 0x63498 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63494] = 1

EsoDoom.AotBlocks[0x63498] = function(S)
        -- 0x00063498 SUB
        S.R11 = BitAnd((S.R11 - S.R12), 0xFFFFFFFF)
        -- 0x0006349c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R13), 0xFFFFFFFF)
        -- 0x000634a0 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 1), 0xFFFFFFFF)
        -- 0x000634a4 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 1), 0xFFFFFFFF)
        -- 0x000634a8 BNE
        if S.R13 ~= S.R0 then S.pc = 0x63494 else S.pc = 0x634ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x63498] = 5

EsoDoom.AotBlocks[0x634a0] = function(S)
        -- 0x000634a0 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 1), 0xFFFFFFFF)
        -- 0x000634a4 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 1), 0xFFFFFFFF)
        -- 0x000634a8 BNE
        if S.R13 ~= S.R0 then S.pc = 0x63494 else S.pc = 0x634ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x634a0] = 3

EsoDoom.AotBlocks[0x634ac] = function(S)
        -- 0x000634ac JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x634ac] = 1

EsoDoom.AotBlocks[0x634b0] = function(S)
        -- 0x000634b0 ADDI
        S.R5 = BitAnd((S.R1 + (0)), 0xFFFFFFFF)
        -- 0x000634b4 JAL
        S.R1 = 0x634b8
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x634b0] = 2

EsoDoom.AotBlocks[0x634b8] = function(S)
        -- 0x000634b8 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000634bc JALR
        do local t = S.R5 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x634b8] = 2

EsoDoom.AotBlocks[0x634c0] = function(S)
        -- 0x000634c0 SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x000634c4 BLT
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x634d4 else S.pc = 0x634c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x634c0] = 2

EsoDoom.AotBlocks[0x634c8] = function(S)
        -- 0x000634c8 SUB
        S.R11 = BitAnd((S.R0 - S.R11), 0xFFFFFFFF)
        -- 0x000634cc JAL
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x634c8] = 2

EsoDoom.AotBlocks[0x634d0] = function(S)
        -- 0x000634d0 SUB
        S.R11 = BitAnd((S.R0 - S.R11), 0xFFFFFFFF)
        -- 0x000634d4 ADDI
        S.R5 = BitAnd((S.R1 + (0)), 0xFFFFFFFF)
        -- 0x000634d8 JAL
        S.R1 = 0x634dc
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x634d0] = 3

EsoDoom.AotBlocks[0x634d4] = function(S)
        -- 0x000634d4 ADDI
        S.R5 = BitAnd((S.R1 + (0)), 0xFFFFFFFF)
        -- 0x000634d8 JAL
        S.R1 = 0x634dc
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x634d4] = 2

EsoDoom.AotBlocks[0x634dc] = function(S)
        -- 0x000634dc SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x000634e0 JALR
        do local t = S.R5 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x634dc] = 2

EsoDoom.AotBlocks[0x634e4] = function(S)
        -- 0x000634e4 ADDI
        S.R5 = BitAnd((S.R1 + (0)), 0xFFFFFFFF)
        -- 0x000634e8 BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x634fc else S.pc = 0x634ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x634e4] = 2

EsoDoom.AotBlocks[0x634ec] = function(S)
        -- 0x000634ec BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x63504 else S.pc = 0x634f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x634ec] = 1

