-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x2d450] = function(S)
        -- 0x0002d450 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0002d454 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0002d458 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002d45c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d460 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0002d464 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d468 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002d46c ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002d470 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0002d474 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0002d478 SB
        do local a = S.R2 + (15)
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
        -- 0x0002d47c JAL
        S.R1 = 0x2d480
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2d450] = 12

EsoDoom.AotBlocks[0x2d480] = function(S)
        -- 0x0002d480 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002d484 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002d488 BEQ
        if S.R10 == S.R0 then S.pc = 0x2d51c else S.pc = 0x2d48c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d480] = 3

EsoDoom.AotBlocks[0x2d48c] = function(S)
        -- 0x0002d48c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002d490 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d494 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 8), 0xFFFFFFFF)
        -- 0x0002d498 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d49c ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002d4a0 SB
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
        -- 0x0002d4a4 JAL
        S.R1 = 0x2d4a8
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2d48c] = 7

EsoDoom.AotBlocks[0x2d4a8] = function(S)
        -- 0x0002d4a8 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002d4ac OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002d4b0 BEQ
        if S.R10 == S.R0 then S.pc = 0x2d544 else S.pc = 0x2d4b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d4a8] = 3

EsoDoom.AotBlocks[0x2d4b4] = function(S)
        -- 0x0002d4b4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002d4b8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d4bc SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x0002d4c0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d4c4 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002d4c8 SB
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
        -- 0x0002d4cc JAL
        S.R1 = 0x2d4d0
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2d4b4] = 7

EsoDoom.AotBlocks[0x2d4d0] = function(S)
        -- 0x0002d4d0 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002d4d4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002d4d8 BEQ
        if S.R10 == S.R0 then S.pc = 0x2d56c else S.pc = 0x2d4dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d4d0] = 3

EsoDoom.AotBlocks[0x2d4dc] = function(S)
        -- 0x0002d4dc LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002d4e0 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d4e4 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R8, 24), 0xFFFFFFFF)
        -- 0x0002d4e8 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002d4ec ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d4f0 SB
        do local a = S.R2 + (15)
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
        -- 0x0002d4f4 JAL
        S.R1 = 0x2d4f8
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2d4dc] = 7

EsoDoom.AotBlocks[0x2d4f8] = function(S)
        -- 0x0002d4f8 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002d4fc OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002d500 BEQ
        if S.R10 == S.R0 then S.pc = 0x2d594 else S.pc = 0x2d504 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d4f8] = 3

EsoDoom.AotBlocks[0x2d504] = function(S)
        -- 0x0002d504 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002d508 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002d50c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002d510 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002d514 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002d518 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d504] = 6

EsoDoom.AotBlocks[0x2d51c] = function(S)
        -- 0x0002d51c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002d520 LUI
        S.R10 = 0x69000
        -- 0x0002d524 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x0002d528 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002d52c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002d530 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d534 JAL
        S.R1 = 0x2d538
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2d51c] = 7

EsoDoom.AotBlocks[0x2d538] = function(S)
        -- 0x0002d538 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d53c SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002d540 JAL
        S.pc = 0x2d48c
        return
end
EsoDoom.AotBlockInsnCounts[0x2d538] = 3

EsoDoom.AotBlocks[0x2d544] = function(S)
        -- 0x0002d544 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002d548 LUI
        S.R10 = 0x69000
        -- 0x0002d54c ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x0002d550 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002d554 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002d558 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d55c JAL
        S.R1 = 0x2d560
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2d544] = 7

EsoDoom.AotBlocks[0x2d560] = function(S)
        -- 0x0002d560 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d564 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002d568 JAL
        S.pc = 0x2d4b4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d560] = 3

EsoDoom.AotBlocks[0x2d56c] = function(S)
        -- 0x0002d56c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002d570 LUI
        S.R10 = 0x69000
        -- 0x0002d574 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x0002d578 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002d57c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002d580 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d584 JAL
        S.R1 = 0x2d588
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2d56c] = 7

EsoDoom.AotBlocks[0x2d588] = function(S)
        -- 0x0002d588 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d58c SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002d590 JAL
        S.pc = 0x2d4dc
        return
end
EsoDoom.AotBlockInsnCounts[0x2d588] = 3

EsoDoom.AotBlocks[0x2d594] = function(S)
        -- 0x0002d594 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002d598 LUI
        S.R10 = 0x69000
        -- 0x0002d59c ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x0002d5a0 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002d5a4 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002d5a8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d5ac JAL
        S.R1 = 0x2d5b0
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2d594] = 7

EsoDoom.AotBlocks[0x2d5b0] = function(S)
        -- 0x0002d5b0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002d5b4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002d5b8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d5bc SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002d5c0 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002d5c4 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002d5c8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002d5cc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d5b0] = 8

EsoDoom.AotBlocks[0x2d5d0] = function(S)
        -- 0x0002d5d0 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0002d5d4 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0002d5d8 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002d5dc ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d5e0 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002d5e4 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d5e8 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0002d5ec SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0002d5f0 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0002d5f4 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0002d5f8 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0002d5fc JAL
        S.R1 = 0x2d600
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2d5d0] = 12

EsoDoom.AotBlocks[0x2d600] = function(S)
        -- 0x0002d600 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002d604 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002d608 BEQ
        if S.R10 == S.R0 then S.pc = 0x2d6b4 else S.pc = 0x2d60c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d600] = 3

EsoDoom.AotBlocks[0x2d60c] = function(S)
        -- 0x0002d60c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002d610 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d614 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d618 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002d61c LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R20 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002d620 JAL
        S.R1 = 0x2d624
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2d60c] = 6

EsoDoom.AotBlocks[0x2d624] = function(S)
        -- 0x0002d624 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002d628 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002d62c BEQ
        if S.R10 == S.R0 then S.pc = 0x2d6dc else S.pc = 0x2d630 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d624] = 3

EsoDoom.AotBlocks[0x2d630] = function(S)
        -- 0x0002d630 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002d634 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d638 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d63c ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002d640 LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R19 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002d644 JAL
        S.R1 = 0x2d648
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2d630] = 6

EsoDoom.AotBlocks[0x2d648] = function(S)
        -- 0x0002d648 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002d64c SLLI
        S.R19 = BitAnd((S.R19 * 256), 0xFFFFFFFF)
        -- 0x0002d650 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002d654 BEQ
        if S.R10 == S.R0 then S.pc = 0x2d704 else S.pc = 0x2d658 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d648] = 4

EsoDoom.AotBlocks[0x2d658] = function(S)
        -- 0x0002d658 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002d65c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d660 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002d664 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d668 LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R8 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002d66c JAL
        S.R1 = 0x2d670
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2d658] = 6

EsoDoom.AotBlocks[0x2d670] = function(S)
        -- 0x0002d670 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002d674 SLLI
        S.R8 = BitAnd((S.R8 * 65536), 0xFFFFFFFF)
        -- 0x0002d678 OR
        S.R8 = BitAnd(EsoDoom.BitOr(S.R8, S.R19), 0xFFFFFFFF)
        -- 0x0002d67c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002d680 OR
        S.R8 = BitAnd(EsoDoom.BitOr(S.R8, S.R20), 0xFFFFFFFF)
        -- 0x0002d684 BEQ
        if S.R10 == S.R0 then S.pc = 0x2d72c else S.pc = 0x2d688 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d670] = 6

EsoDoom.AotBlocks[0x2d688] = function(S)
        -- 0x0002d688 LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002d68c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002d690 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002d694 SLLI
        S.R10 = BitAnd((S.R10 * 16777216), 0xFFFFFFFF)
        -- 0x0002d698 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R8), 0xFFFFFFFF)
        -- 0x0002d69c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002d6a0 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002d6a4 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002d6a8 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002d6ac ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002d6b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d688] = 11

EsoDoom.AotBlocks[0x2d6b4] = function(S)
        -- 0x0002d6b4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002d6b8 LUI
        S.R10 = 0x69000
        -- 0x0002d6bc ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x0002d6c0 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002d6c4 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002d6c8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d6cc JAL
        S.R1 = 0x2d6d0
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2d6b4] = 7

EsoDoom.AotBlocks[0x2d6d0] = function(S)
        -- 0x0002d6d0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d6d4 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002d6d8 JAL
        S.pc = 0x2d60c
        return
end
EsoDoom.AotBlockInsnCounts[0x2d6d0] = 3

EsoDoom.AotBlocks[0x2d6dc] = function(S)
        -- 0x0002d6dc LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002d6e0 LUI
        S.R10 = 0x69000
        -- 0x0002d6e4 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x0002d6e8 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002d6ec ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002d6f0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d6f4 JAL
        S.R1 = 0x2d6f8
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2d6dc] = 7

EsoDoom.AotBlocks[0x2d6e0] = function(S)
        -- 0x0002d6e0 LUI
        S.R10 = 0x69000
        -- 0x0002d6e4 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x0002d6e8 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002d6ec ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002d6f0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d6f4 JAL
        S.R1 = 0x2d6f8
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2d6e0] = 6

EsoDoom.AotBlocks[0x2d6f8] = function(S)
        -- 0x0002d6f8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d6fc SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002d700 JAL
        S.pc = 0x2d630
        return
end
EsoDoom.AotBlockInsnCounts[0x2d6f8] = 3

EsoDoom.AotBlocks[0x2d704] = function(S)
        -- 0x0002d704 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002d708 LUI
        S.R10 = 0x69000
        -- 0x0002d70c ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x0002d710 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002d714 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002d718 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d71c JAL
        S.R1 = 0x2d720
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2d704] = 7

EsoDoom.AotBlocks[0x2d720] = function(S)
        -- 0x0002d720 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d724 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002d728 JAL
        S.pc = 0x2d658
        return
end
EsoDoom.AotBlockInsnCounts[0x2d720] = 3

EsoDoom.AotBlocks[0x2d72c] = function(S)
        -- 0x0002d72c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002d730 LUI
        S.R10 = 0x69000
        -- 0x0002d734 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x0002d738 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002d73c ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002d740 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d744 JAL
        S.R1 = 0x2d748
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2d72c] = 7

EsoDoom.AotBlocks[0x2d748] = function(S)
        -- 0x0002d748 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d74c SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002d750 JAL
        S.pc = 0x2d688
        return
end
EsoDoom.AotBlockInsnCounts[0x2d748] = 3

EsoDoom.AotBlocks[0x2d754] = function(S)
        -- 0x0002d754 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0002d758 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0002d75c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002d760 LW
        S.R10 = S.mem[(S.R10 + (0))] or 0
        -- 0x0002d764 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0002d768 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0002d76c SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0002d770 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0002d774 JAL
        S.R1 = 0x2d778
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x2d754] = 9

EsoDoom.AotBlocks[0x2d778] = function(S)
        -- 0x0002d778 LW
        S.R10 = S.mem[(S.R8 + (4))] or 0
        -- 0x0002d77c JAL
        S.R1 = 0x2d780
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x2d778] = 2

EsoDoom.AotBlocks[0x2d780] = function(S)
        -- 0x0002d780 LW
        S.R10 = S.mem[(S.R8 + (8))] or 0
        -- 0x0002d784 JAL
        S.R1 = 0x2d788
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x2d780] = 2

EsoDoom.AotBlocks[0x2d788] = function(S)
        -- 0x0002d788 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002d78c LW
        S.R9 = S.mem[(S.R8 + (12))] or 0
        -- 0x0002d790 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d794 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002d798 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d79c SB
        do local a = S.R2 + (15)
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
        -- 0x0002d7a0 JAL
        S.R1 = 0x2d7a4
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2d788] = 7

EsoDoom.AotBlocks[0x2d7a4] = function(S)
        -- 0x0002d7a4 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002d7a8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002d7ac BEQ
        if S.R10 == S.R0 then S.pc = 0x2d930 else S.pc = 0x2d7b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d7a4] = 3

EsoDoom.AotBlocks[0x2d7b0] = function(S)
        -- 0x0002d7b0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002d7b4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d7b8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 8), 0xFFFFFFFF)
        -- 0x0002d7bc ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d7c0 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002d7c4 SB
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
        -- 0x0002d7c8 JAL
        S.R1 = 0x2d7cc
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2d7b0] = 7

EsoDoom.AotBlocks[0x2d7cc] = function(S)
        -- 0x0002d7cc LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002d7d0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002d7d4 BEQ
        if S.R10 == S.R0 then S.pc = 0x2d958 else S.pc = 0x2d7d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d7cc] = 3

EsoDoom.AotBlocks[0x2d7d8] = function(S)
        -- 0x0002d7d8 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002d7dc ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d7e0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x0002d7e4 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d7e8 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002d7ec SB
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
        -- 0x0002d7f0 JAL
        S.R1 = 0x2d7f4
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2d7d8] = 7

EsoDoom.AotBlocks[0x2d7f4] = function(S)
        -- 0x0002d7f4 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002d7f8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002d7fc BEQ
        if S.R10 == S.R0 then S.pc = 0x2d980 else S.pc = 0x2d800 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d7f4] = 3

EsoDoom.AotBlocks[0x2d800] = function(S)
        -- 0x0002d800 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002d804 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d808 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R9, 24), 0xFFFFFFFF)
        -- 0x0002d80c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d810 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002d814 SB
        do local a = S.R2 + (15)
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
        -- 0x0002d818 JAL
        S.R1 = 0x2d81c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2d800] = 7

EsoDoom.AotBlocks[0x2d81c] = function(S)
        -- 0x0002d81c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002d820 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002d824 BEQ
        if S.R10 == S.R0 then S.pc = 0x2d9a8 else S.pc = 0x2d828 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d81c] = 3

EsoDoom.AotBlocks[0x2d828] = function(S)
        -- 0x0002d828 LW
        S.R14 = S.mem[(S.R3 + (-192))] or 0
        -- 0x0002d82c LW
        S.R9 = S.mem[(S.R8 + (16))] or 0
        -- 0x0002d830 LUI
        S.R15 = 0xba2e9000
        -- 0x0002d834 ADDI
        S.R15 = BitAnd((S.R15 + (-1117)), 0xFFFFFFFF)
        -- 0x0002d838 SUB
        S.R9 = BitAnd((S.R9 - S.R14), 0xFFFFFFFF)
        -- 0x0002d83c SRAI
        S.R9 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 3), 0xFFFFFFFF)
        -- 0x0002d840 MUL
        do local a = S.R9; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R9 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0002d844 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002d848 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d84c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d850 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002d854 SB
        do local a = S.R2 + (15)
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
        -- 0x0002d858 JAL
        S.R1 = 0x2d85c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2d828] = 13

EsoDoom.AotBlocks[0x2d85c] = function(S)
        -- 0x0002d85c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002d860 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002d864 BEQ
        if S.R10 == S.R0 then S.pc = 0x2d9d0 else S.pc = 0x2d868 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d85c] = 3

EsoDoom.AotBlocks[0x2d868] = function(S)
        -- 0x0002d868 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002d86c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d870 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 8), 0xFFFFFFFF)
        -- 0x0002d874 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d878 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002d87c SB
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
        -- 0x0002d880 JAL
        S.R1 = 0x2d884
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2d868] = 7

EsoDoom.AotBlocks[0x2d884] = function(S)
        -- 0x0002d884 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002d888 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002d88c BEQ
        if S.R10 == S.R0 then S.pc = 0x2d9f8 else S.pc = 0x2d890 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d884] = 3

EsoDoom.AotBlocks[0x2d890] = function(S)
        -- 0x0002d890 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002d894 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d898 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x0002d89c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d8a0 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002d8a4 SB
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
        -- 0x0002d8a8 JAL
        S.R1 = 0x2d8ac
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2d890] = 7

EsoDoom.AotBlocks[0x2d8a8] = function(S)
        -- 0x0002d8a8 JAL
        S.R1 = 0x2d8ac
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2d8a8] = 1

EsoDoom.AotBlocks[0x2d8ac] = function(S)
        -- 0x0002d8ac LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002d8b0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002d8b4 BEQ
        if S.R10 == S.R0 then S.pc = 0x2da20 else S.pc = 0x2d8b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d8ac] = 3

EsoDoom.AotBlocks[0x2d8b8] = function(S)
        -- 0x0002d8b8 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002d8bc ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d8c0 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R9, 24), 0xFFFFFFFF)
        -- 0x0002d8c4 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002d8c8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d8cc SB
        do local a = S.R2 + (15)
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
        -- 0x0002d8d0 JAL
        S.R1 = 0x2d8d4
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2d8b8] = 7

EsoDoom.AotBlocks[0x2d8d4] = function(S)
        -- 0x0002d8d4 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002d8d8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002d8dc BEQ
        if S.R10 == S.R0 then S.pc = 0x2da48 else S.pc = 0x2d8e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d8d4] = 3

EsoDoom.AotBlocks[0x2d8e0] = function(S)
        -- 0x0002d8e0 LW
        S.R10 = S.mem[(S.R8 + (20))] or 0
        -- 0x0002d8e4 JAL
        S.R1 = 0x2d8e8
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x2d8e0] = 2

EsoDoom.AotBlocks[0x2d8e8] = function(S)
        -- 0x0002d8e8 LW
        S.R10 = S.mem[(S.R8 + (24))] or 0
        -- 0x0002d8ec JAL
        S.R1 = 0x2d8f0
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x2d8e8] = 2

EsoDoom.AotBlocks[0x2d8f0] = function(S)
        -- 0x0002d8f0 LW
        S.R10 = S.mem[(S.R8 + (28))] or 0
        -- 0x0002d8f4 JAL
        S.R1 = 0x2d8f8
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x2d8f0] = 2

EsoDoom.AotBlocks[0x2d8f8] = function(S)
        -- 0x0002d8f8 LW
        S.R10 = S.mem[(S.R8 + (32))] or 0
        -- 0x0002d8fc JAL
        S.R1 = 0x2d900
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x2d8f8] = 2

EsoDoom.AotBlocks[0x2d900] = function(S)
        -- 0x0002d900 LW
        S.R10 = S.mem[(S.R8 + (36))] or 0
        -- 0x0002d904 JAL
        S.R1 = 0x2d908
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x2d900] = 2

EsoDoom.AotBlocks[0x2d908] = function(S)
        -- 0x0002d908 LW
        S.R10 = S.mem[(S.R8 + (40))] or 0
        -- 0x0002d90c JAL
        S.R1 = 0x2d910
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x2d908] = 2

EsoDoom.AotBlocks[0x2d910] = function(S)
        -- 0x0002d910 LW
        S.R10 = S.mem[(S.R8 + (44))] or 0
        -- 0x0002d914 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002d918 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002d91c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002d920 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002d924 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002d928 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002d92c JAL
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x2d910] = 8

EsoDoom.AotBlocks[0x2d930] = function(S)
        -- 0x0002d930 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002d934 LUI
        S.R10 = 0x69000
        -- 0x0002d938 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x0002d93c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002d940 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002d944 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d948 JAL
        S.R1 = 0x2d94c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2d930] = 7

EsoDoom.AotBlocks[0x2d94c] = function(S)
        -- 0x0002d94c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d950 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002d954 JAL
        S.pc = 0x2d7b0
        return
end
EsoDoom.AotBlockInsnCounts[0x2d94c] = 3

EsoDoom.AotBlocks[0x2d958] = function(S)
        -- 0x0002d958 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002d95c LUI
        S.R10 = 0x69000
        -- 0x0002d960 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x0002d964 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002d968 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002d96c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d970 JAL
        S.R1 = 0x2d974
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2d958] = 7

EsoDoom.AotBlocks[0x2d974] = function(S)
        -- 0x0002d974 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d978 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002d97c JAL
        S.pc = 0x2d7d8
        return
end
EsoDoom.AotBlockInsnCounts[0x2d974] = 3

EsoDoom.AotBlocks[0x2d980] = function(S)
        -- 0x0002d980 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002d984 LUI
        S.R10 = 0x69000
        -- 0x0002d988 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x0002d98c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002d990 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002d994 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d998 JAL
        S.R1 = 0x2d99c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2d980] = 7

EsoDoom.AotBlocks[0x2d99c] = function(S)
        -- 0x0002d99c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d9a0 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002d9a4 JAL
        S.pc = 0x2d800
        return
end
EsoDoom.AotBlockInsnCounts[0x2d99c] = 3

EsoDoom.AotBlocks[0x2d9a8] = function(S)
        -- 0x0002d9a8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002d9ac LUI
        S.R10 = 0x69000
        -- 0x0002d9b0 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x0002d9b4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002d9b8 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002d9bc ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d9c0 JAL
        S.R1 = 0x2d9c4
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2d9a8] = 7

EsoDoom.AotBlocks[0x2d9c4] = function(S)
        -- 0x0002d9c4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d9c8 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002d9cc JAL
        S.pc = 0x2d828
        return
end
EsoDoom.AotBlockInsnCounts[0x2d9c4] = 3

EsoDoom.AotBlocks[0x2d9d0] = function(S)
        -- 0x0002d9d0 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002d9d4 LUI
        S.R10 = 0x69000
        -- 0x0002d9d8 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x0002d9dc LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002d9e0 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002d9e4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d9e8 JAL
        S.R1 = 0x2d9ec
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2d9d0] = 7

EsoDoom.AotBlocks[0x2d9ec] = function(S)
        -- 0x0002d9ec ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d9f0 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002d9f4 JAL
        S.pc = 0x2d868
        return
end
EsoDoom.AotBlockInsnCounts[0x2d9ec] = 3

EsoDoom.AotBlocks[0x2d9f8] = function(S)
        -- 0x0002d9f8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002d9fc LUI
        S.R10 = 0x69000
        -- 0x0002da00 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x0002da04 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002da08 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002da0c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002da10 JAL
        S.R1 = 0x2da14
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2d9f8] = 7

EsoDoom.AotBlocks[0x2da14] = function(S)
        -- 0x0002da14 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002da18 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002da1c JAL
        S.pc = 0x2d890
        return
end
EsoDoom.AotBlockInsnCounts[0x2da14] = 3

EsoDoom.AotBlocks[0x2da20] = function(S)
        -- 0x0002da20 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002da24 LUI
        S.R10 = 0x69000
        -- 0x0002da28 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x0002da2c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002da30 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002da34 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002da38 JAL
        S.R1 = 0x2da3c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2da20] = 7

EsoDoom.AotBlocks[0x2da3c] = function(S)
        -- 0x0002da3c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002da40 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002da44 JAL
        S.pc = 0x2d8b8
        return
end
EsoDoom.AotBlockInsnCounts[0x2da3c] = 3

EsoDoom.AotBlocks[0x2da48] = function(S)
        -- 0x0002da48 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002da4c LUI
        S.R10 = 0x69000
        -- 0x0002da50 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x0002da54 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002da58 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002da5c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002da60 JAL
        S.R1 = 0x2da64
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2da48] = 7

EsoDoom.AotBlocks[0x2da64] = function(S)
        -- 0x0002da64 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002da68 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002da6c JAL
        S.pc = 0x2d8e0
        return
end
EsoDoom.AotBlockInsnCounts[0x2da64] = 3

EsoDoom.AotBlocks[0x2da70] = function(S)
        -- 0x0002da70 LW
        S.R10 = S.mem[(S.R3 + (-280))] or 0
        -- 0x0002da74 BEQ
        if S.R10 == S.R0 then S.pc = 0x2da7c else S.pc = 0x2da78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2da70] = 2

EsoDoom.AotBlocks[0x2da78] = function(S)
        -- 0x0002da78 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2da78] = 1

EsoDoom.AotBlocks[0x2da7c] = function(S)
        -- 0x0002da7c LW
        S.R10 = S.mem[(S.R3 + (-1004))] or 0
        -- 0x0002da80 LUI
        S.R11 = 0x69000
        -- 0x0002da84 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0002da88 ADDI
        S.R11 = BitAnd((S.R11 + (1948)), 0xFFFFFFFF)
        -- 0x0002da8c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002da90 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0002da94 JAL
        S.R1 = 0x2da98
        S.pc = 0x1f2f8
        return
end
EsoDoom.AotBlockInsnCounts[0x2da7c] = 7

EsoDoom.AotBlocks[0x2da98] = function(S)
        -- 0x0002da98 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002da9c SW
        S.mem[(S.R3 + (-280))] = S.R10
        -- 0x0002daa0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002daa4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2da98] = 4

EsoDoom.AotBlocks[0x2daa8] = function(S)
        -- 0x0002daa8 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x0002daac SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x0002dab0 LW
        S.R15 = S.mem[(S.R3 + (-284))] or 0
        -- 0x0002dab4 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x0002dab8 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x0002dabc SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x0002dac0 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002dac4 BEQ
        if S.R15 == S.R0 then S.pc = 0x2db14 else S.pc = 0x2dac8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2daa8] = 8

EsoDoom.AotBlocks[0x2dac8] = function(S)
        -- 0x0002dac8 LUI
        S.R12 = 0x69000
        -- 0x0002dacc ADDI
        S.R10 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002dad0 ADDI
        S.R12 = BitAnd((S.R12 + (1960)), 0xFFFFFFFF)
        -- 0x0002dad4 ADDI
        S.R11 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0002dad8 JAL
        S.R1 = 0x2dadc
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x2dac8] = 5

EsoDoom.AotBlocks[0x2dadc] = function(S)
        -- 0x0002dadc LW
        S.R13 = S.mem[(S.R3 + (-1004))] or 0
        -- 0x0002dae0 LW
        S.R11 = S.mem[(S.R3 + (-288))] or 0
        -- 0x0002dae4 LW
        S.R10 = S.mem[(S.R3 + (-284))] or 0
        -- 0x0002dae8 LUI
        S.R12 = 0x69000
        -- 0x0002daec ADDI
        S.R14 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002daf0 ADDI
        S.R12 = BitAnd((S.R12 + (1976)), 0xFFFFFFFF)
        -- 0x0002daf4 JAL
        S.R1 = 0x2daf8
        S.pc = 0x1f4a0
        return
end
EsoDoom.AotBlockInsnCounts[0x2dadc] = 7

EsoDoom.AotBlocks[0x2daf8] = function(S)
        -- 0x0002daf8 LW
        S.R10 = S.mem[(S.R3 + (-284))] or 0
        -- 0x0002dafc LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0002db00 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0002db04 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x0002db08 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x0002db0c ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0002db10 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2daf8] = 7

EsoDoom.AotBlocks[0x2db14] = function(S)
        -- 0x0002db14 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0002db18 LW
        S.R10 = S.mem[(S.R3 + (-1004))] or 0
        -- 0x0002db1c JAL
        S.R1 = 0x2db20
        S.pc = 0x549fc
        return
end
EsoDoom.AotBlockInsnCounts[0x2db14] = 3

EsoDoom.AotBlocks[0x2db20] = function(S)
        -- 0x0002db20 ADDI
        S.R10 = BitAnd((S.R10 + (32)), 0xFFFFFFFF)
        -- 0x0002db24 SW
        S.mem[(S.R3 + (-288))] = S.R10
        -- 0x0002db28 JAL
        S.R1 = 0x2db2c
        S.pc = 0x4bc18
        return
end
EsoDoom.AotBlockInsnCounts[0x2db20] = 3

EsoDoom.AotBlocks[0x2db2c] = function(S)
        -- 0x0002db2c LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002db30 SW
        S.mem[(S.R3 + (-284))] = S.R10
        -- 0x0002db34 JAL
        S.pc = 0x2dac8
        return
end
EsoDoom.AotBlockInsnCounts[0x2db2c] = 3

EsoDoom.AotBlocks[0x2db38] = function(S)
        -- 0x0002db38 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x0002db3c SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x0002db40 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x0002db44 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x0002db48 SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x0002db4c SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x0002db50 SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x0002db54 SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x0002db58 SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x0002db5c SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x0002db60 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002db64 BEQ
        if S.R15 == S.R0 then S.pc = 0x2df64 else S.pc = 0x2db68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2db38] = 12

EsoDoom.AotBlocks[0x2db68] = function(S)
        -- 0x0002db68 LUI
        S.R14 = 0x69000
        -- 0x0002db6c ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002db70 ADDI
        S.R23 = BitAnd((S.R14 + (1836)), 0xFFFFFFFF)
        -- 0x0002db74 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002db78 ADDI
        S.R8 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002db7c ADDI
        S.R22 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002db80 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002db84 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002db88 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002db8c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002db90 SB
        do local a = S.R2 + (16)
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
        -- 0x0002db94 JAL
        S.R1 = 0x2db98
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2db68] = 12

EsoDoom.AotBlocks[0x2db80] = function(S)
        -- 0x0002db80 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002db84 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002db88 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002db8c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002db90 SB
        do local a = S.R2 + (16)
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
        -- 0x0002db94 JAL
        S.R1 = 0x2db98
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2db80] = 6

EsoDoom.AotBlocks[0x2db98] = function(S)
        -- 0x0002db98 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002db9c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002dba0 BEQ
        if S.R10 == S.R0 then S.pc = 0x2ddec else S.pc = 0x2dba4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2db98] = 3

EsoDoom.AotBlocks[0x2dba4] = function(S)
        -- 0x0002dba4 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0002dba8 ADD
        S.R15 = BitAnd((S.R20 + S.R9), 0xFFFFFFFF)
        -- 0x0002dbac LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002dbb0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x2db80 else S.pc = 0x2dbb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2dba4] = 4

EsoDoom.AotBlocks[0x2dbb4] = function(S)
        -- 0x0002dbb4 ADDI
        S.R15 = BitAnd((S.R0 + (23)), 0xFFFFFFFF)
        -- 0x0002dbb8 BLT
        do local a = S.R15; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2dbf8 else S.pc = 0x2dbbc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2dbb4] = 2

EsoDoom.AotBlocks[0x2dbbc] = function(S)
        -- 0x0002dbbc LUI
        S.R21 = 0x69000
        -- 0x0002dbc0 ADDI
        S.R21 = BitAnd((S.R21 + (1836)), 0xFFFFFFFF)
        -- 0x0002dbc4 ADDI
        S.R23 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002dbc8 ADDI
        S.R20 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x0002dbcc LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002dbd0 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002dbd4 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002dbd8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002dbdc SB
        do local a = S.R2 + (16)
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
        -- 0x0002dbe0 JAL
        S.R1 = 0x2dbe4
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2dbbc] = 10

EsoDoom.AotBlocks[0x2dbcc] = function(S)
        -- 0x0002dbcc LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002dbd0 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002dbd4 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002dbd8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002dbdc SB
        do local a = S.R2 + (16)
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
        -- 0x0002dbe0 JAL
        S.R1 = 0x2dbe4
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2dbcc] = 6

EsoDoom.AotBlocks[0x2dbe4] = function(S)
        -- 0x0002dbe4 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002dbe8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002dbec BEQ
        if S.R10 == S.R0 then S.pc = 0x2de1c else S.pc = 0x2dbf0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2dbe4] = 3

EsoDoom.AotBlocks[0x2dbf0] = function(S)
        -- 0x0002dbf0 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0002dbf4 BNE
        if S.R9 ~= S.R20 then S.pc = 0x2dbcc else S.pc = 0x2dbf8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2dbf0] = 2

EsoDoom.AotBlocks[0x2dbf8] = function(S)
        -- 0x0002dbf8 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x0002dbfc SW
        S.mem[(S.R8 + (4))] = S.R0
        -- 0x0002dc00 SW
        S.mem[(S.R8 + (8))] = S.R0
        -- 0x0002dc04 SW
        S.mem[(S.R8 + (12))] = S.R0
        -- 0x0002dc08 JAL
        S.R1 = 0x2dc0c
        S.pc = 0x18dd0
        return
end
EsoDoom.AotBlockInsnCounts[0x2dbf8] = 5

EsoDoom.AotBlocks[0x2dc0c] = function(S)
        -- 0x0002dc0c LUI
        S.R12 = 0x69000
        -- 0x0002dc10 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002dc14 ADDI
        S.R12 = BitAnd((S.R12 + (1984)), 0xFFFFFFFF)
        -- 0x0002dc18 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002dc1c ADDI
        S.R11 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0002dc20 LUI
        S.R9 = 0x69000
        -- 0x0002dc24 JAL
        S.R1 = 0x2dc28
        S.pc = 0x1f4a0
        return
end
EsoDoom.AotBlockInsnCounts[0x2dc0c] = 7

EsoDoom.AotBlocks[0x2dc28] = function(S)
        -- 0x0002dc28 ADDI
        S.R9 = BitAnd((S.R9 + (1836)), 0xFFFFFFFF)
        -- 0x0002dc2c ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002dc30 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002dc34 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002dc38 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002dc3c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002dc40 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002dc44 SB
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
        -- 0x0002dc48 JAL
        S.R1 = 0x2dc4c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2dc28] = 9

EsoDoom.AotBlocks[0x2dc30] = function(S)
        -- 0x0002dc30 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002dc34 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002dc38 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002dc3c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002dc40 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002dc44 SB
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
        -- 0x0002dc48 JAL
        S.R1 = 0x2dc4c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2dc30] = 7

EsoDoom.AotBlocks[0x2dc4c] = function(S)
        -- 0x0002dc4c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002dc50 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002dc54 BEQ
        if S.R10 == S.R0 then S.pc = 0x2ddc0 else S.pc = 0x2dc58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2dc4c] = 3

EsoDoom.AotBlocks[0x2dc58] = function(S)
        -- 0x0002dc58 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0002dc5c ADDI
        S.R15 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002dc60 BNE
        if S.R15 ~= S.R8 then S.pc = 0x2dc30 else S.pc = 0x2dc64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2dc58] = 3

EsoDoom.AotBlocks[0x2dc64] = function(S)
        -- 0x0002dc64 LW
        S.R15 = S.mem[(S.R3 + (-716))] or 0
        -- 0x0002dc68 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002dc6c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002dc70 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002dc74 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002dc78 SB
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
        -- 0x0002dc7c JAL
        S.R1 = 0x2dc80
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2dc64] = 7

EsoDoom.AotBlocks[0x2dc80] = function(S)
        -- 0x0002dc80 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002dc84 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002dc88 BEQ
        if S.R10 == S.R0 then S.pc = 0x2de74 else S.pc = 0x2dc8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2dc80] = 3

EsoDoom.AotBlocks[0x2dc8c] = function(S)
        -- 0x0002dc8c LW
        S.R15 = S.mem[(S.R3 + (-724))] or 0
        -- 0x0002dc90 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002dc94 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002dc98 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002dc9c ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002dca0 SB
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
        -- 0x0002dca4 JAL
        S.R1 = 0x2dca8
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2dc8c] = 7

EsoDoom.AotBlocks[0x2dca8] = function(S)
        -- 0x0002dca8 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002dcac OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002dcb0 BEQ
        if S.R10 == S.R0 then S.pc = 0x2de9c else S.pc = 0x2dcb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2dca8] = 3

EsoDoom.AotBlocks[0x2dcb4] = function(S)
        -- 0x0002dcb4 LW
        S.R15 = S.mem[(S.R3 + (-728))] or 0
        -- 0x0002dcb8 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002dcbc ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002dcc0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002dcc4 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002dcc8 SB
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
        -- 0x0002dccc JAL
        S.R1 = 0x2dcd0
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2dcb4] = 7

EsoDoom.AotBlocks[0x2dcd0] = function(S)
        -- 0x0002dcd0 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002dcd4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002dcd8 BEQ
        if S.R10 == S.R0 then S.pc = 0x2dec4 else S.pc = 0x2dcdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2dcd0] = 3

EsoDoom.AotBlocks[0x2dcdc] = function(S)
        -- 0x0002dcdc LUI
        S.R8 = 0x498000
        -- 0x0002dce0 ADDI
        S.R8 = BitAnd((S.R8 + (980)), 0xFFFFFFFF)
        -- 0x0002dce4 ADDI
        S.R9 = BitAnd((S.R8 + (16)), 0xFFFFFFFF)
        -- 0x0002dce8 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002dcec LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002dcf0 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002dcf4 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002dcf8 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002dcfc SB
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
        -- 0x0002dd00 JAL
        S.R1 = 0x2dd04
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2dcdc] = 10

EsoDoom.AotBlocks[0x2dce8] = function(S)
        -- 0x0002dce8 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002dcec LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002dcf0 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002dcf4 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002dcf8 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002dcfc SB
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
        -- 0x0002dd00 JAL
        S.R1 = 0x2dd04
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2dce8] = 7

EsoDoom.AotBlocks[0x2dd04] = function(S)
        -- 0x0002dd04 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002dd08 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002dd0c BEQ
        if S.R10 == S.R0 then S.pc = 0x2de44 else S.pc = 0x2dd10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2dd04] = 3

EsoDoom.AotBlocks[0x2dd10] = function(S)
        -- 0x0002dd10 ADDI
        S.R8 = BitAnd((S.R8 + (4)), 0xFFFFFFFF)
        -- 0x0002dd14 BNE
        if S.R9 ~= S.R8 then S.pc = 0x2dce8 else S.pc = 0x2dd18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2dd10] = 2

EsoDoom.AotBlocks[0x2dd18] = function(S)
        -- 0x0002dd18 LH
        do local a = S.R3 + (-110); local m = a % 4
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
        -- 0x0002dd1c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002dd20 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002dd24 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002dd28 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002dd2c SB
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
        -- 0x0002dd30 JAL
        S.R1 = 0x2dd34
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2dd18] = 7

EsoDoom.AotBlocks[0x2dd34] = function(S)
        -- 0x0002dd34 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002dd38 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002dd3c BEQ
        if S.R10 == S.R0 then S.pc = 0x2deec else S.pc = 0x2dd40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2dd34] = 3

EsoDoom.AotBlocks[0x2dd40] = function(S)
        -- 0x0002dd40 LW
        S.R15 = S.mem[(S.R3 + (-112))] or 0
        -- 0x0002dd44 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002dd48 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002dd4c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 8), 0xFFFFFFFF)
        -- 0x0002dd50 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002dd54 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002dd58 SB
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
        -- 0x0002dd5c JAL
        S.R1 = 0x2dd60
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2dd40] = 8

EsoDoom.AotBlocks[0x2dd60] = function(S)
        -- 0x0002dd60 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002dd64 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002dd68 BEQ
        if S.R10 == S.R0 then S.pc = 0x2df14 else S.pc = 0x2dd6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2dd60] = 3

EsoDoom.AotBlocks[0x2dd6c] = function(S)
        -- 0x0002dd6c LW
        S.R15 = S.mem[(S.R3 + (-112))] or 0
        -- 0x0002dd70 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002dd74 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002dd78 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002dd7c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002dd80 SB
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
        -- 0x0002dd84 JAL
        S.R1 = 0x2dd88
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2dd6c] = 7

EsoDoom.AotBlocks[0x2dd88] = function(S)
        -- 0x0002dd88 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002dd8c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002dd90 BEQ
        if S.R10 == S.R0 then S.pc = 0x2df3c else S.pc = 0x2dd94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2dd88] = 3

EsoDoom.AotBlocks[0x2dd94] = function(S)
        -- 0x0002dd94 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0002dd98 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x0002dd9c LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x0002dda0 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x0002dda4 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x0002dda8 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x0002ddac LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x0002ddb0 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x0002ddb4 LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002ddb8 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0002ddbc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2dd94] = 11

EsoDoom.AotBlocks[0x2ddc0] = function(S)
        -- 0x0002ddc0 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002ddc4 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002ddc8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ddcc LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002ddd0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002ddd4 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0002ddd8 JAL
        S.R1 = 0x2dddc
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2ddc0] = 7

EsoDoom.AotBlocks[0x2dddc] = function(S)
        -- 0x0002dddc ADDI
        S.R15 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002dde0 SW
        S.mem[(S.R3 + (-276))] = S.R21
        -- 0x0002dde4 BNE
        if S.R15 ~= S.R8 then S.pc = 0x2dc30 else S.pc = 0x2dde8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2dddc] = 3

EsoDoom.AotBlocks[0x2dde8] = function(S)
        -- 0x0002dde8 JAL
        S.pc = 0x2dc64
        return
end
EsoDoom.AotBlockInsnCounts[0x2dde8] = 1

EsoDoom.AotBlocks[0x2ddec] = function(S)
        -- 0x0002ddec LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002ddf0 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002ddf4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ddf8 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002ddfc ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0002de00 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0002de04 JAL
        S.R1 = 0x2de08
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2ddec] = 7

EsoDoom.AotBlocks[0x2de08] = function(S)
        -- 0x0002de08 ADD
        S.R15 = BitAnd((S.R20 + S.R9), 0xFFFFFFFF)
        -- 0x0002de0c SW
        S.mem[(S.R3 + (-276))] = S.R22
        -- 0x0002de10 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002de14 BNE
        if S.R15 ~= S.R0 then S.pc = 0x2db80 else S.pc = 0x2de18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2de08] = 4

EsoDoom.AotBlocks[0x2de18] = function(S)
        -- 0x0002de18 JAL
        S.pc = 0x2dbb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2de18] = 1

EsoDoom.AotBlocks[0x2de1c] = function(S)
        -- 0x0002de1c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002de20 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002de24 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002de28 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002de2c ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0002de30 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0002de34 JAL
        S.R1 = 0x2de38
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2de1c] = 7

EsoDoom.AotBlocks[0x2de38] = function(S)
        -- 0x0002de38 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x0002de3c BNE
        if S.R9 ~= S.R20 then S.pc = 0x2dbcc else S.pc = 0x2de40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2de38] = 2

EsoDoom.AotBlocks[0x2de40] = function(S)
        -- 0x0002de40 JAL
        S.pc = 0x2dbf8
        return
end
EsoDoom.AotBlockInsnCounts[0x2de40] = 1

EsoDoom.AotBlocks[0x2de44] = function(S)
        -- 0x0002de44 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002de48 LUI
        S.R10 = 0x69000
        -- 0x0002de4c ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x0002de50 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002de54 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002de58 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002de5c JAL
        S.R1 = 0x2de60
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2de44] = 7

EsoDoom.AotBlocks[0x2de60] = function(S)
        -- 0x0002de60 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002de64 ADDI
        S.R8 = BitAnd((S.R8 + (4)), 0xFFFFFFFF)
        -- 0x0002de68 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002de6c BNE
        if S.R9 ~= S.R8 then S.pc = 0x2dce8 else S.pc = 0x2de70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2de60] = 4

EsoDoom.AotBlocks[0x2de70] = function(S)
        -- 0x0002de70 JAL
        S.pc = 0x2dd18
        return
end
EsoDoom.AotBlockInsnCounts[0x2de70] = 1

EsoDoom.AotBlocks[0x2de74] = function(S)
        -- 0x0002de74 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002de78 LUI
        S.R10 = 0x69000
        -- 0x0002de7c ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x0002de80 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002de84 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002de88 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002de8c JAL
        S.R1 = 0x2de90
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2de74] = 7

EsoDoom.AotBlocks[0x2de90] = function(S)
        -- 0x0002de90 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002de94 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002de98 JAL
        S.pc = 0x2dc8c
        return
end
EsoDoom.AotBlockInsnCounts[0x2de90] = 3

EsoDoom.AotBlocks[0x2de9c] = function(S)
        -- 0x0002de9c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002dea0 LUI
        S.R10 = 0x69000
        -- 0x0002dea4 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x0002dea8 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002deac ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002deb0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002deb4 JAL
        S.R1 = 0x2deb8
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2de9c] = 7

EsoDoom.AotBlocks[0x2deb8] = function(S)
        -- 0x0002deb8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002debc SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002dec0 JAL
        S.pc = 0x2dcb4
        return
end
EsoDoom.AotBlockInsnCounts[0x2deb8] = 3

EsoDoom.AotBlocks[0x2dec4] = function(S)
        -- 0x0002dec4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002dec8 LUI
        S.R10 = 0x69000
        -- 0x0002decc ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x0002ded0 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002ded4 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002ded8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002dedc JAL
        S.R1 = 0x2dee0
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2dec4] = 7

EsoDoom.AotBlocks[0x2dee0] = function(S)
        -- 0x0002dee0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002dee4 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002dee8 JAL
        S.pc = 0x2dcdc
        return
end
EsoDoom.AotBlockInsnCounts[0x2dee0] = 3

EsoDoom.AotBlocks[0x2deec] = function(S)
        -- 0x0002deec LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002def0 LUI
        S.R10 = 0x69000
        -- 0x0002def4 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x0002def8 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002defc ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002df00 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002df04 JAL
        S.R1 = 0x2df08
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2deec] = 7

EsoDoom.AotBlocks[0x2df08] = function(S)
        -- 0x0002df08 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002df0c SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002df10 JAL
        S.pc = 0x2dd40
        return
end
EsoDoom.AotBlockInsnCounts[0x2df08] = 3

EsoDoom.AotBlocks[0x2df14] = function(S)
        -- 0x0002df14 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002df18 LUI
        S.R10 = 0x69000
        -- 0x0002df1c ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x0002df20 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002df24 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002df28 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002df2c JAL
        S.R1 = 0x2df30
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2df14] = 7

EsoDoom.AotBlocks[0x2df30] = function(S)
        -- 0x0002df30 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002df34 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002df38 JAL
        S.pc = 0x2dd6c
        return
end
EsoDoom.AotBlockInsnCounts[0x2df30] = 3

EsoDoom.AotBlocks[0x2df3c] = function(S)
        -- 0x0002df3c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002df40 LUI
        S.R10 = 0x69000
        -- 0x0002df44 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x0002df48 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002df4c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002df50 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002df54 JAL
        S.R1 = 0x2df58
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2df3c] = 7

EsoDoom.AotBlocks[0x2df58] = function(S)
        -- 0x0002df58 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002df5c SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002df60 JAL
        S.pc = 0x2dd94
        return
end
EsoDoom.AotBlockInsnCounts[0x2df58] = 3

EsoDoom.AotBlocks[0x2df64] = function(S)
        -- 0x0002df64 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002df68 ADDI
        S.R8 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002df6c JAL
        S.pc = 0x2dbbc
        return
end
EsoDoom.AotBlockInsnCounts[0x2df64] = 3

EsoDoom.AotBlocks[0x2df70] = function(S)
        -- 0x0002df70 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x0002df74 SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x0002df78 LUI
        S.R19 = 0x69000
        -- 0x0002df7c SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x0002df80 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x0002df84 SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x0002df88 SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x0002df8c SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x0002df90 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x0002df94 ADDI
        S.R19 = BitAnd((S.R19 + (1884)), 0xFFFFFFFF)
        -- 0x0002df98 ADDI
        S.R8 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x0002df9c ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002dfa0 JAL
        S.pc = 0x2dfac
        return
end
EsoDoom.AotBlockInsnCounts[0x2df70] = 13

EsoDoom.AotBlocks[0x2dfa4] = function(S)
        -- 0x0002dfa4 ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x0002dfa8 BEQ
        if S.R8 == S.R0 then S.pc = 0x2dff0 else S.pc = 0x2dfac end
        return
end
EsoDoom.AotBlockInsnCounts[0x2dfa4] = 2

EsoDoom.AotBlocks[0x2dfac] = function(S)
        -- 0x0002dfac LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002dfb0 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002dfb4 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002dfb8 ADDI
        S.R10 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002dfbc JAL
        S.R1 = 0x2dfc0
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2dfac] = 5

EsoDoom.AotBlocks[0x2dfc0] = function(S)
        -- 0x0002dfc0 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002dfc4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002dfc8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x2dfa4 else S.pc = 0x2dfcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2dfc0] = 3

EsoDoom.AotBlocks[0x2dfcc] = function(S)
        -- 0x0002dfcc LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002dfd0 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002dfd4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002dfd8 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002dfdc ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0002dfe0 ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x0002dfe4 JAL
        S.R1 = 0x2dfe8
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2dfcc] = 7

EsoDoom.AotBlocks[0x2dfe8] = function(S)
        -- 0x0002dfe8 SW
        S.mem[(S.R3 + (-276))] = S.R21
        -- 0x0002dfec BNE
        if S.R8 ~= S.R0 then S.pc = 0x2dfac else S.pc = 0x2dff0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2dfe8] = 2

EsoDoom.AotBlocks[0x2dff0] = function(S)
        -- 0x0002dff0 LUI
        S.R19 = 0x69000
        -- 0x0002dff4 ADDI
        S.R19 = BitAnd((S.R19 + (1884)), 0xFFFFFFFF)
        -- 0x0002dff8 ADDI
        S.R8 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002dffc ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e000 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e004 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e008 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e00c ADDI
        S.R10 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002e010 JAL
        S.R1 = 0x2e014
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2dff0] = 9

EsoDoom.AotBlocks[0x2e000] = function(S)
        -- 0x0002e000 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e004 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e008 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e00c ADDI
        S.R10 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002e010 JAL
        S.R1 = 0x2e014
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2e000] = 5

EsoDoom.AotBlocks[0x2e014] = function(S)
        -- 0x0002e014 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e018 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e01c BEQ
        if S.R10 == S.R0 then S.pc = 0x2e098 else S.pc = 0x2e020 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e014] = 3

EsoDoom.AotBlocks[0x2e020] = function(S)
        -- 0x0002e020 LBU
        do local a = S.R2 + (16); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002e024 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0002e028 SB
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
        -- 0x0002e02c ADDI
        S.R15 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002e030 BNE
        if S.R15 ~= S.R8 then S.pc = 0x2e000 else S.pc = 0x2e034 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e020] = 5

EsoDoom.AotBlocks[0x2e034] = function(S)
        -- 0x0002e034 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x0002e038 SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x0002e03c SW
        S.mem[(S.R2 + (24))] = S.R0
        -- 0x0002e040 SW
        S.mem[(S.R2 + (28))] = S.R0
        -- 0x0002e044 JAL
        S.R1 = 0x2e048
        S.pc = 0x18dd0
        return
end
EsoDoom.AotBlockInsnCounts[0x2e034] = 5

EsoDoom.AotBlocks[0x2e048] = function(S)
        -- 0x0002e048 LUI
        S.R12 = 0x69000
        -- 0x0002e04c ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002e050 ADDI
        S.R11 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0002e054 ADDI
        S.R10 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002e058 ADDI
        S.R12 = BitAnd((S.R12 + (1984)), 0xFFFFFFFF)
        -- 0x0002e05c JAL
        S.R1 = 0x2e060
        S.pc = 0x1f4a0
        return
end
EsoDoom.AotBlockInsnCounts[0x2e048] = 6

EsoDoom.AotBlocks[0x2e060] = function(S)
        -- 0x0002e060 ADDI
        S.R11 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002e064 ADDI
        S.R10 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002e068 JAL
        S.R1 = 0x2e06c
        S.pc = 0x54a88
        return
end
EsoDoom.AotBlockInsnCounts[0x2e060] = 3

EsoDoom.AotBlocks[0x2e06c] = function(S)
        -- 0x0002e06c BEQ
        if S.R10 == S.R0 then S.pc = 0x2e0cc else S.pc = 0x2e070 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e06c] = 1

EsoDoom.AotBlocks[0x2e070] = function(S)
        -- 0x0002e070 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002e074 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0002e078 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x0002e07c LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x0002e080 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x0002e084 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x0002e088 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x0002e08c LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x0002e090 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0002e094 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e070] = 10

EsoDoom.AotBlocks[0x2e074] = function(S)
        -- 0x0002e074 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0002e078 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x0002e07c LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x0002e080 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x0002e084 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x0002e088 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x0002e08c LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x0002e090 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0002e094 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e074] = 9

EsoDoom.AotBlocks[0x2e098] = function(S)
        -- 0x0002e098 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002e09c ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002e0a0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e0a4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002e0a8 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0002e0ac ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0002e0b0 JAL
        S.R1 = 0x2e0b4
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2e098] = 7

EsoDoom.AotBlocks[0x2e0b4] = function(S)
        -- 0x0002e0b4 LBU
        do local a = S.R2 + (16); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002e0b8 SW
        S.mem[(S.R3 + (-276))] = S.R21
        -- 0x0002e0bc SB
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
        -- 0x0002e0c0 ADDI
        S.R15 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002e0c4 BNE
        if S.R8 ~= S.R15 then S.pc = 0x2e000 else S.pc = 0x2e0c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e0b4] = 5

EsoDoom.AotBlocks[0x2e0c8] = function(S)
        -- 0x0002e0c8 JAL
        S.pc = 0x2e034
        return
end
EsoDoom.AotBlockInsnCounts[0x2e0c8] = 1

EsoDoom.AotBlocks[0x2e0cc] = function(S)
        -- 0x0002e0cc LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e0d0 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e0d4 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002e0d8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e0dc JAL
        S.R1 = 0x2e0e0
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2e0cc] = 5

EsoDoom.AotBlocks[0x2e0e0] = function(S)
        -- 0x0002e0e0 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e0e4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e0e8 BEQ
        if S.R10 == S.R0 then S.pc = 0x2e240 else S.pc = 0x2e0ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e0e0] = 3

EsoDoom.AotBlocks[0x2e0ec] = function(S)
        -- 0x0002e0ec LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002e0f0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e0f4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e0f8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e0fc ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002e100 SW
        S.mem[(S.R3 + (-716))] = S.R14
        -- 0x0002e104 JAL
        S.R1 = 0x2e108
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2e0ec] = 7

EsoDoom.AotBlocks[0x2e108] = function(S)
        -- 0x0002e108 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e10c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e110 BEQ
        if S.R10 == S.R0 then S.pc = 0x2e308 else S.pc = 0x2e114 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e108] = 3

EsoDoom.AotBlocks[0x2e114] = function(S)
        -- 0x0002e114 LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002e118 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e11c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e120 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e124 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002e128 SW
        S.mem[(S.R3 + (-724))] = S.R14
        -- 0x0002e12c JAL
        S.R1 = 0x2e130
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2e114] = 7

EsoDoom.AotBlocks[0x2e130] = function(S)
        -- 0x0002e130 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e134 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e138 BEQ
        if S.R10 == S.R0 then S.pc = 0x2e2e0 else S.pc = 0x2e13c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e130] = 3

EsoDoom.AotBlocks[0x2e13c] = function(S)
        -- 0x0002e13c LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002e140 LUI
        S.R8 = 0x498000
        -- 0x0002e144 ADDI
        S.R8 = BitAnd((S.R8 + (980)), 0xFFFFFFFF)
        -- 0x0002e148 ADDI
        S.R19 = BitAnd((S.R8 + (16)), 0xFFFFFFFF)
        -- 0x0002e14c SW
        S.mem[(S.R3 + (-728))] = S.R14
        -- 0x0002e150 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e154 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e158 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e15c ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002e160 JAL
        S.R1 = 0x2e164
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2e13c] = 10

EsoDoom.AotBlocks[0x2e150] = function(S)
        -- 0x0002e150 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e154 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e158 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e15c ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002e160 JAL
        S.R1 = 0x2e164
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2e150] = 5

EsoDoom.AotBlocks[0x2e164] = function(S)
        -- 0x0002e164 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e168 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e16c BEQ
        if S.R10 == S.R0 then S.pc = 0x2e208 else S.pc = 0x2e170 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e164] = 3

EsoDoom.AotBlocks[0x2e170] = function(S)
        -- 0x0002e170 LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002e174 ADDI
        S.R8 = BitAnd((S.R8 + (4)), 0xFFFFFFFF)
        -- 0x0002e178 SW
        S.mem[(S.R8 + (-4))] = S.R15
        -- 0x0002e17c BNE
        if S.R19 ~= S.R8 then S.pc = 0x2e150 else S.pc = 0x2e180 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e170] = 4

EsoDoom.AotBlocks[0x2e180] = function(S)
        -- 0x0002e180 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e184 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e188 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e18c ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002e190 JAL
        S.R1 = 0x2e194
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2e180] = 5

EsoDoom.AotBlocks[0x2e194] = function(S)
        -- 0x0002e194 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e198 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e19c BEQ
        if S.R10 == S.R0 then S.pc = 0x2e2b8 else S.pc = 0x2e1a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e194] = 3

EsoDoom.AotBlocks[0x2e1a0] = function(S)
        -- 0x0002e1a0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e1a4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e1a8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e1ac ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002e1b0 LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R8 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002e1b4 JAL
        S.R1 = 0x2e1b8
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2e1a0] = 6

EsoDoom.AotBlocks[0x2e1b8] = function(S)
        -- 0x0002e1b8 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e1bc OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e1c0 BEQ
        if S.R10 == S.R0 then S.pc = 0x2e290 else S.pc = 0x2e1c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e1b8] = 3

EsoDoom.AotBlocks[0x2e1c4] = function(S)
        -- 0x0002e1c4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e1c8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e1cc ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002e1d0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e1d4 LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R18 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002e1d8 JAL
        S.R1 = 0x2e1dc
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2e1c4] = 6

EsoDoom.AotBlocks[0x2e1dc] = function(S)
        -- 0x0002e1dc LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e1e0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e1e4 BEQ
        if S.R10 == S.R0 then S.pc = 0x2e268 else S.pc = 0x2e1e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e1dc] = 3

EsoDoom.AotBlocks[0x2e1e8] = function(S)
        -- 0x0002e1e8 LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002e1ec SLLI
        S.R15 = BitAnd((S.R8 * 65536), 0xFFFFFFFF)
        -- 0x0002e1f0 SLLI
        S.R18 = BitAnd((S.R18 * 256), 0xFFFFFFFF)
        -- 0x0002e1f4 ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x0002e1f8 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002e1fc SW
        S.mem[(S.R3 + (-112))] = S.R15
        -- 0x0002e200 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e204 JAL
        S.pc = 0x2e074
        return
end
EsoDoom.AotBlockInsnCounts[0x2e1e8] = 8

EsoDoom.AotBlocks[0x2e208] = function(S)
        -- 0x0002e208 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002e20c LUI
        S.R10 = 0x69000
        -- 0x0002e210 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x0002e214 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002e218 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002e21c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e220 JAL
        S.R1 = 0x2e224
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2e208] = 7

EsoDoom.AotBlocks[0x2e224] = function(S)
        -- 0x0002e224 LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002e228 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e22c SW
        S.mem[(S.R3 + (-276))] = S.R14
        -- 0x0002e230 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x0002e234 ADDI
        S.R8 = BitAnd((S.R8 + (4)), 0xFFFFFFFF)
        -- 0x0002e238 BNE
        if S.R19 ~= S.R8 then S.pc = 0x2e150 else S.pc = 0x2e23c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e224] = 6

EsoDoom.AotBlocks[0x2e23c] = function(S)
        -- 0x0002e23c JAL
        S.pc = 0x2e180
        return
end
EsoDoom.AotBlockInsnCounts[0x2e23c] = 1

EsoDoom.AotBlocks[0x2e240] = function(S)
        -- 0x0002e240 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002e244 LUI
        S.R10 = 0x69000
        -- 0x0002e248 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x0002e24c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002e250 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002e254 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e258 JAL
        S.R1 = 0x2e25c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2e240] = 7

EsoDoom.AotBlocks[0x2e25c] = function(S)
        -- 0x0002e25c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e260 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002e264 JAL
        S.pc = 0x2e0ec
        return
end
EsoDoom.AotBlockInsnCounts[0x2e25c] = 3

EsoDoom.AotBlocks[0x2e268] = function(S)
        -- 0x0002e268 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002e26c LUI
        S.R10 = 0x69000
        -- 0x0002e270 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x0002e274 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002e278 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002e27c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e280 JAL
        S.R1 = 0x2e284
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2e268] = 7

EsoDoom.AotBlocks[0x2e284] = function(S)
        -- 0x0002e284 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e288 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002e28c JAL
        S.pc = 0x2e1e8
        return
end
EsoDoom.AotBlockInsnCounts[0x2e284] = 3

EsoDoom.AotBlocks[0x2e290] = function(S)
        -- 0x0002e290 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002e294 LUI
        S.R10 = 0x69000
        -- 0x0002e298 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x0002e29c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002e2a0 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002e2a4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e2a8 JAL
        S.R1 = 0x2e2ac
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2e290] = 7

EsoDoom.AotBlocks[0x2e2ac] = function(S)
        -- 0x0002e2ac ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e2b0 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002e2b4 JAL
        S.pc = 0x2e1c4
        return
end
EsoDoom.AotBlockInsnCounts[0x2e2ac] = 3

EsoDoom.AotBlocks[0x2e2b8] = function(S)
        -- 0x0002e2b8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002e2bc LUI
        S.R10 = 0x69000
        -- 0x0002e2c0 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x0002e2c4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002e2c8 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002e2cc ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e2d0 JAL
        S.R1 = 0x2e2d4
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2e2b8] = 7

EsoDoom.AotBlocks[0x2e2d4] = function(S)
        -- 0x0002e2d4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e2d8 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002e2dc JAL
        S.pc = 0x2e1a0
        return
end
EsoDoom.AotBlockInsnCounts[0x2e2d4] = 3

EsoDoom.AotBlocks[0x2e2e0] = function(S)
        -- 0x0002e2e0 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002e2e4 LUI
        S.R10 = 0x69000
        -- 0x0002e2e8 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x0002e2ec LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002e2f0 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002e2f4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e2f8 JAL
        S.R1 = 0x2e2fc
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2e2e0] = 7

EsoDoom.AotBlocks[0x2e2fc] = function(S)
        -- 0x0002e2fc ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e300 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002e304 JAL
        S.pc = 0x2e13c
        return
end
EsoDoom.AotBlockInsnCounts[0x2e2fc] = 3

EsoDoom.AotBlocks[0x2e308] = function(S)
        -- 0x0002e308 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002e30c LUI
        S.R10 = 0x69000
        -- 0x0002e310 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x0002e314 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002e318 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002e31c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e320 JAL
        S.R1 = 0x2e324
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2e308] = 7

EsoDoom.AotBlocks[0x2e324] = function(S)
        -- 0x0002e324 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e328 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002e32c JAL
        S.pc = 0x2e114
        return
end
EsoDoom.AotBlockInsnCounts[0x2e324] = 3

EsoDoom.AotBlocks[0x2e330] = function(S)
        -- 0x0002e330 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e334 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0002e338 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e33c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e340 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002e344 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0002e348 JAL
        S.R1 = 0x2e34c
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2e330] = 7

EsoDoom.AotBlocks[0x2e34c] = function(S)
        -- 0x0002e34c LW
        S.R14 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e350 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R14), 0xFFFFFFFF)
        -- 0x0002e354 BEQ
        if S.R10 == S.R0 then S.pc = 0x2e370 else S.pc = 0x2e358 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e34c] = 3

EsoDoom.AotBlocks[0x2e358] = function(S)
        -- 0x0002e358 LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002e35c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002e360 ADDI
        S.R10 = BitAnd((S.R10 + (-29)), 0xFFFFFFFF)
        -- 0x0002e364 SLTIU
        S.R10 = (S.R10 < 0x1) and 1 or 0
        -- 0x0002e368 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002e36c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e358] = 6

EsoDoom.AotBlocks[0x2e370] = function(S)
        -- 0x0002e370 LW
        S.R14 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002e374 LUI
        S.R10 = 0x69000
        -- 0x0002e378 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x0002e37c LW
        S.R13 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002e380 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002e384 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e388 JAL
        S.R1 = 0x2e38c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2e370] = 7

EsoDoom.AotBlocks[0x2e38c] = function(S)
        -- 0x0002e38c LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002e390 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002e394 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e398 SW
        S.mem[(S.R3 + (-276))] = S.R14
        -- 0x0002e39c ADDI
        S.R10 = BitAnd((S.R10 + (-29)), 0xFFFFFFFF)
        -- 0x0002e3a0 SLTIU
        S.R10 = (S.R10 < 0x1) and 1 or 0
        -- 0x0002e3a4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002e3a8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e38c] = 8

EsoDoom.AotBlocks[0x2e3ac] = function(S)
        -- 0x0002e3ac LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e3b0 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0002e3b4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e3b8 ADDI
        S.R15 = BitAnd((S.R0 + (29)), 0xFFFFFFFF)
        -- 0x0002e3bc ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e3c0 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0002e3c4 SB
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
        -- 0x0002e3c8 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0002e3cc JAL
        S.R1 = 0x2e3d0
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2e3ac] = 9

EsoDoom.AotBlocks[0x2e3d0] = function(S)
        -- 0x0002e3d0 LW
        S.R14 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e3d4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R14), 0xFFFFFFFF)
        -- 0x0002e3d8 BEQ
        if S.R10 == S.R0 then S.pc = 0x2e3e8 else S.pc = 0x2e3dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e3d0] = 3

EsoDoom.AotBlocks[0x2e3dc] = function(S)
        -- 0x0002e3dc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002e3e0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002e3e4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e3dc] = 3

EsoDoom.AotBlocks[0x2e3e8] = function(S)
        -- 0x0002e3e8 LW
        S.R14 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002e3ec LUI
        S.R10 = 0x69000
        -- 0x0002e3f0 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x0002e3f4 LW
        S.R13 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002e3f8 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002e3fc ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e400 JAL
        S.R1 = 0x2e404
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2e3e8] = 7

EsoDoom.AotBlocks[0x2e404] = function(S)
        -- 0x0002e404 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002e408 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e40c SW
        S.mem[(S.R3 + (-276))] = S.R14
        -- 0x0002e410 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002e414 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e404] = 5

EsoDoom.AotBlocks[0x2e418] = function(S)
        -- 0x0002e418 ADDI
        S.R2 = BitAnd((S.R2 + (-96)), 0xFFFFFFFF)
        -- 0x0002e41c SW
        S.mem[(S.R2 + (72))] = S.R20
        -- 0x0002e420 LUI
        S.R14 = 0x488000
        -- 0x0002e424 LUI
        S.R20 = 0x498000
        -- 0x0002e428 LUI
        S.R15 = 0xb6db7000
        -- 0x0002e42c ADDI
        S.R20 = BitAnd((S.R20 + (-172)), 0xFFFFFFFF)
        -- 0x0002e430 SW
        S.mem[(S.R2 + (64))] = S.R22
        -- 0x0002e434 SW
        S.mem[(S.R2 + (52))] = S.R25
        -- 0x0002e438 LUI
        S.R22 = 0x69000
        -- 0x0002e43c LUI
        S.R25 = 0x498000
        -- 0x0002e440 ADDI
        S.R14 = BitAnd((S.R14 + (-1456)), 0xFFFFFFFF)
        -- 0x0002e444 ADDI
        S.R15 = BitAnd((S.R15 + (-585)), 0xFFFFFFFF)
        -- 0x0002e448 SW
        S.mem[(S.R2 + (60))] = S.R23
        -- 0x0002e44c SW
        S.mem[(S.R2 + (56))] = S.R24
        -- 0x0002e450 SW
        S.mem[(S.R2 + (92))] = S.R1
        -- 0x0002e454 SW
        S.mem[(S.R2 + (88))] = S.R8
        -- 0x0002e458 SW
        S.mem[(S.R2 + (84))] = S.R9
        -- 0x0002e45c SW
        S.mem[(S.R2 + (80))] = S.R18
        -- 0x0002e460 SW
        S.mem[(S.R2 + (76))] = S.R19
        -- 0x0002e464 SW
        S.mem[(S.R2 + (68))] = S.R21
        -- 0x0002e468 SW
        S.mem[(S.R2 + (48))] = S.R26
        -- 0x0002e46c SW
        S.mem[(S.R2 + (44))] = S.R27
        -- 0x0002e470 ADDI
        S.R24 = BitAnd((S.R20 + (164)), 0xFFFFFFFF)
        -- 0x0002e474 ADDI
        S.R23 = BitAnd((S.R20 + (24)), 0xFFFFFFFF)
        -- 0x0002e478 ADDI
        S.R25 = BitAnd((S.R25 + (980)), 0xFFFFFFFF)
        -- 0x0002e47c ADDI
        S.R22 = BitAnd((S.R22 + (1836)), 0xFFFFFFFF)
        -- 0x0002e480 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0002e484 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0002e488 LW
        S.R15 = S.mem[(S.R25 + (0))] or 0
        -- 0x0002e48c BEQ
        if S.R15 == S.R0 then S.pc = 0x2e9c4 else S.pc = 0x2e490 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e418] = 30

EsoDoom.AotBlocks[0x2e488] = function(S)
        -- 0x0002e488 LW
        S.R15 = S.mem[(S.R25 + (0))] or 0
        -- 0x0002e48c BEQ
        if S.R15 == S.R0 then S.pc = 0x2e9c4 else S.pc = 0x2e490 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e488] = 2

EsoDoom.AotBlocks[0x2e490] = function(S)
        -- 0x0002e490 LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e494 JAL
        S.R1 = 0x2e498
        S.pc = 0x52798
        return
end
EsoDoom.AotBlockInsnCounts[0x2e490] = 2

EsoDoom.AotBlocks[0x2e498] = function(S)
        -- 0x0002e498 SUB
        S.R19 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x0002e49c ANDI
        S.R19 = EsoDoom.BitAnd(S.R19, 0x3)
        -- 0x0002e4a0 BEQ
        if S.R19 == S.R0 then S.pc = 0x2efec else S.pc = 0x2e4a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e498] = 3

EsoDoom.AotBlocks[0x2e4a4] = function(S)
        -- 0x0002e4a4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e4a8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e4ac ADDI
        S.R18 = BitAnd((S.R2 + (31)), 0xFFFFFFFF)
        -- 0x0002e4b0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e4b4 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e4b8 SB
        do local a = S.R2 + (31)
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
        -- 0x0002e4bc JAL
        S.R1 = 0x2e4c0
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2e4a4] = 7

EsoDoom.AotBlocks[0x2e4c0] = function(S)
        -- 0x0002e4c0 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e4c4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e4c8 BEQ
        if S.R10 == S.R0 then S.pc = 0x2f134 else S.pc = 0x2e4cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e4c0] = 3

EsoDoom.AotBlocks[0x2e4cc] = function(S)
        -- 0x0002e4cc ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e4d0 BEQ
        if S.R19 == S.R21 then S.pc = 0x2e524 else S.pc = 0x2e4d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e4cc] = 2

EsoDoom.AotBlocks[0x2e4d4] = function(S)
        -- 0x0002e4d4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e4d8 ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0002e4dc ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0002e4e0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e4e4 SB
        do local a = S.R2 + (31)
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
        -- 0x0002e4e8 JAL
        S.R1 = 0x2e4ec
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2e4d4] = 6

EsoDoom.AotBlocks[0x2e4ec] = function(S)
        -- 0x0002e4ec LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e4f0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e4f4 BEQ
        if S.R10 == S.R0 then S.pc = 0x2f15c else S.pc = 0x2e4f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e4ec] = 3

EsoDoom.AotBlocks[0x2e4f8] = function(S)
        -- 0x0002e4f8 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0002e4fc BNE
        if S.R19 ~= S.R15 then S.pc = 0x2e524 else S.pc = 0x2e500 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e4f8] = 2

EsoDoom.AotBlocks[0x2e500] = function(S)
        -- 0x0002e500 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e504 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e508 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e50c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e510 SB
        do local a = S.R2 + (31)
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
        -- 0x0002e514 JAL
        S.R1 = 0x2e518
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2e500] = 6

EsoDoom.AotBlocks[0x2e518] = function(S)
        -- 0x0002e518 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e51c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e520 BEQ
        if S.R10 == S.R0 then S.pc = 0x2f180 else S.pc = 0x2e524 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e518] = 3

EsoDoom.AotBlocks[0x2e524] = function(S)
        -- 0x0002e524 LW
        S.R10 = S.mem[(S.R20 + (0))] or 0
        -- 0x0002e528 JAL
        S.R1 = 0x2e52c
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x2e524] = 2

EsoDoom.AotBlocks[0x2e52c] = function(S)
        -- 0x0002e52c LW
        S.R10 = S.mem[(S.R20 + (4))] or 0
        -- 0x0002e530 JAL
        S.R1 = 0x2e534
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x2e52c] = 2

EsoDoom.AotBlocks[0x2e534] = function(S)
        -- 0x0002e534 LBU
        do local a = S.R20 + (8); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002e538 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e53c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e540 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e544 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e548 SB
        do local a = S.R2 + (31)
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
        -- 0x0002e54c JAL
        S.R1 = 0x2e550
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2e534] = 7

EsoDoom.AotBlocks[0x2e550] = function(S)
        -- 0x0002e550 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e554 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e558 BEQ
        if S.R10 == S.R0 then S.pc = 0x2f10c else S.pc = 0x2e55c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e550] = 3

EsoDoom.AotBlocks[0x2e55c] = function(S)
        -- 0x0002e55c LBU
        do local a = S.R20 + (9); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002e560 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e564 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e568 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e56c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e570 SB
        do local a = S.R2 + (31)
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
        -- 0x0002e574 JAL
        S.R1 = 0x2e578
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2e55c] = 7

EsoDoom.AotBlocks[0x2e578] = function(S)
        -- 0x0002e578 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e57c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e580 BEQ
        if S.R10 == S.R0 then S.pc = 0x2f0e4 else S.pc = 0x2e584 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e578] = 3

EsoDoom.AotBlocks[0x2e584] = function(S)
        -- 0x0002e584 LH
        do local a = S.R20 + (10); local m = a % 4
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
        -- 0x0002e588 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e58c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e590 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e594 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e598 SB
        do local a = S.R2 + (31)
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
        -- 0x0002e59c JAL
        S.R1 = 0x2e5a0
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2e584] = 7

EsoDoom.AotBlocks[0x2e5a0] = function(S)
        -- 0x0002e5a0 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e5a4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e5a8 BEQ
        if S.R10 == S.R0 then S.pc = 0x2f0bc else S.pc = 0x2e5ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e5a0] = 3

EsoDoom.AotBlocks[0x2e5ac] = function(S)
        -- 0x0002e5ac LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e5b0 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e5b4 SRAI
        S.R19 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 8), 0xFFFFFFFF)
        -- 0x0002e5b8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e5bc ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e5c0 SB
        do local a = S.R2 + (31)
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
        -- 0x0002e5c4 JAL
        S.R1 = 0x2e5c8
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2e5ac] = 7

EsoDoom.AotBlocks[0x2e5c8] = function(S)
        -- 0x0002e5c8 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e5cc OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e5d0 BEQ
        if S.R10 == S.R0 then S.pc = 0x2f094 else S.pc = 0x2e5d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e5c8] = 3

EsoDoom.AotBlocks[0x2e5d4] = function(S)
        -- 0x0002e5d4 LBU
        do local a = S.R20 + (14); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002e5d8 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e5dc ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e5e0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e5e4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e5e8 SB
        do local a = S.R2 + (31)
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
        -- 0x0002e5ec JAL
        S.R1 = 0x2e5f0
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2e5d4] = 7

EsoDoom.AotBlocks[0x2e5f0] = function(S)
        -- 0x0002e5f0 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e5f4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e5f8 BEQ
        if S.R10 == S.R0 then S.pc = 0x2f06c else S.pc = 0x2e5fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e5f0] = 3

EsoDoom.AotBlocks[0x2e5fc] = function(S)
        -- 0x0002e5fc LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e600 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e604 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e608 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e60c SB
        do local a = S.R2 + (31)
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
        -- 0x0002e610 JAL
        S.R1 = 0x2e614
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2e5fc] = 6

EsoDoom.AotBlocks[0x2e614] = function(S)
        -- 0x0002e614 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e618 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e61c BEQ
        if S.R10 == S.R0 then S.pc = 0x2f044 else S.pc = 0x2e620 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e614] = 3

EsoDoom.AotBlocks[0x2e620] = function(S)
        -- 0x0002e620 LBU
        do local a = S.R20 + (12); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002e624 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e628 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e62c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e630 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e634 SB
        do local a = S.R2 + (31)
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
        -- 0x0002e638 JAL
        S.R1 = 0x2e63c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2e620] = 7

EsoDoom.AotBlocks[0x2e63c] = function(S)
        -- 0x0002e63c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e640 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e644 BEQ
        if S.R10 == S.R0 then S.pc = 0x2f01c else S.pc = 0x2e648 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e63c] = 3

EsoDoom.AotBlocks[0x2e648] = function(S)
        -- 0x0002e648 LBU
        do local a = S.R20 + (13); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002e64c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e650 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e654 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e658 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e65c SB
        do local a = S.R2 + (31)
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
        -- 0x0002e660 JAL
        S.R1 = 0x2e664
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2e648] = 7

EsoDoom.AotBlocks[0x2e664] = function(S)
        -- 0x0002e664 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e668 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e66c BEQ
        if S.R10 == S.R0 then S.pc = 0x2eff4 else S.pc = 0x2e670 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e664] = 3

EsoDoom.AotBlocks[0x2e670] = function(S)
        -- 0x0002e670 LW
        S.R10 = S.mem[(S.R20 + (24))] or 0
        -- 0x0002e674 ADDI
        S.R21 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0002e678 JAL
        S.R1 = 0x2e67c
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x2e670] = 3

EsoDoom.AotBlocks[0x2e67c] = function(S)
        -- 0x0002e67c LW
        S.R10 = S.mem[(S.R20 + (28))] or 0
        -- 0x0002e680 JAL
        S.R1 = 0x2e684
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x2e67c] = 2

EsoDoom.AotBlocks[0x2e684] = function(S)
        -- 0x0002e684 LW
        S.R10 = S.mem[(S.R20 + (32))] or 0
        -- 0x0002e688 JAL
        S.R1 = 0x2e68c
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x2e684] = 2

EsoDoom.AotBlocks[0x2e68c] = function(S)
        -- 0x0002e68c LW
        S.R10 = S.mem[(S.R20 + (36))] or 0
        -- 0x0002e690 JAL
        S.R1 = 0x2e694
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x2e68c] = 2

EsoDoom.AotBlocks[0x2e694] = function(S)
        -- 0x0002e694 LW
        S.R10 = S.mem[(S.R20 + (40))] or 0
        -- 0x0002e698 JAL
        S.R1 = 0x2e69c
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x2e694] = 2

EsoDoom.AotBlocks[0x2e69c] = function(S)
        -- 0x0002e69c LW
        S.R10 = S.mem[(S.R20 + (44))] or 0
        -- 0x0002e6a0 JAL
        S.R1 = 0x2e6a4
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x2e69c] = 2

EsoDoom.AotBlocks[0x2e6a4] = function(S)
        -- 0x0002e6a4 LW
        S.R10 = S.mem[(S.R20 + (48))] or 0
        -- 0x0002e6a8 JAL
        S.R1 = 0x2e6ac
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x2e6a4] = 2

EsoDoom.AotBlocks[0x2e6ac] = function(S)
        -- 0x0002e6ac LW
        S.R19 = S.mem[(S.R21 + (52))] or 0
        -- 0x0002e6b0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e6b4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e6b8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e6bc ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e6c0 SB
        do local a = S.R2 + (31)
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
        -- 0x0002e6c4 JAL
        S.R1 = 0x2e6c8
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2e6ac] = 7

EsoDoom.AotBlocks[0x2e6c8] = function(S)
        -- 0x0002e6c8 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e6cc OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e6d0 BEQ
        if S.R10 == S.R0 then S.pc = 0x2eda0 else S.pc = 0x2e6d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e6c8] = 3

EsoDoom.AotBlocks[0x2e6d4] = function(S)
        -- 0x0002e6d4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e6d8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e6dc SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 8), 0xFFFFFFFF)
        -- 0x0002e6e0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e6e4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e6e8 SB
        do local a = S.R2 + (31)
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
        -- 0x0002e6ec JAL
        S.R1 = 0x2e6f0
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2e6d4] = 7

EsoDoom.AotBlocks[0x2e6f0] = function(S)
        -- 0x0002e6f0 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e6f4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e6f8 BEQ
        if S.R10 == S.R0 then S.pc = 0x2ede8 else S.pc = 0x2e6fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e6f0] = 3

EsoDoom.AotBlocks[0x2e6fc] = function(S)
        -- 0x0002e6fc LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e700 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e704 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 16), 0xFFFFFFFF)
        -- 0x0002e708 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e70c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e710 SB
        do local a = S.R2 + (31)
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
        -- 0x0002e714 JAL
        S.R1 = 0x2e718
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2e6fc] = 7

EsoDoom.AotBlocks[0x2e718] = function(S)
        -- 0x0002e718 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e71c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e720 BEQ
        if S.R10 == S.R0 then S.pc = 0x2edc4 else S.pc = 0x2e724 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e718] = 3

EsoDoom.AotBlocks[0x2e724] = function(S)
        -- 0x0002e724 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e728 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e72c SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R19, 24), 0xFFFFFFFF)
        -- 0x0002e730 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e734 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e738 SB
        do local a = S.R2 + (31)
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
        -- 0x0002e73c JAL
        S.R1 = 0x2e740
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2e724] = 7

EsoDoom.AotBlocks[0x2e740] = function(S)
        -- 0x0002e740 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e744 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e748 BEQ
        if S.R10 == S.R0 then S.pc = 0x2ed48 else S.pc = 0x2e74c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e740] = 3

EsoDoom.AotBlocks[0x2e74c] = function(S)
        -- 0x0002e74c ADDI
        S.R21 = BitAnd((S.R21 + (4)), 0xFFFFFFFF)
        -- 0x0002e750 BNE
        if S.R23 ~= S.R21 then S.pc = 0x2e6ac else S.pc = 0x2e754 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e74c] = 2

EsoDoom.AotBlocks[0x2e754] = function(S)
        -- 0x0002e754 ADDI
        S.R21 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0002e758 LW
        S.R19 = S.mem[(S.R21 + (76))] or 0
        -- 0x0002e75c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e760 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e764 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e768 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e76c SB
        do local a = S.R2 + (31)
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
        -- 0x0002e770 JAL
        S.R1 = 0x2e774
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2e754] = 8

EsoDoom.AotBlocks[0x2e758] = function(S)
        -- 0x0002e758 LW
        S.R19 = S.mem[(S.R21 + (76))] or 0
        -- 0x0002e75c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e760 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e764 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e768 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e76c SB
        do local a = S.R2 + (31)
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
        -- 0x0002e770 JAL
        S.R1 = 0x2e774
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2e758] = 7

EsoDoom.AotBlocks[0x2e774] = function(S)
        -- 0x0002e774 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e778 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e77c BEQ
        if S.R10 == S.R0 then S.pc = 0x2ed24 else S.pc = 0x2e780 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e774] = 3

EsoDoom.AotBlocks[0x2e780] = function(S)
        -- 0x0002e780 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e784 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e788 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 8), 0xFFFFFFFF)
        -- 0x0002e78c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e790 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e794 SB
        do local a = S.R2 + (31)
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
        -- 0x0002e798 JAL
        S.R1 = 0x2e79c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2e780] = 7

EsoDoom.AotBlocks[0x2e79c] = function(S)
        -- 0x0002e79c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e7a0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e7a4 BEQ
        if S.R10 == S.R0 then S.pc = 0x2ed00 else S.pc = 0x2e7a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e79c] = 3

EsoDoom.AotBlocks[0x2e7a8] = function(S)
        -- 0x0002e7a8 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e7ac ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e7b0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 16), 0xFFFFFFFF)
        -- 0x0002e7b4 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e7b8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e7bc SB
        do local a = S.R2 + (31)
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
        -- 0x0002e7c0 JAL
        S.R1 = 0x2e7c4
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2e7a8] = 7

EsoDoom.AotBlocks[0x2e7c4] = function(S)
        -- 0x0002e7c4 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e7c8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e7cc BEQ
        if S.R10 == S.R0 then S.pc = 0x2ecdc else S.pc = 0x2e7d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e7c4] = 3

EsoDoom.AotBlocks[0x2e7d0] = function(S)
        -- 0x0002e7d0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e7d4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e7d8 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R19, 24), 0xFFFFFFFF)
        -- 0x0002e7dc ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e7e0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e7e4 SB
        do local a = S.R2 + (31)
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
        -- 0x0002e7e8 JAL
        S.R1 = 0x2e7ec
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2e7d0] = 7

EsoDoom.AotBlocks[0x2e7ec] = function(S)
        -- 0x0002e7ec LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e7f0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e7f4 BEQ
        if S.R10 == S.R0 then S.pc = 0x2ed74 else S.pc = 0x2e7f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e7ec] = 3

EsoDoom.AotBlocks[0x2e7f8] = function(S)
        -- 0x0002e7f8 ADDI
        S.R21 = BitAnd((S.R21 + (4)), 0xFFFFFFFF)
        -- 0x0002e7fc BNE
        if S.R23 ~= S.R21 then S.pc = 0x2e758 else S.pc = 0x2e800 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e7f8] = 2

EsoDoom.AotBlocks[0x2e800] = function(S)
        -- 0x0002e800 LW
        S.R10 = S.mem[(S.R20 + (100))] or 0
        -- 0x0002e804 ADDI
        S.R26 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0002e808 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002e80c JAL
        S.R1 = 0x2e810
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x2e800] = 4

EsoDoom.AotBlocks[0x2e810] = function(S)
        -- 0x0002e810 ADDI
        S.R27 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0002e814 LW
        S.R19 = S.mem[(S.R26 + (104))] or 0
        -- 0x0002e818 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e81c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e820 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e824 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e828 SB
        do local a = S.R2 + (31)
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
        -- 0x0002e82c JAL
        S.R1 = 0x2e830
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2e810] = 8

EsoDoom.AotBlocks[0x2e814] = function(S)
        -- 0x0002e814 LW
        S.R19 = S.mem[(S.R26 + (104))] or 0
        -- 0x0002e818 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e81c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e820 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e824 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e828 SB
        do local a = S.R2 + (31)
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
        -- 0x0002e82c JAL
        S.R1 = 0x2e830
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2e814] = 7

EsoDoom.AotBlocks[0x2e830] = function(S)
        -- 0x0002e830 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e834 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e838 BEQ
        if S.R10 == S.R0 then S.pc = 0x2ee88 else S.pc = 0x2e83c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e830] = 3

EsoDoom.AotBlocks[0x2e83c] = function(S)
        -- 0x0002e83c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e840 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e844 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 8), 0xFFFFFFFF)
        -- 0x0002e848 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e84c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e850 SB
        do local a = S.R2 + (31)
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
        -- 0x0002e854 JAL
        S.R1 = 0x2e858
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2e83c] = 7

EsoDoom.AotBlocks[0x2e858] = function(S)
        -- 0x0002e858 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e85c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e860 BEQ
        if S.R10 == S.R0 then S.pc = 0x2ee64 else S.pc = 0x2e864 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e858] = 3

EsoDoom.AotBlocks[0x2e864] = function(S)
        -- 0x0002e864 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e868 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e86c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 16), 0xFFFFFFFF)
        -- 0x0002e870 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e874 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e878 SB
        do local a = S.R2 + (31)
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
        -- 0x0002e87c JAL
        S.R1 = 0x2e880
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2e864] = 7

EsoDoom.AotBlocks[0x2e880] = function(S)
        -- 0x0002e880 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e884 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e888 BEQ
        if S.R10 == S.R0 then S.pc = 0x2ee40 else S.pc = 0x2e88c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e880] = 3

EsoDoom.AotBlocks[0x2e88c] = function(S)
        -- 0x0002e88c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002e890 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e894 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R19, 24), 0xFFFFFFFF)
        -- 0x0002e898 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002e89c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002e8a0 SB
        do local a = S.R2 + (31)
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
        -- 0x0002e8a4 JAL
        S.R1 = 0x2e8a8
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2e88c] = 7

EsoDoom.AotBlocks[0x2e8a8] = function(S)
        -- 0x0002e8a8 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002e8ac OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002e8b0 BEQ
        if S.R10 == S.R0 then S.pc = 0x2ee0c else S.pc = 0x2e8b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e8a8] = 3

EsoDoom.AotBlocks[0x2e8b4] = function(S)
        -- 0x0002e8b4 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x0002e8b8 BEQ
        if S.R21 == S.R27 then S.pc = 0x2ea1c else S.pc = 0x2e8bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e8b4] = 2

EsoDoom.AotBlocks[0x2e8bc] = function(S)
        -- 0x0002e8bc ADDI
        S.R26 = BitAnd((S.R26 + (4)), 0xFFFFFFFF)
        -- 0x0002e8c0 JAL
        S.pc = 0x2e814
        return
end
EsoDoom.AotBlockInsnCounts[0x2e8bc] = 2

EsoDoom.AotBlocks[0x2e8c4] = function(S)
        -- 0x0002e8c4 LW
        S.R10 = S.mem[(S.R20 + (196))] or 0
        -- 0x0002e8c8 ADDI
        S.R8 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0002e8cc ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002e8d0 JAL
        S.R1 = 0x2e8d4
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x2e8c4] = 4

EsoDoom.AotBlocks[0x2e8d4] = function(S)
        -- 0x0002e8d4 LW
        S.R10 = S.mem[(S.R20 + (200))] or 0
        -- 0x0002e8d8 ADDI
        S.R9 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e8dc JAL
        S.R1 = 0x2e8e0
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x2e8d4] = 3

EsoDoom.AotBlocks[0x2e8e0] = function(S)
        -- 0x0002e8e0 LW
        S.R10 = S.mem[(S.R20 + (204))] or 0
        -- 0x0002e8e4 JAL
        S.R1 = 0x2e8e8
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x2e8e0] = 2

EsoDoom.AotBlocks[0x2e8e8] = function(S)
        -- 0x0002e8e8 LW
        S.R10 = S.mem[(S.R20 + (208))] or 0
        -- 0x0002e8ec JAL
        S.R1 = 0x2e8f0
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x2e8e8] = 2

EsoDoom.AotBlocks[0x2e8f0] = function(S)
        -- 0x0002e8f0 LW
        S.R10 = S.mem[(S.R20 + (212))] or 0
        -- 0x0002e8f4 JAL
        S.R1 = 0x2e8f8
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x2e8f0] = 2

EsoDoom.AotBlocks[0x2e8f8] = function(S)
        -- 0x0002e8f8 LW
        S.R10 = S.mem[(S.R20 + (216))] or 0
        -- 0x0002e8fc JAL
        S.R1 = 0x2e900
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x2e8f8] = 2

EsoDoom.AotBlocks[0x2e900] = function(S)
        -- 0x0002e900 LW
        S.R10 = S.mem[(S.R20 + (220))] or 0
        -- 0x0002e904 JAL
        S.R1 = 0x2e908
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x2e900] = 2

EsoDoom.AotBlocks[0x2e908] = function(S)
        -- 0x0002e908 LW
        S.R10 = S.mem[(S.R20 + (224))] or 0
        -- 0x0002e90c JAL
        S.R1 = 0x2e910
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x2e908] = 2

EsoDoom.AotBlocks[0x2e910] = function(S)
        -- 0x0002e910 LW
        S.R10 = S.mem[(S.R20 + (228))] or 0
        -- 0x0002e914 JAL
        S.R1 = 0x2e918
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x2e910] = 2

EsoDoom.AotBlocks[0x2e918] = function(S)
        -- 0x0002e918 LW
        S.R10 = S.mem[(S.R20 + (232))] or 0
        -- 0x0002e91c JAL
        S.R1 = 0x2e920
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x2e918] = 2

EsoDoom.AotBlocks[0x2e920] = function(S)
        -- 0x0002e920 LW
        S.R10 = S.mem[(S.R20 + (236))] or 0
        -- 0x0002e924 JAL
        S.R1 = 0x2e928
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x2e920] = 2

EsoDoom.AotBlocks[0x2e928] = function(S)
        -- 0x0002e928 LW
        S.R10 = S.mem[(S.R20 + (240))] or 0
        -- 0x0002e92c JAL
        S.R1 = 0x2e930
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x2e928] = 2

EsoDoom.AotBlocks[0x2e930] = function(S)
        -- 0x0002e930 LW
        S.R10 = S.mem[(S.R20 + (244))] or 0
        -- 0x0002e934 JAL
        S.R1 = 0x2e938
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x2e930] = 2

EsoDoom.AotBlocks[0x2e938] = function(S)
        -- 0x0002e938 LW
        S.R10 = S.mem[(S.R20 + (248))] or 0
        -- 0x0002e93c JAL
        S.R1 = 0x2e940
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x2e938] = 2

EsoDoom.AotBlocks[0x2e940] = function(S)
        -- 0x0002e940 LW
        S.R15 = S.mem[(S.R8 + (252))] or 0
        -- 0x0002e944 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002e948 SUB
        S.R10 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0002e94c SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 2), 0xFFFFFFFF)
        -- 0x0002e950 BEQ
        if S.R15 == S.R0 then S.pc = 0x2e998 else S.pc = 0x2e954 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e940] = 5

EsoDoom.AotBlocks[0x2e954] = function(S)
        -- 0x0002e954 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002e958 MUL
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0002e95c JAL
        S.R1 = 0x2e960
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x2e954] = 3

EsoDoom.AotBlocks[0x2e960] = function(S)
        -- 0x0002e960 LW
        S.R10 = S.mem[(S.R8 + (256))] or 0
        -- 0x0002e964 JAL
        S.R1 = 0x2e968
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x2e960] = 2

EsoDoom.AotBlocks[0x2e968] = function(S)
        -- 0x0002e968 LW
        S.R10 = S.mem[(S.R8 + (260))] or 0
        -- 0x0002e96c JAL
        S.R1 = 0x2e970
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x2e968] = 2

EsoDoom.AotBlocks[0x2e970] = function(S)
        -- 0x0002e970 LW
        S.R10 = S.mem[(S.R8 + (264))] or 0
        -- 0x0002e974 JAL
        S.R1 = 0x2e978
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x2e970] = 2

EsoDoom.AotBlocks[0x2e978] = function(S)
        -- 0x0002e978 BEQ
        if S.R18 == S.R9 then S.pc = 0x2e9bc else S.pc = 0x2e97c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e978] = 1

EsoDoom.AotBlocks[0x2e97c] = function(S)
        -- 0x0002e97c LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002e980 LW
        S.R15 = S.mem[(S.R8 + (268))] or 0
        -- 0x0002e984 ADDI
        S.R8 = BitAnd((S.R8 + (16)), 0xFFFFFFFF)
        -- 0x0002e988 ADDI
        S.R18 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002e98c SUB
        S.R10 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0002e990 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 2), 0xFFFFFFFF)
        -- 0x0002e994 BNE
        if S.R15 ~= S.R0 then S.pc = 0x2e954 else S.pc = 0x2e998 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e97c] = 7

EsoDoom.AotBlocks[0x2e998] = function(S)
        -- 0x0002e998 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002e99c JAL
        S.R1 = 0x2e9a0
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x2e998] = 2

EsoDoom.AotBlocks[0x2e9a0] = function(S)
        -- 0x0002e9a0 LW
        S.R10 = S.mem[(S.R8 + (256))] or 0
        -- 0x0002e9a4 JAL
        S.R1 = 0x2e9a8
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x2e9a0] = 2

EsoDoom.AotBlocks[0x2e9a8] = function(S)
        -- 0x0002e9a8 LW
        S.R10 = S.mem[(S.R8 + (260))] or 0
        -- 0x0002e9ac JAL
        S.R1 = 0x2e9b0
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x2e9a8] = 2

EsoDoom.AotBlocks[0x2e9b0] = function(S)
        -- 0x0002e9b0 LW
        S.R10 = S.mem[(S.R8 + (264))] or 0
        -- 0x0002e9b4 JAL
        S.R1 = 0x2e9b8
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x2e9b0] = 2

EsoDoom.AotBlocks[0x2e9b8] = function(S)
        -- 0x0002e9b8 BEQ
        if S.R18 == S.R0 then S.pc = 0x2e97c else S.pc = 0x2e9bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e9b8] = 1

EsoDoom.AotBlocks[0x2e9bc] = function(S)
        -- 0x0002e9bc LW
        S.R10 = S.mem[(S.R20 + (284))] or 0
        -- 0x0002e9c0 JAL
        S.R1 = 0x2e9c4
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x2e9bc] = 2

EsoDoom.AotBlocks[0x2e9c4] = function(S)
        -- 0x0002e9c4 LUI
        S.R15 = 0x498000
        -- 0x0002e9c8 ADDI
        S.R20 = BitAnd((S.R20 + (288)), 0xFFFFFFFF)
        -- 0x0002e9cc ADDI
        S.R15 = BitAnd((S.R15 + (980)), 0xFFFFFFFF)
        -- 0x0002e9d0 ADDI
        S.R25 = BitAnd((S.R25 + (4)), 0xFFFFFFFF)
        -- 0x0002e9d4 ADDI
        S.R24 = BitAnd((S.R24 + (288)), 0xFFFFFFFF)
        -- 0x0002e9d8 ADDI
        S.R23 = BitAnd((S.R23 + (288)), 0xFFFFFFFF)
        -- 0x0002e9dc BNE
        if S.R20 ~= S.R15 then S.pc = 0x2e488 else S.pc = 0x2e9e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e9c4] = 7

EsoDoom.AotBlocks[0x2e9e0] = function(S)
        -- 0x0002e9e0 LW
        S.R1 = S.mem[(S.R2 + (92))] or 0
        -- 0x0002e9e4 LW
        S.R8 = S.mem[(S.R2 + (88))] or 0
        -- 0x0002e9e8 LW
        S.R9 = S.mem[(S.R2 + (84))] or 0
        -- 0x0002e9ec LW
        S.R18 = S.mem[(S.R2 + (80))] or 0
        -- 0x0002e9f0 LW
        S.R19 = S.mem[(S.R2 + (76))] or 0
        -- 0x0002e9f4 LW
        S.R20 = S.mem[(S.R2 + (72))] or 0
        -- 0x0002e9f8 LW
        S.R21 = S.mem[(S.R2 + (68))] or 0
        -- 0x0002e9fc LW
        S.R22 = S.mem[(S.R2 + (64))] or 0
        -- 0x0002ea00 LW
        S.R23 = S.mem[(S.R2 + (60))] or 0
        -- 0x0002ea04 LW
        S.R24 = S.mem[(S.R2 + (56))] or 0
        -- 0x0002ea08 LW
        S.R25 = S.mem[(S.R2 + (52))] or 0
        -- 0x0002ea0c LW
        S.R26 = S.mem[(S.R2 + (48))] or 0
        -- 0x0002ea10 LW
        S.R27 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002ea14 ADDI
        S.R2 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x0002ea18 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2e9e0] = 15

EsoDoom.AotBlocks[0x2ea1c] = function(S)
        -- 0x0002ea1c LW
        S.R10 = S.mem[(S.R20 + (120))] or 0
        -- 0x0002ea20 ADDI
        S.R21 = BitAnd((S.R20 + (128)), 0xFFFFFFFF)
        -- 0x0002ea24 ADDI
        S.R27 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ea28 JAL
        S.R1 = 0x2ea2c
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x2ea1c] = 4

EsoDoom.AotBlocks[0x2ea2c] = function(S)
        -- 0x0002ea2c LW
        S.R10 = S.mem[(S.R20 + (124))] or 0
        -- 0x0002ea30 JAL
        S.R1 = 0x2ea34
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x2ea2c] = 2

EsoDoom.AotBlocks[0x2ea34] = function(S)
        -- 0x0002ea34 LW
        S.R19 = S.mem[(S.R21 + (0))] or 0
        -- 0x0002ea38 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002ea3c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ea40 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002ea44 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002ea48 SB
        do local a = S.R2 + (31)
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
        -- 0x0002ea4c JAL
        S.R1 = 0x2ea50
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2ea34] = 7

EsoDoom.AotBlocks[0x2ea50] = function(S)
        -- 0x0002ea50 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002ea54 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002ea58 BEQ
        if S.R10 == S.R0 then S.pc = 0x2ebe0 else S.pc = 0x2ea5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ea50] = 3

EsoDoom.AotBlocks[0x2ea5c] = function(S)
        -- 0x0002ea5c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002ea60 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ea64 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 8), 0xFFFFFFFF)
        -- 0x0002ea68 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002ea6c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002ea70 SB
        do local a = S.R2 + (31)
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
        -- 0x0002ea74 JAL
        S.R1 = 0x2ea78
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2ea5c] = 7

EsoDoom.AotBlocks[0x2ea78] = function(S)
        -- 0x0002ea78 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002ea7c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002ea80 BEQ
        if S.R10 == S.R0 then S.pc = 0x2ebc0 else S.pc = 0x2ea84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ea78] = 3

EsoDoom.AotBlocks[0x2ea84] = function(S)
        -- 0x0002ea84 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002ea88 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ea8c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 16), 0xFFFFFFFF)
        -- 0x0002ea90 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002ea94 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002ea98 SB
        do local a = S.R2 + (31)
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
        -- 0x0002ea9c JAL
        S.R1 = 0x2eaa0
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2ea84] = 7

EsoDoom.AotBlocks[0x2eaa0] = function(S)
        -- 0x0002eaa0 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002eaa4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002eaa8 BEQ
        if S.R10 == S.R0 then S.pc = 0x2ec00 else S.pc = 0x2eaac end
        return
end
EsoDoom.AotBlockInsnCounts[0x2eaa0] = 3

EsoDoom.AotBlocks[0x2eaac] = function(S)
        -- 0x0002eaac LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002eab0 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002eab4 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R19, 24), 0xFFFFFFFF)
        -- 0x0002eab8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002eabc ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002eac0 SB
        do local a = S.R2 + (31)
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
        -- 0x0002eac4 JAL
        S.R1 = 0x2eac8
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2eaac] = 7

EsoDoom.AotBlocks[0x2eac8] = function(S)
        -- 0x0002eac8 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002eacc OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002ead0 BEQ
        if S.R10 == S.R0 then S.pc = 0x2eb98 else S.pc = 0x2ead4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2eac8] = 3

EsoDoom.AotBlocks[0x2ead4] = function(S)
        -- 0x0002ead4 ADDI
        S.R21 = BitAnd((S.R21 + (4)), 0xFFFFFFFF)
        -- 0x0002ead8 BNE
        if S.R24 ~= S.R21 then S.pc = 0x2ea34 else S.pc = 0x2eadc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ead4] = 2

EsoDoom.AotBlocks[0x2eadc] = function(S)
        -- 0x0002eadc ADDI
        S.R26 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0002eae0 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002eae4 ADDI
        S.R27 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0002eae8 LW
        S.R19 = S.mem[(S.R26 + (164))] or 0
        -- 0x0002eaec LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002eaf0 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002eaf4 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002eaf8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002eafc SB
        do local a = S.R2 + (31)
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
        -- 0x0002eb00 JAL
        S.R1 = 0x2eb04
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2eadc] = 10

EsoDoom.AotBlocks[0x2eae8] = function(S)
        -- 0x0002eae8 LW
        S.R19 = S.mem[(S.R26 + (164))] or 0
        -- 0x0002eaec LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002eaf0 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002eaf4 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002eaf8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002eafc SB
        do local a = S.R2 + (31)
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
        -- 0x0002eb00 JAL
        S.R1 = 0x2eb04
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2eae8] = 7

EsoDoom.AotBlocks[0x2eb04] = function(S)
        -- 0x0002eb04 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002eb08 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002eb0c BEQ
        if S.R10 == S.R0 then S.pc = 0x2efc8 else S.pc = 0x2eb10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2eb04] = 3

EsoDoom.AotBlocks[0x2eb10] = function(S)
        -- 0x0002eb10 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002eb14 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002eb18 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 8), 0xFFFFFFFF)
        -- 0x0002eb1c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002eb20 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002eb24 SB
        do local a = S.R2 + (31)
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
        -- 0x0002eb28 JAL
        S.R1 = 0x2eb2c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2eb10] = 7

EsoDoom.AotBlocks[0x2eb2c] = function(S)
        -- 0x0002eb2c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002eb30 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002eb34 BEQ
        if S.R10 == S.R0 then S.pc = 0x2efa4 else S.pc = 0x2eb38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2eb2c] = 3

EsoDoom.AotBlocks[0x2eb38] = function(S)
        -- 0x0002eb38 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002eb3c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002eb40 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 16), 0xFFFFFFFF)
        -- 0x0002eb44 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002eb48 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002eb4c SB
        do local a = S.R2 + (31)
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
        -- 0x0002eb50 JAL
        S.R1 = 0x2eb54
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2eb38] = 7

EsoDoom.AotBlocks[0x2eb54] = function(S)
        -- 0x0002eb54 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002eb58 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002eb5c BEQ
        if S.R10 == S.R0 then S.pc = 0x2ef80 else S.pc = 0x2eb60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2eb54] = 3

EsoDoom.AotBlocks[0x2eb60] = function(S)
        -- 0x0002eb60 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002eb64 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002eb68 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R19, 24), 0xFFFFFFFF)
        -- 0x0002eb6c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002eb70 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002eb74 SB
        do local a = S.R2 + (31)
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
        -- 0x0002eb78 JAL
        S.R1 = 0x2eb7c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2eb60] = 7

EsoDoom.AotBlocks[0x2eb7c] = function(S)
        -- 0x0002eb7c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002eb80 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002eb84 BEQ
        if S.R10 == S.R0 then S.pc = 0x2ef4c else S.pc = 0x2eb88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2eb7c] = 3

EsoDoom.AotBlocks[0x2eb88] = function(S)
        -- 0x0002eb88 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x0002eb8c BEQ
        if S.R21 == S.R27 then S.pc = 0x2ec20 else S.pc = 0x2eb90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2eb88] = 2

EsoDoom.AotBlocks[0x2eb90] = function(S)
        -- 0x0002eb90 ADDI
        S.R26 = BitAnd((S.R26 + (4)), 0xFFFFFFFF)
        -- 0x0002eb94 JAL
        S.pc = 0x2eae8
        return
end
EsoDoom.AotBlockInsnCounts[0x2eb90] = 2

EsoDoom.AotBlocks[0x2eb98] = function(S)
        -- 0x0002eb98 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002eb9c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002eba0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002eba4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002eba8 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002ebac ADDI
        S.R21 = BitAnd((S.R21 + (4)), 0xFFFFFFFF)
        -- 0x0002ebb0 JAL
        S.R1 = 0x2ebb4
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2eb98] = 7

EsoDoom.AotBlocks[0x2ebb4] = function(S)
        -- 0x0002ebb4 SW
        S.mem[(S.R3 + (-276))] = S.R27
        -- 0x0002ebb8 BNE
        if S.R24 ~= S.R21 then S.pc = 0x2ea34 else S.pc = 0x2ebbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ebb4] = 2

EsoDoom.AotBlocks[0x2ebbc] = function(S)
        -- 0x0002ebbc JAL
        S.pc = 0x2eadc
        return
end
EsoDoom.AotBlockInsnCounts[0x2ebbc] = 1

EsoDoom.AotBlocks[0x2ebc0] = function(S)
        -- 0x0002ebc0 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002ebc4 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002ebc8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ebcc LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002ebd0 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002ebd4 JAL
        S.R1 = 0x2ebd8
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2ebc0] = 6

EsoDoom.AotBlocks[0x2ebd8] = function(S)
        -- 0x0002ebd8 SW
        S.mem[(S.R3 + (-276))] = S.R27
        -- 0x0002ebdc JAL
        S.pc = 0x2ea84
        return
end
EsoDoom.AotBlockInsnCounts[0x2ebd8] = 2

EsoDoom.AotBlocks[0x2ebe0] = function(S)
        -- 0x0002ebe0 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002ebe4 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002ebe8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ebec LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002ebf0 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002ebf4 JAL
        S.R1 = 0x2ebf8
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2ebe0] = 6

EsoDoom.AotBlocks[0x2ebf8] = function(S)
        -- 0x0002ebf8 SW
        S.mem[(S.R3 + (-276))] = S.R27
        -- 0x0002ebfc JAL
        S.pc = 0x2ea5c
        return
end
EsoDoom.AotBlockInsnCounts[0x2ebf8] = 2

EsoDoom.AotBlocks[0x2ec00] = function(S)
        -- 0x0002ec00 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002ec04 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002ec08 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ec0c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002ec10 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002ec14 JAL
        S.R1 = 0x2ec18
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2ec00] = 6

EsoDoom.AotBlocks[0x2ec18] = function(S)
        -- 0x0002ec18 SW
        S.mem[(S.R3 + (-276))] = S.R27
        -- 0x0002ec1c JAL
        S.pc = 0x2eaac
        return
end
EsoDoom.AotBlockInsnCounts[0x2ec18] = 2

EsoDoom.AotBlocks[0x2ec20] = function(S)
        -- 0x0002ec20 ADDI
        S.R26 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0002ec24 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002ec28 ADDI
        S.R27 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0002ec2c LW
        S.R19 = S.mem[(S.R26 + (180))] or 0
        -- 0x0002ec30 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002ec34 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ec38 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002ec3c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002ec40 SB
        do local a = S.R2 + (31)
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
        -- 0x0002ec44 JAL
        S.R1 = 0x2ec48
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2ec20] = 10

EsoDoom.AotBlocks[0x2ec2c] = function(S)
        -- 0x0002ec2c LW
        S.R19 = S.mem[(S.R26 + (180))] or 0
        -- 0x0002ec30 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002ec34 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ec38 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002ec3c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002ec40 SB
        do local a = S.R2 + (31)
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
        -- 0x0002ec44 JAL
        S.R1 = 0x2ec48
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2ec2c] = 7

EsoDoom.AotBlocks[0x2ec48] = function(S)
        -- 0x0002ec48 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002ec4c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002ec50 BEQ
        if S.R10 == S.R0 then S.pc = 0x2ef28 else S.pc = 0x2ec54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ec48] = 3

EsoDoom.AotBlocks[0x2ec54] = function(S)
        -- 0x0002ec54 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002ec58 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ec5c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 8), 0xFFFFFFFF)
        -- 0x0002ec60 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002ec64 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002ec68 SB
        do local a = S.R2 + (31)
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
        -- 0x0002ec6c JAL
        S.R1 = 0x2ec70
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2ec54] = 7

EsoDoom.AotBlocks[0x2ec70] = function(S)
        -- 0x0002ec70 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002ec74 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002ec78 BEQ
        if S.R10 == S.R0 then S.pc = 0x2ef04 else S.pc = 0x2ec7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ec70] = 3

EsoDoom.AotBlocks[0x2ec7c] = function(S)
        -- 0x0002ec7c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002ec80 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ec84 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 16), 0xFFFFFFFF)
        -- 0x0002ec88 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002ec8c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002ec90 SB
        do local a = S.R2 + (31)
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
        -- 0x0002ec94 JAL
        S.R1 = 0x2ec98
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2ec7c] = 7

EsoDoom.AotBlocks[0x2ec98] = function(S)
        -- 0x0002ec98 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002ec9c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002eca0 BEQ
        if S.R10 == S.R0 then S.pc = 0x2eee0 else S.pc = 0x2eca4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ec98] = 3

EsoDoom.AotBlocks[0x2eca4] = function(S)
        -- 0x0002eca4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002eca8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ecac SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R19, 24), 0xFFFFFFFF)
        -- 0x0002ecb0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002ecb4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002ecb8 SB
        do local a = S.R2 + (31)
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
        -- 0x0002ecbc JAL
        S.R1 = 0x2ecc0
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2eca4] = 7

EsoDoom.AotBlocks[0x2ecc0] = function(S)
        -- 0x0002ecc0 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002ecc4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002ecc8 BEQ
        if S.R10 == S.R0 then S.pc = 0x2eeac else S.pc = 0x2eccc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ecc0] = 3

EsoDoom.AotBlocks[0x2eccc] = function(S)
        -- 0x0002eccc ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x0002ecd0 BEQ
        if S.R21 == S.R27 then S.pc = 0x2e8c4 else S.pc = 0x2ecd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2eccc] = 2

EsoDoom.AotBlocks[0x2ecd4] = function(S)
        -- 0x0002ecd4 ADDI
        S.R26 = BitAnd((S.R26 + (4)), 0xFFFFFFFF)
        -- 0x0002ecd8 JAL
        S.pc = 0x2ec2c
        return
end
EsoDoom.AotBlockInsnCounts[0x2ecd4] = 2

EsoDoom.AotBlocks[0x2ecdc] = function(S)
        -- 0x0002ecdc LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002ece0 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002ece4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ece8 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002ecec ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002ecf0 JAL
        S.R1 = 0x2ecf4
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2ecdc] = 6

EsoDoom.AotBlocks[0x2ecf4] = function(S)
        -- 0x0002ecf4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ecf8 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002ecfc JAL
        S.pc = 0x2e7d0
        return
end
EsoDoom.AotBlockInsnCounts[0x2ecf4] = 3

EsoDoom.AotBlocks[0x2ed00] = function(S)
        -- 0x0002ed00 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002ed04 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002ed08 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ed0c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002ed10 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002ed14 JAL
        S.R1 = 0x2ed18
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2ed00] = 6

EsoDoom.AotBlocks[0x2ed18] = function(S)
        -- 0x0002ed18 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ed1c SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002ed20 JAL
        S.pc = 0x2e7a8
        return
end
EsoDoom.AotBlockInsnCounts[0x2ed18] = 3

EsoDoom.AotBlocks[0x2ed24] = function(S)
        -- 0x0002ed24 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002ed28 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002ed2c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ed30 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002ed34 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002ed38 JAL
        S.R1 = 0x2ed3c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2ed24] = 6

EsoDoom.AotBlocks[0x2ed3c] = function(S)
        -- 0x0002ed3c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ed40 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002ed44 JAL
        S.pc = 0x2e780
        return
end
EsoDoom.AotBlockInsnCounts[0x2ed3c] = 3

EsoDoom.AotBlocks[0x2ed48] = function(S)
        -- 0x0002ed48 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002ed4c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002ed50 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ed54 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002ed58 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002ed5c ADDI
        S.R21 = BitAnd((S.R21 + (4)), 0xFFFFFFFF)
        -- 0x0002ed60 JAL
        S.R1 = 0x2ed64
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2ed48] = 7

EsoDoom.AotBlocks[0x2ed64] = function(S)
        -- 0x0002ed64 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ed68 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002ed6c BNE
        if S.R23 ~= S.R21 then S.pc = 0x2e6ac else S.pc = 0x2ed70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ed64] = 3

EsoDoom.AotBlocks[0x2ed70] = function(S)
        -- 0x0002ed70 JAL
        S.pc = 0x2e754
        return
end
EsoDoom.AotBlockInsnCounts[0x2ed70] = 1

EsoDoom.AotBlocks[0x2ed74] = function(S)
        -- 0x0002ed74 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002ed78 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002ed7c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ed80 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002ed84 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002ed88 ADDI
        S.R21 = BitAnd((S.R21 + (4)), 0xFFFFFFFF)
        -- 0x0002ed8c JAL
        S.R1 = 0x2ed90
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2ed74] = 7

EsoDoom.AotBlocks[0x2ed90] = function(S)
        -- 0x0002ed90 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ed94 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002ed98 BNE
        if S.R23 ~= S.R21 then S.pc = 0x2e758 else S.pc = 0x2ed9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ed90] = 3

EsoDoom.AotBlocks[0x2ed9c] = function(S)
        -- 0x0002ed9c JAL
        S.pc = 0x2e800
        return
end
EsoDoom.AotBlockInsnCounts[0x2ed9c] = 1

EsoDoom.AotBlocks[0x2eda0] = function(S)
        -- 0x0002eda0 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002eda4 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002eda8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002edac LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002edb0 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002edb4 JAL
        S.R1 = 0x2edb8
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2eda0] = 6

EsoDoom.AotBlocks[0x2edb8] = function(S)
        -- 0x0002edb8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002edbc SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002edc0 JAL
        S.pc = 0x2e6d4
        return
end
EsoDoom.AotBlockInsnCounts[0x2edb8] = 3

EsoDoom.AotBlocks[0x2edc4] = function(S)
        -- 0x0002edc4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002edc8 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002edcc ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002edd0 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002edd4 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002edd8 JAL
        S.R1 = 0x2eddc
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2edc4] = 6

EsoDoom.AotBlocks[0x2eddc] = function(S)
        -- 0x0002eddc ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ede0 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002ede4 JAL
        S.pc = 0x2e724
        return
end
EsoDoom.AotBlockInsnCounts[0x2eddc] = 3

EsoDoom.AotBlocks[0x2ede8] = function(S)
        -- 0x0002ede8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002edec ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002edf0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002edf4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002edf8 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002edfc JAL
        S.R1 = 0x2ee00
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2ede8] = 6

EsoDoom.AotBlocks[0x2ee00] = function(S)
        -- 0x0002ee00 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ee04 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002ee08 JAL
        S.pc = 0x2e6fc
        return
end
EsoDoom.AotBlockInsnCounts[0x2ee00] = 3

EsoDoom.AotBlocks[0x2ee0c] = function(S)
        -- 0x0002ee0c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002ee10 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002ee14 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ee18 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002ee1c ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002ee20 JAL
        S.R1 = 0x2ee24
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2ee0c] = 6

EsoDoom.AotBlocks[0x2ee24] = function(S)
        -- 0x0002ee24 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ee28 ADD
        S.R21 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x0002ee2c SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002ee30 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0002ee34 BEQ
        if S.R21 == S.R15 then S.pc = 0x2ea1c else S.pc = 0x2ee38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ee24] = 5

EsoDoom.AotBlocks[0x2ee38] = function(S)
        -- 0x0002ee38 ADD
        S.R26 = BitAnd((S.R26 + S.R15), 0xFFFFFFFF)
        -- 0x0002ee3c JAL
        S.pc = 0x2e814
        return
end
EsoDoom.AotBlockInsnCounts[0x2ee38] = 2

EsoDoom.AotBlocks[0x2ee40] = function(S)
        -- 0x0002ee40 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002ee44 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002ee48 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ee4c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002ee50 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002ee54 JAL
        S.R1 = 0x2ee58
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2ee40] = 6

EsoDoom.AotBlocks[0x2ee58] = function(S)
        -- 0x0002ee58 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ee5c SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002ee60 JAL
        S.pc = 0x2e88c
        return
end
EsoDoom.AotBlockInsnCounts[0x2ee58] = 3

EsoDoom.AotBlocks[0x2ee64] = function(S)
        -- 0x0002ee64 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002ee68 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002ee6c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ee70 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002ee74 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002ee78 JAL
        S.R1 = 0x2ee7c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2ee64] = 6

EsoDoom.AotBlocks[0x2ee7c] = function(S)
        -- 0x0002ee7c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ee80 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002ee84 JAL
        S.pc = 0x2e864
        return
end
EsoDoom.AotBlockInsnCounts[0x2ee7c] = 3

EsoDoom.AotBlocks[0x2ee88] = function(S)
        -- 0x0002ee88 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002ee8c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002ee90 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ee94 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002ee98 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002ee9c JAL
        S.R1 = 0x2eea0
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2ee88] = 6

EsoDoom.AotBlocks[0x2eea0] = function(S)
        -- 0x0002eea0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002eea4 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002eea8 JAL
        S.pc = 0x2e83c
        return
end
EsoDoom.AotBlockInsnCounts[0x2eea0] = 3

EsoDoom.AotBlocks[0x2eeac] = function(S)
        -- 0x0002eeac LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002eeb0 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002eeb4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002eeb8 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002eebc ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002eec0 JAL
        S.R1 = 0x2eec4
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2eeac] = 6

EsoDoom.AotBlocks[0x2eec4] = function(S)
        -- 0x0002eec4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002eec8 ADD
        S.R21 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x0002eecc SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002eed0 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0002eed4 BEQ
        if S.R21 == S.R15 then S.pc = 0x2e8c4 else S.pc = 0x2eed8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2eec4] = 5

EsoDoom.AotBlocks[0x2eed8] = function(S)
        -- 0x0002eed8 ADD
        S.R26 = BitAnd((S.R26 + S.R15), 0xFFFFFFFF)
        -- 0x0002eedc JAL
        S.pc = 0x2ec2c
        return
end
EsoDoom.AotBlockInsnCounts[0x2eed8] = 2

EsoDoom.AotBlocks[0x2eee0] = function(S)
        -- 0x0002eee0 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002eee4 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002eee8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002eeec LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002eef0 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002eef4 JAL
        S.R1 = 0x2eef8
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2eee0] = 6

EsoDoom.AotBlocks[0x2eef8] = function(S)
        -- 0x0002eef8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002eefc SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002ef00 JAL
        S.pc = 0x2eca4
        return
end
EsoDoom.AotBlockInsnCounts[0x2eef8] = 3

EsoDoom.AotBlocks[0x2ef04] = function(S)
        -- 0x0002ef04 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002ef08 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002ef0c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ef10 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002ef14 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002ef18 JAL
        S.R1 = 0x2ef1c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2ef04] = 6

EsoDoom.AotBlocks[0x2ef08] = function(S)
        -- 0x0002ef08 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002ef0c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ef10 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002ef14 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002ef18 JAL
        S.R1 = 0x2ef1c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2ef08] = 5

EsoDoom.AotBlocks[0x2ef1c] = function(S)
        -- 0x0002ef1c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ef20 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002ef24 JAL
        S.pc = 0x2ec7c
        return
end
EsoDoom.AotBlockInsnCounts[0x2ef1c] = 3

EsoDoom.AotBlocks[0x2ef28] = function(S)
        -- 0x0002ef28 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002ef2c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002ef30 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ef34 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002ef38 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002ef3c JAL
        S.R1 = 0x2ef40
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2ef28] = 6

EsoDoom.AotBlocks[0x2ef40] = function(S)
        -- 0x0002ef40 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ef44 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002ef48 JAL
        S.pc = 0x2ec54
        return
end
EsoDoom.AotBlockInsnCounts[0x2ef40] = 3

EsoDoom.AotBlocks[0x2ef4c] = function(S)
        -- 0x0002ef4c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002ef50 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002ef54 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ef58 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002ef5c ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002ef60 JAL
        S.R1 = 0x2ef64
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2ef4c] = 6

EsoDoom.AotBlocks[0x2ef64] = function(S)
        -- 0x0002ef64 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ef68 ADD
        S.R21 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x0002ef6c SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002ef70 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0002ef74 BEQ
        if S.R21 == S.R15 then S.pc = 0x2ec20 else S.pc = 0x2ef78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ef64] = 5

EsoDoom.AotBlocks[0x2ef78] = function(S)
        -- 0x0002ef78 ADD
        S.R26 = BitAnd((S.R26 + S.R15), 0xFFFFFFFF)
        -- 0x0002ef7c JAL
        S.pc = 0x2eae8
        return
end
EsoDoom.AotBlockInsnCounts[0x2ef78] = 2

EsoDoom.AotBlocks[0x2ef80] = function(S)
        -- 0x0002ef80 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002ef84 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002ef88 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ef8c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002ef90 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002ef94 JAL
        S.R1 = 0x2ef98
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2ef80] = 6

EsoDoom.AotBlocks[0x2ef98] = function(S)
        -- 0x0002ef98 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ef9c SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002efa0 JAL
        S.pc = 0x2eb60
        return
end
EsoDoom.AotBlockInsnCounts[0x2ef98] = 3

EsoDoom.AotBlocks[0x2efa4] = function(S)
        -- 0x0002efa4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002efa8 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002efac ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002efb0 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002efb4 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002efb8 JAL
        S.R1 = 0x2efbc
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2efa4] = 6

EsoDoom.AotBlocks[0x2efbc] = function(S)
        -- 0x0002efbc ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002efc0 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002efc4 JAL
        S.pc = 0x2eb38
        return
end
EsoDoom.AotBlockInsnCounts[0x2efbc] = 3

EsoDoom.AotBlocks[0x2efc8] = function(S)
        -- 0x0002efc8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002efcc ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002efd0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002efd4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002efd8 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002efdc JAL
        S.R1 = 0x2efe0
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2efc8] = 6

EsoDoom.AotBlocks[0x2efe0] = function(S)
        -- 0x0002efe0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002efe4 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002efe8 JAL
        S.pc = 0x2eb10
        return
end
EsoDoom.AotBlockInsnCounts[0x2efe0] = 3

EsoDoom.AotBlocks[0x2efec] = function(S)
        -- 0x0002efec ADDI
        S.R18 = BitAnd((S.R2 + (31)), 0xFFFFFFFF)
        -- 0x0002eff0 JAL
        S.pc = 0x2e524
        return
end
EsoDoom.AotBlockInsnCounts[0x2efec] = 2

EsoDoom.AotBlocks[0x2eff4] = function(S)
        -- 0x0002eff4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002eff8 LUI
        S.R10 = 0x69000
        -- 0x0002effc ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x0002f000 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002f004 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002f008 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f00c JAL
        S.R1 = 0x2f010
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2eff4] = 7

EsoDoom.AotBlocks[0x2f010] = function(S)
        -- 0x0002f010 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f014 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002f018 JAL
        S.pc = 0x2e670
        return
end
EsoDoom.AotBlockInsnCounts[0x2f010] = 3

EsoDoom.AotBlocks[0x2f01c] = function(S)
        -- 0x0002f01c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002f020 LUI
        S.R10 = 0x69000
        -- 0x0002f024 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x0002f028 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002f02c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002f030 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f034 JAL
        S.R1 = 0x2f038
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2f01c] = 7

EsoDoom.AotBlocks[0x2f038] = function(S)
        -- 0x0002f038 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f03c SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002f040 JAL
        S.pc = 0x2e648
        return
end
EsoDoom.AotBlockInsnCounts[0x2f038] = 3

EsoDoom.AotBlocks[0x2f044] = function(S)
        -- 0x0002f044 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002f048 LUI
        S.R10 = 0x69000
        -- 0x0002f04c ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x0002f050 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002f054 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002f058 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f05c JAL
        S.R1 = 0x2f060
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2f044] = 7

EsoDoom.AotBlocks[0x2f060] = function(S)
        -- 0x0002f060 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f064 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002f068 JAL
        S.pc = 0x2e620
        return
end
EsoDoom.AotBlockInsnCounts[0x2f060] = 3

EsoDoom.AotBlocks[0x2f06c] = function(S)
        -- 0x0002f06c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002f070 LUI
        S.R10 = 0x69000
        -- 0x0002f074 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x0002f078 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002f07c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002f080 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f084 JAL
        S.R1 = 0x2f088
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2f06c] = 7

EsoDoom.AotBlocks[0x2f088] = function(S)
        -- 0x0002f088 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f08c SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002f090 JAL
        S.pc = 0x2e5fc
        return
end
EsoDoom.AotBlockInsnCounts[0x2f088] = 3

EsoDoom.AotBlocks[0x2f094] = function(S)
        -- 0x0002f094 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002f098 LUI
        S.R10 = 0x69000
        -- 0x0002f09c ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x0002f0a0 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002f0a4 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002f0a8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f0ac JAL
        S.R1 = 0x2f0b0
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2f094] = 7

EsoDoom.AotBlocks[0x2f0b0] = function(S)
        -- 0x0002f0b0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f0b4 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002f0b8 JAL
        S.pc = 0x2e5d4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f0b0] = 3

EsoDoom.AotBlocks[0x2f0bc] = function(S)
        -- 0x0002f0bc LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002f0c0 LUI
        S.R10 = 0x69000
        -- 0x0002f0c4 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x0002f0c8 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002f0cc ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002f0d0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f0d4 JAL
        S.R1 = 0x2f0d8
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2f0bc] = 7

EsoDoom.AotBlocks[0x2f0d8] = function(S)
        -- 0x0002f0d8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f0dc SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002f0e0 JAL
        S.pc = 0x2e5ac
        return
end
EsoDoom.AotBlockInsnCounts[0x2f0d8] = 3

EsoDoom.AotBlocks[0x2f0e4] = function(S)
        -- 0x0002f0e4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002f0e8 LUI
        S.R10 = 0x69000
        -- 0x0002f0ec ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x0002f0f0 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002f0f4 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002f0f8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f0fc JAL
        S.R1 = 0x2f100
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2f0e4] = 7

EsoDoom.AotBlocks[0x2f100] = function(S)
        -- 0x0002f100 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f104 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002f108 JAL
        S.pc = 0x2e584
        return
end
EsoDoom.AotBlockInsnCounts[0x2f100] = 3

EsoDoom.AotBlocks[0x2f10c] = function(S)
        -- 0x0002f10c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002f110 LUI
        S.R10 = 0x69000
        -- 0x0002f114 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x0002f118 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002f11c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002f120 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f124 JAL
        S.R1 = 0x2f128
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2f10c] = 7

EsoDoom.AotBlocks[0x2f128] = function(S)
        -- 0x0002f128 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f12c SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002f130 JAL
        S.pc = 0x2e55c
        return
end
EsoDoom.AotBlockInsnCounts[0x2f128] = 3

EsoDoom.AotBlocks[0x2f134] = function(S)
        -- 0x0002f134 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002f138 LUI
        S.R10 = 0x69000
        -- 0x0002f13c ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x0002f140 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002f144 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002f148 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f14c JAL
        S.R1 = 0x2f150
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2f134] = 7

EsoDoom.AotBlocks[0x2f150] = function(S)
        -- 0x0002f150 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f154 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002f158 JAL
        S.pc = 0x2e4cc
        return
end
EsoDoom.AotBlockInsnCounts[0x2f150] = 3

EsoDoom.AotBlocks[0x2f15c] = function(S)
        -- 0x0002f15c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002f160 LUI
        S.R10 = 0x69000
        -- 0x0002f164 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x0002f168 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002f16c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002f170 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0002f174 JAL
        S.R1 = 0x2f178
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2f15c] = 7

EsoDoom.AotBlocks[0x2f178] = function(S)
        -- 0x0002f178 SW
        S.mem[(S.R3 + (-276))] = S.R21
        -- 0x0002f17c JAL
        S.pc = 0x2e4f8
        return
end
EsoDoom.AotBlockInsnCounts[0x2f178] = 2

EsoDoom.AotBlocks[0x2f180] = function(S)
        -- 0x0002f180 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002f184 LUI
        S.R10 = 0x69000
        -- 0x0002f188 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x0002f18c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002f190 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0002f194 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f198 JAL
        S.R1 = 0x2f19c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2f180] = 7

EsoDoom.AotBlocks[0x2f19c] = function(S)
        -- 0x0002f19c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f1a0 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002f1a4 JAL
        S.pc = 0x2e524
        return
end
EsoDoom.AotBlockInsnCounts[0x2f19c] = 3

EsoDoom.AotBlocks[0x2f1a8] = function(S)
        -- 0x0002f1a8 ADDI
        S.R2 = BitAnd((S.R2 + (-96)), 0xFFFFFFFF)
        -- 0x0002f1ac SW
        S.mem[(S.R2 + (76))] = S.R19
        -- 0x0002f1b0 LUI
        S.R14 = 0x498000
        -- 0x0002f1b4 LUI
        S.R19 = 0x498000
        -- 0x0002f1b8 LUI
        S.R15 = 0x488000
        -- 0x0002f1bc ADDI
        S.R19 = BitAnd((S.R19 + (-172)), 0xFFFFFFFF)
        -- 0x0002f1c0 SW
        S.mem[(S.R2 + (64))] = S.R22
        -- 0x0002f1c4 ADDI
        S.R14 = BitAnd((S.R14 + (980)), 0xFFFFFFFF)
        -- 0x0002f1c8 LUI
        S.R22 = 0x69000
        -- 0x0002f1cc ADDI
        S.R15 = BitAnd((S.R15 + (-1456)), 0xFFFFFFFF)
        -- 0x0002f1d0 SW
        S.mem[(S.R2 + (56))] = S.R24
        -- 0x0002f1d4 SW
        S.mem[(S.R2 + (52))] = S.R25
        -- 0x0002f1d8 SW
        S.mem[(S.R2 + (48))] = S.R26
        -- 0x0002f1dc SW
        S.mem[(S.R2 + (92))] = S.R1
        -- 0x0002f1e0 SW
        S.mem[(S.R2 + (88))] = S.R8
        -- 0x0002f1e4 SW
        S.mem[(S.R2 + (84))] = S.R9
        -- 0x0002f1e8 SW
        S.mem[(S.R2 + (80))] = S.R18
        -- 0x0002f1ec SW
        S.mem[(S.R2 + (72))] = S.R20
        -- 0x0002f1f0 SW
        S.mem[(S.R2 + (68))] = S.R21
        -- 0x0002f1f4 SW
        S.mem[(S.R2 + (60))] = S.R23
        -- 0x0002f1f8 SW
        S.mem[(S.R2 + (44))] = S.R27
        -- 0x0002f1fc ADDI
        S.R25 = BitAnd((S.R19 + (164)), 0xFFFFFFFF)
        -- 0x0002f200 ADDI
        S.R24 = BitAnd((S.R19 + (24)), 0xFFFFFFFF)
        -- 0x0002f204 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0002f208 ADDI
        S.R22 = BitAnd((S.R22 + (1884)), 0xFFFFFFFF)
        -- 0x0002f20c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0002f210 ADDI
        S.R26 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0002f214 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002f218 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002f21c BEQ
        if S.R15 == S.R0 then S.pc = 0x2f794 else S.pc = 0x2f220 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f1a8] = 30

EsoDoom.AotBlocks[0x2f214] = function(S)
        -- 0x0002f214 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002f218 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002f21c BEQ
        if S.R15 == S.R0 then S.pc = 0x2f794 else S.pc = 0x2f220 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f214] = 3

EsoDoom.AotBlocks[0x2f220] = function(S)
        -- 0x0002f220 LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f224 JAL
        S.R1 = 0x2f228
        S.pc = 0x52798
        return
end
EsoDoom.AotBlockInsnCounts[0x2f220] = 2

EsoDoom.AotBlocks[0x2f228] = function(S)
        -- 0x0002f228 SUB
        S.R20 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x0002f22c ANDI
        S.R20 = EsoDoom.BitAnd(S.R20, 0x3)
        -- 0x0002f230 BEQ
        if S.R20 == S.R0 then S.pc = 0x2fddc else S.pc = 0x2f234 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f228] = 3

EsoDoom.AotBlocks[0x2f234] = function(S)
        -- 0x0002f234 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f238 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f23c ADDI
        S.R18 = BitAnd((S.R2 + (31)), 0xFFFFFFFF)
        -- 0x0002f240 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f244 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f248 JAL
        S.R1 = 0x2f24c
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2f234] = 6

EsoDoom.AotBlocks[0x2f24c] = function(S)
        -- 0x0002f24c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f250 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f254 BEQ
        if S.R10 == S.R0 then S.pc = 0x2ff24 else S.pc = 0x2f258 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f24c] = 3

EsoDoom.AotBlocks[0x2f258] = function(S)
        -- 0x0002f258 ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f25c BEQ
        if S.R20 == S.R21 then S.pc = 0x2f2a8 else S.pc = 0x2f260 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f258] = 2

EsoDoom.AotBlocks[0x2f260] = function(S)
        -- 0x0002f260 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f264 ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0002f268 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0002f26c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f270 JAL
        S.R1 = 0x2f274
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2f260] = 5

EsoDoom.AotBlocks[0x2f274] = function(S)
        -- 0x0002f274 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f278 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f27c BEQ
        if S.R10 == S.R0 then S.pc = 0x2ff4c else S.pc = 0x2f280 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f274] = 3

EsoDoom.AotBlocks[0x2f280] = function(S)
        -- 0x0002f280 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0002f284 BNE
        if S.R20 ~= S.R15 then S.pc = 0x2f2a8 else S.pc = 0x2f288 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f280] = 2

EsoDoom.AotBlocks[0x2f288] = function(S)
        -- 0x0002f288 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f28c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f290 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f294 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f298 JAL
        S.R1 = 0x2f29c
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2f288] = 5

EsoDoom.AotBlocks[0x2f29c] = function(S)
        -- 0x0002f29c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f2a0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f2a4 BEQ
        if S.R10 == S.R0 then S.pc = 0x2ff70 else S.pc = 0x2f2a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f29c] = 3

EsoDoom.AotBlocks[0x2f2a8] = function(S)
        -- 0x0002f2a8 JAL
        S.R1 = 0x2f2ac
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x2f2a8] = 1

EsoDoom.AotBlocks[0x2f2ac] = function(S)
        -- 0x0002f2ac SW
        S.mem[(S.R19 + (0))] = S.R10
        -- 0x0002f2b0 JAL
        S.R1 = 0x2f2b4
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x2f2ac] = 2

EsoDoom.AotBlocks[0x2f2b4] = function(S)
        -- 0x0002f2b4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f2b8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f2bc SW
        S.mem[(S.R19 + (4))] = S.R10
        -- 0x0002f2c0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f2c4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f2c8 JAL
        S.R1 = 0x2f2cc
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2f2b4] = 6

EsoDoom.AotBlocks[0x2f2cc] = function(S)
        -- 0x0002f2cc LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f2d0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f2d4 BEQ
        if S.R10 == S.R0 then S.pc = 0x2fefc else S.pc = 0x2f2d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f2cc] = 3

EsoDoom.AotBlocks[0x2f2d8] = function(S)
        -- 0x0002f2d8 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f2dc LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f2e0 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f2e4 SB
        do local a = S.R19 + (8)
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
        -- 0x0002f2e8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f2ec ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f2f0 JAL
        S.R1 = 0x2f2f4
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2f2d8] = 7

EsoDoom.AotBlocks[0x2f2f4] = function(S)
        -- 0x0002f2f4 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f2f8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f2fc BEQ
        if S.R10 == S.R0 then S.pc = 0x2fed4 else S.pc = 0x2f300 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f2f4] = 3

EsoDoom.AotBlocks[0x2f300] = function(S)
        -- 0x0002f300 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f304 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f308 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f30c SB
        do local a = S.R19 + (9)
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
        -- 0x0002f310 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f314 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f318 JAL
        S.R1 = 0x2f31c
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2f300] = 7

EsoDoom.AotBlocks[0x2f314] = function(S)
        -- 0x0002f314 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f318 JAL
        S.R1 = 0x2f31c
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2f314] = 2

EsoDoom.AotBlocks[0x2f31c] = function(S)
        -- 0x0002f31c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f320 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f324 BEQ
        if S.R10 == S.R0 then S.pc = 0x2feac else S.pc = 0x2f328 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f31c] = 3

EsoDoom.AotBlocks[0x2f328] = function(S)
        -- 0x0002f328 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f32c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f330 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f334 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f338 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R20 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f33c JAL
        S.R1 = 0x2f340
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2f328] = 6

EsoDoom.AotBlocks[0x2f340] = function(S)
        -- 0x0002f340 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f344 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f348 BEQ
        if S.R10 == S.R0 then S.pc = 0x2fe84 else S.pc = 0x2f34c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f340] = 3

EsoDoom.AotBlocks[0x2f34c] = function(S)
        -- 0x0002f34c LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f350 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f354 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f358 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0002f35c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R20), 0xFFFFFFFF)
        -- 0x0002f360 SH
        do local a = S.R19 + (10)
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
        -- 0x0002f364 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f368 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f36c JAL
        S.R1 = 0x2f370
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2f34c] = 9

EsoDoom.AotBlocks[0x2f370] = function(S)
        -- 0x0002f370 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f374 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f378 BEQ
        if S.R10 == S.R0 then S.pc = 0x2fe5c else S.pc = 0x2f37c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f370] = 3

EsoDoom.AotBlocks[0x2f37c] = function(S)
        -- 0x0002f37c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f380 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f384 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f388 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f38c LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R20 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f390 JAL
        S.R1 = 0x2f394
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2f37c] = 6

EsoDoom.AotBlocks[0x2f394] = function(S)
        -- 0x0002f394 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f398 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f39c BEQ
        if S.R10 == S.R0 then S.pc = 0x2fe34 else S.pc = 0x2f3a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f394] = 3

EsoDoom.AotBlocks[0x2f3a0] = function(S)
        -- 0x0002f3a0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f3a4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f3a8 SB
        do local a = S.R19 + (14)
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
        -- 0x0002f3ac ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f3b0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f3b4 JAL
        S.R1 = 0x2f3b8
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2f3a0] = 6

EsoDoom.AotBlocks[0x2f3b8] = function(S)
        -- 0x0002f3b8 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f3bc OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f3c0 BEQ
        if S.R10 == S.R0 then S.pc = 0x2fe0c else S.pc = 0x2f3c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f3b8] = 3

EsoDoom.AotBlocks[0x2f3c4] = function(S)
        -- 0x0002f3c4 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f3c8 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f3cc ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f3d0 SB
        do local a = S.R19 + (12)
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
        -- 0x0002f3d4 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f3d8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f3dc JAL
        S.R1 = 0x2f3e0
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2f3c4] = 7

EsoDoom.AotBlocks[0x2f3e0] = function(S)
        -- 0x0002f3e0 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f3e4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f3e8 BEQ
        if S.R10 == S.R0 then S.pc = 0x2fde4 else S.pc = 0x2f3ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f3e0] = 3

EsoDoom.AotBlocks[0x2f3ec] = function(S)
        -- 0x0002f3ec LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f3f0 ADDI
        S.R20 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0002f3f4 SB
        do local a = S.R19 + (13)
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
        -- 0x0002f3f8 JAL
        S.R1 = 0x2f3fc
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x2f3ec] = 4

EsoDoom.AotBlocks[0x2f3fc] = function(S)
        -- 0x0002f3fc SW
        S.mem[(S.R19 + (24))] = S.R10
        -- 0x0002f400 JAL
        S.R1 = 0x2f404
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x2f3fc] = 2

EsoDoom.AotBlocks[0x2f404] = function(S)
        -- 0x0002f404 SW
        S.mem[(S.R19 + (28))] = S.R10
        -- 0x0002f408 JAL
        S.R1 = 0x2f40c
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x2f404] = 2

EsoDoom.AotBlocks[0x2f40c] = function(S)
        -- 0x0002f40c SW
        S.mem[(S.R19 + (32))] = S.R10
        -- 0x0002f410 JAL
        S.R1 = 0x2f414
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x2f40c] = 2

EsoDoom.AotBlocks[0x2f414] = function(S)
        -- 0x0002f414 SW
        S.mem[(S.R19 + (36))] = S.R10
        -- 0x0002f418 JAL
        S.R1 = 0x2f41c
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x2f414] = 2

EsoDoom.AotBlocks[0x2f41c] = function(S)
        -- 0x0002f41c SW
        S.mem[(S.R19 + (40))] = S.R10
        -- 0x0002f420 JAL
        S.R1 = 0x2f424
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x2f41c] = 2

EsoDoom.AotBlocks[0x2f424] = function(S)
        -- 0x0002f424 SW
        S.mem[(S.R19 + (44))] = S.R10
        -- 0x0002f428 JAL
        S.R1 = 0x2f42c
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x2f424] = 2

EsoDoom.AotBlocks[0x2f42c] = function(S)
        -- 0x0002f42c SW
        S.mem[(S.R19 + (48))] = S.R10
        -- 0x0002f430 JAL
        S.pc = 0x2f4c8
        return
end
EsoDoom.AotBlockInsnCounts[0x2f42c] = 2

EsoDoom.AotBlocks[0x2f434] = function(S)
        -- 0x0002f434 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f438 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f43c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f440 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f444 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R23 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f448 JAL
        S.R1 = 0x2f44c
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2f434] = 6

EsoDoom.AotBlocks[0x2f44c] = function(S)
        -- 0x0002f44c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f450 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f454 BEQ
        if S.R10 == S.R0 then S.pc = 0x2fbdc else S.pc = 0x2f458 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f44c] = 3

EsoDoom.AotBlocks[0x2f458] = function(S)
        -- 0x0002f458 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f45c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f460 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f464 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f468 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R21 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f46c JAL
        S.R1 = 0x2f470
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2f458] = 6

EsoDoom.AotBlocks[0x2f470] = function(S)
        -- 0x0002f470 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f474 SLLI
        S.R21 = BitAnd((S.R21 * 256), 0xFFFFFFFF)
        -- 0x0002f478 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f47c BEQ
        if S.R10 == S.R0 then S.pc = 0x2fbb8 else S.pc = 0x2f480 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f470] = 4

EsoDoom.AotBlocks[0x2f480] = function(S)
        -- 0x0002f480 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f484 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f488 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f48c SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0002f490 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f494 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f498 OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R15, S.R21), 0xFFFFFFFF)
        -- 0x0002f49c JAL
        S.R1 = 0x2f4a0
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2f480] = 8

EsoDoom.AotBlocks[0x2f4a0] = function(S)
        -- 0x0002f4a0 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f4a4 OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R21, S.R23), 0xFFFFFFFF)
        -- 0x0002f4a8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f4ac BEQ
        if S.R10 == S.R0 then S.pc = 0x2fc00 else S.pc = 0x2f4b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f4a0] = 4

EsoDoom.AotBlocks[0x2f4b0] = function(S)
        -- 0x0002f4b0 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f4b4 SLLI
        S.R15 = BitAnd((S.R15 * 16777216), 0xFFFFFFFF)
        -- 0x0002f4b8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R21), 0xFFFFFFFF)
        -- 0x0002f4bc SW
        S.mem[(S.R20 + (52))] = S.R15
        -- 0x0002f4c0 ADDI
        S.R20 = BitAnd((S.R20 + (4)), 0xFFFFFFFF)
        -- 0x0002f4c4 BEQ
        if S.R24 == S.R20 then S.pc = 0x2f7f4 else S.pc = 0x2f4c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f4b0] = 6

EsoDoom.AotBlocks[0x2f4b4] = function(S)
        -- 0x0002f4b4 SLLI
        S.R15 = BitAnd((S.R15 * 16777216), 0xFFFFFFFF)
        -- 0x0002f4b8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R21), 0xFFFFFFFF)
        -- 0x0002f4bc SW
        S.mem[(S.R20 + (52))] = S.R15
        -- 0x0002f4c0 ADDI
        S.R20 = BitAnd((S.R20 + (4)), 0xFFFFFFFF)
        -- 0x0002f4c4 BEQ
        if S.R24 == S.R20 then S.pc = 0x2f7f4 else S.pc = 0x2f4c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f4b4] = 5

EsoDoom.AotBlocks[0x2f4c8] = function(S)
        -- 0x0002f4c8 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f4cc ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f4d0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f4d4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f4d8 JAL
        S.R1 = 0x2f4dc
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2f4c8] = 5

EsoDoom.AotBlocks[0x2f4dc] = function(S)
        -- 0x0002f4dc LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f4e0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f4e4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x2f434 else S.pc = 0x2f4e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f4dc] = 3

EsoDoom.AotBlocks[0x2f4e8] = function(S)
        -- 0x0002f4e8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002f4ec ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002f4f0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f4f4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002f4f8 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002f4fc JAL
        S.R1 = 0x2f500
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2f4e8] = 6

EsoDoom.AotBlocks[0x2f500] = function(S)
        -- 0x0002f500 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f504 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002f508 JAL
        S.pc = 0x2f434
        return
end
EsoDoom.AotBlockInsnCounts[0x2f500] = 3

EsoDoom.AotBlocks[0x2f50c] = function(S)
        -- 0x0002f50c ADDI
        S.R23 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0002f510 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002f514 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f518 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f51c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f520 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f524 JAL
        S.R1 = 0x2f528
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2f50c] = 7

EsoDoom.AotBlocks[0x2f514] = function(S)
        -- 0x0002f514 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f518 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f51c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f520 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f524 JAL
        S.R1 = 0x2f528
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2f514] = 5

EsoDoom.AotBlocks[0x2f528] = function(S)
        -- 0x0002f528 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f52c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f530 BEQ
        if S.R10 == S.R0 then S.pc = 0x2fd70 else S.pc = 0x2f534 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f528] = 3

EsoDoom.AotBlocks[0x2f534] = function(S)
        -- 0x0002f534 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f538 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f53c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f540 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f544 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R27 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f548 JAL
        S.R1 = 0x2f54c
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2f534] = 6

EsoDoom.AotBlocks[0x2f54c] = function(S)
        -- 0x0002f54c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f550 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f554 BEQ
        if S.R10 == S.R0 then S.pc = 0x2fd4c else S.pc = 0x2f558 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f54c] = 3

EsoDoom.AotBlocks[0x2f558] = function(S)
        -- 0x0002f558 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f55c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f560 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f564 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f568 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R20 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f56c JAL
        S.R1 = 0x2f570
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2f558] = 6

EsoDoom.AotBlocks[0x2f570] = function(S)
        -- 0x0002f570 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f574 SLLI
        S.R20 = BitAnd((S.R20 * 256), 0xFFFFFFFF)
        -- 0x0002f578 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f57c BEQ
        if S.R10 == S.R0 then S.pc = 0x2fd28 else S.pc = 0x2f580 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f570] = 4

EsoDoom.AotBlocks[0x2f580] = function(S)
        -- 0x0002f580 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f584 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f588 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f58c SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0002f590 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f594 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f598 OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R15, S.R20), 0xFFFFFFFF)
        -- 0x0002f59c JAL
        S.R1 = 0x2f5a0
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2f580] = 8

EsoDoom.AotBlocks[0x2f5a0] = function(S)
        -- 0x0002f5a0 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f5a4 OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R20, S.R27), 0xFFFFFFFF)
        -- 0x0002f5a8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f5ac BEQ
        if S.R10 == S.R0 then S.pc = 0x2fb38 else S.pc = 0x2f5b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f5a0] = 4

EsoDoom.AotBlocks[0x2f5b0] = function(S)
        -- 0x0002f5b0 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f5b4 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x0002f5b8 SLLI
        S.R15 = BitAnd((S.R15 * 16777216), 0xFFFFFFFF)
        -- 0x0002f5bc OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R20), 0xFFFFFFFF)
        -- 0x0002f5c0 SW
        S.mem[(S.R23 + (164))] = S.R15
        -- 0x0002f5c4 BNE
        if S.R21 ~= S.R26 then S.pc = 0x2fb70 else S.pc = 0x2f5c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f5b0] = 6

EsoDoom.AotBlocks[0x2f5c8] = function(S)
        -- 0x0002f5c8 ADDI
        S.R23 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0002f5cc ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002f5d0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f5d4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f5d8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f5dc ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f5e0 JAL
        S.R1 = 0x2f5e4
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2f5c8] = 7

EsoDoom.AotBlocks[0x2f5d0] = function(S)
        -- 0x0002f5d0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f5d4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f5d8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f5dc ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f5e0 JAL
        S.R1 = 0x2f5e4
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2f5d0] = 5

EsoDoom.AotBlocks[0x2f5e4] = function(S)
        -- 0x0002f5e4 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f5e8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f5ec BEQ
        if S.R10 == S.R0 then S.pc = 0x2fd04 else S.pc = 0x2f5f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f5e4] = 3

EsoDoom.AotBlocks[0x2f5f0] = function(S)
        -- 0x0002f5f0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f5f4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f5f8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f5fc ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f600 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R27 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f604 JAL
        S.R1 = 0x2f608
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2f5f0] = 6

EsoDoom.AotBlocks[0x2f608] = function(S)
        -- 0x0002f608 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f60c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f610 BEQ
        if S.R10 == S.R0 then S.pc = 0x2fcbc else S.pc = 0x2f614 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f608] = 3

EsoDoom.AotBlocks[0x2f614] = function(S)
        -- 0x0002f614 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f618 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f61c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f620 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f624 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R20 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f628 JAL
        S.R1 = 0x2f62c
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2f614] = 6

EsoDoom.AotBlocks[0x2f62c] = function(S)
        -- 0x0002f62c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f630 SLLI
        S.R20 = BitAnd((S.R20 * 256), 0xFFFFFFFF)
        -- 0x0002f634 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f638 BEQ
        if S.R10 == S.R0 then S.pc = 0x2fc98 else S.pc = 0x2f63c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f62c] = 4

EsoDoom.AotBlocks[0x2f63c] = function(S)
        -- 0x0002f63c LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f640 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f644 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f648 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0002f64c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f650 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f654 OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R15, S.R20), 0xFFFFFFFF)
        -- 0x0002f658 JAL
        S.R1 = 0x2f65c
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2f63c] = 8

EsoDoom.AotBlocks[0x2f65c] = function(S)
        -- 0x0002f65c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f660 OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R20, S.R27), 0xFFFFFFFF)
        -- 0x0002f664 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f668 BEQ
        if S.R10 == S.R0 then S.pc = 0x2fb78 else S.pc = 0x2f66c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f65c] = 4

EsoDoom.AotBlocks[0x2f66c] = function(S)
        -- 0x0002f66c LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f670 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x0002f674 SLLI
        S.R15 = BitAnd((S.R15 * 16777216), 0xFFFFFFFF)
        -- 0x0002f678 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R20), 0xFFFFFFFF)
        -- 0x0002f67c SW
        S.mem[(S.R23 + (180))] = S.R15
        -- 0x0002f680 BNE
        if S.R21 ~= S.R26 then S.pc = 0x2fbb0 else S.pc = 0x2f684 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f66c] = 6

EsoDoom.AotBlocks[0x2f684] = function(S)
        -- 0x0002f684 JAL
        S.R1 = 0x2f688
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x2f684] = 1

EsoDoom.AotBlocks[0x2f688] = function(S)
        -- 0x0002f688 SW
        S.mem[(S.R19 + (196))] = S.R10
        -- 0x0002f68c JAL
        S.R1 = 0x2f690
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x2f688] = 2

EsoDoom.AotBlocks[0x2f690] = function(S)
        -- 0x0002f690 SW
        S.mem[(S.R19 + (200))] = S.R10
        -- 0x0002f694 JAL
        S.R1 = 0x2f698
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x2f690] = 2

EsoDoom.AotBlocks[0x2f698] = function(S)
        -- 0x0002f698 SW
        S.mem[(S.R19 + (204))] = S.R10
        -- 0x0002f69c JAL
        S.R1 = 0x2f6a0
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x2f698] = 2

EsoDoom.AotBlocks[0x2f6a0] = function(S)
        -- 0x0002f6a0 SW
        S.mem[(S.R19 + (208))] = S.R10
        -- 0x0002f6a4 JAL
        S.R1 = 0x2f6a8
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x2f6a0] = 2

EsoDoom.AotBlocks[0x2f6a8] = function(S)
        -- 0x0002f6a8 SW
        S.mem[(S.R19 + (212))] = S.R10
        -- 0x0002f6ac JAL
        S.R1 = 0x2f6b0
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x2f6a8] = 2

EsoDoom.AotBlocks[0x2f6b0] = function(S)
        -- 0x0002f6b0 SW
        S.mem[(S.R19 + (216))] = S.R10
        -- 0x0002f6b4 JAL
        S.R1 = 0x2f6b8
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x2f6b0] = 2

EsoDoom.AotBlocks[0x2f6b8] = function(S)
        -- 0x0002f6b8 SW
        S.mem[(S.R19 + (220))] = S.R10
        -- 0x0002f6bc JAL
        S.R1 = 0x2f6c0
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x2f6b8] = 2

EsoDoom.AotBlocks[0x2f6c0] = function(S)
        -- 0x0002f6c0 SW
        S.mem[(S.R19 + (224))] = S.R10
        -- 0x0002f6c4 JAL
        S.R1 = 0x2f6c8
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x2f6c0] = 2

EsoDoom.AotBlocks[0x2f6c8] = function(S)
        -- 0x0002f6c8 SW
        S.mem[(S.R19 + (228))] = S.R10
        -- 0x0002f6cc JAL
        S.R1 = 0x2f6d0
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x2f6c8] = 2

EsoDoom.AotBlocks[0x2f6d0] = function(S)
        -- 0x0002f6d0 SW
        S.mem[(S.R19 + (232))] = S.R10
        -- 0x0002f6d4 JAL
        S.R1 = 0x2f6d8
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x2f6d0] = 2

EsoDoom.AotBlocks[0x2f6d8] = function(S)
        -- 0x0002f6d8 SW
        S.mem[(S.R19 + (236))] = S.R10
        -- 0x0002f6dc JAL
        S.R1 = 0x2f6e0
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x2f6d8] = 2

EsoDoom.AotBlocks[0x2f6e0] = function(S)
        -- 0x0002f6e0 SW
        S.mem[(S.R19 + (240))] = S.R10
        -- 0x0002f6e4 JAL
        S.R1 = 0x2f6e8
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x2f6e0] = 2

EsoDoom.AotBlocks[0x2f6e8] = function(S)
        -- 0x0002f6e8 SW
        S.mem[(S.R19 + (244))] = S.R10
        -- 0x0002f6ec JAL
        S.R1 = 0x2f6f0
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x2f6e8] = 2

EsoDoom.AotBlocks[0x2f6f0] = function(S)
        -- 0x0002f6f0 SW
        S.mem[(S.R19 + (248))] = S.R10
        -- 0x0002f6f4 JAL
        S.R1 = 0x2f6f8
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x2f6f0] = 2

EsoDoom.AotBlocks[0x2f6f8] = function(S)
        -- 0x0002f6f8 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002f6fc SLLI
        S.R15 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0002f700 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0002f704 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002f708 ADDI
        S.R8 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0002f70c ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002f710 ADDI
        S.R18 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f714 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002f718 BGE
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2f760 else S.pc = 0x2f71c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f6f8] = 9

EsoDoom.AotBlocks[0x2f71c] = function(S)
        -- 0x0002f71c SW
        S.mem[(S.R8 + (252))] = S.R15
        -- 0x0002f720 JAL
        S.R1 = 0x2f724
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x2f71c] = 2

EsoDoom.AotBlocks[0x2f724] = function(S)
        -- 0x0002f724 SW
        S.mem[(S.R8 + (256))] = S.R10
        -- 0x0002f728 JAL
        S.R1 = 0x2f72c
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x2f724] = 2

EsoDoom.AotBlocks[0x2f72c] = function(S)
        -- 0x0002f72c SW
        S.mem[(S.R8 + (260))] = S.R10
        -- 0x0002f730 JAL
        S.R1 = 0x2f734
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x2f72c] = 2

EsoDoom.AotBlocks[0x2f734] = function(S)
        -- 0x0002f734 SW
        S.mem[(S.R8 + (264))] = S.R10
        -- 0x0002f738 BEQ
        if S.R9 == S.R18 then S.pc = 0x2f780 else S.pc = 0x2f73c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f734] = 2

EsoDoom.AotBlocks[0x2f73c] = function(S)
        -- 0x0002f73c JAL
        S.R1 = 0x2f740
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x2f73c] = 1

EsoDoom.AotBlocks[0x2f740] = function(S)
        -- 0x0002f740 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002f744 SLLI
        S.R15 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0002f748 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0002f74c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002f750 ADDI
        S.R8 = BitAnd((S.R8 + (16)), 0xFFFFFFFF)
        -- 0x0002f754 ADDI
        S.R9 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f758 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002f75c BLT
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2f71c else S.pc = 0x2f760 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f740] = 8

EsoDoom.AotBlocks[0x2f760] = function(S)
        -- 0x0002f760 SW
        S.mem[(S.R8 + (252))] = S.R0
        -- 0x0002f764 JAL
        S.R1 = 0x2f768
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x2f760] = 2

EsoDoom.AotBlocks[0x2f768] = function(S)
        -- 0x0002f768 SW
        S.mem[(S.R8 + (256))] = S.R10
        -- 0x0002f76c JAL
        S.R1 = 0x2f770
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x2f768] = 2

EsoDoom.AotBlocks[0x2f770] = function(S)
        -- 0x0002f770 SW
        S.mem[(S.R8 + (260))] = S.R10
        -- 0x0002f774 JAL
        S.R1 = 0x2f778
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x2f770] = 2

EsoDoom.AotBlocks[0x2f778] = function(S)
        -- 0x0002f778 SW
        S.mem[(S.R8 + (264))] = S.R10
        -- 0x0002f77c BEQ
        if S.R9 == S.R0 then S.pc = 0x2f73c else S.pc = 0x2f780 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f778] = 2

EsoDoom.AotBlocks[0x2f780] = function(S)
        -- 0x0002f780 JAL
        S.R1 = 0x2f784
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x2f780] = 1

EsoDoom.AotBlocks[0x2f784] = function(S)
        -- 0x0002f784 SW
        S.mem[(S.R19 + (284))] = S.R10
        -- 0x0002f788 SW
        S.mem[(S.R19 + (0))] = S.R0
        -- 0x0002f78c SW
        S.mem[(S.R19 + (224))] = S.R0
        -- 0x0002f790 SW
        S.mem[(S.R19 + (236))] = S.R0
        -- 0x0002f794 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002f798 ADDI
        S.R19 = BitAnd((S.R19 + (288)), 0xFFFFFFFF)
        -- 0x0002f79c ADDI
        S.R25 = BitAnd((S.R25 + (288)), 0xFFFFFFFF)
        -- 0x0002f7a0 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0002f7a4 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x0002f7a8 LUI
        S.R15 = 0x498000
        -- 0x0002f7ac ADDI
        S.R15 = BitAnd((S.R15 + (980)), 0xFFFFFFFF)
        -- 0x0002f7b0 ADDI
        S.R24 = BitAnd((S.R24 + (288)), 0xFFFFFFFF)
        -- 0x0002f7b4 BNE
        if S.R15 ~= S.R19 then S.pc = 0x2f214 else S.pc = 0x2f7b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f784] = 13

EsoDoom.AotBlocks[0x2f794] = function(S)
        -- 0x0002f794 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002f798 ADDI
        S.R19 = BitAnd((S.R19 + (288)), 0xFFFFFFFF)
        -- 0x0002f79c ADDI
        S.R25 = BitAnd((S.R25 + (288)), 0xFFFFFFFF)
        -- 0x0002f7a0 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0002f7a4 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x0002f7a8 LUI
        S.R15 = 0x498000
        -- 0x0002f7ac ADDI
        S.R15 = BitAnd((S.R15 + (980)), 0xFFFFFFFF)
        -- 0x0002f7b0 ADDI
        S.R24 = BitAnd((S.R24 + (288)), 0xFFFFFFFF)
        -- 0x0002f7b4 BNE
        if S.R15 ~= S.R19 then S.pc = 0x2f214 else S.pc = 0x2f7b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f794] = 9

EsoDoom.AotBlocks[0x2f7b8] = function(S)
        -- 0x0002f7b8 LW
        S.R1 = S.mem[(S.R2 + (92))] or 0
        -- 0x0002f7bc LW
        S.R8 = S.mem[(S.R2 + (88))] or 0
        -- 0x0002f7c0 LW
        S.R9 = S.mem[(S.R2 + (84))] or 0
        -- 0x0002f7c4 LW
        S.R18 = S.mem[(S.R2 + (80))] or 0
        -- 0x0002f7c8 LW
        S.R19 = S.mem[(S.R2 + (76))] or 0
        -- 0x0002f7cc LW
        S.R20 = S.mem[(S.R2 + (72))] or 0
        -- 0x0002f7d0 LW
        S.R21 = S.mem[(S.R2 + (68))] or 0
        -- 0x0002f7d4 LW
        S.R22 = S.mem[(S.R2 + (64))] or 0
        -- 0x0002f7d8 LW
        S.R23 = S.mem[(S.R2 + (60))] or 0
        -- 0x0002f7dc LW
        S.R24 = S.mem[(S.R2 + (56))] or 0
        -- 0x0002f7e0 LW
        S.R25 = S.mem[(S.R2 + (52))] or 0
        -- 0x0002f7e4 LW
        S.R26 = S.mem[(S.R2 + (48))] or 0
        -- 0x0002f7e8 LW
        S.R27 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002f7ec ADDI
        S.R2 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x0002f7f0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f7b8] = 15

EsoDoom.AotBlocks[0x2f7f4] = function(S)
        -- 0x0002f7f4 ADDI
        S.R20 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0002f7f8 JAL
        S.pc = 0x2f890
        return
end
EsoDoom.AotBlockInsnCounts[0x2f7f4] = 2

EsoDoom.AotBlocks[0x2f7fc] = function(S)
        -- 0x0002f7fc LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f800 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f804 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f808 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f80c LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R23 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f810 JAL
        S.R1 = 0x2f814
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2f7fc] = 6

EsoDoom.AotBlocks[0x2f814] = function(S)
        -- 0x0002f814 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f818 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f81c BEQ
        if S.R10 == S.R0 then S.pc = 0x2fc74 else S.pc = 0x2f820 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f814] = 3

EsoDoom.AotBlocks[0x2f820] = function(S)
        -- 0x0002f820 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f824 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f828 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f82c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f830 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R21 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f834 JAL
        S.R1 = 0x2f838
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2f820] = 6

EsoDoom.AotBlocks[0x2f838] = function(S)
        -- 0x0002f838 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f83c SLLI
        S.R21 = BitAnd((S.R21 * 256), 0xFFFFFFFF)
        -- 0x0002f840 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f844 BEQ
        if S.R10 == S.R0 then S.pc = 0x2fc50 else S.pc = 0x2f848 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f838] = 4

EsoDoom.AotBlocks[0x2f848] = function(S)
        -- 0x0002f848 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f84c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f850 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f854 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0002f858 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f85c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f860 OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R15, S.R21), 0xFFFFFFFF)
        -- 0x0002f864 JAL
        S.R1 = 0x2f868
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2f848] = 8

EsoDoom.AotBlocks[0x2f868] = function(S)
        -- 0x0002f868 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f86c OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R21, S.R23), 0xFFFFFFFF)
        -- 0x0002f870 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f874 BEQ
        if S.R10 == S.R0 then S.pc = 0x2fc28 else S.pc = 0x2f878 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f868] = 4

EsoDoom.AotBlocks[0x2f878] = function(S)
        -- 0x0002f878 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f87c SLLI
        S.R15 = BitAnd((S.R15 * 16777216), 0xFFFFFFFF)
        -- 0x0002f880 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R21), 0xFFFFFFFF)
        -- 0x0002f884 SW
        S.mem[(S.R20 + (76))] = S.R15
        -- 0x0002f888 ADDI
        S.R20 = BitAnd((S.R20 + (4)), 0xFFFFFFFF)
        -- 0x0002f88c BEQ
        if S.R24 == S.R20 then S.pc = 0x2f8d4 else S.pc = 0x2f890 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f878] = 6

EsoDoom.AotBlocks[0x2f87c] = function(S)
        -- 0x0002f87c SLLI
        S.R15 = BitAnd((S.R15 * 16777216), 0xFFFFFFFF)
        -- 0x0002f880 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R21), 0xFFFFFFFF)
        -- 0x0002f884 SW
        S.mem[(S.R20 + (76))] = S.R15
        -- 0x0002f888 ADDI
        S.R20 = BitAnd((S.R20 + (4)), 0xFFFFFFFF)
        -- 0x0002f88c BEQ
        if S.R24 == S.R20 then S.pc = 0x2f8d4 else S.pc = 0x2f890 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f87c] = 5

EsoDoom.AotBlocks[0x2f890] = function(S)
        -- 0x0002f890 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f894 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f898 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f89c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f8a0 JAL
        S.R1 = 0x2f8a4
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2f890] = 5

EsoDoom.AotBlocks[0x2f8a4] = function(S)
        -- 0x0002f8a4 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f8a8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f8ac BNE
        if S.R10 ~= S.R0 then S.pc = 0x2f7fc else S.pc = 0x2f8b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f8a4] = 3

EsoDoom.AotBlocks[0x2f8b0] = function(S)
        -- 0x0002f8b0 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002f8b4 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002f8b8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f8bc LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002f8c0 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002f8c4 JAL
        S.R1 = 0x2f8c8
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2f8b0] = 6

EsoDoom.AotBlocks[0x2f8c8] = function(S)
        -- 0x0002f8c8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f8cc SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002f8d0 JAL
        S.pc = 0x2f7fc
        return
end
EsoDoom.AotBlockInsnCounts[0x2f8c8] = 3

EsoDoom.AotBlocks[0x2f8d4] = function(S)
        -- 0x0002f8d4 JAL
        S.R1 = 0x2f8d8
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x2f8d4] = 1

EsoDoom.AotBlocks[0x2f8d8] = function(S)
        -- 0x0002f8d8 SW
        S.mem[(S.R19 + (100))] = S.R10
        -- 0x0002f8dc ADDI
        S.R23 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0002f8e0 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002f8e4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f8e8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f8ec ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f8f0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f8f4 JAL
        S.R1 = 0x2f8f8
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2f8d8] = 8

EsoDoom.AotBlocks[0x2f8e4] = function(S)
        -- 0x0002f8e4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f8e8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f8ec ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f8f0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f8f4 JAL
        S.R1 = 0x2f8f8
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2f8e4] = 5

EsoDoom.AotBlocks[0x2f8f8] = function(S)
        -- 0x0002f8f8 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f8fc OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f900 BEQ
        if S.R10 == S.R0 then S.pc = 0x2fce0 else S.pc = 0x2f904 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f8f8] = 3

EsoDoom.AotBlocks[0x2f904] = function(S)
        -- 0x0002f904 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f908 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f90c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f910 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f914 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R27 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f918 JAL
        S.R1 = 0x2f91c
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2f904] = 6

EsoDoom.AotBlocks[0x2f91c] = function(S)
        -- 0x0002f91c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f920 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f924 BEQ
        if S.R10 == S.R0 then S.pc = 0x2fdb8 else S.pc = 0x2f928 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f91c] = 3

EsoDoom.AotBlocks[0x2f928] = function(S)
        -- 0x0002f928 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f92c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f930 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f934 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f938 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R20 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f93c JAL
        S.R1 = 0x2f940
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2f928] = 6

EsoDoom.AotBlocks[0x2f940] = function(S)
        -- 0x0002f940 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f944 SLLI
        S.R20 = BitAnd((S.R20 * 256), 0xFFFFFFFF)
        -- 0x0002f948 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f94c BEQ
        if S.R10 == S.R0 then S.pc = 0x2fd94 else S.pc = 0x2f950 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f940] = 4

EsoDoom.AotBlocks[0x2f950] = function(S)
        -- 0x0002f950 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f954 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f958 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f95c SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0002f960 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f964 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002f968 OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R15, S.R20), 0xFFFFFFFF)
        -- 0x0002f96c JAL
        S.R1 = 0x2f970
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2f950] = 8

EsoDoom.AotBlocks[0x2f970] = function(S)
        -- 0x0002f970 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002f974 OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R20, S.R27), 0xFFFFFFFF)
        -- 0x0002f978 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002f97c BEQ
        if S.R10 == S.R0 then S.pc = 0x2f9a0 else S.pc = 0x2f980 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f970] = 4

EsoDoom.AotBlocks[0x2f980] = function(S)
        -- 0x0002f980 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f984 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x0002f988 SLLI
        S.R15 = BitAnd((S.R15 * 16777216), 0xFFFFFFFF)
        -- 0x0002f98c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R20), 0xFFFFFFFF)
        -- 0x0002f990 SW
        S.mem[(S.R23 + (104))] = S.R15
        -- 0x0002f994 BEQ
        if S.R21 == S.R26 then S.pc = 0x2f9d8 else S.pc = 0x2f998 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f980] = 6

EsoDoom.AotBlocks[0x2f998] = function(S)
        -- 0x0002f998 ADDI
        S.R23 = BitAnd((S.R23 + (4)), 0xFFFFFFFF)
        -- 0x0002f99c JAL
        S.pc = 0x2f8e4
        return
end
EsoDoom.AotBlockInsnCounts[0x2f998] = 2

EsoDoom.AotBlocks[0x2f9a0] = function(S)
        -- 0x0002f9a0 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002f9a4 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002f9a8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f9ac LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002f9b0 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002f9b4 JAL
        S.R1 = 0x2f9b8
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2f9a0] = 6

EsoDoom.AotBlocks[0x2f9b8] = function(S)
        -- 0x0002f9b8 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002f9bc ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f9c0 ADD
        S.R21 = BitAnd((S.R21 + S.R14), 0xFFFFFFFF)
        -- 0x0002f9c4 SLLI
        S.R15 = BitAnd((S.R15 * 16777216), 0xFFFFFFFF)
        -- 0x0002f9c8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R20), 0xFFFFFFFF)
        -- 0x0002f9cc SW
        S.mem[(S.R23 + (104))] = S.R15
        -- 0x0002f9d0 SW
        S.mem[(S.R3 + (-276))] = S.R14
        -- 0x0002f9d4 BNE
        if S.R21 ~= S.R26 then S.pc = 0x2f998 else S.pc = 0x2f9d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2f9b8] = 8

EsoDoom.AotBlocks[0x2f9d8] = function(S)
        -- 0x0002f9d8 JAL
        S.R1 = 0x2f9dc
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x2f9d8] = 1

EsoDoom.AotBlocks[0x2f9dc] = function(S)
        -- 0x0002f9dc SW
        S.mem[(S.R19 + (120))] = S.R10
        -- 0x0002f9e0 JAL
        S.R1 = 0x2f9e4
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x2f9dc] = 2

EsoDoom.AotBlocks[0x2f9e4] = function(S)
        -- 0x0002f9e4 SW
        S.mem[(S.R19 + (124))] = S.R10
        -- 0x0002f9e8 ADDI
        S.R20 = BitAnd((S.R19 + (128)), 0xFFFFFFFF)
        -- 0x0002f9ec JAL
        S.pc = 0x2fa84
        return
end
EsoDoom.AotBlockInsnCounts[0x2f9e4] = 3

EsoDoom.AotBlocks[0x2f9f0] = function(S)
        -- 0x0002f9f0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002f9f4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002f9f8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002f9fc ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002fa00 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R23 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002fa04 JAL
        S.R1 = 0x2fa08
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2f9f0] = 6

EsoDoom.AotBlocks[0x2fa08] = function(S)
        -- 0x0002fa08 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002fa0c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002fa10 BEQ
        if S.R10 == S.R0 then S.pc = 0x2fb14 else S.pc = 0x2fa14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2fa08] = 3

EsoDoom.AotBlocks[0x2fa14] = function(S)
        -- 0x0002fa14 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002fa18 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fa1c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002fa20 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002fa24 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R21 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002fa28 JAL
        S.R1 = 0x2fa2c
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2fa14] = 6

EsoDoom.AotBlocks[0x2fa2c] = function(S)
        -- 0x0002fa2c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002fa30 SLLI
        S.R21 = BitAnd((S.R21 * 256), 0xFFFFFFFF)
        -- 0x0002fa34 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002fa38 BEQ
        if S.R10 == S.R0 then S.pc = 0x2faf0 else S.pc = 0x2fa3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2fa2c] = 4

EsoDoom.AotBlocks[0x2fa3c] = function(S)
        -- 0x0002fa3c LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002fa40 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002fa44 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fa48 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0002fa4c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002fa50 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002fa54 OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R15, S.R21), 0xFFFFFFFF)
        -- 0x0002fa58 JAL
        S.R1 = 0x2fa5c
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2fa3c] = 8

EsoDoom.AotBlocks[0x2fa5c] = function(S)
        -- 0x0002fa5c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002fa60 OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R21, S.R23), 0xFFFFFFFF)
        -- 0x0002fa64 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002fa68 BEQ
        if S.R10 == S.R0 then S.pc = 0x2fac8 else S.pc = 0x2fa6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2fa5c] = 4

EsoDoom.AotBlocks[0x2fa6c] = function(S)
        -- 0x0002fa6c LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002fa70 SLLI
        S.R15 = BitAnd((S.R15 * 16777216), 0xFFFFFFFF)
        -- 0x0002fa74 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R21), 0xFFFFFFFF)
        -- 0x0002fa78 SW
        S.mem[(S.R20 + (0))] = S.R15
        -- 0x0002fa7c ADDI
        S.R20 = BitAnd((S.R20 + (4)), 0xFFFFFFFF)
        -- 0x0002fa80 BEQ
        if S.R25 == S.R20 then S.pc = 0x2f50c else S.pc = 0x2fa84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2fa6c] = 6

EsoDoom.AotBlocks[0x2fa70] = function(S)
        -- 0x0002fa70 SLLI
        S.R15 = BitAnd((S.R15 * 16777216), 0xFFFFFFFF)
        -- 0x0002fa74 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R21), 0xFFFFFFFF)
        -- 0x0002fa78 SW
        S.mem[(S.R20 + (0))] = S.R15
        -- 0x0002fa7c ADDI
        S.R20 = BitAnd((S.R20 + (4)), 0xFFFFFFFF)
        -- 0x0002fa80 BEQ
        if S.R25 == S.R20 then S.pc = 0x2f50c else S.pc = 0x2fa84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2fa70] = 5

EsoDoom.AotBlocks[0x2fa84] = function(S)
        -- 0x0002fa84 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002fa88 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fa8c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002fa90 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002fa94 JAL
        S.R1 = 0x2fa98
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x2fa84] = 5

EsoDoom.AotBlocks[0x2fa98] = function(S)
        -- 0x0002fa98 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0002fa9c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002faa0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x2f9f0 else S.pc = 0x2faa4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2fa98] = 3

EsoDoom.AotBlocks[0x2faa4] = function(S)
        -- 0x0002faa4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002faa8 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002faac ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fab0 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fab4 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002fab8 JAL
        S.R1 = 0x2fabc
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2faa4] = 6

EsoDoom.AotBlocks[0x2fabc] = function(S)
        -- 0x0002fabc ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fac0 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002fac4 JAL
        S.pc = 0x2f9f0
        return
end
EsoDoom.AotBlockInsnCounts[0x2fabc] = 3

EsoDoom.AotBlocks[0x2fac8] = function(S)
        -- 0x0002fac8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002facc ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fad0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fad4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fad8 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002fadc JAL
        S.R1 = 0x2fae0
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2fac8] = 6

EsoDoom.AotBlocks[0x2fae0] = function(S)
        -- 0x0002fae0 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fae4 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002fae8 SW
        S.mem[(S.R3 + (-276))] = S.R14
        -- 0x0002faec JAL
        S.pc = 0x2fa70
        return
end
EsoDoom.AotBlockInsnCounts[0x2fae0] = 4

EsoDoom.AotBlocks[0x2faf0] = function(S)
        -- 0x0002faf0 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002faf4 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002faf8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fafc LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fb00 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002fb04 JAL
        S.R1 = 0x2fb08
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2faf0] = 6

EsoDoom.AotBlocks[0x2fb08] = function(S)
        -- 0x0002fb08 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fb0c SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002fb10 JAL
        S.pc = 0x2fa3c
        return
end
EsoDoom.AotBlockInsnCounts[0x2fb08] = 3

EsoDoom.AotBlocks[0x2fb14] = function(S)
        -- 0x0002fb14 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002fb18 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fb1c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fb20 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fb24 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002fb28 JAL
        S.R1 = 0x2fb2c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2fb14] = 6

EsoDoom.AotBlocks[0x2fb2c] = function(S)
        -- 0x0002fb2c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fb30 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002fb34 JAL
        S.pc = 0x2fa14
        return
end
EsoDoom.AotBlockInsnCounts[0x2fb2c] = 3

EsoDoom.AotBlocks[0x2fb38] = function(S)
        -- 0x0002fb38 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002fb3c ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fb40 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fb44 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fb48 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002fb4c JAL
        S.R1 = 0x2fb50
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2fb38] = 6

EsoDoom.AotBlocks[0x2fb50] = function(S)
        -- 0x0002fb50 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002fb54 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fb58 ADD
        S.R21 = BitAnd((S.R21 + S.R14), 0xFFFFFFFF)
        -- 0x0002fb5c SLLI
        S.R15 = BitAnd((S.R15 * 16777216), 0xFFFFFFFF)
        -- 0x0002fb60 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R20), 0xFFFFFFFF)
        -- 0x0002fb64 SW
        S.mem[(S.R23 + (164))] = S.R15
        -- 0x0002fb68 SW
        S.mem[(S.R3 + (-276))] = S.R14
        -- 0x0002fb6c BEQ
        if S.R21 == S.R26 then S.pc = 0x2f5c8 else S.pc = 0x2fb70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2fb50] = 8

EsoDoom.AotBlocks[0x2fb70] = function(S)
        -- 0x0002fb70 ADDI
        S.R23 = BitAnd((S.R23 + (4)), 0xFFFFFFFF)
        -- 0x0002fb74 JAL
        S.pc = 0x2f514
        return
end
EsoDoom.AotBlockInsnCounts[0x2fb70] = 2

EsoDoom.AotBlocks[0x2fb78] = function(S)
        -- 0x0002fb78 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002fb7c ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fb80 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fb84 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fb88 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002fb8c JAL
        S.R1 = 0x2fb90
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2fb78] = 6

EsoDoom.AotBlocks[0x2fb90] = function(S)
        -- 0x0002fb90 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002fb94 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fb98 ADD
        S.R21 = BitAnd((S.R21 + S.R14), 0xFFFFFFFF)
        -- 0x0002fb9c SLLI
        S.R15 = BitAnd((S.R15 * 16777216), 0xFFFFFFFF)
        -- 0x0002fba0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R20), 0xFFFFFFFF)
        -- 0x0002fba4 SW
        S.mem[(S.R23 + (180))] = S.R15
        -- 0x0002fba8 SW
        S.mem[(S.R3 + (-276))] = S.R14
        -- 0x0002fbac BEQ
        if S.R21 == S.R26 then S.pc = 0x2f684 else S.pc = 0x2fbb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2fb90] = 8

EsoDoom.AotBlocks[0x2fbb0] = function(S)
        -- 0x0002fbb0 ADDI
        S.R23 = BitAnd((S.R23 + (4)), 0xFFFFFFFF)
        -- 0x0002fbb4 JAL
        S.pc = 0x2f5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x2fbb0] = 2

EsoDoom.AotBlocks[0x2fbb8] = function(S)
        -- 0x0002fbb8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002fbbc ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fbc0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fbc4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fbc8 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002fbcc JAL
        S.R1 = 0x2fbd0
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2fbb8] = 6

EsoDoom.AotBlocks[0x2fbd0] = function(S)
        -- 0x0002fbd0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fbd4 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002fbd8 JAL
        S.pc = 0x2f480
        return
end
EsoDoom.AotBlockInsnCounts[0x2fbd0] = 3

EsoDoom.AotBlocks[0x2fbdc] = function(S)
        -- 0x0002fbdc LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002fbe0 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fbe4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fbe8 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fbec ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002fbf0 JAL
        S.R1 = 0x2fbf4
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2fbdc] = 6

EsoDoom.AotBlocks[0x2fbf4] = function(S)
        -- 0x0002fbf4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fbf8 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002fbfc JAL
        S.pc = 0x2f458
        return
end
EsoDoom.AotBlockInsnCounts[0x2fbf4] = 3

EsoDoom.AotBlocks[0x2fc00] = function(S)
        -- 0x0002fc00 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002fc04 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fc08 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fc0c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fc10 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002fc14 JAL
        S.R1 = 0x2fc18
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2fc00] = 6

EsoDoom.AotBlocks[0x2fc18] = function(S)
        -- 0x0002fc18 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fc1c LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002fc20 SW
        S.mem[(S.R3 + (-276))] = S.R14
        -- 0x0002fc24 JAL
        S.pc = 0x2f4b4
        return
end
EsoDoom.AotBlockInsnCounts[0x2fc18] = 4

EsoDoom.AotBlocks[0x2fc28] = function(S)
        -- 0x0002fc28 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002fc2c ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fc30 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fc34 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fc38 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002fc3c JAL
        S.R1 = 0x2fc40
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2fc28] = 6

EsoDoom.AotBlocks[0x2fc40] = function(S)
        -- 0x0002fc40 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fc44 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002fc48 SW
        S.mem[(S.R3 + (-276))] = S.R14
        -- 0x0002fc4c JAL
        S.pc = 0x2f87c
        return
end
EsoDoom.AotBlockInsnCounts[0x2fc40] = 4

EsoDoom.AotBlocks[0x2fc50] = function(S)
        -- 0x0002fc50 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002fc54 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fc58 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fc5c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fc60 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002fc64 JAL
        S.R1 = 0x2fc68
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2fc50] = 6

EsoDoom.AotBlocks[0x2fc68] = function(S)
        -- 0x0002fc68 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fc6c SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002fc70 JAL
        S.pc = 0x2f848
        return
end
EsoDoom.AotBlockInsnCounts[0x2fc68] = 3

EsoDoom.AotBlocks[0x2fc74] = function(S)
        -- 0x0002fc74 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002fc78 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fc7c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fc80 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fc84 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002fc88 JAL
        S.R1 = 0x2fc8c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2fc74] = 6

EsoDoom.AotBlocks[0x2fc8c] = function(S)
        -- 0x0002fc8c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fc90 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002fc94 JAL
        S.pc = 0x2f820
        return
end
EsoDoom.AotBlockInsnCounts[0x2fc8c] = 3

EsoDoom.AotBlocks[0x2fc98] = function(S)
        -- 0x0002fc98 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002fc9c ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fca0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fca4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fca8 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002fcac JAL
        S.R1 = 0x2fcb0
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2fc98] = 6

EsoDoom.AotBlocks[0x2fcb0] = function(S)
        -- 0x0002fcb0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fcb4 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002fcb8 JAL
        S.pc = 0x2f63c
        return
end
EsoDoom.AotBlockInsnCounts[0x2fcb0] = 3

EsoDoom.AotBlocks[0x2fcbc] = function(S)
        -- 0x0002fcbc LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002fcc0 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fcc4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fcc8 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fccc ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002fcd0 JAL
        S.R1 = 0x2fcd4
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2fcbc] = 6

EsoDoom.AotBlocks[0x2fcd4] = function(S)
        -- 0x0002fcd4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fcd8 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002fcdc JAL
        S.pc = 0x2f614
        return
end
EsoDoom.AotBlockInsnCounts[0x2fcd4] = 3

EsoDoom.AotBlocks[0x2fce0] = function(S)
        -- 0x0002fce0 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002fce4 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fce8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fcec LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fcf0 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002fcf4 JAL
        S.R1 = 0x2fcf8
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2fce0] = 6

EsoDoom.AotBlocks[0x2fcf8] = function(S)
        -- 0x0002fcf8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fcfc SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002fd00 JAL
        S.pc = 0x2f904
        return
end
EsoDoom.AotBlockInsnCounts[0x2fcf8] = 3

EsoDoom.AotBlocks[0x2fd04] = function(S)
        -- 0x0002fd04 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002fd08 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fd0c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fd10 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fd14 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002fd18 JAL
        S.R1 = 0x2fd1c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2fd04] = 6

EsoDoom.AotBlocks[0x2fd1c] = function(S)
        -- 0x0002fd1c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fd20 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002fd24 JAL
        S.pc = 0x2f5f0
        return
end
EsoDoom.AotBlockInsnCounts[0x2fd1c] = 3

EsoDoom.AotBlocks[0x2fd28] = function(S)
        -- 0x0002fd28 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002fd2c ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fd30 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fd34 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fd38 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002fd3c JAL
        S.R1 = 0x2fd40
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2fd28] = 6

EsoDoom.AotBlocks[0x2fd40] = function(S)
        -- 0x0002fd40 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fd44 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002fd48 JAL
        S.pc = 0x2f580
        return
end
EsoDoom.AotBlockInsnCounts[0x2fd40] = 3

EsoDoom.AotBlocks[0x2fd4c] = function(S)
        -- 0x0002fd4c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002fd50 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fd54 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fd58 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fd5c ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002fd60 JAL
        S.R1 = 0x2fd64
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2fd4c] = 6

EsoDoom.AotBlocks[0x2fd64] = function(S)
        -- 0x0002fd64 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fd68 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002fd6c JAL
        S.pc = 0x2f558
        return
end
EsoDoom.AotBlockInsnCounts[0x2fd64] = 3

EsoDoom.AotBlocks[0x2fd70] = function(S)
        -- 0x0002fd70 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002fd74 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fd78 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fd7c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fd80 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002fd84 JAL
        S.R1 = 0x2fd88
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2fd70] = 6

EsoDoom.AotBlocks[0x2fd88] = function(S)
        -- 0x0002fd88 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fd8c SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002fd90 JAL
        S.pc = 0x2f534
        return
end
EsoDoom.AotBlockInsnCounts[0x2fd88] = 3

EsoDoom.AotBlocks[0x2fd94] = function(S)
        -- 0x0002fd94 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002fd98 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fd9c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fda0 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fda4 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002fda8 JAL
        S.R1 = 0x2fdac
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2fd94] = 6

EsoDoom.AotBlocks[0x2fdac] = function(S)
        -- 0x0002fdac ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fdb0 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002fdb4 JAL
        S.pc = 0x2f950
        return
end
EsoDoom.AotBlockInsnCounts[0x2fdac] = 3

EsoDoom.AotBlocks[0x2fdb8] = function(S)
        -- 0x0002fdb8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002fdbc ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fdc0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fdc4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fdc8 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002fdcc JAL
        S.R1 = 0x2fdd0
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2fdb8] = 6

EsoDoom.AotBlocks[0x2fdd0] = function(S)
        -- 0x0002fdd0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fdd4 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002fdd8 JAL
        S.pc = 0x2f928
        return
end
EsoDoom.AotBlockInsnCounts[0x2fdd0] = 3

EsoDoom.AotBlocks[0x2fddc] = function(S)
        -- 0x0002fddc ADDI
        S.R18 = BitAnd((S.R2 + (31)), 0xFFFFFFFF)
        -- 0x0002fde0 JAL
        S.pc = 0x2f2a8
        return
end
EsoDoom.AotBlockInsnCounts[0x2fddc] = 2

EsoDoom.AotBlocks[0x2fde4] = function(S)
        -- 0x0002fde4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002fde8 LUI
        S.R10 = 0x69000
        -- 0x0002fdec ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x0002fdf0 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fdf4 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fdf8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fdfc JAL
        S.R1 = 0x2fe00
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2fde4] = 7

EsoDoom.AotBlocks[0x2fe00] = function(S)
        -- 0x0002fe00 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fe04 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002fe08 JAL
        S.pc = 0x2f3ec
        return
end
EsoDoom.AotBlockInsnCounts[0x2fe00] = 3

EsoDoom.AotBlocks[0x2fe0c] = function(S)
        -- 0x0002fe0c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002fe10 LUI
        S.R10 = 0x69000
        -- 0x0002fe14 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x0002fe18 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fe1c ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fe20 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fe24 JAL
        S.R1 = 0x2fe28
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2fe0c] = 7

EsoDoom.AotBlocks[0x2fe28] = function(S)
        -- 0x0002fe28 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fe2c SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002fe30 JAL
        S.pc = 0x2f3c4
        return
end
EsoDoom.AotBlockInsnCounts[0x2fe28] = 3

EsoDoom.AotBlocks[0x2fe34] = function(S)
        -- 0x0002fe34 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002fe38 LUI
        S.R10 = 0x69000
        -- 0x0002fe3c ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x0002fe40 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fe44 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fe48 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fe4c JAL
        S.R1 = 0x2fe50
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2fe34] = 7

EsoDoom.AotBlocks[0x2fe50] = function(S)
        -- 0x0002fe50 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fe54 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002fe58 JAL
        S.pc = 0x2f3a0
        return
end
EsoDoom.AotBlockInsnCounts[0x2fe50] = 3

EsoDoom.AotBlocks[0x2fe5c] = function(S)
        -- 0x0002fe5c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002fe60 LUI
        S.R10 = 0x69000
        -- 0x0002fe64 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x0002fe68 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fe6c ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fe70 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fe74 JAL
        S.R1 = 0x2fe78
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2fe5c] = 7

EsoDoom.AotBlocks[0x2fe78] = function(S)
        -- 0x0002fe78 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fe7c SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002fe80 JAL
        S.pc = 0x2f37c
        return
end
EsoDoom.AotBlockInsnCounts[0x2fe78] = 3

EsoDoom.AotBlocks[0x2fe84] = function(S)
        -- 0x0002fe84 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002fe88 LUI
        S.R10 = 0x69000
        -- 0x0002fe8c ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x0002fe90 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fe94 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fe98 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fe9c JAL
        S.R1 = 0x2fea0
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2fe84] = 7

EsoDoom.AotBlocks[0x2fea0] = function(S)
        -- 0x0002fea0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fea4 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002fea8 JAL
        S.pc = 0x2f34c
        return
end
EsoDoom.AotBlockInsnCounts[0x2fea0] = 3

EsoDoom.AotBlocks[0x2feac] = function(S)
        -- 0x0002feac LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002feb0 LUI
        S.R10 = 0x69000
        -- 0x0002feb4 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x0002feb8 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002febc ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fec0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fec4 JAL
        S.R1 = 0x2fec8
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2feac] = 7

EsoDoom.AotBlocks[0x2fec8] = function(S)
        -- 0x0002fec8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fecc SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002fed0 JAL
        S.pc = 0x2f328
        return
end
EsoDoom.AotBlockInsnCounts[0x2fec8] = 3

EsoDoom.AotBlocks[0x2fed4] = function(S)
        -- 0x0002fed4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002fed8 LUI
        S.R10 = 0x69000
        -- 0x0002fedc ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x0002fee0 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002fee4 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002fee8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002feec JAL
        S.R1 = 0x2fef0
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2fed4] = 7

EsoDoom.AotBlocks[0x2fef0] = function(S)
        -- 0x0002fef0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fef4 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002fef8 JAL
        S.pc = 0x2f300
        return
end
EsoDoom.AotBlockInsnCounts[0x2fef0] = 3

EsoDoom.AotBlocks[0x2fefc] = function(S)
        -- 0x0002fefc LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002ff00 LUI
        S.R10 = 0x69000
        -- 0x0002ff04 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x0002ff08 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002ff0c ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002ff10 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ff14 JAL
        S.R1 = 0x2ff18
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2fefc] = 7

EsoDoom.AotBlocks[0x2ff00] = function(S)
        -- 0x0002ff00 LUI
        S.R10 = 0x69000
        -- 0x0002ff04 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x0002ff08 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002ff0c ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002ff10 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ff14 JAL
        S.R1 = 0x2ff18
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2ff00] = 6

EsoDoom.AotBlocks[0x2ff18] = function(S)
        -- 0x0002ff18 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ff1c SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002ff20 JAL
        S.pc = 0x2f2d8
        return
end
EsoDoom.AotBlockInsnCounts[0x2ff18] = 3

EsoDoom.AotBlocks[0x2ff24] = function(S)
        -- 0x0002ff24 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002ff28 LUI
        S.R10 = 0x69000
        -- 0x0002ff2c ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x0002ff30 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002ff34 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002ff38 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ff3c JAL
        S.R1 = 0x2ff40
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2ff24] = 7

EsoDoom.AotBlocks[0x2ff40] = function(S)
        -- 0x0002ff40 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ff44 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002ff48 JAL
        S.pc = 0x2f258
        return
end
EsoDoom.AotBlockInsnCounts[0x2ff40] = 3

EsoDoom.AotBlocks[0x2ff4c] = function(S)
        -- 0x0002ff4c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002ff50 LUI
        S.R10 = 0x69000
        -- 0x0002ff54 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x0002ff58 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002ff5c ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002ff60 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0002ff64 JAL
        S.R1 = 0x2ff68
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2ff4c] = 7

EsoDoom.AotBlocks[0x2ff68] = function(S)
        -- 0x0002ff68 SW
        S.mem[(S.R3 + (-276))] = S.R21
        -- 0x0002ff6c JAL
        S.pc = 0x2f280
        return
end
EsoDoom.AotBlockInsnCounts[0x2ff68] = 2

EsoDoom.AotBlocks[0x2ff70] = function(S)
        -- 0x0002ff70 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0002ff74 LUI
        S.R10 = 0x69000
        -- 0x0002ff78 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x0002ff7c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002ff80 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0002ff84 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ff88 JAL
        S.R1 = 0x2ff8c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2ff70] = 7

EsoDoom.AotBlocks[0x2ff8c] = function(S)
        -- 0x0002ff8c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ff90 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0002ff94 JAL
        S.pc = 0x2f2a8
        return
end
EsoDoom.AotBlockInsnCounts[0x2ff8c] = 3

EsoDoom.AotBlocks[0x2ff98] = function(S)
        -- 0x0002ff98 ADDI
        S.R2 = BitAnd((S.R2 + (-96)), 0xFFFFFFFF)
        -- 0x0002ff9c SW
        S.mem[(S.R2 + (52))] = S.R25
        -- 0x0002ffa0 LW
        S.R15 = S.mem[(S.R3 + (-188))] or 0
        -- 0x0002ffa4 SW
        S.mem[(S.R2 + (92))] = S.R1
        -- 0x0002ffa8 SW
        S.mem[(S.R2 + (88))] = S.R8
        -- 0x0002ffac SW
        S.mem[(S.R2 + (84))] = S.R9
        -- 0x0002ffb0 SW
        S.mem[(S.R2 + (80))] = S.R18
        -- 0x0002ffb4 SW
        S.mem[(S.R2 + (76))] = S.R19
        -- 0x0002ffb8 SW
        S.mem[(S.R2 + (72))] = S.R20
        -- 0x0002ffbc SW
        S.mem[(S.R2 + (68))] = S.R21
        -- 0x0002ffc0 SW
        S.mem[(S.R2 + (64))] = S.R22
        -- 0x0002ffc4 SW
        S.mem[(S.R2 + (60))] = S.R23
        -- 0x0002ffc8 SW
        S.mem[(S.R2 + (56))] = S.R24
        -- 0x0002ffcc BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x30254 else S.pc = 0x2ffd0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ff98] = 14

EsoDoom.AotBlocks[0x2ffd0] = function(S)
        -- 0x0002ffd0 LW
        S.R19 = S.mem[(S.R3 + (-192))] or 0
        -- 0x0002ffd4 LUI
        S.R22 = 0x69000
        -- 0x0002ffd8 ADDI
        S.R22 = BitAnd((S.R22 + (1836)), 0xFFFFFFFF)
        -- 0x0002ffdc ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002ffe0 ADDI
        S.R9 = BitAnd((S.R2 + (31)), 0xFFFFFFFF)
        -- 0x0002ffe4 ADDI
        S.R24 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ffe8 LH
        do local a = S.R19 + (2); local m = a % 4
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
        -- 0x0002ffec LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002fff0 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fff4 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002fff8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002fffc SB
        do local a = S.R2 + (31)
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
        -- 0x00030000 JAL
        S.R1 = 0x30004
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2ffd0] = 13

EsoDoom.AotBlocks[0x2ffe8] = function(S)
        -- 0x0002ffe8 LH
        do local a = S.R19 + (2); local m = a % 4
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
        -- 0x0002ffec LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0002fff0 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002fff4 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002fff8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002fffc SB
        do local a = S.R2 + (31)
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
        -- 0x00030000 JAL
        S.R1 = 0x30004
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x2ffe8] = 7

EsoDoom.AotBlocks[0x30000] = function(S)
        -- 0x00030000 JAL
        S.R1 = 0x30004
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30000] = 1

EsoDoom.AotBlocks[0x30004] = function(S)
        -- 0x00030004 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030008 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0003000c BEQ
        if S.R10 == S.R0 then S.pc = 0x30804 else S.pc = 0x30010 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30004] = 3

EsoDoom.AotBlocks[0x30008] = function(S)
        -- 0x00030008 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0003000c BEQ
        if S.R10 == S.R0 then S.pc = 0x30804 else S.pc = 0x30010 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30008] = 2

EsoDoom.AotBlocks[0x3000c] = function(S)
        -- 0x0003000c BEQ
        if S.R10 == S.R0 then S.pc = 0x30804 else S.pc = 0x30010 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3000c] = 1

EsoDoom.AotBlocks[0x30010] = function(S)
        -- 0x00030010 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030014 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030018 SRAI
        S.R20 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R20, 8), 0xFFFFFFFF)
        -- 0x0003001c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030020 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030024 SB
        do local a = S.R2 + (31)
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
        -- 0x00030028 JAL
        S.R1 = 0x3002c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30010] = 7

EsoDoom.AotBlocks[0x3001c] = function(S)
        -- 0x0003001c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030020 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030024 SB
        do local a = S.R2 + (31)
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
        -- 0x00030028 JAL
        S.R1 = 0x3002c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x3001c] = 4

EsoDoom.AotBlocks[0x30020] = function(S)
        -- 0x00030020 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030024 SB
        do local a = S.R2 + (31)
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
        -- 0x00030028 JAL
        S.R1 = 0x3002c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30020] = 3

EsoDoom.AotBlocks[0x3002c] = function(S)
        -- 0x0003002c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030030 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030034 BEQ
        if S.R10 == S.R0 then S.pc = 0x30844 else S.pc = 0x30038 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3002c] = 3

EsoDoom.AotBlocks[0x30038] = function(S)
        -- 0x00030038 LH
        do local a = S.R19 + (6); local m = a % 4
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
        -- 0x0003003c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030040 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030044 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030048 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003004c SB
        do local a = S.R2 + (31)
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
        -- 0x00030050 JAL
        S.R1 = 0x30054
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30038] = 7

EsoDoom.AotBlocks[0x3004c] = function(S)
        -- 0x0003004c SB
        do local a = S.R2 + (31)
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
        -- 0x00030050 JAL
        S.R1 = 0x30054
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x3004c] = 2

EsoDoom.AotBlocks[0x30054] = function(S)
        -- 0x00030054 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030058 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0003005c BEQ
        if S.R10 == S.R0 then S.pc = 0x30824 else S.pc = 0x30060 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30054] = 3

EsoDoom.AotBlocks[0x30058] = function(S)
        -- 0x00030058 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0003005c BEQ
        if S.R10 == S.R0 then S.pc = 0x30824 else S.pc = 0x30060 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30058] = 2

EsoDoom.AotBlocks[0x30060] = function(S)
        -- 0x00030060 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030064 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030068 SRAI
        S.R20 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R20, 8), 0xFFFFFFFF)
        -- 0x0003006c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030070 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030074 SB
        do local a = S.R2 + (31)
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
        -- 0x00030078 JAL
        S.R1 = 0x3007c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30060] = 7

EsoDoom.AotBlocks[0x3007c] = function(S)
        -- 0x0003007c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030080 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030084 BEQ
        if S.R10 == S.R0 then S.pc = 0x308c4 else S.pc = 0x30088 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3007c] = 3

EsoDoom.AotBlocks[0x30080] = function(S)
        -- 0x00030080 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030084 BEQ
        if S.R10 == S.R0 then S.pc = 0x308c4 else S.pc = 0x30088 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30080] = 2

EsoDoom.AotBlocks[0x30088] = function(S)
        -- 0x00030088 LH
        do local a = S.R19 + (8); local m = a % 4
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
        -- 0x0003008c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030090 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030094 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030098 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003009c SB
        do local a = S.R2 + (31)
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
        -- 0x000300a0 JAL
        S.R1 = 0x300a4
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30088] = 7

EsoDoom.AotBlocks[0x300a4] = function(S)
        -- 0x000300a4 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000300a8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000300ac BEQ
        if S.R10 == S.R0 then S.pc = 0x308a4 else S.pc = 0x300b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x300a4] = 3

EsoDoom.AotBlocks[0x300a8] = function(S)
        -- 0x000300a8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000300ac BEQ
        if S.R10 == S.R0 then S.pc = 0x308a4 else S.pc = 0x300b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x300a8] = 2

EsoDoom.AotBlocks[0x300b0] = function(S)
        -- 0x000300b0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000300b4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000300b8 SRAI
        S.R20 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R20, 8), 0xFFFFFFFF)
        -- 0x000300bc ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000300c0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000300c4 SB
        do local a = S.R2 + (31)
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
        -- 0x000300c8 JAL
        S.R1 = 0x300cc
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x300b0] = 7

EsoDoom.AotBlocks[0x300b4] = function(S)
        -- 0x000300b4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000300b8 SRAI
        S.R20 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R20, 8), 0xFFFFFFFF)
        -- 0x000300bc ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000300c0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000300c4 SB
        do local a = S.R2 + (31)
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
        -- 0x000300c8 JAL
        S.R1 = 0x300cc
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x300b4] = 6

EsoDoom.AotBlocks[0x300c0] = function(S)
        -- 0x000300c0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000300c4 SB
        do local a = S.R2 + (31)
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
        -- 0x000300c8 JAL
        S.R1 = 0x300cc
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x300c0] = 3

EsoDoom.AotBlocks[0x300cc] = function(S)
        -- 0x000300cc LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000300d0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000300d4 BEQ
        if S.R10 == S.R0 then S.pc = 0x30884 else S.pc = 0x300d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x300cc] = 3

EsoDoom.AotBlocks[0x300d8] = function(S)
        -- 0x000300d8 LH
        do local a = S.R19 + (10); local m = a % 4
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
        -- 0x000300dc LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000300e0 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000300e4 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000300e8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000300ec SB
        do local a = S.R2 + (31)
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
        -- 0x000300f0 JAL
        S.R1 = 0x300f4
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x300d8] = 7

EsoDoom.AotBlocks[0x300f4] = function(S)
        -- 0x000300f4 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000300f8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000300fc BEQ
        if S.R10 == S.R0 then S.pc = 0x30864 else S.pc = 0x30100 end
        return
end
EsoDoom.AotBlockInsnCounts[0x300f4] = 3

EsoDoom.AotBlocks[0x30100] = function(S)
        -- 0x00030100 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030104 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030108 SRAI
        S.R20 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R20, 8), 0xFFFFFFFF)
        -- 0x0003010c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030110 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030114 SB
        do local a = S.R2 + (31)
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
        -- 0x00030118 JAL
        S.R1 = 0x3011c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30100] = 7

EsoDoom.AotBlocks[0x30110] = function(S)
        -- 0x00030110 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030114 SB
        do local a = S.R2 + (31)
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
        -- 0x00030118 JAL
        S.R1 = 0x3011c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30110] = 3

EsoDoom.AotBlocks[0x3011c] = function(S)
        -- 0x0003011c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030120 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030124 BEQ
        if S.R10 == S.R0 then S.pc = 0x30724 else S.pc = 0x30128 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3011c] = 3

EsoDoom.AotBlocks[0x30128] = function(S)
        -- 0x00030128 LH
        do local a = S.R19 + (12); local m = a % 4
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
        -- 0x0003012c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030130 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030134 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030138 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003013c SB
        do local a = S.R2 + (31)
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
        -- 0x00030140 JAL
        S.R1 = 0x30144
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30128] = 7

EsoDoom.AotBlocks[0x30144] = function(S)
        -- 0x00030144 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030148 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0003014c BEQ
        if S.R10 == S.R0 then S.pc = 0x30704 else S.pc = 0x30150 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30144] = 3

EsoDoom.AotBlocks[0x30150] = function(S)
        -- 0x00030150 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030154 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030158 SRAI
        S.R20 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R20, 8), 0xFFFFFFFF)
        -- 0x0003015c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030160 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030164 SB
        do local a = S.R2 + (31)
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
        -- 0x00030168 JAL
        S.R1 = 0x3016c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30150] = 7

EsoDoom.AotBlocks[0x30164] = function(S)
        -- 0x00030164 SB
        do local a = S.R2 + (31)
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
        -- 0x00030168 JAL
        S.R1 = 0x3016c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30164] = 2

EsoDoom.AotBlocks[0x3016c] = function(S)
        -- 0x0003016c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030170 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030174 BEQ
        if S.R10 == S.R0 then S.pc = 0x306e4 else S.pc = 0x30178 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3016c] = 3

EsoDoom.AotBlocks[0x30178] = function(S)
        -- 0x00030178 LH
        do local a = S.R19 + (14); local m = a % 4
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
        -- 0x0003017c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030180 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030184 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030188 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003018c SB
        do local a = S.R2 + (31)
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
        -- 0x00030190 JAL
        S.R1 = 0x30194
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30178] = 7

EsoDoom.AotBlocks[0x30180] = function(S)
        -- 0x00030180 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030184 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030188 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003018c SB
        do local a = S.R2 + (31)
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
        -- 0x00030190 JAL
        S.R1 = 0x30194
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30180] = 5

EsoDoom.AotBlocks[0x30184] = function(S)
        -- 0x00030184 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030188 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003018c SB
        do local a = S.R2 + (31)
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
        -- 0x00030190 JAL
        S.R1 = 0x30194
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30184] = 4

EsoDoom.AotBlocks[0x30188] = function(S)
        -- 0x00030188 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003018c SB
        do local a = S.R2 + (31)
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
        -- 0x00030190 JAL
        S.R1 = 0x30194
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30188] = 3

EsoDoom.AotBlocks[0x3018c] = function(S)
        -- 0x0003018c SB
        do local a = S.R2 + (31)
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
        -- 0x00030190 JAL
        S.R1 = 0x30194
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x3018c] = 2

EsoDoom.AotBlocks[0x30194] = function(S)
        -- 0x00030194 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030198 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0003019c BEQ
        if S.R10 == S.R0 then S.pc = 0x306c4 else S.pc = 0x301a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30194] = 3

EsoDoom.AotBlocks[0x301a0] = function(S)
        -- 0x000301a0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000301a4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000301a8 SRAI
        S.R20 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R20, 8), 0xFFFFFFFF)
        -- 0x000301ac ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000301b0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000301b4 SB
        do local a = S.R2 + (31)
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
        -- 0x000301b8 JAL
        S.R1 = 0x301bc
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x301a0] = 7

EsoDoom.AotBlocks[0x301bc] = function(S)
        -- 0x000301bc LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000301c0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000301c4 BEQ
        if S.R10 == S.R0 then S.pc = 0x306a4 else S.pc = 0x301c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x301bc] = 3

EsoDoom.AotBlocks[0x301c8] = function(S)
        -- 0x000301c8 LH
        do local a = S.R19 + (16); local m = a % 4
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
        -- 0x000301cc LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000301d0 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000301d4 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000301d8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000301dc SB
        do local a = S.R2 + (31)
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
        -- 0x000301e0 JAL
        S.R1 = 0x301e4
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x301c8] = 7

EsoDoom.AotBlocks[0x301d4] = function(S)
        -- 0x000301d4 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000301d8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000301dc SB
        do local a = S.R2 + (31)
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
        -- 0x000301e0 JAL
        S.R1 = 0x301e4
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x301d4] = 4

EsoDoom.AotBlocks[0x301e4] = function(S)
        -- 0x000301e4 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000301e8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000301ec BEQ
        if S.R10 == S.R0 then S.pc = 0x30684 else S.pc = 0x301f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x301e4] = 3

EsoDoom.AotBlocks[0x301ec] = function(S)
        -- 0x000301ec BEQ
        if S.R10 == S.R0 then S.pc = 0x30684 else S.pc = 0x301f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x301ec] = 1

EsoDoom.AotBlocks[0x301f0] = function(S)
        -- 0x000301f0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000301f4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000301f8 SRAI
        S.R20 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R20, 8), 0xFFFFFFFF)
        -- 0x000301fc ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030200 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030204 SB
        do local a = S.R2 + (31)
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
        -- 0x00030208 JAL
        S.R1 = 0x3020c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x301f0] = 7

EsoDoom.AotBlocks[0x3020c] = function(S)
        -- 0x0003020c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030210 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030214 BEQ
        if S.R10 == S.R0 then S.pc = 0x3022c else S.pc = 0x30218 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3020c] = 3

EsoDoom.AotBlocks[0x30210] = function(S)
        -- 0x00030210 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030214 BEQ
        if S.R10 == S.R0 then S.pc = 0x3022c else S.pc = 0x30218 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30210] = 2

EsoDoom.AotBlocks[0x30218] = function(S)
        -- 0x00030218 LW
        S.R15 = S.mem[(S.R3 + (-188))] or 0
        -- 0x0003021c ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x00030220 BGE
        do local a = S.R21; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x30254 else S.pc = 0x30224 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x30218] = 3

EsoDoom.AotBlocks[0x30224] = function(S)
        -- 0x00030224 ADDI
        S.R19 = BitAnd((S.R19 + (88)), 0xFFFFFFFF)
        -- 0x00030228 JAL
        S.pc = 0x2ffe8
        return
end
EsoDoom.AotBlockInsnCounts[0x30224] = 2

EsoDoom.AotBlocks[0x3022c] = function(S)
        -- 0x0003022c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00030230 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00030234 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030238 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0003023c ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00030240 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x00030244 JAL
        S.R1 = 0x30248
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x3022c] = 7

EsoDoom.AotBlocks[0x30248] = function(S)
        -- 0x00030248 LW
        S.R15 = S.mem[(S.R3 + (-188))] or 0
        -- 0x0003024c SW
        S.mem[(S.R3 + (-276))] = S.R24
        -- 0x00030250 BLT
        do local a = S.R21; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x30224 else S.pc = 0x30254 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x30248] = 3

EsoDoom.AotBlocks[0x30254] = function(S)
        -- 0x00030254 LW
        S.R15 = S.mem[(S.R3 + (-212))] or 0
        -- 0x00030258 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x308ec else S.pc = 0x3025c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x30254] = 2

EsoDoom.AotBlocks[0x3025c] = function(S)
        -- 0x0003025c LW
        S.R21 = S.mem[(S.R3 + (-216))] or 0
        -- 0x00030260 LUI
        S.R15 = 0x69000
        -- 0x00030264 ADDI
        S.R15 = BitAnd((S.R15 + (1836)), 0xFFFFFFFF)
        -- 0x00030268 SW
        S.mem[(S.R2 + (48))] = S.R26
        -- 0x0003026c SW
        S.mem[(S.R2 + (44))] = S.R27
        -- 0x00030270 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00030274 ADDI
        S.R21 = BitAnd((S.R21 + (26)), 0xFFFFFFFF)
        -- 0x00030278 ADDI
        S.R24 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003027c ADDI
        S.R9 = BitAnd((S.R2 + (31)), 0xFFFFFFFF)
        -- 0x00030280 ADDI
        S.R23 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030284 JAL
        S.pc = 0x30408
        return
end
EsoDoom.AotBlockInsnCounts[0x3025c] = 11

EsoDoom.AotBlocks[0x30288] = function(S)
        -- 0x00030288 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0003028c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030290 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R27, 8), 0xFFFFFFFF)
        -- 0x00030294 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030298 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003029c SB
        do local a = S.R2 + (31)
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
        -- 0x000302a0 JAL
        S.R1 = 0x302a4
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30288] = 7

EsoDoom.AotBlocks[0x302a4] = function(S)
        -- 0x000302a4 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000302a8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000302ac BEQ
        if S.R10 == S.R0 then S.pc = 0x30644 else S.pc = 0x302b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x302a4] = 3

EsoDoom.AotBlocks[0x302b0] = function(S)
        -- 0x000302b0 LH
        do local a = S.R19 + (6); local m = a % 4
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
        -- 0x000302b4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000302b8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000302bc ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000302c0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000302c4 SB
        do local a = S.R2 + (31)
          local v = S.R27; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x000302c8 JAL
        S.R1 = 0x302cc
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x302b0] = 7

EsoDoom.AotBlocks[0x302cc] = function(S)
        -- 0x000302cc LW
        S.R14 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000302d0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R14), 0xFFFFFFFF)
        -- 0x000302d4 BEQ
        if S.R10 == S.R0 then S.pc = 0x30664 else S.pc = 0x302d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x302cc] = 3

EsoDoom.AotBlocks[0x302d8] = function(S)
        -- 0x000302d8 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000302dc ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000302e0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R27, 8), 0xFFFFFFFF)
        -- 0x000302e4 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000302e8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000302ec SB
        do local a = S.R2 + (31)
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
        -- 0x000302f0 JAL
        S.R1 = 0x302f4
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x302d8] = 7

EsoDoom.AotBlocks[0x302f4] = function(S)
        -- 0x000302f4 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000302f8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000302fc BEQ
        if S.R10 == S.R0 then S.pc = 0x30624 else S.pc = 0x30300 end
        return
end
EsoDoom.AotBlockInsnCounts[0x302f4] = 3

EsoDoom.AotBlocks[0x30300] = function(S)
        -- 0x00030300 LH
        do local a = S.R19 + (8); local m = a % 4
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
        -- 0x00030304 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030308 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003030c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030310 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030314 SB
        do local a = S.R2 + (31)
          local v = S.R27; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x00030318 JAL
        S.R1 = 0x3031c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30300] = 7

EsoDoom.AotBlocks[0x3031c] = function(S)
        -- 0x0003031c LW
        S.R14 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030320 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R14), 0xFFFFFFFF)
        -- 0x00030324 BEQ
        if S.R10 == S.R0 then S.pc = 0x30604 else S.pc = 0x30328 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3031c] = 3

EsoDoom.AotBlocks[0x30328] = function(S)
        -- 0x00030328 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0003032c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030330 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R27, 8), 0xFFFFFFFF)
        -- 0x00030334 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030338 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003033c SB
        do local a = S.R2 + (31)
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
        -- 0x00030340 JAL
        S.R1 = 0x30344
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30328] = 7

EsoDoom.AotBlocks[0x30344] = function(S)
        -- 0x00030344 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030348 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0003034c BEQ
        if S.R10 == S.R0 then S.pc = 0x305e4 else S.pc = 0x30350 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30344] = 3

EsoDoom.AotBlocks[0x30350] = function(S)
        -- 0x00030350 LH
        do local a = S.R19 + (10); local m = a % 4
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
        -- 0x00030354 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030358 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003035c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030360 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030364 SB
        do local a = S.R2 + (31)
          local v = S.R27; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x00030368 JAL
        S.R1 = 0x3036c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30350] = 7

EsoDoom.AotBlocks[0x3036c] = function(S)
        -- 0x0003036c LW
        S.R14 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030370 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R14), 0xFFFFFFFF)
        -- 0x00030374 BEQ
        if S.R10 == S.R0 then S.pc = 0x305c4 else S.pc = 0x30378 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3036c] = 3

EsoDoom.AotBlocks[0x30370] = function(S)
        -- 0x00030370 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R14), 0xFFFFFFFF)
        -- 0x00030374 BEQ
        if S.R10 == S.R0 then S.pc = 0x305c4 else S.pc = 0x30378 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30370] = 2

EsoDoom.AotBlocks[0x30378] = function(S)
        -- 0x00030378 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0003037c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030380 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R27, 8), 0xFFFFFFFF)
        -- 0x00030384 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030388 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003038c SB
        do local a = S.R2 + (31)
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
        -- 0x00030390 JAL
        S.R1 = 0x30394
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30378] = 7

EsoDoom.AotBlocks[0x30394] = function(S)
        -- 0x00030394 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030398 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0003039c BEQ
        if S.R10 == S.R0 then S.pc = 0x305a4 else S.pc = 0x303a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30394] = 3

EsoDoom.AotBlocks[0x303a0] = function(S)
        -- 0x000303a0 LH
        do local a = S.R19 + (12); local m = a % 4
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
        -- 0x000303a4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000303a8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000303ac ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000303b0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000303b4 SB
        do local a = S.R2 + (31)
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
        -- 0x000303b8 JAL
        S.R1 = 0x303bc
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x303a0] = 7

EsoDoom.AotBlocks[0x303bc] = function(S)
        -- 0x000303bc LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000303c0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000303c4 BEQ
        if S.R10 == S.R0 then S.pc = 0x30584 else S.pc = 0x303c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x303bc] = 3

EsoDoom.AotBlocks[0x303c8] = function(S)
        -- 0x000303c8 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000303cc ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000303d0 SRAI
        S.R19 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 8), 0xFFFFFFFF)
        -- 0x000303d4 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000303d8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000303dc SB
        do local a = S.R2 + (31)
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
        -- 0x000303e0 JAL
        S.R1 = 0x303e4
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x303c8] = 7

EsoDoom.AotBlocks[0x303e4] = function(S)
        -- 0x000303e4 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000303e8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000303ec BEQ
        if S.R10 == S.R0 then S.pc = 0x30564 else S.pc = 0x303f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x303e4] = 3

EsoDoom.AotBlocks[0x303f0] = function(S)
        -- 0x000303f0 ADDI
        S.R20 = BitAnd((S.R20 + (2)), 0xFFFFFFFF)
        -- 0x000303f4 BNE
        if S.R21 ~= S.R20 then S.pc = 0x30500 else S.pc = 0x303f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x303f0] = 2

EsoDoom.AotBlocks[0x303f8] = function(S)
        -- 0x000303f8 LW
        S.R15 = S.mem[(S.R3 + (-212))] or 0
        -- 0x000303fc ADDI
        S.R24 = BitAnd((S.R24 + (1)), 0xFFFFFFFF)
        -- 0x00030400 ADDI
        S.R21 = BitAnd((S.R21 + (64)), 0xFFFFFFFF)
        -- 0x00030404 BGE
        do local a = S.R24; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x308e4 else S.pc = 0x30408 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x303f8] = 4

EsoDoom.AotBlocks[0x30408] = function(S)
        -- 0x00030408 LH
        do local a = S.R21 + (-10); local m = a % 4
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
        -- 0x0003040c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030410 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030414 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030418 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003041c SB
        do local a = S.R2 + (31)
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
        -- 0x00030420 JAL
        S.R1 = 0x30424
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30408] = 7

EsoDoom.AotBlocks[0x30424] = function(S)
        -- 0x00030424 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030428 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0003042c BEQ
        if S.R10 == S.R0 then S.pc = 0x307e4 else S.pc = 0x30430 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30424] = 3

EsoDoom.AotBlocks[0x30430] = function(S)
        -- 0x00030430 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030434 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030438 SRAI
        S.R19 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 8), 0xFFFFFFFF)
        -- 0x0003043c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030440 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030444 SB
        do local a = S.R2 + (31)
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
        -- 0x00030448 JAL
        S.R1 = 0x3044c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30430] = 7

EsoDoom.AotBlocks[0x3044c] = function(S)
        -- 0x0003044c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030450 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030454 BEQ
        if S.R10 == S.R0 then S.pc = 0x307c4 else S.pc = 0x30458 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3044c] = 3

EsoDoom.AotBlocks[0x30458] = function(S)
        -- 0x00030458 LH
        do local a = S.R21 + (-8); local m = a % 4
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
        -- 0x0003045c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030460 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030464 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030468 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003046c SB
        do local a = S.R2 + (31)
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
        -- 0x00030470 JAL
        S.R1 = 0x30474
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30458] = 7

EsoDoom.AotBlocks[0x30474] = function(S)
        -- 0x00030474 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030478 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0003047c BEQ
        if S.R10 == S.R0 then S.pc = 0x307a4 else S.pc = 0x30480 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30474] = 3

EsoDoom.AotBlocks[0x30480] = function(S)
        -- 0x00030480 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030484 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030488 SRAI
        S.R19 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 8), 0xFFFFFFFF)
        -- 0x0003048c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030490 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030494 SB
        do local a = S.R2 + (31)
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
        -- 0x00030498 JAL
        S.R1 = 0x3049c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30480] = 7

EsoDoom.AotBlocks[0x3049c] = function(S)
        -- 0x0003049c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000304a0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000304a4 BEQ
        if S.R10 == S.R0 then S.pc = 0x30784 else S.pc = 0x304a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3049c] = 3

EsoDoom.AotBlocks[0x304a8] = function(S)
        -- 0x000304a8 LH
        do local a = S.R21 + (-6); local m = a % 4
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
        -- 0x000304ac LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000304b0 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000304b4 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000304b8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000304bc SB
        do local a = S.R2 + (31)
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
        -- 0x000304c0 JAL
        S.R1 = 0x304c4
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x304a8] = 7

EsoDoom.AotBlocks[0x304c4] = function(S)
        -- 0x000304c4 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000304c8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000304cc BEQ
        if S.R10 == S.R0 then S.pc = 0x30764 else S.pc = 0x304d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x304c4] = 3

EsoDoom.AotBlocks[0x304d0] = function(S)
        -- 0x000304d0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000304d4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000304d8 SRAI
        S.R19 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 8), 0xFFFFFFFF)
        -- 0x000304dc ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000304e0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000304e4 SB
        do local a = S.R2 + (31)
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
        -- 0x000304e8 JAL
        S.R1 = 0x304ec
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x304d0] = 7

EsoDoom.AotBlocks[0x304ec] = function(S)
        -- 0x000304ec LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000304f0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000304f4 BEQ
        if S.R10 == S.R0 then S.pc = 0x30744 else S.pc = 0x304f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x304ec] = 3

EsoDoom.AotBlocks[0x304f8] = function(S)
        -- 0x000304f8 ADDI
        S.R20 = BitAnd((S.R21 + (-4)), 0xFFFFFFFF)
        -- 0x000304fc ADDI
        S.R25 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00030500 LH
        do local a = S.R20 + (0); local m = a % 4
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
        -- 0x00030504 BEQ
        if S.R14 == S.R25 then S.pc = 0x303f0 else S.pc = 0x30508 end
        return
end
EsoDoom.AotBlockInsnCounts[0x304f8] = 4

EsoDoom.AotBlocks[0x30500] = function(S)
        -- 0x00030500 LH
        do local a = S.R20 + (0); local m = a % 4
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
        -- 0x00030504 BEQ
        if S.R14 == S.R25 then S.pc = 0x303f0 else S.pc = 0x30508 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30500] = 2

EsoDoom.AotBlocks[0x30508] = function(S)
        -- 0x00030508 SLLI
        S.R15 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0003050c LW
        S.R19 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00030510 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00030514 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00030518 ADD
        S.R19 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x0003051c LH
        do local a = S.R19 + (2); local m = a % 4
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
        -- 0x00030520 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030524 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030528 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003052c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030530 SB
        do local a = S.R2 + (31)
          local v = S.R27; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x00030534 JAL
        S.R1 = 0x30538
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30508] = 12

EsoDoom.AotBlocks[0x30538] = function(S)
        -- 0x00030538 LW
        S.R14 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0003053c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R14), 0xFFFFFFFF)
        -- 0x00030540 BNE
        if S.R10 ~= S.R0 then S.pc = 0x30288 else S.pc = 0x30544 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30538] = 3

EsoDoom.AotBlocks[0x30544] = function(S)
        -- 0x00030544 LW
        S.R14 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00030548 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003054c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00030550 LW
        S.R13 = S.mem[(S.R14 + (12))] or 0
        -- 0x00030554 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030558 JAL
        S.R1 = 0x3055c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30544] = 6

EsoDoom.AotBlocks[0x3055c] = function(S)
        -- 0x0003055c SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x00030560 JAL
        S.pc = 0x30288
        return
end
EsoDoom.AotBlockInsnCounts[0x3055c] = 2

EsoDoom.AotBlocks[0x30564] = function(S)
        -- 0x00030564 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00030568 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003056c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00030570 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00030574 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030578 JAL
        S.R1 = 0x3057c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30564] = 6

EsoDoom.AotBlocks[0x3057c] = function(S)
        -- 0x0003057c SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x00030580 JAL
        S.pc = 0x303f0
        return
end
EsoDoom.AotBlockInsnCounts[0x3057c] = 2

EsoDoom.AotBlocks[0x30584] = function(S)
        -- 0x00030584 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00030588 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003058c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00030590 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00030594 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030598 JAL
        S.R1 = 0x3059c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30584] = 6

EsoDoom.AotBlocks[0x3059c] = function(S)
        -- 0x0003059c SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x000305a0 JAL
        S.pc = 0x303c8
        return
end
EsoDoom.AotBlockInsnCounts[0x3059c] = 2

EsoDoom.AotBlocks[0x305a4] = function(S)
        -- 0x000305a4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000305a8 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x000305ac ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x000305b0 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000305b4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000305b8 JAL
        S.R1 = 0x305bc
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x305a4] = 6

EsoDoom.AotBlocks[0x305bc] = function(S)
        -- 0x000305bc SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x000305c0 JAL
        S.pc = 0x303a0
        return
end
EsoDoom.AotBlockInsnCounts[0x305bc] = 2

EsoDoom.AotBlocks[0x305c4] = function(S)
        -- 0x000305c4 LW
        S.R14 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000305c8 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x000305cc ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x000305d0 LW
        S.R13 = S.mem[(S.R14 + (12))] or 0
        -- 0x000305d4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000305d8 JAL
        S.R1 = 0x305dc
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x305c4] = 6

EsoDoom.AotBlocks[0x305dc] = function(S)
        -- 0x000305dc SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x000305e0 JAL
        S.pc = 0x30378
        return
end
EsoDoom.AotBlockInsnCounts[0x305dc] = 2

EsoDoom.AotBlocks[0x305e4] = function(S)
        -- 0x000305e4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000305e8 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x000305ec ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x000305f0 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000305f4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000305f8 JAL
        S.R1 = 0x305fc
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x305e4] = 6

EsoDoom.AotBlocks[0x305fc] = function(S)
        -- 0x000305fc SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x00030600 JAL
        S.pc = 0x30350
        return
end
EsoDoom.AotBlockInsnCounts[0x305fc] = 2

EsoDoom.AotBlocks[0x30604] = function(S)
        -- 0x00030604 LW
        S.R14 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00030608 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003060c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00030610 LW
        S.R13 = S.mem[(S.R14 + (12))] or 0
        -- 0x00030614 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030618 JAL
        S.R1 = 0x3061c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30604] = 6

EsoDoom.AotBlocks[0x3061c] = function(S)
        -- 0x0003061c SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x00030620 JAL
        S.pc = 0x30328
        return
end
EsoDoom.AotBlockInsnCounts[0x3061c] = 2

EsoDoom.AotBlocks[0x30624] = function(S)
        -- 0x00030624 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00030628 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003062c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00030630 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00030634 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030638 JAL
        S.R1 = 0x3063c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30624] = 6

EsoDoom.AotBlocks[0x3063c] = function(S)
        -- 0x0003063c SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x00030640 JAL
        S.pc = 0x30300
        return
end
EsoDoom.AotBlockInsnCounts[0x3063c] = 2

EsoDoom.AotBlocks[0x30644] = function(S)
        -- 0x00030644 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00030648 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003064c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00030650 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00030654 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030658 JAL
        S.R1 = 0x3065c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30644] = 6

EsoDoom.AotBlocks[0x3065c] = function(S)
        -- 0x0003065c SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x00030660 JAL
        S.pc = 0x302b0
        return
end
EsoDoom.AotBlockInsnCounts[0x3065c] = 2

EsoDoom.AotBlocks[0x30664] = function(S)
        -- 0x00030664 LW
        S.R14 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00030668 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003066c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00030670 LW
        S.R13 = S.mem[(S.R14 + (12))] or 0
        -- 0x00030674 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030678 JAL
        S.R1 = 0x3067c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30664] = 6

EsoDoom.AotBlocks[0x3067c] = function(S)
        -- 0x0003067c SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x00030680 JAL
        S.pc = 0x302d8
        return
end
EsoDoom.AotBlockInsnCounts[0x3067c] = 2

EsoDoom.AotBlocks[0x30684] = function(S)
        -- 0x00030684 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00030688 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0003068c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030690 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00030694 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00030698 JAL
        S.R1 = 0x3069c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30684] = 6

EsoDoom.AotBlocks[0x3069c] = function(S)
        -- 0x0003069c SW
        S.mem[(S.R3 + (-276))] = S.R24
        -- 0x000306a0 JAL
        S.pc = 0x301f0
        return
end
EsoDoom.AotBlockInsnCounts[0x3069c] = 2

EsoDoom.AotBlocks[0x306a4] = function(S)
        -- 0x000306a4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000306a8 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x000306ac ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000306b0 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000306b4 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000306b8 JAL
        S.R1 = 0x306bc
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x306a4] = 6

EsoDoom.AotBlocks[0x306bc] = function(S)
        -- 0x000306bc SW
        S.mem[(S.R3 + (-276))] = S.R24
        -- 0x000306c0 JAL
        S.pc = 0x301c8
        return
end
EsoDoom.AotBlockInsnCounts[0x306bc] = 2

EsoDoom.AotBlocks[0x306c4] = function(S)
        -- 0x000306c4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000306c8 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x000306cc ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000306d0 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000306d4 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000306d8 JAL
        S.R1 = 0x306dc
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x306c4] = 6

EsoDoom.AotBlocks[0x306dc] = function(S)
        -- 0x000306dc SW
        S.mem[(S.R3 + (-276))] = S.R24
        -- 0x000306e0 JAL
        S.pc = 0x301a0
        return
end
EsoDoom.AotBlockInsnCounts[0x306dc] = 2

EsoDoom.AotBlocks[0x306e4] = function(S)
        -- 0x000306e4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000306e8 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x000306ec ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000306f0 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000306f4 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000306f8 JAL
        S.R1 = 0x306fc
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x306e4] = 6

EsoDoom.AotBlocks[0x306fc] = function(S)
        -- 0x000306fc SW
        S.mem[(S.R3 + (-276))] = S.R24
        -- 0x00030700 JAL
        S.pc = 0x30178
        return
end
EsoDoom.AotBlockInsnCounts[0x306fc] = 2

EsoDoom.AotBlocks[0x30704] = function(S)
        -- 0x00030704 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00030708 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0003070c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030710 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00030714 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00030718 JAL
        S.R1 = 0x3071c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30704] = 6

EsoDoom.AotBlocks[0x3071c] = function(S)
        -- 0x0003071c SW
        S.mem[(S.R3 + (-276))] = S.R24
        -- 0x00030720 JAL
        S.pc = 0x30150
        return
end
EsoDoom.AotBlockInsnCounts[0x3071c] = 2

EsoDoom.AotBlocks[0x30724] = function(S)
        -- 0x00030724 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00030728 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0003072c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030730 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00030734 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00030738 JAL
        S.R1 = 0x3073c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30724] = 6

EsoDoom.AotBlocks[0x3073c] = function(S)
        -- 0x0003073c SW
        S.mem[(S.R3 + (-276))] = S.R24
        -- 0x00030740 JAL
        S.pc = 0x30128
        return
end
EsoDoom.AotBlockInsnCounts[0x3073c] = 2

EsoDoom.AotBlocks[0x30744] = function(S)
        -- 0x00030744 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00030748 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003074c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00030750 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00030754 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030758 JAL
        S.R1 = 0x3075c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30744] = 6

EsoDoom.AotBlocks[0x3075c] = function(S)
        -- 0x0003075c SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x00030760 JAL
        S.pc = 0x304f8
        return
end
EsoDoom.AotBlockInsnCounts[0x3075c] = 2

EsoDoom.AotBlocks[0x30764] = function(S)
        -- 0x00030764 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00030768 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003076c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00030770 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00030774 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030778 JAL
        S.R1 = 0x3077c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30764] = 6

EsoDoom.AotBlocks[0x3077c] = function(S)
        -- 0x0003077c SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x00030780 JAL
        S.pc = 0x304d0
        return
end
EsoDoom.AotBlockInsnCounts[0x3077c] = 2

EsoDoom.AotBlocks[0x30784] = function(S)
        -- 0x00030784 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00030788 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003078c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00030790 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00030794 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030798 JAL
        S.R1 = 0x3079c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30784] = 6

EsoDoom.AotBlocks[0x3079c] = function(S)
        -- 0x0003079c SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x000307a0 JAL
        S.pc = 0x304a8
        return
end
EsoDoom.AotBlockInsnCounts[0x3079c] = 2

EsoDoom.AotBlocks[0x307a4] = function(S)
        -- 0x000307a4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000307a8 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x000307ac ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x000307b0 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000307b4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000307b8 JAL
        S.R1 = 0x307bc
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x307a4] = 6

EsoDoom.AotBlocks[0x307bc] = function(S)
        -- 0x000307bc SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x000307c0 JAL
        S.pc = 0x30480
        return
end
EsoDoom.AotBlockInsnCounts[0x307bc] = 2

EsoDoom.AotBlocks[0x307c4] = function(S)
        -- 0x000307c4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000307c8 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x000307cc ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x000307d0 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000307d4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000307d8 JAL
        S.R1 = 0x307dc
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x307c4] = 6

EsoDoom.AotBlocks[0x307dc] = function(S)
        -- 0x000307dc SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x000307e0 JAL
        S.pc = 0x30458
        return
end
EsoDoom.AotBlockInsnCounts[0x307dc] = 2

EsoDoom.AotBlocks[0x307e4] = function(S)
        -- 0x000307e4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000307e8 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x000307ec ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x000307f0 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000307f4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000307f8 JAL
        S.R1 = 0x307fc
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x307e4] = 6

EsoDoom.AotBlocks[0x307ec] = function(S)
        -- 0x000307ec ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x000307f0 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000307f4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000307f8 JAL
        S.R1 = 0x307fc
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x307ec] = 4

EsoDoom.AotBlocks[0x307fc] = function(S)
        -- 0x000307fc SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x00030800 JAL
        S.pc = 0x30430
        return
end
EsoDoom.AotBlockInsnCounts[0x307fc] = 2

EsoDoom.AotBlocks[0x30804] = function(S)
        -- 0x00030804 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00030808 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0003080c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030810 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00030814 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00030818 JAL
        S.R1 = 0x3081c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30804] = 6

EsoDoom.AotBlocks[0x3081c] = function(S)
        -- 0x0003081c SW
        S.mem[(S.R3 + (-276))] = S.R24
        -- 0x00030820 JAL
        S.pc = 0x30010
        return
end
EsoDoom.AotBlockInsnCounts[0x3081c] = 2

EsoDoom.AotBlocks[0x30824] = function(S)
        -- 0x00030824 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00030828 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0003082c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030830 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00030834 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00030838 JAL
        S.R1 = 0x3083c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30824] = 6

EsoDoom.AotBlocks[0x3083c] = function(S)
        -- 0x0003083c SW
        S.mem[(S.R3 + (-276))] = S.R24
        -- 0x00030840 JAL
        S.pc = 0x30060
        return
end
EsoDoom.AotBlockInsnCounts[0x3083c] = 2

EsoDoom.AotBlocks[0x30844] = function(S)
        -- 0x00030844 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00030848 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0003084c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030850 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00030854 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00030858 JAL
        S.R1 = 0x3085c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30844] = 6

EsoDoom.AotBlocks[0x3085c] = function(S)
        -- 0x0003085c SW
        S.mem[(S.R3 + (-276))] = S.R24
        -- 0x00030860 JAL
        S.pc = 0x30038
        return
end
EsoDoom.AotBlockInsnCounts[0x3085c] = 2

EsoDoom.AotBlocks[0x30864] = function(S)
        -- 0x00030864 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00030868 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0003086c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030870 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00030874 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00030878 JAL
        S.R1 = 0x3087c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30864] = 6

EsoDoom.AotBlocks[0x3087c] = function(S)
        -- 0x0003087c SW
        S.mem[(S.R3 + (-276))] = S.R24
        -- 0x00030880 JAL
        S.pc = 0x30100
        return
end
EsoDoom.AotBlockInsnCounts[0x3087c] = 2

EsoDoom.AotBlocks[0x30884] = function(S)
        -- 0x00030884 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00030888 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0003088c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030890 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00030894 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00030898 JAL
        S.R1 = 0x3089c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30884] = 6

EsoDoom.AotBlocks[0x3089c] = function(S)
        -- 0x0003089c SW
        S.mem[(S.R3 + (-276))] = S.R24
        -- 0x000308a0 JAL
        S.pc = 0x300d8
        return
end
EsoDoom.AotBlockInsnCounts[0x3089c] = 2

EsoDoom.AotBlocks[0x308a4] = function(S)
        -- 0x000308a4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000308a8 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x000308ac ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000308b0 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000308b4 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000308b8 JAL
        S.R1 = 0x308bc
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x308a4] = 6

EsoDoom.AotBlocks[0x308bc] = function(S)
        -- 0x000308bc SW
        S.mem[(S.R3 + (-276))] = S.R24
        -- 0x000308c0 JAL
        S.pc = 0x300b0
        return
end
EsoDoom.AotBlockInsnCounts[0x308bc] = 2

EsoDoom.AotBlocks[0x308c4] = function(S)
        -- 0x000308c4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000308c8 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x000308cc ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000308d0 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000308d4 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000308d8 JAL
        S.R1 = 0x308dc
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x308c4] = 6

EsoDoom.AotBlocks[0x308dc] = function(S)
        -- 0x000308dc SW
        S.mem[(S.R3 + (-276))] = S.R24
        -- 0x000308e0 JAL
        S.pc = 0x30088
        return
end
EsoDoom.AotBlockInsnCounts[0x308dc] = 2

EsoDoom.AotBlocks[0x308e4] = function(S)
        -- 0x000308e4 LW
        S.R26 = S.mem[(S.R2 + (48))] or 0
        -- 0x000308e8 LW
        S.R27 = S.mem[(S.R2 + (44))] or 0
        -- 0x000308ec LW
        S.R1 = S.mem[(S.R2 + (92))] or 0
        -- 0x000308f0 LW
        S.R8 = S.mem[(S.R2 + (88))] or 0
        -- 0x000308f4 LW
        S.R9 = S.mem[(S.R2 + (84))] or 0
        -- 0x000308f8 LW
        S.R18 = S.mem[(S.R2 + (80))] or 0
        -- 0x000308fc LW
        S.R19 = S.mem[(S.R2 + (76))] or 0
        -- 0x00030900 LW
        S.R20 = S.mem[(S.R2 + (72))] or 0
        -- 0x00030904 LW
        S.R21 = S.mem[(S.R2 + (68))] or 0
        -- 0x00030908 LW
        S.R22 = S.mem[(S.R2 + (64))] or 0
        -- 0x0003090c LW
        S.R23 = S.mem[(S.R2 + (60))] or 0
        -- 0x00030910 LW
        S.R24 = S.mem[(S.R2 + (56))] or 0
        -- 0x00030914 LW
        S.R25 = S.mem[(S.R2 + (52))] or 0
        -- 0x00030918 ADDI
        S.R2 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x0003091c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x308e4] = 15

EsoDoom.AotBlocks[0x308ec] = function(S)
        -- 0x000308ec LW
        S.R1 = S.mem[(S.R2 + (92))] or 0
        -- 0x000308f0 LW
        S.R8 = S.mem[(S.R2 + (88))] or 0
        -- 0x000308f4 LW
        S.R9 = S.mem[(S.R2 + (84))] or 0
        -- 0x000308f8 LW
        S.R18 = S.mem[(S.R2 + (80))] or 0
        -- 0x000308fc LW
        S.R19 = S.mem[(S.R2 + (76))] or 0
        -- 0x00030900 LW
        S.R20 = S.mem[(S.R2 + (72))] or 0
        -- 0x00030904 LW
        S.R21 = S.mem[(S.R2 + (68))] or 0
        -- 0x00030908 LW
        S.R22 = S.mem[(S.R2 + (64))] or 0
        -- 0x0003090c LW
        S.R23 = S.mem[(S.R2 + (60))] or 0
        -- 0x00030910 LW
        S.R24 = S.mem[(S.R2 + (56))] or 0
        -- 0x00030914 LW
        S.R25 = S.mem[(S.R2 + (52))] or 0
        -- 0x00030918 ADDI
        S.R2 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x0003091c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x308ec] = 13

EsoDoom.AotBlocks[0x30920] = function(S)
        -- 0x00030920 ADDI
        S.R2 = BitAnd((S.R2 + (-96)), 0xFFFFFFFF)
        -- 0x00030924 SW
        S.mem[(S.R2 + (56))] = S.R24
        -- 0x00030928 LW
        S.R15 = S.mem[(S.R3 + (-188))] or 0
        -- 0x0003092c SW
        S.mem[(S.R2 + (92))] = S.R1
        -- 0x00030930 SW
        S.mem[(S.R2 + (88))] = S.R8
        -- 0x00030934 SW
        S.mem[(S.R2 + (84))] = S.R9
        -- 0x00030938 SW
        S.mem[(S.R2 + (80))] = S.R18
        -- 0x0003093c SW
        S.mem[(S.R2 + (76))] = S.R19
        -- 0x00030940 SW
        S.mem[(S.R2 + (72))] = S.R20
        -- 0x00030944 SW
        S.mem[(S.R2 + (68))] = S.R21
        -- 0x00030948 SW
        S.mem[(S.R2 + (64))] = S.R22
        -- 0x0003094c SW
        S.mem[(S.R2 + (60))] = S.R23
        -- 0x00030950 SW
        S.mem[(S.R2 + (52))] = S.R25
        -- 0x00030954 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x30c20 else S.pc = 0x30958 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x30920] = 14

EsoDoom.AotBlocks[0x30958] = function(S)
        -- 0x00030958 LW
        S.R19 = S.mem[(S.R3 + (-192))] or 0
        -- 0x0003095c LUI
        S.R21 = 0x69000
        -- 0x00030960 ADDI
        S.R21 = BitAnd((S.R21 + (1884)), 0xFFFFFFFF)
        -- 0x00030964 ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00030968 ADDI
        S.R9 = BitAnd((S.R2 + (31)), 0xFFFFFFFF)
        -- 0x0003096c ADDI
        S.R23 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030970 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030974 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030978 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003097c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030980 JAL
        S.R1 = 0x30984
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x30958] = 11

EsoDoom.AotBlocks[0x30970] = function(S)
        -- 0x00030970 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030974 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030978 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003097c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030980 JAL
        S.R1 = 0x30984
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x30970] = 5

EsoDoom.AotBlocks[0x30984] = function(S)
        -- 0x00030984 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030988 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0003098c BEQ
        if S.R10 == S.R0 then S.pc = 0x311f8 else S.pc = 0x30990 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30984] = 3

EsoDoom.AotBlocks[0x30990] = function(S)
        -- 0x00030990 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030994 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030998 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003099c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000309a0 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R25 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000309a4 JAL
        S.R1 = 0x309a8
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x30990] = 6

EsoDoom.AotBlocks[0x309a8] = function(S)
        -- 0x000309a8 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000309ac OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000309b0 BEQ
        if S.R10 == S.R0 then S.pc = 0x31238 else S.pc = 0x309b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x309a8] = 3

EsoDoom.AotBlocks[0x309b4] = function(S)
        -- 0x000309b4 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000309b8 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000309bc ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000309c0 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x000309c4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R25), 0xFFFFFFFF)
        -- 0x000309c8 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000309cc SW
        S.mem[(S.R19 + (0))] = S.R15
        -- 0x000309d0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000309d4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000309d8 JAL
        S.R1 = 0x309dc
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x309b4] = 10

EsoDoom.AotBlocks[0x309dc] = function(S)
        -- 0x000309dc LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000309e0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000309e4 BEQ
        if S.R10 == S.R0 then S.pc = 0x31218 else S.pc = 0x309e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x309dc] = 3

EsoDoom.AotBlocks[0x309e8] = function(S)
        -- 0x000309e8 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000309ec ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000309f0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000309f4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000309f8 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R25 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000309fc JAL
        S.R1 = 0x30a00
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x309e8] = 6

EsoDoom.AotBlocks[0x30a00] = function(S)
        -- 0x00030a00 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030a04 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030a08 BEQ
        if S.R10 == S.R0 then S.pc = 0x312b8 else S.pc = 0x30a0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x30a00] = 3

EsoDoom.AotBlocks[0x30a0c] = function(S)
        -- 0x00030a0c LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00030a10 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030a14 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030a18 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00030a1c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R25), 0xFFFFFFFF)
        -- 0x00030a20 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00030a24 SW
        S.mem[(S.R19 + (4))] = S.R15
        -- 0x00030a28 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030a2c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030a30 JAL
        S.R1 = 0x30a34
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x30a0c] = 10

EsoDoom.AotBlocks[0x30a34] = function(S)
        -- 0x00030a34 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030a38 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030a3c BEQ
        if S.R10 == S.R0 then S.pc = 0x31298 else S.pc = 0x30a40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30a34] = 3

EsoDoom.AotBlocks[0x30a40] = function(S)
        -- 0x00030a40 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030a44 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030a48 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030a4c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030a50 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R25 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00030a54 JAL
        S.R1 = 0x30a58
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x30a40] = 6

EsoDoom.AotBlocks[0x30a58] = function(S)
        -- 0x00030a58 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030a5c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030a60 BEQ
        if S.R10 == S.R0 then S.pc = 0x31278 else S.pc = 0x30a64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30a58] = 3

EsoDoom.AotBlocks[0x30a64] = function(S)
        -- 0x00030a64 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00030a68 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030a6c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030a70 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00030a74 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R25), 0xFFFFFFFF)
        -- 0x00030a78 SH
        do local a = S.R19 + (8)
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
        -- 0x00030a7c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030a80 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030a84 JAL
        S.R1 = 0x30a88
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x30a64] = 9

EsoDoom.AotBlocks[0x30a88] = function(S)
        -- 0x00030a88 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030a8c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030a90 BEQ
        if S.R10 == S.R0 then S.pc = 0x31258 else S.pc = 0x30a94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30a88] = 3

EsoDoom.AotBlocks[0x30a94] = function(S)
        -- 0x00030a94 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030a98 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030a9c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030aa0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030aa4 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R25 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00030aa8 JAL
        S.R1 = 0x30aac
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x30a94] = 6

EsoDoom.AotBlocks[0x30aac] = function(S)
        -- 0x00030aac LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030ab0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030ab4 BEQ
        if S.R10 == S.R0 then S.pc = 0x31118 else S.pc = 0x30ab8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30aac] = 3

EsoDoom.AotBlocks[0x30ab8] = function(S)
        -- 0x00030ab8 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00030abc LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030ac0 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030ac4 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00030ac8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R25), 0xFFFFFFFF)
        -- 0x00030acc SH
        do local a = S.R19 + (10)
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
        -- 0x00030ad0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030ad4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030ad8 JAL
        S.R1 = 0x30adc
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x30ab8] = 9

EsoDoom.AotBlocks[0x30adc] = function(S)
        -- 0x00030adc LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030ae0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030ae4 BEQ
        if S.R10 == S.R0 then S.pc = 0x310f8 else S.pc = 0x30ae8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30adc] = 3

EsoDoom.AotBlocks[0x30ae8] = function(S)
        -- 0x00030ae8 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030aec ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030af0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030af4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030af8 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R25 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00030afc JAL
        S.R1 = 0x30b00
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x30ae8] = 6

EsoDoom.AotBlocks[0x30b00] = function(S)
        -- 0x00030b00 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030b04 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030b08 BEQ
        if S.R10 == S.R0 then S.pc = 0x310d8 else S.pc = 0x30b0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x30b00] = 3

EsoDoom.AotBlocks[0x30b0c] = function(S)
        -- 0x00030b0c LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00030b10 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030b14 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030b18 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00030b1c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R25), 0xFFFFFFFF)
        -- 0x00030b20 SH
        do local a = S.R19 + (12)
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
        -- 0x00030b24 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030b28 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030b2c JAL
        S.R1 = 0x30b30
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x30b0c] = 9

EsoDoom.AotBlocks[0x30b30] = function(S)
        -- 0x00030b30 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030b34 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030b38 BEQ
        if S.R10 == S.R0 then S.pc = 0x310b8 else S.pc = 0x30b3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x30b30] = 3

EsoDoom.AotBlocks[0x30b3c] = function(S)
        -- 0x00030b3c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030b40 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030b44 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030b48 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030b4c LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R25 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00030b50 JAL
        S.R1 = 0x30b54
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x30b3c] = 6

EsoDoom.AotBlocks[0x30b54] = function(S)
        -- 0x00030b54 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030b58 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030b5c BEQ
        if S.R10 == S.R0 then S.pc = 0x31098 else S.pc = 0x30b60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30b54] = 3

EsoDoom.AotBlocks[0x30b60] = function(S)
        -- 0x00030b60 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00030b64 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030b68 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030b6c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00030b70 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R25), 0xFFFFFFFF)
        -- 0x00030b74 SH
        do local a = S.R19 + (14)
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
        -- 0x00030b78 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030b7c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030b80 JAL
        S.R1 = 0x30b84
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x30b60] = 9

EsoDoom.AotBlocks[0x30b84] = function(S)
        -- 0x00030b84 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030b88 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030b8c BEQ
        if S.R10 == S.R0 then S.pc = 0x31078 else S.pc = 0x30b90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30b84] = 3

EsoDoom.AotBlocks[0x30b90] = function(S)
        -- 0x00030b90 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030b94 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030b98 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030b9c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030ba0 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R25 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00030ba4 JAL
        S.R1 = 0x30ba8
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x30b90] = 6

EsoDoom.AotBlocks[0x30ba8] = function(S)
        -- 0x00030ba8 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030bac OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030bb0 BEQ
        if S.R10 == S.R0 then S.pc = 0x30be0 else S.pc = 0x30bb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30ba8] = 3

EsoDoom.AotBlocks[0x30bb4] = function(S)
        -- 0x00030bb4 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00030bb8 LW
        S.R14 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00030bbc ADDI
        S.R20 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x00030bc0 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00030bc4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R25), 0xFFFFFFFF)
        -- 0x00030bc8 SH
        do local a = S.R19 + (16)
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
        -- 0x00030bcc SW
        S.mem[(S.R19 + (76))] = S.R0
        -- 0x00030bd0 SW
        S.mem[(S.R19 + (24))] = S.R0
        -- 0x00030bd4 BGE
        do local a = S.R20; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x30c20 else S.pc = 0x30bd8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x30bb4] = 9

EsoDoom.AotBlocks[0x30bd8] = function(S)
        -- 0x00030bd8 ADDI
        S.R19 = BitAnd((S.R19 + (88)), 0xFFFFFFFF)
        -- 0x00030bdc JAL
        S.pc = 0x30970
        return
end
EsoDoom.AotBlockInsnCounts[0x30bd8] = 2

EsoDoom.AotBlocks[0x30be0] = function(S)
        -- 0x00030be0 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00030be4 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00030be8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030bec LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00030bf0 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00030bf4 ADDI
        S.R20 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x00030bf8 JAL
        S.R1 = 0x30bfc
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30be0] = 7

EsoDoom.AotBlocks[0x30bf0] = function(S)
        -- 0x00030bf0 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00030bf4 ADDI
        S.R20 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x00030bf8 JAL
        S.R1 = 0x30bfc
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30bf0] = 3

EsoDoom.AotBlocks[0x30bfc] = function(S)
        -- 0x00030bfc LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00030c00 LW
        S.R14 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00030c04 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x00030c08 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00030c0c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R25), 0xFFFFFFFF)
        -- 0x00030c10 SH
        do local a = S.R19 + (16)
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
        -- 0x00030c14 SW
        S.mem[(S.R19 + (76))] = S.R0
        -- 0x00030c18 SW
        S.mem[(S.R19 + (24))] = S.R0
        -- 0x00030c1c BLT
        do local a = S.R20; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x30bd8 else S.pc = 0x30c20 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x30bfc] = 9

EsoDoom.AotBlocks[0x30c20] = function(S)
        -- 0x00030c20 LW
        S.R15 = S.mem[(S.R3 + (-212))] or 0
        -- 0x00030c24 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x312e0 else S.pc = 0x30c28 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x30c20] = 2

EsoDoom.AotBlocks[0x30c28] = function(S)
        -- 0x00030c28 LW
        S.R21 = S.mem[(S.R3 + (-216))] or 0
        -- 0x00030c2c LUI
        S.R15 = 0x69000
        -- 0x00030c30 ADDI
        S.R15 = BitAnd((S.R15 + (1884)), 0xFFFFFFFF)
        -- 0x00030c34 SW
        S.mem[(S.R2 + (44))] = S.R27
        -- 0x00030c38 SW
        S.mem[(S.R2 + (48))] = S.R26
        -- 0x00030c3c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00030c40 ADDI
        S.R21 = BitAnd((S.R21 + (26)), 0xFFFFFFFF)
        -- 0x00030c44 ADDI
        S.R24 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00030c48 ADDI
        S.R9 = BitAnd((S.R2 + (31)), 0xFFFFFFFF)
        -- 0x00030c4c ADDI
        S.R23 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030c50 JAL
        S.pc = 0x30df8
        return
end
EsoDoom.AotBlockInsnCounts[0x30c28] = 11

EsoDoom.AotBlocks[0x30c30] = function(S)
        -- 0x00030c30 ADDI
        S.R15 = BitAnd((S.R15 + (1884)), 0xFFFFFFFF)
        -- 0x00030c34 SW
        S.mem[(S.R2 + (44))] = S.R27
        -- 0x00030c38 SW
        S.mem[(S.R2 + (48))] = S.R26
        -- 0x00030c3c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00030c40 ADDI
        S.R21 = BitAnd((S.R21 + (26)), 0xFFFFFFFF)
        -- 0x00030c44 ADDI
        S.R24 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00030c48 ADDI
        S.R9 = BitAnd((S.R2 + (31)), 0xFFFFFFFF)
        -- 0x00030c4c ADDI
        S.R23 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030c50 JAL
        S.pc = 0x30df8
        return
end
EsoDoom.AotBlockInsnCounts[0x30c30] = 9

EsoDoom.AotBlocks[0x30c54] = function(S)
        -- 0x00030c54 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030c58 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030c5c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030c60 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030c64 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R26 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00030c68 JAL
        S.R1 = 0x30c6c
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x30c54] = 6

EsoDoom.AotBlocks[0x30c6c] = function(S)
        -- 0x00030c6c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030c70 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030c74 BEQ
        if S.R10 == S.R0 then S.pc = 0x31038 else S.pc = 0x30c78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30c6c] = 3

EsoDoom.AotBlocks[0x30c78] = function(S)
        -- 0x00030c78 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00030c7c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030c80 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030c84 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00030c88 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R26), 0xFFFFFFFF)
        -- 0x00030c8c SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00030c90 SW
        S.mem[(S.R19 + (0))] = S.R15
        -- 0x00030c94 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030c98 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030c9c JAL
        S.R1 = 0x30ca0
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x30c78] = 10

EsoDoom.AotBlocks[0x30ca0] = function(S)
        -- 0x00030ca0 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030ca4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030ca8 BEQ
        if S.R10 == S.R0 then S.pc = 0x31058 else S.pc = 0x30cac end
        return
end
EsoDoom.AotBlockInsnCounts[0x30ca0] = 3

EsoDoom.AotBlocks[0x30cac] = function(S)
        -- 0x00030cac LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030cb0 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030cb4 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030cb8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030cbc LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R26 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00030cc0 JAL
        S.R1 = 0x30cc4
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x30cac] = 6

EsoDoom.AotBlocks[0x30cc4] = function(S)
        -- 0x00030cc4 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030cc8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030ccc BEQ
        if S.R10 == S.R0 then S.pc = 0x31018 else S.pc = 0x30cd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30cc4] = 3

EsoDoom.AotBlocks[0x30cd0] = function(S)
        -- 0x00030cd0 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00030cd4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030cd8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030cdc SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00030ce0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R26), 0xFFFFFFFF)
        -- 0x00030ce4 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00030ce8 SW
        S.mem[(S.R19 + (4))] = S.R15
        -- 0x00030cec ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030cf0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030cf4 JAL
        S.R1 = 0x30cf8
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x30cd0] = 10

EsoDoom.AotBlocks[0x30cf8] = function(S)
        -- 0x00030cf8 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030cfc OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030d00 BEQ
        if S.R10 == S.R0 then S.pc = 0x30ff8 else S.pc = 0x30d04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30cf8] = 3

EsoDoom.AotBlocks[0x30d04] = function(S)
        -- 0x00030d04 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030d08 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030d0c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030d10 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030d14 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R26 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00030d18 JAL
        S.R1 = 0x30d1c
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x30d04] = 6

EsoDoom.AotBlocks[0x30d1c] = function(S)
        -- 0x00030d1c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030d20 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030d24 BEQ
        if S.R10 == S.R0 then S.pc = 0x30fd8 else S.pc = 0x30d28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30d1c] = 3

EsoDoom.AotBlocks[0x30d28] = function(S)
        -- 0x00030d28 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00030d2c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030d30 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030d34 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00030d38 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R26), 0xFFFFFFFF)
        -- 0x00030d3c SH
        do local a = S.R19 + (8)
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
        -- 0x00030d40 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030d44 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030d48 JAL
        S.R1 = 0x30d4c
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x30d28] = 9

EsoDoom.AotBlocks[0x30d4c] = function(S)
        -- 0x00030d4c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030d50 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030d54 BEQ
        if S.R10 == S.R0 then S.pc = 0x30fb8 else S.pc = 0x30d58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30d4c] = 3

EsoDoom.AotBlocks[0x30d58] = function(S)
        -- 0x00030d58 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030d5c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030d60 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030d64 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030d68 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R26 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00030d6c JAL
        S.R1 = 0x30d70
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x30d58] = 6

EsoDoom.AotBlocks[0x30d70] = function(S)
        -- 0x00030d70 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030d74 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030d78 BEQ
        if S.R10 == S.R0 then S.pc = 0x30f98 else S.pc = 0x30d7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x30d70] = 3

EsoDoom.AotBlocks[0x30d7c] = function(S)
        -- 0x00030d7c LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00030d80 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030d84 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030d88 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00030d8c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R26), 0xFFFFFFFF)
        -- 0x00030d90 SH
        do local a = S.R19 + (10)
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
        -- 0x00030d94 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030d98 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030d9c JAL
        S.R1 = 0x30da0
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x30d7c] = 9

EsoDoom.AotBlocks[0x30da0] = function(S)
        -- 0x00030da0 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030da4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030da8 BEQ
        if S.R10 == S.R0 then S.pc = 0x30f78 else S.pc = 0x30dac end
        return
end
EsoDoom.AotBlockInsnCounts[0x30da0] = 3

EsoDoom.AotBlocks[0x30dac] = function(S)
        -- 0x00030dac LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030db0 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030db4 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030db8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030dbc LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R26 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00030dc0 JAL
        S.R1 = 0x30dc4
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x30dac] = 6

EsoDoom.AotBlocks[0x30dc4] = function(S)
        -- 0x00030dc4 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030dc8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030dcc BEQ
        if S.R10 == S.R0 then S.pc = 0x30f58 else S.pc = 0x30dd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30dc4] = 3

EsoDoom.AotBlocks[0x30dd0] = function(S)
        -- 0x00030dd0 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00030dd4 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00030dd8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R26), 0xFFFFFFFF)
        -- 0x00030ddc SH
        do local a = S.R19 + (12)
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
        -- 0x00030de0 ADDI
        S.R20 = BitAnd((S.R20 + (2)), 0xFFFFFFFF)
        -- 0x00030de4 BNE
        if S.R20 ~= S.R21 then S.pc = 0x30efc else S.pc = 0x30de8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30dd0] = 6

EsoDoom.AotBlocks[0x30de0] = function(S)
        -- 0x00030de0 ADDI
        S.R20 = BitAnd((S.R20 + (2)), 0xFFFFFFFF)
        -- 0x00030de4 BNE
        if S.R20 ~= S.R21 then S.pc = 0x30efc else S.pc = 0x30de8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30de0] = 2

EsoDoom.AotBlocks[0x30de8] = function(S)
        -- 0x00030de8 LW
        S.R15 = S.mem[(S.R3 + (-212))] or 0
        -- 0x00030dec ADDI
        S.R24 = BitAnd((S.R24 + (1)), 0xFFFFFFFF)
        -- 0x00030df0 ADDI
        S.R21 = BitAnd((S.R21 + (64)), 0xFFFFFFFF)
        -- 0x00030df4 BGE
        do local a = S.R24; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x312d8 else S.pc = 0x30df8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x30de8] = 4

EsoDoom.AotBlocks[0x30df8] = function(S)
        -- 0x00030df8 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030dfc ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030e00 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030e04 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030e08 JAL
        S.R1 = 0x30e0c
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x30df8] = 5

EsoDoom.AotBlocks[0x30e0c] = function(S)
        -- 0x00030e0c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030e10 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030e14 BEQ
        if S.R10 == S.R0 then S.pc = 0x311d8 else S.pc = 0x30e18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30e0c] = 3

EsoDoom.AotBlocks[0x30e18] = function(S)
        -- 0x00030e18 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030e1c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030e20 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030e24 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030e28 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R19 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00030e2c JAL
        S.R1 = 0x30e30
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x30e18] = 6

EsoDoom.AotBlocks[0x30e30] = function(S)
        -- 0x00030e30 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030e34 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030e38 BEQ
        if S.R10 == S.R0 then S.pc = 0x311b8 else S.pc = 0x30e3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x30e30] = 3

