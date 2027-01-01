-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x1e43c] = function(S)
        -- 0x0001e43c LUI
        S.R15 = 0x484000
        -- 0x0001e440 ADDI
        S.R13 = BitAnd((S.R15 + (524)), 0xFFFFFFFF)
        -- 0x0001e444 LW
        S.R15 = S.mem[(S.R3 + (-1104))] or 0
        -- 0x0001e448 LUI
        S.R12 = 0x80000000
        -- 0x0001e44c ADDI
        S.R12 = BitAnd((S.R12 + (7)), 0xFFFFFFFF)
        -- 0x0001e450 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R12)
        -- 0x0001e454 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1e464 else S.pc = 0x1e458 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e43c] = 7

EsoDoom.AotBlocks[0x1e444] = function(S)
        -- 0x0001e444 LW
        S.R15 = S.mem[(S.R3 + (-1104))] or 0
        -- 0x0001e448 LUI
        S.R12 = 0x80000000
        -- 0x0001e44c ADDI
        S.R12 = BitAnd((S.R12 + (7)), 0xFFFFFFFF)
        -- 0x0001e450 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R12)
        -- 0x0001e454 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1e464 else S.pc = 0x1e458 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e444] = 5

EsoDoom.AotBlocks[0x1e458] = function(S)
        -- 0x0001e458 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001e45c ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0xfffffff8), 0xFFFFFFFF)
        -- 0x0001e460 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001e464 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001e468 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0001e46c LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001e470 LUI
        S.R12 = 0x69000
        -- 0x0001e474 LUI
        S.R15 = 0x499000
        -- 0x0001e478 ADDI
        S.R12 = BitAnd((S.R12 + (-692)), 0xFFFFFFFF)
        -- 0x0001e47c ADDI
        S.R10 = BitAnd((S.R15 + (-1356)), 0xFFFFFFFF)
        -- 0x0001e480 ADDI
        S.R11 = BitAnd((S.R0 + (160)), 0xFFFFFFFF)
        -- 0x0001e484 SW
        S.mem[(S.R2 + (24))] = S.R6
        -- 0x0001e488 SW
        S.mem[(S.R2 + (20))] = S.R17
        -- 0x0001e48c SW
        S.mem[(S.R2 + (16))] = S.R16
        -- 0x0001e490 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0001e494 JAL
        S.R1 = 0x1e498
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x1e458] = 16

EsoDoom.AotBlocks[0x1e464] = function(S)
        -- 0x0001e464 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001e468 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0001e46c LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001e470 LUI
        S.R12 = 0x69000
        -- 0x0001e474 LUI
        S.R15 = 0x499000
        -- 0x0001e478 ADDI
        S.R12 = BitAnd((S.R12 + (-692)), 0xFFFFFFFF)
        -- 0x0001e47c ADDI
        S.R10 = BitAnd((S.R15 + (-1356)), 0xFFFFFFFF)
        -- 0x0001e480 ADDI
        S.R11 = BitAnd((S.R0 + (160)), 0xFFFFFFFF)
        -- 0x0001e484 SW
        S.mem[(S.R2 + (24))] = S.R6
        -- 0x0001e488 SW
        S.mem[(S.R2 + (20))] = S.R17
        -- 0x0001e48c SW
        S.mem[(S.R2 + (16))] = S.R16
        -- 0x0001e490 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0001e494 JAL
        S.R1 = 0x1e498
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x1e464] = 13

EsoDoom.AotBlocks[0x1e498] = function(S)
        -- 0x0001e498 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001e49c LW
        S.R17 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001e4a0 LW
        S.R6 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001e4a4 LW
        S.R11 = S.mem[(S.R3 + (-536))] or 0
        -- 0x0001e4a8 LW
        S.R16 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001e4ac LUI
        S.R15 = 0x499000
        -- 0x0001e4b0 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001e4b4 ADDI
        S.R15 = BitAnd((S.R15 + (-1356)), 0xFFFFFFFF)
        -- 0x0001e4b8 SW
        S.mem[(S.R3 + (-512))] = S.R13
        -- 0x0001e4bc SW
        S.mem[(S.R3 + (-516))] = S.R17
        -- 0x0001e4c0 SW
        S.mem[(S.R3 + (-504))] = S.R15
        -- 0x0001e4c4 SW
        S.mem[(S.R3 + (-500))] = S.R13
        -- 0x0001e4c8 SW
        S.mem[(S.R3 + (-536))] = S.R13
        -- 0x0001e4cc SW
        S.mem[(S.R3 + (-508))] = S.R11
        -- 0x0001e4d0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001e4d4 JAL
        S.pc = 0x1e0cc
        return
end
EsoDoom.AotBlockInsnCounts[0x1e498] = 16

EsoDoom.AotBlocks[0x1e4d8] = function(S)
        -- 0x0001e4d8 LW
        S.R11 = S.mem[(S.R3 + (-1596))] or 0
        -- 0x0001e4dc BEQ
        if S.R11 == S.R15 then S.pc = 0x1e8b0 else S.pc = 0x1e4e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e4d8] = 2

EsoDoom.AotBlocks[0x1e4e0] = function(S)
        -- 0x0001e4e0 LW
        S.R11 = S.mem[(S.R3 + (-1592))] or 0
        -- 0x0001e4e4 BEQ
        if S.R11 == S.R15 then S.pc = 0x1e914 else S.pc = 0x1e4e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e4e0] = 2

EsoDoom.AotBlocks[0x1e4e8] = function(S)
        -- 0x0001e4e8 LW
        S.R11 = S.mem[(S.R3 + (-1600))] or 0
        -- 0x0001e4ec BEQ
        if S.R11 == S.R15 then S.pc = 0x1e964 else S.pc = 0x1e4f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e4e8] = 2

EsoDoom.AotBlocks[0x1e4f0] = function(S)
        -- 0x0001e4f0 LW
        S.R11 = S.mem[(S.R3 + (-1604))] or 0
        -- 0x0001e4f4 BEQ
        if S.R11 == S.R15 then S.pc = 0x1e9a4 else S.pc = 0x1e4f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e4f0] = 2

EsoDoom.AotBlocks[0x1e4f8] = function(S)
        -- 0x0001e4f8 LW
        S.R11 = S.mem[(S.R3 + (-1612))] or 0
        -- 0x0001e4fc BEQ
        if S.R11 == S.R15 then S.pc = 0x1ea40 else S.pc = 0x1e500 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e4f8] = 2

EsoDoom.AotBlocks[0x1e500] = function(S)
        -- 0x0001e500 LW
        S.R11 = S.mem[(S.R3 + (-1588))] or 0
        -- 0x0001e504 BEQ
        if S.R11 == S.R15 then S.pc = 0x1eb68 else S.pc = 0x1e508 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e500] = 2

EsoDoom.AotBlocks[0x1e508] = function(S)
        -- 0x0001e508 LW
        S.R14 = S.mem[(S.R3 + (-1608))] or 0
        -- 0x0001e50c BEQ
        if S.R14 == S.R15 then S.pc = 0x1ebbc else S.pc = 0x1e510 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e508] = 2

EsoDoom.AotBlocks[0x1e510] = function(S)
        -- 0x0001e510 BNE
        if S.R13 ~= S.R0 then S.pc = 0x1e530 else S.pc = 0x1e514 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e510] = 1

EsoDoom.AotBlocks[0x1e514] = function(S)
        -- 0x0001e514 ADDI
        S.R14 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x0001e518 BEQ
        if S.R15 == S.R14 then S.pc = 0x1e530 else S.pc = 0x1e51c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e514] = 2

EsoDoom.AotBlocks[0x1e51c] = function(S)
        -- 0x0001e51c ADDI
        S.R14 = BitAnd((S.R0 + (186)), 0xFFFFFFFF)
        -- 0x0001e520 BEQ
        if S.R15 == S.R14 then S.pc = 0x1e530 else S.pc = 0x1e524 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e51c] = 2

EsoDoom.AotBlocks[0x1e524] = function(S)
        -- 0x0001e524 ADDI
        S.R15 = BitAnd((S.R15 + (-197)), 0xFFFFFFFF)
        -- 0x0001e528 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001e52c BLTU
        if S.R14 < S.R15 then S.pc = 0x1e02c else S.pc = 0x1e530 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e524] = 3

EsoDoom.AotBlocks[0x1e530] = function(S)
        -- 0x0001e530 LW
        S.R6 = S.mem[(S.R3 + (-548))] or 0
        -- 0x0001e534 LH
        do local a = S.R3 + (-540); local m = a % 4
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
        -- 0x0001e538 LH
        do local a = S.R6 + (0); local m = a % 4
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
        -- 0x0001e53c ADDI
        S.R14 = BitAnd((S.R17 + (1)), 0xFFFFFFFF)
        -- 0x0001e540 BGE
        do local a = S.R14; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1e9e4 else S.pc = 0x1e544 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e530] = 5

EsoDoom.AotBlocks[0x1e544] = function(S)
        -- 0x0001e544 LW
        S.R15 = S.mem[(S.R6 + (8))] or 0
        -- 0x0001e548 SLLI
        S.R10 = BitAnd((S.R17 * 4), 0xFFFFFFFF)
        -- 0x0001e54c ADD
        S.R10 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x0001e550 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0001e554 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0001e558 ADDI
        S.R15 = BitAnd((S.R15 + (36)), 0xFFFFFFFF)
        -- 0x0001e55c JAL
        S.pc = 0x1e568
        return
end
EsoDoom.AotBlockInsnCounts[0x1e544] = 7

EsoDoom.AotBlocks[0x1e560] = function(S)
        -- 0x0001e560 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0001e564 BEQ
        if S.R16 == S.R14 then S.pc = 0x1e9e4 else S.pc = 0x1e568 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e560] = 2

EsoDoom.AotBlocks[0x1e568] = function(S)
        -- 0x0001e568 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001e56c ADDI
        S.R15 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x0001e570 BNE
        if S.R10 ~= S.R13 then S.pc = 0x1e560 else S.pc = 0x1e574 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e568] = 3

EsoDoom.AotBlocks[0x1e574] = function(S)
        -- 0x0001e574 SH
        do local a = S.R3 + (-540)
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
        -- 0x0001e578 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001e57c JAL
        S.pc = 0x1e0cc
        return
end
EsoDoom.AotBlockInsnCounts[0x1e574] = 3

EsoDoom.AotBlocks[0x1e580] = function(S)
        -- 0x0001e580 LW
        S.R14 = S.mem[(S.R3 + (-528))] or 0
        -- 0x0001e584 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1e0c8 else S.pc = 0x1e588 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e580] = 2

EsoDoom.AotBlocks[0x1e588] = function(S)
        -- 0x0001e588 LW
        S.R11 = S.mem[(S.R3 + (-524))] or 0
        -- 0x0001e58c LUI
        S.R15 = 0x499000
        -- 0x0001e590 ADDI
        S.R15 = BitAnd((S.R15 + (-1196)), 0xFFFFFFFF)
        -- 0x0001e594 SLLI
        S.R13 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x0001e598 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x0001e59c SLLI
        S.R13 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0001e5a0 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0001e5a4 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0001e5a8 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001e5ac SW
        S.mem[(S.R3 + (-528))] = S.R14
        -- 0x0001e5b0 SB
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
        -- 0x0001e5b4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001e5b8 JAL
        S.pc = 0x1e0cc
        return
end
EsoDoom.AotBlockInsnCounts[0x1e588] = 13

EsoDoom.AotBlocks[0x1e5a4] = function(S)
        -- 0x0001e5a4 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0001e5a8 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001e5ac SW
        S.mem[(S.R3 + (-528))] = S.R14
        -- 0x0001e5b0 SB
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
        -- 0x0001e5b4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001e5b8 JAL
        S.pc = 0x1e0cc
        return
end
EsoDoom.AotBlockInsnCounts[0x1e5a4] = 6

EsoDoom.AotBlocks[0x1e5bc] = function(S)
        -- 0x0001e5bc LUI
        S.R17 = 0x1d000
        -- 0x0001e5c0 ADDI
        S.R17 = BitAnd((S.R17 + (1732)), 0xFFFFFFFF)
        -- 0x0001e5c4 JAL
        S.pc = 0x1e430
        return
end
EsoDoom.AotBlockInsnCounts[0x1e5bc] = 3

EsoDoom.AotBlocks[0x1e5c8] = function(S)
        -- 0x0001e5c8 LUI
        S.R15 = 0x484000
        -- 0x0001e5cc ADDI
        S.R13 = BitAnd((S.R15 + (556)), 0xFFFFFFFF)
        -- 0x0001e5d0 JAL
        S.pc = 0x1e444
        return
end
EsoDoom.AotBlockInsnCounts[0x1e5c8] = 3

EsoDoom.AotBlocks[0x1e5d4] = function(S)
        -- 0x0001e5d4 SW
        S.mem[(S.R3 + (-520))] = S.R0
        -- 0x0001e5d8 LW
        S.R14 = S.mem[(S.R3 + (-524))] or 0
        -- 0x0001e5dc LUI
        S.R10 = 0x499000
        -- 0x0001e5e0 ADDI
        S.R10 = BitAnd((S.R10 + (-1196)), 0xFFFFFFFF)
        -- 0x0001e5e4 SLLI
        S.R15 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0001e5e8 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001e5ec SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0001e5f0 LUI
        S.R11 = 0x499000
        -- 0x0001e5f4 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0001e5f8 ADDI
        S.R11 = BitAnd((S.R11 + (-956)), 0xFFFFFFFF)
        -- 0x0001e5fc ADDI
        S.R12 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x0001e600 JAL
        S.R1 = 0x1e604
        S.pc = 0x1f388
        return
end
EsoDoom.AotBlockInsnCounts[0x1e5d4] = 12

EsoDoom.AotBlocks[0x1e604] = function(S)
        -- 0x0001e604 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001e608 JAL
        S.pc = 0x1e0cc
        return
end
EsoDoom.AotBlockInsnCounts[0x1e604] = 2

EsoDoom.AotBlocks[0x1e60c] = function(S)
        -- 0x0001e60c LW
        S.R10 = S.mem[(S.R3 + (-524))] or 0
        -- 0x0001e610 LUI
        S.R11 = 0x499000
        -- 0x0001e614 ADDI
        S.R11 = BitAnd((S.R11 + (-1196)), 0xFFFFFFFF)
        -- 0x0001e618 SLLI
        S.R15 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x0001e61c ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0001e620 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0001e624 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0001e628 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001e62c SW
        S.mem[(S.R3 + (-520))] = S.R0
        -- 0x0001e630 BEQ
        if S.R15 == S.R0 then S.pc = 0x1e0c8 else S.pc = 0x1e634 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e60c] = 10

EsoDoom.AotBlocks[0x1e634] = function(S)
        -- 0x0001e634 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0001e638 JAL
        S.R1 = 0x1e63c
        S.pc = 0x187c0
        return
end
EsoDoom.AotBlockInsnCounts[0x1e634] = 2

EsoDoom.AotBlocks[0x1e63c] = function(S)
        -- 0x0001e63c LW
        S.R13 = S.mem[(S.R3 + (-496))] or 0
        -- 0x0001e640 SW
        S.mem[(S.R3 + (-536))] = S.R0
        -- 0x0001e644 ADDI
        S.R14 = BitAnd((S.R0 + (-2)), 0xFFFFFFFF)
        -- 0x0001e648 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001e64c BNE
        if S.R13 ~= S.R14 then S.pc = 0x1e0c8 else S.pc = 0x1e650 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e63c] = 5

EsoDoom.AotBlocks[0x1e650] = function(S)
        -- 0x0001e650 SW
        S.mem[(S.R3 + (-496))] = S.R10
        -- 0x0001e654 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001e658 JAL
        S.pc = 0x1e0cc
        return
end
EsoDoom.AotBlockInsnCounts[0x1e650] = 3

EsoDoom.AotBlocks[0x1e65c] = function(S)
        -- 0x0001e65c ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001e660 JAL
        S.pc = 0x1e060
        return
end
EsoDoom.AotBlockInsnCounts[0x1e65c] = 2

EsoDoom.AotBlocks[0x1e664] = function(S)
        -- 0x0001e664 LW
        S.R15 = S.mem[(S.R3 + (-1608))] or 0
        -- 0x0001e668 SW
        S.mem[(S.R2 + (16))] = S.R14
        -- 0x0001e66c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0001e670 JAL
        S.R1 = 0x1e674
        S.pc = 0x1c070
        return
end
EsoDoom.AotBlockInsnCounts[0x1e664] = 4

EsoDoom.AotBlocks[0x1e674] = function(S)
        -- 0x0001e674 ADDI
        S.R13 = BitAnd((S.R10 + (5)), 0xFFFFFFFF)
        -- 0x0001e678 LW
        S.R14 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001e67c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001e680 SW
        S.mem[(S.R3 + (-556))] = S.R13
        -- 0x0001e684 JAL
        S.pc = 0x1e31c
        return
end
EsoDoom.AotBlockInsnCounts[0x1e674] = 5

EsoDoom.AotBlocks[0x1e688] = function(S)
        -- 0x0001e688 LW
        S.R15 = S.mem[(S.R3 + (-1612))] or 0
        -- 0x0001e68c SW
        S.mem[(S.R2 + (16))] = S.R14
        -- 0x0001e690 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0001e694 JAL
        S.R1 = 0x1e698
        S.pc = 0x1c070
        return
end
EsoDoom.AotBlockInsnCounts[0x1e688] = 4

EsoDoom.AotBlocks[0x1e698] = function(S)
        -- 0x0001e698 LW
        S.R14 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001e69c ADDI
        S.R11 = BitAnd((S.R10 + (5)), 0xFFFFFFFF)
        -- 0x0001e6a0 LW
        S.R13 = S.mem[(S.R14 + (4))] or 0
        -- 0x0001e6a4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001e6a8 SW
        S.mem[(S.R3 + (-556))] = S.R11
        -- 0x0001e6ac JAL
        S.pc = 0x1e314
        return
end
EsoDoom.AotBlockInsnCounts[0x1e698] = 6

EsoDoom.AotBlocks[0x1e6b0] = function(S)
        -- 0x0001e6b0 LW
        S.R15 = S.mem[(S.R3 + (-1612))] or 0
        -- 0x0001e6b4 SW
        S.mem[(S.R2 + (16))] = S.R14
        -- 0x0001e6b8 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0001e6bc JAL
        S.R1 = 0x1e6c0
        S.pc = 0x1c070
        return
end
EsoDoom.AotBlockInsnCounts[0x1e6b0] = 4

EsoDoom.AotBlocks[0x1e6c0] = function(S)
        -- 0x0001e6c0 LW
        S.R14 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001e6c4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001e6c8 LW
        S.R13 = S.mem[(S.R14 + (4))] or 0
        -- 0x0001e6cc ADDI
        S.R14 = BitAnd((S.R10 + (15)), 0xFFFFFFFF)
        -- 0x0001e6d0 SW
        S.mem[(S.R3 + (-560))] = S.R14
        -- 0x0001e6d4 JAL
        S.pc = 0x1e2b0
        return
end
EsoDoom.AotBlockInsnCounts[0x1e6c0] = 6

EsoDoom.AotBlocks[0x1e6d8] = function(S)
        -- 0x0001e6d8 LW
        S.R15 = S.mem[(S.R3 + (-1600))] or 0
        -- 0x0001e6dc SW
        S.mem[(S.R2 + (16))] = S.R14
        -- 0x0001e6e0 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0001e6e4 JAL
        S.R1 = 0x1e6e8
        S.pc = 0x1c070
        return
end
EsoDoom.AotBlockInsnCounts[0x1e6d8] = 4

EsoDoom.AotBlocks[0x1e6e8] = function(S)
        -- 0x0001e6e8 LW
        S.R13 = S.mem[(S.R3 + (-576))] or 0
        -- 0x0001e6ec ADDI
        S.R12 = BitAnd((S.R10 + (5)), 0xFFFFFFFF)
        -- 0x0001e6f0 ADDI
        S.R13 = BitAnd((S.R13 + (-30)), 0xFFFFFFFF)
        -- 0x0001e6f4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001e6f8 LW
        S.R14 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001e6fc SW
        S.mem[(S.R3 + (-560))] = S.R12
        -- 0x0001e700 SW
        S.mem[(S.R3 + (-572))] = S.R13
        -- 0x0001e704 SW
        S.mem[(S.R3 + (-576))] = S.R13
        -- 0x0001e708 JAL
        S.pc = 0x1e2a4
        return
end
EsoDoom.AotBlockInsnCounts[0x1e6e8] = 9

EsoDoom.AotBlocks[0x1e70c] = function(S)
        -- 0x0001e70c LW
        S.R15 = S.mem[(S.R3 + (-1596))] or 0
        -- 0x0001e710 SW
        S.mem[(S.R2 + (16))] = S.R14
        -- 0x0001e714 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0001e718 JAL
        S.R1 = 0x1e71c
        S.pc = 0x1c070
        return
end
EsoDoom.AotBlockInsnCounts[0x1e70c] = 4

EsoDoom.AotBlocks[0x1e71c] = function(S)
        -- 0x0001e71c LW
        S.R13 = S.mem[(S.R3 + (-568))] or 0
        -- 0x0001e720 ADDI
        S.R10 = BitAnd((S.R10 + (5)), 0xFFFFFFFF)
        -- 0x0001e724 SW
        S.mem[(S.R3 + (-560))] = S.R10
        -- 0x0001e728 ADDI
        S.R13 = BitAnd((S.R13 + (-30)), 0xFFFFFFFF)
        -- 0x0001e72c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001e730 LW
        S.R14 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001e734 SW
        S.mem[(S.R3 + (-564))] = S.R13
        -- 0x0001e738 SW
        S.mem[(S.R3 + (-568))] = S.R13
        -- 0x0001e73c JAL
        S.pc = 0x1e280
        return
end
EsoDoom.AotBlockInsnCounts[0x1e71c] = 9

EsoDoom.AotBlocks[0x1e72c] = function(S)
        -- 0x0001e72c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001e730 LW
        S.R14 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001e734 SW
        S.mem[(S.R3 + (-564))] = S.R13
        -- 0x0001e738 SW
        S.mem[(S.R3 + (-568))] = S.R13
        -- 0x0001e73c JAL
        S.pc = 0x1e280
        return
end
EsoDoom.AotBlockInsnCounts[0x1e72c] = 5

EsoDoom.AotBlocks[0x1e740] = function(S)
        -- 0x0001e740 LW
        S.R15 = S.mem[(S.R3 + (-1176))] or 0
        -- 0x0001e744 LW
        S.R14 = S.mem[(S.R3 + (-656))] or 0
        -- 0x0001e748 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x0001e74c BNE
        if S.R15 ~= S.R0 then S.pc = 0x1e02c else S.pc = 0x1e750 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e740] = 4

EsoDoom.AotBlocks[0x1e750] = function(S)
        -- 0x0001e750 LW
        S.R15 = S.mem[(S.R3 + (-492))] or 0
        -- 0x0001e754 LW
        S.R10 = S.mem[(S.R3 + (-1404))] or 0
        -- 0x0001e758 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1e76c else S.pc = 0x1e75c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e750] = 3

EsoDoom.AotBlocks[0x1e75c] = function(S)
        -- 0x0001e75c ADDI
        S.R10 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x0001e760 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001e764 SW
        S.mem[(S.R3 + (-1404))] = S.R10
        -- 0x0001e768 SW
        S.mem[(S.R3 + (-492))] = S.R15
        -- 0x0001e76c LW
        S.R11 = S.mem[(S.R3 + (-488))] or 0
        -- 0x0001e770 JAL
        S.R1 = 0x1e774
        S.pc = 0x3c72c
        return
end
EsoDoom.AotBlockInsnCounts[0x1e75c] = 6

EsoDoom.AotBlocks[0x1e76c] = function(S)
        -- 0x0001e76c LW
        S.R11 = S.mem[(S.R3 + (-488))] or 0
        -- 0x0001e770 JAL
        S.R1 = 0x1e774
        S.pc = 0x3c72c
        return
end
EsoDoom.AotBlockInsnCounts[0x1e76c] = 2

EsoDoom.AotBlocks[0x1e774] = function(S)
        -- 0x0001e774 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001e778 JAL
        S.pc = 0x1e0cc
        return
end
EsoDoom.AotBlockInsnCounts[0x1e774] = 2

EsoDoom.AotBlocks[0x1e77c] = function(S)
        -- 0x0001e77c LW
        S.R15 = S.mem[(S.R3 + (-1600))] or 0
        -- 0x0001e780 SW
        S.mem[(S.R2 + (16))] = S.R14
        -- 0x0001e784 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0001e788 JAL
        S.R1 = 0x1e78c
        S.pc = 0x1c070
        return
end
EsoDoom.AotBlockInsnCounts[0x1e77c] = 4

EsoDoom.AotBlocks[0x1e78c] = function(S)
        -- 0x0001e78c ADDI
        S.R13 = BitAnd((S.R10 + (2)), 0xFFFFFFFF)
        -- 0x0001e790 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001e794 LW
        S.R14 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001e798 SW
        S.mem[(S.R3 + (-556))] = S.R13
        -- 0x0001e79c JAL
        S.pc = 0x1e308
        return
end
EsoDoom.AotBlockInsnCounts[0x1e78c] = 5

EsoDoom.AotBlocks[0x1e7a0] = function(S)
        -- 0x0001e7a0 LW
        S.R15 = S.mem[(S.R3 + (-1592))] or 0
        -- 0x0001e7a4 SW
        S.mem[(S.R2 + (16))] = S.R14
        -- 0x0001e7a8 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0001e7ac JAL
        S.R1 = 0x1e7b0
        S.pc = 0x1c070
        return
end
EsoDoom.AotBlockInsnCounts[0x1e7a0] = 4

EsoDoom.AotBlocks[0x1e7a8] = function(S)
        -- 0x0001e7a8 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0001e7ac JAL
        S.R1 = 0x1e7b0
        S.pc = 0x1c070
        return
end
EsoDoom.AotBlockInsnCounts[0x1e7a8] = 2

EsoDoom.AotBlocks[0x1e7b0] = function(S)
        -- 0x0001e7b0 ADDI
        S.R13 = BitAnd((S.R10 + (5)), 0xFFFFFFFF)
        -- 0x0001e7b4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001e7b8 LW
        S.R14 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001e7bc SW
        S.mem[(S.R3 + (-556))] = S.R13
        -- 0x0001e7c0 JAL
        S.pc = 0x1e2fc
        return
end
EsoDoom.AotBlockInsnCounts[0x1e7b0] = 5

EsoDoom.AotBlocks[0x1e7c4] = function(S)
        -- 0x0001e7c4 LW
        S.R15 = S.mem[(S.R3 + (-1604))] or 0
        -- 0x0001e7c8 SW
        S.mem[(S.R2 + (16))] = S.R14
        -- 0x0001e7cc SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0001e7d0 JAL
        S.R1 = 0x1e7d4
        S.pc = 0x1c070
        return
end
EsoDoom.AotBlockInsnCounts[0x1e7c4] = 4

EsoDoom.AotBlocks[0x1e7d4] = function(S)
        -- 0x0001e7d4 ADDI
        S.R13 = BitAnd((S.R10 + (2)), 0xFFFFFFFF)
        -- 0x0001e7d8 LW
        S.R14 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001e7dc LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001e7e0 SW
        S.mem[(S.R3 + (-556))] = S.R13
        -- 0x0001e7e4 JAL
        S.pc = 0x1e308
        return
end
EsoDoom.AotBlockInsnCounts[0x1e7d4] = 5

EsoDoom.AotBlocks[0x1e7e8] = function(S)
        -- 0x0001e7e8 LW
        S.R15 = S.mem[(S.R3 + (-1596))] or 0
        -- 0x0001e7ec SW
        S.mem[(S.R2 + (16))] = S.R14
        -- 0x0001e7f0 JAL
        S.pc = 0x1e7a8
        return
end
EsoDoom.AotBlockInsnCounts[0x1e7e8] = 3

EsoDoom.AotBlocks[0x1e7f4] = function(S)
        -- 0x0001e7f4 LW
        S.R15 = S.mem[(S.R3 + (-1592))] or 0
        -- 0x0001e7f8 SW
        S.mem[(S.R2 + (16))] = S.R14
        -- 0x0001e7fc SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0001e800 JAL
        S.R1 = 0x1e804
        S.pc = 0x1c070
        return
end
EsoDoom.AotBlockInsnCounts[0x1e7f4] = 4

EsoDoom.AotBlocks[0x1e804] = function(S)
        -- 0x0001e804 LW
        S.R13 = S.mem[(S.R3 + (-568))] or 0
        -- 0x0001e808 ADDI
        S.R10 = BitAnd((S.R10 + (5)), 0xFFFFFFFF)
        -- 0x0001e80c SW
        S.mem[(S.R3 + (-560))] = S.R10
        -- 0x0001e810 ADDI
        S.R13 = BitAnd((S.R13 + (30)), 0xFFFFFFFF)
        -- 0x0001e814 JAL
        S.pc = 0x1e72c
        return
end
EsoDoom.AotBlockInsnCounts[0x1e804] = 5

EsoDoom.AotBlocks[0x1e818] = function(S)
        -- 0x0001e818 LW
        S.R15 = S.mem[(S.R3 + (-1604))] or 0
        -- 0x0001e81c SW
        S.mem[(S.R2 + (16))] = S.R14
        -- 0x0001e820 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0001e824 JAL
        S.R1 = 0x1e828
        S.pc = 0x1c070
        return
end
EsoDoom.AotBlockInsnCounts[0x1e818] = 4

EsoDoom.AotBlocks[0x1e828] = function(S)
        -- 0x0001e828 LW
        S.R13 = S.mem[(S.R3 + (-576))] or 0
        -- 0x0001e82c ADDI
        S.R12 = BitAnd((S.R10 + (5)), 0xFFFFFFFF)
        -- 0x0001e830 ADDI
        S.R13 = BitAnd((S.R13 + (30)), 0xFFFFFFFF)
        -- 0x0001e834 LW
        S.R14 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001e838 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001e83c SW
        S.mem[(S.R3 + (-560))] = S.R12
        -- 0x0001e840 SW
        S.mem[(S.R3 + (-572))] = S.R13
        -- 0x0001e844 SW
        S.mem[(S.R3 + (-576))] = S.R13
        -- 0x0001e848 JAL
        S.pc = 0x1e2a4
        return
end
EsoDoom.AotBlockInsnCounts[0x1e828] = 9

EsoDoom.AotBlocks[0x1e84c] = function(S)
        -- 0x0001e84c LW
        S.R15 = S.mem[(S.R3 + (-1176))] or 0
        -- 0x0001e850 LW
        S.R14 = S.mem[(S.R3 + (-656))] or 0
        -- 0x0001e854 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x0001e858 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1e02c else S.pc = 0x1e85c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e84c] = 4

EsoDoom.AotBlocks[0x1e85c] = function(S)
        -- 0x0001e85c LW
        S.R14 = S.mem[(S.R3 + (-492))] or 0
        -- 0x0001e860 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0001e864 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1ec48 else S.pc = 0x1e868 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e85c] = 3

EsoDoom.AotBlocks[0x1e868] = function(S)
        -- 0x0001e868 LW
        S.R10 = S.mem[(S.R3 + (-1404))] or 0
        -- 0x0001e86c LW
        S.R11 = S.mem[(S.R3 + (-488))] or 0
        -- 0x0001e870 JAL
        S.R1 = 0x1e874
        S.pc = 0x3c72c
        return
end
EsoDoom.AotBlockInsnCounts[0x1e868] = 3

EsoDoom.AotBlocks[0x1e874] = function(S)
        -- 0x0001e874 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001e878 JAL
        S.pc = 0x1e0cc
        return
end
EsoDoom.AotBlockInsnCounts[0x1e874] = 2

EsoDoom.AotBlocks[0x1e87c] = function(S)
        -- 0x0001e87c ADDI
        S.R14 = BitAnd((S.R0 + (175)), 0xFFFFFFFF)
        -- 0x0001e880 BLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1e0c8 else S.pc = 0x1e884 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e87c] = 2

EsoDoom.AotBlocks[0x1e884] = function(S)
        -- 0x0001e884 ADD
        S.R14 = BitAnd((S.R31 + S.R5), 0xFFFFFFFF)
        -- 0x0001e888 SLLI
        S.R14 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x0001e88c ADD
        S.R29 = BitAnd((S.R29 + S.R14), 0xFFFFFFFF)
        -- 0x0001e890 ADD
        S.R14 = BitAnd((S.R29 + S.R28), 0xFFFFFFFF)
        -- 0x0001e894 ADDI
        S.R28 = BitAnd((S.R28 + (1)), 0xFFFFFFFF)
        -- 0x0001e898 SB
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
        -- 0x0001e89c ADD
        S.R29 = BitAnd((S.R29 + S.R28), 0xFFFFFFFF)
        -- 0x0001e8a0 SB
        do local a = S.R29 + (0)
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
        -- 0x0001e8a4 SW
        S.mem[(S.R3 + (-528))] = S.R28
        -- 0x0001e8a8 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001e8ac JAL
        S.pc = 0x1e0cc
        return
end
EsoDoom.AotBlockInsnCounts[0x1e884] = 11

EsoDoom.AotBlocks[0x1e8b0] = function(S)
        -- 0x0001e8b0 LW
        S.R14 = S.mem[(S.R3 + (-548))] or 0
        -- 0x0001e8b4 LH
        do local a = S.R3 + (-540); local m = a % 4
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
        -- 0x0001e8b8 LH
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
          S.R13 = h end
        -- 0x0001e8bc LW
        S.R10 = S.mem[(S.R14 + (8))] or 0
        -- 0x0001e8c0 ADDI
        S.R12 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001e8c4 ADD
        S.R13 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x0001e8c8 ADDI
        S.R14 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001e8cc BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1e8fc else S.pc = 0x1e8d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e8b0] = 8

EsoDoom.AotBlocks[0x1e8c8] = function(S)
        -- 0x0001e8c8 ADDI
        S.R14 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001e8cc BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1e8fc else S.pc = 0x1e8d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e8c8] = 2

EsoDoom.AotBlocks[0x1e8d0] = function(S)
        -- 0x0001e8d0 SLLI
        S.R15 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x0001e8d4 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0001e8d8 SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001e8dc ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0001e8e0 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0001e8e4 SH
        do local a = S.R3 + (-540)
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
        -- 0x0001e8e8 ADD
        S.R14 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0001e8ec LH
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
        -- 0x0001e8f0 BEQ
        if S.R14 == S.R12 then S.pc = 0x1e8c8 else S.pc = 0x1e8f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e8d0] = 9

EsoDoom.AotBlocks[0x1e8f4] = function(S)
        -- 0x0001e8f4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001e8f8 JAL
        S.pc = 0x1e0cc
        return
end
EsoDoom.AotBlockInsnCounts[0x1e8f4] = 2

EsoDoom.AotBlocks[0x1e8fc] = function(S)
        -- 0x0001e8fc SH
        do local a = S.R3 + (-540)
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
        -- 0x0001e900 LH
        do local a = S.R10 + (0); local m = a % 4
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
        -- 0x0001e904 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001e908 BEQ
        if S.R14 == S.R12 then S.pc = 0x1e8c8 else S.pc = 0x1e90c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e8fc] = 4

EsoDoom.AotBlocks[0x1e90c] = function(S)
        -- 0x0001e90c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001e910 JAL
        S.pc = 0x1e0cc
        return
end
EsoDoom.AotBlockInsnCounts[0x1e90c] = 2

EsoDoom.AotBlocks[0x1e914] = function(S)
        -- 0x0001e914 LW
        S.R10 = S.mem[(S.R3 + (-548))] or 0
        -- 0x0001e918 LH
        do local a = S.R3 + (-540); local m = a % 4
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
        -- 0x0001e91c LW
        S.R12 = S.mem[(S.R10 + (8))] or 0
        -- 0x0001e920 ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001e924 JAL
        S.pc = 0x1e954
        return
end
EsoDoom.AotBlockInsnCounts[0x1e914] = 5

EsoDoom.AotBlocks[0x1e928] = function(S)
        -- 0x0001e928 LHU
        do local a = S.R10 + (0); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x0001e92c ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001e930 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0001e934 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0001e938 SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001e93c ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0001e940 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0001e944 SH
        do local a = S.R3 + (-540)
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
        -- 0x0001e948 ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x0001e94c LH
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
        -- 0x0001e950 BNE
        if S.R14 ~= S.R13 then S.pc = 0x1e0c8 else S.pc = 0x1e954 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e928] = 11

EsoDoom.AotBlocks[0x1e934] = function(S)
        -- 0x0001e934 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0001e938 SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001e93c ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0001e940 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0001e944 SH
        do local a = S.R3 + (-540)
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
        -- 0x0001e948 ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x0001e94c LH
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
        -- 0x0001e950 BNE
        if S.R14 ~= S.R13 then S.pc = 0x1e0c8 else S.pc = 0x1e954 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e934] = 8

EsoDoom.AotBlocks[0x1e954] = function(S)
        -- 0x0001e954 ADDI
        S.R14 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001e958 BEQ
        if S.R15 == S.R0 then S.pc = 0x1e928 else S.pc = 0x1e95c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e954] = 2

EsoDoom.AotBlocks[0x1e95c] = function(S)
        -- 0x0001e95c SLLI
        S.R15 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x0001e960 JAL
        S.pc = 0x1e934
        return
end
EsoDoom.AotBlockInsnCounts[0x1e95c] = 2

EsoDoom.AotBlocks[0x1e964] = function(S)
        -- 0x0001e964 LH
        do local a = S.R3 + (-540); local m = a % 4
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
        -- 0x0001e968 LW
        S.R14 = S.mem[(S.R3 + (-548))] or 0
        -- 0x0001e96c SLLI
        S.R15 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0001e970 LW
        S.R14 = S.mem[(S.R14 + (8))] or 0
        -- 0x0001e974 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0001e978 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001e97c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0001e980 LW
        S.R14 = S.mem[(S.R15 + (12))] or 0
        -- 0x0001e984 BEQ
        if S.R14 == S.R0 then S.pc = 0x1e0c8 else S.pc = 0x1e988 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e964] = 9

EsoDoom.AotBlocks[0x1e988] = function(S)
        -- 0x0001e988 LH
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
        -- 0x0001e98c ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001e990 BNE
        if S.R13 ~= S.R15 then S.pc = 0x1e0c8 else S.pc = 0x1e994 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e988] = 3

EsoDoom.AotBlocks[0x1e994] = function(S)
        -- 0x0001e994 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001e998 JALR
        do local t = S.R14 + (0); S.R1 = 0x1e99c; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e994] = 2

EsoDoom.AotBlocks[0x1e9a4] = function(S)
        -- 0x0001e9a4 LH
        do local a = S.R3 + (-540); local m = a % 4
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
        -- 0x0001e9a8 LW
        S.R14 = S.mem[(S.R3 + (-548))] or 0
        -- 0x0001e9ac SLLI
        S.R15 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0001e9b0 LW
        S.R14 = S.mem[(S.R14 + (8))] or 0
        -- 0x0001e9b4 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0001e9b8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001e9bc ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0001e9c0 LW
        S.R14 = S.mem[(S.R15 + (12))] or 0
        -- 0x0001e9c4 BEQ
        if S.R14 == S.R0 then S.pc = 0x1e0c8 else S.pc = 0x1e9c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e9a4] = 9

EsoDoom.AotBlocks[0x1e9c8] = function(S)
        -- 0x0001e9c8 LH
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
        -- 0x0001e9cc ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001e9d0 BNE
        if S.R13 ~= S.R15 then S.pc = 0x1e0c8 else S.pc = 0x1e9d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e9c8] = 3

EsoDoom.AotBlocks[0x1e9d4] = function(S)
        -- 0x0001e9d4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001e9d8 JALR
        do local t = S.R14 + (0); S.R1 = 0x1e9dc; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e9d4] = 2

EsoDoom.AotBlocks[0x1e9e4] = function(S)
        -- 0x0001e9e4 BLT
        do local a = S.R17; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1e02c else S.pc = 0x1e9e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e9e4] = 1

EsoDoom.AotBlocks[0x1e9e8] = function(S)
        -- 0x0001e9e8 LW
        S.R15 = S.mem[(S.R6 + (8))] or 0
        -- 0x0001e9ec ADDI
        S.R15 = BitAnd((S.R15 + (16)), 0xFFFFFFFF)
        -- 0x0001e9f0 JAL
        S.pc = 0x1e9fc
        return
end
EsoDoom.AotBlockInsnCounts[0x1e9e8] = 3

EsoDoom.AotBlocks[0x1e9f4] = function(S)
        -- 0x0001e9f4 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0001e9f8 BLT
        do local a = S.R17; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1e02c else S.pc = 0x1e9fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e9f4] = 2

EsoDoom.AotBlocks[0x1e9fc] = function(S)
        -- 0x0001e9fc LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001ea00 ADDI
        S.R15 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x0001ea04 BNE
        if S.R14 ~= S.R13 then S.pc = 0x1e9f4 else S.pc = 0x1ea08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1e9fc] = 3

EsoDoom.AotBlocks[0x1ea08] = function(S)
        -- 0x0001ea08 SH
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
        -- 0x0001ea0c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001ea10 JAL
        S.pc = 0x1e0cc
        return
end
EsoDoom.AotBlockInsnCounts[0x1ea08] = 3

EsoDoom.AotBlocks[0x1ea14] = function(S)
        -- 0x0001ea14 LW
        S.R13 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x0001ea18 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001ea1c SW
        S.mem[(S.R3 + (-536))] = S.R15
        -- 0x0001ea20 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0001ea24 BEQ
        if S.R13 == S.R15 then S.pc = 0x1ec9c else S.pc = 0x1ea28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ea14] = 5

EsoDoom.AotBlocks[0x1ea28] = function(S)
        -- 0x0001ea28 LUI
        S.R15 = 0x490000
        -- 0x0001ea2c ADDI
        S.R15 = BitAnd((S.R15 + (-1436)), 0xFFFFFFFF)
        -- 0x0001ea30 SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001ea34 SH
        do local a = S.R3 + (-540)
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
        -- 0x0001ea38 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001ea3c JAL
        S.pc = 0x1e0cc
        return
end
EsoDoom.AotBlockInsnCounts[0x1ea28] = 6

EsoDoom.AotBlocks[0x1ea30] = function(S)
        -- 0x0001ea30 SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001ea34 SH
        do local a = S.R3 + (-540)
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
        -- 0x0001ea38 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001ea3c JAL
        S.pc = 0x1e0cc
        return
end
EsoDoom.AotBlockInsnCounts[0x1ea30] = 4

EsoDoom.AotBlocks[0x1ea40] = function(S)
        -- 0x0001ea40 LH
        do local a = S.R3 + (-540); local m = a % 4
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
        -- 0x0001ea44 LW
        S.R13 = S.mem[(S.R3 + (-548))] or 0
        -- 0x0001ea48 SLLI
        S.R14 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0001ea4c LW
        S.R15 = S.mem[(S.R13 + (8))] or 0
        -- 0x0001ea50 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0001ea54 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0001ea58 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001ea5c LW
        S.R14 = S.mem[(S.R15 + (12))] or 0
        -- 0x0001ea60 BEQ
        if S.R14 == S.R0 then S.pc = 0x1e0c8 else S.pc = 0x1ea64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ea40] = 9

EsoDoom.AotBlocks[0x1ea64] = function(S)
        -- 0x0001ea64 LH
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
          S.R12 = h end
        -- 0x0001ea68 BEQ
        if S.R12 == S.R0 then S.pc = 0x1e0c8 else S.pc = 0x1ea6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ea64] = 2

EsoDoom.AotBlocks[0x1ea6c] = function(S)
        -- 0x0001ea6c SH
        do local a = S.R13 + (20)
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
        -- 0x0001ea70 LH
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
        -- 0x0001ea74 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001ea78 BEQ
        if S.R13 == S.R15 then S.pc = 0x1e9d4 else S.pc = 0x1ea7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ea6c] = 4

EsoDoom.AotBlocks[0x1ea7c] = function(S)
        -- 0x0001ea7c JALR
        do local t = S.R14 + (0); S.R1 = 0x1ea80; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ea7c] = 1

EsoDoom.AotBlocks[0x1ea88] = function(S)
        -- 0x0001ea88 LUI
        S.R15 = 0x490000
        -- 0x0001ea8c ADDI
        S.R15 = BitAnd((S.R15 + (-980)), 0xFFFFFFFF)
        -- 0x0001ea90 LHU
        do local a = S.R15 + (20); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R17 = h end
        -- 0x0001ea94 LW
        S.R10 = S.mem[(S.R3 + (-748))] or 0
        -- 0x0001ea98 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001ea9c SH
        do local a = S.R3 + (-540)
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
        -- 0x0001eaa0 SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001eaa4 SW
        S.mem[(S.R3 + (-536))] = S.R13
        -- 0x0001eaa8 BEQ
        if S.R10 == S.R0 then S.pc = 0x1eca8 else S.pc = 0x1eaac end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ea88] = 9

EsoDoom.AotBlocks[0x1eaac] = function(S)
        -- 0x0001eaac LW
        S.R15 = S.mem[(S.R3 + (-712))] or 0
        -- 0x0001eab0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1e0c8 else S.pc = 0x1eab4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1eaac] = 2

EsoDoom.AotBlocks[0x1eab4] = function(S)
        -- 0x0001eab4 LUI
        S.R15 = 0x490000
        -- 0x0001eab8 ADDI
        S.R15 = BitAnd((S.R15 + (-1872)), 0xFFFFFFFF)
        -- 0x0001eabc LHU
        do local a = S.R15 + (20); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R14 = h end
        -- 0x0001eac0 SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001eac4 SH
        do local a = S.R3 + (-540)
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
        -- 0x0001eac8 JAL
        S.R1 = 0x1eacc
        S.pc = 0x1dcb4
        return
end
EsoDoom.AotBlockInsnCounts[0x1eab4] = 6

EsoDoom.AotBlocks[0x1eacc] = function(S)
        -- 0x0001eacc ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001ead0 JAL
        S.pc = 0x1e0cc
        return
end
EsoDoom.AotBlockInsnCounts[0x1eacc] = 2

EsoDoom.AotBlocks[0x1ead4] = function(S)
        -- 0x0001ead4 LUI
        S.R15 = 0x490000
        -- 0x0001ead8 ADDI
        S.R15 = BitAnd((S.R15 + (-980)), 0xFFFFFFFF)
        -- 0x0001eadc LHU
        do local a = S.R15 + (20); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R17 = h end
        -- 0x0001eae0 LW
        S.R10 = S.mem[(S.R3 + (-772))] or 0
        -- 0x0001eae4 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001eae8 SH
        do local a = S.R3 + (-540)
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
        -- 0x0001eaec SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001eaf0 SW
        S.mem[(S.R3 + (-536))] = S.R13
        -- 0x0001eaf4 BEQ
        if S.R10 == S.R0 then S.pc = 0x1ec70 else S.pc = 0x1eaf8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ead4] = 9

EsoDoom.AotBlocks[0x1eaf8] = function(S)
        -- 0x0001eaf8 LUI
        S.R15 = 0x69000
        -- 0x0001eafc SW
        S.mem[(S.R3 + (-500))] = S.R13
        -- 0x0001eb00 ADDI
        S.R15 = BitAnd((S.R15 + (-116)), 0xFFFFFFFF)
        -- 0x0001eb04 SW
        S.mem[(S.R3 + (-504))] = S.R15
        -- 0x0001eb08 SW
        S.mem[(S.R3 + (-508))] = S.R13
        -- 0x0001eb0c SW
        S.mem[(S.R3 + (-516))] = S.R0
        -- 0x0001eb10 SW
        S.mem[(S.R3 + (-512))] = S.R0
        -- 0x0001eb14 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001eb18 JAL
        S.pc = 0x1e0cc
        return
end
EsoDoom.AotBlockInsnCounts[0x1eaf8] = 9

EsoDoom.AotBlocks[0x1eb04] = function(S)
        -- 0x0001eb04 SW
        S.mem[(S.R3 + (-504))] = S.R15
        -- 0x0001eb08 SW
        S.mem[(S.R3 + (-508))] = S.R13
        -- 0x0001eb0c SW
        S.mem[(S.R3 + (-516))] = S.R0
        -- 0x0001eb10 SW
        S.mem[(S.R3 + (-512))] = S.R0
        -- 0x0001eb14 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001eb18 JAL
        S.pc = 0x1e0cc
        return
end
EsoDoom.AotBlockInsnCounts[0x1eb04] = 6

EsoDoom.AotBlocks[0x1eb1c] = function(S)
        -- 0x0001eb1c LW
        S.R13 = S.mem[(S.R3 + (-1400))] or 0
        -- 0x0001eb20 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001eb24 SUB
        S.R11 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x0001eb28 SW
        S.mem[(S.R3 + (-1400))] = S.R11
        -- 0x0001eb2c LW
        S.R14 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0001eb30 BEQ
        if S.R13 == S.R15 then S.pc = 0x1ecc8 else S.pc = 0x1eb34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1eb1c] = 6

EsoDoom.AotBlocks[0x1eb34] = function(S)
        -- 0x0001eb34 LUI
        S.R15 = 0x69000
        -- 0x0001eb38 ADDI
        S.R15 = BitAnd((S.R15 + (-760)), 0xFFFFFFFF)
        -- 0x0001eb3c SLLI
        S.R13 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x0001eb40 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0001eb44 LUI
        S.R14 = 0x498000
        -- 0x0001eb48 SLLI
        S.R13 = BitAnd((S.R13 * 32), 0xFFFFFFFF)
        -- 0x0001eb4c ADDI
        S.R14 = BitAnd((S.R14 + (-172)), 0xFFFFFFFF)
        -- 0x0001eb50 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0001eb54 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001eb58 SW
        S.mem[(S.R14 + (224))] = S.R15
        -- 0x0001eb5c SW
        S.mem[(S.R3 + (-672))] = S.R12
        -- 0x0001eb60 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001eb64 JAL
        S.pc = 0x1e0cc
        return
end
EsoDoom.AotBlockInsnCounts[0x1eb34] = 13

EsoDoom.AotBlocks[0x1eb3c] = function(S)
        -- 0x0001eb3c SLLI
        S.R13 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x0001eb40 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0001eb44 LUI
        S.R14 = 0x498000
        -- 0x0001eb48 SLLI
        S.R13 = BitAnd((S.R13 * 32), 0xFFFFFFFF)
        -- 0x0001eb4c ADDI
        S.R14 = BitAnd((S.R14 + (-172)), 0xFFFFFFFF)
        -- 0x0001eb50 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0001eb54 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001eb58 SW
        S.mem[(S.R14 + (224))] = S.R15
        -- 0x0001eb5c SW
        S.mem[(S.R3 + (-672))] = S.R12
        -- 0x0001eb60 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001eb64 JAL
        S.pc = 0x1e0cc
        return
end
EsoDoom.AotBlockInsnCounts[0x1eb3c] = 11

EsoDoom.AotBlocks[0x1eb68] = function(S)
        -- 0x0001eb68 SW
        S.mem[(S.R3 + (-536))] = S.R0
        -- 0x0001eb6c LW
        S.R15 = S.mem[(S.R3 + (-548))] or 0
        -- 0x0001eb70 LHU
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
        -- 0x0001eb74 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001eb78 SH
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
        -- 0x0001eb7c JAL
        S.pc = 0x1e0cc
        return
end
EsoDoom.AotBlockInsnCounts[0x1eb68] = 6

EsoDoom.AotBlocks[0x1eb80] = function(S)
        -- 0x0001eb80 LUI
        S.R15 = 0x490000
        -- 0x0001eb84 ADDI
        S.R15 = BitAnd((S.R15 + (-1584)), 0xFFFFFFFF)
        -- 0x0001eb88 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001eb8c SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001eb90 SW
        S.mem[(S.R3 + (-536))] = S.R12
        -- 0x0001eb94 SH
        do local a = S.R3 + (-540)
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
        -- 0x0001eb98 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001eb9c JAL
        S.pc = 0x1e0cc
        return
end
EsoDoom.AotBlockInsnCounts[0x1eb80] = 8

EsoDoom.AotBlocks[0x1eb90] = function(S)
        -- 0x0001eb90 SW
        S.mem[(S.R3 + (-536))] = S.R12
        -- 0x0001eb94 SH
        do local a = S.R3 + (-540)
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
        -- 0x0001eb98 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001eb9c JAL
        S.pc = 0x1e0cc
        return
end
EsoDoom.AotBlockInsnCounts[0x1eb90] = 4

EsoDoom.AotBlocks[0x1eba0] = function(S)
        -- 0x0001eba0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001eba4 JAL
        S.R1 = 0x1eba8
        S.pc = 0x1d0f8
        return
end
EsoDoom.AotBlockInsnCounts[0x1eba0] = 2

EsoDoom.AotBlocks[0x1eba8] = function(S)
        -- 0x0001eba8 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001ebac JAL
        S.pc = 0x1e0cc
        return
end
EsoDoom.AotBlockInsnCounts[0x1eba8] = 2

EsoDoom.AotBlocks[0x1ebb0] = function(S)
        -- 0x0001ebb0 JAL
        S.R1 = 0x1ebb4
        S.pc = 0x1de4c
        return
end
EsoDoom.AotBlockInsnCounts[0x1ebb0] = 1

EsoDoom.AotBlocks[0x1ebb4] = function(S)
        -- 0x0001ebb4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001ebb8 JAL
        S.pc = 0x1e0cc
        return
end
EsoDoom.AotBlockInsnCounts[0x1ebb4] = 2

EsoDoom.AotBlocks[0x1ebbc] = function(S)
        -- 0x0001ebbc LW
        S.R12 = S.mem[(S.R3 + (-548))] or 0
        -- 0x0001ebc0 LHU
        do local a = S.R3 + (-540); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R11 = h end
        -- 0x0001ebc4 LW
        S.R15 = S.mem[(S.R12 + (4))] or 0
        -- 0x0001ebc8 SH
        do local a = S.R12 + (20)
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
        -- 0x0001ebcc BEQ
        if S.R15 == S.R0 then S.pc = 0x1e0c8 else S.pc = 0x1ebd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ebbc] = 5

EsoDoom.AotBlocks[0x1ebd0] = function(S)
        -- 0x0001ebd0 LHU
        do local a = S.R15 + (20); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R12 = h end
        -- 0x0001ebd4 SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001ebd8 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001ebdc SH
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
        -- 0x0001ebe0 JAL
        S.pc = 0x1e0cc
        return
end
EsoDoom.AotBlockInsnCounts[0x1ebd0] = 5

EsoDoom.AotBlocks[0x1ebe4] = function(S)
        -- 0x0001ebe4 LW
        S.R15 = S.mem[(S.R3 + (740))] or 0
        -- 0x0001ebe8 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0001ebec ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001ebf0 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1ecd4 else S.pc = 0x1ebf4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ebe4] = 4

EsoDoom.AotBlocks[0x1ebf4] = function(S)
        -- 0x0001ebf4 ADDI
        S.R12 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001ebf8 LW
        S.R17 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0001ebfc ADDI
        S.R13 = BitAnd((S.R0 + (26)), 0xFFFFFFFF)
        -- 0x0001ec00 ADDI
        S.R14 = BitAnd((S.R0 + (288)), 0xFFFFFFFF)
        -- 0x0001ec04 MUL
        do local a = S.R17; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R17 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001ec08 SW
        S.mem[(S.R3 + (740))] = S.R15
        -- 0x0001ec0c LUI
        S.R14 = 0x498000
        -- 0x0001ec10 LUI
        S.R16 = 0x490000
        -- 0x0001ec14 ADDI
        S.R16 = BitAnd((S.R16 + (-836)), 0xFFFFFFFF)
        -- 0x0001ec18 ADDI
        S.R14 = BitAnd((S.R14 + (-172)), 0xFFFFFFFF)
        -- 0x0001ec1c LUI
        S.R10 = 0x64000
        -- 0x0001ec20 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001ec24 ADDI
        S.R10 = BitAnd((S.R10 + (-192)), 0xFFFFFFFF)
        -- 0x0001ec28 MUL
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001ec2c ADD
        S.R14 = BitAnd((S.R14 + S.R17), 0xFFFFFFFF)
        -- 0x0001ec30 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x0001ec34 SW
        S.mem[(S.R14 + (224))] = S.R15
        -- 0x0001ec38 JAL
        S.R1 = 0x1ec3c
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x1ebf4] = 18

EsoDoom.AotBlocks[0x1ebf8] = function(S)
        -- 0x0001ebf8 LW
        S.R17 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0001ebfc ADDI
        S.R13 = BitAnd((S.R0 + (26)), 0xFFFFFFFF)
        -- 0x0001ec00 ADDI
        S.R14 = BitAnd((S.R0 + (288)), 0xFFFFFFFF)
        -- 0x0001ec04 MUL
        do local a = S.R17; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R17 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001ec08 SW
        S.mem[(S.R3 + (740))] = S.R15
        -- 0x0001ec0c LUI
        S.R14 = 0x498000
        -- 0x0001ec10 LUI
        S.R16 = 0x490000
        -- 0x0001ec14 ADDI
        S.R16 = BitAnd((S.R16 + (-836)), 0xFFFFFFFF)
        -- 0x0001ec18 ADDI
        S.R14 = BitAnd((S.R14 + (-172)), 0xFFFFFFFF)
        -- 0x0001ec1c LUI
        S.R10 = 0x64000
        -- 0x0001ec20 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001ec24 ADDI
        S.R10 = BitAnd((S.R10 + (-192)), 0xFFFFFFFF)
        -- 0x0001ec28 MUL
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001ec2c ADD
        S.R14 = BitAnd((S.R14 + S.R17), 0xFFFFFFFF)
        -- 0x0001ec30 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x0001ec34 SW
        S.mem[(S.R14 + (224))] = S.R15
        -- 0x0001ec38 JAL
        S.R1 = 0x1ec3c
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x1ebf8] = 17

EsoDoom.AotBlocks[0x1ec3c] = function(S)
        -- 0x0001ec3c JAL
        S.R1 = 0x1ec40
        S.pc = 0x4b72c
        return
end
EsoDoom.AotBlockInsnCounts[0x1ec3c] = 1

EsoDoom.AotBlocks[0x1ec40] = function(S)
        -- 0x0001ec40 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001ec44 JAL
        S.pc = 0x1e0cc
        return
end
EsoDoom.AotBlockInsnCounts[0x1ec40] = 2

EsoDoom.AotBlocks[0x1ec48] = function(S)
        -- 0x0001ec48 LW
        S.R13 = S.mem[(S.R3 + (-1404))] or 0
        -- 0x0001ec4c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0001ec50 SW
        S.mem[(S.R3 + (-492))] = S.R14
        -- 0x0001ec54 ADDI
        S.R14 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0001ec58 SW
        S.mem[(S.R3 + (-1404))] = S.R14
        -- 0x0001ec5c JAL
        S.pc = 0x1e868
        return
end
EsoDoom.AotBlockInsnCounts[0x1ec48] = 6

EsoDoom.AotBlocks[0x1ec60] = function(S)
        -- 0x0001ec60 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001ec64 JAL
        S.R1 = 0x1ec68
        S.pc = 0x1d168
        return
end
EsoDoom.AotBlockInsnCounts[0x1ec60] = 2

EsoDoom.AotBlocks[0x1ec68] = function(S)
        -- 0x0001ec68 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001ec6c JAL
        S.pc = 0x1e0cc
        return
end
EsoDoom.AotBlockInsnCounts[0x1ec68] = 2

EsoDoom.AotBlocks[0x1ec70] = function(S)
        -- 0x0001ec70 LUI
        S.R15 = 0x490000
        -- 0x0001ec74 ADDI
        S.R15 = BitAnd((S.R15 + (-1728)), 0xFFFFFFFF)
        -- 0x0001ec78 LHU
        do local a = S.R15 + (20); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R14 = h end
        -- 0x0001ec7c SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001ec80 SH
        do local a = S.R3 + (-540)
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
        -- 0x0001ec84 JAL
        S.R1 = 0x1ec88
        S.pc = 0x1dcb4
        return
end
EsoDoom.AotBlockInsnCounts[0x1ec70] = 6

EsoDoom.AotBlocks[0x1ec88] = function(S)
        -- 0x0001ec88 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001ec8c JAL
        S.pc = 0x1e0cc
        return
end
EsoDoom.AotBlockInsnCounts[0x1ec88] = 2

EsoDoom.AotBlocks[0x1ec90] = function(S)
        -- 0x0001ec90 JAL
        S.R1 = 0x1ec94
        S.pc = 0x1df40
        return
end
EsoDoom.AotBlockInsnCounts[0x1ec90] = 1

EsoDoom.AotBlocks[0x1ec94] = function(S)
        -- 0x0001ec94 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001ec98 JAL
        S.pc = 0x1e0cc
        return
end
EsoDoom.AotBlockInsnCounts[0x1ec94] = 2

EsoDoom.AotBlocks[0x1ec9c] = function(S)
        -- 0x0001ec9c LUI
        S.R15 = 0x490000
        -- 0x0001eca0 ADDI
        S.R15 = BitAnd((S.R15 + (-1480)), 0xFFFFFFFF)
        -- 0x0001eca4 JAL
        S.pc = 0x1ea30
        return
end
EsoDoom.AotBlockInsnCounts[0x1ec9c] = 3

EsoDoom.AotBlocks[0x1eca8] = function(S)
        -- 0x0001eca8 LUI
        S.R15 = 0x69000
        -- 0x0001ecac SW
        S.mem[(S.R3 + (-500))] = S.R13
        -- 0x0001ecb0 ADDI
        S.R15 = BitAnd((S.R15 + (-60)), 0xFFFFFFFF)
        -- 0x0001ecb4 JAL
        S.pc = 0x1eb04
        return
end
EsoDoom.AotBlockInsnCounts[0x1eca8] = 4

EsoDoom.AotBlocks[0x1ecb8] = function(S)
        -- 0x0001ecb8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001ecbc JAL
        S.R1 = 0x1ecc0
        S.pc = 0x1ceb8
        return
end
EsoDoom.AotBlockInsnCounts[0x1ecb8] = 2

EsoDoom.AotBlocks[0x1ecc0] = function(S)
        -- 0x0001ecc0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001ecc4 JAL
        S.pc = 0x1e0cc
        return
end
EsoDoom.AotBlockInsnCounts[0x1ecc0] = 2

EsoDoom.AotBlocks[0x1ecc8] = function(S)
        -- 0x0001ecc8 LUI
        S.R15 = 0x69000
        -- 0x0001eccc ADDI
        S.R15 = BitAnd((S.R15 + (-776)), 0xFFFFFFFF)
        -- 0x0001ecd0 JAL
        S.pc = 0x1eb3c
        return
end
EsoDoom.AotBlockInsnCounts[0x1ecc8] = 3

EsoDoom.AotBlocks[0x1ecd4] = function(S)
        -- 0x0001ecd4 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001ecd8 JAL
        S.pc = 0x1ebf8
        return
end
EsoDoom.AotBlockInsnCounts[0x1ecd4] = 2

EsoDoom.AotBlocks[0x1ecdc] = function(S)
        -- 0x0001ecdc LW
        S.R15 = S.mem[(S.R3 + (-536))] or 0
        -- 0x0001ece0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1ed00 else S.pc = 0x1ece4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ecdc] = 2

EsoDoom.AotBlocks[0x1ece4] = function(S)
        -- 0x0001ece4 LUI
        S.R15 = 0x490000
        -- 0x0001ece8 ADDI
        S.R15 = BitAnd((S.R15 + (-980)), 0xFFFFFFFF)
        -- 0x0001ecec LHU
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
        -- 0x0001ecf0 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001ecf4 SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001ecf8 SH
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
        -- 0x0001ecfc SW
        S.mem[(S.R3 + (-536))] = S.R13
        -- 0x0001ed00 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ece4] = 8

EsoDoom.AotBlocks[0x1ed00] = function(S)
        -- 0x0001ed00 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ed00] = 1

EsoDoom.AotBlocks[0x1ed04] = function(S)
        -- 0x0001ed04 LW
        S.R15 = S.mem[(S.R3 + (-500))] or 0
        -- 0x0001ed08 ADDI
        S.R2 = BitAnd((S.R2 + (-160)), 0xFFFFFFFF)
        -- 0x0001ed0c SW
        S.mem[(S.R2 + (156))] = S.R1
        -- 0x0001ed10 SW
        S.mem[(S.R3 + (-532))] = S.R0
        -- 0x0001ed14 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1eeb8 else S.pc = 0x1ed18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ed04] = 5

EsoDoom.AotBlocks[0x1ed18] = function(S)
        -- 0x0001ed18 LW
        S.R15 = S.mem[(S.R3 + (-536))] or 0
        -- 0x0001ed1c BEQ
        if S.R15 == S.R0 then S.pc = 0x1ee60 else S.pc = 0x1ed20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ed18] = 2

EsoDoom.AotBlocks[0x1ed20] = function(S)
        -- 0x0001ed20 SW
        S.mem[(S.R2 + (140))] = S.R19
        -- 0x0001ed24 LW
        S.R13 = S.mem[(S.R3 + (-548))] or 0
        -- 0x0001ed28 SW
        S.mem[(S.R2 + (152))] = S.R8
        -- 0x0001ed2c SW
        S.mem[(S.R2 + (144))] = S.R18
        -- 0x0001ed30 LW
        S.R15 = S.mem[(S.R13 + (12))] or 0
        -- 0x0001ed34 SW
        S.mem[(S.R2 + (136))] = S.R20
        -- 0x0001ed38 SW
        S.mem[(S.R2 + (132))] = S.R21
        -- 0x0001ed3c BEQ
        if S.R15 == S.R0 then S.pc = 0x1ed48 else S.pc = 0x1ed40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ed20] = 8

EsoDoom.AotBlocks[0x1ed40] = function(S)
        -- 0x0001ed40 JALR
        do local t = S.R15 + (0); S.R1 = 0x1ed44; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ed40] = 1

EsoDoom.AotBlocks[0x1ed48] = function(S)
        -- 0x0001ed48 LH
        do local a = S.R13 + (16); local m = a % 4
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
        -- 0x0001ed4c LH
        do local a = S.R13 + (18); local m = a % 4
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
        -- 0x0001ed50 LH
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
          S.R20 = h end
        -- 0x0001ed54 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0001ed58 SH
        do local a = S.R3 + (-580)
          local v = S.R18; local m = a % 4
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
        -- 0x0001ed5c SH
        do local a = S.R3 + (-578)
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
        -- 0x0001ed60 BEQ
        if S.R20 == S.R0 then S.pc = 0x1eda8 else S.pc = 0x1ed64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ed48] = 7

EsoDoom.AotBlocks[0x1ed64] = function(S)
        -- 0x0001ed64 LW
        S.R12 = S.mem[(S.R13 + (8))] or 0
        -- 0x0001ed68 SW
        S.mem[(S.R2 + (148))] = S.R9
        -- 0x0001ed6c ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001ed70 SLLI
        S.R10 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x0001ed74 ADD
        S.R10 = BitAnd((S.R10 + S.R9), 0xFFFFFFFF)
        -- 0x0001ed78 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0001ed7c ADD
        S.R10 = BitAnd((S.R12 + S.R10), 0xFFFFFFFF)
        -- 0x0001ed80 LBU
        do local a = S.R10 + (2); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001ed84 ADDI
        S.R14 = BitAnd((S.R8 + (16)), 0xFFFFFFFF)
        -- 0x0001ed88 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1ee6c else S.pc = 0x1ed8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ed64] = 10

EsoDoom.AotBlocks[0x1ed70] = function(S)
        -- 0x0001ed70 SLLI
        S.R10 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x0001ed74 ADD
        S.R10 = BitAnd((S.R10 + S.R9), 0xFFFFFFFF)
        -- 0x0001ed78 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0001ed7c ADD
        S.R10 = BitAnd((S.R12 + S.R10), 0xFFFFFFFF)
        -- 0x0001ed80 LBU
        do local a = S.R10 + (2); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001ed84 ADDI
        S.R14 = BitAnd((S.R8 + (16)), 0xFFFFFFFF)
        -- 0x0001ed88 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1ee6c else S.pc = 0x1ed8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ed70] = 7

EsoDoom.AotBlocks[0x1ed8c] = function(S)
        -- 0x0001ed8c SLLI
        S.R8 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x0001ed90 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x0001ed94 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0001ed98 SH
        do local a = S.R3 + (-578)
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
        -- 0x0001ed9c BNE
        if S.R20 ~= S.R9 then S.pc = 0x1ed70 else S.pc = 0x1eda0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ed8c] = 5

EsoDoom.AotBlocks[0x1eda0] = function(S)
        -- 0x0001eda0 LH
        do local a = S.R13 + (18); local m = a % 4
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
        -- 0x0001eda4 LW
        S.R9 = S.mem[(S.R2 + (148))] or 0
        -- 0x0001eda8 LH
        do local a = S.R3 + (-544); local m = a % 4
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
        -- 0x0001edac SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0001edb0 ADDI
        S.R14 = BitAnd((S.R3 + (-1412)), 0xFFFFFFFF)
        -- 0x0001edb4 LH
        do local a = S.R3 + (-540); local m = a % 4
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
        -- 0x0001edb8 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0001edbc LW
        S.R10 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001edc0 SLLI
        S.R15 = BitAnd((S.R15 * 16), 0xFFFFFFFF)
        -- 0x0001edc4 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001edc8 ADDI
        S.R8 = BitAnd((S.R8 + (-5)), 0xFFFFFFFF)
        -- 0x0001edcc ADD
        S.R8 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0001edd0 JAL
        S.R1 = 0x1edd4
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x1eda0] = 13

EsoDoom.AotBlocks[0x1eda8] = function(S)
        -- 0x0001eda8 LH
        do local a = S.R3 + (-544); local m = a % 4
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
        -- 0x0001edac SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0001edb0 ADDI
        S.R14 = BitAnd((S.R3 + (-1412)), 0xFFFFFFFF)
        -- 0x0001edb4 LH
        do local a = S.R3 + (-540); local m = a % 4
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
        -- 0x0001edb8 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0001edbc LW
        S.R10 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001edc0 SLLI
        S.R15 = BitAnd((S.R15 * 16), 0xFFFFFFFF)
        -- 0x0001edc4 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001edc8 ADDI
        S.R8 = BitAnd((S.R8 + (-5)), 0xFFFFFFFF)
        -- 0x0001edcc ADD
        S.R8 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0001edd0 JAL
        S.R1 = 0x1edd4
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x1eda8] = 11

EsoDoom.AotBlocks[0x1edd4] = function(S)
        -- 0x0001edd4 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001edd8 LW
        S.R8 = S.mem[(S.R2 + (152))] or 0
        -- 0x0001eddc LW
        S.R19 = S.mem[(S.R2 + (140))] or 0
        -- 0x0001ede0 LW
        S.R20 = S.mem[(S.R2 + (136))] or 0
        -- 0x0001ede4 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0001ede8 LW
        S.R1 = S.mem[(S.R2 + (156))] or 0
        -- 0x0001edec ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001edf0 ADDI
        S.R10 = BitAnd((S.R18 + (-32)), 0xFFFFFFFF)
        -- 0x0001edf4 LW
        S.R18 = S.mem[(S.R2 + (144))] or 0
        -- 0x0001edf8 ADDI
        S.R2 = BitAnd((S.R2 + (160)), 0xFFFFFFFF)
        -- 0x0001edfc JAL
        S.pc = 0x43fc0
        return
end
EsoDoom.AotBlockInsnCounts[0x1edd4] = 11

EsoDoom.AotBlocks[0x1ede0] = function(S)
        -- 0x0001ede0 LW
        S.R20 = S.mem[(S.R2 + (136))] or 0
        -- 0x0001ede4 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0001ede8 LW
        S.R1 = S.mem[(S.R2 + (156))] or 0
        -- 0x0001edec ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001edf0 ADDI
        S.R10 = BitAnd((S.R18 + (-32)), 0xFFFFFFFF)
        -- 0x0001edf4 LW
        S.R18 = S.mem[(S.R2 + (144))] or 0
        -- 0x0001edf8 ADDI
        S.R2 = BitAnd((S.R2 + (160)), 0xFFFFFFFF)
        -- 0x0001edfc JAL
        S.pc = 0x43fc0
        return
end
EsoDoom.AotBlockInsnCounts[0x1ede0] = 8

EsoDoom.AotBlocks[0x1ee00] = function(S)
        -- 0x0001ee00 LH
        do local a = S.R3 + (-578); local m = a % 4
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
        -- 0x0001ee04 LW
        S.R14 = S.mem[(S.R27 + (0))] or 0
        -- 0x0001ee08 LW
        S.R9 = S.mem[(S.R3 + (-504))] or 0
        -- 0x0001ee0c LBU
        do local a = S.R14 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001ee10 LBU
        do local a = S.R14 + (2); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001ee14 ADD
        S.R19 = BitAnd((S.R9 + S.R18), 0xFFFFFFFF)
        -- 0x0001ee18 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0001ee1c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x0001ee20 LBU
        do local a = S.R19 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001ee24 ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x0001ee28 SH
        do local a = S.R3 + (-578)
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
        -- 0x0001ee2c BNE
        if S.R14 ~= S.R0 then S.pc = 0x1ef78 else S.pc = 0x1ee30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ee00] = 12

EsoDoom.AotBlocks[0x1ee04] = function(S)
        -- 0x0001ee04 LW
        S.R14 = S.mem[(S.R27 + (0))] or 0
        -- 0x0001ee08 LW
        S.R9 = S.mem[(S.R3 + (-504))] or 0
        -- 0x0001ee0c LBU
        do local a = S.R14 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001ee10 LBU
        do local a = S.R14 + (2); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001ee14 ADD
        S.R19 = BitAnd((S.R9 + S.R18), 0xFFFFFFFF)
        -- 0x0001ee18 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0001ee1c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x0001ee20 LBU
        do local a = S.R19 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001ee24 ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x0001ee28 SH
        do local a = S.R3 + (-578)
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
        -- 0x0001ee2c BNE
        if S.R14 ~= S.R0 then S.pc = 0x1ef78 else S.pc = 0x1ee30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ee04] = 11

EsoDoom.AotBlocks[0x1ee30] = function(S)
        -- 0x0001ee30 LW
        S.R8 = S.mem[(S.R2 + (152))] or 0
        -- 0x0001ee34 LW
        S.R9 = S.mem[(S.R2 + (148))] or 0
        -- 0x0001ee38 LW
        S.R18 = S.mem[(S.R2 + (144))] or 0
        -- 0x0001ee3c LW
        S.R19 = S.mem[(S.R2 + (140))] or 0
        -- 0x0001ee40 LW
        S.R20 = S.mem[(S.R2 + (136))] or 0
        -- 0x0001ee44 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0001ee48 LW
        S.R22 = S.mem[(S.R2 + (128))] or 0
        -- 0x0001ee4c LW
        S.R23 = S.mem[(S.R2 + (124))] or 0
        -- 0x0001ee50 LW
        S.R24 = S.mem[(S.R2 + (120))] or 0
        -- 0x0001ee54 LW
        S.R25 = S.mem[(S.R2 + (116))] or 0
        -- 0x0001ee58 LW
        S.R26 = S.mem[(S.R2 + (112))] or 0
        -- 0x0001ee5c LW
        S.R27 = S.mem[(S.R2 + (108))] or 0
        -- 0x0001ee60 LW
        S.R1 = S.mem[(S.R2 + (156))] or 0
        -- 0x0001ee64 ADDI
        S.R2 = BitAnd((S.R2 + (160)), 0xFFFFFFFF)
        -- 0x0001ee68 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ee30] = 15

EsoDoom.AotBlocks[0x1ee60] = function(S)
        -- 0x0001ee60 LW
        S.R1 = S.mem[(S.R2 + (156))] or 0
        -- 0x0001ee64 ADDI
        S.R2 = BitAnd((S.R2 + (160)), 0xFFFFFFFF)
        -- 0x0001ee68 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ee60] = 3

EsoDoom.AotBlocks[0x1ee6c] = function(S)
        -- 0x0001ee6c ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001ee70 ADDI
        S.R10 = BitAnd((S.R10 + (2)), 0xFFFFFFFF)
        -- 0x0001ee74 JAL
        S.R1 = 0x1ee78
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x1ee6c] = 3

EsoDoom.AotBlocks[0x1ee78] = function(S)
        -- 0x0001ee78 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001ee7c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001ee80 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001ee84 JAL
        S.R1 = 0x1ee88
        S.pc = 0x43fc0
        return
end
EsoDoom.AotBlockInsnCounts[0x1ee78] = 4

EsoDoom.AotBlocks[0x1ee88] = function(S)
        -- 0x0001ee88 LHU
        do local a = S.R3 + (-578); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R8 = h end
        -- 0x0001ee8c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001ee90 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0001ee94 ADDI
        S.R8 = BitAnd((S.R8 + (16)), 0xFFFFFFFF)
        -- 0x0001ee98 SLLI
        S.R8 = BitAnd((S.R8 * 65536), 0xFFFFFFFF)
        -- 0x0001ee9c SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x0001eea0 SH
        do local a = S.R3 + (-578)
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
        -- 0x0001eea4 LH
        do local a = S.R3 + (-580); local m = a % 4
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
        -- 0x0001eea8 LW
        S.R13 = S.mem[(S.R3 + (-548))] or 0
        -- 0x0001eeac BEQ
        if S.R9 == S.R20 then S.pc = 0x1eda0 else S.pc = 0x1eeb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ee88] = 10

EsoDoom.AotBlocks[0x1eeb0] = function(S)
        -- 0x0001eeb0 LW
        S.R12 = S.mem[(S.R13 + (8))] or 0
        -- 0x0001eeb4 JAL
        S.pc = 0x1ed70
        return
end
EsoDoom.AotBlockInsnCounts[0x1eeb0] = 2

EsoDoom.AotBlocks[0x1eeb8] = function(S)
        -- 0x0001eeb8 SW
        S.mem[(S.R2 + (108))] = S.R27
        -- 0x0001eebc LUI
        S.R27 = 0x499000
        -- 0x0001eec0 ADDI
        S.R27 = BitAnd((S.R27 + (-1732)), 0xFFFFFFFF)
        -- 0x0001eec4 LW
        S.R15 = S.mem[(S.R27 + (0))] or 0
        -- 0x0001eec8 SW
        S.mem[(S.R2 + (148))] = S.R9
        -- 0x0001eecc SW
        S.mem[(S.R2 + (152))] = S.R8
        -- 0x0001eed0 SW
        S.mem[(S.R2 + (132))] = S.R21
        -- 0x0001eed4 LBU
        do local a = S.R15 + (3); local m = a % 4
          S.R8 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001eed8 LBU
        do local a = S.R15 + (2); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001eedc LW
        S.R9 = S.mem[(S.R3 + (-504))] or 0
        -- 0x0001eee0 SLLI
        S.R8 = BitAnd((S.R8 * 256), 0xFFFFFFFF)
        -- 0x0001eee4 OR
        S.R8 = BitAnd(EsoDoom.BitOr(S.R8, S.R15), 0xFFFFFFFF)
        -- 0x0001eee8 SLLI
        S.R8 = BitAnd((S.R8 * 65536), 0xFFFFFFFF)
        -- 0x0001eeec ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001eef0 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x0001eef4 JAL
        S.R1 = 0x1eef8
        S.pc = 0x54acc
        return
end
EsoDoom.AotBlockInsnCounts[0x1eeb8] = 16

EsoDoom.AotBlocks[0x1eef8] = function(S)
        -- 0x0001eef8 BEQ
        if S.R10 == S.R0 then S.pc = 0x1f148 else S.pc = 0x1eefc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1eef8] = 1

EsoDoom.AotBlocks[0x1eefc] = function(S)
        -- 0x0001eefc ADD
        S.R13 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x0001ef00 ADDI
        S.R15 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001ef04 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001ef08 ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0001ef0c LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001ef10 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001ef14 BEQ
        if S.R14 == S.R12 then S.pc = 0x1f0f4 else S.pc = 0x1ef18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1eefc] = 7

EsoDoom.AotBlocks[0x1ef0c] = function(S)
        -- 0x0001ef0c LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001ef10 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001ef14 BEQ
        if S.R14 == S.R12 then S.pc = 0x1f0f4 else S.pc = 0x1ef18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ef0c] = 3

EsoDoom.AotBlocks[0x1ef18] = function(S)
        -- 0x0001ef18 BNE
        if S.R13 ~= S.R15 then S.pc = 0x1ef0c else S.pc = 0x1ef1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ef18] = 1

EsoDoom.AotBlocks[0x1ef1c] = function(S)
        -- 0x0001ef1c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x0001ef20 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x0001ef24 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x0001ef28 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x0001ef2c LBU
        do local a = S.R9 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001ef30 ADDI
        S.R15 = BitAnd((S.R15 + (100)), 0xFFFFFFFF)
        -- 0x0001ef34 SH
        do local a = S.R3 + (-578)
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
        -- 0x0001ef38 BEQ
        if S.R14 == S.R0 then S.pc = 0x1f150 else S.pc = 0x1ef3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ef1c] = 8

EsoDoom.AotBlocks[0x1ef3c] = function(S)
        -- 0x0001ef3c SW
        S.mem[(S.R2 + (112))] = S.R26
        -- 0x0001ef40 LUI
        S.R26 = 0x47c000
        -- 0x0001ef44 SW
        S.mem[(S.R2 + (144))] = S.R18
        -- 0x0001ef48 SW
        S.mem[(S.R2 + (140))] = S.R19
        -- 0x0001ef4c SW
        S.mem[(S.R2 + (120))] = S.R24
        -- 0x0001ef50 SW
        S.mem[(S.R2 + (116))] = S.R25
        -- 0x0001ef54 SW
        S.mem[(S.R2 + (136))] = S.R20
        -- 0x0001ef58 SW
        S.mem[(S.R2 + (128))] = S.R22
        -- 0x0001ef5c SW
        S.mem[(S.R2 + (124))] = S.R23
        -- 0x0001ef60 ADDI
        S.R26 = BitAnd((S.R26 + (1657)), 0xFFFFFFFF)
        -- 0x0001ef64 ADDI
        S.R19 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001ef68 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001ef6c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0001ef70 ADDI
        S.R25 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0001ef74 ADDI
        S.R24 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001ef78 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001ef7c JAL
        S.R1 = 0x1ef80
        S.pc = 0x54acc
        return
end
EsoDoom.AotBlockInsnCounts[0x1ef3c] = 17

EsoDoom.AotBlocks[0x1ef78] = function(S)
        -- 0x0001ef78 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001ef7c JAL
        S.R1 = 0x1ef80
        S.pc = 0x54acc
        return
end
EsoDoom.AotBlockInsnCounts[0x1ef78] = 2

EsoDoom.AotBlocks[0x1ef80] = function(S)
        -- 0x0001ef80 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001ef84 JAL
        S.pc = 0x1ef94
        return
end
EsoDoom.AotBlockInsnCounts[0x1ef80] = 2

EsoDoom.AotBlocks[0x1ef88] = function(S)
        -- 0x0001ef88 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001ef8c BEQ
        if S.R15 == S.R25 then S.pc = 0x1f10c else S.pc = 0x1ef90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ef88] = 2

EsoDoom.AotBlocks[0x1ef90] = function(S)
        -- 0x0001ef90 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0001ef94 ADD
        S.R15 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x0001ef98 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x0001ef9c BNE
        if S.R10 ~= S.R8 then S.pc = 0x1ef88 else S.pc = 0x1efa0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ef90] = 4

EsoDoom.AotBlocks[0x1ef94] = function(S)
        -- 0x0001ef94 ADD
        S.R15 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x0001ef98 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x0001ef9c BNE
        if S.R10 ~= S.R8 then S.pc = 0x1ef88 else S.pc = 0x1efa0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ef94] = 3

EsoDoom.AotBlocks[0x1efa0] = function(S)
        -- 0x0001efa0 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001efa4 ADDI
        S.R12 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x0001efa8 ADDI
        S.R10 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001efac JAL
        S.R1 = 0x1efb0
        S.pc = 0x1f388
        return
end
EsoDoom.AotBlockInsnCounts[0x1efa0] = 4

EsoDoom.AotBlocks[0x1efb0] = function(S)
        -- 0x0001efb0 ADDI
        S.R10 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001efb4 JAL
        S.R1 = 0x1efb8
        S.pc = 0x54acc
        return
end
EsoDoom.AotBlockInsnCounts[0x1efb0] = 2

EsoDoom.AotBlocks[0x1efb8] = function(S)
        -- 0x0001efb8 ADD
        S.R18 = BitAnd((S.R18 + S.R10), 0xFFFFFFFF)
        -- 0x0001efbc BEQ
        if S.R10 == S.R0 then S.pc = 0x1f140 else S.pc = 0x1efc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1efb8] = 2

EsoDoom.AotBlocks[0x1efbc] = function(S)
        -- 0x0001efbc BEQ
        if S.R10 == S.R0 then S.pc = 0x1f140 else S.pc = 0x1efc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1efbc] = 1

EsoDoom.AotBlocks[0x1efc0] = function(S)
        -- 0x0001efc0 ADDI
        S.R15 = BitAnd((S.R10 + (16)), 0xFFFFFFFF)
        -- 0x0001efc4 ADD
        S.R10 = BitAnd((S.R15 + S.R2), 0xFFFFFFFF)
        -- 0x0001efc8 ADDI
        S.R14 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001efcc ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001efd0 ADDI
        S.R16 = BitAnd((S.R0 + (62)), 0xFFFFFFFF)
        -- 0x0001efd4 JAL
        S.pc = 0x1efe4
        return
end
EsoDoom.AotBlockInsnCounts[0x1efc0] = 6

EsoDoom.AotBlocks[0x1efd8] = function(S)
        -- 0x0001efd8 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0001efdc ADDI
        S.R11 = BitAnd((S.R11 + (4)), 0xFFFFFFFF)
        -- 0x0001efe0 BEQ
        if S.R14 == S.R10 then S.pc = 0x1f034 else S.pc = 0x1efe4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1efd8] = 3

EsoDoom.AotBlocks[0x1efe4] = function(S)
        -- 0x0001efe4 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001efe8 ADD
        S.R12 = BitAnd((S.R26 + S.R15), 0xFFFFFFFF)
        -- 0x0001efec LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001eff0 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x3)
        -- 0x0001eff4 BNE
        if S.R12 ~= S.R24 then S.pc = 0x1effc else S.pc = 0x1eff8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1efe4] = 5

EsoDoom.AotBlocks[0x1eff8] = function(S)
        -- 0x0001eff8 ADDI
        S.R15 = BitAnd((S.R15 + (-32)), 0xFFFFFFFF)
        -- 0x0001effc ADDI
        S.R15 = BitAnd((S.R15 + (-33)), 0xFFFFFFFF)
        -- 0x0001f000 SLLI
        S.R12 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001f004 ADD
        S.R12 = BitAnd((S.R27 + S.R12), 0xFFFFFFFF)
        -- 0x0001f008 BLTU
        if S.R16 < S.R15 then S.pc = 0x1efd8 else S.pc = 0x1f00c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1eff8] = 5

EsoDoom.AotBlocks[0x1effc] = function(S)
        -- 0x0001effc ADDI
        S.R15 = BitAnd((S.R15 + (-33)), 0xFFFFFFFF)
        -- 0x0001f000 SLLI
        S.R12 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001f004 ADD
        S.R12 = BitAnd((S.R27 + S.R12), 0xFFFFFFFF)
        -- 0x0001f008 BLTU
        if S.R16 < S.R15 then S.pc = 0x1efd8 else S.pc = 0x1f00c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1effc] = 4

EsoDoom.AotBlocks[0x1f004] = function(S)
        -- 0x0001f004 ADD
        S.R12 = BitAnd((S.R27 + S.R12), 0xFFFFFFFF)
        -- 0x0001f008 BLTU
        if S.R16 < S.R15 then S.pc = 0x1efd8 else S.pc = 0x1f00c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f004] = 2

EsoDoom.AotBlocks[0x1f00c] = function(S)
        -- 0x0001f00c LW
        S.R12 = S.mem[(S.R12 + (0))] or 0
        -- 0x0001f010 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0001f014 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001f018 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001f01c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0001f020 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x0001f024 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0001f028 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0001f02c ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0001f030 BNE
        if S.R14 ~= S.R10 then S.pc = 0x1efe4 else S.pc = 0x1f034 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f00c] = 10

EsoDoom.AotBlocks[0x1f034] = function(S)
        -- 0x0001f034 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x0001f038 ADD
        S.R9 = BitAnd((S.R9 + S.R11), 0xFFFFFFFF)
        -- 0x0001f03c SRAI
        S.R9 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 1), 0xFFFFFFFF)
        -- 0x0001f040 SUB
        S.R9 = BitAnd((S.R0 - S.R9), 0xFFFFFFFF)
        -- 0x0001f044 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001f048 ADDI
        S.R9 = BitAnd((S.R9 + (160)), 0xFFFFFFFF)
        -- 0x0001f04c LBU
        do local a = S.R2 + (16); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001f050 SLLI
        S.R9 = BitAnd((S.R9 * 65536), 0xFFFFFFFF)
        -- 0x0001f054 SRAI
        S.R9 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x0001f058 SH
        do local a = S.R3 + (-580)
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
        -- 0x0001f05c LH
        do local a = S.R3 + (-578); local m = a % 4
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
        -- 0x0001f060 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001f064 BEQ
        if S.R15 == S.R0 then S.pc = 0x1ee04 else S.pc = 0x1f068 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f034] = 13

EsoDoom.AotBlocks[0x1f068] = function(S)
        -- 0x0001f068 ADDI
        S.R22 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0001f06c ADDI
        S.R6 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001f070 ADDI
        S.R23 = BitAnd((S.R2 + (17)), 0xFFFFFFFF)
        -- 0x0001f074 ADDI
        S.R19 = BitAnd((S.R0 + (62)), 0xFFFFFFFF)
        -- 0x0001f078 ADDI
        S.R20 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x0001f07c JAL
        S.pc = 0x1f0bc
        return
end
EsoDoom.AotBlockInsnCounts[0x1f068] = 6

EsoDoom.AotBlocks[0x1f080] = function(S)
        -- 0x0001f080 LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001f084 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R8 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001f088 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001f08c SLLI
        S.R8 = BitAnd((S.R8 * 256), 0xFFFFFFFF)
        -- 0x0001f090 OR
        S.R8 = BitAnd(EsoDoom.BitOr(S.R8, S.R15), 0xFFFFFFFF)
        -- 0x0001f094 SLLI
        S.R8 = BitAnd((S.R8 * 65536), 0xFFFFFFFF)
        -- 0x0001f098 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x0001f09c ADD
        S.R8 = BitAnd((S.R8 + S.R6), 0xFFFFFFFF)
        -- 0x0001f0a0 BLT
        do local a = S.R20; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1ee00 else S.pc = 0x1f0a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f080] = 9

EsoDoom.AotBlocks[0x1f0a4] = function(S)
        -- 0x0001f0a4 JAL
        S.R1 = 0x1f0a8
        S.pc = 0x43fc0
        return
end
EsoDoom.AotBlockInsnCounts[0x1f0a4] = 1

EsoDoom.AotBlocks[0x1f0a8] = function(S)
        -- 0x0001f0a8 ADDI
        S.R6 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001f0ac LBU
        do local a = S.R23 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001f0b0 ADDI
        S.R23 = BitAnd((S.R23 + (1)), 0xFFFFFFFF)
        -- 0x0001f0b4 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001f0b8 BEQ
        if S.R15 == S.R0 then S.pc = 0x1ee00 else S.pc = 0x1f0bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f0a8] = 5

EsoDoom.AotBlocks[0x1f0ac] = function(S)
        -- 0x0001f0ac LBU
        do local a = S.R23 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001f0b0 ADDI
        S.R23 = BitAnd((S.R23 + (1)), 0xFFFFFFFF)
        -- 0x0001f0b4 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001f0b8 BEQ
        if S.R15 == S.R0 then S.pc = 0x1ee00 else S.pc = 0x1f0bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f0ac] = 4

EsoDoom.AotBlocks[0x1f0bc] = function(S)
        -- 0x0001f0bc ADD
        S.R12 = BitAnd((S.R26 + S.R15), 0xFFFFFFFF)
        -- 0x0001f0c0 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0001f0c4 ADDI
        S.R10 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x0001f0c8 BEQ
        if S.R15 == S.R25 then S.pc = 0x1f100 else S.pc = 0x1f0cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f0bc] = 4

EsoDoom.AotBlocks[0x1f0cc] = function(S)
        -- 0x0001f0cc LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001f0d0 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x3)
        -- 0x0001f0d4 BNE
        if S.R12 ~= S.R24 then S.pc = 0x1f0dc else S.pc = 0x1f0d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f0cc] = 3

EsoDoom.AotBlocks[0x1f0d8] = function(S)
        -- 0x0001f0d8 ADDI
        S.R14 = BitAnd((S.R15 + (-32)), 0xFFFFFFFF)
        -- 0x0001f0dc ADDI
        S.R15 = BitAnd((S.R14 + (-33)), 0xFFFFFFFF)
        -- 0x0001f0e0 SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001f0e4 ADD
        S.R14 = BitAnd((S.R27 + S.R14), 0xFFFFFFFF)
        -- 0x0001f0e8 BGEU
        if S.R19 >= S.R15 then S.pc = 0x1f080 else S.pc = 0x1f0ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f0d8] = 5

EsoDoom.AotBlocks[0x1f0dc] = function(S)
        -- 0x0001f0dc ADDI
        S.R15 = BitAnd((S.R14 + (-33)), 0xFFFFFFFF)
        -- 0x0001f0e0 SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001f0e4 ADD
        S.R14 = BitAnd((S.R27 + S.R14), 0xFFFFFFFF)
        -- 0x0001f0e8 BGEU
        if S.R19 >= S.R15 then S.pc = 0x1f080 else S.pc = 0x1f0ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f0dc] = 4

EsoDoom.AotBlocks[0x1f0ec] = function(S)
        -- 0x0001f0ec ADDI
        S.R6 = BitAnd((S.R6 + (4)), 0xFFFFFFFF)
        -- 0x0001f0f0 JAL
        S.pc = 0x1f0ac
        return
end
EsoDoom.AotBlockInsnCounts[0x1f0ec] = 2

EsoDoom.AotBlocks[0x1f0f4] = function(S)
        -- 0x0001f0f4 ADD
        S.R11 = BitAnd((S.R11 + S.R8), 0xFFFFFFFF)
        -- 0x0001f0f8 BNE
        if S.R13 ~= S.R15 then S.pc = 0x1ef0c else S.pc = 0x1f0fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f0f4] = 2

EsoDoom.AotBlocks[0x1f0fc] = function(S)
        -- 0x0001f0fc JAL
        S.pc = 0x1ef1c
        return
end
EsoDoom.AotBlockInsnCounts[0x1f0fc] = 1

EsoDoom.AotBlocks[0x1f100] = function(S)
        -- 0x0001f100 ADDI
        S.R22 = BitAnd((S.R22 + (12)), 0xFFFFFFFF)
        -- 0x0001f104 ADDI
        S.R6 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001f108 JAL
        S.pc = 0x1f0ac
        return
end
EsoDoom.AotBlockInsnCounts[0x1f100] = 3

EsoDoom.AotBlocks[0x1f10c] = function(S)
        -- 0x0001f10c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001f110 ADDI
        S.R12 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x0001f114 ADDI
        S.R10 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001f118 JAL
        S.R1 = 0x1f11c
        S.pc = 0x1f388
        return
end
EsoDoom.AotBlockInsnCounts[0x1f10c] = 4

EsoDoom.AotBlocks[0x1f11c] = function(S)
        -- 0x0001f11c ADDI
        S.R15 = BitAnd((S.R0 + (79)), 0xFFFFFFFF)
        -- 0x0001f120 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0001f124 BLTU
        if S.R15 < S.R8 then S.pc = 0x1f130 else S.pc = 0x1f128 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f11c] = 3

EsoDoom.AotBlocks[0x1f128] = function(S)
        -- 0x0001f128 ADD
        S.R15 = BitAnd((S.R8 + S.R2), 0xFFFFFFFF)
        -- 0x0001f12c SB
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
        -- 0x0001f130 ADDI
        S.R10 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001f134 ADD
        S.R18 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x0001f138 JAL
        S.R1 = 0x1f13c
        S.pc = 0x54acc
        return
end
EsoDoom.AotBlockInsnCounts[0x1f128] = 5

EsoDoom.AotBlocks[0x1f130] = function(S)
        -- 0x0001f130 ADDI
        S.R10 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001f134 ADD
        S.R18 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x0001f138 JAL
        S.R1 = 0x1f13c
        S.pc = 0x54acc
        return
end
EsoDoom.AotBlockInsnCounts[0x1f130] = 3

EsoDoom.AotBlocks[0x1f13c] = function(S)
        -- 0x0001f13c BNE
        if S.R10 ~= S.R0 then S.pc = 0x1efc0 else S.pc = 0x1f140 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f13c] = 1

EsoDoom.AotBlocks[0x1f140] = function(S)
        -- 0x0001f140 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001f144 JAL
        S.pc = 0x1f034
        return
end
EsoDoom.AotBlockInsnCounts[0x1f140] = 2

EsoDoom.AotBlocks[0x1f148] = function(S)
        -- 0x0001f148 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001f14c JAL
        S.pc = 0x1ef1c
        return
end
EsoDoom.AotBlockInsnCounts[0x1f148] = 2

EsoDoom.AotBlocks[0x1f150] = function(S)
        -- 0x0001f150 LW
        S.R8 = S.mem[(S.R2 + (152))] or 0
        -- 0x0001f154 LW
        S.R9 = S.mem[(S.R2 + (148))] or 0
        -- 0x0001f158 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0001f15c LW
        S.R27 = S.mem[(S.R2 + (108))] or 0
        -- 0x0001f160 JAL
        S.pc = 0x1ee60
        return
end
EsoDoom.AotBlockInsnCounts[0x1f150] = 5

EsoDoom.AotBlocks[0x1f164] = function(S)
        -- 0x0001f164 LHU
        do local a = S.R3 + (-542); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x0001f168 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001f16c SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0001f170 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0001f174 SH
        do local a = S.R3 + (-542)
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
        -- 0x0001f178 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1f180 else S.pc = 0x1f17c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f164] = 6

EsoDoom.AotBlocks[0x1f17c] = function(S)
        -- 0x0001f17c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f17c] = 1

EsoDoom.AotBlocks[0x1f180] = function(S)
        -- 0x0001f180 LHU
        do local a = S.R3 + (-544); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x0001f184 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001f188 SH
        do local a = S.R3 + (-542)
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
        -- 0x0001f18c XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x0001f190 SH
        do local a = S.R3 + (-544)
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
        -- 0x0001f194 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f180] = 6

EsoDoom.AotBlocks[0x1f198] = function(S)
        -- 0x0001f198 LUI
        S.R15 = 0x490000
        -- 0x0001f19c ADDI
        S.R15 = BitAnd((S.R15 + (-980)), 0xFFFFFFFF)
        -- 0x0001f1a0 LW
        S.R14 = S.mem[(S.R3 + (-1404))] or 0
        -- 0x0001f1a4 LHU
        do local a = S.R15 + (20); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R5 = h end
        -- 0x0001f1a8 LW
        S.R13 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x0001f1ac ADDI
        S.R14 = BitAnd((S.R14 + (-3)), 0xFFFFFFFF)
        -- 0x0001f1b0 ADDI
        S.R28 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0001f1b4 SW
        S.mem[(S.R3 + (-548))] = S.R15
        -- 0x0001f1b8 SH
        do local a = S.R3 + (-540)
          local v = S.R5; local m = a % 4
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
        -- 0x0001f1bc ADDI
        S.R11 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001f1c0 SW
        S.mem[(S.R3 + (-492))] = S.R14
        -- 0x0001f1c4 SW
        S.mem[(S.R3 + (-536))] = S.R0
        -- 0x0001f1c8 SH
        do local a = S.R3 + (-544)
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
        -- 0x0001f1cc SH
        do local a = S.R3 + (-542)
          local v = S.R28; local m = a % 4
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
        -- 0x0001f1d0 SW
        S.mem[(S.R3 + (-500))] = S.R0
        -- 0x0001f1d4 SW
        S.mem[(S.R3 + (-504))] = S.R0
        -- 0x0001f1d8 SW
        S.mem[(S.R3 + (-508))] = S.R0
        -- 0x0001f1dc SW
        S.mem[(S.R3 + (-496))] = S.R11
        -- 0x0001f1e0 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001f1e4 BNE
        if S.R13 ~= S.R14 then S.pc = 0x1f238 else S.pc = 0x1f1e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f198] = 20

EsoDoom.AotBlocks[0x1f1e8] = function(S)
        -- 0x0001f1e8 LUI
        S.R14 = 0x490000
        -- 0x0001f1ec ADDI
        S.R14 = BitAnd((S.R14 + (-956)), 0xFFFFFFFF)
        -- 0x0001f1f0 LHU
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
        -- 0x0001f1f4 LHU
        do local a = S.R15 + (18); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R13 = h end
        -- 0x0001f1f8 LW
        S.R28 = S.mem[(S.R14 + (100))] or 0
        -- 0x0001f1fc LW
        S.R6 = S.mem[(S.R14 + (104))] or 0
        -- 0x0001f200 LW
        S.R17 = S.mem[(S.R14 + (108))] or 0
        -- 0x0001f204 LW
        S.R16 = S.mem[(S.R14 + (112))] or 0
        -- 0x0001f208 LW
        S.R10 = S.mem[(S.R14 + (116))] or 0
        -- 0x0001f20c ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x0001f210 ADDI
        S.R13 = BitAnd((S.R13 + (8)), 0xFFFFFFFF)
        -- 0x0001f214 LUI
        S.R11 = 0x490000
        -- 0x0001f218 SW
        S.mem[(S.R14 + (80))] = S.R28
        -- 0x0001f21c SW
        S.mem[(S.R14 + (84))] = S.R6
        -- 0x0001f220 SW
        S.mem[(S.R14 + (88))] = S.R17
        -- 0x0001f224 SW
        S.mem[(S.R14 + (92))] = S.R16
        -- 0x0001f228 SW
        S.mem[(S.R14 + (96))] = S.R10
        -- 0x0001f22c SH
        do local a = S.R15 + (0)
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
        -- 0x0001f230 SH
        do local a = S.R15 + (18)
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
        -- 0x0001f234 SW
        S.mem[(S.R11 + (-1204))] = S.R15
        -- 0x0001f238 LW
        S.R14 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x0001f23c ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0001f240 BLTU
        if S.R15 < S.R14 then S.pc = 0x1f254 else S.pc = 0x1f244 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f1e8] = 23

EsoDoom.AotBlocks[0x1f238] = function(S)
        -- 0x0001f238 LW
        S.R14 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x0001f23c ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0001f240 BLTU
        if S.R15 < S.R14 then S.pc = 0x1f254 else S.pc = 0x1f244 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f238] = 3

EsoDoom.AotBlocks[0x1f244] = function(S)
        -- 0x0001f244 LUI
        S.R14 = 0x490000
        -- 0x0001f248 LHU
        do local a = S.R14 + (-1084); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x0001f24c ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001f250 SH
        do local a = S.R14 + (-1084)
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
        -- 0x0001f254 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f244] = 5

EsoDoom.AotBlocks[0x1f254] = function(S)
        -- 0x0001f254 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f254] = 1

EsoDoom.AotBlocks[0x1f258] = function(S)
        -- 0x0001f258 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0001f25c LUI
        S.R15 = 0x67000
        -- 0x0001f260 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0001f264 ADDI
        S.R9 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0001f268 ADDI
        S.R11 = BitAnd((S.R15 + (-1572)), 0xFFFFFFFF)
        -- 0x0001f26c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0001f270 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0001f274 ADDI
        S.R8 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0001f278 JAL
        S.R1 = 0x1f27c
        S.pc = 0x52498
        return
end
EsoDoom.AotBlockInsnCounts[0x1f258] = 9

EsoDoom.AotBlocks[0x1f27c] = function(S)
        -- 0x0001f27c BEQ
        if S.R10 == S.R0 then S.pc = 0x1f2c0 else S.pc = 0x1f280 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f27c] = 1

EsoDoom.AotBlocks[0x1f280] = function(S)
        -- 0x0001f280 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001f284 ADDI
        S.R12 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001f288 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001f28c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001f290 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x0001f294 JAL
        S.R1 = 0x1f298
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x1f280] = 6

EsoDoom.AotBlocks[0x1f298] = function(S)
        -- 0x0001f298 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001f29c LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001f2a0 JAL
        S.R1 = 0x1f2a4
        S.pc = 0x51b28
        return
end
EsoDoom.AotBlockInsnCounts[0x1f298] = 3

EsoDoom.AotBlocks[0x1f2a4] = function(S)
        -- 0x0001f2a4 SLT
        do local a = S.R9; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = (a < b) and 1 or 0 end
        -- 0x0001f2a8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001f2ac LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001f2b0 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001f2b4 SLTIU
        S.R10 = (S.R10 < 0x1) and 1 or 0
        -- 0x0001f2b8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001f2bc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f2a4] = 7

EsoDoom.AotBlocks[0x1f2c0] = function(S)
        -- 0x0001f2c0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001f2c4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001f2c8 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001f2cc ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001f2d0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001f2d4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f2c0] = 6

EsoDoom.AotBlocks[0x1f2d8] = function(S)
        -- 0x0001f2d8 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001f2dc SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x0001f2e0 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0001f2e4 ADDI
        S.R9 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0001f2e8 LUI
        S.R11 = 0x69000
        -- 0x0001f2ec ADDI
        S.R11 = BitAnd((S.R11 + (284)), 0xFFFFFFFF)
        -- 0x0001f2f0 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0001f2f4 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001f2f8 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001f2fc JAL
        S.R1 = 0x1f300
        S.pc = 0x53494
        return
end
EsoDoom.AotBlockInsnCounts[0x1f2d8] = 10

EsoDoom.AotBlocks[0x1f300] = function(S)
        -- 0x0001f300 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001f304 BNE
        if S.R10 ~= S.R15 then S.pc = 0x1f320 else S.pc = 0x1f308 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f300] = 2

EsoDoom.AotBlocks[0x1f308] = function(S)
        -- 0x0001f308 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001f30c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001f310 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001f314 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001f318 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001f31c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f308] = 6

EsoDoom.AotBlocks[0x1f320] = function(S)
        -- 0x0001f320 LUI
        S.R11 = 0x69000
        -- 0x0001f324 ADDI
        S.R11 = BitAnd((S.R11 + (292)), 0xFFFFFFFF)
        -- 0x0001f328 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001f32c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001f330 JAL
        S.R1 = 0x1f334
        S.pc = 0x53494
        return
end
EsoDoom.AotBlockInsnCounts[0x1f320] = 5

EsoDoom.AotBlocks[0x1f334] = function(S)
        -- 0x0001f334 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001f338 BEQ
        if S.R10 == S.R15 then S.pc = 0x1f308 else S.pc = 0x1f33c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f334] = 2

EsoDoom.AotBlocks[0x1f33c] = function(S)
        -- 0x0001f33c LUI
        S.R11 = 0x69000
        -- 0x0001f340 ADDI
        S.R11 = BitAnd((S.R11 + (300)), 0xFFFFFFFF)
        -- 0x0001f344 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001f348 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001f34c JAL
        S.R1 = 0x1f350
        S.pc = 0x53494
        return
end
EsoDoom.AotBlockInsnCounts[0x1f33c] = 5

EsoDoom.AotBlocks[0x1f350] = function(S)
        -- 0x0001f350 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001f354 BEQ
        if S.R10 == S.R15 then S.pc = 0x1f308 else S.pc = 0x1f358 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f350] = 2

EsoDoom.AotBlocks[0x1f358] = function(S)
        -- 0x0001f358 LUI
        S.R11 = 0x69000
        -- 0x0001f35c ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001f360 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001f364 ADDI
        S.R11 = BitAnd((S.R11 + (308)), 0xFFFFFFFF)
        -- 0x0001f368 JAL
        S.R1 = 0x1f36c
        S.pc = 0x53494
        return
end
EsoDoom.AotBlockInsnCounts[0x1f358] = 5

EsoDoom.AotBlocks[0x1f36c] = function(S)
        -- 0x0001f36c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001f370 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001f374 ADDI
        S.R10 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x0001f378 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001f37c SLTIU
        S.R10 = (S.R10 < 0x1) and 1 or 0
        -- 0x0001f380 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001f384 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f36c] = 7

EsoDoom.AotBlocks[0x1f388] = function(S)
        -- 0x0001f388 BNE
        if S.R12 ~= S.R0 then S.pc = 0x1f394 else S.pc = 0x1f38c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f388] = 1

EsoDoom.AotBlocks[0x1f38c] = function(S)
        -- 0x0001f38c ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0001f390 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f38c] = 2

EsoDoom.AotBlocks[0x1f394] = function(S)
        -- 0x0001f394 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0001f398 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0001f39c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0001f3a0 ADD
        S.R13 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x0001f3a4 SB
        do local a = S.R13 + (0)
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
        -- 0x0001f3a8 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0001f3ac SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x0001f3b0 JAL
        S.R1 = 0x1f3b4
        S.pc = 0x542c0
        return
end
EsoDoom.AotBlockInsnCounts[0x1f394] = 8

EsoDoom.AotBlocks[0x1f3b4] = function(S)
        -- 0x0001f3b4 LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001f3b8 JAL
        S.R1 = 0x1f3bc
        S.pc = 0x54acc
        return
end
EsoDoom.AotBlockInsnCounts[0x1f3b4] = 2

EsoDoom.AotBlocks[0x1f3bc] = function(S)
        -- 0x0001f3bc LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001f3c0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001f3c4 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0001f3c8 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001f3cc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001f3d0 SLTIU
        S.R12 = (S.R12 < 0x1) and 1 or 0
        -- 0x0001f3d4 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0001f3d8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f3bc] = 8

EsoDoom.AotBlocks[0x1f3dc] = function(S)
        -- 0x0001f3dc ADDI
        S.R2 = BitAnd((S.R2 + (-96)), 0xFFFFFFFF)
        -- 0x0001f3e0 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x0001f3e4 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x0001f3e8 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x0001f3ec SW
        S.mem[(S.R2 + (84))] = S.R15
        -- 0x0001f3f0 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x0001f3f4 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x0001f3f8 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x0001f3fc SW
        S.mem[(S.R2 + (68))] = S.R11
        -- 0x0001f400 SW
        S.mem[(S.R2 + (72))] = S.R12
        -- 0x0001f404 SW
        S.mem[(S.R2 + (76))] = S.R13
        -- 0x0001f408 SW
        S.mem[(S.R2 + (80))] = S.R14
        -- 0x0001f40c SW
        S.mem[(S.R2 + (88))] = S.R16
        -- 0x0001f410 SW
        S.mem[(S.R2 + (92))] = S.R17
        -- 0x0001f414 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001f418 JAL
        S.R1 = 0x1f41c
        S.pc = 0x54acc
        return
end
EsoDoom.AotBlockInsnCounts[0x1f3dc] = 16

EsoDoom.AotBlocks[0x1f41c] = function(S)
        -- 0x0001f41c LW
        S.R15 = S.mem[(S.R2 + (68))] or 0
        -- 0x0001f420 ADDI
        S.R9 = BitAnd((S.R2 + (68)), 0xFFFFFFFF)
        -- 0x0001f424 SW
        S.mem[(S.R2 + (28))] = S.R9
        -- 0x0001f428 ADDI
        S.R8 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0001f42c BEQ
        if S.R15 == S.R0 then S.pc = 0x1f4f4 else S.pc = 0x1f430 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f41c] = 5

EsoDoom.AotBlocks[0x1f430] = function(S)
        -- 0x0001f430 ADDI
        S.R18 = BitAnd((S.R2 + (72)), 0xFFFFFFFF)
        -- 0x0001f434 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001f438 JAL
        S.R1 = 0x1f43c
        S.pc = 0x54acc
        return
end
EsoDoom.AotBlockInsnCounts[0x1f430] = 3

EsoDoom.AotBlocks[0x1f434] = function(S)
        -- 0x0001f434 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001f438 JAL
        S.R1 = 0x1f43c
        S.pc = 0x54acc
        return
end
EsoDoom.AotBlockInsnCounts[0x1f434] = 2

EsoDoom.AotBlocks[0x1f43c] = function(S)
        -- 0x0001f43c LW
        S.R15 = S.mem[(S.R18 + (0))] or 0
        -- 0x0001f440 ADDI
        S.R18 = BitAnd((S.R18 + (4)), 0xFFFFFFFF)
        -- 0x0001f444 ADD
        S.R8 = BitAnd((S.R8 + S.R10), 0xFFFFFFFF)
        -- 0x0001f448 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1f434 else S.pc = 0x1f44c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f43c] = 4

EsoDoom.AotBlocks[0x1f44c] = function(S)
        -- 0x0001f44c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001f450 JAL
        S.R1 = 0x1f454
        S.pc = 0x4bce8
        return
end
EsoDoom.AotBlockInsnCounts[0x1f44c] = 2

EsoDoom.AotBlocks[0x1f454] = function(S)
        -- 0x0001f454 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001f458 BEQ
        if S.R10 == S.R0 then S.pc = 0x1f50c else S.pc = 0x1f45c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f454] = 2

EsoDoom.AotBlocks[0x1f45c] = function(S)
        -- 0x0001f45c BNE
        if S.R8 ~= S.R0 then S.pc = 0x1f4d8 else S.pc = 0x1f460 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f45c] = 1

EsoDoom.AotBlocks[0x1f460] = function(S)
        -- 0x0001f460 SW
        S.mem[(S.R2 + (28))] = S.R9
        -- 0x0001f464 LW
        S.R18 = S.mem[(S.R9 + (0))] or 0
        -- 0x0001f468 ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x0001f46c ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001f470 BEQ
        if S.R18 == S.R0 then S.pc = 0x1f4b4 else S.pc = 0x1f474 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f460] = 5

EsoDoom.AotBlocks[0x1f464] = function(S)
        -- 0x0001f464 LW
        S.R18 = S.mem[(S.R9 + (0))] or 0
        -- 0x0001f468 ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x0001f46c ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001f470 BEQ
        if S.R18 == S.R0 then S.pc = 0x1f4b4 else S.pc = 0x1f474 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f464] = 4

EsoDoom.AotBlocks[0x1f474] = function(S)
        -- 0x0001f474 JAL
        S.R1 = 0x1f478
        S.pc = 0x54acc
        return
end
EsoDoom.AotBlockInsnCounts[0x1f474] = 1

EsoDoom.AotBlocks[0x1f478] = function(S)
        -- 0x0001f478 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001f47c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001f480 BGEU
        if S.R8 >= S.R10 then S.pc = 0x1f488 else S.pc = 0x1f484 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f478] = 3

EsoDoom.AotBlocks[0x1f484] = function(S)
        -- 0x0001f484 ADDI
        S.R15 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001f488 SUB
        S.R12 = BitAnd((S.R8 - S.R15), 0xFFFFFFFF)
        -- 0x0001f48c ADD
        S.R10 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x0001f490 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0001f494 ADD
        S.R14 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x0001f498 BEQ
        if S.R8 == S.R15 then S.pc = 0x1f464 else S.pc = 0x1f49c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f484] = 6

EsoDoom.AotBlocks[0x1f488] = function(S)
        -- 0x0001f488 SUB
        S.R12 = BitAnd((S.R8 - S.R15), 0xFFFFFFFF)
        -- 0x0001f48c ADD
        S.R10 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x0001f490 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0001f494 ADD
        S.R14 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x0001f498 BEQ
        if S.R8 == S.R15 then S.pc = 0x1f464 else S.pc = 0x1f49c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f488] = 5

EsoDoom.AotBlocks[0x1f49c] = function(S)
        -- 0x0001f49c SB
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
        -- 0x0001f4a0 ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x0001f4a4 JAL
        S.R1 = 0x1f4a8
        S.pc = 0x542c0
        return
end
EsoDoom.AotBlockInsnCounts[0x1f49c] = 3

EsoDoom.AotBlocks[0x1f4a8] = function(S)
        -- 0x0001f4a8 LW
        S.R18 = S.mem[(S.R9 + (-4))] or 0
        -- 0x0001f4ac ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001f4b0 BNE
        if S.R18 ~= S.R0 then S.pc = 0x1f474 else S.pc = 0x1f4b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f4a8] = 3

EsoDoom.AotBlocks[0x1f4b4] = function(S)
        -- 0x0001f4b4 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0001f4b8 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0001f4bc LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x0001f4c0 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x0001f4c4 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x0001f4c8 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001f4cc LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001f4d0 ADDI
        S.R2 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x0001f4d4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f4b4] = 9

EsoDoom.AotBlocks[0x1f4d8] = function(S)
        -- 0x0001f4d8 ADDI
        S.R12 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x0001f4dc ADD
        S.R15 = BitAnd((S.R19 + S.R12), 0xFFFFFFFF)
        -- 0x0001f4e0 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0001f4e4 SB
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
        -- 0x0001f4e8 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001f4ec JAL
        S.R1 = 0x1f4f0
        S.pc = 0x542c0
        return
end
EsoDoom.AotBlockInsnCounts[0x1f4d8] = 6

EsoDoom.AotBlocks[0x1f4dc] = function(S)
        -- 0x0001f4dc ADD
        S.R15 = BitAnd((S.R19 + S.R12), 0xFFFFFFFF)
        -- 0x0001f4e0 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0001f4e4 SB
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
        -- 0x0001f4e8 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001f4ec JAL
        S.R1 = 0x1f4f0
        S.pc = 0x542c0
        return
end
EsoDoom.AotBlockInsnCounts[0x1f4dc] = 5

EsoDoom.AotBlocks[0x1f4f0] = function(S)
        -- 0x0001f4f0 JAL
        S.pc = 0x1f460
        return
end
EsoDoom.AotBlockInsnCounts[0x1f4f0] = 1

EsoDoom.AotBlocks[0x1f4f4] = function(S)
        -- 0x0001f4f4 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0001f4f8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001f4fc JAL
        S.R1 = 0x1f500
        S.pc = 0x4bce8
        return
end
EsoDoom.AotBlockInsnCounts[0x1f4f4] = 3

EsoDoom.AotBlocks[0x1f500] = function(S)
        -- 0x0001f500 LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001f504 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001f508 BNE
        if S.R10 ~= S.R0 then S.pc = 0x1f4dc else S.pc = 0x1f50c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f500] = 3

EsoDoom.AotBlocks[0x1f50c] = function(S)
        -- 0x0001f50c LUI
        S.R10 = 0x69000
        -- 0x0001f510 ADDI
        S.R10 = BitAnd((S.R10 + (312)), 0xFFFFFFFF)
        -- 0x0001f514 JAL
        S.R1 = 0x1f518
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x1f50c] = 3

EsoDoom.AotBlocks[0x1f518] = function(S)
        -- 0x0001f518 JAL
        S.pc = 0x1f4b4
        return
end
EsoDoom.AotBlockInsnCounts[0x1f518] = 1

EsoDoom.AotBlocks[0x1f51c] = function(S)
        -- 0x0001f51c ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001f520 LUI
        S.R11 = 0x69000
        -- 0x0001f524 LUI
        S.R10 = 0x69000
        -- 0x0001f528 ADDI
        S.R11 = BitAnd((S.R11 + (360)), 0xFFFFFFFF)
        -- 0x0001f52c ADDI
        S.R10 = BitAnd((S.R10 + (364)), 0xFFFFFFFF)
        -- 0x0001f530 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001f534 JAL
        S.pc = 0x1f3dc
        return
end
EsoDoom.AotBlockInsnCounts[0x1f51c] = 7

EsoDoom.AotBlocks[0x1f538] = function(S)
        -- 0x0001f538 BNE
        if S.R11 ~= S.R0 then S.pc = 0x1f544 else S.pc = 0x1f53c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f538] = 1

EsoDoom.AotBlocks[0x1f53c] = function(S)
        -- 0x0001f53c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001f540 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f53c] = 2

EsoDoom.AotBlocks[0x1f544] = function(S)
        -- 0x0001f544 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0001f548 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0001f54c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0001f550 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001f554 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0001f558 JAL
        S.R1 = 0x1f55c
        S.pc = 0x53674
        return
end
EsoDoom.AotBlockInsnCounts[0x1f544] = 6

EsoDoom.AotBlocks[0x1f55c] = function(S)
        -- 0x0001f55c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001f560 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1f568 else S.pc = 0x1f564 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f55c] = 2

EsoDoom.AotBlocks[0x1f564] = function(S)
        -- 0x0001f564 BLTU
        if S.R10 < S.R15 then S.pc = 0x1f574 else S.pc = 0x1f568 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f564] = 1

EsoDoom.AotBlocks[0x1f568] = function(S)
        -- 0x0001f568 ADDI
        S.R10 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001f56c ADD
        S.R14 = BitAnd((S.R8 + S.R10), 0xFFFFFFFF)
        -- 0x0001f570 SB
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
        -- 0x0001f574 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001f578 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001f57c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001f580 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f568] = 7

EsoDoom.AotBlocks[0x1f574] = function(S)
        -- 0x0001f574 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001f578 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001f57c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001f580 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f574] = 4

EsoDoom.AotBlocks[0x1f584] = function(S)
        -- 0x0001f584 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x0001f588 ADDI
        S.R6 = BitAnd((S.R2 + (60)), 0xFFFFFFFF)
        -- 0x0001f58c SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0001f590 SW
        S.mem[(S.R2 + (60))] = S.R13
        -- 0x0001f594 SW
        S.mem[(S.R2 + (64))] = S.R14
        -- 0x0001f598 SW
        S.mem[(S.R2 + (68))] = S.R15
        -- 0x0001f59c SW
        S.mem[(S.R2 + (72))] = S.R16
        -- 0x0001f5a0 SW
        S.mem[(S.R2 + (76))] = S.R17
        -- 0x0001f5a4 SW
        S.mem[(S.R2 + (28))] = S.R6
        -- 0x0001f5a8 BNE
        if S.R11 ~= S.R0 then S.pc = 0x1f5bc else S.pc = 0x1f5ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f584] = 10

EsoDoom.AotBlocks[0x1f5ac] = function(S)
        -- 0x0001f5ac LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001f5b0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001f5b4 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0001f5b8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f5ac] = 4

EsoDoom.AotBlocks[0x1f5bc] = function(S)
        -- 0x0001f5bc ADDI
        S.R13 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x0001f5c0 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0001f5c4 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0001f5c8 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001f5cc JAL
        S.R1 = 0x1f5d0
        S.pc = 0x53674
        return
end
EsoDoom.AotBlockInsnCounts[0x1f5bc] = 5

EsoDoom.AotBlocks[0x1f5d0] = function(S)
        -- 0x0001f5d0 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001f5d4 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1f5dc else S.pc = 0x1f5d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f5d0] = 2

EsoDoom.AotBlocks[0x1f5d8] = function(S)
        -- 0x0001f5d8 BLTU
        if S.R10 < S.R15 then S.pc = 0x1f5f8 else S.pc = 0x1f5dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f5d8] = 1

EsoDoom.AotBlocks[0x1f5dc] = function(S)
        -- 0x0001f5dc ADDI
        S.R10 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001f5e0 ADD
        S.R14 = BitAnd((S.R8 + S.R10), 0xFFFFFFFF)
        -- 0x0001f5e4 SB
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
        -- 0x0001f5e8 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0001f5ec LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001f5f0 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0001f5f4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f5dc] = 7

EsoDoom.AotBlocks[0x1f5f8] = function(S)
        -- 0x0001f5f8 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0001f5fc LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001f600 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0001f604 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f5f8] = 4

EsoDoom.AotBlocks[0x1f608] = function(S)
        -- 0x0001f608 LW
        S.R15 = S.mem[(S.R3 + (-484))] or 0
        -- 0x0001f60c LUI
        S.R14 = 0x6b000
        -- 0x0001f610 ADDI
        S.R14 = BitAnd((S.R14 + (-348)), 0xFFFFFFFF)
        -- 0x0001f614 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001f618 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x0001f61c ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0001f620 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001f624 SW
        S.mem[(S.R3 + (-484))] = S.R15
        -- 0x0001f628 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f608] = 9

EsoDoom.AotBlocks[0x1f62c] = function(S)
        -- 0x0001f62c LW
        S.R15 = S.mem[(S.R3 + (-480))] or 0
        -- 0x0001f630 LUI
        S.R14 = 0x6b000
        -- 0x0001f634 ADDI
        S.R14 = BitAnd((S.R14 + (-348)), 0xFFFFFFFF)
        -- 0x0001f638 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001f63c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x0001f640 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0001f644 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001f648 SW
        S.mem[(S.R3 + (-480))] = S.R15
        -- 0x0001f64c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f62c] = 9

EsoDoom.AotBlocks[0x1f650] = function(S)
        -- 0x0001f650 SW
        S.mem[(S.R3 + (-484))] = S.R0
        -- 0x0001f654 SW
        S.mem[(S.R3 + (-480))] = S.R0
        -- 0x0001f658 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f650] = 3

EsoDoom.AotBlocks[0x1f65c] = function(S)
        -- 0x0001f65c LW
        S.R15 = S.mem[(S.R10 + (36))] or 0
        -- 0x0001f660 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0001f664 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0001f668 ADDI
        S.R17 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001f66c ADDI
        S.R16 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001f670 BEQ
        if S.R15 == S.R17 then S.pc = 0x1f6d0 else S.pc = 0x1f674 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f65c] = 6

EsoDoom.AotBlocks[0x1f674] = function(S)
        -- 0x0001f674 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001f678 BEQ
        if S.R15 == S.R14 then S.pc = 0x1f688 else S.pc = 0x1f67c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f674] = 2

EsoDoom.AotBlocks[0x1f67c] = function(S)
        -- 0x0001f67c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001f680 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001f684 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f67c] = 3

EsoDoom.AotBlocks[0x1f688] = function(S)
        -- 0x0001f688 LW
        S.R12 = S.mem[(S.R10 + (24))] or 0
        -- 0x0001f68c LW
        S.R11 = S.mem[(S.R10 + (28))] or 0
        -- 0x0001f690 LW
        S.R10 = S.mem[(S.R10 + (16))] or 0
        -- 0x0001f694 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001f698 SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x0001f69c SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x0001f6a0 JAL
        S.R1 = 0x1f6a4
        S.pc = 0x2409c
        return
end
EsoDoom.AotBlockInsnCounts[0x1f688] = 7

EsoDoom.AotBlocks[0x1f6a4] = function(S)
        -- 0x0001f6a4 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001f6a8 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001f6ac LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001f6b0 ADDI
        S.R17 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001f6b4 BNE
        if S.R10 ~= S.R14 then S.pc = 0x1f67c else S.pc = 0x1f6b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f6a4] = 5

EsoDoom.AotBlocks[0x1f6b8] = function(S)
        -- 0x0001f6b8 LW
        S.R14 = S.mem[(S.R16 + (12))] or 0
        -- 0x0001f6bc BEQ
        if S.R14 == S.R15 then S.pc = 0x1f7bc else S.pc = 0x1f6c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f6b8] = 2

EsoDoom.AotBlocks[0x1f6c0] = function(S)
        -- 0x0001f6c0 ADDI
        S.R14 = BitAnd((S.R14 + (-3)), 0xFFFFFFFF)
        -- 0x0001f6c4 BLTU
        if S.R10 < S.R14 then S.pc = 0x1f67c else S.pc = 0x1f6c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f6c0] = 2

EsoDoom.AotBlocks[0x1f6c8] = function(S)
        -- 0x0001f6c8 SW
        S.mem[(S.R16 + (36))] = S.R17
        -- 0x0001f6cc JAL
        S.pc = 0x1f67c
        return
end
EsoDoom.AotBlockInsnCounts[0x1f6c8] = 2

EsoDoom.AotBlocks[0x1f6d0] = function(S)
        -- 0x0001f6d0 LW
        S.R13 = S.mem[(S.R10 + (32))] or 0
        -- 0x0001f6d4 LW
        S.R12 = S.mem[(S.R10 + (20))] or 0
        -- 0x0001f6d8 LW
        S.R11 = S.mem[(S.R10 + (28))] or 0
        -- 0x0001f6dc LW
        S.R10 = S.mem[(S.R10 + (16))] or 0
        -- 0x0001f6e0 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001f6e4 SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x0001f6e8 JAL
        S.R1 = 0x1f6ec
        S.pc = 0x2409c
        return
end
EsoDoom.AotBlockInsnCounts[0x1f6d0] = 7

EsoDoom.AotBlocks[0x1f6ec] = function(S)
        -- 0x0001f6ec ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001f6f0 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001f6f4 BEQ
        if S.R10 == S.R15 then S.pc = 0x1f720 else S.pc = 0x1f6f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f6ec] = 3

EsoDoom.AotBlocks[0x1f6f8] = function(S)
        -- 0x0001f6f8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001f6fc BNE
        if S.R10 ~= S.R15 then S.pc = 0x1f67c else S.pc = 0x1f700 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f6f8] = 2

EsoDoom.AotBlocks[0x1f700] = function(S)
        -- 0x0001f700 LW
        S.R15 = S.mem[(S.R16 + (12))] or 0
        -- 0x0001f704 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0001f708 BGEU
        if S.R14 >= S.R15 then S.pc = 0x1f7b4 else S.pc = 0x1f70c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f700] = 3

EsoDoom.AotBlocks[0x1f70c] = function(S)
        -- 0x0001f70c ADDI
        S.R14 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0001f710 BNE
        if S.R15 ~= S.R14 then S.pc = 0x1f67c else S.pc = 0x1f714 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f70c] = 2

EsoDoom.AotBlocks[0x1f714] = function(S)
        -- 0x0001f714 LUI
        S.R15 = 0x2000
        -- 0x0001f718 SW
        S.mem[(S.R16 + (28))] = S.R15
        -- 0x0001f71c JAL
        S.pc = 0x1f67c
        return
end
EsoDoom.AotBlockInsnCounts[0x1f714] = 3

EsoDoom.AotBlocks[0x1f720] = function(S)
        -- 0x0001f720 LW
        S.R15 = S.mem[(S.R16 + (12))] or 0
        -- 0x0001f724 ADDI
        S.R14 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0001f728 BLTU
        if S.R14 < S.R15 then S.pc = 0x1f67c else S.pc = 0x1f72c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f720] = 3

EsoDoom.AotBlocks[0x1f72c] = function(S)
        -- 0x0001f72c LUI
        S.R14 = 0x6b000
        -- 0x0001f730 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001f734 ADDI
        S.R14 = BitAnd((S.R14 + (-92)), 0xFFFFFFFF)
        -- 0x0001f738 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001f73c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001f740 JALR
        do local t = S.R15 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f72c] = 6

EsoDoom.AotBlocks[0x1f744] = function(S)
        -- 0x0001f744 LUI
        S.R15 = 0x10000
        -- 0x0001f748 SW
        S.mem[(S.R16 + (28))] = S.R15
        -- 0x0001f74c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001f750 SW
        S.mem[(S.R16 + (36))] = S.R15
        -- 0x0001f754 JAL
        S.pc = 0x1f67c
        return
end
EsoDoom.AotBlockInsnCounts[0x1f744] = 5

EsoDoom.AotBlocks[0x1f74c] = function(S)
        -- 0x0001f74c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001f750 SW
        S.mem[(S.R16 + (36))] = S.R15
        -- 0x0001f754 JAL
        S.pc = 0x1f67c
        return
end
EsoDoom.AotBlockInsnCounts[0x1f74c] = 3

EsoDoom.AotBlocks[0x1f758] = function(S)
        -- 0x0001f758 LUI
        S.R11 = 0x499000
        -- 0x0001f75c ADDI
        S.R11 = BitAnd((S.R11 + (-932)), 0xFFFFFFFF)
        -- 0x0001f760 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0001f764 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001f768 ADDI
        S.R12 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x0001f76c JAL
        S.pc = 0x1f77c
        return
end
EsoDoom.AotBlockInsnCounts[0x1f758] = 6

EsoDoom.AotBlocks[0x1f770] = function(S)
        -- 0x0001f770 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001f774 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x0001f778 BEQ
        if S.R15 == S.R12 then S.pc = 0x1f67c else S.pc = 0x1f77c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f770] = 3

EsoDoom.AotBlocks[0x1f77c] = function(S)
        -- 0x0001f77c LW
        S.R13 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001f780 BNE
        if S.R16 ~= S.R13 then S.pc = 0x1f770 else S.pc = 0x1f784 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f77c] = 2

EsoDoom.AotBlocks[0x1f784] = function(S)
        -- 0x0001f784 LW
        S.R14 = S.mem[(S.R16 + (16))] or 0
        -- 0x0001f788 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0001f78c SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x0001f790 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0001f794 SW
        S.mem[(S.R14 + (76))] = S.R0
        -- 0x0001f798 JAL
        S.R1 = 0x1f79c
        S.pc = 0x39034
        return
end
EsoDoom.AotBlockInsnCounts[0x1f784] = 6

EsoDoom.AotBlocks[0x1f79c] = function(S)
        -- 0x0001f79c LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001f7a0 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001f7a4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001f7a8 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0001f7ac SW
        S.mem[(S.R11 + (0))] = S.R0
        -- 0x0001f7b0 JAL
        S.pc = 0x1f67c
        return
end
EsoDoom.AotBlockInsnCounts[0x1f79c] = 6

EsoDoom.AotBlocks[0x1f7b4] = function(S)
        -- 0x0001f7b4 BLTU
        if S.R10 < S.R15 then S.pc = 0x1f714 else S.pc = 0x1f7b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f7b4] = 1

EsoDoom.AotBlocks[0x1f7b8] = function(S)
        -- 0x0001f7b8 JAL
        S.pc = 0x1f67c
        return
end
EsoDoom.AotBlockInsnCounts[0x1f7b8] = 1

EsoDoom.AotBlocks[0x1f7bc] = function(S)
        -- 0x0001f7bc LUI
        S.R11 = 0x499000
        -- 0x0001f7c0 ADDI
        S.R11 = BitAnd((S.R11 + (-932)), 0xFFFFFFFF)
        -- 0x0001f7c4 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0001f7c8 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001f7cc ADDI
        S.R12 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x0001f7d0 JAL
        S.pc = 0x1f7e0
        return
end
EsoDoom.AotBlockInsnCounts[0x1f7bc] = 6

EsoDoom.AotBlocks[0x1f7d4] = function(S)
        -- 0x0001f7d4 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001f7d8 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x0001f7dc BEQ
        if S.R15 == S.R12 then S.pc = 0x1f67c else S.pc = 0x1f7e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f7d4] = 3

EsoDoom.AotBlocks[0x1f7e0] = function(S)
        -- 0x0001f7e0 LW
        S.R13 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001f7e4 BNE
        if S.R16 ~= S.R13 then S.pc = 0x1f7d4 else S.pc = 0x1f7e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f7e0] = 2

EsoDoom.AotBlocks[0x1f7e8] = function(S)
        -- 0x0001f7e8 JAL
        S.pc = 0x1f784
        return
end
EsoDoom.AotBlockInsnCounts[0x1f7e8] = 1

EsoDoom.AotBlocks[0x1f7ec] = function(S)
        -- 0x0001f7ec ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0001f7f0 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0001f7f4 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0001f7f8 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0001f7fc SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0001f800 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0001f804 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0001f808 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x0001f80c SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x0001f810 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x0001f814 ADDI
        S.R14 = BitAnd((S.R11 + (-3)), 0xFFFFFFFF)
        -- 0x0001f818 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001f81c ADDI
        S.R19 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0001f820 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001f824 BGEU
        if S.R15 >= S.R14 then S.pc = 0x1f9cc else S.pc = 0x1f828 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f7ec] = 15

EsoDoom.AotBlocks[0x1f828] = function(S)
        -- 0x0001f828 LUI
        S.R15 = 0x6b000
        -- 0x0001f82c ADDI
        S.R15 = BitAnd((S.R15 + (-68)), 0xFFFFFFFF)
        -- 0x0001f830 SLLI
        S.R22 = BitAnd((S.R19 * 4), 0xFFFFFFFF)
        -- 0x0001f834 LUI
        S.R21 = 0x1f000
        -- 0x0001f838 ADD
        S.R22 = BitAnd((S.R22 + S.R15), 0xFFFFFFFF)
        -- 0x0001f83c ADDI
        S.R21 = BitAnd((S.R21 + (1628)), 0xFFFFFFFF)
        -- 0x0001f840 ADDI
        S.R23 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001f844 ADDI
        S.R8 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001f848 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001f84c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001f850 JAL
        S.R1 = 0x1f854
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x1f828] = 11

EsoDoom.AotBlocks[0x1f848] = function(S)
        -- 0x0001f848 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001f84c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001f850 JAL
        S.R1 = 0x1f854
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x1f848] = 3

EsoDoom.AotBlocks[0x1f854] = function(S)
        -- 0x0001f854 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001f858 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1f938 else S.pc = 0x1f85c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f854] = 2

EsoDoom.AotBlocks[0x1f85c] = function(S)
        -- 0x0001f85c ADDI
        S.R15 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x0001f860 MUL
        do local a = S.R8; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001f864 LW
        S.R9 = S.mem[(S.R3 + (-192))] or 0
        -- 0x0001f868 ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x0001f86c LW
        S.R15 = S.mem[(S.R9 + (76))] or 0
        -- 0x0001f870 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1f848 else S.pc = 0x1f874 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f85c] = 6

EsoDoom.AotBlocks[0x1f874] = function(S)
        -- 0x0001f874 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001f878 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0001f87c ADDI
        S.R10 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x0001f880 JAL
        S.R1 = 0x1f884
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x1f874] = 4

EsoDoom.AotBlocks[0x1f884] = function(S)
        -- 0x0001f884 ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001f888 JAL
        S.R1 = 0x1f88c
        S.pc = 0x39014
        return
end
EsoDoom.AotBlockInsnCounts[0x1f884] = 2

EsoDoom.AotBlocks[0x1f88c] = function(S)
        -- 0x0001f88c SW
        S.mem[(S.R9 + (76))] = S.R23
        -- 0x0001f890 SW
        S.mem[(S.R23 + (8))] = S.R21
        -- 0x0001f894 SW
        S.mem[(S.R23 + (16))] = S.R9
        -- 0x0001f898 SW
        S.mem[(S.R23 + (32))] = S.R0
        -- 0x0001f89c ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0001f8a0 BLTU
        if S.R15 < S.R19 then S.pc = 0x1f8dc else S.pc = 0x1f8a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f88c] = 6

EsoDoom.AotBlocks[0x1f8a4] = function(S)
        -- 0x0001f8a4 LW
        S.R15 = S.mem[(S.R22 + (0))] or 0
        -- 0x0001f8a8 JALR
        do local t = S.R15 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f8a4] = 2

EsoDoom.AotBlocks[0x1f8ac] = function(S)
        -- 0x0001f8ac LW
        S.R15 = S.mem[(S.R9 + (4))] or 0
        -- 0x0001f8b0 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001f8b4 SW
        S.mem[(S.R23 + (32))] = S.R14
        -- 0x0001f8b8 SW
        S.mem[(S.R23 + (24))] = S.R15
        -- 0x0001f8bc LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x0001f8c0 LUI
        S.R14 = 0x80000
        -- 0x0001f8c4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001f8c8 SW
        S.mem[(S.R23 + (20))] = S.R15
        -- 0x0001f8cc ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001f8d0 LUI
        S.R15 = 0x10000
        -- 0x0001f8d4 SW
        S.mem[(S.R23 + (36))] = S.R14
        -- 0x0001f8d8 SW
        S.mem[(S.R23 + (28))] = S.R15
        -- 0x0001f8dc LH
        do local a = S.R9 + (16); local m = a % 4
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
        -- 0x0001f8e0 LUI
        S.R11 = 0x499000
        -- 0x0001f8e4 ADDI
        S.R11 = BitAnd((S.R11 + (-932)), 0xFFFFFFFF)
        -- 0x0001f8e8 SW
        S.mem[(S.R23 + (40))] = S.R15
        -- 0x0001f8ec SW
        S.mem[(S.R23 + (12))] = S.R19
        -- 0x0001f8f0 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0001f8f4 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001f8f8 ADDI
        S.R12 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x0001f8fc JAL
        S.pc = 0x1f90c
        return
end
EsoDoom.AotBlockInsnCounts[0x1f8ac] = 21

EsoDoom.AotBlocks[0x1f8c0] = function(S)
        -- 0x0001f8c0 LUI
        S.R14 = 0x80000
        -- 0x0001f8c4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001f8c8 SW
        S.mem[(S.R23 + (20))] = S.R15
        -- 0x0001f8cc ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001f8d0 LUI
        S.R15 = 0x10000
        -- 0x0001f8d4 SW
        S.mem[(S.R23 + (36))] = S.R14
        -- 0x0001f8d8 SW
        S.mem[(S.R23 + (28))] = S.R15
        -- 0x0001f8dc LH
        do local a = S.R9 + (16); local m = a % 4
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
        -- 0x0001f8e0 LUI
        S.R11 = 0x499000
        -- 0x0001f8e4 ADDI
        S.R11 = BitAnd((S.R11 + (-932)), 0xFFFFFFFF)
        -- 0x0001f8e8 SW
        S.mem[(S.R23 + (40))] = S.R15
        -- 0x0001f8ec SW
        S.mem[(S.R23 + (12))] = S.R19
        -- 0x0001f8f0 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0001f8f4 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001f8f8 ADDI
        S.R12 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x0001f8fc JAL
        S.pc = 0x1f90c
        return
end
EsoDoom.AotBlockInsnCounts[0x1f8c0] = 16

EsoDoom.AotBlocks[0x1f8cc] = function(S)
        -- 0x0001f8cc ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001f8d0 LUI
        S.R15 = 0x10000
        -- 0x0001f8d4 SW
        S.mem[(S.R23 + (36))] = S.R14
        -- 0x0001f8d8 SW
        S.mem[(S.R23 + (28))] = S.R15
        -- 0x0001f8dc LH
        do local a = S.R9 + (16); local m = a % 4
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
        -- 0x0001f8e0 LUI
        S.R11 = 0x499000
        -- 0x0001f8e4 ADDI
        S.R11 = BitAnd((S.R11 + (-932)), 0xFFFFFFFF)
        -- 0x0001f8e8 SW
        S.mem[(S.R23 + (40))] = S.R15
        -- 0x0001f8ec SW
        S.mem[(S.R23 + (12))] = S.R19
        -- 0x0001f8f0 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0001f8f4 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001f8f8 ADDI
        S.R12 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x0001f8fc JAL
        S.pc = 0x1f90c
        return
end
EsoDoom.AotBlockInsnCounts[0x1f8cc] = 13

EsoDoom.AotBlocks[0x1f8dc] = function(S)
        -- 0x0001f8dc LH
        do local a = S.R9 + (16); local m = a % 4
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
        -- 0x0001f8e0 LUI
        S.R11 = 0x499000
        -- 0x0001f8e4 ADDI
        S.R11 = BitAnd((S.R11 + (-932)), 0xFFFFFFFF)
        -- 0x0001f8e8 SW
        S.mem[(S.R23 + (40))] = S.R15
        -- 0x0001f8ec SW
        S.mem[(S.R23 + (12))] = S.R19
        -- 0x0001f8f0 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0001f8f4 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001f8f8 ADDI
        S.R12 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x0001f8fc JAL
        S.pc = 0x1f90c
        return
end
EsoDoom.AotBlockInsnCounts[0x1f8dc] = 9

EsoDoom.AotBlocks[0x1f900] = function(S)
        -- 0x0001f900 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001f904 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x0001f908 BEQ
        if S.R15 == S.R12 then S.pc = 0x1f920 else S.pc = 0x1f90c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f900] = 3

EsoDoom.AotBlocks[0x1f90c] = function(S)
        -- 0x0001f90c LW
        S.R13 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001f910 BNE
        if S.R13 ~= S.R0 then S.pc = 0x1f900 else S.pc = 0x1f914 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f90c] = 2

EsoDoom.AotBlocks[0x1f914] = function(S)
        -- 0x0001f914 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001f918 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0001f91c SW
        S.mem[(S.R11 + (0))] = S.R23
        -- 0x0001f920 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001f924 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001f928 JAL
        S.R1 = 0x1f92c
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x1f914] = 6

EsoDoom.AotBlocks[0x1f920] = function(S)
        -- 0x0001f920 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001f924 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001f928 JAL
        S.R1 = 0x1f92c
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x1f920] = 3

EsoDoom.AotBlocks[0x1f92c] = function(S)
        -- 0x0001f92c ADDI
        S.R23 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001f930 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001f934 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1f85c else S.pc = 0x1f938 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f92c] = 3

EsoDoom.AotBlocks[0x1f934] = function(S)
        -- 0x0001f934 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1f85c else S.pc = 0x1f938 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f934] = 1

EsoDoom.AotBlocks[0x1f938] = function(S)
        -- 0x0001f938 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001f93c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0001f940 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0001f944 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0001f948 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001f94c LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001f950 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001f954 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001f958 ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0001f95c LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001f960 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0001f964 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f938] = 12

EsoDoom.AotBlocks[0x1f968] = function(S)
        -- 0x0001f968 LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x0001f96c SW
        S.mem[(S.R23 + (20))] = S.R15
        -- 0x0001f970 BEQ
        if S.R19 == S.R0 then S.pc = 0x1f8cc else S.pc = 0x1f974 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f968] = 3

EsoDoom.AotBlocks[0x1f974] = function(S)
        -- 0x0001f974 JAL
        S.pc = 0x1f8c0
        return
end
EsoDoom.AotBlockInsnCounts[0x1f974] = 1

EsoDoom.AotBlocks[0x1f978] = function(S)
        -- 0x0001f978 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001f97c JAL
        S.R1 = 0x1f980
        S.pc = 0x35b9c
        return
end
EsoDoom.AotBlockInsnCounts[0x1f978] = 2

EsoDoom.AotBlocks[0x1f980] = function(S)
        -- 0x0001f980 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001f984 LUI
        S.R15 = 0x10000
        -- 0x0001f988 SW
        S.mem[(S.R23 + (24))] = S.R10
        -- 0x0001f98c SW
        S.mem[(S.R23 + (36))] = S.R14
        -- 0x0001f990 SW
        S.mem[(S.R23 + (28))] = S.R15
        -- 0x0001f994 JAL
        S.pc = 0x1f8dc
        return
end
EsoDoom.AotBlockInsnCounts[0x1f980] = 6

EsoDoom.AotBlocks[0x1f998] = function(S)
        -- 0x0001f998 LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x0001f99c LW
        S.R11 = S.mem[(S.R9 + (4))] or 0
        -- 0x0001f9a0 LUI
        S.R14 = 0x80000
        -- 0x0001f9a4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001f9a8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001f9ac ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001f9b0 LUI
        S.R14 = 0x20000
        -- 0x0001f9b4 SW
        S.mem[(S.R23 + (20))] = S.R15
        -- 0x0001f9b8 SW
        S.mem[(S.R23 + (24))] = S.R11
        -- 0x0001f9bc SW
        S.mem[(S.R23 + (32))] = S.R12
        -- 0x0001f9c0 SW
        S.mem[(S.R23 + (36))] = S.R13
        -- 0x0001f9c4 SW
        S.mem[(S.R23 + (28))] = S.R14
        -- 0x0001f9c8 JAL
        S.pc = 0x1f8dc
        return
end
EsoDoom.AotBlockInsnCounts[0x1f998] = 13

EsoDoom.AotBlocks[0x1f9cc] = function(S)
        -- 0x0001f9cc LUI
        S.R15 = 0x499000
        -- 0x0001f9d0 ADDI
        S.R15 = BitAnd((S.R15 + (-932)), 0xFFFFFFFF)
        -- 0x0001f9d4 LUI
        S.R10 = 0x1f000
        -- 0x0001f9d8 ADDI
        S.R11 = BitAnd((S.R15 + (120)), 0xFFFFFFFF)
        -- 0x0001f9dc ADDI
        S.R10 = BitAnd((S.R10 + (1628)), 0xFFFFFFFF)
        -- 0x0001f9e0 JAL
        S.pc = 0x1f9ec
        return
end
EsoDoom.AotBlockInsnCounts[0x1f9cc] = 6

EsoDoom.AotBlocks[0x1f9e4] = function(S)
        -- 0x0001f9e4 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0001f9e8 BEQ
        if S.R11 == S.R15 then S.pc = 0x1f828 else S.pc = 0x1f9ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f9e4] = 2

EsoDoom.AotBlocks[0x1f9ec] = function(S)
        -- 0x0001f9ec LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001f9f0 BEQ
        if S.R14 == S.R0 then S.pc = 0x1f9e4 else S.pc = 0x1f9f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f9ec] = 2

EsoDoom.AotBlocks[0x1f9f4] = function(S)
        -- 0x0001f9f4 LH
        do local a = S.R18 + (20); local m = a % 4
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
        -- 0x0001f9f8 LW
        S.R12 = S.mem[(S.R14 + (40))] or 0
        -- 0x0001f9fc BNE
        if S.R12 ~= S.R13 then S.pc = 0x1f9e4 else S.pc = 0x1fa00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1f9f4] = 3

EsoDoom.AotBlocks[0x1fa00] = function(S)
        -- 0x0001fa00 LW
        S.R13 = S.mem[(S.R14 + (36))] or 0
        -- 0x0001fa04 BNE
        if S.R13 ~= S.R0 then S.pc = 0x1f9e4 else S.pc = 0x1fa08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fa00] = 2

EsoDoom.AotBlocks[0x1fa08] = function(S)
        -- 0x0001fa08 LW
        S.R13 = S.mem[(S.R14 + (44))] or 0
        -- 0x0001fa0c SW
        S.mem[(S.R14 + (8))] = S.R10
        -- 0x0001fa10 SW
        S.mem[(S.R14 + (36))] = S.R13
        -- 0x0001fa14 JAL
        S.pc = 0x1f9e4
        return
end
EsoDoom.AotBlockInsnCounts[0x1fa08] = 4

EsoDoom.AotBlocks[0x1fa18] = function(S)
        -- 0x0001fa18 LUI
        S.R11 = 0x499000
        -- 0x0001fa1c ADDI
        S.R11 = BitAnd((S.R11 + (-932)), 0xFFFFFFFF)
        -- 0x0001fa20 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0001fa24 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001fa28 ADDI
        S.R12 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x0001fa2c JAL
        S.pc = 0x1fa38
        return
end
EsoDoom.AotBlockInsnCounts[0x1fa18] = 6

EsoDoom.AotBlocks[0x1fa30] = function(S)
        -- 0x0001fa30 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001fa34 BEQ
        if S.R15 == S.R12 then S.pc = 0x1fa54 else S.pc = 0x1fa38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fa30] = 2

EsoDoom.AotBlocks[0x1fa38] = function(S)
        -- 0x0001fa38 LW
        S.R13 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001fa3c ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x0001fa40 BNE
        if S.R13 ~= S.R0 then S.pc = 0x1fa30 else S.pc = 0x1fa44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fa38] = 3

EsoDoom.AotBlocks[0x1fa44] = function(S)
        -- 0x0001fa44 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001fa48 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0001fa4c SW
        S.mem[(S.R11 + (0))] = S.R10
        -- 0x0001fa50 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fa44] = 4

EsoDoom.AotBlocks[0x1fa54] = function(S)
        -- 0x0001fa54 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fa54] = 1

EsoDoom.AotBlocks[0x1fa58] = function(S)
        -- 0x0001fa58 LUI
        S.R15 = 0x499000
        -- 0x0001fa5c ADDI
        S.R15 = BitAnd((S.R15 + (-932)), 0xFFFFFFFF)
        -- 0x0001fa60 ADDI
        S.R11 = BitAnd((S.R15 + (120)), 0xFFFFFFFF)
        -- 0x0001fa64 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001fa68 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001fa6c ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0001fa70 BEQ
        if S.R14 == S.R0 then S.pc = 0x1fa80 else S.pc = 0x1fa74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fa58] = 7

EsoDoom.AotBlocks[0x1fa68] = function(S)
        -- 0x0001fa68 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001fa6c ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0001fa70 BEQ
        if S.R14 == S.R0 then S.pc = 0x1fa80 else S.pc = 0x1fa74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fa68] = 3

EsoDoom.AotBlocks[0x1fa74] = function(S)
        -- 0x0001fa74 LH
        do local a = S.R10 + (20); local m = a % 4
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
        -- 0x0001fa78 LW
        S.R12 = S.mem[(S.R14 + (40))] or 0
        -- 0x0001fa7c BEQ
        if S.R12 == S.R13 then S.pc = 0x1fa8c else S.pc = 0x1fa80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fa74] = 3

EsoDoom.AotBlocks[0x1fa80] = function(S)
        -- 0x0001fa80 BNE
        if S.R11 ~= S.R15 then S.pc = 0x1fa68 else S.pc = 0x1fa84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fa80] = 1

EsoDoom.AotBlocks[0x1fa84] = function(S)
        -- 0x0001fa84 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0001fa88 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fa84] = 2

EsoDoom.AotBlocks[0x1fa8c] = function(S)
        -- 0x0001fa8c LW
        S.R13 = S.mem[(S.R14 + (36))] or 0
        -- 0x0001fa90 BEQ
        if S.R13 == S.R0 then S.pc = 0x1fa80 else S.pc = 0x1fa94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fa8c] = 2

EsoDoom.AotBlocks[0x1fa94] = function(S)
        -- 0x0001fa94 SW
        S.mem[(S.R14 + (44))] = S.R13
        -- 0x0001fa98 SW
        S.mem[(S.R14 + (8))] = S.R0
        -- 0x0001fa9c SW
        S.mem[(S.R14 + (36))] = S.R0
        -- 0x0001faa0 ADDI
        S.R16 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001faa4 BNE
        if S.R11 ~= S.R15 then S.pc = 0x1fa68 else S.pc = 0x1faa8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fa94] = 5

EsoDoom.AotBlocks[0x1faa8] = function(S)
        -- 0x0001faa8 JAL
        S.pc = 0x1fa84
        return
end
EsoDoom.AotBlockInsnCounts[0x1faa8] = 1

EsoDoom.AotBlocks[0x1faac] = function(S)
        -- 0x0001faac LW
        S.R15 = S.mem[(S.R10 + (28))] or 0
        -- 0x0001fab0 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0001fab4 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0001fab8 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001fabc ADDI
        S.R16 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001fac0 BEQ
        if S.R15 == S.R14 then S.pc = 0x1fb34 else S.pc = 0x1fac4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1faac] = 6

EsoDoom.AotBlocks[0x1fac0] = function(S)
        -- 0x0001fac0 BEQ
        if S.R15 == S.R14 then S.pc = 0x1fb34 else S.pc = 0x1fac4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fac0] = 1

EsoDoom.AotBlocks[0x1fac4] = function(S)
        -- 0x0001fac4 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1fb04 else S.pc = 0x1fac8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fac4] = 1

EsoDoom.AotBlocks[0x1fac8] = function(S)
        -- 0x0001fac8 ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001facc BEQ
        if S.R15 == S.R13 then S.pc = 0x1fb94 else S.pc = 0x1fad0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fac8] = 2

EsoDoom.AotBlocks[0x1fad0] = function(S)
        -- 0x0001fad0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1faf8 else S.pc = 0x1fad4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fad0] = 1

EsoDoom.AotBlocks[0x1fad4] = function(S)
        -- 0x0001fad4 LW
        S.R15 = S.mem[(S.R10 + (36))] or 0
        -- 0x0001fad8 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001fadc SW
        S.mem[(S.R10 + (36))] = S.R15
        -- 0x0001fae0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1faf8 else S.pc = 0x1fae4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fad4] = 4

EsoDoom.AotBlocks[0x1fae4] = function(S)
        -- 0x0001fae4 LW
        S.R15 = S.mem[(S.R10 + (12))] or 0
        -- 0x0001fae8 BEQ
        if S.R15 == S.R14 then S.pc = 0x1fbd0 else S.pc = 0x1faec end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fae4] = 2

EsoDoom.AotBlocks[0x1faec] = function(S)
        -- 0x0001faec ADDI
        S.R14 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0001faf0 BEQ
        if S.R15 == S.R14 then S.pc = 0x1fc18 else S.pc = 0x1faf4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1faec] = 2

EsoDoom.AotBlocks[0x1faf4] = function(S)
        -- 0x0001faf4 BEQ
        if S.R15 == S.R0 then S.pc = 0x1fc18 else S.pc = 0x1faf8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1faf4] = 1

EsoDoom.AotBlocks[0x1faf8] = function(S)
        -- 0x0001faf8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001fafc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001fb00 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1faf8] = 3

EsoDoom.AotBlocks[0x1fb04] = function(S)
        -- 0x0001fb04 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001fb08 BNE
        if S.R15 ~= S.R13 then S.pc = 0x1faf8 else S.pc = 0x1fb0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fb04] = 2

EsoDoom.AotBlocks[0x1fb0c] = function(S)
        -- 0x0001fb0c LW
        S.R15 = S.mem[(S.R10 + (36))] or 0
        -- 0x0001fb10 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001fb14 SW
        S.mem[(S.R10 + (36))] = S.R15
        -- 0x0001fb18 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1faf8 else S.pc = 0x1fb1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fb0c] = 4

EsoDoom.AotBlocks[0x1fb1c] = function(S)
        -- 0x0001fb1c LW
        S.R13 = S.mem[(S.R10 + (12))] or 0
        -- 0x0001fb20 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0001fb24 BNE
        if S.R13 ~= S.R15 then S.pc = 0x1faf8 else S.pc = 0x1fb28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fb1c] = 3

EsoDoom.AotBlocks[0x1fb28] = function(S)
        -- 0x0001fb28 SW
        S.mem[(S.R10 + (28))] = S.R14
        -- 0x0001fb2c SW
        S.mem[(S.R10 + (12))] = S.R0
        -- 0x0001fb30 JAL
        S.pc = 0x1faf8
        return
end
EsoDoom.AotBlockInsnCounts[0x1fb28] = 3

EsoDoom.AotBlocks[0x1fb34] = function(S)
        -- 0x0001fb34 LW
        S.R12 = S.mem[(S.R10 + (20))] or 0
        -- 0x0001fb38 LW
        S.R11 = S.mem[(S.R10 + (24))] or 0
        -- 0x0001fb3c LW
        S.R10 = S.mem[(S.R10 + (16))] or 0
        -- 0x0001fb40 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001fb44 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001fb48 SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x0001fb4c SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x0001fb50 JAL
        S.R1 = 0x1fb54
        S.pc = 0x2409c
        return
end
EsoDoom.AotBlockInsnCounts[0x1fb34] = 8

EsoDoom.AotBlocks[0x1fb54] = function(S)
        -- 0x0001fb54 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001fb58 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001fb5c LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001fb60 BNE
        if S.R10 ~= S.R14 then S.pc = 0x1faf8 else S.pc = 0x1fb64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fb54] = 4

EsoDoom.AotBlocks[0x1fb64] = function(S)
        -- 0x0001fb64 LW
        S.R14 = S.mem[(S.R16 + (12))] or 0
        -- 0x0001fb68 ADDI
        S.R13 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0001fb6c BLTU
        if S.R13 < S.R14 then S.pc = 0x1faf8 else S.pc = 0x1fb70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fb64] = 3

EsoDoom.AotBlocks[0x1fb70] = function(S)
        -- 0x0001fb70 SLL
        S.R15 = BitAnd((S.R15 * 2^(S.R14 % 0x20)), 0xFFFFFFFF)
        -- 0x0001fb74 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x4a)
        -- 0x0001fb78 BNE
        if S.R14 ~= S.R0 then S.pc = 0x1fc00 else S.pc = 0x1fb7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fb70] = 3

EsoDoom.AotBlocks[0x1fb7c] = function(S)
        -- 0x0001fb7c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x21)
        -- 0x0001fb80 BEQ
        if S.R15 == S.R0 then S.pc = 0x1faf8 else S.pc = 0x1fb84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fb7c] = 2

EsoDoom.AotBlocks[0x1fb84] = function(S)
        -- 0x0001fb84 LW
        S.R15 = S.mem[(S.R16 + (32))] or 0
        -- 0x0001fb88 SW
        S.mem[(S.R16 + (28))] = S.R0
        -- 0x0001fb8c SW
        S.mem[(S.R16 + (36))] = S.R15
        -- 0x0001fb90 JAL
        S.pc = 0x1faf8
        return
end
EsoDoom.AotBlockInsnCounts[0x1fb84] = 4

EsoDoom.AotBlocks[0x1fb94] = function(S)
        -- 0x0001fb94 LW
        S.R10 = S.mem[(S.R10 + (16))] or 0
        -- 0x0001fb98 LW
        S.R11 = S.mem[(S.R16 + (24))] or 0
        -- 0x0001fb9c ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001fba0 LW
        S.R12 = S.mem[(S.R10 + (0))] or 0
        -- 0x0001fba4 SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x0001fba8 JAL
        S.R1 = 0x1fbac
        S.pc = 0x2409c
        return
end
EsoDoom.AotBlockInsnCounts[0x1fb94] = 6

EsoDoom.AotBlocks[0x1fbac] = function(S)
        -- 0x0001fbac ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001fbb0 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001fbb4 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001fbb8 BEQ
        if S.R10 == S.R15 then S.pc = 0x1fbdc else S.pc = 0x1fbbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fbac] = 4

EsoDoom.AotBlocks[0x1fbbc] = function(S)
        -- 0x0001fbbc BNE
        if S.R10 ~= S.R14 then S.pc = 0x1faf8 else S.pc = 0x1fbc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fbbc] = 1

EsoDoom.AotBlocks[0x1fbc0] = function(S)
        -- 0x0001fbc0 LW
        S.R14 = S.mem[(S.R16 + (12))] or 0
        -- 0x0001fbc4 BEQ
        if S.R14 == S.R15 then S.pc = 0x1faf8 else S.pc = 0x1fbc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fbc0] = 2

EsoDoom.AotBlocks[0x1fbc8] = function(S)
        -- 0x0001fbc8 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0001fbcc BEQ
        if S.R14 == S.R15 then S.pc = 0x1faf8 else S.pc = 0x1fbd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fbc8] = 2

EsoDoom.AotBlocks[0x1fbd0] = function(S)
        -- 0x0001fbd0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001fbd4 SW
        S.mem[(S.R16 + (28))] = S.R15
        -- 0x0001fbd8 JAL
        S.pc = 0x1faf8
        return
end
EsoDoom.AotBlockInsnCounts[0x1fbd0] = 3

EsoDoom.AotBlocks[0x1fbdc] = function(S)
        -- 0x0001fbdc LW
        S.R15 = S.mem[(S.R16 + (12))] or 0
        -- 0x0001fbe0 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0001fbe4 BLTU
        if S.R14 < S.R15 then S.pc = 0x1faf8 else S.pc = 0x1fbe8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fbdc] = 3

EsoDoom.AotBlocks[0x1fbe8] = function(S)
        -- 0x0001fbe8 LUI
        S.R14 = 0x6b000
        -- 0x0001fbec SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001fbf0 ADDI
        S.R14 = BitAnd((S.R14 + (-44)), 0xFFFFFFFF)
        -- 0x0001fbf4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001fbf8 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001fbfc JALR
        do local t = S.R15 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fbe8] = 6

EsoDoom.AotBlocks[0x1fc00] = function(S)
        -- 0x0001fc00 LW
        S.R15 = S.mem[(S.R16 + (16))] or 0
        -- 0x0001fc04 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001fc08 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0001fc0c SW
        S.mem[(S.R15 + (76))] = S.R0
        -- 0x0001fc10 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001fc14 JAL
        S.pc = 0x39034
        return
end
EsoDoom.AotBlockInsnCounts[0x1fc00] = 6

EsoDoom.AotBlocks[0x1fc18] = function(S)
        -- 0x0001fc18 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001fc1c SW
        S.mem[(S.R16 + (28))] = S.R15
        -- 0x0001fc20 JAL
        S.pc = 0x1faf8
        return
end
EsoDoom.AotBlockInsnCounts[0x1fc18] = 3

EsoDoom.AotBlocks[0x1fc24] = function(S)
        -- 0x0001fc24 ADDI
        S.R15 = BitAnd((S.R0 + (1050)), 0xFFFFFFFF)
        -- 0x0001fc28 SW
        S.mem[(S.R16 + (28))] = S.R0
        -- 0x0001fc2c SW
        S.mem[(S.R16 + (36))] = S.R15
        -- 0x0001fc30 JAL
        S.pc = 0x1faf8
        return
end
EsoDoom.AotBlockInsnCounts[0x1fc24] = 4

EsoDoom.AotBlocks[0x1fc34] = function(S)
        -- 0x0001fc34 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0001fc38 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0001fc3c SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0001fc40 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0001fc44 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0001fc48 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0001fc4c SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0001fc50 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x0001fc54 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x0001fc58 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x0001fc5c ADDI
        S.R18 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0001fc60 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001fc64 BEQ
        if S.R11 == S.R0 then S.pc = 0x1fdfc else S.pc = 0x1fc68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fc34] = 13

EsoDoom.AotBlocks[0x1fc68] = function(S)
        -- 0x0001fc68 ADDI
        S.R15 = BitAnd((S.R11 + (-3)), 0xFFFFFFFF)
        -- 0x0001fc6c BEQ
        if S.R15 == S.R0 then S.pc = 0x1fdfc else S.pc = 0x1fc70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fc68] = 2

EsoDoom.AotBlocks[0x1fc70] = function(S)
        -- 0x0001fc70 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001fc74 BEQ
        if S.R11 == S.R15 then S.pc = 0x1fe98 else S.pc = 0x1fc78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fc70] = 2

EsoDoom.AotBlocks[0x1fc78] = function(S)
        -- 0x0001fc78 LUI
        S.R23 = 0x20000
        -- 0x0001fc7c SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x0001fc80 SW
        S.mem[(S.R2 + (4))] = S.R25
        -- 0x0001fc84 ADDI
        S.R23 = BitAnd((S.R23 + (-1364)), 0xFFFFFFFF)
        -- 0x0001fc88 ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001fc8c ADDI
        S.R8 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001fc90 ADDI
        S.R20 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x0001fc94 ADDI
        S.R25 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0001fc98 ADDI
        S.R24 = BitAnd((S.R0 + (150)), 0xFFFFFFFF)
        -- 0x0001fc9c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001fca0 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001fca4 JAL
        S.R1 = 0x1fca8
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x1fc78] = 12

EsoDoom.AotBlocks[0x1fc9c] = function(S)
        -- 0x0001fc9c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001fca0 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001fca4 JAL
        S.R1 = 0x1fca8
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x1fc9c] = 3

EsoDoom.AotBlocks[0x1fca8] = function(S)
        -- 0x0001fca8 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001fcac BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1fd40 else S.pc = 0x1fcb0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fca8] = 2

EsoDoom.AotBlocks[0x1fcb0] = function(S)
        -- 0x0001fcb0 MUL
        do local a = S.R10; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001fcb4 LW
        S.R9 = S.mem[(S.R3 + (-192))] or 0
        -- 0x0001fcb8 ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x0001fcbc LW
        S.R15 = S.mem[(S.R9 + (76))] or 0
        -- 0x0001fcc0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1fc9c else S.pc = 0x1fcc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fcb0] = 5

EsoDoom.AotBlocks[0x1fcc4] = function(S)
        -- 0x0001fcc4 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001fcc8 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0001fccc ADDI
        S.R10 = BitAnd((S.R0 + (40)), 0xFFFFFFFF)
        -- 0x0001fcd0 JAL
        S.R1 = 0x1fcd4
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x1fcc4] = 4

EsoDoom.AotBlocks[0x1fcd4] = function(S)
        -- 0x0001fcd4 ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001fcd8 JAL
        S.R1 = 0x1fcdc
        S.pc = 0x39014
        return
end
EsoDoom.AotBlockInsnCounts[0x1fcd4] = 2

EsoDoom.AotBlocks[0x1fcdc] = function(S)
        -- 0x0001fcdc LUI
        S.R15 = 0x20000
        -- 0x0001fce0 SW
        S.mem[(S.R9 + (76))] = S.R22
        -- 0x0001fce4 SW
        S.mem[(S.R22 + (8))] = S.R23
        -- 0x0001fce8 SW
        S.mem[(S.R22 + (16))] = S.R9
        -- 0x0001fcec SW
        S.mem[(S.R22 + (12))] = S.R18
        -- 0x0001fcf0 SW
        S.mem[(S.R22 + (32))] = S.R24
        -- 0x0001fcf4 SW
        S.mem[(S.R22 + (24))] = S.R15
        -- 0x0001fcf8 BLTU
        if S.R25 < S.R18 then S.pc = 0x1fd78 else S.pc = 0x1fcfc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fcdc] = 8

EsoDoom.AotBlocks[0x1fcfc] = function(S)
        -- 0x0001fcfc ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0001fd00 BLTU
        if S.R15 < S.R18 then S.pc = 0x1fdac else S.pc = 0x1fd04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fcfc] = 2

EsoDoom.AotBlocks[0x1fd04] = function(S)
        -- 0x0001fd04 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001fd08 BNE
        if S.R18 ~= S.R15 then S.pc = 0x1fd28 else S.pc = 0x1fd0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fd04] = 2

EsoDoom.AotBlocks[0x1fd0c] = function(S)
        -- 0x0001fd0c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001fd10 JAL
        S.R1 = 0x1fd14
        S.pc = 0x35b30
        return
end
EsoDoom.AotBlockInsnCounts[0x1fd0c] = 2

EsoDoom.AotBlocks[0x1fd14] = function(S)
        -- 0x0001fd14 LUI
        S.R15 = 0xfffc0000
        -- 0x0001fd18 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0001fd1c ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001fd20 SW
        S.mem[(S.R22 + (20))] = S.R10
        -- 0x0001fd24 SW
        S.mem[(S.R22 + (28))] = S.R15
        -- 0x0001fd28 ADDI
        S.R22 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001fd2c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001fd30 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001fd34 JAL
        S.R1 = 0x1fd38
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x1fd14] = 9

EsoDoom.AotBlocks[0x1fd28] = function(S)
        -- 0x0001fd28 ADDI
        S.R22 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001fd2c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001fd30 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001fd34 JAL
        S.R1 = 0x1fd38
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x1fd28] = 4

EsoDoom.AotBlocks[0x1fd2c] = function(S)
        -- 0x0001fd2c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001fd30 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001fd34 JAL
        S.R1 = 0x1fd38
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x1fd2c] = 3

EsoDoom.AotBlocks[0x1fd38] = function(S)
        -- 0x0001fd38 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001fd3c BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1fcb0 else S.pc = 0x1fd40 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fd38] = 2

EsoDoom.AotBlocks[0x1fd40] = function(S)
        -- 0x0001fd40 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001fd44 LW
        S.R25 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001fd48 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001fd4c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0001fd50 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0001fd54 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0001fd58 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001fd5c LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001fd60 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001fd64 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001fd68 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0001fd6c LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001fd70 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0001fd74 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fd40] = 14

EsoDoom.AotBlocks[0x1fd48] = function(S)
        -- 0x0001fd48 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001fd4c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0001fd50 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0001fd54 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0001fd58 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001fd5c LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001fd60 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001fd64 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001fd68 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0001fd6c LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001fd70 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0001fd74 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fd48] = 12

EsoDoom.AotBlocks[0x1fd78] = function(S)
        -- 0x0001fd78 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0001fd7c BNE
        if S.R18 ~= S.R15 then S.pc = 0x1fd28 else S.pc = 0x1fd80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fd78] = 2

EsoDoom.AotBlocks[0x1fd80] = function(S)
        -- 0x0001fd80 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001fd84 JAL
        S.R1 = 0x1fd88
        S.pc = 0x35b30
        return
end
EsoDoom.AotBlockInsnCounts[0x1fd80] = 2

EsoDoom.AotBlocks[0x1fd88] = function(S)
        -- 0x0001fd88 LUI
        S.R15 = 0xfffc0000
        -- 0x0001fd8c ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0001fd90 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001fd94 LUI
        S.R15 = 0x80000
        -- 0x0001fd98 SW
        S.mem[(S.R22 + (20))] = S.R10
        -- 0x0001fd9c SW
        S.mem[(S.R22 + (28))] = S.R14
        -- 0x0001fda0 SW
        S.mem[(S.R22 + (24))] = S.R15
        -- 0x0001fda4 ADDI
        S.R22 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001fda8 JAL
        S.pc = 0x1fd2c
        return
end
EsoDoom.AotBlockInsnCounts[0x1fd88] = 9

EsoDoom.AotBlocks[0x1fdac] = function(S)
        -- 0x0001fdac ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001fdb0 SW
        S.mem[(S.R22 + (28))] = S.R14
        -- 0x0001fdb4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001fdb8 JAL
        S.R1 = 0x1fdbc
        S.pc = 0x35b30
        return
end
EsoDoom.AotBlockInsnCounts[0x1fdac] = 4

EsoDoom.AotBlocks[0x1fdbc] = function(S)
        -- 0x0001fdbc LUI
        S.R15 = 0x80000
        -- 0x0001fdc0 LW
        S.R13 = S.mem[(S.R9 + (4))] or 0
        -- 0x0001fdc4 SW
        S.mem[(S.R22 + (24))] = S.R15
        -- 0x0001fdc8 LUI
        S.R15 = 0xfffc0000
        -- 0x0001fdcc ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0001fdd0 SW
        S.mem[(S.R22 + (20))] = S.R10
        -- 0x0001fdd4 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001fdd8 BNE
        if S.R10 ~= S.R13 then S.pc = 0x1fd28 else S.pc = 0x1fddc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fdbc] = 8

EsoDoom.AotBlocks[0x1fddc] = function(S)
        -- 0x0001fddc SW
        S.mem[(S.R22 + (28))] = S.R14
        -- 0x0001fde0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001fde4 JAL
        S.R1 = 0x1fde8
        S.pc = 0x35b30
        return
end
EsoDoom.AotBlockInsnCounts[0x1fddc] = 3

EsoDoom.AotBlocks[0x1fde8] = function(S)
        -- 0x0001fde8 LUI
        S.R15 = 0xfffc0000
        -- 0x0001fdec ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0001fdf0 SW
        S.mem[(S.R22 + (20))] = S.R10
        -- 0x0001fdf4 ADDI
        S.R22 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001fdf8 JAL
        S.pc = 0x1fd2c
        return
end
EsoDoom.AotBlockInsnCounts[0x1fde8] = 5

EsoDoom.AotBlocks[0x1fdfc] = function(S)
        -- 0x0001fdfc LUI
        S.R23 = 0x20000
        -- 0x0001fe00 SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x0001fe04 SW
        S.mem[(S.R2 + (4))] = S.R25
        -- 0x0001fe08 ADDI
        S.R23 = BitAnd((S.R23 + (-1364)), 0xFFFFFFFF)
        -- 0x0001fe0c ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001fe10 ADDI
        S.R8 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001fe14 ADDI
        S.R20 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x0001fe18 ADDI
        S.R24 = BitAnd((S.R0 + (150)), 0xFFFFFFFF)
        -- 0x0001fe1c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001fe20 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001fe24 JAL
        S.R1 = 0x1fe28
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x1fdfc] = 11

EsoDoom.AotBlocks[0x1fe1c] = function(S)
        -- 0x0001fe1c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001fe20 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001fe24 JAL
        S.R1 = 0x1fe28
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x1fe1c] = 3

EsoDoom.AotBlocks[0x1fe28] = function(S)
        -- 0x0001fe28 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001fe2c BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1fd40 else S.pc = 0x1fe30 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fe28] = 2

EsoDoom.AotBlocks[0x1fe30] = function(S)
        -- 0x0001fe30 MUL
        do local a = S.R8; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001fe34 LW
        S.R9 = S.mem[(S.R3 + (-192))] or 0
        -- 0x0001fe38 ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x0001fe3c LW
        S.R15 = S.mem[(S.R9 + (76))] or 0
        -- 0x0001fe40 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1fe1c else S.pc = 0x1fe44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fe30] = 5

EsoDoom.AotBlocks[0x1fe44] = function(S)
        -- 0x0001fe44 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001fe48 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0001fe4c ADDI
        S.R10 = BitAnd((S.R0 + (40)), 0xFFFFFFFF)
        -- 0x0001fe50 JAL
        S.R1 = 0x1fe54
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x1fe44] = 4

EsoDoom.AotBlocks[0x1fe54] = function(S)
        -- 0x0001fe54 ADDI
        S.R25 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001fe58 JAL
        S.R1 = 0x1fe5c
        S.pc = 0x39014
        return
end
EsoDoom.AotBlockInsnCounts[0x1fe54] = 2

EsoDoom.AotBlocks[0x1fe5c] = function(S)
        -- 0x0001fe5c LUI
        S.R15 = 0x20000
        -- 0x0001fe60 SW
        S.mem[(S.R9 + (76))] = S.R25
        -- 0x0001fe64 ADDI
        S.R22 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001fe68 SW
        S.mem[(S.R25 + (24))] = S.R15
        -- 0x0001fe6c SW
        S.mem[(S.R25 + (8))] = S.R23
        -- 0x0001fe70 SW
        S.mem[(S.R25 + (16))] = S.R9
        -- 0x0001fe74 SW
        S.mem[(S.R25 + (12))] = S.R18
        -- 0x0001fe78 SW
        S.mem[(S.R25 + (32))] = S.R24
        -- 0x0001fe7c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001fe80 SW
        S.mem[(S.R25 + (28))] = S.R22
        -- 0x0001fe84 JAL
        S.R1 = 0x1fe88
        S.pc = 0x35b30
        return
end
EsoDoom.AotBlockInsnCounts[0x1fe5c] = 11

EsoDoom.AotBlocks[0x1fe88] = function(S)
        -- 0x0001fe88 LUI
        S.R15 = 0xfffc0000
        -- 0x0001fe8c ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0001fe90 SW
        S.mem[(S.R25 + (20))] = S.R10
        -- 0x0001fe94 JAL
        S.pc = 0x1fe1c
        return
end
EsoDoom.AotBlockInsnCounts[0x1fe88] = 4

EsoDoom.AotBlocks[0x1fe98] = function(S)
        -- 0x0001fe98 LUI
        S.R23 = 0x20000
        -- 0x0001fe9c ADDI
        S.R23 = BitAnd((S.R23 + (-1364)), 0xFFFFFFFF)
        -- 0x0001fea0 ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001fea4 ADDI
        S.R8 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001fea8 ADDI
        S.R20 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x0001feac ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001feb0 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001feb4 JAL
        S.R1 = 0x1feb8
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x1fe98] = 8

EsoDoom.AotBlocks[0x1feac] = function(S)
        -- 0x0001feac ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001feb0 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001feb4 JAL
        S.R1 = 0x1feb8
        S.pc = 0x35c00
        return
end
EsoDoom.AotBlockInsnCounts[0x1feac] = 3

EsoDoom.AotBlocks[0x1feb8] = function(S)
        -- 0x0001feb8 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001febc BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1fd48 else S.pc = 0x1fec0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1feb8] = 2

EsoDoom.AotBlocks[0x1fec0] = function(S)
        -- 0x0001fec0 MUL
        do local a = S.R10; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001fec4 LW
        S.R9 = S.mem[(S.R3 + (-192))] or 0
        -- 0x0001fec8 ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x0001fecc LW
        S.R15 = S.mem[(S.R9 + (76))] or 0
        -- 0x0001fed0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1feac else S.pc = 0x1fed4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fec0] = 5

EsoDoom.AotBlocks[0x1fed4] = function(S)
        -- 0x0001fed4 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001fed8 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0001fedc ADDI
        S.R10 = BitAnd((S.R0 + (40)), 0xFFFFFFFF)
        -- 0x0001fee0 JAL
        S.R1 = 0x1fee4
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x1fed4] = 4

EsoDoom.AotBlocks[0x1fee4] = function(S)
        -- 0x0001fee4 ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001fee8 JAL
        S.R1 = 0x1feec
        S.pc = 0x39014
        return
end
EsoDoom.AotBlockInsnCounts[0x1fee4] = 2

EsoDoom.AotBlocks[0x1feec] = function(S)
        -- 0x0001feec LW
        S.R12 = S.mem[(S.R9 + (4))] or 0
        -- 0x0001fef0 SW
        S.mem[(S.R9 + (76))] = S.R22
        -- 0x0001fef4 ADDI
        S.R13 = BitAnd((S.R0 + (150)), 0xFFFFFFFF)
        -- 0x0001fef8 LUI
        S.R14 = 0x20000
        -- 0x0001fefc ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001ff00 SW
        S.mem[(S.R22 + (8))] = S.R23
        -- 0x0001ff04 SW
        S.mem[(S.R22 + (16))] = S.R9
        -- 0x0001ff08 SW
        S.mem[(S.R22 + (20))] = S.R12
        -- 0x0001ff0c SW
        S.mem[(S.R22 + (12))] = S.R18
        -- 0x0001ff10 SW
        S.mem[(S.R22 + (32))] = S.R13
        -- 0x0001ff14 SW
        S.mem[(S.R22 + (24))] = S.R14
        -- 0x0001ff18 SW
        S.mem[(S.R22 + (28))] = S.R15
        -- 0x0001ff1c ADDI
        S.R22 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001ff20 JAL
        S.pc = 0x1feac
        return
end
EsoDoom.AotBlockInsnCounts[0x1feec] = 14

EsoDoom.AotBlocks[0x1ff24] = function(S)
        -- 0x0001ff24 LW
        S.R14 = S.mem[(S.R12 + (132))] or 0
        -- 0x0001ff28 BEQ
        if S.R14 == S.R0 then S.pc = 0x1ff6c else S.pc = 0x1ff2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ff24] = 2

EsoDoom.AotBlocks[0x1ff2c] = function(S)
        -- 0x0001ff2c LH
        do local a = S.R10 + (18); local m = a % 4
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
        -- 0x0001ff30 ADDI
        S.R13 = BitAnd((S.R0 + (135)), 0xFFFFFFFF)
        -- 0x0001ff34 BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1ff94 else S.pc = 0x1ff38 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ff2c] = 3

EsoDoom.AotBlocks[0x1ff38] = function(S)
        -- 0x0001ff38 ADDI
        S.R13 = BitAnd((S.R0 + (133)), 0xFFFFFFFF)
        -- 0x0001ff3c BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1ff50 else S.pc = 0x1ff40 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ff38] = 2

EsoDoom.AotBlocks[0x1ff40] = function(S)
        -- 0x0001ff40 ADDI
        S.R12 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x0001ff44 BEQ
        if S.R15 == S.R12 then S.pc = 0x1ff74 else S.pc = 0x1ff48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ff40] = 2

EsoDoom.AotBlocks[0x1ff48] = function(S)
        -- 0x0001ff48 BEQ
        if S.R15 == S.R13 then S.pc = 0x1ff74 else S.pc = 0x1ff4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ff48] = 1

EsoDoom.AotBlocks[0x1ff4c] = function(S)
        -- 0x0001ff4c JAL
        S.pc = 0x1fc34
        return
end
EsoDoom.AotBlockInsnCounts[0x1ff4c] = 1

EsoDoom.AotBlocks[0x1ff50] = function(S)
        -- 0x0001ff50 LW
        S.R15 = S.mem[(S.R14 + (84))] or 0
        -- 0x0001ff54 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1ff4c else S.pc = 0x1ff58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ff50] = 2

EsoDoom.AotBlocks[0x1ff58] = function(S)
        -- 0x0001ff58 LW
        S.R15 = S.mem[(S.R14 + (96))] or 0
        -- 0x0001ff5c BNE
        if S.R15 ~= S.R0 then S.pc = 0x1ff4c else S.pc = 0x1ff60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ff58] = 2

EsoDoom.AotBlocks[0x1ff60] = function(S)
        -- 0x0001ff60 LUI
        S.R15 = 0x69000
        -- 0x0001ff64 ADDI
        S.R15 = BitAnd((S.R15 + (416)), 0xFFFFFFFF)
        -- 0x0001ff68 SW
        S.mem[(S.R14 + (224))] = S.R15
        -- 0x0001ff6c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001ff70 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ff60] = 5

EsoDoom.AotBlocks[0x1ff6c] = function(S)
        -- 0x0001ff6c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001ff70 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ff6c] = 2

EsoDoom.AotBlocks[0x1ff74] = function(S)
        -- 0x0001ff74 LW
        S.R15 = S.mem[(S.R14 + (76))] or 0
        -- 0x0001ff78 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1ff4c else S.pc = 0x1ff7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ff74] = 2

EsoDoom.AotBlocks[0x1ff7c] = function(S)
        -- 0x0001ff7c LW
        S.R15 = S.mem[(S.R14 + (88))] or 0
        -- 0x0001ff80 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1ff4c else S.pc = 0x1ff84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ff7c] = 2

EsoDoom.AotBlocks[0x1ff84] = function(S)
        -- 0x0001ff84 LUI
        S.R15 = 0x69000
        -- 0x0001ff88 ADDI
        S.R15 = BitAnd((S.R15 + (372)), 0xFFFFFFFF)
        -- 0x0001ff8c SW
        S.mem[(S.R14 + (224))] = S.R15
        -- 0x0001ff90 JAL
        S.pc = 0x1ff6c
        return
end
EsoDoom.AotBlockInsnCounts[0x1ff84] = 4

EsoDoom.AotBlocks[0x1ff94] = function(S)
        -- 0x0001ff94 ADDI
        S.R15 = BitAnd((S.R15 + (-136)), 0xFFFFFFFF)
        -- 0x0001ff98 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0001ff9c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0001ffa0 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001ffa4 BLTU
        if S.R13 < S.R15 then S.pc = 0x1ff4c else S.pc = 0x1ffa8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ff94] = 5

EsoDoom.AotBlocks[0x1ffa8] = function(S)
        -- 0x0001ffa8 LW
        S.R15 = S.mem[(S.R14 + (80))] or 0
        -- 0x0001ffac BNE
        if S.R15 ~= S.R0 then S.pc = 0x1ff4c else S.pc = 0x1ffb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ffa8] = 2

EsoDoom.AotBlocks[0x1ffb0] = function(S)
        -- 0x0001ffb0 LW
        S.R15 = S.mem[(S.R14 + (92))] or 0
        -- 0x0001ffb4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1ff4c else S.pc = 0x1ffb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ffb0] = 2

EsoDoom.AotBlocks[0x1ffb8] = function(S)
        -- 0x0001ffb8 LUI
        S.R15 = 0x69000
        -- 0x0001ffbc ADDI
        S.R15 = BitAnd((S.R15 + (460)), 0xFFFFFFFF)
        -- 0x0001ffc0 SW
        S.mem[(S.R14 + (224))] = S.R15
        -- 0x0001ffc4 JAL
        S.pc = 0x1ff6c
        return
end
EsoDoom.AotBlockInsnCounts[0x1ffb8] = 4

EsoDoom.AotBlocks[0x1ffc8] = function(S)
        -- 0x0001ffc8 LH
        do local a = S.R10 + (18); local m = a % 4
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
        -- 0x0001ffcc ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001ffd0 LW
        S.R12 = S.mem[(S.R11 + (132))] or 0
        -- 0x0001ffd4 ADDI
        S.R14 = BitAnd((S.R13 + (-26)), 0xFFFFFFFF)
        -- 0x0001ffd8 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x0001ffdc SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x0001ffe0 BLTU
        if S.R15 < S.R14 then S.pc = 0x20010 else S.pc = 0x1ffe4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ffc8] = 7

EsoDoom.AotBlocks[0x1ffe4] = function(S)
        -- 0x0001ffe4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001ffe8 SLL
        S.R15 = BitAnd((S.R15 * 2^(S.R14 % 0x20)), 0xFFFFFFFF)
        -- 0x0001ffec ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x84)
        -- 0x0001fff0 BNE
        if S.R14 ~= S.R0 then S.pc = 0x201a8 else S.pc = 0x1fff4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1ffe4] = 4

EsoDoom.AotBlocks[0x1fff0] = function(S)
        -- 0x0001fff0 BNE
        if S.R14 ~= S.R0 then S.pc = 0x201a8 else S.pc = 0x1fff4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fff0] = 1

EsoDoom.AotBlocks[0x1fff4] = function(S)
        -- 0x0001fff4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x102)
        -- 0x0001fff8 BNE
        if S.R14 ~= S.R0 then S.pc = 0x20180 else S.pc = 0x1fffc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fff4] = 2

EsoDoom.AotBlocks[0x1fffc] = function(S)
        -- 0x0001fffc ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x41)
        -- 0x00020000 BEQ
        if S.R15 == S.R0 then S.pc = 0x20010 else S.pc = 0x20004 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1fffc] = 2

EsoDoom.AotBlocks[0x20000] = function(S)
        -- 0x00020000 BEQ
        if S.R15 == S.R0 then S.pc = 0x20010 else S.pc = 0x20004 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20000] = 1

EsoDoom.AotBlocks[0x20004] = function(S)
        -- 0x00020004 BEQ
        if S.R12 == S.R0 then S.pc = 0x201a4 else S.pc = 0x20008 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20004] = 1

EsoDoom.AotBlocks[0x20008] = function(S)
        -- 0x00020008 LW
        S.R15 = S.mem[(S.R12 + (76))] or 0
        -- 0x0002000c BEQ
        if S.R15 == S.R0 then S.pc = 0x201cc else S.pc = 0x20010 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20008] = 2

EsoDoom.AotBlocks[0x2000c] = function(S)
        -- 0x0002000c BEQ
        if S.R15 == S.R0 then S.pc = 0x201cc else S.pc = 0x20010 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2000c] = 1

EsoDoom.AotBlocks[0x20010] = function(S)
        -- 0x00020010 LH
        do local a = S.R10 + (24); local m = a % 4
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
        -- 0x00020014 LW
        S.R14 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00020018 SLLI
        S.R15 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x0002001c ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00020020 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00020024 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00020028 LW
        S.R14 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002002c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00020030 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00020034 LW
        S.R15 = S.mem[(S.R14 + (76))] or 0
        -- 0x00020038 ADDI
        S.R16 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002003c BEQ
        if S.R15 == S.R0 then S.pc = 0x20058 else S.pc = 0x20040 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20010] = 12

EsoDoom.AotBlocks[0x20018] = function(S)
        -- 0x00020018 SLLI
        S.R15 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x0002001c ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00020020 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00020024 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00020028 LW
        S.R14 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002002c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00020030 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00020034 LW
        S.R15 = S.mem[(S.R14 + (76))] or 0
        -- 0x00020038 ADDI
        S.R16 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002003c BEQ
        if S.R15 == S.R0 then S.pc = 0x20058 else S.pc = 0x20040 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20018] = 10

EsoDoom.AotBlocks[0x2001c] = function(S)
        -- 0x0002001c ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00020020 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00020024 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00020028 LW
        S.R14 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002002c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00020030 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00020034 LW
        S.R15 = S.mem[(S.R14 + (76))] or 0
        -- 0x00020038 ADDI
        S.R16 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002003c BEQ
        if S.R15 == S.R0 then S.pc = 0x20058 else S.pc = 0x20040 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2001c] = 9

EsoDoom.AotBlocks[0x20020] = function(S)
        -- 0x00020020 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00020024 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00020028 LW
        S.R14 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002002c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00020030 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00020034 LW
        S.R15 = S.mem[(S.R14 + (76))] or 0
        -- 0x00020038 ADDI
        S.R16 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002003c BEQ
        if S.R15 == S.R0 then S.pc = 0x20058 else S.pc = 0x20040 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20020] = 8

EsoDoom.AotBlocks[0x2002c] = function(S)
        -- 0x0002002c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00020030 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00020034 LW
        S.R15 = S.mem[(S.R14 + (76))] or 0
        -- 0x00020038 ADDI
        S.R16 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002003c BEQ
        if S.R15 == S.R0 then S.pc = 0x20058 else S.pc = 0x20040 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2002c] = 5

EsoDoom.AotBlocks[0x20030] = function(S)
        -- 0x00020030 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00020034 LW
        S.R15 = S.mem[(S.R14 + (76))] or 0
        -- 0x00020038 ADDI
        S.R16 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002003c BEQ
        if S.R15 == S.R0 then S.pc = 0x20058 else S.pc = 0x20040 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20030] = 4

EsoDoom.AotBlocks[0x20040] = function(S)
        -- 0x00020040 ADDI
        S.R11 = BitAnd((S.R0 + (28)), 0xFFFFFFFF)
        -- 0x00020044 BLT
        do local a = S.R11; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x20114 else S.pc = 0x20048 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20040] = 2

EsoDoom.AotBlocks[0x20048] = function(S)
        -- 0x00020048 ADDI
        S.R11 = BitAnd((S.R0 + (25)), 0xFFFFFFFF)
        -- 0x0002004c BLT
        do local a = S.R11; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2011c else S.pc = 0x20050 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20048] = 2

EsoDoom.AotBlocks[0x20050] = function(S)
        -- 0x00020050 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00020054 BEQ
        if S.R13 == S.R11 then S.pc = 0x2011c else S.pc = 0x20058 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20050] = 2

EsoDoom.AotBlocks[0x20058] = function(S)
        -- 0x00020058 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002005c ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00020060 ADDI
        S.R10 = BitAnd((S.R0 + (40)), 0xFFFFFFFF)
        -- 0x00020064 SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x00020068 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0002006c JAL
        S.R1 = 0x20070
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x20058] = 6

EsoDoom.AotBlocks[0x20068] = function(S)
        -- 0x00020068 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0002006c JAL
        S.R1 = 0x20070
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x20068] = 2

EsoDoom.AotBlocks[0x20070] = function(S)
        -- 0x00020070 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x00020074 JAL
        S.R1 = 0x20078
        S.pc = 0x39014
        return
end
EsoDoom.AotBlockInsnCounts[0x20070] = 2

EsoDoom.AotBlocks[0x20074] = function(S)
        -- 0x00020074 JAL
        S.R1 = 0x20078
        S.pc = 0x39014
        return
end
EsoDoom.AotBlockInsnCounts[0x20074] = 1

EsoDoom.AotBlocks[0x20078] = function(S)
        -- 0x00020078 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x0002007c LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00020080 LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x00020084 LUI
        S.R12 = 0x20000
        -- 0x00020088 ADDI
        S.R12 = BitAnd((S.R12 + (-1364)), 0xFFFFFFFF)
        -- 0x0002008c LH
        do local a = S.R16 + (18); local m = a % 4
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
        -- 0x00020090 SW
        S.mem[(S.R14 + (76))] = S.R15
        -- 0x00020094 SW
        S.mem[(S.R15 + (8))] = S.R12
        -- 0x00020098 LUI
        S.R12 = 0x20000
        -- 0x0002009c SW
        S.mem[(S.R15 + (24))] = S.R12
        -- 0x000200a0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000200a4 ADDI
        S.R12 = BitAnd((S.R0 + (150)), 0xFFFFFFFF)
        -- 0x000200a8 SW
        S.mem[(S.R15 + (32))] = S.R12
        -- 0x000200ac SW
        S.mem[(S.R15 + (16))] = S.R14
        -- 0x000200b0 SW
        S.mem[(S.R15 + (28))] = S.R11
        -- 0x000200b4 ADDI
        S.R12 = BitAnd((S.R0 + (117)), 0xFFFFFFFF)
        -- 0x000200b8 BEQ
        if S.R13 == S.R12 then S.pc = 0x20214 else S.pc = 0x200bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x20078] = 17

EsoDoom.AotBlocks[0x2009c] = function(S)
        -- 0x0002009c SW
        S.mem[(S.R15 + (24))] = S.R12
        -- 0x000200a0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000200a4 ADDI
        S.R12 = BitAnd((S.R0 + (150)), 0xFFFFFFFF)
        -- 0x000200a8 SW
        S.mem[(S.R15 + (32))] = S.R12
        -- 0x000200ac SW
        S.mem[(S.R15 + (16))] = S.R14
        -- 0x000200b0 SW
        S.mem[(S.R15 + (28))] = S.R11
        -- 0x000200b4 ADDI
        S.R12 = BitAnd((S.R0 + (117)), 0xFFFFFFFF)
        -- 0x000200b8 BEQ
        if S.R13 == S.R12 then S.pc = 0x20214 else S.pc = 0x200bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2009c] = 8

EsoDoom.AotBlocks[0x200a8] = function(S)
        -- 0x000200a8 SW
        S.mem[(S.R15 + (32))] = S.R12
        -- 0x000200ac SW
        S.mem[(S.R15 + (16))] = S.R14
        -- 0x000200b0 SW
        S.mem[(S.R15 + (28))] = S.R11
        -- 0x000200b4 ADDI
        S.R12 = BitAnd((S.R0 + (117)), 0xFFFFFFFF)
        -- 0x000200b8 BEQ
        if S.R13 == S.R12 then S.pc = 0x20214 else S.pc = 0x200bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x200a8] = 5

EsoDoom.AotBlocks[0x200bc] = function(S)
        -- 0x000200bc BLT
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x201f4 else S.pc = 0x200c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x200bc] = 1

EsoDoom.AotBlocks[0x200c0] = function(S)
        -- 0x000200c0 ADDI
        S.R12 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x000200c4 BLT
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x200ec else S.pc = 0x200c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x200c0] = 2

EsoDoom.AotBlocks[0x200c8] = function(S)
        -- 0x000200c8 ADDI
        S.R12 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x000200cc BLT
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x201e4 else S.pc = 0x200d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x200c8] = 2

EsoDoom.AotBlocks[0x200d0] = function(S)
        -- 0x000200d0 BEQ
        if S.R13 == S.R11 then S.pc = 0x200e8 else S.pc = 0x200d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x200d0] = 1

EsoDoom.AotBlocks[0x200d4] = function(S)
        -- 0x000200d4 ADDI
        S.R13 = BitAnd((S.R13 + (-26)), 0xFFFFFFFF)
        -- 0x000200d8 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x000200dc SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x000200e0 ADDI
        S.R12 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000200e4 BLTU
        if S.R12 < S.R13 then S.pc = 0x200ec else S.pc = 0x200e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x200d4] = 5

EsoDoom.AotBlocks[0x200e0] = function(S)
        -- 0x000200e0 ADDI
        S.R12 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000200e4 BLTU
        if S.R12 < S.R13 then S.pc = 0x200ec else S.pc = 0x200e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x200e0] = 2

EsoDoom.AotBlocks[0x200e8] = function(S)
        -- 0x000200e8 SW
        S.mem[(S.R15 + (12))] = S.R0
        -- 0x000200ec ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000200f0 SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x000200f4 JAL
        S.R1 = 0x200f8
        S.pc = 0x35b30
        return
end
EsoDoom.AotBlockInsnCounts[0x200e8] = 4

EsoDoom.AotBlocks[0x200ec] = function(S)
        -- 0x000200ec ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000200f0 SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x000200f4 JAL
        S.R1 = 0x200f8
        S.pc = 0x35b30
        return
end
EsoDoom.AotBlockInsnCounts[0x200ec] = 3

EsoDoom.AotBlocks[0x200f8] = function(S)
        -- 0x000200f8 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x000200fc LUI
        S.R14 = 0xfffc0000
        -- 0x00020100 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00020104 SW
        S.mem[(S.R15 + (20))] = S.R10
        -- 0x00020108 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002010c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00020110 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x200f8] = 7

EsoDoom.AotBlocks[0x200fc] = function(S)
        -- 0x000200fc LUI
        S.R14 = 0xfffc0000
        -- 0x00020100 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00020104 SW
        S.mem[(S.R15 + (20))] = S.R10
        -- 0x00020108 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002010c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00020110 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x200fc] = 6

EsoDoom.AotBlocks[0x20100] = function(S)
        -- 0x00020100 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00020104 SW
        S.mem[(S.R15 + (20))] = S.R10
        -- 0x00020108 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002010c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00020110 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20100] = 5

EsoDoom.AotBlocks[0x20108] = function(S)
        -- 0x00020108 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002010c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00020110 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20108] = 3

EsoDoom.AotBlocks[0x20110] = function(S)
        -- 0x00020110 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20110] = 1

EsoDoom.AotBlocks[0x20114] = function(S)
        -- 0x00020114 ADDI
        S.R11 = BitAnd((S.R0 + (117)), 0xFFFFFFFF)
        -- 0x00020118 BNE
        if S.R13 ~= S.R11 then S.pc = 0x20058 else S.pc = 0x2011c end
        return
end
EsoDoom.AotBlockInsnCounts[0x20114] = 2

EsoDoom.AotBlocks[0x2011c] = function(S)
        -- 0x0002011c LW
        S.R13 = S.mem[(S.R15 + (28))] or 0
        -- 0x00020120 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00020124 BEQ
        if S.R13 == S.R14 then S.pc = 0x20228 else S.pc = 0x20128 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2011c] = 3

EsoDoom.AotBlocks[0x20128] = function(S)
        -- 0x00020128 BEQ
        if S.R12 == S.R0 then S.pc = 0x20108 else S.pc = 0x2012c end
        return
end
EsoDoom.AotBlockInsnCounts[0x20128] = 1

EsoDoom.AotBlocks[0x2012c] = function(S)
        -- 0x0002012c LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x00020130 LUI
        S.R13 = 0x20000
        -- 0x00020134 ADDI
        S.R13 = BitAnd((S.R13 + (-1364)), 0xFFFFFFFF)
        -- 0x00020138 BEQ
        if S.R12 == S.R13 then S.pc = 0x20170 else S.pc = 0x2013c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2012c] = 4

EsoDoom.AotBlocks[0x2013c] = function(S)
        -- 0x0002013c LUI
        S.R13 = 0x2b000
        -- 0x00020140 ADDI
        S.R13 = BitAnd((S.R13 + (1968)), 0xFFFFFFFF)
        -- 0x00020144 BEQ
        if S.R12 == S.R13 then S.pc = 0x20170 else S.pc = 0x20148 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2013c] = 3

EsoDoom.AotBlocks[0x20148] = function(S)
        -- 0x00020148 LW
        S.R13 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002014c LUI
        S.R10 = 0x69000
        -- 0x00020150 ADDI
        S.R10 = BitAnd((S.R10 + (628)), 0xFFFFFFFF)
        -- 0x00020154 LW
        S.R13 = S.mem[(S.R13 + (12))] or 0
        -- 0x00020158 ADDI
        S.R12 = BitAnd((S.R0 + (62)), 0xFFFFFFFF)
        -- 0x0002015c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00020160 SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x00020164 JAL
        S.R1 = 0x20168
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x20148] = 8

EsoDoom.AotBlocks[0x20168] = function(S)
        -- 0x00020168 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x0002016c ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00020170 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00020174 SW
        S.mem[(S.R15 + (28))] = S.R14
        -- 0x00020178 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002017c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20168] = 6

EsoDoom.AotBlocks[0x20170] = function(S)
        -- 0x00020170 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00020174 SW
        S.mem[(S.R15 + (28))] = S.R14
        -- 0x00020178 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002017c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20170] = 4

EsoDoom.AotBlocks[0x20180] = function(S)
        -- 0x00020180 BEQ
        if S.R12 == S.R0 then S.pc = 0x201a4 else S.pc = 0x20184 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20180] = 1

EsoDoom.AotBlocks[0x20184] = function(S)
        -- 0x00020184 LW
        S.R15 = S.mem[(S.R12 + (80))] or 0
        -- 0x00020188 BNE
        if S.R15 ~= S.R0 then S.pc = 0x20010 else S.pc = 0x2018c end
        return
end
EsoDoom.AotBlockInsnCounts[0x20184] = 2

EsoDoom.AotBlocks[0x2018c] = function(S)
        -- 0x0002018c LW
        S.R15 = S.mem[(S.R12 + (92))] or 0
        -- 0x00020190 BNE
        if S.R15 ~= S.R0 then S.pc = 0x20010 else S.pc = 0x20194 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2018c] = 2

EsoDoom.AotBlocks[0x20194] = function(S)
        -- 0x00020194 LUI
        S.R15 = 0x69000
        -- 0x00020198 ADDI
        S.R15 = BitAnd((S.R15 + (548)), 0xFFFFFFFF)
        -- 0x0002019c SW
        S.mem[(S.R12 + (224))] = S.R15
        -- 0x000201a0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20194] = 4

EsoDoom.AotBlocks[0x201a4] = function(S)
        -- 0x000201a4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x201a4] = 1

EsoDoom.AotBlocks[0x201a8] = function(S)
        -- 0x000201a8 BEQ
        if S.R12 == S.R0 then S.pc = 0x201a4 else S.pc = 0x201ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x201a8] = 1

EsoDoom.AotBlocks[0x201ac] = function(S)
        -- 0x000201ac LW
        S.R15 = S.mem[(S.R12 + (84))] or 0
        -- 0x000201b0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x20010 else S.pc = 0x201b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x201ac] = 2

EsoDoom.AotBlocks[0x201b4] = function(S)
        -- 0x000201b4 LW
        S.R15 = S.mem[(S.R12 + (96))] or 0
        -- 0x000201b8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x20010 else S.pc = 0x201bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x201b4] = 2

EsoDoom.AotBlocks[0x201bc] = function(S)
        -- 0x000201bc LUI
        S.R15 = 0x69000
        -- 0x000201c0 ADDI
        S.R15 = BitAnd((S.R15 + (588)), 0xFFFFFFFF)
        -- 0x000201c4 SW
        S.mem[(S.R12 + (224))] = S.R15
        -- 0x000201c8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x201bc] = 4

EsoDoom.AotBlocks[0x201cc] = function(S)
        -- 0x000201cc LW
        S.R15 = S.mem[(S.R12 + (88))] or 0
        -- 0x000201d0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x20010 else S.pc = 0x201d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x201cc] = 2

EsoDoom.AotBlocks[0x201d4] = function(S)
        -- 0x000201d4 LUI
        S.R15 = 0x69000
        -- 0x000201d8 ADDI
        S.R15 = BitAnd((S.R15 + (508)), 0xFFFFFFFF)
        -- 0x000201dc SW
        S.mem[(S.R12 + (224))] = S.R15
        -- 0x000201e0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x201d4] = 4

EsoDoom.AotBlocks[0x201e4] = function(S)
        -- 0x000201e4 ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000201e8 SW
        S.mem[(S.R15 + (12))] = S.R13
        -- 0x000201ec SH
        do local a = S.R16 + (18)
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
        -- 0x000201f0 JAL
        S.pc = 0x200ec
        return
end
EsoDoom.AotBlockInsnCounts[0x201e4] = 4

EsoDoom.AotBlocks[0x201ec] = function(S)
        -- 0x000201ec SH
        do local a = S.R16 + (18)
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
        -- 0x000201f0 JAL
        S.pc = 0x200ec
        return
end
EsoDoom.AotBlockInsnCounts[0x201ec] = 2

EsoDoom.AotBlocks[0x201f4] = function(S)
        -- 0x000201f4 ADDI
        S.R12 = BitAnd((S.R0 + (118)), 0xFFFFFFFF)
        -- 0x000201f8 BNE
        if S.R13 ~= S.R12 then S.pc = 0x200ec else S.pc = 0x201fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x201f4] = 2

EsoDoom.AotBlocks[0x201f8] = function(S)
        -- 0x000201f8 BNE
        if S.R13 ~= S.R12 then S.pc = 0x200ec else S.pc = 0x201fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x201f8] = 1

EsoDoom.AotBlocks[0x201fc] = function(S)
        -- 0x000201fc ADDI
        S.R13 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00020200 SW
        S.mem[(S.R15 + (12))] = S.R13
        -- 0x00020204 SH
        do local a = S.R16 + (18)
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
        -- 0x00020208 LUI
        S.R13 = 0x80000
        -- 0x0002020c SW
        S.mem[(S.R15 + (24))] = S.R13
        -- 0x00020210 JAL
        S.pc = 0x200ec
        return
end
EsoDoom.AotBlockInsnCounts[0x201fc] = 6

EsoDoom.AotBlocks[0x20200] = function(S)
        -- 0x00020200 SW
        S.mem[(S.R15 + (12))] = S.R13
        -- 0x00020204 SH
        do local a = S.R16 + (18)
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
        -- 0x00020208 LUI
        S.R13 = 0x80000
        -- 0x0002020c SW
        S.mem[(S.R15 + (24))] = S.R13
        -- 0x00020210 JAL
        S.pc = 0x200ec
        return
end
EsoDoom.AotBlockInsnCounts[0x20200] = 5

EsoDoom.AotBlocks[0x20208] = function(S)
        -- 0x00020208 LUI
        S.R13 = 0x80000
        -- 0x0002020c SW
        S.mem[(S.R15 + (24))] = S.R13
        -- 0x00020210 JAL
        S.pc = 0x200ec
        return
end
EsoDoom.AotBlockInsnCounts[0x20208] = 3

EsoDoom.AotBlocks[0x20214] = function(S)
        -- 0x00020214 ADDI
        S.R12 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00020218 LUI
        S.R13 = 0x80000
        -- 0x0002021c SW
        S.mem[(S.R15 + (12))] = S.R12
        -- 0x00020220 SW
        S.mem[(S.R15 + (24))] = S.R13
        -- 0x00020224 JAL
        S.pc = 0x200ec
        return
end
EsoDoom.AotBlockInsnCounts[0x20214] = 5

EsoDoom.AotBlocks[0x2021c] = function(S)
        -- 0x0002021c SW
        S.mem[(S.R15 + (12))] = S.R12
        -- 0x00020220 SW
        S.mem[(S.R15 + (24))] = S.R13
        -- 0x00020224 JAL
        S.pc = 0x200ec
        return
end
EsoDoom.AotBlockInsnCounts[0x2021c] = 3

EsoDoom.AotBlocks[0x20228] = function(S)
        -- 0x00020228 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002022c SW
        S.mem[(S.R15 + (28))] = S.R14
        -- 0x00020230 JAL
        S.pc = 0x20108
        return
end
EsoDoom.AotBlockInsnCounts[0x20228] = 3

EsoDoom.AotBlocks[0x20234] = function(S)
        -- 0x00020234 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00020238 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0002023c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00020240 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00020244 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00020248 ADDI
        S.R10 = BitAnd((S.R0 + (40)), 0xFFFFFFFF)
        -- 0x0002024c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00020250 JAL
        S.R1 = 0x20254
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x20234] = 8

EsoDoom.AotBlocks[0x20254] = function(S)
        -- 0x00020254 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00020258 JAL
        S.R1 = 0x2025c
        S.pc = 0x39014
        return
end
EsoDoom.AotBlockInsnCounts[0x20254] = 2

EsoDoom.AotBlocks[0x2025c] = function(S)
        -- 0x0002025c LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00020260 SH
        do local a = S.R8 + (14)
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
        -- 0x00020264 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00020268 SW
        S.mem[(S.R8 + (76))] = S.R10
        -- 0x0002026c SW
        S.mem[(S.R10 + (16))] = S.R8
        -- 0x00020270 LUI
        S.R15 = 0x20000
        -- 0x00020274 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00020278 ADDI
        S.R15 = BitAnd((S.R15 + (-1364)), 0xFFFFFFFF)
        -- 0x0002027c LUI
        S.R13 = 0x20000
        -- 0x00020280 ADDI
        S.R14 = BitAnd((S.R0 + (1050)), 0xFFFFFFFF)
        -- 0x00020284 SW
        S.mem[(S.R10 + (28))] = S.R0
        -- 0x00020288 SW
        S.mem[(S.R10 + (12))] = S.R0
        -- 0x0002028c SW
        S.mem[(S.R10 + (8))] = S.R15
        -- 0x00020290 SW
        S.mem[(S.R10 + (24))] = S.R13
        -- 0x00020294 SW
        S.mem[(S.R10 + (36))] = S.R14
        -- 0x00020298 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002029c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2025c] = 17

EsoDoom.AotBlocks[0x202a0] = function(S)
        -- 0x000202a0 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000202a4 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x000202a8 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000202ac ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000202b0 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x000202b4 ADDI
        S.R10 = BitAnd((S.R0 + (40)), 0xFFFFFFFF)
        -- 0x000202b8 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000202bc SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x000202c0 JAL
        S.R1 = 0x202c4
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x202a0] = 9

EsoDoom.AotBlocks[0x202c4] = function(S)
        -- 0x000202c4 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000202c8 JAL
        S.R1 = 0x202cc
        S.pc = 0x39014
        return
end
EsoDoom.AotBlockInsnCounts[0x202c4] = 2

EsoDoom.AotBlocks[0x202cc] = function(S)
        -- 0x000202cc LUI
        S.R15 = 0x20000
        -- 0x000202d0 SW
        S.mem[(S.R9 + (76))] = S.R8
        -- 0x000202d4 SH
        do local a = S.R9 + (14)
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
        -- 0x000202d8 ADDI
        S.R15 = BitAnd((S.R15 + (-1364)), 0xFFFFFFFF)
        -- 0x000202dc LUI
        S.R14 = 0x20000
        -- 0x000202e0 ADDI
        S.R12 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000202e4 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000202e8 SW
        S.mem[(S.R8 + (16))] = S.R9
        -- 0x000202ec SW
        S.mem[(S.R8 + (8))] = S.R15
        -- 0x000202f0 SW
        S.mem[(S.R8 + (24))] = S.R14
        -- 0x000202f4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000202f8 SW
        S.mem[(S.R8 + (28))] = S.R12
        -- 0x000202fc SW
        S.mem[(S.R8 + (12))] = S.R13
        -- 0x00020300 JAL
        S.R1 = 0x20304
        S.pc = 0x35b30
        return
end
EsoDoom.AotBlockInsnCounts[0x202cc] = 14

EsoDoom.AotBlocks[0x20304] = function(S)
        -- 0x00020304 LUI
        S.R14 = 0xfffc0000
        -- 0x00020308 LUI
        S.R15 = 0x3000
        -- 0x0002030c ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00020310 ADDI
        S.R15 = BitAnd((S.R15 + (-1788)), 0xFFFFFFFF)
        -- 0x00020314 ADDI
        S.R14 = BitAnd((S.R0 + (150)), 0xFFFFFFFF)
        -- 0x00020318 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002031c SW
        S.mem[(S.R8 + (20))] = S.R10
        -- 0x00020320 SW
        S.mem[(S.R8 + (32))] = S.R14
        -- 0x00020324 SW
        S.mem[(S.R8 + (36))] = S.R15
        -- 0x00020328 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002032c LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00020330 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00020334 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20304] = 13

EsoDoom.AotBlocks[0x20338] = function(S)
        -- 0x00020338 LW
        S.R15 = S.mem[(S.R10 + (104))] or 0
        -- 0x0002033c SLLI
        S.R14 = BitAnd((S.R15 * 2048), 0xFFFFFFFF)
        -- 0x00020340 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x203d8 else S.pc = 0x20344 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20338] = 3

EsoDoom.AotBlocks[0x20344] = function(S)
        -- 0x00020344 LW
        S.R14 = S.mem[(S.R10 + (96))] or 0
        -- 0x00020348 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0002034c BNE
        if S.R14 ~= S.R15 then S.pc = 0x203d8 else S.pc = 0x20350 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20344] = 3

EsoDoom.AotBlocks[0x20350] = function(S)
        -- 0x00020350 LW
        S.R14 = S.mem[(S.R10 + (92))] or 0
        -- 0x00020354 LW
        S.R15 = S.mem[(S.R14 + (88))] or 0
        -- 0x00020358 BEQ
        if S.R15 == S.R0 then S.pc = 0x203d8 else S.pc = 0x2035c end
        return
end
EsoDoom.AotBlockInsnCounts[0x20350] = 3

EsoDoom.AotBlocks[0x2035c] = function(S)
        -- 0x0002035c LW
        S.R15 = S.mem[(S.R3 + (-460))] or 0
        -- 0x00020360 LW
        S.R11 = S.mem[(S.R10 + (12))] or 0
        -- 0x00020364 LUI
        S.R13 = 0x485000
        -- 0x00020368 LW
        S.R14 = S.mem[(S.R14 + (64))] or 0
        -- 0x0002036c LW
        S.R13 = S.mem[(S.R13 + (-1432))] or 0
        -- 0x00020370 SUB
        S.R15 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x00020374 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00020378 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x203e0 else S.pc = 0x2037c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2035c] = 8

EsoDoom.AotBlocks[0x2037c] = function(S)
        -- 0x0002037c BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x203d8 else S.pc = 0x20380 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2037c] = 1

EsoDoom.AotBlocks[0x20380] = function(S)
        -- 0x00020380 LW
        S.R15 = S.mem[(S.R3 + (-464))] or 0
        -- 0x00020384 LW
        S.R12 = S.mem[(S.R10 + (16))] or 0
        -- 0x00020388 SUB
        S.R15 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x0002038c BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x203ec else S.pc = 0x20390 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20380] = 4

EsoDoom.AotBlocks[0x20390] = function(S)
        -- 0x00020390 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x203d8 else S.pc = 0x20394 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20390] = 1

EsoDoom.AotBlocks[0x20394] = function(S)
        -- 0x00020394 LW
        S.R15 = S.mem[(S.R10 + (68))] or 0
        -- 0x00020398 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0002039c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000203a0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000203a4 SW
        S.mem[(S.R10 + (68))] = S.R15
        -- 0x000203a8 SW
        S.mem[(S.R10 + (76))] = S.R0
        -- 0x000203ac SW
        S.mem[(S.R10 + (72))] = S.R0
        -- 0x000203b0 SW
        S.mem[(S.R3 + (-452))] = S.R10
        -- 0x000203b4 JAL
        S.R1 = 0x203b8
        S.pc = 0x27ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x20394] = 9

EsoDoom.AotBlocks[0x203b8] = function(S)
        -- 0x000203b8 LW
        S.R14 = S.mem[(S.R3 + (-452))] or 0
        -- 0x000203bc LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000203c0 SLTIU
        S.R10 = (S.R10 < 0x1) and 1 or 0
        -- 0x000203c4 LW
        S.R15 = S.mem[(S.R14 + (68))] or 0
        -- 0x000203c8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x000203cc SW
        S.mem[(S.R14 + (68))] = S.R15
        -- 0x000203d0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000203d4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x203b8] = 8

EsoDoom.AotBlocks[0x203d8] = function(S)
        -- 0x000203d8 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000203dc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x203d8] = 2

EsoDoom.AotBlocks[0x203e0] = function(S)
        -- 0x000203e0 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x000203e4 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x20380 else S.pc = 0x203e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x203e0] = 2

EsoDoom.AotBlocks[0x203e8] = function(S)
        -- 0x000203e8 JAL
        S.pc = 0x203d8
        return
end
EsoDoom.AotBlockInsnCounts[0x203e8] = 1

EsoDoom.AotBlocks[0x203ec] = function(S)
        -- 0x000203ec SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x000203f0 JAL
        S.pc = 0x20390
        return
end
EsoDoom.AotBlockInsnCounts[0x203ec] = 2

EsoDoom.AotBlocks[0x203f4] = function(S)
        -- 0x000203f4 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x000203f8 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x000203fc ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00020400 LW
        S.R10 = S.mem[(S.R10 + (120))] or 0
        -- 0x00020404 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00020408 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0002040c SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00020410 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00020414 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00020418 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x0002041c SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00020420 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x00020424 JAL
        S.R1 = 0x20428
        S.pc = 0x2b408
        return
end
EsoDoom.AotBlockInsnCounts[0x203f4] = 13

EsoDoom.AotBlocks[0x20400] = function(S)
        -- 0x00020400 LW
        S.R10 = S.mem[(S.R10 + (120))] or 0
        -- 0x00020404 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00020408 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0002040c SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00020410 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00020414 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00020418 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x0002041c SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00020420 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x00020424 JAL
        S.R1 = 0x20428
        S.pc = 0x2b408
        return
end
EsoDoom.AotBlockInsnCounts[0x20400] = 10

EsoDoom.AotBlocks[0x20428] = function(S)
        -- 0x00020428 LW
        S.R12 = S.mem[(S.R10 + (20))] or 0
        -- 0x0002042c LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x00020430 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00020434 LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x00020438 ADDI
        S.R13 = BitAnd((S.R0 + (29)), 0xFFFFFFFF)
        -- 0x0002043c JAL
        S.R1 = 0x20440
        S.pc = 0x29a38
        return
end
EsoDoom.AotBlockInsnCounts[0x20428] = 6

EsoDoom.AotBlocks[0x20440] = function(S)
        -- 0x00020440 JAL
        S.R1 = 0x20444
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x20440] = 1

EsoDoom.AotBlocks[0x20444] = function(S)
        -- 0x00020444 ADDI
        S.R15 = BitAnd((S.R0 + (49)), 0xFFFFFFFF)
        -- 0x00020448 BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2045c else S.pc = 0x2044c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20444] = 2

EsoDoom.AotBlocks[0x2044c] = function(S)
        -- 0x0002044c ADDI
        S.R15 = BitAnd((S.R0 + (89)), 0xFFFFFFFF)
        -- 0x00020450 BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2054c else S.pc = 0x20454 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2044c] = 2

EsoDoom.AotBlocks[0x20454] = function(S)
        -- 0x00020454 ADDI
        S.R13 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x00020458 JAL
        S.pc = 0x20460
        return
end
EsoDoom.AotBlockInsnCounts[0x20454] = 2

EsoDoom.AotBlocks[0x2045c] = function(S)
        -- 0x0002045c ADDI
        S.R13 = BitAnd((S.R0 + (11)), 0xFFFFFFFF)
        -- 0x00020460 LW
        S.R12 = S.mem[(S.R8 + (20))] or 0
        -- 0x00020464 LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x00020468 LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x0002046c LUI
        S.R20 = 0x498000
        -- 0x00020470 LUI
        S.R19 = 0x498000
        -- 0x00020474 JAL
        S.R1 = 0x20478
        S.pc = 0x29a38
        return
end
EsoDoom.AotBlockInsnCounts[0x2045c] = 7

EsoDoom.AotBlocks[0x20460] = function(S)
        -- 0x00020460 LW
        S.R12 = S.mem[(S.R8 + (20))] or 0
        -- 0x00020464 LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x00020468 LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x0002046c LUI
        S.R20 = 0x498000
        -- 0x00020470 LUI
        S.R19 = 0x498000
        -- 0x00020474 JAL
        S.R1 = 0x20478
        S.pc = 0x29a38
        return
end
EsoDoom.AotBlockInsnCounts[0x20460] = 6

EsoDoom.AotBlocks[0x20478] = function(S)
        -- 0x00020478 LW
        S.R15 = S.mem[(S.R10 + (136))] or 0
        -- 0x0002047c ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00020480 ADDI
        S.R20 = BitAnd((S.R20 + (980)), 0xFFFFFFFF)
        -- 0x00020484 ADDI
        S.R22 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00020488 ANDI
        S.R22 = EsoDoom.BitAnd(S.R22, 0x3)
        -- 0x0002048c ADDI
        S.R19 = BitAnd((S.R19 + (-172)), 0xFFFFFFFF)
        -- 0x00020490 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00020494 ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00020498 ADDI
        S.R23 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0002049c SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000204a0 ADD
        S.R14 = BitAnd((S.R20 + S.R14), 0xFFFFFFFF)
        -- 0x000204a4 SLLI
        S.R8 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x000204a8 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x000204ac ADD
        S.R8 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x000204b0 SLLI
        S.R8 = BitAnd((S.R8 * 32), 0xFFFFFFFF)
        -- 0x000204b4 ADD
        S.R8 = BitAnd((S.R19 + S.R8), 0xFFFFFFFF)
        -- 0x000204b8 BEQ
        if S.R14 == S.R0 then S.pc = 0x2053c else S.pc = 0x204bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x20478] = 17

EsoDoom.AotBlocks[0x2049c] = function(S)
        -- 0x0002049c SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000204a0 ADD
        S.R14 = BitAnd((S.R20 + S.R14), 0xFFFFFFFF)
        -- 0x000204a4 SLLI
        S.R8 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x000204a8 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x000204ac ADD
        S.R8 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x000204b0 SLLI
        S.R8 = BitAnd((S.R8 * 32), 0xFFFFFFFF)
        -- 0x000204b4 ADD
        S.R8 = BitAnd((S.R19 + S.R8), 0xFFFFFFFF)
        -- 0x000204b8 BEQ
        if S.R14 == S.R0 then S.pc = 0x2053c else S.pc = 0x204bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2049c] = 8

EsoDoom.AotBlocks[0x204bc] = function(S)
        -- 0x000204bc ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000204c0 BEQ
        if S.R13 == S.R23 then S.pc = 0x204f8 else S.pc = 0x204c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x204bc] = 2

EsoDoom.AotBlocks[0x204c4] = function(S)
        -- 0x000204c4 BEQ
        if S.R22 == S.R15 then S.pc = 0x204f8 else S.pc = 0x204c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x204c4] = 1

EsoDoom.AotBlocks[0x204c8] = function(S)
        -- 0x000204c8 LW
        S.R14 = S.mem[(S.R8 + (40))] or 0
        -- 0x000204cc ADDI
        S.R13 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000204d0 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x20538 else S.pc = 0x204d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x204c8] = 3

EsoDoom.AotBlocks[0x204d4] = function(S)
        -- 0x000204d4 LW
        S.R11 = S.mem[(S.R8 + (0))] or 0
        -- 0x000204d8 JAL
        S.R1 = 0x204dc
        S.pc = 0x3560c
        return
end
EsoDoom.AotBlockInsnCounts[0x204d4] = 2

EsoDoom.AotBlocks[0x204dc] = function(S)
        -- 0x000204dc BEQ
        if S.R10 == S.R0 then S.pc = 0x20594 else S.pc = 0x204e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x204dc] = 1

EsoDoom.AotBlocks[0x204e0] = function(S)
        -- 0x000204e0 LW
        S.R14 = S.mem[(S.R9 + (92))] or 0
        -- 0x000204e4 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x000204e8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000204ec LW
        S.R11 = S.mem[(S.R14 + (12))] or 0
        -- 0x000204f0 SW
        S.mem[(S.R9 + (120))] = S.R15
        -- 0x000204f4 JAL
        S.R1 = 0x204f8
        S.pc = 0x29c90
        return
end
EsoDoom.AotBlockInsnCounts[0x204e0] = 6

EsoDoom.AotBlocks[0x204f8] = function(S)
        -- 0x000204f8 LW
        S.R12 = S.mem[(S.R9 + (16))] or 0
        -- 0x000204fc LW
        S.R11 = S.mem[(S.R9 + (12))] or 0
        -- 0x00020500 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00020504 JAL
        S.R1 = 0x20508
        S.pc = 0x278fc
        return
end
EsoDoom.AotBlockInsnCounts[0x204f8] = 4

EsoDoom.AotBlocks[0x20508] = function(S)
        -- 0x00020508 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002050c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00020510 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00020514 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00020518 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002051c LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00020520 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00020524 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00020528 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002052c LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00020530 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00020534 JAL
        S.pc = 0x29bcc
        return
end
EsoDoom.AotBlockInsnCounts[0x20508] = 12

EsoDoom.AotBlocks[0x20538] = function(S)
        -- 0x00020538 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x0002053c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00020540 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x3)
        -- 0x00020544 SW
        S.mem[(S.R9 + (136))] = S.R15
        -- 0x00020548 JAL
        S.pc = 0x2049c
        return
end
EsoDoom.AotBlockInsnCounts[0x20538] = 5

EsoDoom.AotBlocks[0x2053c] = function(S)
        -- 0x0002053c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00020540 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x3)
        -- 0x00020544 SW
        S.mem[(S.R9 + (136))] = S.R15
        -- 0x00020548 JAL
        S.pc = 0x2049c
        return
end
EsoDoom.AotBlockInsnCounts[0x2053c] = 4

EsoDoom.AotBlocks[0x2054c] = function(S)
        -- 0x0002054c ADDI
        S.R15 = BitAnd((S.R0 + (119)), 0xFFFFFFFF)
        -- 0x00020550 BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x205b0 else S.pc = 0x20554 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2054c] = 2

EsoDoom.AotBlocks[0x20554] = function(S)
        -- 0x00020554 ADDI
        S.R15 = BitAnd((S.R0 + (129)), 0xFFFFFFFF)
        -- 0x00020558 BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x205b8 else S.pc = 0x2055c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20554] = 2

EsoDoom.AotBlocks[0x2055c] = function(S)
        -- 0x0002055c ADDI
        S.R15 = BitAnd((S.R0 + (159)), 0xFFFFFFFF)
        -- 0x00020560 BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x205c0 else S.pc = 0x20564 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2055c] = 2

EsoDoom.AotBlocks[0x20564] = function(S)
        -- 0x00020564 ADDI
        S.R15 = BitAnd((S.R0 + (161)), 0xFFFFFFFF)
        -- 0x00020568 BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x205c8 else S.pc = 0x2056c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20564] = 2

EsoDoom.AotBlocks[0x2056c] = function(S)
        -- 0x0002056c ADDI
        S.R15 = BitAnd((S.R0 + (171)), 0xFFFFFFFF)
        -- 0x00020570 BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x205d0 else S.pc = 0x20574 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2056c] = 2

EsoDoom.AotBlocks[0x20574] = function(S)
        -- 0x00020574 ADDI
        S.R15 = BitAnd((S.R0 + (191)), 0xFFFFFFFF)
        -- 0x00020578 BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x205d8 else S.pc = 0x2057c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20574] = 2

EsoDoom.AotBlocks[0x2057c] = function(S)
        -- 0x0002057c ADDI
        S.R15 = BitAnd((S.R0 + (221)), 0xFFFFFFFF)
        -- 0x00020580 BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x205e0 else S.pc = 0x20584 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2057c] = 2

EsoDoom.AotBlocks[0x20584] = function(S)
        -- 0x00020584 ADDI
        S.R15 = BitAnd((S.R0 + (245)), 0xFFFFFFFF)
        -- 0x00020588 BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x205e8 else S.pc = 0x2058c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20584] = 2

EsoDoom.AotBlocks[0x20588] = function(S)
        -- 0x00020588 BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x205e8 else S.pc = 0x2058c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20588] = 1

EsoDoom.AotBlocks[0x2058c] = function(S)
        -- 0x0002058c ADDI
        S.R13 = BitAnd((S.R0 + (17)), 0xFFFFFFFF)
        -- 0x00020590 JAL
        S.pc = 0x20460
        return
end
EsoDoom.AotBlockInsnCounts[0x2058c] = 2

EsoDoom.AotBlocks[0x20594] = function(S)
        -- 0x00020594 LW
        S.R15 = S.mem[(S.R9 + (136))] or 0
        -- 0x00020598 ADDI
        S.R13 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0002059c ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x000205a0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000205a4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x3)
        -- 0x000205a8 SW
        S.mem[(S.R9 + (136))] = S.R15
        -- 0x000205ac JAL
        S.pc = 0x2049c
        return
end
EsoDoom.AotBlockInsnCounts[0x20594] = 7

EsoDoom.AotBlocks[0x205b0] = function(S)
        -- 0x000205b0 ADDI
        S.R13 = BitAnd((S.R0 + (13)), 0xFFFFFFFF)
        -- 0x000205b4 JAL
        S.pc = 0x20460
        return
end
EsoDoom.AotBlockInsnCounts[0x205b0] = 2

EsoDoom.AotBlocks[0x205b8] = function(S)
        -- 0x000205b8 ADDI
        S.R13 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x000205bc JAL
        S.pc = 0x20460
        return
end
EsoDoom.AotBlockInsnCounts[0x205b8] = 2

EsoDoom.AotBlocks[0x205c0] = function(S)
        -- 0x000205c0 ADDI
        S.R13 = BitAnd((S.R0 + (14)), 0xFFFFFFFF)
        -- 0x000205c4 JAL
        S.pc = 0x20460
        return
end
EsoDoom.AotBlockInsnCounts[0x205c0] = 2

EsoDoom.AotBlocks[0x205c8] = function(S)
        -- 0x000205c8 ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000205cc JAL
        S.pc = 0x20460
        return
end
EsoDoom.AotBlockInsnCounts[0x205c8] = 2

EsoDoom.AotBlocks[0x205d0] = function(S)
        -- 0x000205d0 ADDI
        S.R13 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000205d4 JAL
        S.pc = 0x20460
        return
end
EsoDoom.AotBlockInsnCounts[0x205d0] = 2

EsoDoom.AotBlocks[0x205d8] = function(S)
        -- 0x000205d8 ADDI
        S.R13 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x000205dc JAL
        S.pc = 0x20460
        return
end
EsoDoom.AotBlockInsnCounts[0x205d8] = 2

EsoDoom.AotBlocks[0x205e0] = function(S)
        -- 0x000205e0 ADDI
        S.R13 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000205e4 JAL
        S.pc = 0x20460
        return
end
EsoDoom.AotBlockInsnCounts[0x205e0] = 2

EsoDoom.AotBlocks[0x205e8] = function(S)
        -- 0x000205e8 ADDI
        S.R13 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x000205ec JAL
        S.pc = 0x20460
        return
end
EsoDoom.AotBlockInsnCounts[0x205e8] = 2

EsoDoom.AotBlocks[0x205f0] = function(S)
        -- 0x000205f0 LW
        S.R14 = S.mem[(S.R10 + (68))] or 0
        -- 0x000205f4 LW
        S.R15 = S.mem[(S.R3 + (-1384))] or 0
        -- 0x000205f8 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000205fc SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00020600 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00020604 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00020608 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002060c ADDI
        S.R9 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00020610 BEQ
        if S.R14 == S.R15 then S.pc = 0x2074c else S.pc = 0x20614 end
        return
end
EsoDoom.AotBlockInsnCounts[0x205f0] = 9

EsoDoom.AotBlocks[0x20600] = function(S)
        -- 0x00020600 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00020604 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00020608 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002060c ADDI
        S.R9 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00020610 BEQ
        if S.R14 == S.R15 then S.pc = 0x2074c else S.pc = 0x20614 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20600] = 5

EsoDoom.AotBlocks[0x20608] = function(S)
        -- 0x00020608 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002060c ADDI
        S.R9 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00020610 BEQ
        if S.R14 == S.R15 then S.pc = 0x2074c else S.pc = 0x20614 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20608] = 3

EsoDoom.AotBlocks[0x20614] = function(S)
        -- 0x00020614 LW
        S.R13 = S.mem[(S.R3 + (-448))] or 0
        -- 0x00020618 LW
        S.R14 = S.mem[(S.R10 + (80))] or 0
        -- 0x0002061c SW
        S.mem[(S.R10 + (68))] = S.R15
        -- 0x00020620 SW
        S.mem[(S.R10 + (20))] = S.R9
        -- 0x00020624 SW
        S.mem[(S.R10 + (24))] = S.R13
        -- 0x00020628 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x206b4 else S.pc = 0x2062c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20614] = 6

EsoDoom.AotBlocks[0x2062c] = function(S)
        -- 0x0002062c SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00020630 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00020634 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x00020638 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002063c BEQ
        if S.R8 == S.R0 then S.pc = 0x206d8 else S.pc = 0x20640 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2062c] = 5

EsoDoom.AotBlocks[0x20640] = function(S)
        -- 0x00020640 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00020644 LW
        S.R15 = S.mem[(S.R19 + (84))] or 0
        -- 0x00020648 SLLI
        S.R13 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x0002064c ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00020650 LW
        S.R18 = S.mem[(S.R15 + (0))] or 0
        -- 0x00020654 LHU
        do local a = S.R18 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x00020658 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002065c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x00020660 BEQ
        if S.R15 == S.R0 then S.pc = 0x206a0 else S.pc = 0x20664 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20640] = 9

EsoDoom.AotBlocks[0x20644] = function(S)
        -- 0x00020644 LW
        S.R15 = S.mem[(S.R19 + (84))] or 0
        -- 0x00020648 SLLI
        S.R13 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x0002064c ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00020650 LW
        S.R18 = S.mem[(S.R15 + (0))] or 0
        -- 0x00020654 LHU
        do local a = S.R18 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x00020658 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002065c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x00020660 BEQ
        if S.R15 == S.R0 then S.pc = 0x206a0 else S.pc = 0x20664 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20644] = 8

EsoDoom.AotBlocks[0x20664] = function(S)
        -- 0x00020664 JAL
        S.R1 = 0x20668
        S.pc = 0x28a30
        return
end
EsoDoom.AotBlockInsnCounts[0x20664] = 1

EsoDoom.AotBlocks[0x20668] = function(S)
        -- 0x00020668 LW
        S.R15 = S.mem[(S.R3 + (-312))] or 0
        -- 0x0002066c BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2069c else S.pc = 0x20670 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20668] = 2

EsoDoom.AotBlocks[0x20670] = function(S)
        -- 0x00020670 LH
        do local a = S.R18 + (22); local m = a % 4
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
        -- 0x00020674 LW
        S.R13 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00020678 SLLI
        S.R15 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0002067c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00020680 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00020684 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00020688 LW
        S.R10 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002068c BEQ
        if S.R19 == S.R10 then S.pc = 0x20768 else S.pc = 0x20690 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20670] = 8

EsoDoom.AotBlocks[0x20690] = function(S)
        -- 0x00020690 LHU
        do local a = S.R18 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x00020694 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x40)
        -- 0x00020698 BEQ
        if S.R15 == S.R0 then S.pc = 0x206c8 else S.pc = 0x2069c end
        return
end
EsoDoom.AotBlockInsnCounts[0x20690] = 3

EsoDoom.AotBlocks[0x2069c] = function(S)
        -- 0x0002069c LW
        S.R14 = S.mem[(S.R19 + (80))] or 0
        -- 0x000206a0 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x000206a4 BLT
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x20644 else S.pc = 0x206a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2069c] = 3

EsoDoom.AotBlocks[0x206a0] = function(S)
        -- 0x000206a0 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x000206a4 BLT
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x20644 else S.pc = 0x206a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x206a0] = 2

EsoDoom.AotBlocks[0x206a8] = function(S)
        -- 0x000206a8 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x000206ac LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x000206b0 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x000206b4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000206b8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000206bc LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000206c0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000206c4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x206a8] = 8

EsoDoom.AotBlocks[0x206b4] = function(S)
        -- 0x000206b4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000206b8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000206bc LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000206c0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000206c4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x206b4] = 5

EsoDoom.AotBlocks[0x206c8] = function(S)
        -- 0x000206c8 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000206cc JAL
        S.R1 = 0x206d0
        S.pc = 0x205f0
        return
end
EsoDoom.AotBlockInsnCounts[0x206c8] = 2

EsoDoom.AotBlocks[0x206d0] = function(S)
        -- 0x000206d0 LW
        S.R14 = S.mem[(S.R19 + (80))] or 0
        -- 0x000206d4 JAL
        S.pc = 0x206a0
        return
end
EsoDoom.AotBlockInsnCounts[0x206d0] = 2

EsoDoom.AotBlocks[0x206d8] = function(S)
        -- 0x000206d8 LW
        S.R15 = S.mem[(S.R19 + (84))] or 0
        -- 0x000206dc SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x000206e0 ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x000206e4 LW
        S.R8 = S.mem[(S.R15 + (0))] or 0
        -- 0x000206e8 LHU
        do local a = S.R8 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x000206ec ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000206f0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x000206f4 BEQ
        if S.R15 == S.R0 then S.pc = 0x2073c else S.pc = 0x206f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x206d8] = 8

EsoDoom.AotBlocks[0x206f8] = function(S)
        -- 0x000206f8 JAL
        S.R1 = 0x206fc
        S.pc = 0x28a30
        return
end
EsoDoom.AotBlockInsnCounts[0x206f8] = 1

EsoDoom.AotBlocks[0x206fc] = function(S)
        -- 0x000206fc LW
        S.R15 = S.mem[(S.R3 + (-312))] or 0
        -- 0x00020700 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00020704 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x20738 else S.pc = 0x20708 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x206fc] = 3

EsoDoom.AotBlocks[0x20708] = function(S)
        -- 0x00020708 LH
        do local a = S.R8 + (22); local m = a % 4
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
        -- 0x0002070c LW
        S.R13 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00020710 SLLI
        S.R15 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00020714 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00020718 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002071c ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00020720 LW
        S.R10 = S.mem[(S.R15 + (16))] or 0
        -- 0x00020724 BEQ
        if S.R19 == S.R10 then S.pc = 0x2078c else S.pc = 0x20728 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20708] = 8

EsoDoom.AotBlocks[0x20728] = function(S)
        -- 0x00020728 LHU
        do local a = S.R8 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x0002072c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x40)
        -- 0x00020730 BEQ
        if S.R15 == S.R0 then S.pc = 0x20784 else S.pc = 0x20734 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20728] = 3

EsoDoom.AotBlocks[0x2072c] = function(S)
        -- 0x0002072c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x40)
        -- 0x00020730 BEQ
        if S.R15 == S.R0 then S.pc = 0x20784 else S.pc = 0x20734 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2072c] = 2

EsoDoom.AotBlocks[0x20734] = function(S)
        -- 0x00020734 JAL
        S.R1 = 0x20738
        S.pc = 0x205f0
        return
end
EsoDoom.AotBlockInsnCounts[0x20734] = 1

EsoDoom.AotBlocks[0x20738] = function(S)
        -- 0x00020738 LW
        S.R14 = S.mem[(S.R19 + (80))] or 0
        -- 0x0002073c ADDI
        S.R8 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00020740 BGE
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x206a8 else S.pc = 0x20744 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20738] = 3

EsoDoom.AotBlocks[0x2073c] = function(S)
        -- 0x0002073c ADDI
        S.R8 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00020740 BGE
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x206a8 else S.pc = 0x20744 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2073c] = 2

EsoDoom.AotBlocks[0x20744] = function(S)
        -- 0x00020744 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00020748 JAL
        S.pc = 0x206d8
        return
end
EsoDoom.AotBlockInsnCounts[0x20744] = 2

EsoDoom.AotBlocks[0x2074c] = function(S)
        -- 0x0002074c LW
        S.R14 = S.mem[(S.R10 + (20))] or 0
        -- 0x00020750 BLT
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x20614 else S.pc = 0x20754 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2074c] = 2

EsoDoom.AotBlocks[0x20754] = function(S)
        -- 0x00020754 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00020758 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002075c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00020760 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00020764 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20754] = 5

EsoDoom.AotBlocks[0x20768] = function(S)
        -- 0x00020768 LH
        do local a = S.R18 + (24); local m = a % 4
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
        -- 0x0002076c SLLI
        S.R15 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00020770 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00020774 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00020778 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0002077c LW
        S.R10 = S.mem[(S.R13 + (16))] or 0
        -- 0x00020780 JAL
        S.pc = 0x20690
        return
end
EsoDoom.AotBlockInsnCounts[0x20768] = 7

EsoDoom.AotBlocks[0x20784] = function(S)
        -- 0x00020784 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00020788 JAL
        S.pc = 0x20734
        return
end
EsoDoom.AotBlockInsnCounts[0x20784] = 2

EsoDoom.AotBlocks[0x2078c] = function(S)
        -- 0x0002078c LH
        do local a = S.R8 + (24); local m = a % 4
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
        -- 0x00020790 SLLI
        S.R15 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00020794 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00020798 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002079c ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x000207a0 LW
        S.R10 = S.mem[(S.R13 + (16))] or 0
        -- 0x000207a4 JAL
        S.pc = 0x20728
        return
end
EsoDoom.AotBlockInsnCounts[0x2078c] = 7

EsoDoom.AotBlocks[0x207a8] = function(S)
        -- 0x000207a8 LW
        S.R13 = S.mem[(S.R11 + (52))] or 0
        -- 0x000207ac ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000207b0 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x000207b4 LW
        S.R18 = S.mem[(S.R13 + (0))] or 0
        -- 0x000207b8 LW
        S.R15 = S.mem[(S.R3 + (-1384))] or 0
        -- 0x000207bc LW
        S.R13 = S.mem[(S.R18 + (68))] or 0
        -- 0x000207c0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000207c4 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000207c8 SW
        S.mem[(S.R3 + (-448))] = S.R10
        -- 0x000207cc SW
        S.mem[(S.R3 + (-1384))] = S.R15
        -- 0x000207d0 BEQ
        if S.R15 == S.R13 then S.pc = 0x208b0 else S.pc = 0x207d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x207a8] = 11

EsoDoom.AotBlocks[0x207d4] = function(S)
        -- 0x000207d4 LW
        S.R14 = S.mem[(S.R18 + (80))] or 0
        -- 0x000207d8 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000207dc SW
        S.mem[(S.R18 + (68))] = S.R15
        -- 0x000207e0 SW
        S.mem[(S.R18 + (24))] = S.R10
        -- 0x000207e4 SW
        S.mem[(S.R18 + (20))] = S.R13
        -- 0x000207e8 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2087c else S.pc = 0x207ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x207d4] = 6

EsoDoom.AotBlocks[0x207ec] = function(S)
        -- 0x000207ec SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x000207f0 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x000207f4 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x000207f8 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x000207fc ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00020800 LW
        S.R15 = S.mem[(S.R18 + (84))] or 0
        -- 0x00020804 SLLI
        S.R13 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x00020808 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0002080c LW
        S.R9 = S.mem[(S.R15 + (0))] or 0
        -- 0x00020810 LHU
        do local a = S.R9 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x00020814 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00020818 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x0002081c BEQ
        if S.R15 == S.R0 then S.pc = 0x20864 else S.pc = 0x20820 end
        return
end
EsoDoom.AotBlockInsnCounts[0x207ec] = 13

EsoDoom.AotBlocks[0x207f4] = function(S)
        -- 0x000207f4 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x000207f8 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x000207fc ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00020800 LW
        S.R15 = S.mem[(S.R18 + (84))] or 0
        -- 0x00020804 SLLI
        S.R13 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x00020808 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0002080c LW
        S.R9 = S.mem[(S.R15 + (0))] or 0
        -- 0x00020810 LHU
        do local a = S.R9 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x00020814 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00020818 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x0002081c BEQ
        if S.R15 == S.R0 then S.pc = 0x20864 else S.pc = 0x20820 end
        return
end
EsoDoom.AotBlockInsnCounts[0x207f4] = 11

EsoDoom.AotBlocks[0x20800] = function(S)
        -- 0x00020800 LW
        S.R15 = S.mem[(S.R18 + (84))] or 0
        -- 0x00020804 SLLI
        S.R13 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x00020808 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0002080c LW
        S.R9 = S.mem[(S.R15 + (0))] or 0
        -- 0x00020810 LHU
        do local a = S.R9 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x00020814 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00020818 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x0002081c BEQ
        if S.R15 == S.R0 then S.pc = 0x20864 else S.pc = 0x20820 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20800] = 8

EsoDoom.AotBlocks[0x20820] = function(S)
        -- 0x00020820 JAL
        S.R1 = 0x20824
        S.pc = 0x28a30
        return
end
EsoDoom.AotBlockInsnCounts[0x20820] = 1

EsoDoom.AotBlocks[0x20824] = function(S)
        -- 0x00020824 LW
        S.R15 = S.mem[(S.R3 + (-312))] or 0
        -- 0x00020828 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002082c BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x20860 else S.pc = 0x20830 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20824] = 3

EsoDoom.AotBlocks[0x20830] = function(S)
        -- 0x00020830 LH
        do local a = S.R9 + (22); local m = a % 4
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
        -- 0x00020834 LW
        S.R13 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00020838 SLLI
        S.R15 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0002083c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00020840 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00020844 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00020848 LW
        S.R10 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002084c BEQ
        if S.R18 == S.R10 then S.pc = 0x20894 else S.pc = 0x20850 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20830] = 8

EsoDoom.AotBlocks[0x20850] = function(S)
        -- 0x00020850 LHU
        do local a = S.R9 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x00020854 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x40)
        -- 0x00020858 BEQ
        if S.R15 == S.R0 then S.pc = 0x2088c else S.pc = 0x2085c end
        return
end
EsoDoom.AotBlockInsnCounts[0x20850] = 3

EsoDoom.AotBlocks[0x2085c] = function(S)
        -- 0x0002085c JAL
        S.R1 = 0x20860
        S.pc = 0x205f0
        return
end
EsoDoom.AotBlockInsnCounts[0x2085c] = 1

EsoDoom.AotBlocks[0x20860] = function(S)
        -- 0x00020860 LW
        S.R14 = S.mem[(S.R18 + (80))] or 0
        -- 0x00020864 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00020868 BLT
        do local a = S.R8; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x20800 else S.pc = 0x2086c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20860] = 3

EsoDoom.AotBlocks[0x20864] = function(S)
        -- 0x00020864 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00020868 BLT
        do local a = S.R8; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x20800 else S.pc = 0x2086c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20864] = 2

EsoDoom.AotBlocks[0x2086c] = function(S)
        -- 0x0002086c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00020870 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00020874 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00020878 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002087c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00020880 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00020884 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00020888 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2086c] = 8

EsoDoom.AotBlocks[0x2087c] = function(S)
        -- 0x0002087c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00020880 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00020884 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00020888 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2087c] = 4

EsoDoom.AotBlocks[0x2088c] = function(S)
        -- 0x0002088c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00020890 JAL
        S.pc = 0x2085c
        return
end
EsoDoom.AotBlockInsnCounts[0x2088c] = 2

EsoDoom.AotBlocks[0x20894] = function(S)
        -- 0x00020894 LH
        do local a = S.R9 + (24); local m = a % 4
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
        -- 0x00020898 SLLI
        S.R15 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0002089c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000208a0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000208a4 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x000208a8 LW
        S.R10 = S.mem[(S.R13 + (16))] or 0
        -- 0x000208ac JAL
        S.pc = 0x20850
        return
end
EsoDoom.AotBlockInsnCounts[0x20894] = 7

EsoDoom.AotBlocks[0x2089c] = function(S)
        -- 0x0002089c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000208a0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000208a4 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x000208a8 LW
        S.R10 = S.mem[(S.R13 + (16))] or 0
        -- 0x000208ac JAL
        S.pc = 0x20850
        return
end
EsoDoom.AotBlockInsnCounts[0x2089c] = 5

EsoDoom.AotBlocks[0x208b0] = function(S)
        -- 0x000208b0 LW
        S.R13 = S.mem[(S.R18 + (20))] or 0
        -- 0x000208b4 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000208b8 BLT
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x207d4 else S.pc = 0x208bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x208b0] = 3

EsoDoom.AotBlocks[0x208bc] = function(S)
        -- 0x000208bc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000208c0 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x000208c4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000208c8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x208bc] = 4

EsoDoom.AotBlocks[0x208cc] = function(S)
        -- 0x000208cc LW
        S.R11 = S.mem[(S.R10 + (120))] or 0
        -- 0x000208d0 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000208d4 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x000208d8 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000208dc ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000208e0 JAL
        S.R1 = 0x208e4
        S.pc = 0x3560c
        return
end
EsoDoom.AotBlockInsnCounts[0x208cc] = 6

EsoDoom.AotBlocks[0x208e4] = function(S)
        -- 0x000208e4 BEQ
        if S.R10 == S.R0 then S.pc = 0x20980 else S.pc = 0x208e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x208e4] = 1

EsoDoom.AotBlocks[0x208e8] = function(S)
        -- 0x000208e8 LW
        S.R15 = S.mem[(S.R8 + (104))] or 0
        -- 0x000208ec ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x40)
        -- 0x000208f0 BNE
        if S.R14 ~= S.R0 then S.pc = 0x20994 else S.pc = 0x208f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x208e8] = 3

EsoDoom.AotBlocks[0x208f4] = function(S)
        -- 0x000208f4 LW
        S.R15 = S.mem[(S.R8 + (124))] or 0
        -- 0x000208f8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x20980 else S.pc = 0x208fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x208f4] = 2

EsoDoom.AotBlocks[0x208fc] = function(S)
        -- 0x000208fc LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x00020900 LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x00020904 LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x00020908 LW
        S.R14 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002090c LW
        S.R15 = S.mem[(S.R15 + (12))] or 0
        -- 0x00020910 SUB
        S.R11 = BitAnd((S.R11 - S.R14), 0xFFFFFFFF)
        -- 0x00020914 SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x00020918 JAL
        S.R1 = 0x2091c
        S.pc = 0x28624
        return
end
EsoDoom.AotBlockInsnCounts[0x208fc] = 8

EsoDoom.AotBlocks[0x2091c] = function(S)
        -- 0x0002091c LW
        S.R15 = S.mem[(S.R8 + (92))] or 0
        -- 0x00020920 LW
        S.R15 = S.mem[(S.R15 + (40))] or 0
        -- 0x00020924 BEQ
        if S.R15 == S.R0 then S.pc = 0x209b0 else S.pc = 0x20928 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2091c] = 3

EsoDoom.AotBlocks[0x20928] = function(S)
        -- 0x00020928 LUI
        S.R15 = 0xffc00000
        -- 0x0002092c ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00020930 LW
        S.R15 = S.mem[(S.R8 + (88))] or 0
        -- 0x00020934 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00020938 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x0002093c BEQ
        if S.R15 == S.R14 then S.pc = 0x20978 else S.pc = 0x20940 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20928] = 6

EsoDoom.AotBlocks[0x20930] = function(S)
        -- 0x00020930 LW
        S.R15 = S.mem[(S.R8 + (88))] or 0
        -- 0x00020934 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00020938 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x0002093c BEQ
        if S.R15 == S.R14 then S.pc = 0x20978 else S.pc = 0x20940 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20930] = 4

EsoDoom.AotBlocks[0x20940] = function(S)
        -- 0x00020940 ADDI
        S.R14 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00020944 BEQ
        if S.R15 == S.R14 then S.pc = 0x209d8 else S.pc = 0x20948 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20940] = 2

EsoDoom.AotBlocks[0x20948] = function(S)
        -- 0x00020948 ADDI
        S.R14 = BitAnd((S.R0 + (21)), 0xFFFFFFFF)
        -- 0x0002094c BNE
        if S.R15 ~= S.R14 then S.pc = 0x209bc else S.pc = 0x20950 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20948] = 2

EsoDoom.AotBlocks[0x20950] = function(S)
        -- 0x00020950 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 17), 0xFFFFFFFF)
        -- 0x00020954 ADDI
        S.R15 = BitAnd((S.R0 + (160)), 0xFFFFFFFF)
        -- 0x00020958 BLT
        do local a = S.R15; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x209d0 else S.pc = 0x2095c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20950] = 3

EsoDoom.AotBlocks[0x2095c] = function(S)
        -- 0x0002095c JAL
        S.R1 = 0x20960
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2095c] = 1

EsoDoom.AotBlocks[0x20960] = function(S)
        -- 0x00020960 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00020964 SLT
        do local a = S.R10; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = (a < b) and 1 or 0 end
        -- 0x00020968 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002096c SLTIU
        S.R10 = (S.R10 < 0x1) and 1 or 0
        -- 0x00020970 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00020974 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20960] = 6

EsoDoom.AotBlocks[0x20978] = function(S)
        -- 0x00020978 ADDI
        S.R15 = BitAnd((S.R0 + (896)), 0xFFFFFFFF)
        -- 0x0002097c BGE
        do local a = S.R15; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x209c8 else S.pc = 0x20980 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20978] = 2

EsoDoom.AotBlocks[0x20980] = function(S)
        -- 0x00020980 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00020984 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00020988 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002098c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00020990 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20980] = 5

EsoDoom.AotBlocks[0x20994] = function(S)
        -- 0x00020994 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xffffffbf)
        -- 0x00020998 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002099c SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x000209a0 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000209a4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000209a8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000209ac JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20994] = 7

EsoDoom.AotBlocks[0x209b0] = function(S)
        -- 0x000209b0 LUI
        S.R15 = 0xff400000
        -- 0x000209b4 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x000209b8 JAL
        S.pc = 0x20930
        return
end
EsoDoom.AotBlockInsnCounts[0x209b0] = 3

EsoDoom.AotBlocks[0x209bc] = function(S)
        -- 0x000209bc ADDI
        S.R14 = BitAnd((S.R0 + (19)), 0xFFFFFFFF)
        -- 0x000209c0 BNE
        if S.R15 ~= S.R14 then S.pc = 0x209e4 else S.pc = 0x209c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x209bc] = 2

EsoDoom.AotBlocks[0x209c4] = function(S)
        -- 0x000209c4 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 17), 0xFFFFFFFF)
        -- 0x000209c8 ADDI
        S.R15 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x000209cc BGE
        do local a = S.R15; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2095c else S.pc = 0x209d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x209c4] = 3

EsoDoom.AotBlocks[0x209c8] = function(S)
        -- 0x000209c8 ADDI
        S.R15 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x000209cc BGE
        do local a = S.R15; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2095c else S.pc = 0x209d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x209c8] = 2

EsoDoom.AotBlocks[0x209d0] = function(S)
        -- 0x000209d0 ADDI
        S.R8 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000209d4 JAL
        S.pc = 0x2095c
        return
end
EsoDoom.AotBlockInsnCounts[0x209d0] = 2

EsoDoom.AotBlocks[0x209d8] = function(S)
        -- 0x000209d8 ADDI
        S.R15 = BitAnd((S.R0 + (195)), 0xFFFFFFFF)
        -- 0x000209dc BLT
        do local a = S.R15; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x209c4 else S.pc = 0x209e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x209d8] = 2

EsoDoom.AotBlocks[0x209e0] = function(S)
        -- 0x000209e0 JAL
        S.pc = 0x20980
        return
end
EsoDoom.AotBlockInsnCounts[0x209e0] = 1

EsoDoom.AotBlocks[0x209e4] = function(S)
        -- 0x000209e4 ADDI
        S.R14 = BitAnd((S.R0 + (18)), 0xFFFFFFFF)
        -- 0x000209e8 BEQ
        if S.R15 == S.R14 then S.pc = 0x209c4 else S.pc = 0x209ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x209e4] = 2

EsoDoom.AotBlocks[0x209ec] = function(S)
        -- 0x000209ec JAL
        S.pc = 0x209c8
        return
end
EsoDoom.AotBlockInsnCounts[0x209ec] = 1

EsoDoom.AotBlocks[0x209f0] = function(S)
        -- 0x000209f0 LW
        S.R15 = S.mem[(S.R10 + (112))] or 0
        -- 0x000209f4 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000209f8 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000209fc SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00020a00 ADDI
        S.R14 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00020a04 BEQ
        if S.R15 == S.R14 then S.pc = 0x20b64 else S.pc = 0x20a08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x209f0] = 6

EsoDoom.AotBlocks[0x20a00] = function(S)
        -- 0x00020a00 ADDI
        S.R14 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00020a04 BEQ
        if S.R15 == S.R14 then S.pc = 0x20b64 else S.pc = 0x20a08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20a00] = 2

EsoDoom.AotBlocks[0x20a08] = function(S)
        -- 0x00020a08 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00020a0c ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00020a10 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00020a14 BLTU
        if S.R14 < S.R15 then S.pc = 0x20b7c else S.pc = 0x20a18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20a08] = 4

EsoDoom.AotBlocks[0x20a18] = function(S)
        -- 0x00020a18 LW
        S.R12 = S.mem[(S.R8 + (92))] or 0
        -- 0x00020a1c LUI
        S.R13 = 0x490000
        -- 0x00020a20 LUI
        S.R14 = 0x490000
        -- 0x00020a24 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00020a28 ADDI
        S.R14 = BitAnd((S.R14 + (-672)), 0xFFFFFFFF)
        -- 0x00020a2c ADDI
        S.R13 = BitAnd((S.R13 + (-704)), 0xFFFFFFFF)
        -- 0x00020a30 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00020a34 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00020a38 LW
        S.R14 = S.mem[(S.R13 + (0))] or 0
        -- 0x00020a3c LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00020a40 LW
        S.R15 = S.mem[(S.R12 + (60))] or 0
        -- 0x00020a44 LW
        S.R11 = S.mem[(S.R8 + (12))] or 0
        -- 0x00020a48 LW
        S.R12 = S.mem[(S.R8 + (16))] or 0
        -- 0x00020a4c MUL
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00020a50 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020a54 MUL
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00020a58 ADD
        S.R12 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00020a5c ADD
        S.R11 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00020a60 JAL
        S.R1 = 0x20a64
        S.pc = 0x27e4c
        return
end
EsoDoom.AotBlockInsnCounts[0x20a18] = 19

EsoDoom.AotBlocks[0x20a64] = function(S)
        -- 0x00020a64 LW
        S.R14 = S.mem[(S.R8 + (104))] or 0
        -- 0x00020a68 LUI
        S.R15 = 0x4000
        -- 0x00020a6c ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00020a70 AND
        S.R15 = EsoDoom.BitAnd(S.R14, S.R15)
        -- 0x00020a74 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20ac4 else S.pc = 0x20a78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20a64] = 5

EsoDoom.AotBlocks[0x20a78] = function(S)
        -- 0x00020a78 BEQ
        if S.R15 == S.R0 then S.pc = 0x20ae4 else S.pc = 0x20a7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x20a78] = 1

EsoDoom.AotBlocks[0x20a7c] = function(S)
        -- 0x00020a7c LW
        S.R15 = S.mem[(S.R3 + (-344))] or 0
        -- 0x00020a80 BEQ
        if S.R15 == S.R0 then S.pc = 0x20ae4 else S.pc = 0x20a84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20a7c] = 2

EsoDoom.AotBlocks[0x20a84] = function(S)
        -- 0x00020a84 LW
        S.R13 = S.mem[(S.R3 + (-348))] or 0
        -- 0x00020a88 LW
        S.R15 = S.mem[(S.R8 + (20))] or 0
        -- 0x00020a8c BLT
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x20b90 else S.pc = 0x20a90 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20a84] = 3

EsoDoom.AotBlocks[0x20a90] = function(S)
        -- 0x00020a90 LUI
        S.R13 = 0xfffc0000
        -- 0x00020a94 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00020a98 LUI
        S.R13 = 0x200000
        -- 0x00020a9c OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x00020aa0 SW
        S.mem[(S.R8 + (20))] = S.R15
        -- 0x00020aa4 SW
        S.mem[(S.R8 + (104))] = S.R14
        -- 0x00020aa8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00020aac LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00020ab0 ADDI
        S.R9 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00020ab4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00020ab8 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00020abc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00020ac0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20a90] = 13

EsoDoom.AotBlocks[0x20a98] = function(S)
        -- 0x00020a98 LUI
        S.R13 = 0x200000
        -- 0x00020a9c OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x00020aa0 SW
        S.mem[(S.R8 + (20))] = S.R15
        -- 0x00020aa4 SW
        S.mem[(S.R8 + (104))] = S.R14
        -- 0x00020aa8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00020aac LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00020ab0 ADDI
        S.R9 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00020ab4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00020ab8 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00020abc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00020ac0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20a98] = 11

EsoDoom.AotBlocks[0x20aa8] = function(S)
        -- 0x00020aa8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00020aac LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00020ab0 ADDI
        S.R9 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00020ab4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00020ab8 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00020abc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00020ac0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20aa8] = 7

EsoDoom.AotBlocks[0x20ac4] = function(S)
        -- 0x00020ac4 LUI
        S.R13 = 0xffe00000
        -- 0x00020ac8 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00020acc AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R13)
        -- 0x00020ad0 SW
        S.mem[(S.R8 + (104))] = S.R14
        -- 0x00020ad4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x20aa8 else S.pc = 0x20ad8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20ac4] = 5

EsoDoom.AotBlocks[0x20ad8] = function(S)
        -- 0x00020ad8 LW
        S.R15 = S.mem[(S.R8 + (56))] or 0
        -- 0x00020adc SW
        S.mem[(S.R8 + (20))] = S.R15
        -- 0x00020ae0 JAL
        S.pc = 0x20aa8
        return
end
EsoDoom.AotBlockInsnCounts[0x20ad8] = 3

EsoDoom.AotBlocks[0x20ae4] = function(S)
        -- 0x00020ae4 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00020ae8 LW
        S.R15 = S.mem[(S.R3 + (-364))] or 0
        -- 0x00020aec BEQ
        if S.R15 == S.R0 then S.pc = 0x20b5c else S.pc = 0x20af0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20ae4] = 3

EsoDoom.AotBlocks[0x20af0] = function(S)
        -- 0x00020af0 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00020af4 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00020af8 ADDI
        S.R13 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00020afc LUI
        S.R14 = 0x499000
        -- 0x00020b00 SW
        S.mem[(S.R3 + (-364))] = S.R15
        -- 0x00020b04 SW
        S.mem[(S.R8 + (112))] = S.R13
        -- 0x00020b08 ADDI
        S.R19 = BitAnd((S.R14 + (-684)), 0xFFFFFFFF)
        -- 0x00020b0c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00020b10 ADD
        S.R15 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x00020b14 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00020b18 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00020b1c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020b20 JAL
        S.R1 = 0x20b24
        S.pc = 0x374ac
        return
end
EsoDoom.AotBlockInsnCounts[0x20af0] = 13

EsoDoom.AotBlocks[0x20afc] = function(S)
        -- 0x00020afc LUI
        S.R14 = 0x499000
        -- 0x00020b00 SW
        S.mem[(S.R3 + (-364))] = S.R15
        -- 0x00020b04 SW
        S.mem[(S.R8 + (112))] = S.R13
        -- 0x00020b08 ADDI
        S.R19 = BitAnd((S.R14 + (-684)), 0xFFFFFFFF)
        -- 0x00020b0c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00020b10 ADD
        S.R15 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x00020b14 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00020b18 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00020b1c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020b20 JAL
        S.R1 = 0x20b24
        S.pc = 0x374ac
        return
end
EsoDoom.AotBlockInsnCounts[0x20afc] = 10

EsoDoom.AotBlocks[0x20b0c] = function(S)
        -- 0x00020b0c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00020b10 ADD
        S.R15 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x00020b14 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00020b18 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00020b1c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020b20 JAL
        S.R1 = 0x20b24
        S.pc = 0x374ac
        return
end
EsoDoom.AotBlockInsnCounts[0x20b0c] = 6

EsoDoom.AotBlocks[0x20b24] = function(S)
        -- 0x00020b24 LW
        S.R14 = S.mem[(S.R3 + (-364))] or 0
        -- 0x00020b28 SLTU
        S.R10 = (S.R0 < S.R10) and 1 or 0
        -- 0x00020b2c OR
        S.R9 = BitAnd(EsoDoom.BitOr(S.R9, S.R10), 0xFFFFFFFF)
        -- 0x00020b30 ADDI
        S.R15 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00020b34 SW
        S.mem[(S.R3 + (-364))] = S.R15
        -- 0x00020b38 BNE
        if S.R14 ~= S.R0 then S.pc = 0x20b0c else S.pc = 0x20b3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x20b24] = 6

EsoDoom.AotBlocks[0x20b3c] = function(S)
        -- 0x00020b3c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00020b40 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00020b44 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00020b48 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00020b4c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00020b50 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00020b54 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00020b58 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20b3c] = 8

EsoDoom.AotBlocks[0x20b5c] = function(S)
        -- 0x00020b5c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00020b60 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00020b64 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00020b68 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00020b6c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00020b70 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00020b74 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00020b78 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20b5c] = 8

EsoDoom.AotBlocks[0x20b64] = function(S)
        -- 0x00020b64 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00020b68 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00020b6c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00020b70 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00020b74 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00020b78 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20b64] = 6

EsoDoom.AotBlocks[0x20b7c] = function(S)
        -- 0x00020b7c LUI
        S.R10 = 0x69000
        -- 0x00020b80 ADDI
        S.R10 = BitAnd((S.R10 + (692)), 0xFFFFFFFF)
        -- 0x00020b84 JAL
        S.R1 = 0x20b88
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x20b7c] = 3

EsoDoom.AotBlocks[0x20b88] = function(S)
        -- 0x00020b88 LW
        S.R15 = S.mem[(S.R8 + (112))] or 0
        -- 0x00020b8c JAL
        S.pc = 0x20a18
        return
end
EsoDoom.AotBlockInsnCounts[0x20b88] = 2

EsoDoom.AotBlocks[0x20b90] = function(S)
        -- 0x00020b90 LUI
        S.R13 = 0x40000
        -- 0x00020b94 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00020b98 JAL
        S.pc = 0x20a98
        return
end
EsoDoom.AotBlockInsnCounts[0x20b90] = 3

EsoDoom.AotBlocks[0x20b9c] = function(S)
        -- 0x00020b9c LW
        S.R14 = S.mem[(S.R10 + (120))] or 0
        -- 0x00020ba0 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00020ba4 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00020ba8 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00020bac SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00020bb0 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00020bb4 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00020bb8 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00020bbc ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00020bc0 BEQ
        if S.R14 == S.R0 then S.pc = 0x20fb0 else S.pc = 0x20bc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20b9c] = 10

EsoDoom.AotBlocks[0x20bc4] = function(S)
        -- 0x00020bc4 LW
        S.R9 = S.mem[(S.R8 + (112))] or 0
        -- 0x00020bc8 LW
        S.R15 = S.mem[(S.R14 + (12))] or 0
        -- 0x00020bcc LW
        S.R12 = S.mem[(S.R8 + (12))] or 0
        -- 0x00020bd0 LW
        S.R14 = S.mem[(S.R14 + (16))] or 0
        -- 0x00020bd4 LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x00020bd8 LUI
        S.R13 = 0x490000
        -- 0x00020bdc SLLI
        S.R10 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x00020be0 ADDI
        S.R13 = BitAnd((S.R13 + (-624)), 0xFFFFFFFF)
        -- 0x00020be4 ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x00020be8 SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00020bec LUI
        S.R12 = 0xa0000
        -- 0x00020bf0 LW
        S.R18 = S.mem[(S.R13 + (0))] or 0
        -- 0x00020bf4 SUB
        S.R14 = BitAnd((S.R14 - S.R11), 0xFFFFFFFF)
        -- 0x00020bf8 LUI
        S.R13 = 0xfff60000
        -- 0x00020bfc BGE
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x20d08 else S.pc = 0x20c00 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20bc4] = 15

EsoDoom.AotBlocks[0x20c00] = function(S)
        -- 0x00020c00 ADDI
        S.R19 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00020c04 BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x20d14 else S.pc = 0x20c08 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20c00] = 2

EsoDoom.AotBlocks[0x20c08] = function(S)
        -- 0x00020c08 ADDI
        S.R20 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00020c0c SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 30), 0xFFFFFFFF)
        -- 0x00020c10 SLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = (a < b) and 1 or 0 end
        -- 0x00020c14 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x2)
        -- 0x00020c18 ADD
        S.R13 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x00020c1c LUI
        S.R12 = 0x490000
        -- 0x00020c20 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00020c24 ADDI
        S.R12 = BitAnd((S.R12 + (-640)), 0xFFFFFFFF)
        -- 0x00020c28 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x00020c2c LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00020c30 SW
        S.mem[(S.R8 + (112))] = S.R13
        -- 0x00020c34 BEQ
        if S.R13 == S.R18 then S.pc = 0x20c54 else S.pc = 0x20c38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20c08] = 12

EsoDoom.AotBlocks[0x20c0c] = function(S)
        -- 0x00020c0c SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 30), 0xFFFFFFFF)
        -- 0x00020c10 SLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = (a < b) and 1 or 0 end
        -- 0x00020c14 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x2)
        -- 0x00020c18 ADD
        S.R13 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x00020c1c LUI
        S.R12 = 0x490000
        -- 0x00020c20 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00020c24 ADDI
        S.R12 = BitAnd((S.R12 + (-640)), 0xFFFFFFFF)
        -- 0x00020c28 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x00020c2c LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00020c30 SW
        S.mem[(S.R8 + (112))] = S.R13
        -- 0x00020c34 BEQ
        if S.R13 == S.R18 then S.pc = 0x20c54 else S.pc = 0x20c38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20c0c] = 11

EsoDoom.AotBlocks[0x20c20] = function(S)
        -- 0x00020c20 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00020c24 ADDI
        S.R12 = BitAnd((S.R12 + (-640)), 0xFFFFFFFF)
        -- 0x00020c28 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x00020c2c LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00020c30 SW
        S.mem[(S.R8 + (112))] = S.R13
        -- 0x00020c34 BEQ
        if S.R13 == S.R18 then S.pc = 0x20c54 else S.pc = 0x20c38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20c20] = 6

EsoDoom.AotBlocks[0x20c38] = function(S)
        -- 0x00020c38 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020c3c SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00020c40 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00020c44 JAL
        S.R1 = 0x20c48
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x20c38] = 4

EsoDoom.AotBlocks[0x20c48] = function(S)
        -- 0x00020c48 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00020c4c LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x00020c50 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20cdc else S.pc = 0x20c54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20c48] = 3

EsoDoom.AotBlocks[0x20c54] = function(S)
        -- 0x00020c54 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00020c58 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00020c5c JAL
        S.R1 = 0x20c60
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x20c54] = 3

EsoDoom.AotBlocks[0x20c60] = function(S)
        -- 0x00020c60 ADDI
        S.R13 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x00020c64 BGE
        do local a = S.R13; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x20d64 else S.pc = 0x20c68 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20c60] = 2

EsoDoom.AotBlocks[0x20c68] = function(S)
        -- 0x00020c68 BEQ
        if S.R18 == S.R20 then S.pc = 0x20c88 else S.pc = 0x20c6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x20c68] = 1

EsoDoom.AotBlocks[0x20c6c] = function(S)
        -- 0x00020c6c BEQ
        if S.R18 == S.R19 then S.pc = 0x20d50 else S.pc = 0x20c70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20c6c] = 1

EsoDoom.AotBlocks[0x20c70] = function(S)
        -- 0x00020c70 SW
        S.mem[(S.R8 + (112))] = S.R20
        -- 0x00020c74 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020c78 JAL
        S.R1 = 0x20c7c
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x20c70] = 3

EsoDoom.AotBlocks[0x20c7c] = function(S)
        -- 0x00020c7c BNE
        if S.R10 ~= S.R0 then S.pc = 0x20cdc else S.pc = 0x20c80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20c7c] = 1

EsoDoom.AotBlocks[0x20c80] = function(S)
        -- 0x00020c80 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00020c84 BEQ
        if S.R19 == S.R15 then S.pc = 0x20c98 else S.pc = 0x20c88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20c80] = 2

EsoDoom.AotBlocks[0x20c88] = function(S)
        -- 0x00020c88 SW
        S.mem[(S.R8 + (112))] = S.R19
        -- 0x00020c8c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020c90 JAL
        S.R1 = 0x20c94
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x20c88] = 3

EsoDoom.AotBlocks[0x20c94] = function(S)
        -- 0x00020c94 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20cdc else S.pc = 0x20c98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20c94] = 1

EsoDoom.AotBlocks[0x20c98] = function(S)
        -- 0x00020c98 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00020c9c BEQ
        if S.R9 == S.R15 then S.pc = 0x20cb0 else S.pc = 0x20ca0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20c98] = 2

EsoDoom.AotBlocks[0x20ca0] = function(S)
        -- 0x00020ca0 SW
        S.mem[(S.R8 + (112))] = S.R9
        -- 0x00020ca4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020ca8 JAL
        S.R1 = 0x20cac
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x20ca0] = 3

EsoDoom.AotBlocks[0x20cac] = function(S)
        -- 0x00020cac BNE
        if S.R10 ~= S.R0 then S.pc = 0x20cdc else S.pc = 0x20cb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20cac] = 1

EsoDoom.AotBlocks[0x20cb0] = function(S)
        -- 0x00020cb0 JAL
        S.R1 = 0x20cb4
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x20cb0] = 1

EsoDoom.AotBlocks[0x20cb4] = function(S)
        -- 0x00020cb4 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0x1)
        -- 0x00020cb8 ADDI
        S.R9 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00020cbc BNE
        if S.R10 ~= S.R0 then S.pc = 0x20db0 else S.pc = 0x20cc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20cb4] = 3

EsoDoom.AotBlocks[0x20cc0] = function(S)
        -- 0x00020cc0 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00020cc4 BNE
        if S.R18 ~= S.R15 then S.pc = 0x20f18 else S.pc = 0x20cc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20cc0] = 2

EsoDoom.AotBlocks[0x20cc8] = function(S)
        -- 0x00020cc8 ADDI
        S.R15 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00020ccc SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00020cd0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020cd4 JAL
        S.R1 = 0x20cd8
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x20cc8] = 4

EsoDoom.AotBlocks[0x20cd8] = function(S)
        -- 0x00020cd8 BEQ
        if S.R10 == S.R0 then S.pc = 0x2101c else S.pc = 0x20cdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x20cd8] = 1

EsoDoom.AotBlocks[0x20cdc] = function(S)
        -- 0x00020cdc JAL
        S.R1 = 0x20ce0
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x20cdc] = 1

EsoDoom.AotBlocks[0x20ce0] = function(S)
        -- 0x00020ce0 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0xf)
        -- 0x00020ce4 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00020ce8 SW
        S.mem[(S.R8 + (116))] = S.R10
        -- 0x00020cec LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00020cf0 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00020cf4 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00020cf8 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00020cfc LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00020d00 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00020d04 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20ce0] = 10

EsoDoom.AotBlocks[0x20d08] = function(S)
        -- 0x00020d08 BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x20d38 else S.pc = 0x20d0c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20d08] = 1

EsoDoom.AotBlocks[0x20d0c] = function(S)
        -- 0x00020d0c ADDI
        S.R19 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00020d10 BLT
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x20c08 else S.pc = 0x20d14 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20d0c] = 2

EsoDoom.AotBlocks[0x20d14] = function(S)
        -- 0x00020d14 BLT
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x20e38 else S.pc = 0x20d18 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20d14] = 1

EsoDoom.AotBlocks[0x20d18] = function(S)
        -- 0x00020d18 JAL
        S.R1 = 0x20d1c
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x20d18] = 1

EsoDoom.AotBlocks[0x20d1c] = function(S)
        -- 0x00020d1c ADDI
        S.R15 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x00020d20 BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x20fc4 else S.pc = 0x20d24 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20d1c] = 2

EsoDoom.AotBlocks[0x20d24] = function(S)
        -- 0x00020d24 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00020d28 BEQ
        if S.R18 == S.R19 then S.pc = 0x20fd0 else S.pc = 0x20d2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x20d24] = 2

EsoDoom.AotBlocks[0x20d2c] = function(S)
        -- 0x00020d2c BNE
        if S.R18 ~= S.R15 then S.pc = 0x20c88 else S.pc = 0x20d30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20d2c] = 1

EsoDoom.AotBlocks[0x20d30] = function(S)
        -- 0x00020d30 ADDI
        S.R20 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00020d34 JAL
        S.pc = 0x20d50
        return
end
EsoDoom.AotBlockInsnCounts[0x20d30] = 2

EsoDoom.AotBlocks[0x20d38] = function(S)
        -- 0x00020d38 BLT
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x20e40 else S.pc = 0x20d3c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20d38] = 1

EsoDoom.AotBlocks[0x20d3c] = function(S)
        -- 0x00020d3c BGE
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x20fd8 else S.pc = 0x20d40 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20d3c] = 1

EsoDoom.AotBlocks[0x20d40] = function(S)
        -- 0x00020d40 ADDI
        S.R20 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00020d44 JAL
        S.R1 = 0x20d48
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x20d40] = 2

EsoDoom.AotBlocks[0x20d44] = function(S)
        -- 0x00020d44 JAL
        S.R1 = 0x20d48
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x20d44] = 1

EsoDoom.AotBlocks[0x20d48] = function(S)
        -- 0x00020d48 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00020d4c BEQ
        if S.R20 == S.R18 then S.pc = 0x20e50 else S.pc = 0x20d50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20d48] = 2

EsoDoom.AotBlocks[0x20d50] = function(S)
        -- 0x00020d50 SW
        S.mem[(S.R8 + (112))] = S.R20
        -- 0x00020d54 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020d58 JAL
        S.R1 = 0x20d5c
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x20d50] = 3

EsoDoom.AotBlocks[0x20d5c] = function(S)
        -- 0x00020d5c BEQ
        if S.R10 == S.R0 then S.pc = 0x20c98 else S.pc = 0x20d60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20d5c] = 1

EsoDoom.AotBlocks[0x20d60] = function(S)
        -- 0x00020d60 JAL
        S.pc = 0x20cdc
        return
end
EsoDoom.AotBlockInsnCounts[0x20d60] = 1

EsoDoom.AotBlocks[0x20d64] = function(S)
        -- 0x00020d64 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x00020d68 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00020d6c BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x20eec else S.pc = 0x20d70 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20d64] = 3

EsoDoom.AotBlocks[0x20d70] = function(S)
        -- 0x00020d70 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x20ef4 else S.pc = 0x20d74 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20d70] = 1

EsoDoom.AotBlocks[0x20d74] = function(S)
        -- 0x00020d74 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x20e48 else S.pc = 0x20d78 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20d74] = 1

EsoDoom.AotBlocks[0x20d78] = function(S)
        -- 0x00020d78 BEQ
        if S.R18 == S.R19 then S.pc = 0x210b4 else S.pc = 0x20d7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x20d78] = 1

EsoDoom.AotBlocks[0x20d7c] = function(S)
        -- 0x00020d7c ADDI
        S.R15 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00020d80 ADDI
        S.R19 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00020d84 ADDI
        S.R20 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00020d88 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00020d8c BEQ
        if S.R18 == S.R19 then S.pc = 0x20d98 else S.pc = 0x20d90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20d7c] = 5

EsoDoom.AotBlocks[0x20d88] = function(S)
        -- 0x00020d88 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00020d8c BEQ
        if S.R18 == S.R19 then S.pc = 0x20d98 else S.pc = 0x20d90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20d88] = 2

EsoDoom.AotBlocks[0x20d90] = function(S)
        -- 0x00020d90 BNE
        if S.R20 ~= S.R15 then S.pc = 0x20c70 else S.pc = 0x20d94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20d90] = 1

EsoDoom.AotBlocks[0x20d94] = function(S)
        -- 0x00020d94 JAL
        S.pc = 0x20c80
        return
end
EsoDoom.AotBlockInsnCounts[0x20d94] = 1

EsoDoom.AotBlocks[0x20d98] = function(S)
        -- 0x00020d98 BNE
        if S.R20 ~= S.R15 then S.pc = 0x20d50 else S.pc = 0x20d9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x20d98] = 1

EsoDoom.AotBlocks[0x20d9c] = function(S)
        -- 0x00020d9c BNE
        if S.R9 ~= S.R20 then S.pc = 0x20ca0 else S.pc = 0x20da0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20d9c] = 1

EsoDoom.AotBlocks[0x20da0] = function(S)
        -- 0x00020da0 JAL
        S.R1 = 0x20da4
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x20da0] = 1

EsoDoom.AotBlocks[0x20da4] = function(S)
        -- 0x00020da4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R10, 0x1)
        -- 0x00020da8 ADDI
        S.R9 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00020dac BEQ
        if S.R15 == S.R0 then S.pc = 0x20f18 else S.pc = 0x20db0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20da4] = 3

EsoDoom.AotBlocks[0x20db0] = function(S)
        -- 0x00020db0 BNE
        if S.R9 ~= S.R0 then S.pc = 0x20e64 else S.pc = 0x20db4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20db0] = 1

EsoDoom.AotBlocks[0x20db4] = function(S)
        -- 0x00020db4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00020db8 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00020dbc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020dc0 JAL
        S.R1 = 0x20dc4
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x20db4] = 4

EsoDoom.AotBlocks[0x20dc4] = function(S)
        -- 0x00020dc4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20cdc else S.pc = 0x20dc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20dc4] = 1

EsoDoom.AotBlocks[0x20dc8] = function(S)
        -- 0x00020dc8 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00020dcc SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00020dd0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020dd4 JAL
        S.R1 = 0x20dd8
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x20dc8] = 4

EsoDoom.AotBlocks[0x20dd8] = function(S)
        -- 0x00020dd8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20cdc else S.pc = 0x20ddc end
        return
end
EsoDoom.AotBlockInsnCounts[0x20dd8] = 1

EsoDoom.AotBlocks[0x20ddc] = function(S)
        -- 0x00020ddc ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00020de0 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00020de4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020de8 JAL
        S.R1 = 0x20dec
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x20ddc] = 4

EsoDoom.AotBlocks[0x20dec] = function(S)
        -- 0x00020dec BNE
        if S.R10 ~= S.R0 then S.pc = 0x20cdc else S.pc = 0x20df0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20dec] = 1

EsoDoom.AotBlocks[0x20df0] = function(S)
        -- 0x00020df0 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00020df4 BNE
        if S.R9 ~= S.R15 then S.pc = 0x20ea4 else S.pc = 0x20df8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20df0] = 2

EsoDoom.AotBlocks[0x20df8] = function(S)
        -- 0x00020df8 ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00020dfc SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00020e00 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020e04 JAL
        S.R1 = 0x20e08
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x20df8] = 4

EsoDoom.AotBlocks[0x20e00] = function(S)
        -- 0x00020e00 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020e04 JAL
        S.R1 = 0x20e08
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x20e00] = 2

EsoDoom.AotBlocks[0x20e08] = function(S)
        -- 0x00020e08 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20cdc else S.pc = 0x20e0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x20e08] = 1

EsoDoom.AotBlocks[0x20e0c] = function(S)
        -- 0x00020e0c ADDI
        S.R15 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00020e10 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00020e14 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020e18 JAL
        S.R1 = 0x20e1c
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x20e0c] = 4

EsoDoom.AotBlocks[0x20e1c] = function(S)
        -- 0x00020e1c BNE
        if S.R10 ~= S.R0 then S.pc = 0x20cdc else S.pc = 0x20e20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20e1c] = 1

EsoDoom.AotBlocks[0x20e20] = function(S)
        -- 0x00020e20 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00020e24 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00020e28 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020e2c JAL
        S.R1 = 0x20e30
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x20e20] = 4

EsoDoom.AotBlocks[0x20e30] = function(S)
        -- 0x00020e30 BEQ
        if S.R10 == S.R0 then S.pc = 0x21084 else S.pc = 0x20e34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20e30] = 1

EsoDoom.AotBlocks[0x20e34] = function(S)
        -- 0x00020e34 JAL
        S.pc = 0x20cdc
        return
end
EsoDoom.AotBlockInsnCounts[0x20e34] = 1

EsoDoom.AotBlocks[0x20e38] = function(S)
        -- 0x00020e38 ADDI
        S.R20 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00020e3c JAL
        S.pc = 0x20c0c
        return
end
EsoDoom.AotBlockInsnCounts[0x20e38] = 2

EsoDoom.AotBlocks[0x20e40] = function(S)
        -- 0x00020e40 ADDI
        S.R20 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00020e44 JAL
        S.pc = 0x20d44
        return
end
EsoDoom.AotBlockInsnCounts[0x20e40] = 2

EsoDoom.AotBlocks[0x20e48] = function(S)
        -- 0x00020e48 BNE
        if S.R18 ~= S.R20 then S.pc = 0x20d88 else S.pc = 0x20e4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x20e48] = 1

EsoDoom.AotBlocks[0x20e4c] = function(S)
        -- 0x00020e4c JAL
        S.pc = 0x20c80
        return
end
EsoDoom.AotBlockInsnCounts[0x20e4c] = 1

EsoDoom.AotBlocks[0x20e50] = function(S)
        -- 0x00020e50 BNE
        if S.R9 ~= S.R15 then S.pc = 0x20ca0 else S.pc = 0x20e54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20e50] = 1

EsoDoom.AotBlocks[0x20e54] = function(S)
        -- 0x00020e54 JAL
        S.R1 = 0x20e58
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x20e54] = 1

EsoDoom.AotBlocks[0x20e58] = function(S)
        -- 0x00020e58 ANDI
        S.R15 = EsoDoom.BitAnd(S.R10, 0x1)
        -- 0x00020e5c ADDI
        S.R9 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00020e60 BEQ
        if S.R15 == S.R0 then S.pc = 0x20f18 else S.pc = 0x20e64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20e58] = 3

EsoDoom.AotBlocks[0x20e64] = function(S)
        -- 0x00020e64 SW
        S.mem[(S.R8 + (112))] = S.R0
        -- 0x00020e68 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020e6c JAL
        S.R1 = 0x20e70
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x20e64] = 3

EsoDoom.AotBlocks[0x20e70] = function(S)
        -- 0x00020e70 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20cdc else S.pc = 0x20e74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20e70] = 1

EsoDoom.AotBlocks[0x20e74] = function(S)
        -- 0x00020e74 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00020e78 BNE
        if S.R9 ~= S.R15 then S.pc = 0x21134 else S.pc = 0x20e7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x20e74] = 2

EsoDoom.AotBlocks[0x20e7c] = function(S)
        -- 0x00020e7c ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00020e80 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00020e84 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020e88 JAL
        S.R1 = 0x20e8c
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x20e7c] = 4

EsoDoom.AotBlocks[0x20e8c] = function(S)
        -- 0x00020e8c BNE
        if S.R10 ~= S.R0 then S.pc = 0x20cdc else S.pc = 0x20e90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20e8c] = 1

EsoDoom.AotBlocks[0x20e90] = function(S)
        -- 0x00020e90 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00020e94 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00020e98 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020e9c JAL
        S.R1 = 0x20ea0
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x20e90] = 4

EsoDoom.AotBlocks[0x20ea0] = function(S)
        -- 0x00020ea0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20cdc else S.pc = 0x20ea4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20ea0] = 1

EsoDoom.AotBlocks[0x20ea4] = function(S)
        -- 0x00020ea4 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00020ea8 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00020eac ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020eb0 JAL
        S.R1 = 0x20eb4
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x20ea4] = 4

EsoDoom.AotBlocks[0x20eb4] = function(S)
        -- 0x00020eb4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20cdc else S.pc = 0x20eb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20eb4] = 1

EsoDoom.AotBlocks[0x20eb8] = function(S)
        -- 0x00020eb8 ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00020ebc BNE
        if S.R9 ~= S.R15 then S.pc = 0x21174 else S.pc = 0x20ec0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20eb8] = 2

EsoDoom.AotBlocks[0x20ec0] = function(S)
        -- 0x00020ec0 ADDI
        S.R15 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00020ec4 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00020ec8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020ecc JAL
        S.R1 = 0x20ed0
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x20ec0] = 4

EsoDoom.AotBlocks[0x20ed0] = function(S)
        -- 0x00020ed0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20cdc else S.pc = 0x20ed4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20ed0] = 1

EsoDoom.AotBlocks[0x20ed4] = function(S)
        -- 0x00020ed4 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00020ed8 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00020edc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020ee0 JAL
        S.R1 = 0x20ee4
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x20ed4] = 4

EsoDoom.AotBlocks[0x20ee4] = function(S)
        -- 0x00020ee4 BEQ
        if S.R10 == S.R0 then S.pc = 0x20f9c else S.pc = 0x20ee8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20ee4] = 1

EsoDoom.AotBlocks[0x20ee8] = function(S)
        -- 0x00020ee8 JAL
        S.pc = 0x20cdc
        return
end
EsoDoom.AotBlockInsnCounts[0x20ee8] = 1

EsoDoom.AotBlocks[0x20eec] = function(S)
        -- 0x00020eec SUB
        S.R14 = BitAnd((S.R0 - S.R14), 0xFFFFFFFF)
        -- 0x00020ef0 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x20d74 else S.pc = 0x20ef4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20eec] = 2

EsoDoom.AotBlocks[0x20ef4] = function(S)
        -- 0x00020ef4 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x00020ef8 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x20d78 else S.pc = 0x20efc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20ef4] = 2

EsoDoom.AotBlocks[0x20efc] = function(S)
        -- 0x00020efc JAL
        S.pc = 0x20e48
        return
end
EsoDoom.AotBlockInsnCounts[0x20efc] = 1

EsoDoom.AotBlocks[0x20f00] = function(S)
        -- 0x00020f00 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00020f04 BNE
        if S.R9 ~= S.R15 then S.pc = 0x20ca0 else S.pc = 0x20f08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20f00] = 2

EsoDoom.AotBlocks[0x20f08] = function(S)
        -- 0x00020f08 JAL
        S.R1 = 0x20f0c
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x20f08] = 1

EsoDoom.AotBlocks[0x20f0c] = function(S)
        -- 0x00020f0c ANDI
        S.R15 = EsoDoom.BitAnd(S.R10, 0x1)
        -- 0x00020f10 BNE
        if S.R15 ~= S.R0 then S.pc = 0x20db0 else S.pc = 0x20f14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20f0c] = 2

EsoDoom.AotBlocks[0x20f14] = function(S)
        -- 0x00020f14 ADDI
        S.R9 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00020f18 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00020f1c SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00020f20 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020f24 JAL
        S.R1 = 0x20f28
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x20f14] = 5

EsoDoom.AotBlocks[0x20f18] = function(S)
        -- 0x00020f18 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00020f1c SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00020f20 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020f24 JAL
        S.R1 = 0x20f28
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x20f18] = 4

EsoDoom.AotBlocks[0x20f28] = function(S)
        -- 0x00020f28 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20cdc else S.pc = 0x20f2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x20f28] = 1

EsoDoom.AotBlocks[0x20f2c] = function(S)
        -- 0x00020f2c ADDI
        S.R15 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00020f30 BNE
        if S.R9 ~= S.R15 then S.pc = 0x210bc else S.pc = 0x20f34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20f2c] = 2

EsoDoom.AotBlocks[0x20f34] = function(S)
        -- 0x00020f34 ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00020f38 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00020f3c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020f40 JAL
        S.R1 = 0x20f44
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x20f34] = 4

EsoDoom.AotBlocks[0x20f44] = function(S)
        -- 0x00020f44 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20cdc else S.pc = 0x20f48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20f44] = 1

EsoDoom.AotBlocks[0x20f48] = function(S)
        -- 0x00020f48 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00020f4c SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00020f50 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020f54 JAL
        S.R1 = 0x20f58
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x20f48] = 4

EsoDoom.AotBlocks[0x20f58] = function(S)
        -- 0x00020f58 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20cdc else S.pc = 0x20f5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x20f58] = 1

EsoDoom.AotBlocks[0x20f5c] = function(S)
        -- 0x00020f5c ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00020f60 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00020f64 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020f68 JAL
        S.R1 = 0x20f6c
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x20f5c] = 4

EsoDoom.AotBlocks[0x20f6c] = function(S)
        -- 0x00020f6c BNE
        if S.R10 ~= S.R0 then S.pc = 0x20cdc else S.pc = 0x20f70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20f6c] = 1

EsoDoom.AotBlocks[0x20f70] = function(S)
        -- 0x00020f70 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00020f74 BNE
        if S.R9 ~= S.R15 then S.pc = 0x210fc else S.pc = 0x20f78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20f70] = 2

EsoDoom.AotBlocks[0x20f78] = function(S)
        -- 0x00020f78 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00020f7c SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00020f80 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020f84 JAL
        S.R1 = 0x20f88
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x20f78] = 4

EsoDoom.AotBlocks[0x20f80] = function(S)
        -- 0x00020f80 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020f84 JAL
        S.R1 = 0x20f88
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x20f80] = 2

EsoDoom.AotBlocks[0x20f88] = function(S)
        -- 0x00020f88 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20cdc else S.pc = 0x20f8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x20f88] = 1

EsoDoom.AotBlocks[0x20f8c] = function(S)
        -- 0x00020f8c SW
        S.mem[(S.R8 + (112))] = S.R0
        -- 0x00020f90 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020f94 JAL
        S.R1 = 0x20f98
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x20f8c] = 3

EsoDoom.AotBlocks[0x20f98] = function(S)
        -- 0x00020f98 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20cdc else S.pc = 0x20f9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x20f98] = 1

EsoDoom.AotBlocks[0x20f9c] = function(S)
        -- 0x00020f9c SW
        S.mem[(S.R8 + (112))] = S.R9
        -- 0x00020fa0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00020fa4 JAL
        S.R1 = 0x20fa8
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x20f9c] = 3

EsoDoom.AotBlocks[0x20fa8] = function(S)
        -- 0x00020fa8 BEQ
        if S.R10 == S.R0 then S.pc = 0x2108c else S.pc = 0x20fac end
        return
end
EsoDoom.AotBlockInsnCounts[0x20fa8] = 1

EsoDoom.AotBlocks[0x20fac] = function(S)
        -- 0x00020fac JAL
        S.pc = 0x20cdc
        return
end
EsoDoom.AotBlockInsnCounts[0x20fac] = 1

EsoDoom.AotBlocks[0x20fb0] = function(S)
        -- 0x00020fb0 LUI
        S.R10 = 0x69000
        -- 0x00020fb4 ADDI
        S.R10 = BitAnd((S.R10 + (716)), 0xFFFFFFFF)
        -- 0x00020fb8 JAL
        S.R1 = 0x20fbc
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x20fb0] = 3

EsoDoom.AotBlocks[0x20fbc] = function(S)
        -- 0x00020fbc LW
        S.R14 = S.mem[(S.R8 + (120))] or 0
        -- 0x00020fc0 JAL
        S.pc = 0x20bc4
        return
end
EsoDoom.AotBlockInsnCounts[0x20fbc] = 2

EsoDoom.AotBlocks[0x20fc4] = function(S)
        -- 0x00020fc4 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00020fc8 BEQ
        if S.R18 == S.R15 then S.pc = 0x20c88 else S.pc = 0x20fcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x20fc4] = 2

EsoDoom.AotBlocks[0x20fcc] = function(S)
        -- 0x00020fcc BNE
        if S.R18 ~= S.R19 then S.pc = 0x20c88 else S.pc = 0x20fd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20fcc] = 1

EsoDoom.AotBlocks[0x20fd0] = function(S)
        -- 0x00020fd0 BNE
        if S.R9 ~= S.R15 then S.pc = 0x20ca0 else S.pc = 0x20fd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20fd0] = 1

EsoDoom.AotBlocks[0x20fd4] = function(S)
        -- 0x00020fd4 JAL
        S.pc = 0x20da0
        return
end
EsoDoom.AotBlockInsnCounts[0x20fd4] = 1

EsoDoom.AotBlocks[0x20fd8] = function(S)
        -- 0x00020fd8 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00020fdc SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00020fe0 JAL
        S.R1 = 0x20fe4
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x20fd8] = 3

EsoDoom.AotBlocks[0x20fe4] = function(S)
        -- 0x00020fe4 ADDI
        S.R13 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x00020fe8 BGE
        do local a = S.R13; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2100c else S.pc = 0x20fec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x20fe4] = 2

EsoDoom.AotBlocks[0x20fec] = function(S)
        -- 0x00020fec ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00020ff0 BNE
        if S.R18 ~= S.R15 then S.pc = 0x20c98 else S.pc = 0x20ff4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20fec] = 2

EsoDoom.AotBlocks[0x20ff4] = function(S)
        -- 0x00020ff4 BNE
        if S.R9 ~= S.R18 then S.pc = 0x20ca0 else S.pc = 0x20ff8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20ff4] = 1

EsoDoom.AotBlocks[0x20ff8] = function(S)
        -- 0x00020ff8 JAL
        S.R1 = 0x20ffc
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x20ff8] = 1

EsoDoom.AotBlocks[0x20ffc] = function(S)
        -- 0x00020ffc ANDI
        S.R15 = EsoDoom.BitAnd(S.R10, 0x1)
        -- 0x00021000 BEQ
        if S.R15 == S.R0 then S.pc = 0x20f14 else S.pc = 0x21004 end
        return
end
EsoDoom.AotBlockInsnCounts[0x20ffc] = 2

EsoDoom.AotBlocks[0x21004] = function(S)
        -- 0x00021004 ADDI
        S.R9 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00021008 JAL
        S.pc = 0x20e64
        return
end
EsoDoom.AotBlockInsnCounts[0x21004] = 2

EsoDoom.AotBlocks[0x2100c] = function(S)
        -- 0x0002100c ADDI
        S.R20 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00021010 BEQ
        if S.R18 == S.R20 then S.pc = 0x20f00 else S.pc = 0x21014 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2100c] = 2

EsoDoom.AotBlocks[0x21014] = function(S)
        -- 0x00021014 ADDI
        S.R19 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00021018 JAL
        S.pc = 0x20d88
        return
end
EsoDoom.AotBlockInsnCounts[0x21014] = 2

EsoDoom.AotBlocks[0x2101c] = function(S)
        -- 0x0002101c ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00021020 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00021024 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021028 JAL
        S.R1 = 0x2102c
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x2101c] = 4

EsoDoom.AotBlocks[0x2102c] = function(S)
        -- 0x0002102c BNE
        if S.R10 ~= S.R0 then S.pc = 0x20cdc else S.pc = 0x21030 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2102c] = 1

EsoDoom.AotBlocks[0x21030] = function(S)
        -- 0x00021030 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00021034 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00021038 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002103c JAL
        S.R1 = 0x21040
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x21030] = 4

EsoDoom.AotBlocks[0x21040] = function(S)
        -- 0x00021040 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20cdc else S.pc = 0x21044 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21040] = 1

EsoDoom.AotBlocks[0x21044] = function(S)
        -- 0x00021044 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00021048 BNE
        if S.R9 ~= S.R15 then S.pc = 0x20f5c else S.pc = 0x2104c end
        return
end
EsoDoom.AotBlockInsnCounts[0x21044] = 2

EsoDoom.AotBlocks[0x2104c] = function(S)
        -- 0x0002104c ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00021050 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00021054 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021058 JAL
        S.R1 = 0x2105c
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x2104c] = 4

EsoDoom.AotBlocks[0x2105c] = function(S)
        -- 0x0002105c BNE
        if S.R10 ~= S.R0 then S.pc = 0x20cdc else S.pc = 0x21060 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2105c] = 1

EsoDoom.AotBlocks[0x21060] = function(S)
        -- 0x00021060 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00021064 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00021068 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002106c JAL
        S.R1 = 0x21070
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x21060] = 4

EsoDoom.AotBlocks[0x21070] = function(S)
        -- 0x00021070 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20cdc else S.pc = 0x21074 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21070] = 1

EsoDoom.AotBlocks[0x21074] = function(S)
        -- 0x00021074 SW
        S.mem[(S.R8 + (112))] = S.R0
        -- 0x00021078 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002107c JAL
        S.R1 = 0x21080
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x21074] = 3

EsoDoom.AotBlocks[0x21080] = function(S)
        -- 0x00021080 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20cdc else S.pc = 0x21084 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21080] = 1

EsoDoom.AotBlocks[0x21084] = function(S)
        -- 0x00021084 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00021088 BNE
        if S.R18 ~= S.R15 then S.pc = 0x20f9c else S.pc = 0x2108c end
        return
end
EsoDoom.AotBlockInsnCounts[0x21084] = 2

EsoDoom.AotBlocks[0x2108c] = function(S)
        -- 0x0002108c ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00021090 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00021094 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00021098 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002109c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x000210a0 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x000210a4 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x000210a8 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x000210ac ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x000210b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2108c] = 10

EsoDoom.AotBlocks[0x210b4] = function(S)
        -- 0x000210b4 ADDI
        S.R19 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000210b8 JAL
        S.pc = 0x20c80
        return
end
EsoDoom.AotBlockInsnCounts[0x210b4] = 2

EsoDoom.AotBlocks[0x210bc] = function(S)
        -- 0x000210bc SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x000210c0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000210c4 JAL
        S.R1 = 0x210c8
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x210bc] = 3

EsoDoom.AotBlocks[0x210c8] = function(S)
        -- 0x000210c8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20cdc else S.pc = 0x210cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x210c8] = 1

EsoDoom.AotBlocks[0x210cc] = function(S)
        -- 0x000210cc ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000210d0 BNE
        if S.R9 ~= S.R15 then S.pc = 0x211b0 else S.pc = 0x210d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x210cc] = 2

EsoDoom.AotBlocks[0x210d4] = function(S)
        -- 0x000210d4 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000210d8 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x000210dc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000210e0 JAL
        S.R1 = 0x210e4
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x210d4] = 4

EsoDoom.AotBlocks[0x210e4] = function(S)
        -- 0x000210e4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20cdc else S.pc = 0x210e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x210e4] = 1

EsoDoom.AotBlocks[0x210e8] = function(S)
        -- 0x000210e8 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000210ec SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x000210f0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000210f4 JAL
        S.R1 = 0x210f8
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x210e8] = 4

EsoDoom.AotBlocks[0x210f8] = function(S)
        -- 0x000210f8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20cdc else S.pc = 0x210fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x210f8] = 1

EsoDoom.AotBlocks[0x210fc] = function(S)
        -- 0x000210fc ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00021100 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00021104 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021108 JAL
        S.R1 = 0x2110c
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x210fc] = 4

EsoDoom.AotBlocks[0x2110c] = function(S)
        -- 0x0002110c BNE
        if S.R10 ~= S.R0 then S.pc = 0x20cdc else S.pc = 0x21110 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2110c] = 1

EsoDoom.AotBlocks[0x21110] = function(S)
        -- 0x00021110 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00021114 BEQ
        if S.R9 == S.R15 then S.pc = 0x20f8c else S.pc = 0x21118 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21110] = 2

EsoDoom.AotBlocks[0x21118] = function(S)
        -- 0x00021118 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002111c SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00021120 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021124 JAL
        S.R1 = 0x21128
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x21118] = 4

EsoDoom.AotBlocks[0x21128] = function(S)
        -- 0x00021128 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20cdc else S.pc = 0x2112c end
        return
end
EsoDoom.AotBlockInsnCounts[0x21128] = 1

EsoDoom.AotBlocks[0x2112c] = function(S)
        -- 0x0002112c BEQ
        if S.R9 == S.R0 then S.pc = 0x20f9c else S.pc = 0x21130 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2112c] = 1

EsoDoom.AotBlocks[0x21130] = function(S)
        -- 0x00021130 JAL
        S.pc = 0x21074
        return
end
EsoDoom.AotBlockInsnCounts[0x21130] = 1

EsoDoom.AotBlocks[0x21134] = function(S)
        -- 0x00021134 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00021138 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002113c JAL
        S.R1 = 0x21140
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x21134] = 3

EsoDoom.AotBlocks[0x21140] = function(S)
        -- 0x00021140 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20cdc else S.pc = 0x21144 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21140] = 1

EsoDoom.AotBlocks[0x21144] = function(S)
        -- 0x00021144 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00021148 BNE
        if S.R9 ~= S.R15 then S.pc = 0x211f4 else S.pc = 0x2114c end
        return
end
EsoDoom.AotBlockInsnCounts[0x21144] = 2

EsoDoom.AotBlocks[0x2114c] = function(S)
        -- 0x0002114c ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00021150 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00021154 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021158 JAL
        S.R1 = 0x2115c
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x2114c] = 4

EsoDoom.AotBlocks[0x2115c] = function(S)
        -- 0x0002115c BNE
        if S.R10 ~= S.R0 then S.pc = 0x20cdc else S.pc = 0x21160 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2115c] = 1

EsoDoom.AotBlocks[0x21160] = function(S)
        -- 0x00021160 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00021164 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00021168 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002116c JAL
        S.R1 = 0x21170
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x21160] = 4

EsoDoom.AotBlocks[0x21170] = function(S)
        -- 0x00021170 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20cdc else S.pc = 0x21174 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21170] = 1

EsoDoom.AotBlocks[0x21174] = function(S)
        -- 0x00021174 ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00021178 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x0002117c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021180 JAL
        S.R1 = 0x21184
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x21174] = 4

EsoDoom.AotBlocks[0x21184] = function(S)
        -- 0x00021184 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20cdc else S.pc = 0x21188 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21184] = 1

EsoDoom.AotBlocks[0x21188] = function(S)
        -- 0x00021188 ADDI
        S.R15 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0002118c BEQ
        if S.R9 == S.R15 then S.pc = 0x20ed4 else S.pc = 0x21190 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21188] = 2

EsoDoom.AotBlocks[0x21190] = function(S)
        -- 0x00021190 ADDI
        S.R15 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00021194 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00021198 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002119c JAL
        S.R1 = 0x211a0
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x21190] = 4

EsoDoom.AotBlocks[0x211a0] = function(S)
        -- 0x000211a0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20cdc else S.pc = 0x211a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x211a0] = 1

EsoDoom.AotBlocks[0x211a4] = function(S)
        -- 0x000211a4 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000211a8 BEQ
        if S.R9 == S.R15 then S.pc = 0x20f9c else S.pc = 0x211ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x211a4] = 2

EsoDoom.AotBlocks[0x211ac] = function(S)
        -- 0x000211ac JAL
        S.pc = 0x20e20
        return
end
EsoDoom.AotBlockInsnCounts[0x211ac] = 1

EsoDoom.AotBlocks[0x211b0] = function(S)
        -- 0x000211b0 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x000211b4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000211b8 JAL
        S.R1 = 0x211bc
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x211b0] = 3

EsoDoom.AotBlocks[0x211bc] = function(S)
        -- 0x000211bc BNE
        if S.R10 ~= S.R0 then S.pc = 0x20cdc else S.pc = 0x211c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x211bc] = 1

EsoDoom.AotBlocks[0x211c0] = function(S)
        -- 0x000211c0 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000211c4 BNE
        if S.R9 ~= S.R15 then S.pc = 0x21030 else S.pc = 0x211c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x211c0] = 2

EsoDoom.AotBlocks[0x211c8] = function(S)
        -- 0x000211c8 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000211cc SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x000211d0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000211d4 JAL
        S.R1 = 0x211d8
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x211c8] = 4

EsoDoom.AotBlocks[0x211d8] = function(S)
        -- 0x000211d8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20cdc else S.pc = 0x211dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x211d8] = 1

EsoDoom.AotBlocks[0x211dc] = function(S)
        -- 0x000211dc ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000211e0 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x000211e4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000211e8 JAL
        S.R1 = 0x211ec
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x211dc] = 4

EsoDoom.AotBlocks[0x211ec] = function(S)
        -- 0x000211ec BEQ
        if S.R10 == S.R0 then S.pc = 0x21118 else S.pc = 0x211f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x211ec] = 1

EsoDoom.AotBlocks[0x211f0] = function(S)
        -- 0x000211f0 JAL
        S.pc = 0x20cdc
        return
end
EsoDoom.AotBlockInsnCounts[0x211f0] = 1

EsoDoom.AotBlocks[0x211f4] = function(S)
        -- 0x000211f4 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x000211f8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000211fc JAL
        S.R1 = 0x21200
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x211f4] = 3

EsoDoom.AotBlocks[0x21200] = function(S)
        -- 0x00021200 BNE
        if S.R10 ~= S.R0 then S.pc = 0x20cdc else S.pc = 0x21204 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21200] = 1

EsoDoom.AotBlocks[0x21204] = function(S)
        -- 0x00021204 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00021208 BNE
        if S.R9 ~= S.R15 then S.pc = 0x20ddc else S.pc = 0x2120c end
        return
end
EsoDoom.AotBlockInsnCounts[0x21204] = 2

EsoDoom.AotBlocks[0x2120c] = function(S)
        -- 0x0002120c ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00021210 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00021214 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021218 JAL
        S.R1 = 0x2121c
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x2120c] = 4

EsoDoom.AotBlocks[0x2121c] = function(S)
        -- 0x0002121c BNE
        if S.R10 ~= S.R0 then S.pc = 0x20cdc else S.pc = 0x21220 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2121c] = 1

EsoDoom.AotBlocks[0x21220] = function(S)
        -- 0x00021220 ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00021224 SW
        S.mem[(S.R8 + (112))] = S.R15
        -- 0x00021228 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002122c JAL
        S.R1 = 0x21230
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x21220] = 4

EsoDoom.AotBlocks[0x21230] = function(S)
        -- 0x00021230 BEQ
        if S.R10 == S.R0 then S.pc = 0x21190 else S.pc = 0x21234 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21230] = 1

EsoDoom.AotBlocks[0x21234] = function(S)
        -- 0x00021234 JAL
        S.pc = 0x20cdc
        return
end
EsoDoom.AotBlockInsnCounts[0x21234] = 1

EsoDoom.AotBlocks[0x21238] = function(S)
        -- 0x00021238 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x0002123c SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x00021240 LW
        S.R8 = S.mem[(S.R10 + (136))] or 0
        -- 0x00021244 SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x00021248 SW
        S.mem[(S.R2 + (16))] = S.R26
        -- 0x0002124c ADDI
        S.R22 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x00021250 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x00021254 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x00021258 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x0002125c SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x00021260 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x00021264 SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x00021268 SW
        S.mem[(S.R2 + (12))] = S.R27
        -- 0x0002126c ADDI
        S.R26 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021270 ANDI
        S.R22 = EsoDoom.BitAnd(S.R22, 0x3)
        -- 0x00021274 BNE
        if S.R11 ~= S.R0 then S.pc = 0x213e0 else S.pc = 0x21278 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21238] = 16

EsoDoom.AotBlocks[0x21278] = function(S)
        -- 0x00021278 SW
        S.mem[(S.R2 + (24))] = S.R24
        -- 0x0002127c SW
        S.mem[(S.R2 + (20))] = S.R25
        -- 0x00021280 LUI
        S.R20 = 0x498000
        -- 0x00021284 LUI
        S.R19 = 0x498000
        -- 0x00021288 LUI
        S.R25 = 0xc0000000
        -- 0x0002128c LUI
        S.R24 = 0x80000000
        -- 0x00021290 SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x00021294 ADDI
        S.R20 = BitAnd((S.R20 + (980)), 0xFFFFFFFF)
        -- 0x00021298 ADDI
        S.R19 = BitAnd((S.R19 + (-172)), 0xFFFFFFFF)
        -- 0x0002129c ADDI
        S.R25 = BitAnd((S.R25 + (-1)), 0xFFFFFFFF)
        -- 0x000212a0 ADDI
        S.R24 = BitAnd((S.R24 + (-2)), 0xFFFFFFFF)
        -- 0x000212a4 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000212a8 ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000212ac ADDI
        S.R23 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000212b0 SLLI
        S.R15 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x000212b4 ADD
        S.R15 = BitAnd((S.R20 + S.R15), 0xFFFFFFFF)
        -- 0x000212b8 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000212bc BEQ
        if S.R15 == S.R0 then S.pc = 0x213a0 else S.pc = 0x212c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21278] = 18

EsoDoom.AotBlocks[0x212b0] = function(S)
        -- 0x000212b0 SLLI
        S.R15 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x000212b4 ADD
        S.R15 = BitAnd((S.R20 + S.R15), 0xFFFFFFFF)
        -- 0x000212b8 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000212bc BEQ
        if S.R15 == S.R0 then S.pc = 0x213a0 else S.pc = 0x212c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x212b0] = 4

EsoDoom.AotBlocks[0x212c0] = function(S)
        -- 0x000212c0 BEQ
        if S.R13 == S.R23 then S.pc = 0x213cc else S.pc = 0x212c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x212c0] = 1

EsoDoom.AotBlocks[0x212c4] = function(S)
        -- 0x000212c4 BEQ
        if S.R22 == S.R8 then S.pc = 0x213cc else S.pc = 0x212c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x212c4] = 1

EsoDoom.AotBlocks[0x212c8] = function(S)
        -- 0x000212c8 SLLI
        S.R18 = BitAnd((S.R8 * 8), 0xFFFFFFFF)
        -- 0x000212cc ADD
        S.R9 = BitAnd((S.R18 + S.R8), 0xFFFFFFFF)
        -- 0x000212d0 SLLI
        S.R9 = BitAnd((S.R9 * 32), 0xFFFFFFFF)
        -- 0x000212d4 ADD
        S.R9 = BitAnd((S.R19 + S.R9), 0xFFFFFFFF)
        -- 0x000212d8 LW
        S.R15 = S.mem[(S.R9 + (40))] or 0
        -- 0x000212dc ADDI
        S.R27 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000212e0 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x21398 else S.pc = 0x212e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x212c8] = 7

EsoDoom.AotBlocks[0x212e4] = function(S)
        -- 0x000212e4 LW
        S.R11 = S.mem[(S.R9 + (0))] or 0
        -- 0x000212e8 ADDI
        S.R10 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x000212ec JAL
        S.R1 = 0x212f0
        S.pc = 0x3560c
        return
end
EsoDoom.AotBlockInsnCounts[0x212e4] = 3

EsoDoom.AotBlocks[0x212f0] = function(S)
        -- 0x000212f0 BEQ
        if S.R10 == S.R0 then S.pc = 0x213b0 else S.pc = 0x212f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x212f0] = 1

EsoDoom.AotBlocks[0x212f4] = function(S)
        -- 0x000212f4 LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x000212f8 LW
        S.R11 = S.mem[(S.R26 + (16))] or 0
        -- 0x000212fc LW
        S.R10 = S.mem[(S.R26 + (12))] or 0
        -- 0x00021300 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00021304 LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x00021308 JAL
        S.R1 = 0x2130c
        S.pc = 0x3c1a4
        return
end
EsoDoom.AotBlockInsnCounts[0x212f4] = 6

EsoDoom.AotBlocks[0x2130c] = function(S)
        -- 0x0002130c LW
        S.R15 = S.mem[(S.R26 + (32))] or 0
        -- 0x00021310 SUB
        S.R15 = BitAnd((S.R25 - S.R15), 0xFFFFFFFF)
        -- 0x00021314 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00021318 BLTU
        if S.R24 < S.R15 then S.pc = 0x21344 else S.pc = 0x2131c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2130c] = 4

EsoDoom.AotBlocks[0x2131c] = function(S)
        -- 0x0002131c LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x00021320 LW
        S.R12 = S.mem[(S.R26 + (16))] or 0
        -- 0x00021324 LW
        S.R13 = S.mem[(S.R26 + (12))] or 0
        -- 0x00021328 LW
        S.R11 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002132c LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x00021330 SUB
        S.R11 = BitAnd((S.R11 - S.R12), 0xFFFFFFFF)
        -- 0x00021334 SUB
        S.R10 = BitAnd((S.R10 - S.R13), 0xFFFFFFFF)
        -- 0x00021338 JAL
        S.R1 = 0x2133c
        S.pc = 0x28624
        return
end
EsoDoom.AotBlockInsnCounts[0x2131c] = 8

EsoDoom.AotBlocks[0x2133c] = function(S)
        -- 0x0002133c LUI
        S.R15 = 0x400000
        -- 0x00021340 BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x213b0 else S.pc = 0x21344 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2133c] = 2

EsoDoom.AotBlocks[0x21344] = function(S)
        -- 0x00021344 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00021348 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002134c LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x00021350 ADD
        S.R18 = BitAnd((S.R18 + S.R8), 0xFFFFFFFF)
        -- 0x00021354 SLLI
        S.R18 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00021358 ADD
        S.R27 = BitAnd((S.R27 + S.R18), 0xFFFFFFFF)
        -- 0x0002135c LW
        S.R15 = S.mem[(S.R27 + (0))] or 0
        -- 0x00021360 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00021364 SW
        S.mem[(S.R26 + (120))] = S.R15
        -- 0x00021368 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0002136c LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00021370 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00021374 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00021378 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002137c LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00021380 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00021384 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00021388 LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002138c LW
        S.R27 = S.mem[(S.R2 + (12))] or 0
        -- 0x00021390 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00021394 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21344] = 21

EsoDoom.AotBlocks[0x21350] = function(S)
        -- 0x00021350 ADD
        S.R18 = BitAnd((S.R18 + S.R8), 0xFFFFFFFF)
        -- 0x00021354 SLLI
        S.R18 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00021358 ADD
        S.R27 = BitAnd((S.R27 + S.R18), 0xFFFFFFFF)
        -- 0x0002135c LW
        S.R15 = S.mem[(S.R27 + (0))] or 0
        -- 0x00021360 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00021364 SW
        S.mem[(S.R26 + (120))] = S.R15
        -- 0x00021368 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0002136c LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00021370 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00021374 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00021378 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002137c LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00021380 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00021384 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00021388 LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002138c LW
        S.R27 = S.mem[(S.R2 + (12))] or 0
        -- 0x00021390 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00021394 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21350] = 18

EsoDoom.AotBlocks[0x21368] = function(S)
        -- 0x00021368 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0002136c LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00021370 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00021374 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00021378 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002137c LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00021380 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00021384 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00021388 LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002138c LW
        S.R27 = S.mem[(S.R2 + (12))] or 0
        -- 0x00021390 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00021394 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21368] = 12

EsoDoom.AotBlocks[0x21398] = function(S)
        -- 0x00021398 ADDI
        S.R13 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0002139c ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x000213a0 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x000213a4 ANDI
        S.R8 = EsoDoom.BitAnd(S.R8, 0x3)
        -- 0x000213a8 SW
        S.mem[(S.R26 + (136))] = S.R8
        -- 0x000213ac JAL
        S.pc = 0x212b0
        return
end
EsoDoom.AotBlockInsnCounts[0x21398] = 6

EsoDoom.AotBlocks[0x213a0] = function(S)
        -- 0x000213a0 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x000213a4 ANDI
        S.R8 = EsoDoom.BitAnd(S.R8, 0x3)
        -- 0x000213a8 SW
        S.mem[(S.R26 + (136))] = S.R8
        -- 0x000213ac JAL
        S.pc = 0x212b0
        return
end
EsoDoom.AotBlockInsnCounts[0x213a0] = 4

EsoDoom.AotBlocks[0x213b0] = function(S)
        -- 0x000213b0 LW
        S.R8 = S.mem[(S.R26 + (136))] or 0
        -- 0x000213b4 ADDI
        S.R13 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000213b8 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x000213bc ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x000213c0 ANDI
        S.R8 = EsoDoom.BitAnd(S.R8, 0x3)
        -- 0x000213c4 SW
        S.mem[(S.R26 + (136))] = S.R8
        -- 0x000213c8 JAL
        S.pc = 0x212b0
        return
end
EsoDoom.AotBlockInsnCounts[0x213b0] = 7

EsoDoom.AotBlocks[0x213cc] = function(S)
        -- 0x000213cc LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x000213d0 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x000213d4 LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x000213d8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000213dc JAL
        S.pc = 0x21368
        return
end
EsoDoom.AotBlockInsnCounts[0x213cc] = 5

EsoDoom.AotBlocks[0x213d8] = function(S)
        -- 0x000213d8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000213dc JAL
        S.pc = 0x21368
        return
end
EsoDoom.AotBlockInsnCounts[0x213d8] = 2

EsoDoom.AotBlocks[0x213e0] = function(S)
        -- 0x000213e0 LUI
        S.R20 = 0x498000
        -- 0x000213e4 LUI
        S.R9 = 0x498000
        -- 0x000213e8 ADDI
        S.R20 = BitAnd((S.R20 + (980)), 0xFFFFFFFF)
        -- 0x000213ec ADDI
        S.R9 = BitAnd((S.R9 + (-172)), 0xFFFFFFFF)
        -- 0x000213f0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000213f4 ADDI
        S.R19 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000213f8 ADDI
        S.R21 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000213fc SLLI
        S.R13 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x00021400 ADD
        S.R13 = BitAnd((S.R20 + S.R13), 0xFFFFFFFF)
        -- 0x00021404 SLLI
        S.R18 = BitAnd((S.R8 * 8), 0xFFFFFFFF)
        -- 0x00021408 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x0002140c ADD
        S.R15 = BitAnd((S.R18 + S.R8), 0xFFFFFFFF)
        -- 0x00021410 SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00021414 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00021418 ADDI
        S.R27 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002141c BEQ
        if S.R13 == S.R0 then S.pc = 0x21450 else S.pc = 0x21420 end
        return
end
EsoDoom.AotBlockInsnCounts[0x213e0] = 16

EsoDoom.AotBlocks[0x213fc] = function(S)
        -- 0x000213fc SLLI
        S.R13 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x00021400 ADD
        S.R13 = BitAnd((S.R20 + S.R13), 0xFFFFFFFF)
        -- 0x00021404 SLLI
        S.R18 = BitAnd((S.R8 * 8), 0xFFFFFFFF)
        -- 0x00021408 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x0002140c ADD
        S.R15 = BitAnd((S.R18 + S.R8), 0xFFFFFFFF)
        -- 0x00021410 SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00021414 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00021418 ADDI
        S.R27 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002141c BEQ
        if S.R13 == S.R0 then S.pc = 0x21450 else S.pc = 0x21420 end
        return
end
EsoDoom.AotBlockInsnCounts[0x213fc] = 9

EsoDoom.AotBlocks[0x21420] = function(S)
        -- 0x00021420 ADDI
        S.R10 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00021424 BEQ
        if S.R12 == S.R21 then S.pc = 0x213d8 else S.pc = 0x21428 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21420] = 2

EsoDoom.AotBlocks[0x21428] = function(S)
        -- 0x00021428 BEQ
        if S.R8 == S.R22 then S.pc = 0x213d8 else S.pc = 0x2142c end
        return
end
EsoDoom.AotBlockInsnCounts[0x21428] = 1

EsoDoom.AotBlocks[0x2142c] = function(S)
        -- 0x0002142c LW
        S.R13 = S.mem[(S.R15 + (40))] or 0
        -- 0x00021430 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00021434 BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x21460 else S.pc = 0x21438 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2142c] = 3

EsoDoom.AotBlocks[0x21438] = function(S)
        -- 0x00021438 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002143c JAL
        S.R1 = 0x21440
        S.pc = 0x3560c
        return
end
EsoDoom.AotBlockInsnCounts[0x21438] = 2

EsoDoom.AotBlocks[0x21440] = function(S)
        -- 0x00021440 BNE
        if S.R10 ~= S.R0 then S.pc = 0x21350 else S.pc = 0x21444 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21440] = 1

EsoDoom.AotBlocks[0x21444] = function(S)
        -- 0x00021444 LW
        S.R8 = S.mem[(S.R26 + (136))] or 0
        -- 0x00021448 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0002144c ADDI
        S.R19 = BitAnd((S.R19 + (1)), 0xFFFFFFFF)
        -- 0x00021450 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00021454 ANDI
        S.R8 = EsoDoom.BitAnd(S.R8, 0x3)
        -- 0x00021458 SW
        S.mem[(S.R26 + (136))] = S.R8
        -- 0x0002145c JAL
        S.pc = 0x213fc
        return
end
EsoDoom.AotBlockInsnCounts[0x21444] = 7

EsoDoom.AotBlocks[0x21450] = function(S)
        -- 0x00021450 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00021454 ANDI
        S.R8 = EsoDoom.BitAnd(S.R8, 0x3)
        -- 0x00021458 SW
        S.mem[(S.R26 + (136))] = S.R8
        -- 0x0002145c JAL
        S.pc = 0x213fc
        return
end
EsoDoom.AotBlockInsnCounts[0x21450] = 4

EsoDoom.AotBlocks[0x21460] = function(S)
        -- 0x00021460 ADDI
        S.R19 = BitAnd((S.R19 + (1)), 0xFFFFFFFF)
        -- 0x00021464 JAL
        S.pc = 0x21450
        return
end
EsoDoom.AotBlockInsnCounts[0x21460] = 2

EsoDoom.AotBlocks[0x21468] = function(S)
        -- 0x00021468 LW
        S.R14 = S.mem[(S.R10 + (104))] or 0
        -- 0x0002146c LUI
        S.R13 = 0x49a000
        -- 0x00021470 ADDI
        S.R13 = BitAnd((S.R13 + (1528)), 0xFFFFFFFF)
        -- 0x00021474 LW
        S.R15 = S.mem[(S.R13 + (4))] or 0
        -- 0x00021478 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xfffffffd)
        -- 0x0002147c SW
        S.mem[(S.R10 + (104))] = S.R14
        -- 0x00021480 BEQ
        if S.R15 == S.R13 then S.pc = 0x214bc else S.pc = 0x21484 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21468] = 7

EsoDoom.AotBlocks[0x21484] = function(S)
        -- 0x00021484 LUI
        S.R12 = 0x2b000
        -- 0x00021488 ADDI
        S.R12 = BitAnd((S.R12 + (-1920)), 0xFFFFFFFF)
        -- 0x0002148c JAL
        S.pc = 0x21498
        return
end
EsoDoom.AotBlockInsnCounts[0x21484] = 3

EsoDoom.AotBlocks[0x21490] = function(S)
        -- 0x00021490 LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x00021494 BEQ
        if S.R15 == S.R13 then S.pc = 0x214bc else S.pc = 0x21498 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21490] = 2

EsoDoom.AotBlocks[0x21498] = function(S)
        -- 0x00021498 LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002149c BNE
        if S.R14 ~= S.R12 then S.pc = 0x21490 else S.pc = 0x214a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21498] = 2

EsoDoom.AotBlocks[0x214a0] = function(S)
        -- 0x000214a0 BEQ
        if S.R10 == S.R15 then S.pc = 0x21490 else S.pc = 0x214a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x214a0] = 1

EsoDoom.AotBlocks[0x214a4] = function(S)
        -- 0x000214a4 LW
        S.R11 = S.mem[(S.R15 + (88))] or 0
        -- 0x000214a8 LW
        S.R14 = S.mem[(S.R10 + (88))] or 0
        -- 0x000214ac BNE
        if S.R11 ~= S.R14 then S.pc = 0x21490 else S.pc = 0x214b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x214a4] = 3

EsoDoom.AotBlocks[0x214b0] = function(S)
        -- 0x000214b0 LW
        S.R14 = S.mem[(S.R15 + (108))] or 0
        -- 0x000214b4 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x21490 else S.pc = 0x214b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x214b0] = 2

EsoDoom.AotBlocks[0x214b8] = function(S)
        -- 0x000214b8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x214b8] = 1

EsoDoom.AotBlocks[0x214bc] = function(S)
        -- 0x000214bc ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x000214c0 ADDI
        S.R15 = BitAnd((S.R0 + (666)), 0xFFFFFFFF)
        -- 0x000214c4 ADDI
        S.R10 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x000214c8 ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000214cc SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x000214d0 SH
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
        -- 0x000214d4 JAL
        S.R1 = 0x214d8
        S.pc = 0x1fc34
        return
end
EsoDoom.AotBlockInsnCounts[0x214bc] = 7

EsoDoom.AotBlocks[0x214d8] = function(S)
        -- 0x000214d8 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x000214dc ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x000214e0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x214d8] = 3

EsoDoom.AotBlocks[0x214e4] = function(S)
        -- 0x000214e4 LW
        S.R15 = S.mem[(S.R10 + (52))] or 0
        -- 0x000214e8 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000214ec SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x000214f0 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000214f4 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000214f8 SW
        S.mem[(S.R10 + (128))] = S.R0
        -- 0x000214fc LW
        S.R11 = S.mem[(S.R15 + (24))] or 0
        -- 0x00021500 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021504 BEQ
        if S.R11 == S.R0 then S.pc = 0x2152c else S.pc = 0x21508 end
        return
end
EsoDoom.AotBlockInsnCounts[0x214e4] = 9

EsoDoom.AotBlocks[0x21508] = function(S)
        -- 0x00021508 LW
        S.R15 = S.mem[(S.R11 + (104))] or 0
        -- 0x0002150c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x00021510 BEQ
        if S.R15 == S.R0 then S.pc = 0x2152c else S.pc = 0x21514 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21508] = 3

EsoDoom.AotBlocks[0x21514] = function(S)
        -- 0x00021514 LW
        S.R15 = S.mem[(S.R10 + (104))] or 0
        -- 0x00021518 SW
        S.mem[(S.R10 + (120))] = S.R11
        -- 0x0002151c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x20)
        -- 0x00021520 BEQ
        if S.R15 == S.R0 then S.pc = 0x2153c else S.pc = 0x21524 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21514] = 4

EsoDoom.AotBlocks[0x21524] = function(S)
        -- 0x00021524 JAL
        S.R1 = 0x21528
        S.pc = 0x3560c
        return
end
EsoDoom.AotBlockInsnCounts[0x21524] = 1

EsoDoom.AotBlocks[0x21528] = function(S)
        -- 0x00021528 BNE
        if S.R10 ~= S.R0 then S.pc = 0x2153c else S.pc = 0x2152c end
        return
end
EsoDoom.AotBlockInsnCounts[0x21528] = 1

EsoDoom.AotBlocks[0x2152c] = function(S)
        -- 0x0002152c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00021530 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021534 JAL
        S.R1 = 0x21538
        S.pc = 0x21238
        return
end
EsoDoom.AotBlockInsnCounts[0x2152c] = 3

EsoDoom.AotBlocks[0x21538] = function(S)
        -- 0x00021538 BEQ
        if S.R10 == S.R0 then S.pc = 0x21570 else S.pc = 0x2153c end
        return
end
EsoDoom.AotBlockInsnCounts[0x21538] = 1

EsoDoom.AotBlocks[0x2153c] = function(S)
        -- 0x0002153c LW
        S.R14 = S.mem[(S.R8 + (92))] or 0
        -- 0x00021540 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00021544 LW
        S.R15 = S.mem[(S.R14 + (16))] or 0
        -- 0x00021548 ADDI
        S.R15 = BitAnd((S.R15 + (-36)), 0xFFFFFFFF)
        -- 0x0002154c BLTU
        if S.R13 < S.R15 then S.pc = 0x21558 else S.pc = 0x21550 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2153c] = 5

EsoDoom.AotBlocks[0x21550] = function(S)
        -- 0x00021550 JAL
        S.R1 = 0x21554
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x21550] = 1

EsoDoom.AotBlocks[0x21554] = function(S)
        -- 0x00021554 LW
        S.R14 = S.mem[(S.R8 + (92))] or 0
        -- 0x00021558 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002155c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00021560 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00021564 LW
        S.R11 = S.mem[(S.R14 + (12))] or 0
        -- 0x00021568 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002156c JAL
        S.pc = 0x29c90
        return
end
EsoDoom.AotBlockInsnCounts[0x21554] = 7

EsoDoom.AotBlocks[0x21558] = function(S)
        -- 0x00021558 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002155c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00021560 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00021564 LW
        S.R11 = S.mem[(S.R14 + (12))] or 0
        -- 0x00021568 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002156c JAL
        S.pc = 0x29c90
        return
end
EsoDoom.AotBlockInsnCounts[0x21558] = 6

EsoDoom.AotBlocks[0x21570] = function(S)
        -- 0x00021570 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00021574 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00021578 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002157c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21570] = 4

EsoDoom.AotBlocks[0x21580] = function(S)
        -- 0x00021580 LW
        S.R15 = S.mem[(S.R10 + (124))] or 0
        -- 0x00021584 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00021588 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0002158c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00021590 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021594 BEQ
        if S.R15 == S.R0 then S.pc = 0x215a0 else S.pc = 0x21598 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21580] = 6

EsoDoom.AotBlocks[0x21598] = function(S)
        -- 0x00021598 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0002159c SW
        S.mem[(S.R10 + (124))] = S.R15
        -- 0x000215a0 LW
        S.R13 = S.mem[(S.R8 + (128))] or 0
        -- 0x000215a4 LW
        S.R14 = S.mem[(S.R8 + (120))] or 0
        -- 0x000215a8 LW
        S.R15 = S.mem[(S.R8 + (112))] or 0
        -- 0x000215ac BEQ
        if S.R13 == S.R0 then S.pc = 0x216ac else S.pc = 0x215b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21598] = 6

EsoDoom.AotBlocks[0x215a0] = function(S)
        -- 0x000215a0 LW
        S.R13 = S.mem[(S.R8 + (128))] or 0
        -- 0x000215a4 LW
        S.R14 = S.mem[(S.R8 + (120))] or 0
        -- 0x000215a8 LW
        S.R15 = S.mem[(S.R8 + (112))] or 0
        -- 0x000215ac BEQ
        if S.R13 == S.R0 then S.pc = 0x216ac else S.pc = 0x215b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x215a0] = 4

EsoDoom.AotBlocks[0x215b0] = function(S)
        -- 0x000215b0 BEQ
        if S.R14 == S.R0 then S.pc = 0x217ac else S.pc = 0x215b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x215b0] = 1

EsoDoom.AotBlocks[0x215b4] = function(S)
        -- 0x000215b4 LW
        S.R12 = S.mem[(S.R14 + (108))] or 0
        -- 0x000215b8 BGE
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2181c else S.pc = 0x215bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x215b4] = 2

EsoDoom.AotBlocks[0x215bc] = function(S)
        -- 0x000215bc ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x000215c0 SW
        S.mem[(S.R8 + (128))] = S.R13
        -- 0x000215c4 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000215c8 BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x215f0 else S.pc = 0x215cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x215bc] = 4

EsoDoom.AotBlocks[0x215cc] = function(S)
        -- 0x000215cc LW
        S.R13 = S.mem[(S.R8 + (32))] or 0
        -- 0x000215d0 LUI
        S.R12 = 0xe0000000
        -- 0x000215d4 SLLI
        S.R15 = BitAnd((S.R15 * 536870912), 0xFFFFFFFF)
        -- 0x000215d8 AND
        S.R13 = EsoDoom.BitAnd(S.R13, S.R12)
        -- 0x000215dc SUB
        S.R15 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x000215e0 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2177c else S.pc = 0x215e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x215cc] = 6

EsoDoom.AotBlocks[0x215e4] = function(S)
        -- 0x000215e4 ADD
        S.R13 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x000215e8 SW
        S.mem[(S.R8 + (32))] = S.R13
        -- 0x000215ec BEQ
        if S.R14 == S.R0 then S.pc = 0x215fc else S.pc = 0x215f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x215e4] = 3

EsoDoom.AotBlocks[0x215ec] = function(S)
        -- 0x000215ec BEQ
        if S.R14 == S.R0 then S.pc = 0x215fc else S.pc = 0x215f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x215ec] = 1

EsoDoom.AotBlocks[0x215f0] = function(S)
        -- 0x000215f0 LW
        S.R15 = S.mem[(S.R14 + (104))] or 0
        -- 0x000215f4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x000215f8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x216e4 else S.pc = 0x215fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x215f0] = 3

EsoDoom.AotBlocks[0x215fc] = function(S)
        -- 0x000215fc LW
        S.R14 = S.mem[(S.R8 + (136))] or 0
        -- 0x00021600 LUI
        S.R12 = 0x498000
        -- 0x00021604 LUI
        S.R16 = 0x498000
        -- 0x00021608 ADDI
        S.R6 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0002160c ANDI
        S.R6 = EsoDoom.BitAnd(S.R6, 0x3)
        -- 0x00021610 ADDI
        S.R12 = BitAnd((S.R12 + (980)), 0xFFFFFFFF)
        -- 0x00021614 ADDI
        S.R16 = BitAnd((S.R16 + (-172)), 0xFFFFFFFF)
        -- 0x00021618 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002161c ADDI
        S.R17 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00021620 ADDI
        S.R28 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00021624 SLLI
        S.R13 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00021628 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x0002162c SLLI
        S.R15 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x00021630 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00021634 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00021638 SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x0002163c ADD
        S.R15 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x00021640 BEQ
        if S.R13 == S.R0 then S.pc = 0x216d4 else S.pc = 0x21644 end
        return
end
EsoDoom.AotBlockInsnCounts[0x215fc] = 18

EsoDoom.AotBlocks[0x21600] = function(S)
        -- 0x00021600 LUI
        S.R12 = 0x498000
        -- 0x00021604 LUI
        S.R16 = 0x498000
        -- 0x00021608 ADDI
        S.R6 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0002160c ANDI
        S.R6 = EsoDoom.BitAnd(S.R6, 0x3)
        -- 0x00021610 ADDI
        S.R12 = BitAnd((S.R12 + (980)), 0xFFFFFFFF)
        -- 0x00021614 ADDI
        S.R16 = BitAnd((S.R16 + (-172)), 0xFFFFFFFF)
        -- 0x00021618 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002161c ADDI
        S.R17 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00021620 ADDI
        S.R28 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00021624 SLLI
        S.R13 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00021628 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x0002162c SLLI
        S.R15 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x00021630 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00021634 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00021638 SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x0002163c ADD
        S.R15 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x00021640 BEQ
        if S.R13 == S.R0 then S.pc = 0x216d4 else S.pc = 0x21644 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21600] = 17

EsoDoom.AotBlocks[0x21624] = function(S)
        -- 0x00021624 SLLI
        S.R13 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00021628 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x0002162c SLLI
        S.R15 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x00021630 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00021634 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00021638 SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x0002163c ADD
        S.R15 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x00021640 BEQ
        if S.R13 == S.R0 then S.pc = 0x216d4 else S.pc = 0x21644 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21624] = 8

EsoDoom.AotBlocks[0x21644] = function(S)
        -- 0x00021644 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021648 BEQ
        if S.R11 == S.R28 then S.pc = 0x21800 else S.pc = 0x2164c end
        return
end
EsoDoom.AotBlockInsnCounts[0x21644] = 2

EsoDoom.AotBlocks[0x2164c] = function(S)
        -- 0x0002164c BEQ
        if S.R6 == S.R14 then S.pc = 0x21800 else S.pc = 0x21650 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2164c] = 1

EsoDoom.AotBlocks[0x21650] = function(S)
        -- 0x00021650 LW
        S.R13 = S.mem[(S.R15 + (40))] or 0
        -- 0x00021654 ADDI
        S.R11 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00021658 BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x216d0 else S.pc = 0x2165c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x21650] = 3

EsoDoom.AotBlocks[0x2165c] = function(S)
        -- 0x0002165c LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00021660 SW
        S.mem[(S.R2 + (12))] = S.R17
        -- 0x00021664 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x00021668 SW
        S.mem[(S.R2 + (4))] = S.R6
        -- 0x0002166c SW
        S.mem[(S.R2 + (0))] = S.R15
        -- 0x00021670 JAL
        S.R1 = 0x21674
        S.pc = 0x3560c
        return
end
EsoDoom.AotBlockInsnCounts[0x2165c] = 6

EsoDoom.AotBlocks[0x21674] = function(S)
        -- 0x00021674 LUI
        S.R14 = 0x498000
        -- 0x00021678 LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002167c LW
        S.R6 = S.mem[(S.R2 + (4))] or 0
        -- 0x00021680 LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x00021684 LW
        S.R17 = S.mem[(S.R2 + (12))] or 0
        -- 0x00021688 ADDI
        S.R28 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0002168c ADDI
        S.R16 = BitAnd((S.R14 + (-172)), 0xFFFFFFFF)
        -- 0x00021690 BEQ
        if S.R10 == S.R0 then S.pc = 0x21790 else S.pc = 0x21694 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21674] = 8

EsoDoom.AotBlocks[0x21694] = function(S)
        -- 0x00021694 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00021698 SW
        S.mem[(S.R8 + (120))] = S.R15
        -- 0x0002169c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000216a0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000216a4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000216a8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21694] = 6

EsoDoom.AotBlocks[0x2169c] = function(S)
        -- 0x0002169c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000216a0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000216a4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000216a8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2169c] = 4

EsoDoom.AotBlocks[0x216ac] = function(S)
        -- 0x000216ac ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000216b0 BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x215ec else S.pc = 0x216b4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x216ac] = 2

EsoDoom.AotBlocks[0x216b4] = function(S)
        -- 0x000216b4 LW
        S.R13 = S.mem[(S.R8 + (32))] or 0
        -- 0x000216b8 LUI
        S.R12 = 0xe0000000
        -- 0x000216bc SLLI
        S.R15 = BitAnd((S.R15 * 536870912), 0xFFFFFFFF)
        -- 0x000216c0 AND
        S.R13 = EsoDoom.BitAnd(S.R13, S.R12)
        -- 0x000216c4 SUB
        S.R15 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x000216c8 BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x215e4 else S.pc = 0x216cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x216b4] = 6

EsoDoom.AotBlocks[0x216cc] = function(S)
        -- 0x000216cc JAL
        S.pc = 0x2177c
        return
end
EsoDoom.AotBlockInsnCounts[0x216cc] = 1

EsoDoom.AotBlocks[0x216d0] = function(S)
        -- 0x000216d0 ADDI
        S.R17 = BitAnd((S.R17 + (1)), 0xFFFFFFFF)
        -- 0x000216d4 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000216d8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x000216dc SW
        S.mem[(S.R8 + (136))] = S.R14
        -- 0x000216e0 JAL
        S.pc = 0x21624
        return
end
EsoDoom.AotBlockInsnCounts[0x216d0] = 5

EsoDoom.AotBlocks[0x216d4] = function(S)
        -- 0x000216d4 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000216d8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x000216dc SW
        S.mem[(S.R8 + (136))] = S.R14
        -- 0x000216e0 JAL
        S.pc = 0x21624
        return
end
EsoDoom.AotBlockInsnCounts[0x216d4] = 4

EsoDoom.AotBlocks[0x216e4] = function(S)
        -- 0x000216e4 LW
        S.R15 = S.mem[(S.R8 + (104))] or 0
        -- 0x000216e8 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x80)
        -- 0x000216ec BNE
        if S.R13 ~= S.R0 then S.pc = 0x2182c else S.pc = 0x216f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x216e4] = 3

EsoDoom.AotBlocks[0x216f0] = function(S)
        -- 0x000216f0 LW
        S.R15 = S.mem[(S.R8 + (92))] or 0
        -- 0x000216f4 LW
        S.R13 = S.mem[(S.R15 + (40))] or 0
        -- 0x000216f8 BNE
        if S.R13 ~= S.R0 then S.pc = 0x217bc else S.pc = 0x216fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x216f0] = 3

EsoDoom.AotBlocks[0x216fc] = function(S)
        -- 0x000216fc LW
        S.R15 = S.mem[(S.R15 + (44))] or 0
        -- 0x00021700 BEQ
        if S.R15 == S.R0 then S.pc = 0x2172c else S.pc = 0x21704 end
        return
end
EsoDoom.AotBlockInsnCounts[0x216fc] = 2

EsoDoom.AotBlocks[0x21704] = function(S)
        -- 0x00021704 LW
        S.R14 = S.mem[(S.R3 + (-716))] or 0
        -- 0x00021708 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0002170c BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x21720 else S.pc = 0x21710 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x21704] = 3

EsoDoom.AotBlocks[0x21710] = function(S)
        -- 0x00021710 LW
        S.R15 = S.mem[(S.R3 + (-1024))] or 0
        -- 0x00021714 BNE
        if S.R15 ~= S.R0 then S.pc = 0x21720 else S.pc = 0x21718 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21710] = 2

EsoDoom.AotBlocks[0x21718] = function(S)
        -- 0x00021718 LW
        S.R15 = S.mem[(S.R8 + (116))] or 0
        -- 0x0002171c BNE
        if S.R15 ~= S.R0 then S.pc = 0x2172c else S.pc = 0x21720 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21718] = 2

EsoDoom.AotBlocks[0x21720] = function(S)
        -- 0x00021720 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021724 JAL
        S.R1 = 0x21728
        S.pc = 0x208cc
        return
end
EsoDoom.AotBlockInsnCounts[0x21720] = 2

EsoDoom.AotBlocks[0x21728] = function(S)
        -- 0x00021728 BNE
        if S.R10 ~= S.R0 then S.pc = 0x2185c else S.pc = 0x2172c end
        return
end
EsoDoom.AotBlockInsnCounts[0x21728] = 1

EsoDoom.AotBlocks[0x2172c] = function(S)
        -- 0x0002172c LW
        S.R15 = S.mem[(S.R3 + (-772))] or 0
        -- 0x00021730 BEQ
        if S.R15 == S.R0 then S.pc = 0x2173c else S.pc = 0x21734 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2172c] = 2

EsoDoom.AotBlocks[0x21734] = function(S)
        -- 0x00021734 LW
        S.R13 = S.mem[(S.R8 + (128))] or 0
        -- 0x00021738 BEQ
        if S.R13 == S.R0 then S.pc = 0x2187c else S.pc = 0x2173c end
        return
end
EsoDoom.AotBlockInsnCounts[0x21734] = 2

EsoDoom.AotBlocks[0x2173c] = function(S)
        -- 0x0002173c LW
        S.R15 = S.mem[(S.R8 + (116))] or 0
        -- 0x00021740 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00021744 SW
        S.mem[(S.R8 + (116))] = S.R15
        -- 0x00021748 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x21758 else S.pc = 0x2174c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2173c] = 4

EsoDoom.AotBlocks[0x2174c] = function(S)
        -- 0x0002174c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021750 JAL
        S.R1 = 0x21754
        S.pc = 0x209f0
        return
end
EsoDoom.AotBlockInsnCounts[0x2174c] = 2

EsoDoom.AotBlocks[0x21754] = function(S)
        -- 0x00021754 BNE
        if S.R10 ~= S.R0 then S.pc = 0x21760 else S.pc = 0x21758 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21754] = 1

EsoDoom.AotBlocks[0x21758] = function(S)
        -- 0x00021758 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002175c JAL
        S.R1 = 0x21760
        S.pc = 0x20b9c
        return
end
EsoDoom.AotBlockInsnCounts[0x21758] = 2

EsoDoom.AotBlocks[0x21760] = function(S)
        -- 0x00021760 LW
        S.R15 = S.mem[(S.R8 + (92))] or 0
        -- 0x00021764 LW
        S.R15 = S.mem[(S.R15 + (80))] or 0
        -- 0x00021768 BEQ
        if S.R15 == S.R0 then S.pc = 0x2169c else S.pc = 0x2176c end
        return
end
EsoDoom.AotBlockInsnCounts[0x21760] = 3

EsoDoom.AotBlocks[0x2176c] = function(S)
        -- 0x0002176c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00021770 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00021774 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00021778 JAL
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x2176c] = 4

EsoDoom.AotBlocks[0x2177c] = function(S)
        -- 0x0002177c BEQ
        if S.R15 == S.R0 then S.pc = 0x21788 else S.pc = 0x21780 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2177c] = 1

EsoDoom.AotBlocks[0x21780] = function(S)
        -- 0x00021780 LUI
        S.R15 = 0x20000000
        -- 0x00021784 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00021788 SW
        S.mem[(S.R8 + (32))] = S.R13
        -- 0x0002178c JAL
        S.pc = 0x215ec
        return
end
EsoDoom.AotBlockInsnCounts[0x21780] = 4

EsoDoom.AotBlocks[0x21788] = function(S)
        -- 0x00021788 SW
        S.mem[(S.R8 + (32))] = S.R13
        -- 0x0002178c JAL
        S.pc = 0x215ec
        return
end
EsoDoom.AotBlockInsnCounts[0x21788] = 2

EsoDoom.AotBlocks[0x21790] = function(S)
        -- 0x00021790 LW
        S.R14 = S.mem[(S.R8 + (136))] or 0
        -- 0x00021794 ADDI
        S.R11 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00021798 ADDI
        S.R17 = BitAnd((S.R17 + (1)), 0xFFFFFFFF)
        -- 0x0002179c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000217a0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x000217a4 SW
        S.mem[(S.R8 + (136))] = S.R14
        -- 0x000217a8 JAL
        S.pc = 0x21624
        return
end
EsoDoom.AotBlockInsnCounts[0x21790] = 7

EsoDoom.AotBlocks[0x217ac] = function(S)
        -- 0x000217ac SW
        S.mem[(S.R8 + (128))] = S.R0
        -- 0x000217b0 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000217b4 BGE
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x215cc else S.pc = 0x217b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x217ac] = 3

EsoDoom.AotBlocks[0x217b8] = function(S)
        -- 0x000217b8 JAL
        S.pc = 0x215fc
        return
end
EsoDoom.AotBlockInsnCounts[0x217b8] = 1

EsoDoom.AotBlocks[0x217bc] = function(S)
        -- 0x000217bc LW
        S.R11 = S.mem[(S.R14 + (16))] or 0
        -- 0x000217c0 LW
        S.R10 = S.mem[(S.R14 + (12))] or 0
        -- 0x000217c4 LW
        S.R15 = S.mem[(S.R8 + (12))] or 0
        -- 0x000217c8 LW
        S.R13 = S.mem[(S.R8 + (16))] or 0
        -- 0x000217cc SW
        S.mem[(S.R2 + (0))] = S.R14
        -- 0x000217d0 SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x000217d4 SUB
        S.R11 = BitAnd((S.R11 - S.R13), 0xFFFFFFFF)
        -- 0x000217d8 JAL
        S.R1 = 0x217dc
        S.pc = 0x28624
        return
end
EsoDoom.AotBlockInsnCounts[0x217bc] = 8

EsoDoom.AotBlocks[0x217dc] = function(S)
        -- 0x000217dc LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x000217e0 LW
        S.R15 = S.mem[(S.R14 + (92))] or 0
        -- 0x000217e4 LUI
        S.R14 = 0x2c0000
        -- 0x000217e8 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x000217ec LW
        S.R15 = S.mem[(S.R15 + (64))] or 0
        -- 0x000217f0 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000217f4 BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x21964 else S.pc = 0x217f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x217dc] = 7

EsoDoom.AotBlocks[0x217f8] = function(S)
        -- 0x000217f8 LW
        S.R15 = S.mem[(S.R8 + (92))] or 0
        -- 0x000217fc JAL
        S.pc = 0x216fc
        return
end
EsoDoom.AotBlockInsnCounts[0x217f8] = 2

EsoDoom.AotBlocks[0x21800] = function(S)
        -- 0x00021800 LW
        S.R15 = S.mem[(S.R8 + (92))] or 0
        -- 0x00021804 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021808 LW
        S.R11 = S.mem[(S.R15 + (4))] or 0
        -- 0x0002180c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00021810 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00021814 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00021818 JAL
        S.pc = 0x29c90
        return
end
EsoDoom.AotBlockInsnCounts[0x21800] = 7

EsoDoom.AotBlocks[0x2180c] = function(S)
        -- 0x0002180c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00021810 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00021814 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00021818 JAL
        S.pc = 0x29c90
        return
end
EsoDoom.AotBlockInsnCounts[0x2180c] = 4

EsoDoom.AotBlocks[0x2181c] = function(S)
        -- 0x0002181c SW
        S.mem[(S.R8 + (128))] = S.R0
        -- 0x00021820 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00021824 BGE
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x215cc else S.pc = 0x21828 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2181c] = 3

EsoDoom.AotBlocks[0x21828] = function(S)
        -- 0x00021828 JAL
        S.pc = 0x215f0
        return
end
EsoDoom.AotBlockInsnCounts[0x21828] = 1

EsoDoom.AotBlocks[0x2182c] = function(S)
        -- 0x0002182c LW
        S.R14 = S.mem[(S.R3 + (-716))] or 0
        -- 0x00021830 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xffffff7f)
        -- 0x00021834 SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x00021838 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0002183c BEQ
        if S.R14 == S.R15 then S.pc = 0x2169c else S.pc = 0x21840 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2182c] = 5

EsoDoom.AotBlocks[0x21840] = function(S)
        -- 0x00021840 LW
        S.R15 = S.mem[(S.R3 + (-1024))] or 0
        -- 0x00021844 BNE
        if S.R15 ~= S.R0 then S.pc = 0x2169c else S.pc = 0x21848 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21840] = 2

EsoDoom.AotBlocks[0x21848] = function(S)
        -- 0x00021848 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002184c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00021850 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00021854 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00021858 JAL
        S.pc = 0x20b9c
        return
end
EsoDoom.AotBlockInsnCounts[0x21848] = 5

EsoDoom.AotBlocks[0x2185c] = function(S)
        -- 0x0002185c LW
        S.R15 = S.mem[(S.R8 + (92))] or 0
        -- 0x00021860 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021864 LW
        S.R11 = S.mem[(S.R15 + (44))] or 0
        -- 0x00021868 JAL
        S.R1 = 0x2186c
        S.pc = 0x29c90
        return
end
EsoDoom.AotBlockInsnCounts[0x2185c] = 4

EsoDoom.AotBlocks[0x2186c] = function(S)
        -- 0x0002186c LW
        S.R15 = S.mem[(S.R8 + (104))] or 0
        -- 0x00021870 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x80), 0xFFFFFFFF)
        -- 0x00021874 SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x00021878 JAL
        S.pc = 0x2169c
        return
end
EsoDoom.AotBlockInsnCounts[0x2186c] = 4

EsoDoom.AotBlocks[0x2187c] = function(S)
        -- 0x0002187c LW
        S.R11 = S.mem[(S.R8 + (120))] or 0
        -- 0x00021880 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021884 SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x00021888 JAL
        S.R1 = 0x2188c
        S.pc = 0x3560c
        return
end
EsoDoom.AotBlockInsnCounts[0x2187c] = 4

EsoDoom.AotBlocks[0x2188c] = function(S)
        -- 0x0002188c LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x00021890 BNE
        if S.R10 ~= S.R0 then S.pc = 0x2173c else S.pc = 0x21894 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2188c] = 2

EsoDoom.AotBlocks[0x21894] = function(S)
        -- 0x00021894 LW
        S.R14 = S.mem[(S.R8 + (136))] or 0
        -- 0x00021898 LUI
        S.R12 = 0x498000
        -- 0x0002189c ADDI
        S.R12 = BitAnd((S.R12 + (980)), 0xFFFFFFFF)
        -- 0x000218a0 SLLI
        S.R11 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000218a4 ADD
        S.R11 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x000218a8 SLLI
        S.R15 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x000218ac LW
        S.R11 = S.mem[(S.R11 + (0))] or 0
        -- 0x000218b0 LUI
        S.R16 = 0x498000
        -- 0x000218b4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000218b8 ADDI
        S.R6 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x000218bc ADDI
        S.R16 = BitAnd((S.R16 + (-172)), 0xFFFFFFFF)
        -- 0x000218c0 SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x000218c4 ANDI
        S.R6 = EsoDoom.BitAnd(S.R6, 0x3)
        -- 0x000218c8 ADDI
        S.R17 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000218cc ADDI
        S.R28 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000218d0 ADD
        S.R15 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x000218d4 BEQ
        if S.R11 == S.R0 then S.pc = 0x21934 else S.pc = 0x218d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21894] = 17

EsoDoom.AotBlocks[0x218d8] = function(S)
        -- 0x000218d8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000218dc BEQ
        if S.R13 == S.R28 then S.pc = 0x2173c else S.pc = 0x218e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x218d8] = 2

EsoDoom.AotBlocks[0x218e0] = function(S)
        -- 0x000218e0 BEQ
        if S.R14 == S.R6 then S.pc = 0x2173c else S.pc = 0x218e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x218e0] = 1

EsoDoom.AotBlocks[0x218e4] = function(S)
        -- 0x000218e4 LW
        S.R11 = S.mem[(S.R15 + (40))] or 0
        -- 0x000218e8 ADDI
        S.R13 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x000218ec BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x21984 else S.pc = 0x218f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x218e4] = 3

EsoDoom.AotBlocks[0x218f0] = function(S)
        -- 0x000218f0 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x000218f4 SW
        S.mem[(S.R2 + (12))] = S.R17
        -- 0x000218f8 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x000218fc SW
        S.mem[(S.R2 + (4))] = S.R6
        -- 0x00021900 SW
        S.mem[(S.R2 + (0))] = S.R15
        -- 0x00021904 JAL
        S.R1 = 0x21908
        S.pc = 0x3560c
        return
end
EsoDoom.AotBlockInsnCounts[0x218f0] = 6

EsoDoom.AotBlocks[0x21908] = function(S)
        -- 0x00021908 LUI
        S.R14 = 0x498000
        -- 0x0002190c LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x00021910 LW
        S.R6 = S.mem[(S.R2 + (4))] or 0
        -- 0x00021914 LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x00021918 LW
        S.R17 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002191c ADDI
        S.R28 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00021920 ADDI
        S.R16 = BitAnd((S.R14 + (-172)), 0xFFFFFFFF)
        -- 0x00021924 BNE
        if S.R10 ~= S.R0 then S.pc = 0x21694 else S.pc = 0x21928 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21908] = 8

EsoDoom.AotBlocks[0x21928] = function(S)
        -- 0x00021928 LW
        S.R14 = S.mem[(S.R8 + (136))] or 0
        -- 0x0002192c ADDI
        S.R13 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00021930 ADDI
        S.R17 = BitAnd((S.R17 + (1)), 0xFFFFFFFF)
        -- 0x00021934 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00021938 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x0002193c SLLI
        S.R11 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00021940 ADD
        S.R11 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x00021944 SLLI
        S.R15 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x00021948 LW
        S.R11 = S.mem[(S.R11 + (0))] or 0
        -- 0x0002194c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00021950 SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00021954 SW
        S.mem[(S.R8 + (136))] = S.R14
        -- 0x00021958 ADD
        S.R15 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x0002195c BNE
        if S.R11 ~= S.R0 then S.pc = 0x218d8 else S.pc = 0x21960 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21928] = 14

EsoDoom.AotBlocks[0x21934] = function(S)
        -- 0x00021934 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00021938 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x0002193c SLLI
        S.R11 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00021940 ADD
        S.R11 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x00021944 SLLI
        S.R15 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x00021948 LW
        S.R11 = S.mem[(S.R11 + (0))] or 0
        -- 0x0002194c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00021950 SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00021954 SW
        S.mem[(S.R8 + (136))] = S.R14
        -- 0x00021958 ADD
        S.R15 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x0002195c BNE
        if S.R11 ~= S.R0 then S.pc = 0x218d8 else S.pc = 0x21960 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21934] = 11

EsoDoom.AotBlocks[0x21960] = function(S)
        -- 0x00021960 JAL
        S.pc = 0x21934
        return
end
EsoDoom.AotBlockInsnCounts[0x21960] = 1

EsoDoom.AotBlocks[0x21964] = function(S)
        -- 0x00021964 LW
        S.R11 = S.mem[(S.R8 + (120))] or 0
        -- 0x00021968 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002196c JAL
        S.R1 = 0x21970
        S.pc = 0x3560c
        return
end
EsoDoom.AotBlockInsnCounts[0x21964] = 3

EsoDoom.AotBlocks[0x21970] = function(S)
        -- 0x00021970 LW
        S.R15 = S.mem[(S.R8 + (92))] or 0
        -- 0x00021974 BEQ
        if S.R10 == S.R0 then S.pc = 0x216fc else S.pc = 0x21978 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21970] = 2

EsoDoom.AotBlocks[0x21978] = function(S)
        -- 0x00021978 LW
        S.R11 = S.mem[(S.R15 + (40))] or 0
        -- 0x0002197c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021980 JAL
        S.pc = 0x2180c
        return
end
EsoDoom.AotBlockInsnCounts[0x21978] = 3

EsoDoom.AotBlocks[0x21984] = function(S)
        -- 0x00021984 ADDI
        S.R17 = BitAnd((S.R17 + (1)), 0xFFFFFFFF)
        -- 0x00021988 JAL
        S.pc = 0x21934
        return
end
EsoDoom.AotBlockInsnCounts[0x21984] = 2

EsoDoom.AotBlocks[0x2198c] = function(S)
        -- 0x0002198c LW
        S.R15 = S.mem[(S.R10 + (120))] or 0
        -- 0x00021990 BEQ
        if S.R15 == S.R0 then S.pc = 0x21a20 else S.pc = 0x21994 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2198c] = 2

EsoDoom.AotBlocks[0x21994] = function(S)
        -- 0x00021994 LW
        S.R14 = S.mem[(S.R10 + (104))] or 0
        -- 0x00021998 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0002199c LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x000219a0 LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x000219a4 LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x000219a8 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x000219ac ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000219b0 LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x000219b4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xffffffdf)
        -- 0x000219b8 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000219bc SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x000219c0 JAL
        S.R1 = 0x219c4
        S.pc = 0x3c1a4
        return
end
EsoDoom.AotBlockInsnCounts[0x21994] = 12

EsoDoom.AotBlocks[0x219c4] = function(S)
        -- 0x000219c4 LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x000219c8 SW
        S.mem[(S.R8 + (32))] = S.R10
        -- 0x000219cc LW
        S.R15 = S.mem[(S.R15 + (104))] or 0
        -- 0x000219d0 SLLI
        S.R14 = BitAnd((S.R15 * 8192), 0xFFFFFFFF)
        -- 0x000219d4 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x219e8 else S.pc = 0x219d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x219c4] = 5

EsoDoom.AotBlocks[0x219d8] = function(S)
        -- 0x000219d8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000219dc LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000219e0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000219e4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x219d8] = 4

EsoDoom.AotBlocks[0x219e8] = function(S)
        -- 0x000219e8 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x000219ec JAL
        S.R1 = 0x219f0
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x219e8] = 2

EsoDoom.AotBlocks[0x219f0] = function(S)
        -- 0x000219f0 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000219f4 JAL
        S.R1 = 0x219f8
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x219f0] = 2

EsoDoom.AotBlocks[0x219f8] = function(S)
        -- 0x000219f8 LW
        S.R15 = S.mem[(S.R8 + (32))] or 0
        -- 0x000219fc SUB
        S.R10 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x00021a00 SLLI
        S.R10 = BitAnd((S.R10 * 2097152), 0xFFFFFFFF)
        -- 0x00021a04 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00021a08 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00021a0c SW
        S.mem[(S.R8 + (32))] = S.R15
        -- 0x00021a10 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00021a14 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00021a18 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00021a1c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x219f8] = 10

EsoDoom.AotBlocks[0x21a20] = function(S)
        -- 0x00021a20 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21a20] = 1

EsoDoom.AotBlocks[0x21a24] = function(S)
        -- 0x00021a24 LW
        S.R15 = S.mem[(S.R10 + (120))] or 0
        -- 0x00021a28 BEQ
        if S.R15 == S.R0 then S.pc = 0x21b08 else S.pc = 0x21a2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x21a24] = 2

EsoDoom.AotBlocks[0x21a2c] = function(S)
        -- 0x00021a2c LW
        S.R14 = S.mem[(S.R10 + (104))] or 0
        -- 0x00021a30 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00021a34 LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x00021a38 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00021a3c LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x00021a40 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00021a44 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021a48 LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x00021a4c ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xffffffdf)
        -- 0x00021a50 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00021a54 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00021a58 SW
        S.mem[(S.R8 + (104))] = S.R15
        -- 0x00021a5c JAL
        S.R1 = 0x21a60
        S.pc = 0x3c1a4
        return
end
EsoDoom.AotBlockInsnCounts[0x21a2c] = 13

EsoDoom.AotBlocks[0x21a60] = function(S)
        -- 0x00021a60 LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x00021a64 SW
        S.mem[(S.R8 + (32))] = S.R10
        -- 0x00021a68 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021a6c LW
        S.R15 = S.mem[(S.R15 + (104))] or 0
        -- 0x00021a70 SLLI
        S.R14 = BitAnd((S.R15 * 8192), 0xFFFFFFFF)
        -- 0x00021a74 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x21b0c else S.pc = 0x21a78 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x21a60] = 6

EsoDoom.AotBlocks[0x21a78] = function(S)
        -- 0x00021a78 LUI
        S.R12 = 0x8000000
        -- 0x00021a7c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021a80 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x00021a84 JAL
        S.R1 = 0x21a88
        S.pc = 0x282e4
        return
end
EsoDoom.AotBlockInsnCounts[0x21a78] = 4

EsoDoom.AotBlocks[0x21a88] = function(S)
        -- 0x00021a88 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00021a8c JAL
        S.R1 = 0x21a90
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x21a88] = 2

EsoDoom.AotBlocks[0x21a90] = function(S)
        -- 0x00021a90 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021a94 JAL
        S.R1 = 0x21a98
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x21a90] = 2

EsoDoom.AotBlocks[0x21a98] = function(S)
        -- 0x00021a98 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00021a9c SUB
        S.R15 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x00021aa0 SLLI
        S.R15 = BitAnd((S.R15 * 1048576), 0xFFFFFFFF)
        -- 0x00021aa4 ADD
        S.R11 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00021aa8 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x00021aac JAL
        S.R1 = 0x21ab0
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x21a98] = 6

EsoDoom.AotBlocks[0x21ab0] = function(S)
        -- 0x00021ab0 LUI
        S.R15 = 0x66666000
        -- 0x00021ab4 ADDI
        S.R15 = BitAnd((S.R15 + (1639)), 0xFFFFFFFF)
        -- 0x00021ab8 MULH
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00021abc SRAI
        S.R16 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x00021ac0 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021ac4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021ac8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00021acc LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00021ad0 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00021ad4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00021ad8 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00021adc LUI
        S.R12 = 0x8000000
        -- 0x00021ae0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00021ae4 SUB
        S.R15 = BitAnd((S.R15 - S.R16), 0xFFFFFFFF)
        -- 0x00021ae8 SLLI
        S.R16 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00021aec ADD
        S.R15 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x00021af0 SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00021af4 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00021af8 SLLI
        S.R15 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00021afc ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00021b00 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00021b04 JAL
        S.pc = 0x283c4
        return
end
EsoDoom.AotBlockInsnCounts[0x21ab0] = 22

EsoDoom.AotBlocks[0x21b08] = function(S)
        -- 0x00021b08 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21b08] = 1

EsoDoom.AotBlocks[0x21b0c] = function(S)
        -- 0x00021b0c JAL
        S.R1 = 0x21b10
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x21b0c] = 1

EsoDoom.AotBlocks[0x21b10] = function(S)
        -- 0x00021b10 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021b14 JAL
        S.R1 = 0x21b18
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x21b10] = 2

EsoDoom.AotBlocks[0x21b18] = function(S)
        -- 0x00021b18 LW
        S.R15 = S.mem[(S.R8 + (32))] or 0
        -- 0x00021b1c SUB
        S.R11 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x00021b20 SLLI
        S.R11 = BitAnd((S.R11 * 2097152), 0xFFFFFFFF)
        -- 0x00021b24 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x00021b28 SW
        S.mem[(S.R8 + (32))] = S.R11
        -- 0x00021b2c JAL
        S.pc = 0x21a78
        return
end
EsoDoom.AotBlockInsnCounts[0x21b18] = 6

EsoDoom.AotBlocks[0x21b30] = function(S)
        -- 0x00021b30 LW
        S.R15 = S.mem[(S.R10 + (120))] or 0
        -- 0x00021b34 BEQ
        if S.R15 == S.R0 then S.pc = 0x21c3c else S.pc = 0x21b38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21b30] = 2

EsoDoom.AotBlocks[0x21b38] = function(S)
        -- 0x00021b38 LW
        S.R14 = S.mem[(S.R10 + (104))] or 0
        -- 0x00021b3c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00021b40 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00021b44 LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x00021b48 LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x00021b4c SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00021b50 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021b54 LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x00021b58 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xffffffdf)
        -- 0x00021b5c SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00021b60 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00021b64 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00021b68 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00021b6c SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x00021b70 SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x00021b74 SW
        S.mem[(S.R9 + (104))] = S.R15
        -- 0x00021b78 JAL
        S.R1 = 0x21b7c
        S.pc = 0x3c1a4
        return
end
EsoDoom.AotBlockInsnCounts[0x21b38] = 17

EsoDoom.AotBlocks[0x21b7c] = function(S)
        -- 0x00021b7c LW
        S.R15 = S.mem[(S.R9 + (120))] or 0
        -- 0x00021b80 SW
        S.mem[(S.R9 + (32))] = S.R10
        -- 0x00021b84 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021b88 LW
        S.R15 = S.mem[(S.R15 + (104))] or 0
        -- 0x00021b8c SLLI
        S.R14 = BitAnd((S.R15 * 8192), 0xFFFFFFFF)
        -- 0x00021b90 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x21c40 else S.pc = 0x21b94 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x21b7c] = 6

EsoDoom.AotBlocks[0x21b94] = function(S)
        -- 0x00021b94 LUI
        S.R12 = 0x8000000
        -- 0x00021b98 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00021b9c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00021ba0 JAL
        S.R1 = 0x21ba4
        S.pc = 0x282e4
        return
end
EsoDoom.AotBlockInsnCounts[0x21b94] = 4

EsoDoom.AotBlocks[0x21ba4] = function(S)
        -- 0x00021ba4 LUI
        S.R19 = 0x66666000
        -- 0x00021ba8 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021bac ADDI
        S.R19 = BitAnd((S.R19 + (1639)), 0xFFFFFFFF)
        -- 0x00021bb0 ADDI
        S.R20 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00021bb4 JAL
        S.R1 = 0x21bb8
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x21ba4] = 5

EsoDoom.AotBlocks[0x21ba8] = function(S)
        -- 0x00021ba8 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021bac ADDI
        S.R19 = BitAnd((S.R19 + (1639)), 0xFFFFFFFF)
        -- 0x00021bb0 ADDI
        S.R20 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00021bb4 JAL
        S.R1 = 0x21bb8
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x21ba8] = 4

EsoDoom.AotBlocks[0x21bb4] = function(S)
        -- 0x00021bb4 JAL
        S.R1 = 0x21bb8
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x21bb4] = 1

EsoDoom.AotBlocks[0x21bb8] = function(S)
        -- 0x00021bb8 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021bbc JAL
        S.R1 = 0x21bc0
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x21bb8] = 2

EsoDoom.AotBlocks[0x21bc0] = function(S)
        -- 0x00021bc0 SUB
        S.R8 = BitAnd((S.R8 - S.R10), 0xFFFFFFFF)
        -- 0x00021bc4 JAL
        S.R1 = 0x21bc8
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x21bc0] = 2

EsoDoom.AotBlocks[0x21bc8] = function(S)
        -- 0x00021bc8 MULH
        do local a = S.R10; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00021bcc SRAI
        S.R16 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x00021bd0 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00021bd4 SLLI
        S.R8 = BitAnd((S.R8 * 1048576), 0xFFFFFFFF)
        -- 0x00021bd8 ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x00021bdc ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00021be0 ADDI
        S.R13 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00021be4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00021be8 LUI
        S.R12 = 0x8000000
        -- 0x00021bec ADDI
        S.R20 = BitAnd((S.R20 + (-1)), 0xFFFFFFFF)
        -- 0x00021bf0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00021bf4 SUB
        S.R15 = BitAnd((S.R15 - S.R16), 0xFFFFFFFF)
        -- 0x00021bf8 SLLI
        S.R16 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00021bfc ADD
        S.R15 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x00021c00 SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00021c04 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00021c08 SLLI
        S.R15 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00021c0c ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00021c10 JAL
        S.R1 = 0x21c14
        S.pc = 0x283c4
        return
end
EsoDoom.AotBlockInsnCounts[0x21bc8] = 19

EsoDoom.AotBlocks[0x21c14] = function(S)
        -- 0x00021c14 BNE
        if S.R20 ~= S.R0 then S.pc = 0x21bb4 else S.pc = 0x21c18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21c14] = 1

EsoDoom.AotBlocks[0x21c18] = function(S)
        -- 0x00021c18 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00021c1c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00021c20 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00021c24 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00021c28 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00021c2c LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00021c30 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x00021c34 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00021c38 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21c18] = 9

EsoDoom.AotBlocks[0x21c3c] = function(S)
        -- 0x00021c3c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x21c3c] = 1

EsoDoom.AotBlocks[0x21c40] = function(S)
        -- 0x00021c40 JAL
        S.R1 = 0x21c44
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x21c40] = 1

